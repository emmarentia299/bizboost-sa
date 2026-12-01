# BizBoost SA v2.8.0

Production architecture: React/Vite frontend on Netlify, Express API on Render, PostgreSQL on Neon.

## Local setup
1. Install Node.js 20 or newer.
2. Copy `.env.example` to `.env` and configure a PostgreSQL connection and a local JWT secret.
3. Install dependencies with `npm install`.
4. Run `npm run check`.
5. Run `npm run dev`.

The API initializes its PostgreSQL schema using non-destructive `CREATE TABLE IF NOT EXISTS` statements. Demo communities and businesses are seeded only when their tables are empty. No destructive reset is run.

## Production
Read `HOSTING-BACKEND.md`, `NEON-SETUP.md` and `NETLIFY-README.md`. Configure `DATABASE_URL`, `JWT_SECRET`, `ADMIN_EMAIL`, `ADMIN_PASSWORD`, and `APP_ORIGIN` on Render. Configure the Netlify API proxy with the Render service origin, then deploy to the existing Netlify site using `NETLIFY-ONE-CLICK.cmd` or `DEPLOY-UPDATE.cmd`.

## Security notes
- Never commit `.env`, `.neon`, secrets, credentials or local data.
- `DATABASE_URL` and `JWT_SECRET` are server-only; never use `VITE_` prefixes for them.
- The API uses the existing JWT/bcrypt authentication and HTTP-only `bb_session` cookie. Neon Auth is not enabled by this application release.
- The first production startup requires an administrator password of at least 12 characters if the configured admin user does not already exist.
