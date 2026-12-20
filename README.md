# BidSure

**AI-assisted bid compliance workspace for procurement teams**

BidSure is an SIH 2026 prototype that brings tender requirements, bidder evidence, compliance findings and officer decisions into one workspace. The interface uses sample procurement data and clearly marks simulated statutory sources.

![BidSure product tour](docs/screenshots/00-product-tour.png)

## Explore the screens

| Screen | What to look for |
| --- | --- |
| [Dashboard](docs/screenshots/01-dashboard.png) | Tender metrics, priority review queue and recent tenders |
| [Tenders](docs/screenshots/02-tenders.png) | Tender inventory and evaluation entry points |
| [Evaluation](docs/screenshots/03-evaluation.png) | Requirement-by-requirement findings, evidence and officer review |
| [Audit trail](docs/screenshots/04-audit.png) | Recorded activity for the demo workflow |
| [Source adapters](docs/screenshots/05-adapters.png) | Available statutory source integrations and their demo modes |

Screenshots were captured from the running local application with sample data.

## Workflow

1. Open a tender from the dashboard or tender list.
2. Review bidder documents and the compliance matrix.
3. Inspect findings and supporting evidence.
4. Record an officer decision and review the activity trail.

AI output is advisory. The procurement officer makes the final decision.

## Technology

- React, TypeScript, Vite and Tailwind CSS
- Express and Node.js
- Gemini integration with a deterministic demo fallback
- JSON demo storage, with PostgreSQL/Drizzle and Supabase integration paths
- Docker deployment files

## Run locally

Use Node.js 22 or a compatible newer version.

~~~bash
npm ci
npm run dev
~~~

Open http://localhost:3000.

~~~bash
npm run lint
npm run build
~~~

The default local demo uses sample data. See [Supabase setup](docs/SUPABASE_SETUP.md) for the database integration status and [deployment notes](docs/DEPLOYMENT.md) for hosting details.

## Deployment

The application includes an Express server and a Vite frontend. The repository includes a Dockerfile and Render configuration for a web service. A static-only upload of the Vite build will not run the API.

See the [deployment guide](docs/RECRUITER_DEPLOYMENT.md) for the recommended hosting path.

## Prototype scope

The statutory sources shown as MOCK use simulated data. Database migrations and integration code are included, but a live Supabase deployment has not been verified in this environment. External services require their own configuration. The prototype should not be treated as a production procurement system without further validation.
