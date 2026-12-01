# Unavatar Avatar Sync Worker

This Worker is only a temporary relay for live Avatar Sync. It does not host a morph library, user profiles, accounts, or permanent morph files.

## Deploy on Cloudflare's Free plan

1. Install Node.js, then run `npm install` in this folder.
2. Run `npx wrangler login` and sign in to your Cloudflare account.
3. Run `npm run deploy`.
4. Copy the `workers.dev` URL printed by Wrangler.
5. Replace `https://YOUR-WORKER.workers.dev` in `API_BASE` inside `AvatarSyncClient.lua` with your Worker URL.
6. Use the updated Unavatar loader and enable **Avatar Sync** from the original Unavatar menu.

The Wrangler configuration creates a SQLite-backed Durable Object. The Worker keeps only temporary per-server player snapshots; entries expire after 45 seconds without a heartbeat.

## How it works

- Rooms are separated by Roblox `PlaceId` and `JobId`.
- A client posts its current morph snapshot and receives other clients' snapshots in the same room.
- Clients poll every 5 seconds and send changed snapshots or a 15-second heartbeat.
- Disabling sync removes the client's entry.
- Disconnected clients naturally expire.
- Payload size, nesting, node count, enum values, and supported behavior-hook names are checked.

## Important limitations

- Every player who wants to see custom morphs must run a compatible Unavatar client and enable Avatar Sync.
- The Worker cannot make client-only changes replicate through Roblox. Each receiving client independently renders the received appearance.
- Executor clients cannot cryptographically prove their Roblox UserId, PlaceId, or JobId. A malicious client can spoof identifiers or send misleading visual data. This is best-effort visual synchronization, not authoritative game state.
- Cloudflare Free has daily request limits, not unlimited usage. Current documented limits include 100,000 Worker requests and 100,000 Durable Object requests per day. One combined tick every 5 seconds is about 17,280 requests per active client per day, before leave requests and other traffic. Several simultaneous users can exhaust the free quota.
- No Roblox Studio, Delta, or live two-client runtime test has been performed.

Check `GET /health` after deployment; it should return JSON with `ok: true`.
