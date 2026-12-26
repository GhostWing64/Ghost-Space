# Ghost Space

A PTFS roleplay radar interface, hosted directly on GitHub Pages. It does not redirect to another website.

## Current deployment
The map, map filters, pan, zoom, airport and waypoint overlays are available without a backend. The user-provided reference map is used with permission; overlays and runway/gate data are approximate where unverified. No aircraft are invented. The custom RP server does not yet have authorized aircraft telemetry. ATC24 Main/Event are optional separate sources, not the custom RP server.

## Connect the free-tier backend

GitHub Pages hosts static files only. The companion Cloudflare Workers + D1 backend in `backend/` preserves server-authorized roles, plans, ATC positions, reports and admin controls. Accounts use GitHub OAuth; users need a GitHub account. Existing ChatGPT-hosted sessions/data are not automatically copied. The configured GitHub numeric owner ID is 373827808 (GhostWing64); the first random visitor cannot become the owner.

1. Create a Cloudflare account on the Workers Free plan. Create your workers.dev subdomain.
2. Install Node.js and run `cd backend`, `npx wrangler login`, and `npx wrangler d1 create ghost-space`. Copy the D1 database ID into `wrangler.toml`.
3. Create a GitHub OAuth app at https://github.com/settings/developers. Use homepage `https://ghostwing64.github.io/Ghost-Space/` and callback `https://ghost-space-api.YOUR-SUBDOMAIN.workers.dev/auth/callback`. Put only its **Client ID** in wrangler.toml.
4. Run `npx wrangler secret put GITHUB_CLIENT_SECRET` and enter the OAuth secret in the terminal. Never commit secrets, paste them into chat, or put them in the static site.
5. Apply schema: `npx wrangler d1 migrations apply ghost-space --remote`.
6. Deploy: `npx wrangler deploy`. Verify `/health` responds with ready. Set `apiOrigin` in root `config.js` to the exact HTTPS workers.dev origin. Commit that change to main.
7. Test sign-in as owner, flight plan persistence, unauthorized roles, logout and denied origins before inviting the community.

Cloudflare free-tier quotas apply, and paid upgrades are not needed for this setup. No guarantee of unlimited or permanently free hosting. This backend has local automated checks but must be configured and integration-tested in production. Never use Roblox exploits or share account cookies to acquire telemetry.
