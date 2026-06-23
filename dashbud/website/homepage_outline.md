# Homepage Outline — DRAFT v3

## Working Principles
- Lead with outcome, not technology
- Show the product — product IS the proof
- Speak to business users first, technical users second
- Don't say "AI-powered" as a leading adjective — say what the AI enables
- Keep it tight — we're not Hex-sized yet
- Full-width sections, not tile grids (exception: personas)
- Follow Omni's structural pattern: hero → demo → features → trust → personas → speed → CTA

---

## 1. HERO

### Headline
**AI-powered analytics that scales**

### Subheadline (rotating — 3 variants)
1. Dashbud leverages your company's data so everyone can be more effective.
2. Dashbud leverages your data expertise so you can get more done.
3. Dashbud frees your data team to work on novel questions, not report tickets.

### CTAs
- Primary: "Try Dashbud free" → signup flow (corporate email capture)
- Secondary: "Book a demo" → Calendly

### Hero visual
Product screenshot carousel showing different levels of scale. Each slide: title, description, 1-3 images.
- **Spreadsheets:** Load files from disk or cloud sources like Google Sheets
- **Databases:** Connect directly to any data resource
- **Mission-critical platforms:** Connect to ERP, EMR, POS via APIs or process exports

(SaaS platforms slide deferred until API connectors are live)

---

## 2. CONVERSATIONAL DEMO STRIP

Replaces the old "Explanation / Lost Promise" section. Shows a condensed Data Explorer interaction — static screenshots styled to feel like a live conversation.

**Flow:** Ask a question → See results (chart + table) → Refine → Parametrize

Example using Forge & Frame or Orders+Geo data:
- "Show me quarterly revenue by channel" → bar chart
- "Break that down by region" → grouped chart
- "Parametrize region" → interactive controls appear

This is our version of Omni's Ask → Refine → Summarize → Follow up demo. Compact, visual, no text walls.

---

## 3. FEATURE PILLARS

Four full-width alternating sections following the product flow. Each: headline + short copy + product screenshot (left/right alternating).

### 3a. Connect Any Data Source
**Headline:** Connect your data — no warehouse required

Upload spreadsheets, connect directly to databases, or sync from cloud sources like Google Sheets. Smart data loading handles type casting, date parsing, and currency formatting automatically. Every import is versioned and can be rolled back.

No data lake. No ETL pipeline. No migration project. Just connect what you have and start working.

### 3b. Model Your Data Through Conversation
**Headline:** Teach Dashbud what your data means

Set up a Semantic Model by telling Dashbud about your data in plain language — what the columns mean, how tables relate, what the business rules are. No code, no configuration files, no query language.

Model once, then clone and customize for different teams or projects. Your sales team gets their view. Finance gets theirs. Each workspace carries only the context it needs.

### 3c. Explore and Analyze
**Headline:** Ask questions in plain English. Get real answers.

Type a question into the Data Explorer and get back tables, charts, and insights grounded in your semantic model. The AI writes the query, then produces a deterministic report — stable, accurate, and repeatable.

Smart chart formatting picks the right visualization automatically. Parametrize any dimension for interactive controls.

### 3d. Share With Everyone
**Headline:** Dashboards and reports for your whole team

Save any output to a dashboard. Share with stakeholders who may never touch the conversational interface — they just see polished, live-updating reports. Control access at every level.

Some users build. Some users explore. Some users just read the dashboard every Monday morning.

---

## 4. TRUST & GOVERNANCE

Single full-width section, not tiles. Brief and confident.

**Headline:** Built for trust. Designed for privacy.

The AI never reads your raw data — it works from your schema and semantic model to write queries, which run against your data directly. Reports are deterministic: once generated, they don't change or drift. Every data import is tracked with full version history.

Your data stays in your database or in Dashbud's managed infrastructure. We don't share it with third parties and we don't use it for AI training.

---

## 5. PERSONAS

Three cards — the one place tiles work. Each card: role title + 2-3 sentences.

**Headline:** Built for the people who actually use the data

**Operations & Finance Leaders**
You run reports every week from systems that weren't built for reporting. Dashbud sits on top of your ERP, your database, your spreadsheets — and gives you answers without the manual work.

**Data-Savvy Teams**
You know your data better than anyone. Dashbud lets you model that knowledge once and share it across the organization — so you stop fielding one-off requests and start enabling self-service.

**Executives & Stakeholders**
You need the numbers, not the process. Dashbud gives you live dashboards and reports without having to ask someone to pull them. Interactive, up to date, and trustworthy.

---

## 6. SPEED TO VALUE

Single full-width section. Brief.

**Headline:** Start getting answers in minutes, not months.

No six-month implementation. No data warehouse to build first. No training curriculum. Connect a data source, model it through conversation, and start asking questions. Most teams are up and running in days.

---

## 7. SOCIAL PROOF

Placeholder for now. When available: customer logos, named testimonials, case study links.

Current: "Trusted by operations teams, finance leaders, and growing companies." (moves here from just-below-hero position — Omni puts social proof lower)

---

## 8. BLOG / CONTENT LINK

Small card or banner linking to "The Lost Promise of Business Intelligence" — not the full content block. Just a teaser:

"Read our take on why traditional BI hasn't delivered — and what's different now." → /blog/the-lost-promise-of-bi

---

## 9. BOTTOM CTA

**Headline:** Get started today

**Sub:** Connect your data and start building reports in minutes — not months.

- Primary: "Try Dashbud free"
- Secondary: "Book a demo"

---

## Open Questions
- Product screenshots needed for hero carousel, demo strip, and feature pillars
- Pricing page: update needed?
- FAQ section before bottom CTA? (Omni does this)
- Named AI agent? (Competitors have them: Spotter, Zoe, Blobby)
