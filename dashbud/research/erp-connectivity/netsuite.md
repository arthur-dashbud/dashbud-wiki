---
title: "NetSuite — ERP/Legacy Connectivity Research"
visibility: private
---

# NetSuite

**Research date:** 2026-07-28
**Relevance:** NetSuite is the dominant cloud ERP for mid-market companies ($10M--$500M revenue). PE portfolio companies frequently run it. Understanding how data gets out of NetSuite is critical for Dashbud positioning.

---

## 1. Database Layer

### What is it?

NetSuite is a cloud-hosted ERP application owned by Oracle, built on top of Oracle Database. It is a multi-tenant SaaS platform — users do not have direct access to the underlying Oracle DB. Unlike on-prem systems like Informix or SAP where you can (at least theoretically) connect to the database directly, NetSuite's database is completely locked behind Oracle's application layer.

NetSuite is not "SQL-based" in the sense that users run SQL against a database. Instead, it exposes data through application-layer interfaces: saved searches, SuiteAnalytics, REST/SOAP APIs, and a SQL-like query language called SuiteQL.

### Is the database directly accessible?

**No.** NetSuite does not expose the Oracle database to customers under any licensing tier. Direct database access would bypass business rules, multi-tenant isolation, and application-level security. This is standard for cloud SaaS ERPs.

### Data access methods (ranked by directness)

| Method | Protocol | Access Type | Notes |
|--------|----------|-------------|-------|
| **SuiteAnalytics Connect** | ODBC / JDBC | Read-only SQL queries | Closest thing to "direct database access." Exposes a curated set of tables/views. Requires add-on license. |
| **REST API (SuiteQL)** | HTTPS / JSON | SQL-like queries over REST | SQL-92-style query language. Recommended for new integrations. Included with base license. |
| **SuiteTalk SOAP API** | HTTPS / XML | Record-level CRUD | Legacy API. Full data model coverage. Being superseded by REST. |
| **SuiteScript** | Server-side JS | Custom logic / automation | Runs inside NetSuite. For customizations, not external BI. |
| **Saved Searches / Reports** | UI / CSV export | Manual or scheduled exports | How most mid-market users actually get data out. |

---

## 2. Realistic Connectivity Path

### SuiteAnalytics Connect (ODBC/JDBC) — The "direct" option

SuiteAnalytics Connect is NetSuite's answer to "I want to run SQL against my ERP data." It provides ODBC and JDBC drivers that expose a read-only, curated view of the NetSuite database.

**What it provides:**
- Standard ODBC/JDBC connectivity from any compatible tool (Power BI, Tableau, Excel, Python, etc.)
- Read-only access — no write-back capability
- Curated schema — not raw Oracle tables, but a set of views designed for reporting
- Supports Windows ODBC (32/64-bit), Linux ODBC, and JDBC

**Licensing:**
- SuiteAnalytics Connect is a **separate add-on module**, not included in the base NetSuite license
- Listed at approximately **$5,988/year** as a line item
- The base NetSuite platform fee ($999--$5,000/month depending on edition) includes SuiteAnalytics dashboards and standard reporting, but **not** the ODBC/JDBC Connect module
- NetSuite does not publish a public price list; actual pricing varies by contract negotiation
- Many mid-market companies do not have SuiteAnalytics Connect because they didn't purchase the add-on or didn't know it existed

**Practical limitations:**
- Performance is constrained — not designed for real-time or low-latency queries
- Large datasets (100K+ rows) can be slow
- The curated schema may not expose all fields or custom records without additional configuration
- As of 2025--2026, all connections must use netsuite2.com hosts (migration from legacy hosts)

**Rating: Viable for Dashbud, but depends on customer having the license.**

### REST API + SuiteQL — The modern option

SuiteQL is a SQL-92-style query language that runs over NetSuite's REST API. It's the recommended approach for new read integrations.

**What it provides:**
- SQL-like syntax (SELECT, JOIN, WHERE, GROUP BY) over HTTP
- JSON responses
- Included with the base NetSuite license — no add-on required
- Supports pagination for large result sets
- Can query custom records and fields

**Governance and rate limits:**
- Concurrency limits based on account service tier and SuiteCloud Plus licenses
- Base Service Tier 1: 15 concurrent requests, +10 per additional SC+ license
- Approximate throughput: ~2,000 requests per minute sustained (Oracle does not publish exact numbers)
- 429 errors returned when limits are exceeded; exponential backoff mandatory
- RESTlets: limited to 5 concurrent calls per user

**Rating: Best path for Dashbud if building a native connector.** No additional license required on the customer side. Standard HTTPS/JSON. Rate limits are manageable for analytics workloads (not real-time dashboards).

### Export-import — What actually happens today

Most mid-market NetSuite users extract data via:
- Saved search results exported to CSV
- Scheduled saved searches that email CSV files
- SuiteAnalytics Workbook exports
- Manual report downloads

**Rating: This is Dashbud's current sweet spot.** CSV upload and Google Sheets import already handle this workflow. No connector development needed.

### ETL middleware — The "proper" approach

For companies with data engineering resources:
- Fivetran, Airbyte, Stitch can extract from NetSuite into a data warehouse
- Fivetran's NetSuite connector requires SuiteAnalytics Connect ODBC license ($5,988/yr on the NetSuite side, plus Fivetran's per-row pricing which can exceed $2,000/month)
- Airbyte offers a REST-based NetSuite connector (no SAC license required) but reliability varies and requires DevOps to operate

**Rating: Overkill for most mid-market companies.** Adds cost and complexity. Requires a destination warehouse (Snowflake, BigQuery, etc.) which adds more cost. Dashbud's value prop is avoiding this stack entirely.

### Connectivity summary

| Path | Feasibility | Customer Prerequisites | Dashbud Engineering |
|------|------------|----------------------|-------------------|
| SuiteAnalytics Connect (ODBC/JDBC) | High | SAC license (~$6K/yr), credentials | ODBC/JDBC driver support |
| REST API + SuiteQL | High | Base NetSuite license, API token | REST connector, pagination, rate limit handling |
| CSV / Google Sheets export | Already works | None | Already built |
| ETL (Fivetran/Airbyte) | N/A for Dashbud | ETL subscription + warehouse | Not applicable — competes with Dashbud's value prop |

---

## 3. What Users Actually Do

### The mid-market reality

For companies in the 50--500 employee range running NetSuite:

**90% of reporting stays inside NetSuite.** The four native reporting layers are:
1. **Saved Searches** — the workhorse. Flexible, can be scheduled, exported to CSV. Every NetSuite user knows how to create one. Limitation: can be slow with large datasets, limited visualization.
2. **Standard Reports** — pre-built financial and operational reports. Limited customization.
3. **Financial Reports** — structured financial statements (P&L, balance sheet). Used by accounting teams.
4. **SuiteAnalytics Workbook** — Oracle's modern BI tool inside NetSuite. Pivot tables, charts, dashboards. Included in base license. Decent for single-source reporting but cannot combine data from non-NetSuite sources.

**When they go outside NetSuite, the most common patterns are:**

1. **CSV export to Excel** — The overwhelming default. Run a saved search, download CSV, manipulate in Excel. Manual, error-prone, but universal.
2. **Power BI via SuiteAnalytics Connect** — Companies with a Microsoft stack and the SAC license. Requires ODBC driver setup. Power BI operates in Import mode only via ODBC (not DirectQuery), with dataset size limits (1 GB for Pro).
3. **Google Sheets integration** — Common for SMBs. Third-party connectors (SuiteSync, Celigo) or manual export.
4. **Third-party BI tools** — Tableau, Looker, etc., typically through SuiteAnalytics Connect ODBC or an ETL layer. More common at the larger end of mid-market.

### Why external BI is used

External BI tools are typically needed only when:
- Combining NetSuite data with non-ERP data (CRM, marketing, external datasets)
- Running heavy historical analysis across many periods
- Sharing dashboards with users who don't have NetSuite licenses
- Needing visualizations beyond what SuiteAnalytics Workbook provides

### The PE portfolio angle

PE firms acquiring companies on NetSuite face specific reporting challenges:
- Need to consolidate reporting across multiple portfolio companies (some on NetSuite, some not)
- Need standardized KPIs across the portfolio, often in formats NetSuite doesn't natively support
- Operating partners want dashboards without NetSuite logins
- Data teams are small or nonexistent — no one to build ETL pipelines

This is a strong Dashbud use case: CSV/Sheets export from NetSuite + CSV/Sheets from other systems, unified in Dashbud's semantic model.

---

## 4. Competitor Claims

### BI Tools

| Tool | NetSuite Support | Details |
|------|-----------------|---------|
| **Power BI** | Yes — via ODBC / third-party connectors | No native built-in connector from Microsoft. Connects via SuiteAnalytics Connect ODBC (requires SAC license). Third-party connectors from CData and Dataddo available in Power BI marketplace. Import mode only via ODBC (1 GB dataset limit for Pro). CData connector supports DirectQuery. |
| **Tableau** | Yes — via ODBC / third-party | No native connector. Uses SuiteAnalytics Connect ODBC or CData connector. Requires SAC license for ODBC path. |
| **ThoughtSpot** | No direct connector | ThoughtSpot now supports direct connections to SQL Server, MySQL, PostgreSQL, Oracle, and cloud warehouses (Snowflake, BigQuery, Redshift, Databricks, and others). However, it has no NetSuite-specific connector — NetSuite's database is not directly accessible anyway (cloud SaaS). Requires ETL pipeline (Fivetran, etc.) to get NetSuite data into a supported database or warehouse first. Third-party integration via Skyvia available but adds another vendor. |
| **Sigma Computing** | No direct connector | Sigma now supports direct connections to SQL Server, MySQL, PostgreSQL, and cloud warehouses (Snowflake, BigQuery, Redshift, Databricks). However, it has no NetSuite-specific connector — NetSuite's database is not directly accessible anyway. Same ETL-first requirement. Skyvia integration available as workaround. |
| **Zenlytic** | No direct connector | Connects to data warehouses. No NetSuite-specific support. |
| **Omni** | No direct connector | Connects to data warehouses. No NetSuite-specific support. |

**Key insight:** No major BI tool has a true native, built-in NetSuite connector. Power BI and Tableau get closest via ODBC, but both require the customer to have the SuiteAnalytics Connect add-on license. ThoughtSpot and Sigma now support direct connections to standard databases (SQL Server, MySQL, PostgreSQL, and more), but this doesn't help with NetSuite since NetSuite's database is not directly accessible — it's a cloud SaaS platform. Both still require an ETL pipeline to extract NetSuite data into a supported database or warehouse first, which is exactly the complexity and cost that mid-market companies want to avoid.

### ETL / Data Integration Tools

| Tool | NetSuite Support | Details |
|------|-----------------|---------|
| **Fivetran** | Yes — managed connector | Uses SuiteAnalytics Connect (requires SAC license on the NetSuite side). Fully managed — handles schema changes, rate limiting, pagination. Per-row pricing can exceed $2,000/month for active NetSuite environments. Destination warehouse required (additional cost). |
| **Airbyte** | Yes — community connector | REST-based connector (no SAC license required). Available in self-hosted (free) and cloud-managed versions. Community connector reliability varies. Requires DevOps to operate at scale. |
| **Stitch** | Yes | NetSuite connector available. Now owned by Talend/Qlik. Less commonly used in new deployments. |
| **Celigo** | Yes — specialized | iPaaS focused specifically on NetSuite integrations. Popular in the NetSuite ecosystem for application-to-application integration (not primarily BI/analytics). |
| **CData** | Yes — comprehensive | ODBC, JDBC, Python, Power BI, Tableau, ADO.NET drivers for NetSuite. Uses REST API (no SAC license required). Commercial product. Functions as a universal translation layer. |

### The cost stack for a mid-market company using competitors

To get NetSuite data into ThoughtSpot or Sigma:
1. NetSuite base license: $999--$5,000/month
2. SuiteAnalytics Connect (if using Fivetran): ~$500/month ($5,988/year)
3. Fivetran: $2,000+/month
4. Cloud data warehouse (Snowflake/BigQuery): $500--$2,000+/month
5. BI tool (ThoughtSpot/Sigma): $2,000--$5,000+/month
6. **Total additional analytics cost: $5,000--$12,000+/month on top of NetSuite**

This is a non-starter for most mid-market companies with 50--500 employees.

---

## Dashbud Implications

### Short term (current product)
- **CSV/Google Sheets import already works** for the dominant NetSuite data extraction pattern (saved search exports)
- Position this as meeting customers where they are: "Export your NetSuite saved searches to CSV or Google Sheets. Dashbud handles the rest."
- No connector development needed to serve NetSuite customers today

### Medium term (native connector)
- **REST API + SuiteQL is the right path** for a native connector
  - No additional license required on the customer side (unlike ODBC which requires SAC)
  - Standard HTTPS/JSON — aligns with Dashbud's existing connection architecture
  - SuiteQL provides SQL-like querying capability
  - Rate limits are manageable for analytics workloads
- Engineering effort: moderate — standard REST integration with pagination, OAuth 2.0 / token-based auth, rate limit handling
- Would be a genuine differentiator: direct NetSuite-to-BI without a warehouse or ETL layer

### Positioning

- **Against ThoughtSpot/Sigma:** "They require a cloud data warehouse and ETL pipeline before you can see your NetSuite data. Dashbud works directly with your data — no warehouse required."
- **Against Power BI:** "Power BI needs the SuiteAnalytics Connect add-on ($6K/year) and ODBC driver configuration. Dashbud connects via NetSuite's REST API — no add-on license needed."
- **General:** "Whether you export saved searches to CSV or connect directly, Dashbud turns your NetSuite data into answers — without a data engineering team."
- **PE portfolio angle:** "Consolidate reporting across portfolio companies running NetSuite, Sage, QuickBooks, or legacy ERPs — all in one place, with one semantic model."

---

## Sources

- [NetSuite Database Architecture — Seibert Consulting](https://seibertconsulting.com/is-netsuite-sql-based-debunking-the-myths/)
- [Understanding the NetSuite Database — SuiteRep](https://suiterep.com/2021/03/23/understanding-the-netsuite-database-and-sql/)
- [Can I Access the Oracle Database NetSuite Runs On — NetSuite Professionals](https://archive.netsuiteprofessionals.com/t/32864404/can-i-access-the-oracle-cloud-database-that-netsuite-runs-on)
- [What Is NetSuite Database — Integrate.io](https://www.integrate.io/blog/what-is-netsuite-software-what-is-netsuite-database/)
- [SuiteAnalytics Connect — Oracle NetSuite Help](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_3963845427.html)
- [SuiteAnalytics Connect Overview — The NetSuite Pro](https://www.thenetsuitepro.com/netsuite-reporting-analytics/suiteanalytics-connect/)
- [SuiteAnalytics Connect ODBC/JDBC — Zone & Co](https://www.zoneandco.com/articles/a-secret-key-to-unlock-netsuite-reports-suiteanalytics-connect)
- [SuiteAnalytics Connect: Power BI & Snowflake ODBC Setup — Houseblend](https://www.houseblend.io/articles/suiteanalytics-connect-power-bi-snowflake)
- [NetSuite ODBC Driver Installation Guide — Folio3](https://netsuitesync.com/resources/guide/netsuite-data-integration)
- [New ODBC/JDBC Driver Versions 2025.2 — Oracle](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_156922545722.html)
- [NetSuite REST API Guide 2026 — BrokenRubik](https://www.brokenrubik.com/blog/netsuite-rest-api-guide)
- [NetSuite API Integration Guide: REST, SuiteQL, SuiteScript 2026 — GetKnit](https://www.getknit.dev/blog/netsuite-api-integration-guide-in-depth)
- [NetSuite API 101: Complete Guide 2026 — EmergeTech](https://emergetech.com/user-guides/netsuite/integration/api/)
- [NetSuite Developer API: 2026 Integration Playbook — Hyperbots](https://blog.hyperbots.com/netsuite-developer-api-2025-integration-playbook)
- [NetSuite API Governance: Rate Limits & Concurrency — Houseblend](https://www.houseblend.io/articles/netsuite-api-rate-limits-concurrency)
- [NetSuite API Governance Guide — Houseblend](https://www.houseblend.io/articles/netsuite-api-governance-guide)
- [Concurrency Governance Limits — Oracle NetSuite Help](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/bridgehead_1500275603.html)
- [NetSuite Concurrency Limits — Oracle](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_164095787873.html)
- [NetSuite Integration Concurrency Limits 2025 — Katoomi](https://www.katoomi.com/netsuite-integration-concurrency-limits-2025/)
- [NetSuite Pricing 2026 — BrokenRubik](https://www.brokenrubik.com/blog/netsuite-pricing-the-definitive-guide)
- [NetSuite Pricing 2026 — Softype](https://softype.com/blogs/netsuite-pricing-2026-complete-breakdown-costs-licenses-hidden-fees)
- [NetSuite Pricing 2026 — ERP Research](https://www.erpresearch.com/pricing/oracle-netsuite)
- [SuiteAnalytics Pricing — ITQlick](https://www.itqlick.com/suiteanalytics/pricing)
- [NetSuite Reporting: Saved Searches & SuiteAnalytics — BrokenRubik](https://www.brokenrubik.com/blog/netsuite-reporting-guide)
- [Top BI Tools for NetSuite Users 2026 — AlphaBold](https://www.alphabold.com/top-business-intelligence-tools-for-netsuite-users/)
- [NetSuite Database Integration — StackSync](https://www.stacksync.com/blog/netsuite-database-integration-best)
- [Fivetran NetSuite SuiteAnalytics Connector](https://www.fivetran.com/connectors/netsuite-suiteanalytics)
- [Fivetran NetSuite Connector Documentation](https://fivetran.com/docs/connectors/applications/netsuite-suiteanalytics)
- [Airbyte NetSuite to PostgreSQL](https://airbyte.com/connections/netsuite-to-postgresql)
- [Best ETL Tools for NetSuite 2026 — Airbyte](https://airbyte.com/top-etl-tools-for-sources/netsuite)
- [NetSuite to BigQuery: Fivetran, Stitch, Airbyte & Celigo — Houseblend](https://www.houseblend.io/articles/netsuite-bigquery-elt-comparison)
- [CData NetSuite Power BI Connector](https://www.cdata.com/drivers/netsuite/powerbi/)
- [Dataddo NetSuite Power BI Connector — Microsoft Marketplace](https://marketplace.microsoft.com/en-us/product/saas/dataddoinc1582194364273.dataddo_netsuite_pbi)
- [Skyvia NetSuite + Sigma Integration](https://skyvia.com/data-integration/analyze-netsuite-with-sigma)
- [Skyvia NetSuite + ThoughtSpot Integration](https://skyvia.com/data-integration/analyze-netsuite-with-thoughtspot)
- [NetSuite Connector — Oracle NetSuite Help](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_163530209971.html)
- [Best NetSuite to Snowflake Connector 2026 — NetSuiteSync](https://netsuitesync.com/resources/best-netsuite-snowflake-connector-2026)
