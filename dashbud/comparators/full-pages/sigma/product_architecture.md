# Architecture | Sigma
_URL: https://www.sigmacomputing.com/product/architecture_
_Fetched: 2026-07-30T12:49:22_
_Meta: Sigma is a spreadsheet UI on top of your cloud data warehouse. Filters, group-bys, pivots, and formulas compile into SQL in your warehouse's dialect, run where the data lives, and return results to the browser._

## Headings
- **h1:** Architected for live warehouse data
  - **h2:** Architecture at a glance
  - **h2:** Under the hood
  - **h2:** From Data to Revenue and Operational Outcomes
  - **h2:** Enterprise-Grade Analytics for Sales & Ops Scale
  - **h2:** Fits into the rest of your stack
  - **h2:** Real customers, real workloads
  - **h2:** Related Resources
  - **h2:** Architecture FAQ
    - **h3:** Workbooks generate warehouse-optimized SQL
    - **h3:** You can attribute spend and tune from real usage.
    - **h3:** Drive access from the warehouse, Sigma, or both
    - **h3:** You pay for queries. Not curiosity.
    - **h3:** Sigma's Query Engine (caching tiers + Alpha Query)
    - **h3:** Query History (generated SQL, execution path, request IDs)
    - **h3:** Set up PrivateLink / Private Service Connect
    - **h3:** Does every click run a warehouse query?
    - **h3:** What is warehouse-native architecture?
    - **h3:** How do you keep warehouse compute from getting out of hand?
    - **h3:** Can we see the actual SQL Sigma is generating?
    - **h3:** What does “inside the warehouse boundary” mean?
    - **h3:** What does “zero-copy” mean?
    - **h3:** How do roles / RLS / CLS work?
    - **h3:** What does "private connectivity" actually mean here?
    - **h3:** What about data freshness?
    - **h3:** Where does AI processing run in Sigma?

## Content

connect to the data platforms you already operate on
Architected for live warehouse data
Sigma is a spreadsheet UI on top of your cloud data warehouse. Filters, group-bys, pivots, and formulas compile into SQL in your warehouse's dialect, run where the data lives, and return results to the browser.
Live query only (no extracts)
Run directly on your warehouse, not a separate data store. Control caching and refresh so teams get speed without losing freshness.
Spreadsheet actions compile into SQL
Work in a spreadsheet UI while Sigma generates optimized SQL behind the scenes. Inspect the SQL, execution path, and timing details when you need to troubleshoot.
Governance stays at the warehouse boundary
Access is enforced at query time with warehouse roles like OAuth or service accounts. Add platform permissions plus audit logs for who changed what.
Architecture at a glance
Execute everything inside the warehouse boundary.
When anyone opens a workbook, Sigma plans what data needs to be fetched and compiles operations into machine-optimized SQL.
Sigma then decides the best execution path, whether it's cached results, in-browser calculations, or pushdown to the warehouse.
Warehouse-native execution
All AI processing runs on your cloud data warehouse compute.
Inherited security
AI respects existing row-level security and permissions.
Deterministic outputs
Reproducible results with consistent behavior.
End-to-end lineage
Full visibility into data transformations and AI operations.
Under the hood
See the parts architects ask about: compilation, execution paths, governance boundaries, and what you can measure.
Transformation
Workbooks generate warehouse-optimized SQL
Sigma translates spreadsheet operations into SQL on the fly. Switch statements become CASE logic, moving averages become window functions, and pivots compile to your warehouse's dialect.
Query History shows the generated SQL for every element, with timing breakdowns and request IDs for warehouse tuning.
Inspect Query History
Execution paths
You can attribute spend and tune from real usage.
Sigma exposes query behavior including queue time, Sigma runtime, warehouse runtime, and result fetch time, plus admin usage dashboards and audit logs.
EXPLORE WAREHOUSE USAGE TEMPLATES
Governance & Roles
Drive access from the warehouse, Sigma, or both
Sigma can run as the user (OAuth) or as a service account, and optionally map users/teams to warehouse roles. Or you can define access rules in Sigma.
DATA ACCESS OVERVIEW
Execution Paths
You pay for queries. Not curiosity.
Not every click should wake your warehouse. Sigma's hybrid query engine finds the cheapest path that still returns the right answer, starting in the browser and escalating to the warehouse only when it has to.
01
Reuse what's already in the browser session. If the result is in hand, there's no roundtrip and no warehouse work.
02
Recombine data already loaded in the browser. Re-sorts, filters, and pivots run locally, still no warehouse hit.
03
Fingerprint the query structure and map it to a warehouse query ID. If it's run before and your platform caches results, Sigma fetches the cached result by ID, without storing your data in Sigma.
04
Back at the warehouse, its own result cache can still answer without recomputing. Most platforms hold cached results up to ~24 hours, depending on determinism and changes.
05
Only now does compute run. Sigma pushes optimized SQL and merges work, so a full page of tables, charts, and pivots takes fewer warehouse hits instead of one per element.
06
Your data never leaves your warehouse. For repeat-heavy logic, materialize expensive datasets into reusable tables and refresh on a schedule, so fresh doesn't have to mean expensive.
Read the decision tree + caching tiers
From Data to Revenue and Operational Outcomes
Sigma supports the core workflows where sales performance, capacity, and execution determine growth.
Input Tables
Materialization
Predefined Metrics
Write back to the warehouse to annotate, adjust, or contribute data.
Edit data in Sigma. Write it back to the warehouse.
Add rows or update values in a Sigma table UI
Persist changes to a warehouse table (INSERT / UPDATE / DELETE)
Downstream models and dashboards reflect updates immediately
LEARN ABOUT INPUT TABLES
Precompute expensive logic when it makes sense.
Precompute expensive transformations and query the output table.
Persist results as a warehouse table instead of recomputing each query
Speed up downstream dashboards and app workflows
Keep logic consistent anywhere it’s reused
ABOUT MATERIALIZATION
Reuse metrics you already define.
If your team standardizes metrics in dbt, Sigma can query the dbt Semantic Layer so builders aren't redefining business logic in five different places.
Enterprise-Grade Analytics for Sales & Ops Scale
Sigma is built for business teams that need flexibility without sacrificing governance or performance.
Visit Trust Center
Zero-copy query model
Sigma doesn't require you to duplicate warehouse tables into a separate store to get interactivity. Results can be reused via cache paths instead of persisting a separate copy.
Private connectivity (AWS/Azure/GCP)
Support for PrivateLink / Private Service Connect patterns when your security team wants to keep traffic off the public internet.
Auth or service account
Run per-user (OAuth) or via a service account. Choose what fits your governance model and auditing requirements.
Role-aware access control
Dynamically map users/teams to warehouse roles so row/column policies are enforced at query time.
Audit logs for admin events
Track key admin activities (logins, permission changes, connection changes, and more) for operational visibility.
Compliance artifacts in the Trust Center
SOC 2 Type II, ISO/IEC 27001, GDPR/CCPA posture, and other reports live in one place for review.
SOC 2
ISO/IEC 27701
GDPR
CCPA
Fits into the rest of your stack
Sigma connects to your warehouse, and it also plays well with the systems around it whether its catalog, transformation, monitoring, or reverse ETL.
Transformation
Reuse standardized metrics and keep business logic centralized.
Catalog
Let users discover governed tables and definitions where they already look.
Monitoring
Keep an eye on pipeline and data quality issues that impact downstream analysis.
Activation
Operationalize curated outputs from the warehouse into downstream tools.
See our partner integrations
Real customers, real workloads
From insight to action—powered by the warehouse.
Slide 1 of 5
Customer Story
700+
Active users
Days to Hours
In time savings
"I think the biggest value driver for Sigma is that you're not using specialized Python developers to analyze billion row records anymore. You're just adding an Excel user."
Han Zhang
Senior Vice President, Blackstone
Read the Story
Customer Story
10+
New capabilities introduced
50+
Data sources flowing into Snowflake hourly
"Post-Sigma, real-time dashboards and automated data pipelines improved decision-making speed by 40%. This shift led to a 15% increase in revenue from optimized campaigns."
Read the Story
Customer Story
75%
Employee adoption
80%
Reduction in reporting time
Yamaha Motor Finance replaced spreadsheets and manual reporting with Sigma’s governed, cloud-native platform. See how they transformed FP&A, enabled self-service, and scaled financial modeling with Snowflake and Sigma.
Read the Story
Customer Story
Discover how RightRev, a pioneer in automated revenue recognition, overcame data challenges and improved user experience by integrating Sigma’s advanced analytics, enabling seamless reporting and empowering finance teams to work smarter.
Jagan Reddy
CEO, RightRev
Read the Story
Customer Story
80%
Decrease in manual reporting
Days to minutes
Drop in time to insight
Discover how Scribe’s workflow AI platform scaled its data culture with Sigma — cutting reporting time by 80% and empowering every team with self-service insights.
Read the Story
Related Resources
Sigma's Query Engine (caching tiers + Alpha Query)
A technical walkthrough of the execution lanes: browser cache, Alpha Query, results cache via query ID, materialization, and warehouse cache behavior.
Learn more
Query History (generated SQL, execution path, request IDs)
How to inspect what Sigma generated, where it ran (browser vs warehouse/cache/materialized), and the timing breakdown you'll use when tuning.
Learn more
Set up PrivateLink / Private Service Connect
Step-by-step guides for AWS, Azure, and GCP private connectivity patterns.
Learn more
Architecture FAQ
The questions that usually come up once someone starts mapping Sigma into their warehouse and governance model.
Does every click run a warehouse query?
What is warehouse-native architecture?
How do you keep warehouse compute from getting out of hand?
Can we see the actual SQL Sigma is generating?
What does “inside the warehouse boundary” mean?
What does “zero-copy” mean?
How do roles / RLS / CLS work?
What does "private connectivity" actually mean here?
What about data freshness?
Where does AI processing run in Sigma?