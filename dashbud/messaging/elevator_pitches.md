# Dashbud — 30-Second Explanations

## The Core Story (what Arthur naturally gravitates to)

The natural pitch leads with the legacy ERP/EMR world:
- Companies running on big operational systems (ERPs, medical records, etc.) that have tons of data
- Getting useful reports out of that data is painful — Power BI and Tableau are hard to use, data lakes are expensive to build, and not everyone knows Python
- These companies either hire a data team (expensive), struggle with BI tools (frustrating), or live in Excel hell (fragile)
- Dashbud lets them get good reporting without any of that

### Proof points Arthur uses naturally
- Omega Molding: $50M framing supplier, IBM Informix ERP, modeled finances + warehouse ops
- PharmaCare: Evolytix client, pharma management for SNFs
- ADAPT: Evolytix client, regulated social service provider
- Jared Gettinger: COO of cleaning products company, ERP user, did a deep dive

---

## Draft Pitches by Audience

### Casual / Social (reunion, dinner party)
"You know how every company runs on these big software systems — ERPs, medical records, that kind of thing? They have tons of data in there, but getting useful reports out is a nightmare. You either need expensive tools that nobody can figure out, or you're stuck in Excel. We built a platform where you can just ask questions about your data in plain English and get real reports and dashboards — no SQL, no data team, no six-month implementation."

### Business Peer (advisor, potential partner)
"We're building an AI-powered BI platform for mid-market companies that are data-rich but analytics-poor. Think companies doing $10M-$100M on legacy ERPs — they have the data but can't get at it without a data team or expensive BI tools. Dashbud lets them upload their data or connect directly, we model it with AI assistance, and then anyone on the team can query it conversationally and build dashboards. We're seeing traction with companies on legacy ERPs like Informix, and in regulated industries like pharma services and social services."

### Prospect (ops leader, CFO)
"How much time does your team spend pulling data out of [their ERP] and building reports in Excel? We work with companies like yours where the data is there but getting answers out of it takes hours of manual work every month. Dashbud sits on top of your existing systems — you upload exports or connect directly — and lets your team ask questions and build reports conversationally. No SQL, no new tools to learn. We set up the data model once and your team is self-sufficient."

### Technical (developer, data person)
"It's a conversational BI platform. You connect data sources — direct DB connections or file uploads — we ingest into Postgres with intelligent type casting and cleaning. Then there's a semantic modeling layer where you define context, relationships, and business rules. Users query through a natural language interface that generates SQL against the semantic model, with smart chart rendering via ECharts. The interesting part architecturally is the semantic model clone-filter-share model — you model once, then branch for different teams or use cases."

### Investor
"The BI market is $30B+ but most mid-market companies can't use the tools — Power BI and Tableau require technical skills, data lakes are expensive, and AI chatbots don't understand business context. We've built a platform that combines data ingestion, AI-assisted semantic modeling, and conversational analytics. Companies upload their ERP exports or connect directly, we handle the data engineering, and their teams get self-service reporting in days, not months. We're seeing traction in the legacy ERP segment — $10M-$100M companies that are data-rich but analytics-poor."

### Private Equity (operating partner, portfolio ops)
"Your portfolio companies are sitting on legacy ERPs full of operational data that nobody can get at without consultants and spreadsheets. Every portco is a different system, a different mess. Dashbud lets you deploy analytics across a portfolio company in days — they upload their ERP exports or we connect directly, we model the data with AI assistance, and their teams can self-serve reports and dashboards immediately. No system replacement, no data team to hire, no disruption to operations. We did this with a $50M framing supplier running IBM Informix — modeled their finances and warehouse ops, then set up walled gardens so each sales team only sees their own numbers. The setup that would normally take a consulting engagement took days. And because our data model is cloneable, you could template the approach across similar portcos."

### Private Equity — shorter version
"PE firms improve ops at legacy companies but the data is always trapped in old systems. We let you get analytics out of your ERP — whether it's on SQL Server, exports to CSV, or something in between — no rip-and-replace, no data team, deployed in days. Model the data once, then clone and filter it for different teams. We're already doing this with a mid-market manufacturer on IBM Informix."

---

## What Resonates (from Arthur's experience)
- Legacy ERP pain is immediately understood — everyone knows these systems are hard to report on
- "Without hiring a data team" lands — it's a concrete cost/commitment people understand
- "Power BI and Tableau are hard to use" gets knowing nods
- Real stories (Omega, PharmaCare, ADAPT, Jared) give credibility
- The Excel hell framing connects — everyone has lived it or seen it

## What Might Need Work
- "AI-powered" can trigger skepticism — may need to be specific about what the AI does vs. hand-waving
- The semantic model / clone-filter-share story is powerful but hard to explain in 30 seconds
- How to position against "just use ChatGPT with my CSV" — the governance/sharing/persistence story
