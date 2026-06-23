# Hex Homepage — Annotated Structure

_Source: hex.tech, scraped June 2026. Annotations in [brackets]._

---

## Ticker Banner
[Scrolling horizontal ticker at the very top — casual, playful tone. Mix of content marketing, events, and brand personality.]

- AI analytics use case: how Mercor unlocked $100M in revenue
- Come hang at Club Hex: June 16-17 at Databricks Data + AI Summit
- Generative data apps: Gorgeous, interactive dashboards and apps you can build with just a prompt
- State of Data Teams 2026: discover key insights from data leaders
- It's just "Hex"! Not "HEX" or "Hex dot tech"

---

## Nav
Platform | Solutions | Enterprise | Resources | Pricing | Log In

**Sub-nav flyout:**
- AI & agents: "Agentic workflows to empower your entire team"
- "One connected system — infinite data answers"
- Download: "The Data Leader's Guide to AI Analytics" — *A practical roadmap for understanding and implementing AI to accelerate your data team and enable true self-service.*

---

## Hero

**Headline:** The AI Analytics Platform where trust meets insight

**Subheadline:** Finally — anyone can get data insights grounded in the facts of their business. Hex has a flexible approach to context that earns trust without slowing you down.

**CTAs:** Get started for free | Request a demo

---

## Product Demo Section 1: Agentic Data Notebooks

[Full interactive-looking notebook demo. NexaCorp "Galactic Sales" fictional dataset — sci-fi themed but structurally realistic. Shows SQL + Python + charts in a single workspace. The notebook has tabs: Notebook | App builder | Share | Publish app]

**SQL cell:**
```sql
select quarter, product_line, region, customer_sector, revenue_usd
from galactic_sales.revenue
where quarter in ('Q1-2025', 'Q2-2025', 'Q3-2025')
```

→ Table output, then "Revenue Trends by Product Line (Q1-Q3)" bar chart

**Python cell:**
```python
import numpy as np
# Simulates account-level revenue data from Q3
# Creates scatter: Account Revenue vs Growth (Q3)
```

→ Scatter chart output

**Python cell:**
```python
# Aggregates revenue by product line + region
# Computes share of each region within a product line
```

→ "Galactic Revenue Distribution by Product Line (Q3)" — 100% stacked bar

**Python cell:**
```python
# Aggregates revenue by product line + customer sector
# Computes share of each sector within a product line
```

→ "Sector Revenue Mix by Product Line (Q3)" — 100% stacked bar

[The notebook ALSO shows a conversation history sidebar — the same analysis done via natural language:]

**User:** Can you show me NexaCorp's Q3 sales by product line?

**Hex:** I'll help you analyze NexaCorp's revenue by product line. I'll pull data from Q1-Q3 so you can compare trends over the last few quarters and see how Q3 fits into the broader pattern. *Thought for 23 seconds.*

Here's what I found in the "nexacorp_sales" tables (powered by the Galactic Sales semantic model):
- Teleportation pads — $42.3M
- Quantum drives — $38.7M
- Wormhole initiators — $33.1M
- Dark matter lasers — $28.6M
- Temporal stabilizers — $21.8M
- Anti-gravity generators — $11.2M

*Created Revenue by Product Line Over Time (Q1-Q3)*
*Created Account Revenue vs Growth (Q3)*

I also created a chart showing revenue vs growth. Let me know if you'd like to break this down by region or customer sector.

**User:** Can you break this out by region too? I want to see how each product line performed across the Core Worlds, Mid-Rim, and Outer Rim.

**Hex:** *Thought for 11 seconds.* I found regional revenue data in the endorsed semantic model "NexaCorp: Galactic Sales Model." This model contains standardized region definitions (Core Worlds, Mid-Rim, Outer Rim) and pre-calculated revenue metrics, which is the best source for your question.

*Created Galactic Revenue Distribution by Product Line (Q3)*

Quick insight: Core Worlds lead revenue for Teleportation pads and Quantum drives, while Wormhole initiators see a stronger mix from the Outer Rim.

**User:** Can you also show how revenue breaks down by customer sector?

**Hex:** *Thought for 17 seconds.* I found customer sector data in the same NexaCorp: Galactic Sales Model. This includes standardized sector definitions (Defense, Commercial, Research, Government) and pre-calculated revenue metrics.

*Created Sector Revenue Mix by Product Line (Q3)*

Quick insight: Defense drives most high-value product-line revenue, while Research over-indexes for Anti-gravity generators and Wormhole initiators.

---

## Product Demo Section 2: Conversational Self-Serve

[Same NexaCorp data, but now shown in two interfaces: Slack and "Threads" (in-app chat)]

### Slack integration
**Julia:** @Hex can you show me NexaCorp's Q3 sales by product line?

**Hex:** Your question was sent to Hex! The answer will be posted here, but you can also follow along in Hex. *[View in Hex]*

NexaCorp Q3 revenue trends by product line: [same results as above, with embedded chart]

### Threads (in-app)
[Same conversation flow as above, but in Hex's own conversational UI]

**Tagline:** Trusted AI self-serve for the whole team. Anyone can ask a data question — in Hex, in Slack, or wherever they're working via MCP — and get a trusted answer backed by the same context your analysts use.

**Testimonial:** "My favorite thing about Threads is that it writes out formulas for metrics and identifies any issues with the data...This is what I would expect an analyst would do." — Hannah B., Data Product Manager, PandaDoc

---

## Product Demo Section 3: Beautiful Data Apps

[Same NexaCorp data, now rendered as a polished interactive dashboard]

### Dashboard: "NexaCorp Revenue Overview"
- BANs: $175.7M Total Q3 Revenue (9.7% vs last quarter) | Mid-Rim Top Growth Region (4.1%) | Commercial Highest Revenue Sector (3.0%)
- Filters: Product Line | Region | Customer Sector | Quarter
- Charts: Revenue by Product Line Over Time | Account Revenue vs Growth | Revenue Mix by Customer Sector

**Tagline:** Build beautiful, interactive data apps with just a prompt. Build anything (a dashboard, a report, a presentation) on top of your real, governed data. Sharing is easy — and users can start new Threads right from your apps.

**Testimonial:** "We spend a lot of time investigating edge cases in metrics. Just today, Threads saved me having to dig into the cause of a metric issue and saved me 20 minutes." — Sumeet M., Head of Data, Brex

---

## Context Architecture Diagram

[Visual showing what feeds the AI agent:]

Agent ← Semantic models ← Rules & guides ← Endorsed tables ← Organization context ← Existing analysis ← Database metadata

**Tagline:** Suggestions — Use Hex from anywhere

---

## Trust & Observability Section

**Headline:** Trusted AI workflows for every data question

AI can answer almost any question. But in business, the only answers that matter are accurate ones. Most AI tools give you a response. Hex gives you a trusted answer, grounded in your organization's data, context, and knowledge.

**Sub-section:** Understand and improve agent answers. Hex incorporates context from across your org to give you trusted answers on day 1. With full observability into how Hex's agent is answering, and agents that improve context over time, Hex allows teams to govern analytics agents, and gets smarter the more people use it.

**Testimonial:** "As we replace a lot of legacy code with semantic models, Hex's authoring tool accelerates our journey to improve self-serve capabilities while lowering maintenance costs for the team." — Lisa S., Product Analytics Lead, Uken Games

### Agent Observability Dashboard
[Shows a monitoring interface:]
- 461 agent conversations | 55 unique users | 12 warnings
- Conversation volume chart (time series)
- Top conversation topics (bar chart): Revenue by Product Line, Sales Breakdown, Sector Analysis...
- Table: Date | Agent | Prompt | Topic | Warnings | Source | User | Role

### Semantic Model Workbench
[Shows YAML-based model editor:]
```yaml
model: galactic_sales
source:
  table: galactic_sales.revenue
  primary_key: revenue_id
dimensions:
  - product_line
  - region
  - customer_sector
  - quarter
metrics:
  total_revenue_usd:
    label: Total revenue
    type: sum
    sql: revenue_usd
    format: currency
  avg_revenue_per_deal:
    label: Avg revenue per deal
    type: derived
    sql: total_revenue_usd / count_distinct(revenue_id)
    format: currency
```

---

## Social Proof — Customer Logos & Testimonials

**Headline:** Trusted by leading data companies

[Logo bar: Reddit, Notion, Sierra, Anthropic, Lovable, Ramp, Rivian, Figma, Brex, Cursor, AWS, Sedgwick, StubHub, Mercor, Thinking Machines, Vercel, Surge AI, Neo Financial]

**Testimonials (distributed throughout page, collected here):**

- "Our vision for Notion's data team is that anyone, regardless of technical proficiency, is comfortable using data to answer their own questions — and Hex enables that." — Aks Nemana, Notion
- "We like to embed Hex dashboards where teams work." — Ian Macomber, Ramp
- "With Hex's Notebook Agent, I never have to build another chart again? What a dream come true." — Rie McGiwer, Figma
- "Hex has helped us empower business analysts to explore and dig into data on their own." — Meghana Reddy, StubHub
- "Hex's Notebook Agent's ability to build reports increases our operational speed — days into hours, which for our business, is millions of dollars." — Dhaval Patel, Mercor
- "Hex's Slack integration unlocked silos of data, in governed ways, increasing trusted answers and insights." — Brandon Rochon, Neo Financial
- "If we didn't have Hex, we might've left more than $100M on the table. That might even be an underestimate." — Dhaval P., Account Lead [Mercor]
- "AI can do almost everything for you in Hex. I use it to scaffold entire apps and help me debug SQL queries. It makes me 10x faster." — Tom C., Principal Engineer
- "Our vision for Notion's data team is that anyone, regardless of technical proficiency, is comfortable using data to answer their own questions — and Hex enables that." — Abhishek Modi, Software Engineer, Notion

---

## Case Studies

**Headline:** Loved by the best data teams. Hex helps companies of all sizes do more with their data.

- **One place for insights** — Notion made Hex the one place for everyone, from data science to CX and sales, to make decisions with data.
- **Scaling self-serve AI analytics** — Mercor democratizes analysis across their org with Notebook Agent.
- **Lowering barriers to insight** — Figma's team focuses on strategy over syntax using Hex's AI agents.
- **Breaking data silos** — Neo drives insights right where they work using Threads and Slack integration.

G2 badges: High Performer, Best Support, Momentum Leader

---

## Integrations

**Headline:** Instant integration with the whole stack. Out-of-the-box connections and flexible APIs make setup a breeze.

- **Built for the warehouse** — connections to popular data warehouses, lakehouses, and databases
- **dbt metadata, docs, & metrics** — deep integration, automatically enriching schemas with dbt docs
- **Connect with oAuth** — leverage permissions from your data warehouse
- **Git it together** — export to GitHub or GitLab for audit trail
- **Orchestration** — include Hex projects in DAGs (Airflow, Dagster, Prefect)
- **Hex API** — public API for custom integrations

---

## FAQ (collapsed)
- What is Hex?
- What is an AI Analytics Platform?
- Who uses Hex?
- Why do data teams switch to Hex?
- Can business users access data without knowing SQL or Python?
- How does Hex ensure AI answers are accurate and trustworthy?
- How is Hex different from traditional BI tools like Tableau or Looker?
- How is Hex different from just using ChatGPT or an AI assistant for data?
- How is Hex different than other AI Analytics platforms?
- How is Hex different than point solution analytics tools?

---

## Footer CTA

**Headline:** Getting started is easy. Connect Hex to your data warehouse and do more with it immediately.

Check out all of our plans to fit your team or organization.

---

*Made with 🧄🍞🥥⛳🤞🔊🎧🍩☕🥟🍺🍰🔮🔒🥖🍷🛌💜🥨🛹🍤 on 🌎.*
