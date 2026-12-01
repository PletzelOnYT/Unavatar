export interface Env {
  SERVER_SYNC: DurableObjectNamespace;
}

const MAX_SYNC_BYTES = 48_000;
const MAX_NODES = 6_000;
const MAX_DEPTH = 20;
const SYNC_TTL_MS = 45_000;
const ALLOWED_ENUM_TYPES = new Set(["Material", "PartType", "MeshType", "NormalId"]);
const ALLOWED_HOOKS = new Set([
  "BreastUVPhysics",
  "AreolaDecalCreate",
  "BreastPhysics",
  "ButtPhysics",
  "createSurfaceAppearance",
]);

const corsHeaders = {
  "access-control-allow-origin": "*",
  "access-control-allow-methods": "GET,POST,OPTIONS",
  "access-control-allow-headers": "content-type",
  "access-control-max-age": "86400",
};

function json(data: unknown, status = 200): Response {
  return new Response(JSON.stringify(data), {
    status,
    headers: { ...corsHeaders, "content-type": "application/json; charset=utf-8", "cache-control": "no-store" },
  });
}

function error(message: string, status = 400): Response {
  return json({ ok: false, error: message }, status);
}

async function readJson(request: Request, maxBytes: number): Promise<any> {
  const declared = Number(request.headers.get("content-length") || 0);
  if (declared > maxBytes) throw new Error("Request body is too large.");
  const raw = await request.text();
  if (new TextEncoder().encode(raw).byteLength > maxBytes) throw new Error("Request body is too large.");
  try { return JSON.parse(raw); } catch { throw new Error("Request body must be valid JSON."); }
}

function cleanText(value: unknown, max: number): string {
  if (typeof value !== "string") return "";
  return value.replace(/[\u0000-\u001f\u007f]/g, "").trim().slice(0, max);
}

function validateSnapshot(snapshot: unknown): void {
  if (!snapshot || typeof snapshot !== "object" || Array.isArray(snapshot)) throw new Error("Snapshot must be a JSON object.");
  const root = snapshot as any;
  if (!root.morph || typeof root.morph !== "object" || Array.isArray(root.morph)) throw new Error("Snapshot is missing morph data.");
  if (!root.settings || typeof root.settings !== "object" || Array.isArray(root.settings)) throw new Error("Snapshot is missing settings.");

  let nodes = 0;
  const visit = (value: any, depth: number): void => {
    nodes++;
    if (nodes > MAX_NODES) throw new Error("Morph contains too many values.");
    if (depth > MAX_DEPTH) throw new Error("Morph nesting is too deep.");
    if (typeof value === "string") {
      if (value.length > 16_384) throw new Error("A morph string is too long.");
      if (value.startsWith("Enum.")) {
        const match = value.match(/^Enum\.([A-Za-z_]+)\.([A-Za-z0-9_]+)$/);
        if (!match || !ALLOWED_ENUM_TYPES.has(match[1])) throw new Error("Morph contains an unsupported enum.");
      }
      return;
    }
    if (typeof value === "number") {
      if (!Number.isFinite(value) || Math.abs(value) > 1_000_000) throw new Error("Morph contains an invalid number.");
      return;
    }
    if (value === null || typeof value === "boolean") return;
    if (Array.isArray(value)) {
      if (value.length > 2_000) throw new Error("Morph array is too large.");
      for (const item of value) visit(item, depth + 1);
      return;
    }
    if (typeof value === "object") {
      const keys = Object.keys(value);
      if (keys.length > 2_000) throw new Error("Morph object has too many keys.");
      for (const key of keys) {
        if (key === "__proto__" || key === "prototype" || key === "constructor") throw new Error("Morph contains a forbidden key.");
        if (key.length > 128) throw new Error("Morph key is too long.");
        if (key === "Instance" && value[key] !== "Part" && value[key] !== "Mesh") throw new Error("Morph contains an unsupported instance type.");
        if (key === "Function") {
          const hooks = value[key];
          if (typeof hooks === "string" && !ALLOWED_HOOKS.has(hooks)) throw new Error("Morph contains an unsupported behavior hook.");
          if (hooks && typeof hooks === "object") {
            for (const [hookKey, hookValue] of Object.entries(hooks)) {
              const name = /^\d+$/.test(hookKey) ? hookValue : hookKey;
              if (typeof name !== "string" || !ALLOWED_HOOKS.has(name)) throw new Error("Morph contains an unsupported behavior hook.");
            }
          }
        }
        visit(value[key], depth + 1);
      }
      return;
    }
    throw new Error("Morph contains an unsupported value.");
  };

  visit(snapshot, 0);
  if (new TextEncoder().encode(JSON.stringify(snapshot)).byteLength > MAX_SYNC_BYTES) throw new Error("Morph data is too large to sync.");
}

export default {
  async fetch(request: Request, env: Env): Promise<Response> {
    const url = new URL(request.url);
    const path = url.pathname.replace(/\/+$/, "") || "/";
    if (request.method === "OPTIONS") return new Response(null, { status: 204, headers: corsHeaders });
    if (path === "/health" && request.method === "GET") return json({ ok: true, service: "unavatar-avatar-sync", version: 1 });

    try {
      if (path === "/v1/sync/tick" && request.method === "POST") {
        const body = await readJson(request, MAX_SYNC_BYTES + 2_048);
        const placeId = cleanText(body?.placeId, 32);
        const jobId = cleanText(body?.jobId, 80);
        const actorId = cleanText(body?.actorId, 24);
        const displayName = cleanText(body?.displayName, 32) || "Player";
        if (!placeId || !/^[0-9]+$/.test(placeId) || !jobId || !actorId || !/^[0-9]+$/.test(actorId)) {
          return error("A valid placeId, jobId, and numeric actorId are required.");
        }
        if (body.snapshot !== undefined && body.snapshot !== null) validateSnapshot(body.snapshot);
        const id = env.SERVER_SYNC.idFromName(placeId + ":" + jobId);
        return env.SERVER_SYNC.get(id).fetch("https://sync.internal/tick", {
          method: "POST",
          headers: { "content-type": "application/json" },
          body: JSON.stringify({ actorId, displayName, snapshot: body.snapshot ?? null }),
        });
      }

      if (path === "/v1/sync/leave" && request.method === "POST") {
        const body = await readJson(request, 2_048);
        const placeId = cleanText(body?.placeId, 32);
        const jobId = cleanText(body?.jobId, 80);
        const actorId = cleanText(body?.actorId, 24);
        if (!placeId || !/^[0-9]+$/.test(placeId) || !jobId || !actorId || !/^[0-9]+$/.test(actorId)) {
          return error("A valid placeId, jobId, and numeric actorId are required.");
        }
        const id = env.SERVER_SYNC.idFromName(placeId + ":" + jobId);
        return env.SERVER_SYNC.get(id).fetch("https://sync.internal/leave", {
          method: "POST",
          headers: { "content-type": "application/json" },
          body: JSON.stringify({ actorId }),
        });
      }
      return error("Route not found.", 404);
    } catch (cause) {
      const message = cause instanceof Error ? cause.message : "Unexpected server error.";
      const inputError = /Request body|Snapshot|Morph |A valid|enum|instance type|behavior hook|forbidden key|too many|too deep|too long/i.test(message);
      return error(inputError ? message : "Internal server error.", message.includes("too large") ? 413 : inputError ? 400 : 500);
    }
  },
};

export class ServerSyncRoom {
  constructor(private state: DurableObjectState, private env: Env) {
    this.state.storage.sql.exec(`
      CREATE TABLE IF NOT EXISTS players (
        actor_id TEXT PRIMARY KEY,
        display_name TEXT NOT NULL,
        snapshot_json TEXT NOT NULL,
        updated_at INTEGER NOT NULL,
        expires_at INTEGER NOT NULL
      )
    `);
  }

  async fetch(request: Request): Promise<Response> {
    const url = new URL(request.url);
    if (request.method === "POST" && url.pathname === "/tick") {
      const body = await request.json() as any;
      const actorId = cleanText(body?.actorId, 24);
      if (!actorId || !/^[0-9]+$/.test(actorId)) return error("Invalid actor ID.");
      const now = Date.now();
      this.state.storage.sql.exec("DELETE FROM players WHERE expires_at <= ?", now);
      let acceptedSnapshot = false;

      if (body.snapshot !== null && body.snapshot !== undefined) {
        const existing = this.state.storage.sql.exec("SELECT updated_at FROM players WHERE actor_id = ?", actorId)
          .toArray()[0] as { updated_at: number } | undefined;
        if (!existing || now - Number(existing.updated_at) >= 2_000) {
          if (!existing) {
            const countRow = this.state.storage.sql.exec("SELECT COUNT(*) AS count FROM players WHERE expires_at > ?", now)
              .toArray()[0] as { count: number } | undefined;
            if (Number(countRow?.count || 0) >= 40) return error("This server's Avatar Sync room is full.", 429);
          }
          this.state.storage.sql.exec(
            `INSERT INTO players (actor_id, display_name, snapshot_json, updated_at, expires_at)
             VALUES (?, ?, ?, ?, ?)
             ON CONFLICT(actor_id) DO UPDATE SET
               display_name = excluded.display_name,
               snapshot_json = excluded.snapshot_json,
               updated_at = excluded.updated_at,
               expires_at = excluded.expires_at`,
            actorId, cleanText(body.displayName, 32) || "Player", JSON.stringify(body.snapshot), now, now + SYNC_TTL_MS
          );
          acceptedSnapshot = true;
        }
      }

      this.state.storage.sql.exec("UPDATE players SET expires_at = ? WHERE actor_id = ?", now + SYNC_TTL_MS, actorId);
      const rows = this.state.storage.sql.exec(
        "SELECT actor_id, display_name, snapshot_json, updated_at FROM players WHERE actor_id <> ? AND expires_at > ?",
        actorId, now
      ).toArray() as Array<{ actor_id: string; display_name: string; snapshot_json: string; updated_at: number }>;

      const players = [];
      for (const row of rows) {
        try {
          players.push({ actorId: row.actor_id, displayName: row.display_name, snapshot: JSON.parse(row.snapshot_json), updatedAt: row.updated_at });
        } catch {
          this.state.storage.sql.exec("DELETE FROM players WHERE actor_id = ?", row.actor_id);
        }
      }
      return json({ ok: true, acceptedSnapshot, players, serverTime: now });
    }

    if (request.method === "POST" && url.pathname === "/leave") {
      const body = await request.json() as any;
      const actorId = cleanText(body?.actorId, 24);
      if (actorId) this.state.storage.sql.exec("DELETE FROM players WHERE actor_id = ?", actorId);
      return json({ ok: true });
    }
    return error("Not found.", 404);
  }
}
