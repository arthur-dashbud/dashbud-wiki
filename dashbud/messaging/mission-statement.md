---
title: "Dashbud Mission Statement — Working Draft"
visibility: private
---

# Dashbud Mission Statement — Working Draft

Working document for MKT-55. Structure: universal convictions + who we're building for first.

---

## Part 1: What We Believe

### 1. Business data has come a long way, but access is still uneven

Businesses and their people today have 10–100x more data than they did a generation ago, and some organizations have done remarkable things with it: clean shared resources, embedded analysts on every team, ML pipelines surfacing insights and feeding automated processes. It's an incredible story.

But for many companies, the data landscape is still challenging and bottlenecked. Getting at the numbers you need means filing a ticket with the data team, getting special access from IT, or spending hours pulling exports and cleaning them up. The data lives across multiple systems in different formats with different conventions. Before anyone can do analysis, someone has to get the data out, make it usable, and keep it governed.

### 2. AI can help, but requires a system, not just an agent

An AI agent can write you a script to pull from an API and answer a question or deliver a report. But reliable, shared analytics requires more: multiple data source connections, shared business rules, governed access. The free-for-all model that we all avoid for people doesn't work better with agents, but worse. Managed self-service — centralized data, federated analysis — works well, and AI makes it affordable for organizations that could never justify the costs it used to entail.

### 3. AI should be applied from the bottom up

AI's role in analytics follows a hierarchy. First, encode data semantics and business rules. Second, apply that knowledge to answer questions with accurate, sourced analysis. These two levels deliver immediate, verifiable impact. Higher levels — synthetic reports, autonomous analysis, decision-making — are real possibilities, but each requires more oversight and carries more risk.

### 4. Privacy and security must be encoded in architecture, not just policy

If AI never touches your raw data, you don't need to trust it not to train on or leak your data. Agents should in the first instance serve as a translation layer turning business questions into correct queries based on metadata and business rules, not inspecting row-level data. Higher-level AI data-analysis roles may be valuable, but they are best not mixed in with your core data access infrastructure.

---

## Part 2: Who We're Building For

### Mid-market companies

Companies doing $10M–$500M that have real data across multiple systems — an ERP, a CRM, a handful of SaaS platforms, some spreadsheets — but no data team to bring it all together. They've been told to buy Tableau or Power BI, and maybe they did, but without someone to set it up and maintain it, the tool sits underused. They need the whole stack: ingestion, cleaning, modeling, and an interface anyone on the team can use.

### Multi-site and roll-up operations

A company with many locations, or a roll-up that's acquired several businesses running different systems. Each site has its own data, its own conventions, its own mess. The need is to build a data model once and then branch it — same structure, different data, with each site or division seeing only what's theirs. Dashbud's clone-filter-share model is built for exactly this.

### Regulated industries

Medical providers, pharma, financial services. In these sectors, data access isn't just about convenience — it's a compliance requirement. Who sees what, how it's governed, and where the AI fits in the chain all have regulatory weight. Privacy as architecture matters here in a concrete, auditable way.

### Two personas who feel this most

**The data wonk.** Every mid-market company has at least one: not a data professional, but the person who ends up with special access to APIs, databases, or the company's BI tool because they're good with data. They pull exports, clean them up, and finish the job in Excel or Jupyter. They're effective but they're paying a friction tax on every question — hours of data wrangling before the real analysis can start. Dashbud handles the ingestion, cleaning, and modeling so the work starts where their skills actually add value.

**The overstretched data team.** A small team — two, three, four people — constantly triaging between urgent executive requests, long-running warehouse migration projects, and the self-service facility they're trying to build but never get time for. The queue never empties because every new question goes through them. Dashbud is the self-service layer they can't get around to building: connect the data, model it once, and let the rest of the organization ask their own questions.

---

## Notes

- The convictions flow logically: #1 defines the problem scope, #2 says what kind of solution it requires, #3 says how AI should be applied within that solution, #4 is the design constraint that keeps it honest.
- The "who" section is where the elevator pitch specificity lives. The convictions are durable; the audience focus can evolve as the product grows.
- "Data-rich but analytics-poor" is a useful anchor phrase for the mid-market segment.
- Avoid: "the promise was never wrong" and other recycled phrases. Avoid leading with straw men about what other people get wrong. State what's true.
