# BizBoost SA v2.8.0 — Netlify deployment

The production frontend is deployed to the existing Netlify site `bizboost-sa` (`https://bizboost-sa.online`). The existing API client uses same-origin `/api/*` calls; `netlify.toml` proxies these requests to the Render Express API.

## First deployment / API target change
1. Deploy the Render API and Neon PostgreSQL connection first. Follow `HOSTING-BACKEND.md`.
2. Run `node scripts\configure-netlify.mjs` and enter the Render HTTPS origin only.
3. Authenticate the Netlify CLI with the account that owns the existing site.
4. Run `NETLIFY-ONE-CLICK.cmd`. It builds and deploys to the existing site ID. It does not log out, switch accounts, or create a site.

## Later frontend updates
Run `DEPLOY-UPDATE.cmd` from this folder. It checks, builds and deploys to the existing site ID.

## Backend updates
Push the source changes to the Git remote connected to Render; Render builds the Express API. Keep `.env`, `.neon`, database files, secrets and `node_modules` out of Git.

Do not set `VITE_*` variables to private secrets. Browser-exposed variables are public.
