---
title: "Microsoft Dynamics (GP, NAV, Business Central, 365 F&O)"
visibility: private
---

# Microsoft Dynamics — ERP Connectivity Research

**Researched:** 2026-07-28
**Relevance to Dashbud:** Very high. Dynamics GP and NAV sit on SQL Server, which Dashbud already connects to natively. This is potentially the lowest-friction ERP connectivity story we have.

---

## Overview of the Dynamics Family

Microsoft's ERP lineup is confusing because it spans decades of acquisitions and rebrands. Here's the map:

| Product | Original Name | Era | Target | Status |
|---------|--------------|-----|--------|--------|
| **Dynamics GP** | Great Plains | 1990s-present | Mid-market (SMB to lower mid-market) | End-of-life: new subscription sales ended April 2026. Support through 2029, security patches through 2031. |
| **Dynamics NAV** | Navision | 1990s-2018 | Mid-market | Rebranded to Business Central in 2018. On-prem versions still running widely. |
| **Dynamics 365 Business Central** | NAV successor | 2018-present | Mid-market | Cloud-first (SaaS) with on-prem option. Microsoft's current mid-market ERP. |
| **Dynamics 365 Finance & Operations (F&O)** | AX / Axapta | Enterprise | Upper mid-market / enterprise | Cloud-only (Azure). No direct DB access. |

**For Dashbud's target market (PE portfolio companies, 50-500 employees, $10M-$500M revenue), GP and NAV/Business Central on-prem are the sweet spot.** These are extremely common in manufacturing, distribution, and professional services — exactly the kinds of companies PE firms acquire.

---

## 1. Database Layer

### Dynamics GP (Great Plains)

- **RDBMS:** Microsoft SQL Server. Always. GP has used SQL Server since its earliest versions. Supported versions include SQL Server 2012 through 2022 depending on the GP version.
- **Database structure:**
  - One **DYNAMICS** system database (cross-company: users, security, system settings)
  - One **company database per company** (financials, inventory, purchasing, etc. for that entity)
  - A typical GP installation creates ~500 tables in the DYNAMICS database and ~2,000 tables per company database, plus 400+ views and 20,000+ stored procedures per company.
- **Table naming convention:** Tables use module prefix + 5-digit number. Examples:
  - `GL00100` = General Ledger Account Master
  - `PM20000` = Payables Transaction Work
  - `SOP30200` = Sales Order Processing History
  - First digit indicates type: 0 = master file, 1 = work file, 2 = open transactions, 3 = history
  - Each table has three names: technical name, display name, physical name (e.g., "PM Transaction Work" / "PM_Transaction_WORK" / "PM20000")
- **Direct access:** Yes. The SQL Server database is fully accessible using standard SQL Server tools (SSMS, ODBC, any SQL Server driver). GP uses a standard ODBC interface to SQL Server, and the same interface can be used by other applications.
- **Drivers/protocols:** Standard SQL Server connectivity — TCP/IP, named pipes, ODBC, JDBC, ADO.NET, any SQL Server driver.
- **Predefined SQL Views:** GP ships with predefined SQL Views designed for reporting. These are recommended over direct table queries because they handle the complex table relationships and join logic.

### Dynamics NAV (Navision) — On-Premise

- **RDBMS:** Microsoft SQL Server (NAV 2013 onward). Earlier versions (pre-2013) could use the proprietary C/SIDE database, but SQL Server has been the standard for over a decade.
- **Database structure:** Similar to GP — company-specific tables within a SQL Server database. Table names include the company name as a prefix (e.g., `CRONUS International Ltd_$Customer`).
- **Direct access:** Yes, fully accessible via SQL Server tools. Organizations with direct access to the SQL Server hosting their NAV 2013-2018 database can use standard SQL Server connections for reporting — and this is described as "substantially faster" than going through NAV's Web Services layer.
- **Drivers/protocols:** Same as GP — standard SQL Server connectivity.

### Dynamics 365 Business Central — Cloud (SaaS)

- **RDBMS:** Azure SQL Database (managed by Microsoft). The customer has **no direct SQL access**.
- **Data access:** REST APIs, OData web services, and dedicated API pages. OAuth 2.0 / Azure AD authentication.
- **Key limitation:** Moving from on-prem NAV to cloud Business Central means losing direct SQL access. This is a known pain point — ArcherPoint published a widely-read article titled "The Good, the Bad, and the Ugly of Losing Direct Access to SQL Server from Business Central in the Cloud."
- **For Dashbud:** Would require building an API connector (REST/OData). Not a SQL Server play.

### Dynamics 365 Business Central — On-Premise

- **RDBMS:** SQL Server (Standard or Enterprise). Supports SQL Server 2017-2022.
- **Direct access:** Yes, same as NAV. The on-prem version preserves direct SQL Server access.
- **Hybrid option:** Some customers run the Business Central application server on-prem but point it at Azure SQL Database (Hyperscale). In this case, the database is still directly accessible via SQL Server protocols.

### Dynamics 365 Finance & Operations (F&O)

- **RDBMS:** Azure SQL Database (cloud-only). No direct SQL access beyond development environments.
- **Data access methods:**
  - **Dataverse integration** — query via Dataverse SQL endpoint
  - **Export to Azure Data Lake** — push data to ADLS Gen2, query via Azure Synapse
  - **Bring Your Own Database (BYOD)** — export data entities to a customer-owned Azure SQL Database, then query with T-SQL
  - **Just-in-Time (JIT) access** — temporary read access for specific scenarios
- **For Dashbud:** Not a direct SQL play. Would require BYOD (which creates a queryable SQL database) or API integration. These are typically larger enterprises anyway, less relevant to our core mid-market target.

---

## 2. Realistic Connectivity Path

### Rating Matrix

| Variant | Direct SQL | API | Export/Import | ETL Required | Dashbud Feasibility |
|---------|-----------|-----|---------------|-------------|-------------------|
| **GP** | **YES** | Limited (eConnect) | SSRS/Excel exports common | Not required | **Connect today. No new work needed.** |
| **NAV on-prem** | **YES** | OData/SOAP available | SSRS exports common | Not required | **Connect today. No new work needed.** |
| **BC on-prem** | **YES** | REST/OData available | SSRS exports common | Not required | **Connect today. No new work needed.** |
| **BC SaaS (cloud)** | NO | REST/OData (OAuth2) | Power BI direct | API connector needed | Requires new connector build |
| **F&O** | NO | Dataverse/OData | BYOD to Azure SQL | Often needed | BYOD workaround possible; API build for native |

### The Big Win: GP and NAV/BC On-Prem

**Since Dashbud already has native SQL Server connectivity, it can connect to Dynamics GP and NAV/Business Central on-prem databases right now, with zero additional development.** This is a huge differentiator:

1. Point Dashbud at the SQL Server instance
2. Select the company database
3. Dashbud can see all GP/NAV tables and views
4. Build a semantic model on top of GP/NAV financial data
5. Users ask questions in natural language about their ERP data

The main challenge is not connectivity — it's understanding the GP/NAV data model (cryptic table names, multi-company structure). But this is a semantic model problem, not a connectivity problem, and it's exactly what Dashbud's modeling layer is designed to solve.

**Practical considerations:**
- Read-only access is the right approach — never write to a GP/NAV database directly
- Use the predefined SQL Views where available (GP ships many reporting views)
- GP's table naming is arcane (`PM20000` instead of `payables_transactions`) but once mapped in a semantic model, end users never see this
- Multi-company structure means each company has its own database — Dashbud would connect to the specific company database(s) needed

---

## 3. What Users Actually Do

### Common reporting approaches at mid-market Dynamics shops

1. **SSRS (SQL Server Reporting Services)** — The most common "proper" reporting tool for GP and NAV. Ships with both products. Uses direct SQL Server queries. Many companies have dozens or hundreds of custom SSRS reports.

2. **Excel refreshable reports** — GP has built-in Excel integration that queries the database directly. Very popular because users know Excel. This is essentially the approach Dashbud replaces (but better).

3. **SmartLists (GP)** — Built-in list-based reporting tool within the GP application. Limited but widely used for quick lookups.

4. **Crystal Reports** — Legacy reporting tool, still common at shops that have been running GP for 15+ years. Uses ODBC connections to the GP database.

5. **Management Reporter / Jet Reports** — Financial reporting tools that sit on top of GP/NAV databases. Jet Reports (now insightsoftware) connects directly via SQL Server.

6. **Direct SQL queries** — Common among companies with any technical resources. SSMS is free, and running SELECT queries against GP/NAV databases is standard practice. Many GP consultants share SQL scripts for common reports (there are entire websites of GP SQL recipes).

7. **Power BI** — Growing adoption, typically connecting directly to the SQL Server database in DirectQuery or Import mode. This is the closest competitor to what Dashbud would do.

### Licensing and Permission Barriers

**Good news: No additional Dynamics license is needed for read-only SQL Server access to GP or NAV databases.** The Dynamics license covers the application; the database is a standard SQL Server database. You need:

- SQL Server licensing (which the customer already has, since GP/NAV require it)
- SQL Server login credentials with read access to the relevant databases
- Network access to the SQL Server instance

There is no per-user Dynamics license required for reading the database via SQL tools. This is explicitly confirmed in Microsoft's Dynamics GP and NAV licensing guides. The only licensing requirement is for the SQL Server itself (server + CAL model or per-core licensing), which the customer already has in place.

**This means a Dashbud deployment at a Dynamics GP shop requires zero additional Microsoft licensing.**

### The PE Portfolio Company Reality

PE portfolio companies running Dynamics GP are a particularly strong Dashbud use case:

- **Underinvested in reporting:** Many rely on canned SSRS reports and manual Excel work. No one has set up proper BI.
- **Limited IT staff:** Often 0-2 IT people, none dedicated to analytics. They can't build Power BI dashboards.
- **Multiple entities:** PE roll-ups often have multiple GP company databases that need cross-entity reporting. This is painful in GP but trivial in Dashbud if we connect to multiple company databases.
- **Financial reporting pressure:** PE owners want consistent KPIs across portfolio companies. Dashbud's semantic model can standardize metrics across different GP installations.
- **Approaching forced migration:** With GP end-of-life in 2029, these companies face a disruptive ERP migration. In the meantime, they still need better reporting from their existing system. Dashbud fills this gap perfectly — and might survive the ERP transition since the semantic model layer is independent of the data source.

---

## 4. Competitor Claims

### BI Tools

| Competitor | Dynamics GP | Dynamics NAV/BC On-Prem | BC SaaS | F&O | Method |
|-----------|-------------|------------------------|---------|-----|--------|
| **Power BI** | Yes (via SQL Server connector) | Yes (via SQL Server connector) | Yes (native connector, no gateway needed) | Yes (via Dataverse connector) | SQL Server = direct; cloud = API connectors |
| **Tableau** | Yes (via SQL Server connector) | Yes (via SQL Server connector) | Via CData connector or OData | Via CData connector | SQL Server = native; cloud = third-party |
| **ThoughtSpot** | Can connect via SQL Server (no Dynamics knowledge) | Can connect via SQL Server (no Dynamics knowledge) | No native connector | No native connector | Now supports direct SQL Server connections, but has zero Dynamics-specific schema mapping — no understanding of cryptic table names like GL00100 or PM20000 |
| **Sigma** | Can connect via SQL Server 2022/Azure SQL MI (no Dynamics knowledge) | Can connect via SQL Server 2022/Azure SQL MI (no Dynamics knowledge) | No native connector | No native connector | Now supports SQL Server 2022 and Azure SQL Managed Instance, but has zero Dynamics-specific schema mapping |
| **Zenlytic** | No native connector | No native connector | No native connector | No native connector | Requires warehouse |
| **Omni** | No native connector | No native connector | No native connector | No native connector | Requires warehouse |

### Key Competitive Insight

**Zenlytic and Omni still cannot connect to Dynamics GP or NAV at all without an intermediate data warehouse** ($50K-$100K+ infrastructure project before seeing a first report). **ThoughtSpot and Sigma have added direct SQL Server connections**, so they *can* technically reach the GP/NAV database — but they have no Dynamics-specific intelligence. A user connecting ThoughtSpot or Sigma to a GP database would see thousands of tables with names like `GL00100`, `PM20000`, and `SOP30200` with no context for what they mean. They'd need a data engineer who understands the Dynamics schema to build useful reports — effectively recreating what Dashbud's semantic model provides out of the box.

**The competitive differentiator has shifted from connectivity to ERP intelligence.** Dashbud doesn't just connect to the SQL Server — it provides the semantic layer that maps cryptic GP/NAV table structures to business concepts, so a non-technical user can ask "What are our outstanding payables?" without knowing that the answer lives in `PM20000`.

**Power BI is the main competitor here** — it also connects via SQL Server and is already in Microsoft's ecosystem. But Power BI requires technical users to build reports, doesn't have natural language querying for the non-technical operators PE firms are dealing with, and doesn't provide the AI-driven semantic model that Dashbud offers.

### ETL Tools

| ETL Tool | GP/NAV Support | Method |
|----------|---------------|--------|
| **Fivetran** | SQL Server connector (generic) | Connects to the underlying SQL Server, not GP-specific |
| **Airbyte** | SQL Server connector (generic) | Same approach |
| **CData** | GP-specific and NAV-specific connectors | Uses GP's eConnect/OData APIs, not direct SQL |
| **Stitch** | SQL Server connector (generic) | Standard SQL Server replication |

ETL tools connect to the SQL Server underneath GP/NAV, just like Dashbud would. There's nothing GP-specific about the connection — it's standard SQL Server.

---

## 5. Installed Base and Market Size

### Dynamics GP

- One source (ELP Data) lists approximately **68,000 verified Dynamics GP customers** as of recent data.
- GP is heavily concentrated in North American mid-market: manufacturing, distribution, professional services, nonprofits.
- New license sales have ended, but the installed base will continue running GP through at least 2029-2031 (support/security timeline).
- Migration to Business Central is the recommended path, but these migrations take 9-18 months and most GP shops haven't started yet. This creates a multi-year window where tens of thousands of companies are still on GP and need better reporting.

### Dynamics NAV

- NAV has a large installed base globally, especially in Europe (where Navision originated).
- Many NAV installations are now running as "Business Central on-premises" after upgrading the application but keeping the same SQL Server database.
- The on-prem installed base is significant and will persist for years.

### Market Timing

The GP end-of-life creates an interesting dynamic:
- **2026-2029:** Tens of thousands of companies are still on GP, many with no migration plan. They need reporting solutions that work with their current system.
- **During migration:** Companies migrating to Business Central cloud will lose direct SQL access. Dashbud could be positioned as the reporting continuity layer.
- **Post-migration:** If they move to BC SaaS, Dashbud would need an API connector. If they move to BC on-prem, SQL Server connectivity still works.

---

## 6. Recommendations for Dashbud

### Immediate (no development needed)

1. **Add "Microsoft Dynamics GP" and "Microsoft Dynamics NAV" to the data sources we claim.** The connection mechanism is SQL Server, which we already support. We're not overpromising — this is literally how it works.
2. **Create a "Works with Dynamics GP" positioning for PE-focused sales.** This is a differentiated story: "Your portfolio company runs GP? We connect directly to the database. No warehouse, no ETL, no migration. See your financial data in natural language on day one."
3. **Build a GP starter semantic model** (or at least document the key tables): GL accounts (GL00100-GL00105), AP (PM tables), AR (RM tables), Inventory (IV tables), Sales (SOP tables). This dramatically reduces time-to-value for GP customers.

### Near-term (low effort)

4. **Build a NAV/BC table name mapping guide.** NAV table names include the company name prefix, which is unusual. Document how to handle this in Dashbud's semantic model.
5. **Test and document the end-to-end flow** with a sample GP database (Microsoft provides demo databases, e.g., the "Fabrikam" sample company).

### Future (requires development)

6. **Business Central SaaS connector** via REST API / OData. This is the future of the Dynamics mid-market, but most current GP/NAV shops haven't migrated yet. Build this when demand materializes.
7. **Multi-company cross-database queries.** PE roll-ups with multiple GP company databases need consolidated reporting. This may require Dashbud to support querying across multiple databases on the same SQL Server instance.

---

## Sources

- [Microsoft Dynamics GP Architecture (PDF)](https://www.encorebusiness.com/app/uploads/2016/09/Microsoft-Dynamics-GP-Architecture.pdf)
- [Dynamics GP Database Structure — Finding Fields (Encore Business Solutions)](https://www.encorebusiness.com/blog/dynamics-gp-database-structure-finding-fields/)
- [Learning the Dynamics GP Table Structure (RSM Technology)](https://technologyblog.rsmus.com/technologies/microsoft/learning-the-microsoft-dynamics-gp-table-structure/)
- [System and Company Table Names for Dynamics GP](https://dynamicsthoughts.wordpress.com/2014/02/24/system-and-company-table-names-for-dynamics-gp/)
- [Demystifying GP Tables (Dynamics 365 Community)](https://community.dynamics.com/blogs/post/?postid=9851c13b-90ad-422d-915b-1d07988f5960)
- [The Good, the Bad, and the Ugly of Losing Direct Access to SQL Server from Business Central in the Cloud (ArcherPoint)](https://archerpoint.com/losing-direct-access-to-sql-server-from-business-central-saas/)
- [Dynamics 365 Business Central and SQL Server 2022 (Demiliani)](https://demiliani.com/2023/04/26/dynamics-365-business-central-and-sql-server-2022/)
- [Business Central On-Premise installation (Dynamics 365 Community)](https://community.dynamics.com/blogs/post/?postid=221ba807-d4fb-4727-bcfa-4f825014237f)
- [Export to Azure Data Lake overview (Microsoft Learn)](https://learn.microsoft.com/en-us/dynamics365/fin-ops-core/dev-itpro/data-entities/azure-data-lake-ga-version-overview)
- [Enable just-in-time database access — F&O (Microsoft Learn)](https://learn.microsoft.com/en-us/dynamics365/fin-ops-core/dev-itpro/database/database-just-in-time-jit-access)
- [D365 F&O Integration Using BYOD](https://azureintegrations.com/2020/08/23/d365-finance-and-operations-integration-using-byod/)
- [Dynamics GP End of Life: The Real 2026 Deadline (ERP Software Blog)](https://erpsoftwareblog.com/2026/07/dynamics-gp-end-of-life-business-central-migration-deadline/)
- [Dynamics GP End of Life 2025-2026 Migration Guide (IESGP)](https://www.iesgp.com/blog/dynamics-gp-end-of-life-2025-2026-migration-guide)
- [Dynamics GP End of Life FAQ (Enavate)](https://www.enavate.com/dynamics-gp-end-of-life-faq)
- [Dynamics GP Reporting Tools (Encore Business Solutions)](https://www.encorebusiness.com/blog/microsoft-dynamics-gp-reporting-tools/)
- [Using SQL Views for Reporting Data in Dynamics GP & SL (Boyer & Associates)](https://www.boyerassoc.com/blog/using-sql-views-reporting-data-microsoft-dynamics-gp-sl/)
- [Requirements for using the Dynamics NAV and Business Central SQL Connector (Jet/insightsoftware)](https://docs.jet.insightsoftware.com/hc/en-us/articles/32731466932237-Requirements-for-using-the-Dynamics-NAV-and-Business-Central-SQL-Connector)
- [Microsoft Dynamics GP Licensing Guide (December 2017)](https://www.licensingschool.co.uk/wp-content/uploads/2022/03/Microsoft-Dynamics-GP-Licensing-Guide-Mar-2022-.pdf)
- [Dynamics NAV Licensing Demystified (Encore)](https://www.encorebusiness.com/blog/dynamics-nav-license-types/)
- [Microsoft Dynamics GP Customers — 68,012 Verified (ELP Data)](https://www.elpdata.com/app/microsoft-dynamics-gp)
- [Business Central API Integration Guide 2026 (APIDeck)](https://www.apideck.com/blog/microsoft-dynamics-business-central-api-integration-guide-2025)
- [Power BI + Business Central Integration: 2026 IT Admin Guide](https://www.infoc.com/integrating-power-bi-with-business-central-the-it-admin-guide/)
