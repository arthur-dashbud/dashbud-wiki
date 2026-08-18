---
title: "Elevator Pitches v2 — By Business Type and Persona"
visibility: private
---

# Elevator Pitches v2

Restructured from audience-based (casual, investor, PE) to business type + persona. Each pitch can be adapted in tone for the context — the content stays the same whether you're at a dinner party or a board meeting.

---

## By Business Type

### Mid-market company (ERP / multi-system)

"Your company runs on an ERP and a handful of other platforms. The data's all in there, but getting a report means either asking the one person who knows the system or spending hours in Excel. Dashbud connects directly to your databases — SQL Server, Oracle, Postgres — or imports your existing exports. You teach it your business rules through conversation, and then anyone on the team can ask questions and get real answers. No data team, no six-month implementation."

*Proof points: Omega Molding ($80M manufacturer, IBM Informix ERP, modeled finances + warehouse ops in days). Jared Gettinger (COO, cleaning products, ERP deep dive).*

### Multi-site / roll-up operation

"You've got multiple locations or acquired businesses, each running a different system. Right now getting a consolidated view means someone pulling exports from each one and stitching them together. Dashbud connects to all of them, you build the data model once, then clone and filter it per site. Each location sees only their numbers. Same structure, different data. When you add a new site, you template the approach — days, not a consulting engagement."

*Proof point: Omega walled gardens (sales teams each seeing only their own data). Evolytix multi-POS reporting (8 configurations, one model).*

### Regulated industry (healthcare, pharma, financial services)

"You need operational analytics — revenue by provider, visit trends, payer mix — but your data has strict access requirements. Most analytics tools, especially AI tools, want to process your raw data. Dashbud doesn't. The AI reads your schema and writes queries, but never sees a patient record or a financial detail. Every calculation is auditable SQL. You get the reporting without the compliance risk."

*Proof points: PharmaCare (pharma management for SNFs). ADAPT (regulated social service provider — don't mention by name publicly). Healthcare practice scenario from Who It's For page.*

---

## By Persona

### The data wonk

"You're the person who ends up pulling the exports because you're the one who can. You clean the data, build the spreadsheet, and by the time you get to the actual analysis you've already burned half a day on plumbing. Dashbud handles the ingestion and cleaning automatically — type casting, date parsing, deduplication. You define the business rules once through conversation. After that, the analysis starts where your skills actually matter."

*Key pain: the friction tax. Hours of wrangling before analysis starts. The real problem is before the analysis, not during it.*

### The overstretched data team

"Your team has three people and a queue that never empties. Half the tickets are urgent exec requests, the other half are one-off questions that could be self-service if you had time to build the infrastructure. Dashbud is that infrastructure. Connect the data, model it once, and let the rest of the organization ask their own questions. You stop being the bottleneck and start doing the work that actually compounds."

*Key pain: triaging between urgent requests, migration projects, and the self-service layer they can't get to. Every new question flows through them.*

### The ops leader / CFO

"You run reports every week from systems that weren't built for reporting. Dashbud sits on top of your ERP, your database, your spreadsheets — and gives you accurate answers from clean data without the manual work. You check your dashboard every morning without asking anyone. You spot the problem before the meeting, not during it."

*Key pain: dependency on others for numbers they need to do their job. Waiting for the export, waiting for the analysis.*

### The executive / board member

"You need the numbers, not the process. Dashbud gives you live dashboards and reports without asking someone to pull them. The numbers are trustworthy because they come from the same governed data model the whole organization uses. Interactive, up to date, and auditable."

*Key pain: not having numbers when they need them, not trusting the numbers they get.*

---

## Universal elements (use in any pitch)

**What resonates (from Arthur's experience):**
- Legacy ERP pain is immediately understood
- "Without hiring a data team" lands — concrete cost/commitment
- "Power BI and Tableau are hard to use" gets knowing nods
- Real stories give credibility
- The Excel hell framing connects — everyone has lived it

**Handle with care:**
- "AI-powered" can trigger skepticism — be specific about what the AI does (writes queries from schema, not "analyzes your data")
- The semantic model clone-filter-share story is powerful but needs more than 30 seconds. Save for the second sentence, not the opener.
- "Just use ChatGPT" objection: the answer is governance, sharing, persistence, and privacy — it's a system vs. a script

---

## Quick reference: what goes where

| Context | Lead with | Business type | Persona |
|---------|-----------|---------------|---------|
| Dinner party | Mid-market (most relatable) | — | Data wonk (Arthur's own experience) |
| Business advisor | Mid-market | — | Overstretched data team |
| Prospect meeting (ops) | Their specific type | Ops leader | — |
| Prospect meeting (data) | Their specific type | Data wonk or data team | — |
| Investor pitch | Mid-market + regulated | — | — |
| PE operating partner | Multi-site / roll-up | — | — |
