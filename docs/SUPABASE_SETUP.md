# PostgreSQL and Supabase

The default runtime uses JSON. Set `STORAGE_MODE=postgres` and provide `DATABASE_URL` through local or host environment settings to select the Drizzle PostgreSQL path. The schema lives in `src/db/pgSchema.ts` and the SQL files in `drizzle/`.

## Current verification status

The connected project was listed as inactive during the December 2026 review. Table inspection returned an inaccessible-database error and migration listing timed out. The remote schema and applied migration history remain unverified. No remote data or schema was changed.

The repository’s Drizzle journal lists migrations 0000 and 0001. SQL files 0002 and 0003 also exist, but are absent from that journal. Reconcile the migration history on a dedicated test database before applying changes to an existing project.

## Setup on a dedicated database

1. Select the intended project and confirm its current tables and migration history in the dashboard.
2. Configure the connection string privately in `.env` or the host’s secret settings.
3. Review the migration files and journal, then run `npm run db:migrate` only after the migration plan is approved.
4. The additive `npm run db:seed` imports the local JSON store and skips conflicting rows. The store must exist locally. Start the JSON demo to generate it if needed. Avoid the replacement option on shared databases.
5. Start with `STORAGE_MODE=postgres` and verify the application against the dedicated database.

For document storage, create a private bucket and configure `DOCUMENT_STORAGE=supabase`, `SUPABASE_URL`, `SUPABASE_STORAGE_BUCKET` and `SUPABASE_SERVICE_ROLE_KEY` on the server. Keep private values out of source control and chat. Local document storage remains the default.

Google Cloud storage and OCR adapters are optional and require separately configured cloud resources. Live AI and external document processing have not been verified in this review.
