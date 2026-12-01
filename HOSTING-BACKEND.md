# BizBoost SA v2.8.0 — Production Hosting

## Architecture
- Netlify: React/Vite frontend (`dist`).
- Render: Express API (`server/index.js`).
- Neon: PostgreSQL production database.

The API no longer uses SQLite at runtime. Existing endpoint paths and the `bb_session` HTTP-only cookie are retained.

## 1. Neon
Use the existing Neon project `BizBoost-SA` and its `production` branch. In Neon, copy the **pooled** PostgreSQL connection string (connection string must include SSL; do not put it in Git or send it in chat). Add it to Render as `DATABASE_URL`.

The application creates the required tables and starter demo records on first startup. It does not drop tables or delete records. Do not point production at a temporary or development branch.

## 2. Render API
Create/update the Render Web Service from this repository using `render.yaml`.
Required environment variables:
- `DATABASE_URL`: Neon pooled connection string.
- `JWT_SECRET`: Render-generated secret, at least 32 characters.
- `ADMIN_EMAIL`: administrator login email.
- `ADMIN_PASSWORD`: unique password of at least 12 characters; required only when the administrator account is first created.
- `APP_ORIGIN`: `https://bizboost-sa.online`.
- `NODE_ENV`: `production`.

Do not set `DB_PATH`. The API uses Neon PostgreSQL. Once deployed, test `https://YOUR-RENDER-SERVICE.onrender.com/api/health`; expect JSON with `ok: true` and `database: "connected"`.

## 3. Netlify API proxy
From the project folder run:

```cmd
node scripts\configure-netlify.mjs
```

Enter the Render service origin only, e.g. `https://bizboost-sa-api.onrender.com`. This updates `netlify.toml` and creates a backup first. The existing frontend uses same-origin `/api/*` calls, so no frontend URL changes are required.

## 4. Deploy frontend to the existing site
The existing site is `https://bizboost-sa.online` (site ID `9ff8b833-6227-4341-9939-8895d65a65ad`). Authenticate with the Netlify account that owns this site, then run:

```cmd
NETLIFY-ONE-CLICK.cmd
```

This script builds and deploys to the existing site ID. It does not log out, switch accounts, or create a new site.

For subsequent frontend updates:

```cmd
DEPLOY-UPDATE.cmd
```

## 5. Deploy API updates
Commit and push the repository to the Git remote connected to Render. Render will build and deploy the API. Keep `.env`, `.neon`, local database files, credentials and `node_modules` out of Git.

## 6. Smoke tests
- `https://bizboost-sa.online/`
- `https://YOUR-RENDER-SERVICE.onrender.com/api/health`
- `https://bizboost-sa.online/api/health`
- Register a test account, log in, log out, and log back in.
- Submit a test contact form and Growth Partner application.
- Verify administrator login, overview, moderation and CSV export.

Do not promote or announce production readiness until these tests pass. The first Neon deployment creates a fresh database; it does not import old Base44 data or any SQLite file automatically.
