# Unavatar Community Platform (Cloudflare Worker)

This folder contains the backend and executor-side UI integration for a KrulHub-style community morph library and opt-in live sync.

## Features

- Public approved morph catalogue with name/author search and cursor pagination.
- In-game UI for browsing, searching, importing compatible JSON morphs, and submitting the active morph.
- Submissions are stored privately in R2 and queued in D1 until a moderator approves or rejects them.
- Browser-based moderation dashboard at `/admin`.
- Optional Discord notifications (the webhook stays in a Cloudflare secret).
- Per-Roblox-server sync rooms using Durable Objects.
- Presence expires after five minutes without a refresh; clients publish about once per minute and poll every four seconds.

## Important trust limitation

This backend is designed for executor-side clients, not a Roblox server script. A client can spoof its claimed Roblox username, UserId, PlaceId, JobId, and client ID. The server can group clients that report the same PlaceId/JobId and rate-limit requests, but **it cannot cryptographically prove that a client is really that Roblox account or really in that server**. Treat sync as a best-effort community overlay, never as authoritative game state. Do not use it for permissions, currency, moderation, or game logic.

A public executor client cannot safely contain an admin token or Discord webhook. Keep both as Cloudflare secrets. Admin endpoints must only be called from a trusted admin tool.

## Deploy

1. Install Node.js, then run `npm install` in this directory.
2. Create a Cloudflare D1 database named `unavatar-community`; copy its ID into `wrangler.toml`.
3. Create an R2 bucket named `unavatar-community-morphs`.
4. From this directory run `npx wrangler d1 migrations apply unavatar-community --remote`.
5. Set an unpredictable admin secret: `npx wrangler secret put ADMIN_TOKEN`.
6. Optionally set a Discord webhook: `npx wrangler secret put DISCORD_WEBHOOK_URL`.
7. Deploy: `npm run deploy`.
8. Verify `https://YOUR-WORKER.workers.dev/health` returns `{"ok":true,...}`.
9. Open `https://YOUR-WORKER.workers.dev/admin` and enter the admin token to review submissions.
10. Replace the `API_BASE` placeholder near the top of `CommunityClient.lua` with your deployed Worker URL, then commit that change to the repository.

The first deployment requires replacing the placeholder D1 database ID in wrangler.toml. Cloudflare resources and secrets are owned by the project maintainer; this repository does not contain live credentials.

## API

- `GET /health`
- `GET /v1/morphs?limit=20&q=...` (optional `before` cursor)
- `GET /v1/morphs/:id`
- `POST /v1/submissions` JSON: `{ "name", "description", "authorName", "data" }`; header `X-Client-ID` is a random per-installation identifier, not proof of identity.
- `GET /v1/admin/submissions` with `Authorization: Bearer ADMIN_TOKEN`
- `GET /v1/admin/submissions/:id` with admin authorization (moderation preview)
- `POST /v1/admin/submissions/:id/approve` with admin authorization
- `POST /v1/admin/submissions/:id/reject` with admin authorization
- `POST /v1/sync/publish` JSON: `{ "placeId", "jobId", "actorId", "displayName", "data" }`
- `GET /v1/sync/poll?placeId=...&jobId=...&actorId=...`
- `POST /v1/sync/leave` JSON: `{ "placeId", "jobId", "actorId" }`

See [MORPH_FORMAT.md](MORPH_FORMAT.md) for the accepted JSON format and the advanced import workflow.

Morph data is validated as bounded JSON and stored as data only; it is never executed as code. Behavior hooks are allowlisted. Review every submission before approving it. A human review process is still required to catch inappropriate content, malicious asset references, copyright violations, and malformed morphs.

## Current integration and test status

The in-game community UI is loaded by `UnavatarUI.lua` and uses local core hooks to apply compatible morph data. Online features remain disabled until the Worker is deployed and `API_BASE` is configured. This repository change has not been tested in Roblox Studio, Delta, or against a live Cloudflare account. Before calling it release-ready, deploy the Worker, test the API endpoints, then test two compatible clients in the same live Roblox server and verify sync expiry, respawns, and leave behavior.
