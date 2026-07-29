---
title: "Epicor ERP Systems (Kinetic, Prophet 21, Legacy)"
visibility: private
---

# Epicor ERP Systems: Connectivity Research

**Platforms covered:** Epicor Kinetic (formerly ERP 10), Prophet 21, legacy Vantage/Vista/E9
**Target context:** Mid-market PE portfolio companies (50-500 employees, $10M-$500M revenue), especially manufacturing and distribution
**Dashbud relevance:** Epicor is one of the most common ERPs in mid-market manufacturing. Epicor serves 23,000+ customers across 150 countries with 2.3 million daily users — primarily manufacturers, distributors, and wholesalers in automotive, aerospace, medical devices, and industrial machinery. High overlap with Dashbud's target market.

---

## 1. Database Layer

### Epicor Kinetic (current platform, formerly ERP 10/E10)

- **Database engine:** Microsoft SQL Server. Kinetic is built on .NET and uses SQL Server as its sole database backend. Cloud deployments run on Azure SQL.
- **Architecture:** Three-tier (application server, middleware/services layer, SQL Server database). The application server exposes REST API endpoints; the database holds all transactional and master data.
- **Schema:** Epicor's SQL Server database uses a well-structured schema with recognizable table names (e.g., `OrderHed`, `OrderDtl`, `PartTran`, `Customer`, `Part`). Header/detail table splits are standard (Hed/Dtl naming convention). The schema is documented by Epicor and widely discussed in user forums.
- **Direct SQL access (on-premises):** SQL Server is directly accessible with standard SQL Server drivers (ODBC, JDBC, ADO.NET). However, Epicor explicitly warns that writing to the database (UPDATE/INSERT/DELETE) can void your product warranty and corrupt data. Read-only access for reporting is common and widely practiced, though not officially endorsed as a primary reporting path.
- **Direct SQL access (cloud):** Epicor offers a **read-only database replica** for cloud customers. This is a near-real-time replicated copy of the production database hosted in Azure SQL. Customers connect via ODBC or Azure Data Studio using SQL Server credentials (server addresses like `erpus-read08.epicorsaas.com`). This is an add-on — customers must contact their account manager to provision it.
- **REST API:** Epicor Kinetic has a full REST API following OData v4 standards. All business objects, BAQs, processes, reports, and Epicor Functions are exposed as REST endpoints. API keys and user-based authentication control access. The API supports v1 and v2, with v2 recommended for new integrations.

### Epicor Prophet 21 (distribution ERP)

- **Database engine:** Microsoft SQL Server. P21 has always been SQL Server-based.
- **Architecture:** Three-tier (application, middleware, database). Built on HTML5/Angular JS frontend with SQL Server backend.
- **Direct SQL access:** Prophet 21 has an "open SQL Server database" — Epicor explicitly markets this as a feature, stating it "enables you to access all of your data and export it to any off-the-shelf data analysis tool." This is notably more permissive than Kinetic's stance on direct DB access.
- **Schema:** Normalized SQL Server schema. Well-documented table structures.

### Legacy Epicor Versions (Vantage, Vista, E9)

- **Database engine:** Progress OpenEdge. This is the critical difference from modern Epicor — older versions (Vantage 8.x, Vista 8.x, Epicor 9/E9) run on Progress OpenEdge, a proprietary database, NOT SQL Server.
- **Migration path:** Upgrading from Progress-based versions to Kinetic requires a full database conversion from OpenEdge to SQL Server. Vantage 8 requires a two-step migration: Vantage 8 -> Epicor 9 -> Epicor 10/Kinetic. Vista and E9 can migrate directly to E10/Kinetic, but the Progress-to-SQL conversion is still required.
- **Dashbud implication:** Any customer still on Vantage/Vista/E9 with Progress OpenEdge cannot use Dashbud's SQL Server connector. These customers would need the CSV export pipeline. However, the installed base on Progress is shrinking rapidly (see cloud-only timeline below).

### On-Premises End-of-Life Timeline

Epicor announced in January 2026 that all on-premises development is ending:
- **Final on-prem feature release:** Kinetic version 2028.1 (January 2028)
- **Active Support (fixes, security, support):** Through December 31, 2029
- **Sustaining Support (limited):** From 2030 onward
- **Cloud-only future:** All new features for Kinetic, Prophet 21, and BisTrack are now developed exclusively for Epicor Cloud

This means the installed base will increasingly be on Azure SQL (cloud), where the read-only replica is the access path, rather than on-prem SQL Server with direct access.

---

## 2. Realistic Connectivity Path

### Connectivity Rating Matrix

| Epicor Variant | Direct SQL | REST API | Export/Import | ETL Middleware | **Recommended for Dashbud** |
|---|---|---|---|---|---|
| **Kinetic (on-prem)** | Yes — SQL Server, read-only | Yes — OData v4, full coverage | CSV export from BAQs/reports | CData, Fivetran (via API) | **Direct SQL Server connection** |
| **Kinetic (cloud)** | Yes — read-only replica (add-on) | Yes — OData v4 | CSV export from BAQs/reports | CData, Fivetran (via API) | **Direct SQL Server connection** (via read-only replica) or **REST API** |
| **Prophet 21 (on-prem)** | Yes — SQL Server, openly accessible | Limited | CSV export | Fivetran has a connector | **Direct SQL Server connection** |
| **Prophet 21 (cloud)** | Via read-only replica (if available) | Yes | CSV export | Fivetran | **Direct SQL Server connection** or **CSV export** |
| **Legacy (Vantage/Vista/E9)** | No — Progress OpenEdge | No | CSV export from reports | Custom extraction | **CSV export** |

### Detailed Assessment

**Kinetic on-premises — the best case.** Since Dashbud already supports SQL Server, connecting to an on-prem Kinetic database is straightforward. The customer provides SQL Server credentials with read-only access to the Epicor database. This is a common pattern — many Epicor customers already give their reporting tools (SSRS, Power BI) read access to the SQL Server instance. The main consideration is that Epicor warns against writing to the database, but read-only access for reporting is widely practiced and carries no warranty risk.

**Kinetic cloud — viable with the read-only replica.** Epicor's cloud offering provisions a near-real-time read-only replica of the production database in Azure SQL. Dashbud can connect to this using standard SQL Server credentials over ODBC/TDS. The customer needs to request this from their Epicor account manager (it's an add-on, pricing not publicly listed). Once provisioned, it's a standard SQL Server connection from Dashbud's perspective.

**Prophet 21 — equally straightforward.** P21's SQL Server database is openly accessible by design. Epicor markets this as a feature. Dashbud connects the same way as any SQL Server database.

**Legacy Progress-based systems — CSV pipeline only.** Customers still running Vantage, Vista, or E9 on Progress OpenEdge need the same CSV export pipeline used for other legacy systems (the Omega Molding pattern: export to CSV -> Google Drive -> Dashbud auto-append). The good news is this installed base is actively shrinking as Epicor pushes cloud migration.

**REST API — a future option.** The Kinetic REST API (OData v4) is comprehensive and well-documented. Building an API connector would give Dashbud a named "Epicor" integration. However, direct SQL Server access is simpler and more performant for analytics workloads. The API is better suited for real-time, transactional integrations rather than bulk reporting queries. For now, SQL Server direct is the recommended path.

---

## 3. What Users Actually Do

### Reporting methods in the wild

Based on Epicor community forums, vendor documentation, and integration vendor marketing:

**SSRS (SQL Server Reporting Services)** is the most common reporting tool for Epicor 10/Kinetic on-premises. Epicor ships with SSRS integration built in, and many standard reports are SSRS-based. However, SSRS is limited to predefined report templates — it's not exploratory analytics.

**Business Activity Queries (BAQs)** are Epicor's built-in query tool. BAQs let users:
- Build queries against the Epicor database using a visual designer (no SQL required)
- Export results to Excel/CSV
- Expose queries as REST API endpoints (OData)
- Power Epicor dashboards within the application
- Feed SSRS reports

BAQs are the primary way most Epicor users interact with their data for ad-hoc reporting. They're powerful but limited to the Epicor UI context — they don't produce the kind of cross-system, interactive dashboards that a BI tool provides.

**Direct SQL queries** are common among more technical Epicor administrators and consultants. Community forums show widespread use of SQL Server Management Studio (SSMS) for data validation, troubleshooting, and custom report development. Multiple blog posts and forum threads document common SQL queries against Epicor tables (e.g., "5 Easy Microsoft SQL Queries for Epicor Data Validation").

**Excel exports** remain the most universal method. Users export from BAQs, SSRS reports, or direct SQL queries into Excel for further analysis. This is the lowest-common-denominator approach and the one most mid-market manufacturers default to.

**DMT (Data Migration Tool)** can also be used for BAQ-based exports via command line, enabling scheduled/automated data extracts (e.g., `DMT.exe -Export -BAQ="CustomerExport" -Target="C:\CustExport.csv"`).

**Power BI** is increasingly used with Epicor, but the integration is not seamless:
- On-prem: users connect Power BI directly to SQL Server (works well for simple queries, but performance issues with complex BAQs across large datasets)
- Cloud: users connect via the read-only replica or use the REST API (OData) to pull BAQ results
- Community advice: for heavy reporting workloads, use incremental refresh, limit date ranges, and consider a staging database/data warehouse rather than hitting the production DB directly

### The PE portfolio company angle

Mid-market manufacturers running Epicor are a core Dashbud target:
- Likely running Kinetic (E10) on-premises — cloud migration underway but many are still on-prem
- May have a part-time IT person or rely on an Epicor VAR (Value Added Reseller) for system administration
- Reporting = BAQ exports to Excel, maybe SSRS for standard reports, probably no BI tool
- The controller or operations manager is the power user, not a data analyst
- Direct SQL Server access is almost certainly already configured (for SSRS, backup tools, etc.)
- **Dashbud can connect to their existing SQL Server instance with minimal setup** — this is the key differentiator vs. the CSV pipeline needed for other legacy ERPs

### Licensing and permission considerations

- **On-prem SQL Server access:** Included — the customer owns the SQL Server instance. No additional Epicor licensing needed for read-only DB access.
- **Cloud read-only replica:** Add-on service — customer must request from Epicor account manager. Pricing not publicly disclosed.
- **REST API access:** Available to all Kinetic users. API keys are configured within the Epicor application. No additional licensing for standard API access, though rate limits may apply for cloud deployments.

---

## 4. Competitor and ETL Tool Claims

### BI Tools

| Tool | Epicor Kinetic | Epicor Prophet 21 | Notes |
|------|---------------|-------------------|-------|
| **Power BI** | Via SQL Server (on-prem) or ODBC to read-only replica (cloud). Also via OData/REST to BAQs. CData offers a dedicated Power BI connector. No native first-party "Epicor" connector in Power BI. | Via SQL Server direct. | Power BI is the most commonly used BI tool with Epicor, but the connection is always through generic SQL Server or OData — not a named Epicor connector. |
| **Tableau** | Via CData ODBC driver for Epicor Kinetic. Tableau Bridge enables live connections to on-prem or cloud Epicor data. No native first-party connector. | Via SQL Server ODBC. | CData is the go-to middleware. |
| **ThoughtSpot** | No Epicor connector. ThoughtSpot now supports direct connections to SQL Server, MySQL, PostgreSQL, Oracle, and SAP HANA — so it CAN connect to Epicor's underlying SQL Server database. But there is no Epicor-specific connector or schema knowledge. | No Epicor connector (SQL Server connection possible). | ThoughtSpot can reach the database but offers zero Epicor context — users face thousands of cryptic table names with no business logic. |
| **Sigma** | No Epicor connector. Sigma now supports SQL Server 2022/Azure SQL, MySQL, and PostgreSQL — so it CAN connect to Epicor's underlying SQL Server database. But there is no Epicor-specific connector or schema knowledge. | No Epicor connector (SQL Server connection possible). | Same as ThoughtSpot — raw SQL Server access is possible but with no Epicor-specific understanding. |

**Key insight:** No major BI tool has a native, first-party Epicor connector. Power BI comes closest because it can connect to SQL Server natively (which happens to be Epicor's database), but there's no "Epicor" button in Power BI's connector gallery. ThoughtSpot and Sigma can now connect to SQL Server directly, but they have no Epicor-specific schema knowledge — users would be dropped into a raw database with thousands of cryptic table names (e.g., `OrderHed`, `PartTran`, `ShipDtl`) and no business context. Without understanding Epicor's header/detail table conventions, custom field patterns, and UD table structures, the connection alone doesn't translate into usable analytics.

### ETL and Middleware Tools

| Tool | Epicor Kinetic | Epicor Prophet 21 | Notes |
|------|---------------|-------------------|-------|
| **CData** | Yes — ODBC, JDBC, ADO.NET drivers for Epicor Kinetic. Also CData Sync for automated replication to any warehouse. | Via SQL Server drivers. | CData is the dominant third-party connector vendor for Epicor. Connects via REST API, not direct SQL. |
| **Fivetran** | No dedicated Kinetic connector listed. | **Yes** — fully managed Prophet 21 connector. | Fivetran's P21 connector extracts data and loads to warehouses with a navigable schema. No Kinetic equivalent. |
| **Precog** | Yes — enterprise ELT platform with Epicor ERP support. | Unknown. | Makes Epicor data available in warehouses and BI tools. |
| **Informatica** | Via CData JDBC driver for Epicor Kinetic in Informatica Cloud. | Via SQL Server. | Not a native connector — relies on CData. |
| **Alteryx** | Via CData ODBC driver. | Via SQL Server ODBC. | Not a native connector. |

**Key insight:** CData dominates the Epicor integration middleware space. Fivetran has a Prophet 21 connector but NOT a Kinetic connector — a notable gap. Most ETL paths for Kinetic go through either CData (API-based) or direct SQL Server replication. This means the ETL landscape is thin, and most customers are either doing direct SQL or manual exports.

---

## 5. Dashbud Implications

### What to build vs. what to recommend

| Epicor Variant | Dashbud Strategy | Effort | Priority |
|---|---|---|---|
| **Kinetic (on-prem)** | Already works — SQL Server connector | Zero | **High** — mention prominently in marketing |
| **Kinetic (cloud)** | Works via read-only replica — SQL Server connector | Zero (customer must provision replica) | **High** — document the setup steps |
| **Prophet 21** | Already works — SQL Server connector | Zero | **High** — mention in marketing |
| **Legacy (Vantage/Vista/E9)** | CSV export -> Google Drive -> auto-append pipeline | Zero (existing capability) | Medium — shrinking installed base |
| **Future: REST API connector** | Build a named "Epicor" integration via OData v4 | Medium | Lower priority than direct SQL (which already works) |

### Marketing messaging

**What we can honestly say:**
- "Connect directly to Epicor Kinetic and Prophet 21 via SQL Server" (true, works today — this is Dashbud's existing capability)
- "Works with Epicor Cloud via the read-only database replica" (true, standard SQL Server connection)
- "Import data from legacy Epicor versions via CSV" (true, works today via CSV upload / Google Drive auto-append)
- "No ETL pipeline required — connect directly to your Epicor database" (true — ThoughtSpot/Sigma can also connect to SQL Server now, but have no Epicor schema knowledge)

**What we should NOT say:**
- "Native Epicor connector" (we connect via SQL Server, not an Epicor-specific integration)
- "Works with all Epicor versions" (misleading — Progress OpenEdge versions require CSV export)

**What the data source panel could say:**
- Under direct connections: "SQL Server (including Epicor Kinetic, Prophet 21)"
- Under file import: "CSV import from any system — including legacy Epicor versions"

### The competitive angle

This is one of Dashbud's strongest ERP connectivity stories:

1. **Epicor sits on SQL Server — which Dashbud already supports.** Unlike Sage (ProvideX), Oracle EBS (Oracle DB), or SAP (HANA), there's no exotic database to contend with. Dashbud can connect today with zero new development.

2. **ThoughtSpot and Sigma can connect to the raw SQL Server database, but have no Epicor-specific schema knowledge.** Users would face thousands of cryptic table names with no business context — and for a mid-market manufacturer with 100 employees and no data team, making sense of Epicor's header/detail table conventions, UD fields, and cross-module joins without guidance is a non-starter.

3. **Power BI can connect via SQL Server** but requires significant setup, DAX expertise, and doesn't offer the natural language query experience. Power BI + Copilot is the closest competitor for this use case.

4. **The cloud migration wave is an opportunity.** As Epicor pushes all customers to cloud (on-prem ends 2028-2029), more customers will have the read-only replica available. Dashbud should document the cloud connection path clearly.

5. **Epicor's mid-market manufacturing base overlaps almost perfectly with Dashbud's target market.** PE portfolio companies in manufacturing running Epicor are exactly who Dashbud is built for.

---

## Sources

- [Epicor Kinetic Specs and Architecture (InvGate)](https://invgate.com/itdb/epicor-erp-kinetic)
- [Epicor Kinetic Cloud Business Platform (Epicor)](https://www.epicor.com/en-us/products/enterprise-resource-planning-erp/kinetic/cloud-business-platform/)
- [Direct Access to Microsoft SQL Database? (Epicor User Help Forum)](https://www.epiusers.help/t/direct-access-to-microsoft-sql-database/48214)
- [Cloud Direct SQL Access (Epicor User Help Forum)](https://www.epiusers.help/t/cloud-direct-sql-access/132332)
- [Kinetic Read-Only Database and ODBC (Epicor User Help Forum)](https://www.epiusers.help/t/kinetic-read-only-database-and-odbc/105675)
- [Kinetic Cloud Replicated Database (Epicor User Help Forum)](https://www.epiusers.help/t/kinetic-cloud-replicated-database/112570)
- [Using Epicor SSRS Reports for BI (TeccWeb)](https://teccweb.com/epicor-ssrs-reports/)
- [Epicor 10 SSRS Report Setup (Datix)](https://datixinc.com/blog/epicor-10-ssrs-report-setup-and-overview/)
- [5 Easy SQL Queries for Epicor Data Validation (Datix)](https://datixinc.com/blog/5-easy-microsoft-sql-queries-for-epicor-data-validation/)
- [Direct SQL Transactions from Epicor BPM (GingerHelp)](https://www.gingerhelp.com/knowledgebase-epicor-erp/performing-direct-sql-transactions-within-bpms)
- [Open REST API (Epicor)](https://www.epicor.com/en/products/enterprise-resource-planning-erp/epicor-kinetic/tools-and-technology/open-rest-api/)
- [Epicor Kinetic REST API v2 (KnowledgeLib)](https://knowledgelib.io/business/erp-integration/epicor-rest-api-v2/2026)
- [REST BAQ from Power BI (Epicor User Help Forum)](https://www.epiusers.help/t/rest-baq-from-power-bi/104854)
- [Business Activity Queries (Epicor)](https://www.epicor.com/en/products/enterprise-resource-planning-erp/epicor-kinetic/tools-and-technology/business-activity-queries/)
- [BAQ Data Refinement (Epicforce Tech)](https://epicforcetech.com/baq-not-delivering-the-right-data-how-epicforce-tech-refines-business-activity-queries-for-precision/)
- [Export BAQ to Excel (Epicor User Help Forum)](https://www.epiusers.help/t/e10-export-baq-to-excel/77239)
- [What is BAQ (Epicor FPA)](https://epicorfinancialplanninganalysis.zendesk.com/hc/en-us/articles/37821091971085-What-is-BAQ)
- [DMT Export Documentation (Epicor)](https://epicordmthelp.z20.web.core.windows.net/)
- [Epicor Prophet 21 Database Management (ProphetForce)](https://blog.prophetforce.com/optimizing-database-management-using-the-power-of-epicor-prophet-21)
- [Epicor Prophet 21 Product Review (Top10ERP)](https://www.top10erp.org/products/epicor-prophet-21)
- [Prophet 21 Database Compatibility Level (Atlas Precision)](https://www.atlasprecon.com/epicor-prophet-21-database-compatibility-level/)
- [Epicor Prophet 21 (SimpleApps)](https://www.simpleapps.com/prophet-21)
- [Fivetran Epicor Prophet 21 Connector](https://www.fivetran.com/connectors/epicor-prophet-21)
- [CData Epicor Kinetic ODBC Driver](https://www.cdata.com/drivers/epicorkinetic/odbc/)
- [CData Epicor Kinetic Drivers and Connectors](https://cdata.com/drivers/epicorerp)
- [CData Epicor Kinetic ETL/ELT Pipeline](https://www.cdata.com/drivers/epicorkinetic/sync/)
- [CData Power BI Gateway for Epicor Kinetic](https://www.cdata.com/kb/tech/epicorkinetic-powerbi-gateway.rst)
- [CData Tableau Bridge for Epicor Kinetic](https://cdata.com/kb/tech/epicorerp-odbc-tableau-bridge.rst)
- [Precog Epicor ERP Connector](https://precog.com/source/epicor-erp/)
- [Epicor Data Migration Guide (Archon Data Store)](https://www.archondatastore.com/blog/epicor-data-migration/)
- [Migration E9 Progress to E10 (Epicor User Help Forum)](https://www.epiusers.help/t/migration-e9-progress-to-e10/45338)
- [Epicor Vantage & Vista Upgrades (EstesGroup)](https://www.estesgrp.com/epicor-consulting/epicor-system-upgrades/epicor-vista-epicor-vantage/)
- [How to Move from Vantage to Epicor 10 (Datix)](https://blog.datixinc.com/blog/move-from-vantage-to-epicor-10)
- [Epicor Integration Consulting Guide (Amit ERP)](https://www.amit-erp.com/blog/epicor-integration-consulting-guide.html)
- [Epicor Cloud-Only Roadmap (Panorama Consulting)](https://www.panorama-consulting.com/epicors-cloud-only-roadmap-how-to-evaluate-your-options-without-rushing-the-decision/)
- [Epicor Insights 2026: Cloud Migration (ERP Today)](https://erp.today/epicor-insights-2026-cloud-migration-trust-kinetic/)
- [Epicor Final On-Premises Release Dates (ERP Today)](https://erp.today/epicor-sets-final-on-premises-release-dates-as-cloud-strategy-accelerates/)
- [Epicor Final On-Premises Announcement (Epicor)](https://www.epicor.com/en-us/newsroom/news-releases/epicor-announces-schedule-of-final-on-premises-feature-releases/)
- [Epicor On-Prem Sunset (CIO)](https://www.cio.com/article/4114170/epicor-sets-timeline-to-sunset-on-prem-erp-as-cloud-becomes-the-only-path-forward.html)
- [Epicor ERP Integration Methods (Excellerant)](https://excellerant-mfg.com/feeds/blog/epicor-erp-integration)
- [Epicor API Integration Overview (DCKAP)](https://www.dckap.com/blog/epicor-api/)
- [Connecting PowerBI to Epicor (Epicor User Help Forum)](https://www.epiusers.help/t/connecting-powerbi-to-epicor/107138)
- [Epicor Kinetic Pricing (ERP Pilot)](https://www.erp-pilot.com/erp/erp-prices/epicor-kinetic-pricing)
