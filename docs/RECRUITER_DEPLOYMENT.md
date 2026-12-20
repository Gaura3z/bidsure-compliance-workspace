# Deploying the demo

## Recommended path

Use a Render Docker web service for the full application. The repository contains a Dockerfile and render.yaml. Render can build the Docker image from the linked GitHub repository.

1. Create a new Web Service in Render and connect the GitHub repository.
2. Select Docker and the desired branch.
3. Follow the existing [deployment documentation](DEPLOYMENT.md) for the environment values required by your chosen integrations.
4. Deploy and check the service URL and /api/health.

Render documentation describes [Docker web services](https://render.com/docs/docker). Free instances may sleep when idle.

## Netlify

A static deploy of dist contains the frontend only. The Express API needs a separately hosted backend or an application adaptation for a serverless runtime. The supplied source archive is intended for a Docker build or local development and cannot be deployed as a complete app through a static Netlify ZIP upload.

## Database

The local demo defaults to JSON. Supabase PostgreSQL and document storage integration paths are described in [Supabase setup](SUPABASE_SETUP.md). A live project connection and migration have not been verified for this package. Use a dedicated demo project and keep environment values outside the repository.
