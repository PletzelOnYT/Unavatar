export interface Env {
  DB: D1Database;
  MORPH_DATA: R2Bucket;
  SERVER_SYNC: DurableObjectNamespace;
  ADMIN_TOKEN: string;
  DISCORD_WEBHOOK_URL?: string;
}

const MAX_MORPH_BYTES = 180_000;
const MAX_SYNC_BYTES = 48_000;
const MAX_NODES = 6_000;
const MAX_DEPTH = 20;
const SYNC_TTL_MS = 300_000;
const ALLOWED_ENUM_TYPES = new Set(["Material", "PartType", "MeshType", "NormalId"]);

const ADMIN_PAGE = `<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Unavatar Moderation</title><style>
*{box-sizing:border-box}body{margin:0;background:#10141c;color:#edf2fa;font:14px system-ui,sans-serif}
main{max-width:900px;margin:32px auto;padding:20px}h1{margin:0 0 8px}p{color:#aab6c8}
input,button{font:inherit;border:0;border-radius:7px;padding:10px}input{background:#252d3b;color:white;width:min(520px,100%)}
button{cursor:pointer;background:#397dbb;color:white;margin:4px}button.reject{background:#8c3d48}
.card{background:#1b2330;border:1px solid #303b4c;border-radius:10px;padding:14px;margin:12px 0}
pre{white-space:pre-wrap;overflow-wrap:anywhere;max-height:220px;overflow:auto;background:#111722;padding:10px;border-radius:7px}
#status{min-height:22px;color:#9ecbff}
</style></head><body><main>
<h1>Unavatar moderation</h1><p>Review submitted morph data before approving it into the public library.</p>
<label>Admin token (kept in this page's memory only)<br><input id="token" type="password" autocomplete="off" placeholder="Cloudflare ADMIN_TOKEN"></label>
<button id="load">Load pending submissions</button><div id="status"></div><section id="queue"></section>
</main><script>
const $=id=>document.getElementById(id);
const headers=()=>({Authorization:"Bearer "+$("token").value,"Content-Type":"application/json"});
async function api(path,options={}){const r=await fetch(path,{...options,headers:headers()});const d=await r.json();if(!r.ok)throw new Error(d.error||"HTTP "+r.status);return d}
async function load(){ $("status").textContent="Loading…";$("queue").replaceChildren();try{
const d=await api("/v1/admin/submissions");if(!d.submissions.length){$("status").textContent="No pending submissions.";return}
$("status").textContent=d.submissions.length+" pending submission(s).";
for(const s of d.submissions){const card=document.createElement("article");card.className="card";
const h=document.createElement("h3");h.textContent=s.name+" — "+s.author_name;card.append(h);
const p=document.createElement("p");p.textContent=s.description||"No description";card.append(p);
const preview=document.createElement("pre");preview.textContent="Loading submitted morph data…";card.append(preview);
api("/v1/admin/submissions/"+encodeURIComponent(s.id)).then(x=>{preview.textContent=JSON.stringify(x.data,null,2)}).catch(e=>{preview.textContent="Preview unavailable: "+e.message});
const approve=document.createElement("button");approve.textContent="Approve";approve.onclick=()=>moderate(s.id,"approve",card);card.append(approve);
const reject=document.createElement("button");reject.className="reject";reject.textContent="Reject";reject.onclick=()=>moderate(s.id,"reject",card);card.append(reject);
$("queue").append(card)}
}catch(e){$("status").textContent="Error: "+e.message}}
async function moderate(id,action,card){try{await api("/v1/admin/submissions/"+encodeURIComponent(id)+"/"+action,{method:"POST",body:"{}"});card.remove();$("status").textContent=action==="approve"?"Submission approved.":"Submission rejected."}catch(e){$("status").textContent="Error: "+e.message}}
$("load").onclick=load;
</script></body></html>`;

function json(data: unknown, status = 200): Response {
  return new Response(JSON.stringify(data), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store" },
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

function validateTree(root: unknown, maxBytes: number): void {
  if (!root || typeof root !== "object" || Array.isArray(root)) throw new Error("Morph data must be a JSON object.");
  let nodes = 0;
  const visit = (value: any, depth: number): void => {
    nodes++;
    if (nodes > MAX_NODES) throw new Error("Morph contains too many values.");
    if (depth > MAX_DEPTH) throw new Error("Morph nesting is too deep.");
    if (typeof value === "string") {
      if (value.length > 16_384) throw new Error("A morph string is too long.");
      if (value.startsWith("Enum.")) {
        const match = value.match(/^Enum\.([A-Za-z_]+)\.([A-Za-z0-9_]+)$/);
        if (!match || !ALLOWED_ENUM_TYPES.has(match[1])) throw new Error("Morph contains an unsupported enum value.");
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
        if (key === "Function") {
          const allowed = new Set(["BreastUVPhysics", "AreolaDecalCreate", "BreastPhysics", "ButtPhysics", "createSurfaceAppearance"]);
          const fn = value[key];
          if (typeof fn === "string" && !allowed.has(fn)) throw new Error("Morph contains a disallowed behavior hook.");
          if (fn && typeof fn === "object") {
            for (const [fnKey, fnValue] of Object.entries(fn)) {
              const name = /^\d+$/.test(fnKey) ? fnValue : fnKey;
              if (typeof name !== "string" || !allowed.has(name)) throw new Error("Morph contains a disallowed behavior hook.");
            }
          }
        }
        if (key === "Instance" && value[key] !== "Part" && value[key] !== "Mesh" && value[key] !== "Model") throw new Error("Morph contains an unsupported instance type.");
        visit(value[key], depth + 1);
      }
      return;
    }
    throw new Error("Morph contains an unsupported value.");
  };
  visit(root, 0);
  if (new TextEncoder().encode(JSON.stringify(root)).byteLength > maxBytes) throw new Error("Morph data is too large.");
}

function cleanText(value: unknown, max: number): string {
  if (typeof value !== "string") return "";
  return value.replace(/[\u0000-\u001f\u007f]/g, "").trim().slice(0, max);
}

async function sha256(value: string): Promise<string> {
  const bytes = new TextEncoder().encode(value);
  const digest = await crypto.subtle.digest("SHA-256", bytes);
  return [...new Uint8Array(digest)].map((b) => b.toString(16).padStart(2, "0")).join("");
}

function clientIp(request: Request): string {
  return request.headers.get("CF-Connecting-IP") || "unknown";
}

async function requireAdmin(request: Request, env: Env): Promise<boolean> {
  const supplied = request.headers.get("authorization") || "";
  const expected = "Bearer " + env.ADMIN_TOKEN;
  const [a, b] = await Promise.all([sha256(supplied), sha256(expected)]);
  return supplied.length === expected.length && a === b;
}

async function notify(env: Env, message: string): Promise<void> {
  if (!env.DISCORD_WEBHOOK_URL) return;
  try {
    await fetch(env.DISCORD_WEBHOOK_URL, {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({ content: message.slice(0, 1_900) }),
    });
  } catch (cause) {
    console.error("Discord notification failed", cause);
  }
}

function validId(value: string): boolean {
  return /^[a-f0-9-]{20,64}$/i.test(value);
}

export default {
  async fetch(request: Request, env: Env): Promise<Response> {
    const url = new URL(request.url);
    const path = url.pathname.replace(/\/+$/, "") || "/";
    if (request.method === "OPTIONS") {
      return new Response(null, { status: 204, headers: {
        "access-control-allow-origin": "*",
        "access-control-allow-methods": "GET,POST,OPTIONS",
        "access-control-allow-headers": "content-type,authorization,x-client-id,x-client-name",
        "access-control-max-age": "86400",
      }});
    }
    try {
      if (path === "/admin" && request.method === "GET") return new Response(ADMIN_PAGE, { headers: { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" } });
      if (path === "/health" && request.method === "GET") return json({ ok: true, service: "unavatar-community-api", version: 1 });

      if (path === "/v1/morphs" && request.method === "GET") {
        const requestedLimit = Number(url.searchParams.get("limit") || 20);
        const limit = Number.isFinite(requestedLimit) ? Math.min(30, Math.max(1, Math.floor(requestedLimit))) : 20;
        const before = cleanText(url.searchParams.get("before"), 40);
        const query = cleanText(url.searchParams.get("q"), 48);
        const pattern = "%" + query + "%";
        let result;
        if (before && query) {
          result = await env.DB.prepare("SELECT id,name,author_name,description,created_at FROM morphs WHERE created_at < ? AND (name LIKE ? OR author_name LIKE ?) ORDER BY created_at DESC LIMIT ?").bind(before, pattern, pattern, limit + 1).all();
        } else if (before) {
          result = await env.DB.prepare("SELECT id,name,author_name,description,created_at FROM morphs WHERE created_at < ? ORDER BY created_at DESC LIMIT ?").bind(before, limit + 1).all();
        } else if (query) {
          result = await env.DB.prepare("SELECT id,name,author_name,description,created_at FROM morphs WHERE name LIKE ? OR author_name LIKE ? ORDER BY created_at DESC LIMIT ?").bind(pattern, pattern, limit + 1).all();
        } else {
          result = await env.DB.prepare("SELECT id,name,author_name,description,created_at FROM morphs ORDER BY created_at DESC LIMIT ?").bind(limit + 1).all();
        }
        const rows = (result.results || []) as any[];
        const hasMore = rows.length > limit;
        const morphs = rows.slice(0, limit);
        return json({ ok: true, morphs, nextBefore: hasMore && morphs.length ? morphs[morphs.length - 1].created_at : null });
      }

      const morphMatch = path.match(/^\/v1\/morphs\/([a-f0-9-]{20,64})$/i);
      if (morphMatch && request.method === "GET") {
        const id = morphMatch[1];
        const row = await env.DB.prepare("SELECT id,name,author_name,description,created_at,object_key FROM morphs WHERE id=?").bind(id).first<any>();
        if (!row) return error("Morph not found.", 404);
        const object = await env.MORPH_DATA.get(row.object_key);
        if (!object) return error("Morph data is temporarily unavailable.", 503);
        return new Response(JSON.stringify({ ok: true, morph: {
          id: row.id, name: row.name, authorName: row.author_name,
          description: row.description, createdAt: row.created_at,
          data: await object.json(),
        }}), { headers: { "content-type": "application/json; charset=utf-8", "cache-control": "public, max-age=30" } });
      }

      if (path === "/v1/submissions" && request.method === "POST") {
        const body = await readJson(request, MAX_MORPH_BYTES + 4_096);
        const name = cleanText(body?.name, 48);
        const description = cleanText(body?.description, 240);
        const authorName = cleanText(body?.authorName, 32) || "Anonymous";
        const clientId = cleanText(request.headers.get("x-client-id"), 80);
        if (!name || !clientId) return error("Morph name and client ID are required.");
        validateTree(body?.data, MAX_MORPH_BYTES);
        const ipHash = await sha256(clientIp(request) + ":" + (env.ADMIN_TOKEN || "unavatar"));
        const actorHash = await sha256(clientId + ":" + ipHash);
        const recent = await env.DB.prepare(
          "SELECT COUNT(*) AS count FROM submissions WHERE actor_hash=? AND created_at > datetime('now','-1 hour')"
        ).bind(actorHash).first<{count:number}>();
        const recentIp = await env.DB.prepare(
          "SELECT COUNT(*) AS count FROM submissions WHERE ip_hash=? AND created_at > datetime('now','-1 hour')"
        ).bind(ipHash).first<{count:number}>();
        if ((recent?.count || 0) >= 5 || (recentIp?.count || 0) >= 10) return error("Submission limit reached. Try again later.", 429);
        const id = crypto.randomUUID();
        const createdAt = new Date().toISOString();
        const objectKey = "submissions/" + id + ".json";
        await env.MORPH_DATA.put(objectKey, JSON.stringify(body.data), { httpMetadata: { contentType: "application/json" } });
        try {
          await env.DB.prepare(
            "INSERT INTO submissions (id,name,author_name,description,object_key,actor_hash,ip_hash,status,created_at) VALUES (?,?,?,?,?,?,?,'pending',?)"
          ).bind(id, name, authorName, description, objectKey, actorHash, ipHash, createdAt).run();
        } catch (cause) {
          await env.MORPH_DATA.delete(objectKey);
          throw cause;
        }
        await notify(env, "📥 New Unavatar morph submission: **" + name.replace(/[*_~`]/g, "") + "** by " + authorName.replace(/[*_~`]/g, "") + " — pending review.");
        return json({ ok: true, submissionId: id, status: "pending" }, 201);
      }

      const adminSubmissionMatch = path.match(/^\/v1\/admin\/submissions\/([a-f0-9-]{20,64})$/i);
      if (adminSubmissionMatch && request.method === "GET") {
        if (!(await requireAdmin(request, env))) return error("Unauthorized.", 401);
        const row = await env.DB.prepare("SELECT id,name,author_name,description,object_key,status FROM submissions WHERE id=?").bind(adminSubmissionMatch[1]).first<any>();
        if (!row) return error("Submission not found.", 404);
        const object = await env.MORPH_DATA.get(row.object_key);
        if (!object) return error("Submission data is missing.", 503);
        return json({ ok: true, submission: { id: row.id, name: row.name, status: row.status }, data: await object.json() });
      }

      if (path === "/v1/admin/submissions" && request.method === "GET") {
        if (!(await requireAdmin(request, env))) return error("Unauthorized.", 401);
        const rows = await env.DB.prepare(
          "SELECT id,name,author_name,description,created_at FROM submissions WHERE status='pending' ORDER BY created_at ASC LIMIT 100"
        ).all();
        return json({ ok: true, submissions: rows.results || [] });
      }

      const moderationMatch = path.match(/^\/v1\/admin\/submissions\/([a-f0-9-]{20,64})\/(approve|reject)$/i);
      if (moderationMatch && request.method === "POST") {
        if (!(await requireAdmin(request, env))) return error("Unauthorized.", 401);
        const [, id, action] = moderationMatch;
        const row = await env.DB.prepare("SELECT * FROM submissions WHERE id=? AND status='pending'").bind(id).first<any>();
        if (!row) return error("Pending submission not found.", 404);
        if (action === "approve") {
          const source = await env.MORPH_DATA.get(row.object_key);
          if (!source) return error("Submission data is missing.", 503);
          const objectKey = "morphs/" + id + ".json";
          await env.MORPH_DATA.put(objectKey, source.body, { httpMetadata: { contentType: "application/json" } });
          await env.DB.batch([
            env.DB.prepare("INSERT INTO morphs (id,name,author_name,description,object_key,created_at) VALUES (?,?,?,?,?,?)")
              .bind(id,row.name,row.author_name,row.description,objectKey,new Date().toISOString()),
            env.DB.prepare("UPDATE submissions SET status='approved',reviewed_at=datetime('now') WHERE id=?").bind(id),
          ]);
          await env.MORPH_DATA.delete(row.object_key);
          await notify(env, "✅ Unavatar morph approved: **" + row.name + "**");
        } else {
          await env.DB.prepare("UPDATE submissions SET status='rejected',reviewed_at=datetime('now') WHERE id=?").bind(id).run();
          await env.MORPH_DATA.delete(row.object_key);
          await notify(env, "❌ Unavatar morph rejected: **" + row.name + "**");
        }
        return json({ ok: true, status: action === "approve" ? "approved" : "rejected" });
      }

      if (path === "/v1/sync/publish" && request.method === "POST") {
        const body = await readJson(request, MAX_SYNC_BYTES + 2_048);
        const placeId = cleanText(body?.placeId, 32);
        const jobId = cleanText(body?.jobId, 80);
        const actorId = cleanText(body?.actorId, 80);
        const displayName = cleanText(body?.displayName, 32) || "Player";
        if (!placeId || !jobId || !actorId || !/^[0-9]+$/.test(placeId)) return error("placeId, jobId, and actorId are required.");
        if (body?.data) validateTree(body.data, MAX_SYNC_BYTES);
        if (!body?.morphId && !body?.data) return error("A morph ID or morph data is required.");
        const id = env.SERVER_SYNC.idFromName(placeId + ":" + jobId);
        const stub = env.SERVER_SYNC.get(id);
        return stub.fetch("https://sync.internal/publish", {
          method: "POST", headers: { "content-type": "application/json" },
          body: JSON.stringify({ actorId, displayName, morphId: cleanText(body.morphId, 64), data: body.data || null }),
        });
      }

      if (path === "/v1/sync/poll" && request.method === "GET") {
        const placeId = cleanText(url.searchParams.get("placeId"), 32);
        const jobId = cleanText(url.searchParams.get("jobId"), 80);
        const actorId = cleanText(url.searchParams.get("actorId"), 80);
        if (!placeId || !jobId || !actorId || !/^[0-9]+$/.test(placeId)) return error("placeId, jobId, and actorId are required.");
        const id = env.SERVER_SYNC.idFromName(placeId + ":" + jobId);
        return env.SERVER_SYNC.get(id).fetch("https://sync.internal/poll?actorId=" + encodeURIComponent(actorId));
      }

      if (path === "/v1/sync/leave" && request.method === "POST") {
        const body = await readJson(request, 2_048);
        const placeId = cleanText(body?.placeId, 32);
        const jobId = cleanText(body?.jobId, 80);
        const actorId = cleanText(body?.actorId, 80);
        if (!placeId || !jobId || !actorId || !/^[0-9]+$/.test(placeId)) return error("placeId, jobId, and actorId are required.");
        const id = env.SERVER_SYNC.idFromName(placeId + ":" + jobId);
        return env.SERVER_SYNC.get(id).fetch("https://sync.internal/leave", {
          method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ actorId }),
        });
      }

      return error("Route not found.", 404);
    } catch (cause) {
      const message = cause instanceof Error ? cause.message : "Unexpected server error.";
      console.error("Unavatar API error:", cause);
      const isInputError = /Request body|Morph |A morph|Submission limit|Sync publish|Invalid actor|Unsupported enum|disallowed behavior|unsupported instance|forbidden key|too long|too many|nesting/i.test(message);
      return error(isInputError ? message : "Internal server error.", message.includes("too large") ? 413 : isInputError ? 400 : 500);
    }
  },
};

export class ServerSyncRoom {
  constructor(private state: DurableObjectState, private env: Env) {}

  async fetch(request: Request): Promise<Response> {
    const url = new URL(request.url);
    if (request.method === "POST" && url.pathname === "/publish") {
      const body = await request.json() as any;
      const actorId = cleanText(body?.actorId, 80);
      if (!actorId) return error("Invalid actor ID.");
      const existing = await this.state.storage.get<any>("player:" + actorId);
      if (existing && Date.now() - existing.updatedAt < 5_000) return error("Sync publish is rate limited.", 429);
      const currentEntries = await this.state.storage.list<any>({ prefix: "player:" });
      if (!existing && currentEntries.size >= 40) return error("This server sync room is full.", 429);
      const entry = {
        actorId,
        displayName: cleanText(body.displayName, 32) || "Player",
        morphId: cleanText(body.morphId, 64),
        data: body.data || null,
        updatedAt: Date.now(),
        expiresAt: Date.now() + SYNC_TTL_MS,
      };
      await this.state.storage.put("player:" + actorId, entry);
      await this.scheduleCleanup();
      return json({ ok: true, expiresIn: SYNC_TTL_MS / 1000 });
    }
    if (request.method === "GET" && url.pathname === "/poll") {
      const actorId = cleanText(url.searchParams.get("actorId"), 80);
      const entries = await this.state.storage.list<any>({ prefix: "player:" });
      const now = Date.now();
      const players: any[] = [];
      for (const [key, value] of entries) {
        if (value.expiresAt <= now) {
          await this.state.storage.delete(key);
        } else if (value.actorId !== actorId) {
          players.push(value);
        }
      }
      return json({ ok: true, players, serverTime: now });
    }
    if (request.method === "POST" && url.pathname === "/leave") {
      const body = await request.json() as any;
      const actorId = cleanText(body?.actorId, 80);
      if (actorId) await this.state.storage.delete("player:" + actorId);
      return json({ ok: true });
    }
    return error("Not found.", 404);
  }

  private async scheduleCleanup(): Promise<void> {
    const entries = await this.state.storage.list<any>({ prefix: "player:" });
    let next = Number.MAX_SAFE_INTEGER;
    const now = Date.now();
    for (const [key, value] of entries) {
      if (value.expiresAt <= now) await this.state.storage.delete(key);
      else next = Math.min(next, value.expiresAt);
    }
    if (next !== Number.MAX_SAFE_INTEGER) await this.state.storage.setAlarm(next);
    else await this.state.storage.deleteAlarm();
  }

  async alarm(): Promise<void> {
    await this.scheduleCleanup();
  }
}
