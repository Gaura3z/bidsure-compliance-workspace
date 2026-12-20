# BidSure

**Procurement compliance review, from tender requirements to an officer’s decision.**

BidSure is a full-stack portfolio prototype that brings tender intake, bidder evidence, clause-level checks and review history into one workspace. Explore the sample workflow in under a minute using the tour below.

![BidSure dashboard with creation action](docs/screenshots/annotated/01-dashboard.png)

## Product tour

<table>
<tr>
<td width="50%" valign="top"><strong>01 · Dashboard</strong><br>See the review queue and start a tender.<br><a href="docs/screenshots/annotated/01-dashboard.png"><img src="docs/screenshots/annotated/01-dashboard.png" alt="Dashboard with arrow pointing to Create New Tender"></a></td>
<td width="50%" valign="top"><strong>02 · Tenders</strong><br>Filter packages and open a workbench.<br><a href="docs/screenshots/annotated/02-tenders.png"><img src="docs/screenshots/annotated/02-tenders.png" alt="Tender inventory with workbench action marked"></a></td>
</tr>
<tr>
<td width="50%" valign="top"><strong>03 · Compliance matrix</strong><br>Inspect clause status, evidence and source labels.<br><a href="docs/screenshots/annotated/03-evaluation.png"><img src="docs/screenshots/annotated/03-evaluation.png" alt="Compliance matrix with evidence action marked"></a></td>
<td width="50%" valign="top"><strong>04 · Audit trail</strong><br>Search the recorded activity timeline.<br><a href="docs/screenshots/annotated/04-audit.png"><img src="docs/screenshots/annotated/04-audit.png" alt="Audit timeline with search marked"></a></td>
</tr>
<tr>
<td width="50%" valign="top"><strong>05 · Source adapters</strong><br>See how simulated sources are labeled.<br><a href="docs/screenshots/annotated/05-adapters.png"><img src="docs/screenshots/annotated/05-adapters.png" alt="Source gateway with mock mode marked"></a></td>
<td width="50%" valign="top"><strong>06 · Tender creation</strong><br>Enter package details and review clauses before publishing.<br><a href="docs/screenshots/annotated/06-create-tender.png"><img src="docs/screenshots/annotated/06-create-tender.png" alt="Tender creation form with next step marked"></a></td>
</tr>
<tr>
<td width="50%" valign="top"><strong>07 · AI findings</strong><br>Review the explanation and supporting checks.<br><a href="docs/screenshots/annotated/07-findings.png"><img src="docs/screenshots/annotated/07-findings.png" alt="Findings view with verification action marked"></a></td>
</tr>
</table>

Screenshots show an earlier local demo capture with sample data. The current findings view summarizes the selected submission’s recorded results. The arrows and captions are annotations.

## Workflow

1. Browse a tender and open its evaluation workbench.
2. Compare requirements with recorded evidence and source provenance.
3. Review findings and request clarification or record an officer decision.
4. Inspect the activity timeline.

AI suggestions are advisory. The officer remains responsible for decisions.

## Architecture

```mermaid
flowchart LR
  UI[React + Vite] --> API[Express API]
  API --> Rules[Compliance rules and AI provider]
  API --> Store[Storage layer]
  Store --> JSON[Local JSON demo]
  Store -. optional .-> PG[PostgreSQL via Drizzle]
  API --> Docs[Document processing]
  Docs -. optional .-> Cloud[External storage and OCR]
  API --> Mock[Simulated statutory sources]
```

## Stack

| Layer | Technology |
| --- | --- |
| Interface | React, TypeScript, Vite, Tailwind CSS |
| API | Node.js, Express |
| Persistence | JSON by default, optional PostgreSQL with Drizzle |
| AI | Configurable OpenAI/Gemini providers with deterministic fallback |
| Documents | Local storage by default, optional Supabase or Google Cloud adapters |
| Hosting | Docker, Render web service |

## Run locally

Use Node.js 22 or newer.

```bash
npm ci
npm run dev
```

Open [localhost:3000](http://localhost:3000). The default demo uses sample data and JSON persistence. For a production build locally

```bash
npm run lint
npm run build
npm start
```

Copy `.env.example` to `.env` only when configuring optional integrations. Keep real values outside version control. On Windows, use a checkout path without `#` if Vite’s development scanner fails.

## Deployment

The recommended demo host is a [Render Docker web service](https://render.com/docs/docker). It runs the Express API and serves the built frontend together. See [deployment instructions](docs/DEPLOYMENT.md) and [database setup](docs/SUPABASE_SETUP.md).

Netlify can host the static frontend. Running the complete application there requires adapting the API to functions and moving persistent storage and document processing to suitable external services. See [Netlify Functions](https://docs.netlify.com/build/functions/overview/).

## Prototype boundaries

- Statutory sources use simulated records. Selecting a mode does not establish a live government integration.
- Without configured AI providers, the app uses deterministic fallback behavior.
- PostgreSQL and cloud document storage are optional integration paths. Live Supabase schema and migrations require verification before use.
- JSON and local uploads on an ephemeral host can be lost on redeploy. Use durable storage for persistent demonstrations.
- Authentication, role-based access and audit guarantees require independent qualified review before any real procurement use.
