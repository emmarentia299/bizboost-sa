# Neon production configuration

Use the existing `BizBoost-SA` Neon project, production branch. In the Neon dashboard, copy the pooled connection string and set it as Render's `DATABASE_URL` environment variable. Never paste the connection string into source files, Git, tickets, or chat.

The API uses PostgreSQL via `pg`, initializes the BizBoost schema safely with `CREATE TABLE IF NOT EXISTS`, and seeds communities/demo listings only when their respective tables are empty. It does not run destructive resets.

Required Render variables: `DATABASE_URL`, `JWT_SECRET` (32+ random characters), `ADMIN_EMAIL`, `ADMIN_PASSWORD` (12+ characters on first initialization), `APP_ORIGIN=https://bizboost-sa.online`, and `NODE_ENV=production`.

The Neon project currently has Auth and Realtime features enabled, but this release continues to use the application's existing Express/JWT/bcrypt authentication. It does not expose Neon Auth secrets to the browser or claim to integrate Neon Auth or Neon Object Storage.
