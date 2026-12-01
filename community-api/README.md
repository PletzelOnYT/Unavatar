# Unavatar Community Platform (Cloudflare Worker)

This folder contains the backend foundation for a KrulHub-style community morph library and opt-in live sync.

## Features

- Public, paginated approved morph catalogue.
- Morph submissions stored privately in R2 and queued in D1.
- Admin-only approve/reject endpoints.
- Optional Discord notifications (the webhook stays in a Cloudflare secret).
- Per-Roblox-server sync rooms using Durable Objects.
- Presence expires after five minutes without a refresh; clients should publish every 60–90 seconds and poll every 3–5 seconds.

## Important trust limitation

This backend is designed for executor-side clients, not a Roblox server script. A client can spoof its claimed Roblox username, UserId, PlaceId, JobId, and client ID. The server can group clients that report the same PlaceId/JobId and rate-limit requests, but **it cannot cryptographically prove that a client is really that Roblox account or really in that server**. Treat sync as a best-effort community overlay, never as authoritative game state. Do not use it for permissions, currency, moderation, or game logic.

A public executor client cannot safely contain an admin token or Discord webhook. Keep both as Cloudflare secrets. Admin endpoints must only be called from a trusted admin tool.

## Deploy

1. Install Node.js and Wrangler: `npm install --save-dev wrangler`.
2. Create a Cloudflare D1 database named `unavatar-community`; copy its ID into `wrangler.toml`.
3. Create an R2 bucket named `unavatar-community-morphs`.
4. From this directory run `npx wrangler d1 migrations apply unavatar-community --remote`.
5. Set an unpredictable admin secret: `npx wrangler secret put ADMIN_TOKEN`.
6. Optionally set a Discord webhook: `npx wrangler secret put DISCORD_WEBHOOK_URL`.
7. Deploy: `npx wrangler deploy`.
8. Verify `https://YOUR-WORKER.workers.dev/health` returns `{"ok":true,...}`.

The first deployment requires replacing the placeholder D1 database ID in wrangler.toml. Cloudflare resources and secrets are owned by the project maintainer; this repository does not contain live credentials.

## API

- `GET /health`
- `GET /v1/morphs?limit=20`
- `GET /v1/morphs/:id`
- `POST /v1/submissions` JSON: `{ "name", "description", "authorName", "data" }`; header `X-Client-ID` is a random per-installation identifier, not proof of identity.
- `GET /v1/admin/submissions` with `Authorization: Bearer ADMIN_TOKEN`
- `POST /v1/admin/submissions/:id/approve` with admin authorization
- `POST /v1/admin/submissions/:id/reject` with admin authorization
- `POST /v1/sync/publish` JSON: `{ "placeId", "jobId", "actorId", "displayName", "morphId" }` or include a small `data` object.
- `GET /v1/sync/poll?placeId=...&jobId=...&actorId=...`
- `POST /v1/sync/leave` JSON: `{ "placeId", "jobId", "actorId" }`

Morph data is validated as bounded JSON and stored as data only; it is never executed as code. Review every submission before approving it. A human review process is still required to catch inappropriate content, malicious asset references, copyright violations, and malformed morphs.

## Current integration status

This backend is a deployable foundation, not a claim that the existing executor UI is already connected. The client needs a configured API URL, JSON-safe morph export/import, a community browser/submission interface, and polling/apply hooks. Those must be integrated and tested against a deployed Worker and at least two real Roblox clients before calling the full feature complete.
