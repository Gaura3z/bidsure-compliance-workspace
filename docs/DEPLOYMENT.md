# Deployment guide

## Recommended demo deployment

Use a Render Docker web service connected to the GitHub repository. The Dockerfile builds the Vite frontend and starts the Express server. Render supports Docker builds directly from a repository. [Render Docker documentation](https://render.com/docs/docker)

1. Connect the repository and select Docker with `./Dockerfile` and the repository root as build context.
2. For a disposable sample demo, use `STORAGE_MODE=json`, `DOCUMENT_STORAGE=local` and `OCR_PROVIDER=local`. The included Blueprint supplies these defaults.
3. Set `PORT` to the service port if required by your host. The container defaults to 10000.
4. Deploy and check `/api/health`, then open the dashboard, tender list and evaluation workbench.
5. Review the deployment status and logs if the service fails to start.

Local JSON and uploaded files are ephemeral on hosts without a persistent disk. Configure durable storage before relying on changes surviving a deploy. The OCR and scanning packages installed by the image do not by themselves establish a running scanning service.

## Optional integrations

For PostgreSQL, follow [Supabase setup](SUPABASE_SETUP.md) and set `STORAGE_MODE=postgres` with `DATABASE_URL` in the host’s secret settings. For Supabase document storage set `DOCUMENT_STORAGE=supabase`, `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY` and `SUPABASE_STORAGE_BUCKET` after preparing the private bucket. Configure an AI provider key only if live inference is intended. Use the platform’s secret settings for private values.

## Local Docker

```bash
docker build -t bidsure .
docker run --rm -p 10000:10000 bidsure
```

Open http://localhost:10000. The container uses disposable local storage by default.

## Netlify

A static upload of `dist` serves the frontend only. Netlify supports serverless functions, but this Express process, local file persistence and OS-level document processing require adaptation or a separately hosted backend. Render Docker is the simpler fit for the existing architecture. [Netlify Functions documentation](https://docs.netlify.com/build/functions/overview/)

## Source package

The source ZIP contains tracked project files and excludes local dependencies, environment files, generated builds, uploads and the mutable JSON store. The app creates sample data from its seed module on first start.
