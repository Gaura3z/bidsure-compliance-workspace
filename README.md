# BidSure

**AI-assisted bid compliance workspace for procurement teams**

BidSure is an SIH 2026 prototype that brings tender requirements, bidder evidence, compliance findings and officer decisions into one workspace. The interface uses sample procurement data and clearly marks simulated statutory sources.

![BidSure product tour](docs/screenshots/00-product-tour.png)

## Product screenshots

Captured from the running local application using sample data. Select any image to view it at full size.

<table>
<tr>
<td width="50%" valign="top"><strong>Dashboard</strong><br>Track tender metrics and the priority review queue.<br><a href="docs/screenshots/01-dashboard.png"><img src="docs/screenshots/01-dashboard.png" alt="Dashboard" width="100%"></a></td>
<td width="50%" valign="top"><strong>Tender inventory</strong><br>Browse tender records and open evaluations.<br><a href="docs/screenshots/02-tenders.png"><img src="docs/screenshots/02-tenders.png" alt="Tender inventory" width="100%"></a></td>
</tr>
<tr>
<td width="50%" valign="top"><strong>Compliance matrix</strong><br>Compare requirements, evidence and findings.<br><a href="docs/screenshots/03-evaluation.png"><img src="docs/screenshots/03-evaluation.png" alt="Compliance matrix" width="100%"></a></td>
<td width="50%" valign="top"><strong>AI findings</strong><br>Review the explanation behind demo recommendations.<br><a href="docs/screenshots/07-findings.png"><img src="docs/screenshots/07-findings.png" alt="AI findings" width="100%"></a></td>
</tr>
<tr>
<td width="50%" valign="top"><strong>Audit trail</strong><br>Inspect recorded activity across the workflow.<br><a href="docs/screenshots/04-audit.png"><img src="docs/screenshots/04-audit.png" alt="Audit trail" width="100%"></a></td>
<td width="50%" valign="top"><strong>Source adapters</strong><br>View simulated statutory source integrations.<br><a href="docs/screenshots/05-adapters.png"><img src="docs/screenshots/05-adapters.png" alt="Source adapters" width="100%"></a></td>
</tr>
<tr>
<td width="50%" valign="top"><strong>Create a tender</strong><br>Walk through the tender creation form.<br><a href="docs/screenshots/06-create-tender.png"><img src="docs/screenshots/06-create-tender.png" alt="Create a tender" width="100%"></a></td>
</tr>
</table>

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
