---
title: "SAP ERP Systems — Connectivity Research"
visibility: private
---

# SAP ERP Systems — Connectivity Research

**Platforms covered:** SAP ECC (ERP Central Component), SAP S/4HANA, SAP Business One
**Research date:** July 2026
**Ticket:** MKT-51L

---

## Executive summary

SAP is three very different products under one brand. For Dashbud's mid-market PE portfolio company target:

- **SAP Business One** is the most relevant and most accessible. Direct SQL queries against the underlying database (SQL Server or HANA) are a standard, well-documented practice. This is the closest thing to "just connect like Postgres."
- **SAP ECC** sits on a standard RDBMS (Oracle, SQL Server, DB2, MaxDB, or SAP ASE), and technically Dashbud could connect to the underlying database. But licensing (full-use DB license required, not runtime), data model complexity (thousands of tables with cryptic names), and the shift to SAP's Digital Access pricing model make this risky. Mid-market ECC customers overwhelmingly use CSV/Excel exports or lightweight ETL.
- **SAP S/4HANA** runs exclusively on SAP HANA. On-premise deployments allow direct SQL access via ODBC/JDBC with appropriate licensing. Cloud deployments (RISE) restrict or prohibit direct database access entirely — APIs and OData are the designated path.

**Bottom line for Dashbud:** SAP Business One on SQL Server is a realistic direct-connect target today (it's just SQL Server). ECC and S/4HANA are better served by Dashbud's existing CSV import / Google Sheets path, with potential future API connectors. Do not market "native SAP connectivity" — it's a minefield.

---

## 1. Database layer by SAP variant

### SAP ECC (ERP Central Component)

SAP ECC is the "classic" SAP ERP, dominant from the early 2000s through the mid-2010s. Mainstream maintenance ends December 2027 (extended to 2030 for some customers).

**Supported databases:**
- Oracle Database (most common in large enterprises)
- Microsoft SQL Server (common in mid-market)
- IBM DB2 (common in IBM shops, iSeries/AS400)
- SAP MaxDB (SAP's own, less common)
- SAP ASE / Sybase ASE (Adaptive Server Enterprise)

SAP ECC does NOT include a database — customers license the RDBMS separately. The database is a general-purpose relational database that SAP's application layer (ABAP stack via NetWeaver) sits on top of.

**Database accessibility:**
- The underlying database is a standard RDBMS and is technically accessible via standard drivers (ODBC, JDBC, native clients).
- **Critical licensing distinction:** Most SAP customers have a *runtime* database license, which only permits SAP's application to access the database. Directly querying the database with an external tool requires a *full-use* database license, which is significantly more expensive.
- SAP's Database Shared Library (DBSL) mediates between the ABAP application and the database. External tools bypass this entirely and connect to the raw RDBMS.

**Drivers/protocols:**
- Whatever the underlying RDBMS supports: Oracle OCI/ODBC/JDBC, SQL Server ODBC/JDBC/TDS, DB2 ODBC/JDBC/CLI
- SAP RFC (Remote Function Call) — application-layer protocol, requires SAP-specific libraries
- SAP OData services (REST-based, available on newer NetWeaver versions)
- BAPI/BAPI wrappers via RFC

### SAP S/4HANA

S/4HANA is SAP's current-generation ERP, available since 2015. SAP is pushing all customers to migrate from ECC to S/4HANA.

**Database:** SAP HANA exclusively. No other database is supported. HANA is an in-memory columnar database.

**Deployment models:**
- **On-premise:** Customer manages everything. Direct database access via ODBC/JDBC is possible with licensing.
- **Private Cloud (RISE):** SAP manages infrastructure. Direct HANA database connectivity is restricted — some customers report limited read access, but it is not guaranteed and varies by contract.
- **Public Cloud:** No direct database access. All data access is through SAP's APIs (OData, CDS views).

**Drivers/protocols:**
- SAP HANA ODBC driver (ships with SAP HANA Client package)
- SAP HANA JDBC driver
- OData v2/v4 via CDS (Core Data Services) views
- RFC (same as ECC)
- SAP HANA SQL port (typically 3##15 where ## is instance number)

**Key consideration:** SAP HANA DirectQuery (via ODBC) is the recommended path for BI tools connecting to on-premise S/4HANA. The HANA SQL engine handles query execution natively and performance is good.

### SAP Business One

Business One is SAP's product for small and mid-market companies (typically under 500 employees). It is a completely different product from ECC/S/4HANA — different codebase, different architecture, different licensing.

**Supported databases:**
- **Microsoft SQL Server** — the original and still most common deployment
- **SAP HANA** — available since Business One 9.0, pushed by SAP as the premium option

**Database accessibility:**
- **SQL Server deployments: Direct SQL access is a standard, well-documented, officially supported practice.** SAP Business One includes built-in tools (Query Generator, Query Wizard) that execute SQL directly against the database. Third-party BI tools connecting via ODBC/JDBC to the SQL Server instance is normal and expected.
- **HANA deployments:** Accessible via HANA ODBC/JDBC driver. HANA ODBC is documented as the most performant connection method.
- SAP Business One Service Layer (REST API) is also available for programmatic access (v10.0 FP2011+).

**Licensing:**
- **If SQL Server is correctly licensed, you do not need to purchase any additional indirect access licenses to access your data in read-only mode**, regardless of the tools you use. This is a critical difference from ECC/S/4HANA.
- HANA deployments require the HANA ODBC driver from the SAP HANA Client package.

**This is the SAP variant most relevant to Dashbud's target market.** Mid-market companies running Business One on SQL Server can connect Dashbud directly — it's just a SQL Server connection.

---

## 2. Realistic connectivity path

### Connectivity rating by variant

| Variant | Rating | Path | Feasibility for Dashbud |
|---|---|---|---|
| **Business One (SQL Server)** | **Direct SQL** | Standard SQL Server ODBC/JDBC | **High** — works today with existing SQL Server connector |
| **Business One (HANA)** | Direct SQL | HANA ODBC/JDBC driver | Medium — would need HANA connector (not currently supported) |
| **S/4HANA On-Premise** | Direct SQL (with caveats) | HANA ODBC/JDBC with full-use license | Low-Medium — licensing complexity, data model complexity |
| **S/4HANA Cloud (Private/RISE)** | API / ETL required | OData, CDS views, or ETL tool | Low — no direct DB access, need API connector |
| **S/4HANA Cloud (Public)** | API / ETL required | OData APIs only | Low — fully locked down |
| **ECC (on SQL Server)** | Direct SQL (with caveats) | SQL Server ODBC/JDBC with full-use DB license | Low — licensing risk, data model complexity |
| **ECC (on Oracle)** | Direct SQL (with caveats) | Oracle ODBC/JDBC with full-use DB license | Low — Oracle licensing adds another layer of cost/risk |
| **ECC (on DB2)** | Direct SQL (with caveats) | DB2 ODBC/JDBC | Low — often on AS/400, niche |

### Can Dashbud connect directly to the underlying database?

**Business One on SQL Server: Yes, today.** This is just a SQL Server database. Dashbud's existing SQL Server connector works. The data model is well-documented and there are books specifically about writing SQL queries against Business One tables.

**Business One on HANA: Not yet.** Would require adding HANA as a supported database. The HANA ODBC driver is available and well-documented, but this is a new connector to build.

**ECC and S/4HANA: "Can" vs. "should."** Technically possible for on-premise deployments with appropriate licensing. Practically, this is inadvisable for several reasons:
1. **Licensing landmine:** Runtime DB licenses (which most customers have) prohibit direct external access. A full-use Oracle or HANA license is a significant cost.
2. **Data model nightmare:** SAP's database schema has thousands of tables with cryptic German-abbreviated names (VBAK, VBAP, MARA, EKKO, BSEG...). Joining them correctly requires deep SAP domain knowledge. No customer's power user will figure this out by exploring tables.
3. **SAP Digital Access pricing:** Since 2018, SAP charges per-document for data accessed by third-party systems. While this primarily applies to *write* operations, the licensing ambiguity creates risk. Prices range from EUR 0.003 to EUR 0.05 per document depending on type.
4. **Support risk:** SAP may not support customers who have third-party tools bypassing the application layer.

---

## 3. What users actually do

### Mid-market ECC customers (the reality)

Mid-market companies on SAP ECC typically get data out for reporting through one of these paths:

1. **SAP's built-in reports + Excel export:** The most common approach. Users run standard SAP transactions (SE16, MB52, ME2M, etc.), export to Excel/CSV, and do their analysis in spreadsheets. This is the dominant pattern at companies with limited IT staff.

2. **Crystal Reports:** SAP bundles Crystal Reports, which can connect to the database directly. Many mid-market SAP shops have a library of Crystal Reports built over the years. These connect to the database but through SAP's sanctioned channel.

3. **Scheduled ABAP extracts:** Companies with ABAP developers create custom reports that export data to flat files (CSV) on a schedule. These files get picked up by downstream systems.

4. **ETL tools (growing):** Fivetran, in particular, has invested heavily in SAP connectivity. Their connector uses SAP's NetWeaver application layer (RFC protocol) rather than direct database access, which avoids the licensing issues. This is the "proper" way to extract data at scale.

5. **SAP BW (Business Warehouse):** Larger mid-market companies may run SAP BW as a dedicated analytics layer on top of ECC. BW has its own data model designed for reporting. BI tools connect to BW rather than ECC directly.

**Direct database access by external BI tools is uncommon in mid-market ECC.** The licensing complexity alone deters most companies.

### Mid-market S/4HANA customers

S/4HANA customers have more modern options:
- **SAP Analytics Cloud (SAC):** SAP's own BI tool, pushed hard in the S/4HANA ecosystem
- **CDS views + OData:** S/4HANA exposes data through pre-built analytical CDS views, accessible via OData. This is SAP's designated path for third-party analytics.
- **Direct HANA queries:** On-premise customers with appropriate licensing use Power BI or Tableau with HANA DirectQuery. This is becoming more common but requires HANA expertise.

### SAP Business One customers

**Direct SQL is the norm.** Business One's culture is fundamentally different from ECC/S/4HANA:
- The built-in Query Generator/Query Wizard execute SQL directly
- There are published books on writing SQL queries for Business One
- Crystal Reports integration connects directly to the database
- Third-party BI tools (Power BI, Tableau) connecting via ODBC is standard practice
- Many Business One partners and consultants provide SQL query libraries

For Business One on SQL Server, exporting to CSV is actually *less* common than direct SQL — because direct access is so easy and well-supported.

### Licensing barriers summary

| Variant | Direct DB access licensing | Risk level |
|---|---|---|
| Business One (SQL Server) | Included with proper SQL Server licensing — no additional SAP license needed for read-only access | **Low** |
| Business One (HANA) | HANA ODBC driver needed, but generally included | **Low** |
| ECC (any DB) | Requires full-use DB license (not runtime). Plus potential SAP Digital Access fees. | **High** |
| S/4HANA On-Prem | Requires HANA full-use license. Digital Access applies. | **High** |
| S/4HANA Cloud | Not available (API access only) | **N/A** |

---

## 4. Competitor claims and ecosystem

### BI tools

| Tool | SAP HANA | SAP ECC | SAP BW | Business One |
|---|---|---|---|---|
| **Power BI** | Native connector (DirectQuery via HANA ODBC). Certified. | Via SAP OData, RFC (needs gateway), or ETL pipeline | BW connector (MDX-based) | Via SQL Server connector (if on SQL Server) |
| **Tableau** | Native connector (JDBC-based). Certified SAP partner. | No native connector. Requires ETL or intermediate DB. | BW connector available | Via SQL Server connector |
| **ThoughtSpot** | Native connector (SAP HANA Embrace). SAP PartnerEdge member. Certified for live queries. | No direct connector. Marketplace partner (DI Squared) offers SAP connectivity. | Via marketplace | No specific connector |
| **Sigma Computing** | No native SAP connector. Supports cloud warehouses (Snowflake, BigQuery, Redshift, Databricks) and direct database connections (PostgreSQL, MySQL, SQL Server 2022/Azure SQL, AlloyDB, Starburst). | No | No | No — but could connect to underlying SQL Server if customer configures it directly |
| **Zenlytic** | No SAP connector. Warehouse-native. | No | No | No |
| **Omni Analytics** | No SAP connector. Warehouse-native. | No | No | No |

**Key insight:** None of Dashbud's closest competitors (Sigma, Zenlytic, Omni) have SAP-specific connectors or any SAP schema knowledge. Sigma has expanded beyond warehouses to support direct database connections (including SQL Server, PostgreSQL, MySQL), so it could technically connect to the SQL Server underlying SAP Business One — but it has no SAP-aware semantic layer or pre-built SAP models. Zenlytic and Omni remain warehouse-only. The tools with actual SAP connectors (Power BI, Tableau, ThoughtSpot) are enterprise-tier products with years of investment in SAP partnerships.

### ETL / data movement tools

| Tool | SAP ECC | S/4HANA | Business One | Method |
|---|---|---|---|---|
| **Fivetran** | Yes — via RFC (NetWeaver). Supports ECC on HANA, Oracle, DB2, SQL Server. Also supports OData/CDS views. Does NOT use ODP (avoids SAP's 2024 ODP-via-RFC prohibition). | Yes — same RFC connector + OData/CDS | Yes — dedicated Business One connector | Application layer (RFC), not direct DB |
| **Airbyte** | No native connector. SAP ECC is a notable gap. | SAP HANA connector exists but Airbyte no longer actively sells it. | Yes — via MSSQL connector for SQL Server deployments. No HANA support. | Database-level for Business One; gap for ECC |
| **Stitch (Talend)** | Limited. Community connectors only. | Limited | No dedicated connector | Varies |
| **CData** | Yes — ODBC/JDBC drivers for SAP ECC, SAP HANA, Business One. Third-party middleware approach. | Yes | Yes | Proprietary drivers that wrap RFC/BAPI |

**Fivetran is the clear leader** in SAP data extraction for mid-market. Their investment in RFC-based connectivity that avoids ODP is a significant technical moat.

---

## 5. Implications for Dashbud

### What to build / support

1. **SAP Business One on SQL Server: Market this today.** It's just SQL Server. Dashbud already supports it. The only work is testing against a Business One schema, creating sample queries, and building a "SAP Business One" page in our data source documentation. This is a real, legitimate claim.

2. **SAP Business One on HANA: Consider adding HANA support.** The HANA ODBC driver is well-documented. This would also unlock direct S/4HANA connectivity for on-premise customers (though the licensing story is murkier there).

3. **SAP ECC: Don't build a connector. Promote CSV import.** ECC customers are already accustomed to exporting data. Position Dashbud's CSV auto-append (via Google Drive) as the path: "Already exporting SAP data to spreadsheets? Dashbud picks it up automatically." This is honest and matches how these customers actually work.

4. **SAP S/4HANA: Future roadmap item.** OData/CDS view connector could be valuable but is a significant build. Not a priority for the current market position.

### What to say on the website

**Do say:**
- "Connect directly to SAP Business One" (with SQL Server qualifier in fine print)
- "Import data from any ERP — including SAP — via CSV or Google Sheets"
- "Works with your existing data export workflows"

**Do NOT say:**
- "Native SAP connector" (implies ECC/S/4HANA, which we don't support)
- "Connect to SAP" without qualification (too broad)
- Anything that implies real-time SAP ECC/S/4HANA connectivity

### Competitive positioning

None of the newer BI tools (Sigma, Zenlytic, Omni) have SAP-specific connectors. Sigma can now connect to SQL Server directly — meaning it could technically reach SAP Business One's underlying database — but it has no SAP schema awareness, no pre-built SAP models, and no semantic layer for SAP data. This is the same position Dashbud is in: raw database access without SAP-specific intelligence. The tools with actual SAP connectors and partnerships (Power BI, Tableau, ThoughtSpot) represent a different tier of investment.

For mid-market PE portfolio companies running SAP:
- **Business One customers** are an ideal fit — direct SQL Server connection, no licensing issues, familiar workflow
- **ECC customers** are a fit via export/import — and that's how most of them do reporting anyway
- **S/4HANA cloud customers** need ETL middleware (Fivetran) to get data into a warehouse before Dashbud or any warehouse-native tool can touch it

---

## Sources

- [SAP ECC Supported Databases — Cremencing](https://cremencing.com/critical-tips-every-it-team-needs-on-sap-ecc-supported-databases/)
- [ODBC Connection to SAP ECC Oracle Database — SAP Community](https://answers.sap.com/questions/11584187/odbc-connection-to-sap-ecc-oracle-database.html)
- [How to Get Data Directly from SAP ECC — Microsoft Fabric Community](https://community.fabric.microsoft.com/t5/Power-Query/How-get-data-directly-from-SAP-ECC/td-p/411305)
- [Direct SAP HANA Database Connectivity in RISE — SAP Community](https://community.sap.com/t5/enterprise-resource-planning-q-a/is-direct-sap-hana-database-connectivity-permitted-in-rise-sap-s-4hana/qaq-p/13632154)
- [SAP HANA ODBC Tutorial — SAP Developers](https://developers.sap.com/tutorials/hana-clients-odbc.html)
- [SAP Business One on HANA vs. MSSQL — AFON](https://www.afon.com.sg/blog/know-your-software-sap-business-one-on-hana-vs.-mssql)
- [SAP Business One Analytics: HANA vs SQL — ProjectLine](https://www.projectline.ca/blog/sap-business-one-analytics)
- [SAP Business One and Indirect Access — ASUG](https://www.asug.com/insights/sap-business-one-and-the-indirect-access-dilemma)
- [SAP Business One Data Hub — ZapBI](https://docs.zapbi.com/connectors/sap-business-one/)
- [SAP Digital Access Document Model 2026 — Redress Compliance](https://redresscompliance.com/sap-digital-access-document-explained)
- [SAP Digital Access Complete Guide 2026 — SAP Licensing Experts](https://saplicensingexperts.com/sap-digital-access-guide.html)
- [SAP Indirect Access vs Digital Access 2026 — Atonement Licensing](https://atonementlicensing.com/blog/sap-indirect-vs-digital-access/)
- [SAP Analytics & BI Licensing Guide — SAP Licensing Experts](https://saplicensingexperts.com/sap-analytics-bi-licensing-guide-for-global-it-procurement-leaders/)
- [Fivetran SAP Data Replication](https://www.fivetran.com/data-movement/sap-replication)
- [Fivetran Technical Deep Dive: SAP Data](https://www.fivetran.com/blog/a-technical-deep-dive-into-how-fivetran-centralizes-sap-data)
- [Fivetran SAP ERP on HANA Documentation](https://fivetran.com/docs/connectors/databases/sap/sap-erp-hana)
- [Fivetran SAP Business One Documentation](https://fivetran.com/docs/connectors/applications/sap-business-one)
- [Airbyte SAP Business One Connector](https://docs.airbyte.com/integrations/sources/sap-business-one)
- [Airbyte SAP HANA Connector](https://docs.airbyte.com/integrations/enterprise-connectors/source-sap-hana)
- [Power BI to SAP Integration Guide 2026 — ECOSIRE](https://ecosire.com/blog/power-bi-sap-integration-guide)
- [Power BI DirectQuery SAP HANA — Microsoft](https://learn.microsoft.com/en-au/power-bi/connect-data/desktop-directquery-sap-hana)
- [ThoughtSpot SAP HANA Partnership](https://www.thoughtspot.com/partners/sap-hana)
- [ThoughtSpot SAP Connectivity Marketplace — DI Squared](https://www.thoughtspot.com/atlas-marketplace/disquared/sap-connectivity)
- [ThoughtSpot SAP HANA Connection Docs](https://archive-docs-thoughtspot-com.vercel.app/cloud/26.3.0.cl/connections-hana-add)
- [Tableau SAP HANA Connector](https://help.tableau.com/current/pro/desktop/en-us/examples_saphana.htm)
- [Tableau SAP Solutions](https://www.tableau.com/solutions/sap)
- [Sigma Computing Supported Data Sources](https://help.sigmacomputing.com/docs/connect-to-data-sources)
- [CData SAP ODBC Guide 2026](https://www.cdata.com/blog/connect-sap-via-odbc-guide-2026)
- [SAP Business One SQL Queries — Packt](https://subscription.packtpub.com/book/programming/9781849682367/1/ch01lvl1sec02/1-sap-business-one-query-users-and-query-basics)
