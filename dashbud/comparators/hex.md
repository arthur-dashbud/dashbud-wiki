Skip to main content
📊
 
AI analytics use case:
 how Mercor unlocked $100M in revenue
🪩
 
Come hang at Club Hex:
 June 16-17 at Databricks Data + AI Summit
🤯
 
Generative data apps:
 Gorgeous, interactive dashboards and apps you can build with just a prompt
📖
 
State of Data Teams 2026
 discover key insights from data leaders
🙏
 
It's just "Hex"!
 Not "HEX" or "Hex dot tech"
📊
 
AI analytics use case:
 how Mercor unlocked $100M in revenue
🪩
 
Come hang at Club Hex:
 June 16-17 at Databricks Data + AI Summit
🤯
 
Generative data apps:
 Gorgeous, interactive dashboards and apps you can build with just a prompt
📖
 
State of Data Teams 2026
 discover key insights from data leaders
🙏
 
It's just "Hex"!
 Not "HEX" or "Hex dot tech"
📊
 
AI analytics use case:
 how Mercor unlocked $100M in revenue
🪩
 
Come hang at Club Hex:
 June 16-17 at Databricks Data + AI Summit
🤯
 
Generative data apps:
 Gorgeous, interactive dashboards and apps you can build with just a prompt
📖
 
State of Data Teams 2026
 discover key insights from data leaders
🙏
 
It's just "Hex"!
 Not "HEX" or "Hex dot tech"
📊
 
AI analytics use case:
 how Mercor unlocked $100M in revenue
🪩
 
Come hang at Club Hex:
 June 16-17 at Databricks Data + AI Summit
🤯
 
Generative data apps:
 Gorgeous, interactive dashboards and apps you can build with just a prompt
📖
 
State of Data Teams 2026
 discover key insights from data leaders
🙏
 
It's just "Hex"!
 Not "HEX" or "Hex dot tech"
📊
 
AI analytics use case:
 how Mercor unlocked $100M in revenue
🪩
 
Come hang at Club Hex:
 June 16-17 at Databricks Data + AI Summit
🤯
 
Generative data apps:
 Gorgeous, interactive dashboards and apps you can build with just a prompt
📖
 
State of Data Teams 2026
 discover key insights from data leaders
🙏
 
It's just "Hex"!
 Not "HEX" or "Hex dot tech"
📊
 
AI analytics use case:
 how Mercor unlocked $100M in revenue
🪩
 
Come hang at Club Hex:
 June 16-17 at Databricks Data + AI Summit
🤯
 
Generative data apps:
 Gorgeous, interactive dashboards and apps you can build with just a prompt
📖
 
State of Data Teams 2026
 discover key insights from data leaders
🙏
 
It's just "Hex"!
 Not "HEX" or "Hex dot tech"
Platform
Solutions
Enterprise
Resources
Pricing
Log In
Products
Capabilities
AI & agents
Agentic workflows to empower your entire team
Explore all solutions
One connected system - infinite data answers
By team
Get started
Inspiration
Download
The Data Leader's Guide to AI Analytics
A practical roadmap for understanding and implementing AI to accelerate your data team and enable true self-service.
The AI Analytics Platform
where trust meets insight
Finally — anyone can get data insights grounded in the facts of their business. Hex has a flexible approach to context that earns trust without slowing you down.

Agentic data notebooks
Galactic Revenue Insights
Notebook
App builder
Share
Publish app
NexaCorp Revenue Overview
Add a description...
SQL cell
select quarter, product_line, region, customer_sector, revenue_usd
from galactic_sales.revenue
where quarter in ('Q1-2025', 'Q2-2025', 'Q3-2025')
quarter	product_line	region	customer_sector	revenue_usd
0	Q3-2025	Teleportation pads	Core Worlds	Defense	18200000
1	Q3-2025	Quantum drives	Core Worlds	Defense	16500000
2	Q3-2025	Wormhole initiators	Core Worlds	Defense	14800000
Revenue Trends by Product Line (Q1-Q3)
50
40
30
20
10
0
Q1
Q2
Q3
Python cell
import numpy as np

# Start from Q3 rows only
df_q3 = df[df["quarter"] == "Q3-2025"].copy()

# Repeat each row a few times to simulate multiple accounts per product/region/sector
REPEATS_PER_GROUP = 8  # tweak to control density
df_accounts = df_q3.loc[df_q3.index.repeat(REPEATS_PER_GROUP)].copy()

# Create a simple account id
df_accounts["account_id"] = (
    df_accounts["product_line"].str.replace(" ", "_").str.lower()
    + "-"
    + df_accounts.groupby("product_line").cumcount().astype(str)
)

# Split product-line revenue into pseudo account-level revenue with some noise
base_revenue = df_accounts["revenue_usd"] / REPEATS_PER_GROUP
df_accounts["account_revenue_usd"] = base_revenue * np.random.uniform(0.6, 1.4, size=len(df_accounts))

# Synthetic QoQ growth percentage for the scatter's Y-axis
df_accounts["qoq_revenue_growth_pct"] = np.random.uniform(-10.0, 30.0, size=len(df_accounts))

df_accounts
Account Revenue vs Growth (Q3)
25
20
15
10
5
0
0
10
20
30
40
50
Python cell
import pandas as pd

# Aggregate revenue by product line + region
df_q3 = df[df["quarter"] == "Q3-2025"]
df_region = (
    df_q3.groupby(["product_line", "region"], as_index=False)
      .agg(total_revenue=("revenue_usd", "sum"))
)

# Compute share of each region within a product line
df_region["pct_of_product"] = (
    df_region.groupby("product_line")["total_revenue"]
             .transform(lambda x: x / x.sum())
)

df_region
Galactic Revenue Distribution by Product Line (Q3)
Teleportation pads
Quantum drives
Wormhole initiators
Dark matter lasers
Temporal stabilizers
Anti-gravity generators
0%
20%
40%
60%
80%
100%
Python cell
# Aggregate revenue by product line + customer sector
df_sector = (
    df_q3.groupby(["product_line", "customer_sector"], as_index=False)
      .agg(total_revenue=("revenue_usd", "sum"))
)

# Compute share of each sector within a product line
df_sector["pct_of_product"] = (
    df_sector.groupby("product_line")["total_revenue"]
             .transform(lambda x: x / x.sum())
)

df_sector
Sector Revenue Mix by Product Line (Q3)
Teleportation pads
Quantum drives
Wormhole initiators
Dark matter lasers
Temporal stabilizers
Anti-gravity generators
0
20%
40%
60%
80%
100%
History
/
NexaCorp Revenue Insights
Can you show me NexaCorp's Q3 sales by product line?
I'll help you analyze NexaCorp's revenue by product line. I'll pull data from Q1-Q3 so you can compare trends over the last few quarters and see how Q3 fits into the broader pattern.
Thought for 23 seconds
NexaCorp revenue trends by product line
Here's what I found in the "nexacorp_sales" tables (powered by the Galactic Sales semantic model):

Teleportation pads — $42.3M
Quantum drives — $38.7M
Wormhole initiators — $33.1M
Dark matter lasers — $28.6M
Temporal stabilizers — $21.8M
Anti-gravity generators — $11.2M
Created Revenue by Product Line Over Time (Q1-Q3)
Created Account Revenue vs Growth (Q3)
I also created a chart showing revenue vs growth. Let me know if you'd like to break this down by region or customer sector.
Can you break this out by region too? I want to see how each product line performed across the Core Worlds, Mid-Rim, and Outer Rim.
I'll help you analyze NexaCorp's Q3 revenue by product line and region. Let me search for the most relevant data source.
Thought for 11 seconds
I found regional revenue data in the endorsed semantic model "NexaCorp: Galactic Sales Model." This model contains standardized region definitions (Core Worlds, Mid-Rim, Outer Rim) and pre-calculated revenue metrics, which is the best source for your question.

Let me create a grouped bar chart so you can compare regions within each product line:
Created Galactic Revenue Distribution by Product Line (Q3)
Quick insight: Core Worlds lead revenue for Teleportation pads and Quantum drives, while Wormhole initiators see a stronger mix from the Outer Rim.
Can you also show how revenue breaks down by customer sector?
I'll help you analyze NexaCorp's Q3 revenue by product line and customer sector. Let me search for the most relevant data source.
Thought for 17 seconds
I found customer sector data in the same NexaCorp: Galactic Sales Model. This includes standardized sector definitions (Defense, Commercial, Research, Government) and pre-calculated revenue metrics.

Let me compute the sector mix for each product line so you can compare buyer patterns.
Created Sector Revenue Mix by Product Line (Q3)
Quick insight: Defense drives most high-value product-line revenue, while Research over-indexes for Anti-gravity generators and Wormhole initiators.
Ask another question...
NexaCorp Galactic Warehouse
Conversational self-serve
NexaCorp product line performance (Q3)
Share
Continue in project
Can you show me NexaCorp's Q3 sales by product line?
I'll help you analyze NexaCorp's revenue by product line. I'll pull data from Q1-Q3 so you can compare trends over the last few quarters and see how Q3 fits into the broader pattern.
Thought for 23 seconds
NexaCorp revenue trends by product line
Here's what I found in the "nexacorp_sales" tables (powered by the Galactic Sales semantic model):

Teleportation pads — $42.3M
Quantum drives — $38.7M
Wormhole initiators — $33.1M
Dark matter lasers — $28.6M
Temporal stabilizers — $21.8M
Anti-gravity generators — $11.2M
Revenue by Product Line Over Time (Q1-Q3)
Explore
50
40
30
20
10
0
Q1
Q2
Q3
Account Revenue vs Growth (Q3)
Explore
25
20
15
10
5
0
0
10
20
30
40
50
I also created a chart showing revenue vs growth. Let me know if you'd like to break this down by region or customer sector.
Can you break this out by region too? I want to see how each product line performed across the Core Worlds, Mid-Rim, and Outer Rim.
I'll help you analyze NexaCorp's Q3 revenue by product line and region. Let me search for the most relevant data source.
Thought for 11 seconds
I found regional revenue data in the endorsed semantic model "NexaCorp: Galactic Sales Model." This model contains standardized region definitions (Core Worlds, Mid-Rim, Outer Rim) and pre-calculated revenue metrics, which is the best source for your question.

Let me create a grouped bar chart so you can compare regions within each product line:
Galactic Revenue Distribution by Product Line (Q3)
Explore
Teleportation pads
Quantum drives
Wormhole initiators
Dark matter lasers
Temporal stabilizers
Anti-gravity generators
0%
20%
40%
60%
80%
100%
Quick insight: Core Worlds lead revenue for Teleportation pads and Quantum drives, while Wormhole initiators see a stronger mix from the Outer Rim.
Ask another question...
NexaCorp Galactic Warehouse
Beautiful data apps
NexaCorp Revenue Overview
Edit
Share
NexaCorp Revenue Overview
Interactive breakdown of NexaCorp's revenue across product lines, regions, and customer sectors.
Summary
Regions
Customer Sectors
Product Lines
$175.7M
Total Q3 Revenue
9.7% vs last quarter
Mid-Rim
Top Growth Region
4.1% vs last quarter
Commercial
Highest Revenue Sector
3.0% vs last quarter
Product Line
All
Region
All
Customer Sector
All
Quarter
Q3
Explore
Revenue by Product Line Over Time (Q1-Q3)
50
40
30
20
10
0
Q1
Q2
Q3
Explore
Account Revenue vs Growth by Product Line
25
20
15
10
5
0
0
10
20
30
40
50
Explore
Revenue Mix by Customer Sector
Teleportation pads
Quantum drives
Wormhole initiators
Dark matter lasers
Temporal stabilizers
Anti-gravity generators
0
20%
40%
60%
80%
100%
Agent
Semantic
models
Rules &
guides
Endorsed
tables
Organization
context
Existing
analysis
Database
metadata
Suggestions
Use Hex from anywhere

Trusted by leading data companies
Hex customer: Reddit
Hex customer: Notion
Hex customer: Notion
"Our vision for Notion’s data team is that anyone, regardless of technical proficiency, is comfortable using data to answer their own questions – and Hex enables that."
Aks Nemana
Hex customer: Sierra
Hex customer: Anthropic
Hex customer: Lovable
Hex customer: Ramp
Hex customer: Ramp
"We like to embed Hex dashboards where teams work."
Ian Macomber
Hex customer: Rivian
Hex customer: Figma
Hex customer: Figma
"With Hex’s Notebook Agent, I never have to build another chart again? What a dream come true."
Rie McGiwer
Hex customer: Brex
Hex customer: Cursor
Hex customer: AWS
Hex customer: Sedgwick
Hex customer: StubHub
Hex customer: StubHub
"Hex has helped us empower business analysts to explore and dig into data on their own"
Meghana Reddy
Hex customer: Mercor
Hex customer: Mercor
"Hex’s Notebook Agent’s ability to build reports increases our operational speed — days into hours, which for our business, is millions of dollars."
Dhaval Patel
Hex customer: Thinking Machines
Hex customer: Vercel
Hex customer: Surge AI
Hex customer: Neo Financial
Hex customer: Neo Financial
"Hex’s Slack integration unlocked silos of data, in governed ways, increasing trusted answers and insights."
Brandon Rochon
Trusted AI workflows
for every data question
AI can answer almost any question. But in business, the only answers that matter are accurate ones. Most AI tools give you a response. Hex gives you a trusted answer, grounded in your organization’s data, context, and knowledge.

Understand and improve agent answers
Hex incorporates context from across your org to give you trusted answers on day 1. With full observability into how Hex’s agent is answering, and agents that improve context over time, Hex allows teams to govern analytics agents, and gets smarter the more people use it.

"As we replace a lot of legacy code with semantic models, Hex's authoring tool accelerates our journey to improve self-serve capabilites while lowering maintenance costs for the team."

uken-games-logo
Lisa S. Product Analytics Lead
Agent observability
Context Studio
Observability
Overview
Management
Suggestions
Endorsements
Guides
Models
Connections
All agents
All roles
All users
All topics
All warnings
All sources
Last 7 days
Agent conversations
461
Unique users
55
Warnings
12
Conversation volume
500
400
300
200
100
0
9/19
9/20
9/21
9/22
9/23
9/24
Top conversation topics
Revenue by Product Line
Sales Breakdown
Sector Analysis
Quarterly Trends
Product Comparisons
Sector Revenue
0
5
10
15
20
25
30
35
DATE	AGENT	PROMPT	TOPIC	WARNINGS	SOURCE	USER	ROLE
44 min ago	Notebook	How did revenue change across the Outer Rim compared to last quarter?	Revenue by Product Line		Hex	Luc Patton	Admin
1 hr ago	Threads	Which product lines saw the strongest Research-sector demand?	Sales Breakdown	User doubt	Slack	Eels Gulsen	Editor
2 hrs ago	Modeling	Help me define measures and dimensions for the Core Worlds semantic model.	Sector Analysis		MCP	Andrei Leesom	Explorer
3 hrs ago	Threads	Give me a breakdown of negative customer feedback in the Outer Rim this month.	Sector Revenue	Missing context	CLI	Andrei Leesom	Explorer
3 hrs ago	Threads	What are this quarter's top customer pain points in the Outer Rim?	Quarterly Trends		Hex	Andrei Leesom	Explorer
Semantic Model Workbench
Semantic Models
/
Galactic Sales Model
Publish
Files
galactic_sales
.yml
product_lines
.yml
M
regions
.yml
customer_sectors
.yml
rules
.yml
M
galactic_sales
.yml
product_lines
.yml
M
regions
.yml
customer_sectors
.yml
rules
.yml
M
# Semantic model for NexaCorp's galactic sales data.
# This is the top-level model the agent queries by default.

model: galactic_sales

source:
  # Warehouse table backing this semantic model
  table: galactic_sales.revenue
  primary_key: revenue_id

dimensions:
  # Logical dimensions exposed to the agent
  - product_line        # defined in product_lines.yml
  - region              # defined in regions.yml
  - customer_sector     # defined in customer_sectors.yml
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

  qoq_revenue_change:
    label: QoQ revenue change
    type: derived
    sql: total_revenue_usd.this_quarter - total_revenue_usd.prev_quarter
    format: currency
Trusted AI self-serve for the whole team
Anyone can ask a data question — in Hex, in Slack, or wherever they’re working via MCP — and get a trusted answer backed by the same context your analysts use.

"My favorite thing about Threads is that it writes out formulas for metrics and identifies any issues with the data...This is what I would expect an analyst would do."

pandadoc-logo
Hannah B. Data Product Manager
Slack
Avatar
Julia
4 min ago
@Hex can you show me NexaCorp's Q3 sales by product line?
☑️ 1
3 replies
Hex
4 min ago
Your question was sent to Hex! The answer will be posted here, but you can also follow along in Hex.
View in Hex
NexaCorp Q3 revenue trends by product line
Here's what I found in the “nexacorp_sales” tables (powered by the Galactic Sales semantic model):

Teleportation pads — $42.3M
Quantum drives — $38.7M
Wormhole initiators — $33.1M
Dark matter lasers — $28.6M
Temporal stabilizers — $21.8M
Anti-gravity generators — $11.2M
Revenue Trends by Product Line (Q1-Q3) (56 kB)
50
40
30
20
10
0
Q1
Q2
Q3
Let me know if you'd like to break this down by region or customer sector.
Threads
NexaCorp product line performance (Q3)
Share
Continue in project
Can you show me NexaCorp's Q3 sales by product line?
I'll help you analyze NexaCorp's revenue by product line. I'll pull data from Q1-Q3 so you can compare trends over the last few quarters and see how Q3 fits into the broader pattern.
Thought for 23 seconds
NexaCorp revenue trends by product line
Here's what I found in the "nexacorp_sales" tables (powered by the Galactic Sales semantic model):

Teleportation pads — $42.3M
Quantum drives — $38.7M
Wormhole initiators — $33.1M
Dark matter lasers — $28.6M
Temporal stabilizers — $21.8M
Anti-gravity generators — $11.2M
Revenue by Product Line Over Time (Q1-Q3)
Explore
50
40
30
20
10
0
Q1
Q2
Q3
Account Revenue vs Growth (Q3)
Explore
25
20
15
10
5
0
0
10
20
30
40
50
I also created a chart showing revenue vs growth. Let me know if you'd like to break this down by region or customer sector.
Can you break this out by region too? I want to see how each product line performed across the Core Worlds, Mid-Rim, and Outer Rim.
I'll help you analyze NexaCorp's Q3 revenue by product line and region. Let me search for the most relevant data source.
Thought for 11 seconds
I found regional revenue data in the endorsed semantic model "NexaCorp: Galactic Sales Model." This model contains standardized region definitions (Core Worlds, Mid-Rim, Outer Rim) and pre-calculated revenue metrics, which is the best source for your question.

Let me create a grouped bar chart so you can compare regions within each product line:
Galactic Revenue Distribution by Product Line (Q3)
Explore
Teleportation pads
Quantum drives
Wormhole initiators
Dark matter lasers
Temporal stabilizers
Anti-gravity generators
0%
20%
40%
60%
80%
100%
Quick insight: Core Worlds lead revenue for Teleportation pads and Quantum drives, while Wormhole initiators see a stronger mix from the Outer Rim.
Ask another question...
NexaCorp Galactic Warehouse

"If we didn’t have Hex, we might’ve left more than $100M on the table. That might even be an underestimate."
Dhaval P.

Account Lead


"AI can do almost everything for you in Hex. I use it to scaffold entire apps and help me debug SQL queries. It makes me 10x faster."
Tom C.

Principal Engineer

Build beautiful, interactive data apps with just a prompt
Build anything (a dashboard, a report, a presentation) on top of your real, governed data. Sharing is easy - and users can start new Threads right from your apps.

"We spend a lot of time investigating edge cases in metrics. Just today, Threads saved me having to dig into the cause of a metric issue and saved me 20 minutes."

brex
Sumeet M. Head of Data
Data apps & dashboards
NexaCorp Revenue Overview
Edit
Share
NexaCorp Revenue Overview
Interactive breakdown of NexaCorp's revenue across product lines, regions, and customer sectors.
Summary
Regions
Customer Sectors
Product Lines
$175.7M
Total Q3 Revenue
9.7% vs last quarter
Mid-Rim
Top Growth Region
4.1% vs last quarter
Commercial
Highest Revenue Sector
3.0% vs last quarter
Product Line
All
Region
All
Customer Sector
All
Quarter
Q3
Explore
Revenue by Product Line Over Time (Q1-Q3)
50
40
30
20
10
0
Q1
Q2
Q3
Explore
Account Revenue vs Growth by Product Line
25
20
15
10
5
0
0
10
20
30
40
50
Explore
Revenue Mix by Customer Sector
Teleportation pads
Quantum drives
Wormhole initiators
Dark matter lasers
Temporal stabilizers
Anti-gravity generators
0
20%
40%
60%
80%
100%
Agent
The easiest place to build complex analytical flows
For in-depth work, Hex gives you superpowers with an AI agent that writes queries, builds charts, and chains complex analyses — all in one workspace.

"With Hex's Notebook Agent, I never have to build another chart again? What a dream come true."

figma-logo
Molly Jane N. Senior Researcher
Notebook & App builder
Galactic Revenue Insights
Notebook
App builder
Share
Publish app
NexaCorp Revenue Overview
Add a description...
SQL cell
select quarter, product_line, region, customer_sector, revenue_usd
from galactic_sales.revenue
where quarter in ('Q1-2025', 'Q2-2025', 'Q3-2025')
quarter	product_line	region	customer_sector	revenue_usd
0	Q3-2025	Teleportation pads	Core Worlds	Defense	18200000
1	Q3-2025	Quantum drives	Core Worlds	Defense	16500000
2	Q3-2025	Wormhole initiators	Core Worlds	Defense	14800000
Revenue Trends by Product Line (Q1-Q3)
50
40
30
20
10
0
Q1
Q2
Q3
Python cell
import numpy as np

# Start from Q3 rows only
df_q3 = df[df["quarter"] == "Q3-2025"].copy()

# Repeat each row a few times to simulate multiple accounts per product/region/sector
REPEATS_PER_GROUP = 8  # tweak to control density
df_accounts = df_q3.loc[df_q3.index.repeat(REPEATS_PER_GROUP)].copy()

# Create a simple account id
df_accounts["account_id"] = (
    df_accounts["product_line"].str.replace(" ", "_").str.lower()
    + "-"
    + df_accounts.groupby("product_line").cumcount().astype(str)
)

# Split product-line revenue into pseudo account-level revenue with some noise
base_revenue = df_accounts["revenue_usd"] / REPEATS_PER_GROUP
df_accounts["account_revenue_usd"] = base_revenue * np.random.uniform(0.6, 1.4, size=len(df_accounts))

# Synthetic QoQ growth percentage for the scatter's Y-axis
df_accounts["qoq_revenue_growth_pct"] = np.random.uniform(-10.0, 30.0, size=len(df_accounts))

df_accounts
Account Revenue vs Growth (Q3)
25
20
15
10
5
0
0
10
20
30
40
50
Python cell
import pandas as pd

# Aggregate revenue by product line + region
df_q3 = df[df["quarter"] == "Q3-2025"]
df_region = (
    df_q3.groupby(["product_line", "region"], as_index=False)
      .agg(total_revenue=("revenue_usd", "sum"))
)

# Compute share of each region within a product line
df_region["pct_of_product"] = (
    df_region.groupby("product_line")["total_revenue"]
             .transform(lambda x: x / x.sum())
)

df_region
Galactic Revenue Distribution by Product Line (Q3)
Teleportation pads
Quantum drives
Wormhole initiators
Dark matter lasers
Temporal stabilizers
Anti-gravity generators
0%
20%
40%
60%
80%
100%
Python cell
# Aggregate revenue by product line + customer sector
df_sector = (
    df_q3.groupby(["product_line", "customer_sector"], as_index=False)
      .agg(total_revenue=("revenue_usd", "sum"))
)

# Compute share of each sector within a product line
df_sector["pct_of_product"] = (
    df_sector.groupby("product_line")["total_revenue"]
             .transform(lambda x: x / x.sum())
)

df_sector
Sector Revenue Mix by Product Line (Q3)
Teleportation pads
Quantum drives
Wormhole initiators
Dark matter lasers
Temporal stabilizers
Anti-gravity generators
0
20%
40%
60%
80%
100%
History
/
NexaCorp Revenue Insights
Can you show me NexaCorp's Q3 sales by product line?
I'll help you analyze NexaCorp's revenue by product line. I'll pull data from Q1-Q3 so you can compare trends over the last few quarters and see how Q3 fits into the broader pattern.
Thought for 23 seconds
NexaCorp revenue trends by product line
Here's what I found in the "nexacorp_sales" tables (powered by the Galactic Sales semantic model):

Teleportation pads — $42.3M
Quantum drives — $38.7M
Wormhole initiators — $33.1M
Dark matter lasers — $28.6M
Temporal stabilizers — $21.8M
Anti-gravity generators — $11.2M
Created Revenue by Product Line Over Time (Q1-Q3)
Created Account Revenue vs Growth (Q3)
I also created a chart showing revenue vs growth. Let me know if you'd like to break this down by region or customer sector.
Can you break this out by region too? I want to see how each product line performed across the Core Worlds, Mid-Rim, and Outer Rim.
I'll help you analyze NexaCorp's Q3 revenue by product line and region. Let me search for the most relevant data source.
Thought for 11 seconds
I found regional revenue data in the endorsed semantic model "NexaCorp: Galactic Sales Model." This model contains standardized region definitions (Core Worlds, Mid-Rim, Outer Rim) and pre-calculated revenue metrics, which is the best source for your question.

Let me create a grouped bar chart so you can compare regions within each product line:
Created Galactic Revenue Distribution by Product Line (Q3)
Quick insight: Core Worlds lead revenue for Teleportation pads and Quantum drives, while Wormhole initiators see a stronger mix from the Outer Rim.
Can you also show how revenue breaks down by customer sector?
I'll help you analyze NexaCorp's Q3 revenue by product line and customer sector. Let me search for the most relevant data source.
Thought for 17 seconds
I found customer sector data in the same NexaCorp: Galactic Sales Model. This includes standardized sector definitions (Defense, Commercial, Research, Government) and pre-calculated revenue metrics.

Let me compute the sector mix for each product line so you can compare buyer patterns.
Created Sector Revenue Mix by Product Line (Q3)
Quick insight: Defense drives most high-value product-line revenue, while Research over-indexes for Anti-gravity generators and Wormhole initiators.
Ask another question...
NexaCorp Galactic Warehouse
Loved by the
best data teams
Hex helps companies of all sizes do more with their data.

One place for insights
Notion made Hex the one place for everyone, from data science to CX and sales, to make decisions with data.

Read more
Scaling self-serve AI analytics
Mercor democratizes analysis across their org with Notebook Agent.

Read more
Lowering barriers to insight
Figma's team focuses on strategy over syntax using Hex's AI agents.

Read more
Breaking data silos
Neo drives insights right where they work using Threads and Slack integration.

Read more
Three G2 badges received by Hex for High Performer, Best Support, and Momentum Leader.
Users love Hex
Rated on G2 as an industry leader based on customer reviews. Check them out

Notion
"Our vision for Notion's data team is that anyone, regardless of technical proficiency, is comfortable using data to answer their own questions — and Hex enables that.”
Abhishek Modi
Abhishek Modi  Software Engineer at Notion

Instant integration
with the whole stack
Out-of-the-box connections and flexible APIs make setup a breeze.

Built for the warehouse
Hex has built-in connections to the most popular data warehouses, lakehouses, and databases. It’s easy to set up data connections, and securely share them with your team.

Learn more

dbt metadata, docs, & metrics
Hex has a deep integration with dbt, including automatically enriching schemas with dbt docs.

Learn more



Connect to your warehouse with oAuth
Leverage the permissions set up in your data warehouse, by authenticating with oAuth

Learn more


Git it together
Export your projects to GitHub or GitLab to create an audit trail.

Learn more



Orchestration
You can include Hex projects in DAGs in Airflow, Dagster, or Prefect.

Learn more
Hex API
Want to connect to something we haven't thought of? Use our powerful public API to write your own integrations.

Learn more
Getting started is easy.
Connect Hex to your data warehouse and do more with it immediately.

Check out all of our plans to fit your team or organization.

FAQ
What is Hex?
What is an AI Analytics Platform?
Who uses Hex?
Why do data teams switch to Hex?
Can business users access data without knowing SQL or Python?
How does Hex ensure AI answers are accurate and trustworthy?
How is Hex different from traditional BI tools like Tableau or Looker?
How is Hex different from just using ChatGPT or an AI assistant for data?
How is Hex different than other AI Analytics platforms?
How is Hex different than point solution analytics tools?
Can't find your answer here? Get in touch.

Made with
🧄
🍞
🥥
⛳
🤞
🔊
🎧
🍩
☕
🥟
🍺
🍰
🔮
🔒
🥖
🍷
🛌
💜
🥨
🛹
🍤
on 🌎.
Company
Careers
Customers
Solutions
Media kit
Newsroom
Platform
AI and agents
Agentic notebooks
Conversational self-serve
Context Studio
Hex CLI
Exploratory analysis
Embedded analytics
Data apps
Integrations
Changelog
Resources
Pricing
Switching to Hex
Enterprise
Docs
Blog
Events
Templates
Compare
Trust Center
Status
Connect
Contact sales
Request a demo
Technical support
LinkedIn
X (Twitter)
YouTube
© 2026 Hex Technologies Inc.
Privacy policy
Terms & conditions
Modern slavery statement
