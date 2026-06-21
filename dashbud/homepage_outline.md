# Homepage Outline — DRAFT

## Working Principles
- Lead with outcome, not technology
- Show the product (like Hex, Stripe) — product IS the proof
- Speak to business users first, technical users second
- Don't say "AI-powered" as a leading adjective — say what the AI enables
- Keep it tight — we're not Hex-sized yet, can't sustain a 20-section page
- One story through the page: connect → model → explore → share

---

## 1. HERO

### Headline
**Stop wrangling data. Start getting answers.**

### Subheadline (rotating — 3 variants, one per page load)
1. Dashbud leverages your company's data so everyone can be more effective.
2. Dashbud leverages your data expertise so you can get more done.
3. Dashbud frees your data team to work on novel questions, not report tickets.

### Offer line (static, below subheadline)
[TBD — the substantive "here's what it does" line. Something like: "Connect your data, model it through conversation, create reports and dashboards in minutes."]

### CTAs
- Primary: "Book a demo" or "Try it free" (TBD based on product access model)
- Secondary: "See how it works"

### Hero visual
Product screenshot or animation showing the core experience (Data Explorer conversation → chart output). Not abstract — show the actual product.

---

## 2. TRUST LINE (just below hero)
Short social proof strip. When available: customer logos, a single quantified claim, or a key testimonial. For now, could be "Built for companies running on legacy systems" or similar positioning statement.

---

## 3. THE PROBLEM (brief — 1 section)
Don't belabor this — the prospect already knows. But name it so they feel seen.

**Working direction:**
Your data lives in systems that were built for operations, not analytics. ERPs, databases, spreadsheets — full of answers nobody can get at without SQL skills, expensive BI tools, or hours in Excel.

(This is the "competence tax" / "fragility anxiety" framing from the offer framework, but stated as their situation, not our jargon.)

---

## 4. THE PRODUCT FLOW (replaces current "How It Works")
Four sections following the real product architecture. Each gets a headline, 2-3 sentences, and a product visual.

### 4a. Connect Your Data
- Upload files, connect databases directly, or sync from cloud sources like Google Sheets
- Smart data loading: intelligent type casting cleans messy data on the way in ("$2,000.00" → numeric, string dates → real dates)
- Full upload history — every import is tracked and can be rolled back
- **Visual:** data source connection screen / upload interface

### 4b. Model It Once
- Set up a Semantic Model through conversation — tell Dashbud what your data means
- No code, no YAML, no query language. The AI asks questions, you answer them.
- Clone, filter, and share models across teams — model once, branch for different needs
- **Visual:** semantic model / workspace interface, or the conversation where context is added

### 4c. Ask Questions, Get Answers
- Data Explorer: ask in plain English, get tables and charts
- Smart chart formatting — knows bar vs. line, handles time series, limits legends, picks the right visualization
- Parametrized queries: "Show me quarterly sales by region. Let me change the region." → instant interactive controls
- Reports are deterministic — the AI writes the query, then it's a traditional report. Stable, repeatable, trustworthy.
- **Visual:** Data Explorer conversation with a resulting chart (our version of Hex's demo)

### 4d. Share With Your Team
- Save any output to a dashboard. Drag, drop, configure.
- Share dashboards with stakeholders — some users may never touch the conversational interface, just consume the reports
- Controlled access: different users get different levels (data source, workspace, dashboard)
- Live-updating from live data sources
- **Visual:** a polished dashboard

---

## 5. KEY DIFFERENTIATORS (replaces current "Features")
Not a feature list — a set of 3-4 value statements that address the buyer's real concerns. Each gets a short headline + 1 paragraph + optional visual.

### 5a. No warehouse. No data team. No rip-and-replace.
Works with what you have. Upload CSVs from your ERP, connect directly to your database, or sync from Google Sheets. You don't need to centralize everything into a data lake first. You don't need to hire analysts. You don't need to change your existing systems.

### 5b. Your AI knows what your data means.
The Semantic Model is the difference between an AI that guesses and one that knows. You teach Dashbud your business context — what the columns mean, how the data relates, what the rules are — and every query is grounded in that understanding. No hallucinations. No guessing.
(This is our version of Hex's "trust meets insight" — but ours is built conversationally, not in YAML.)

### 5c. Accurate reports. Every time.
The AI writes the query. After that, it's a traditional report — deterministic, stable, repeatable. Smart chart formatting picks the right visualization automatically. You can modify, save, parametrize, and share. These aren't AI-generated suggestions — they're real reports from real data.

### 5d. Built for teams, not just analysts.
Clone a workspace, filter it for a team, share it. The sales team sees their numbers. The ops team sees theirs. The CEO gets the full picture. Dashboards go to stakeholders who never need to write a query. Everyone works from the same data foundation, with the right level of access.

---

## 6. SOCIAL PROOF / CASE HINT
When we have it: named customer quotes, outcome metrics, case studies.
For now: could be the Omega Molding story told briefly without naming them, or a "who this is for" section (companies on legacy ERPs, mid-market, PE portfolio companies).

---

## 7. SECURITY / TRUST NOTE (brief)
- The LLM never reads your raw data — only the schema and semantic model
- Data stays in your database (for direct connections) or in Dashbud's managed Postgres (for uploads)
- Full audit trail on uploads and appends

---

## 8. CTA / CLOSE
Repeat the primary CTA. Short closing line.

---

## Open Questions
- Hero headline needs workshopping — what's our "Financial infrastructure to grow your revenue"?
- Do we have product screenshots ready, or do we need to create them?
- Pricing page: update needed? Current tiers may be stale.
- "Book a demo" vs. "Try it free" — depends on current product access model
- Do we want a "How is this different from..." section? (vs Power BI, vs Claude, vs hiring an analyst)
- Blog post (LPBI) — link from homepage or separate revisit?
