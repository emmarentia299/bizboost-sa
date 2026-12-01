# BizBoost SA — Continuity / Production Handover

Current release: **v2.8.0**.

## Confirmed infrastructure
- Existing Netlify site: `bizboost-sa` — `https://bizboost-sa.online`.
- Netlify site ID: `9ff8b833-6227-4341-9939-8895d65a65ad`.
- Neon organization: `BizBoost-SA`.
- Neon production project: `plain-hill-02549319`.
- Neon production branch: `production` (`br-divine-river-bd5usrbf`).
- Render hosts the Express API.

## v2.8.0 changes
- Replaced runtime `better-sqlite3` usage with asynchronous PostgreSQL access via `pg`.
- Added PostgreSQL schema initialization and non-destructive seed behavior.
- Preserved the existing API route surface, JWT/bcrypt authentication and HTTP-only `bb_session` cookie.
- Added production database health check to `/api/health`.
- Removed the insecure hard-coded administrator password fallback. First startup requires `ADMIN_PASSWORD` (12+ characters) if the administrator account does not yet exist.
- Updated Render blueprint for Neon `DATABASE_URL`; removed persistent SQLite disk configuration.
- Replaced Netlify account-switching deployment behavior with a safe deploy to the existing Netlify site ID.

## Required deployment configuration
Render environment: `DATABASE_URL` (Neon pooled connection string), `JWT_SECRET` (32+ characters; keep Render-generated value), `ADMIN_EMAIL`, `ADMIN_PASSWORD` (only needed to create initial admin), `APP_ORIGIN=https://bizboost-sa.online`, `NODE_ENV=production`.

Set Netlify proxy using `node scripts\configure-netlify.mjs` and the actual Render HTTPS origin. Then run `NETLIFY-ONE-CLICK.cmd`.

## Known boundaries
- No Neon Auth, Neon Realtime, Neon Object Storage, or AI Gateway application integration is claimed in this release. Existing custom JWT authentication remains in place.
- This archive does not contain a local SQLite database. Initial Neon deployment seeds demo data; it does not import any existing SQLite/Base44 user data. Back up and migrate any valuable local database separately before switching production traffic.
- Build and syntax checks are run on the source package where available; final hosted verification requires deployment credentials and live Render/Neon/Netlify services.
