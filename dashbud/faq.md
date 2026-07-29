# FAQ — Positioning & Objections

## "How is Dashbud different from Power BI / Tableau with an AI assistant (MCP)?"

An MCP (Model Context Protocol) lets you bolt a conversational AI layer onto an existing BI tool — so you can talk to Power BI instead of clicking around in it. But you still need Power BI set up and working first: the data model, the DAX measures, the report definitions. The MCP just puts a conversational layer on top of the same complexity. If Power BI was hard to use before, an MCP doesn't fix that.

Dashbud doesn't need that bolt-on because the conversational interface is the product, end to end. You don't set up a BI tool and then add an AI layer — the AI is how you set it up, how you model the data, how you query it, and how you build the outputs. There's no underlying Power BI to wrestle with.

**Short version:** MCP makes a hard tool talkable. Dashbud was built to be talked to from the start.

## "Why wouldn't I just upload my data to Claude?"

Claude can analyze a CSV. Dashbud manages an ongoing data operation.

Claude doesn't persist your data model between sessions. It doesn't track uploads and appends. It doesn't do intelligent type casting on messy fields. It doesn't give you role-based access so sales teams can't see each other's numbers. It doesn't produce dashboards you can share and interact with. It doesn't let you clone a data model for a specific analysis without polluting the shared one.

Claude is a conversation. Dashbud is infrastructure.

## "I already use Claude for reporting. I built a workflow that emails me daily reports."

That's great — and it works. You can even get Claude to write you a Python script that runs the same way every time. Deterministic, stable, repeatable.

The question is what happens next.

Who else on your team can modify that script when the requirements change? What happens when you need a different cut of the data on Tuesday and can't wait for the next cron run? What happens when your CEO wants to filter by region themselves? What happens when you hire someone new and they need access to different data than you? What happens when the source schema changes and the script breaks at 2am?

The answer isn't that Claude can't do it. The answer is that you become the infrastructure. You're the data team, the DevOps team, and the support desk.

**Short version:** Claude can build you a report. Dashbud gives your whole team a reporting platform.

## Draft copy: "Where Dashbud shines" (from GS presentation deck, July 2026)
_Retained here for reference. This was split into two slides: "Who is Dashbud for?" (business types) and "What Dashbud enables" (capabilities across types)._

- **Calculated KPIs:** e.g. "sales rep performance" – not just a single number, but a calculated KPI
- **Critical business rules:** e.g. "profit" is based on one or more accounting conventions; you can teach Dashbud preferred methodologies once and share this rule across your organization.
- **Legacy systems and complex tabular data sets:** Dashbud helps import dirty data formats automatically. Its PostgresDB backend is lightning-fast and optimized up to millions of rows.
- **Private, sensitive data:** Dashbud stores private data securely, and never stores data unnecessarily. Your data is yours. No AI agent ever views your data.

---

## "What about stochastic drift? How do I know I'm getting the same answer every time?"

Dashbud's AI writes a SQL query. After that, it's a traditional database query — deterministic, stable, repeatable. The same question gets the same answer every time because you're running the same SQL, not re-prompting an LLM.

If you're running reports through Claude or ChatGPT directly, you're re-running the prompt each time on fresh context. The LLM might interpret your data differently, change its aggregation logic, or silently drop edge cases. Over weeks and months, your reports can drift without you noticing.

With Dashbud, you can see the SQL, audit it, save it, and reuse it. It's your breadcrumb trail — stable and reviewable.
