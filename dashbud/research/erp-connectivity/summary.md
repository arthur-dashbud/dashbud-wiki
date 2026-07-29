---
title: "ERP/Legacy Connectivity — Summary & Recommendations"
visibility: private
---

# ERP/Legacy System Connectivity — Summary

**Research date:** 2026-07-28
**Ticket:** MKT-51L

This document summarizes connectivity research across 15 platforms (8 ERP, 3 EMR, 4 POS) and provides recommendations for product roadmap and marketing claims.

---

## Connectivity Matrix

### ERP Systems

| Platform | Underlying DB | Direct SQL Today? | Best Path for Dashbud | Competitor Gap? |
|----------|--------------|-------------------|----------------------|----------------|
| **IBM Informix** | Informix (RDBMS) | Technically yes (ODBC/JDBC), but barriers in practice | CSV export → Google Drive → auto-append | Yes — only Power BI has a connector; ThoughtSpot/Sigma support standard DBs now but not Informix |
| **SAP Business One** (SQL Server) | SQL Server | **Yes — works today** | Direct SQL Server connection | Yes — Sigma/Zenlytic/Omni have zero SAP connectivity |
| **SAP Business One** (HANA) | SAP HANA | No — needs HANA ODBC driver | Future: HANA connector; Now: CSV export | Moderate — Power BI/Tableau have HANA connectors |
| **SAP ECC** | Oracle/SQL Server/DB2/ASE | Technically yes, but licensing minefield | CSV export (matches how users work) | No — licensing makes direct access risky for everyone |
| **SAP S/4HANA** | SAP HANA | On-prem: possible; Cloud: blocked | API (OData/CDS) or CSV export | No — enterprise-grade problem |
| **Oracle EBS** | Oracle DB | Yes, but licensing trap + schema complexity | CSV export; future: Oracle DB connector | Moderate — Fivetran has a managed EBS connector |
| **JD Edwards EnterpriseOne** (SQL Server) | SQL Server | **Yes — works today** | Direct SQL Server connection | Yes — no BI tool has JDE-specific connectors |
| **JD Edwards EnterpriseOne** (Oracle) | Oracle DB | No — needs Oracle connector | CSV export; future: Oracle DB connector | Same as above |
| **JD Edwards World** | DB2 for i (AS/400) | No | CSV export | Yes — nobody connects to AS/400 easily |
| **Dynamics GP** | SQL Server | **Yes — works today** | Direct SQL Server connection | Moderate — ThoughtSpot/Sigma can now connect to SQL Server but have no Dynamics schema intelligence |
| **Dynamics NAV / BC on-prem** | SQL Server | **Yes — works today** | Direct SQL Server connection | Same as GP — semantic model is the differentiator |
| **Dynamics 365 Business Central** (cloud) | Azure SQL (locked) | No | API (OData) or CSV export | Moderate — Power BI has native connector |
| **Dynamics 365 F&O** | Azure SQL (locked) | No | API or CSV export | No — enterprise cloud, API-first |
| **Sage 50** | Actian Zen (Pervasive) | Fragile ODBC only — not production-grade | CSV export | Yes — no BI tool handles this well |
| **Sage 100 Standard/Advanced** | ProvideX (flat-file) | Barely — ODBC is severely limited | CSV export | Yes — same gap |
| **Sage 100 Premium** | SQL Server | **Yes — works today** | Direct SQL Server connection | Yes |
| **Sage Intacct** | Cloud (locked) | No | Future: REST API connector | Yes — only Fivetran has a managed connector |
| **NetSuite** | Oracle (locked) | No | Future: REST API + SuiteQL (no add-on needed) | Yes — competitors require $6K/yr SuiteAnalytics Connect add-on |
| **Epicor Kinetic** (on-prem) | SQL Server | **Yes — works today** | Direct SQL Server connection | Moderate — ThoughtSpot/Sigma can connect to SQL Server but have no Epicor schema knowledge |
| **Epicor Kinetic** (cloud) | Azure SQL (replica available) | Yes — via read-only replica add-on | SQL Server to replica | Yes |
| **Epicor Prophet 21** | SQL Server | **Yes — works today** | Direct SQL Server connection | Yes — even Fivetran's P21 connector is basic |
| **Infor SyteLine v10+** | SQL Server | **Yes — works today** | Direct SQL Server connection | Yes — no BI tool has Infor connectors; Fivetran doesn't either |
| **Infor LN** | Oracle/SQL Server/DB2 | Yes (if on SQL Server) | Direct SQL (SQL Server); CSV export (others) | Yes |
| **Infor M3** | DB2 or SQL Server | Yes (if on SQL Server) | Direct SQL (SQL Server); CSV export (DB2) | Yes |

### EMR Systems

| Platform | Underlying DB | Direct SQL Today? | Best Path for Dashbud | Competitor Gap? |
|----------|--------------|-------------------|----------------------|----------------|
| **Epic** (Clarity/Caboodle) | SQL Server | **Yes — works today** (if granted access) | Direct SQL Server to Clarity/Caboodle | Moderate — specialized healthcare BI exists |
| **Cerner / Oracle Health** | Proprietary (Millennium) | No — CCL query language, not SQL | CSV/flat file export → Dashbud import | Yes — Cerner data extraction is painful for everyone |
| **Athenahealth** (Data View) | Snowflake | No — needs Snowflake connector | Future: Snowflake connector | Moderate — athena's mid-market focus aligns well |

### POS Systems

| Platform | Database | Direct SQL Today? | Best Path for Dashbud | Competitor Gap? |
|----------|----------|-------------------|----------------------|----------------|
| **Square** | Cloud SaaS (no DB access) | No | Future: REST API connector; Now: ETL → SQL DB | No — Fivetran/Airbyte have connectors |
| **Toast** | Cloud SaaS (no DB access) | No | Future: REST API connector; Now: CSV export | Moderate — Fivetran has a connector |
| **Lightspeed** | Cloud SaaS (no DB access) | No | Future: REST API connector; Now: CSV export | Moderate — Fivetran has a connector |
| **Clover** | Cloud SaaS (no DB access) | No | Future: REST API connector; Now: CSV export | Yes — neither Fivetran nor Airbyte support Clover |

---

## Key Findings

### 1. SQL Server is the golden thread

The single most important finding: **a huge number of mid-market ERP systems sit on SQL Server**, which Dashbud already connects to. Systems that work today with zero new development:

- Microsoft Dynamics GP (~68K customers, approaching end-of-life 2029)
- Microsoft Dynamics NAV / Business Central on-prem
- SAP Business One (SQL Server edition)
- Epicor Kinetic (on-prem)
- Epicor Prophet 21
- Infor SyteLine v10+
- Infor LN (on SQL Server)
- Infor M3 (on SQL Server)
- Sage 100 Premium
- JD Edwards EnterpriseOne (on SQL Server)
- Epic Clarity/Caboodle (healthcare)

This is not a future feature — it's a current capability that should be marketed now.

### 2. CSV auto-append is competitive, not a limitation

For platforms where direct SQL isn't viable (Informix, Sage 50/100, SAP ECC, Cerner, legacy systems), the CSV-export-to-Google-Drive pattern matches how these companies actually operate. Competitors either:
- Can connect to standard databases (ThoughtSpot, Sigma now support SQL Server, MySQL, PostgreSQL) but not to legacy systems like Informix, ProvideX, or Actian Zen
- Require manual ODBC setup (Tableau)
- Require expensive add-ons (Power BI + DRDA config for Informix)

For truly legacy databases, Dashbud's file import path is as good or better than anything competitors offer. Position it as "works with your existing data export workflows" — not as a workaround.

### 3. ThoughtSpot and Sigma can connect — but have no ERP intelligence

As of mid-2026, ThoughtSpot and Sigma have expanded beyond warehouse-only architecture. Both now support direct connections to SQL Server, MySQL, and PostgreSQL (ThoughtSpot also supports Oracle and SAP HANA). This means they *can* technically connect to the SQL Server databases underlying Dynamics GP, Epicor, Infor, and others.

However, they have **zero ERP-specific knowledge**. A mid-market manufacturer connecting ThoughtSpot to their Dynamics GP database would face:
- Thousands of tables with cryptic names (`GL00100`, `PM20000`, `SOP10100`)
- No mapping of table/column names to business concepts
- No pre-built reports or semantic layer for ERP data
- The need for a data engineer to decode the schema before any business user can ask questions

For competitors that still require a warehouse (Zenlytic, Omni), the cost barrier remains:
1. Set up a cloud data warehouse ($500-2,000/mo)
2. Deploy an ETL tool like Fivetran ($1,000-5,000/mo)
3. Build and maintain the pipeline (ongoing IT cost)
4. Pay for the BI tool itself

**Dashbud's differentiator is the semantic model** — mapping cryptic ERP schemas to business terms so users can ask "show me sales orders by customer" without knowing the underlying table structure. This is the gap no competitor fills at the mid-market level.

### 4. The semantic model is the real differentiator for ERP connectivity

ERP database schemas are notoriously cryptic:
- Dynamics GP: `GL00100`, `PM20000`, `SOP10100`
- JD Edwards: `F4211`, columns like `SDDOCO`
- SAP: German-abbreviated table names across thousands of tables
- Epicor: Complex BAQ structures

If Dashbud's semantic model can map these to business terms ("show me sales orders by customer" instead of `SELECT SDDOCO FROM F4211`), that's a genuine competitive advantage that no one at the mid-market level solves well.

### 5. Cloud-locked systems need API connectors (future roadmap)

Several high-value platforms lock their databases but offer APIs:
- **NetSuite** — REST API + SuiteQL (no add-on needed, unlike ODBC which requires $6K/yr SuiteAnalytics Connect)
- **Sage Intacct** — REST API (modern, well-documented)
- **Dynamics 365 Business Central** (cloud) — OData API
- **Athenahealth** — Snowflake-based Data View

These represent the next wave of connector development after the SQL Server story is fully marketed.

---

## Recommendations

### What the website data source panel should say

**Claim now (existing capability):**
- PostgreSQL
- MySQL
- Microsoft SQL Server
- Google Sheets
- CSV / file import (with auto-sync from Google Drive)

**Claim as "works with" or "connects to" (via SQL Server — true today):**
- Microsoft Dynamics GP
- Microsoft Dynamics NAV
- Epicor Kinetic / ERP 10
- Epicor Prophet 21
- SAP Business One (SQL Server edition)
- Infor SyteLine / CloudSuite Industrial
- Epic Clarity / Caboodle (with appropriate healthcare caveats)

**Claim as "import from" (CSV/file path — true today):**
- IBM Informix
- SAP ECC
- Sage 50 / Sage 100
- Oracle EBS
- JD Edwards
- Cerner / Oracle Health
- Any system that exports CSV/Excel

**Do NOT claim yet (requires new development):**
- SAP HANA (needs HANA ODBC connector)
- NetSuite (needs REST API connector)
- Sage Intacct (needs REST API connector)
- Oracle Database (needs Oracle connector)
- Snowflake (needs Snowflake connector — unlocks athenahealth)
- Square, Toast, Lightspeed, Clover (need API connectors)

### Connector build priority (based on market size, feasibility, and competitive gap)

| Priority | Connector | Effort | Why |
|----------|-----------|--------|-----|
| **1** | No build needed — market SQL Server ERP story | Zero | Dynamics GP, Epicor, Infor, SAP B1 all work today |
| **2** | NetSuite REST API | Medium | Large installed base, no add-on needed (unlike competitors), PE portfolio companies use NetSuite |
| **3** | Sage Intacct REST API | Medium | Growing mid-market cloud ERP, modern API, poor competitor coverage |
| **4** | Oracle Database connector | Medium | Unlocks Oracle EBS, JDE on Oracle, older Infor systems |
| **5** | SAP HANA ODBC | Low-Medium | Unlocks SAP B1 on HANA and on-prem S/4HANA |
| **6** | Snowflake connector | Medium | Unlocks athenahealth Data View and general warehouse connectivity |
| **7** | POS API connectors | Medium each | Square first (best API), then Toast/Lightspeed |

### The PE portfolio company pitch

For PE firms evaluating Dashbud for portfolio companies:

> "Your portfolio company runs Dynamics GP? Epicor? SAP Business One? We connect directly to their existing database and translate cryptic ERP schemas into plain business language — no cloud data warehouse, no ETL pipeline, no data engineering team required. Your operators ask questions in English and get answers from the data they already have."

ThoughtSpot and Sigma can now connect to SQL Server, but they dump users into thousands of cryptic tables with no business context. Dashbud's semantic model is what makes ERP data actually usable for non-technical teams.

*Note: Competitor claims in this research were verified via Zyte web scraping on 2026-07-28. ThoughtSpot and Sigma have expanded significantly beyond warehouse-only architecture since early 2026.*

---

## Individual Research Files

| File | Platforms Covered |
|------|------------------|
| [ibm-informix.md](ibm-informix.md) | IBM Informix |
| [sap.md](sap.md) | SAP ECC, S/4HANA, Business One |
| [oracle-ebs-jde.md](oracle-ebs-jde.md) | Oracle EBS, JD Edwards EnterpriseOne, JD Edwards World |
| [microsoft-dynamics.md](microsoft-dynamics.md) | Dynamics GP, NAV, Business Central, 365 F&O |
| [sage.md](sage.md) | Sage 50, Sage 100, Sage Intacct |
| [netsuite.md](netsuite.md) | NetSuite |
| [epicor.md](epicor.md) | Epicor Kinetic, Prophet 21, Legacy |
| [infor.md](infor.md) | Infor SyteLine, LN, M3, Lawson |
| [emr-healthcare.md](emr-healthcare.md) | Epic, Cerner/Oracle Health, Athenahealth |
| [pos-systems.md](pos-systems.md) | Square, Toast, Lightspeed, Clover |
