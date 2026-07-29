---
title: "Infor ERP Systems — Connectivity Research"
visibility: private
---

# Infor ERP Systems — Connectivity Research

**Platforms covered:** Infor CloudSuite Industrial (SyteLine), Infor LN, Infor M3 (Movex), Infor Lawson
**Research date:** July 2026
**Ticket:** MKT-51L

---

## Executive summary

Infor is four distinct ERP platforms under one umbrella, each with different database backends and integration stories. For Dashbud's mid-market PE portfolio company target:

- **CloudSuite Industrial (SyteLine) version 10+** is the most relevant and most accessible. It runs exclusively on SQL Server, uses a .NET architecture, and direct SQL queries against the underlying database are a well-documented practice. This is a realistic direct-connect target today.
- **Infor LN** supports Oracle, SQL Server, and DB2, giving Dashbud a direct path on SQL Server deployments. The multi-database flexibility means you need to know which RDBMS the customer is running.
- **Infor M3** runs on DB2 or SQL Server. SQL Server deployments are directly accessible. DB2 deployments are accessible but Dashbud doesn't currently support DB2. M3 has a rich API layer (6,000+ API transactions) but the practical mid-market path is export or Data Lake.
- **Infor Lawson** supports Oracle, DB2, and SQL Server. SQL Server is recommended for all new on-premises deployments. Same story — SQL Server deployments work today.

**Bottom line for Dashbud:** Any Infor product deployed on SQL Server is a realistic direct-connect target today using Dashbud's existing SQL Server connector. This covers the majority of mid-market on-premises deployments, especially CloudSuite Industrial (SyteLine). For cloud-hosted Infor (multi-tenant CloudSuites), direct database access is restricted — Infor pushes ION API and Data Lake as the integration paths. CSV/Google Sheets import covers these cases well.

**Important nuance — older SyteLine versions:** SyteLine versions 7, 8, and 9 ran on Progress OpenEdge, a proprietary database with limited ODBC support. These versions are on sustaining maintenance only (no hotfixes or updates). Version 10+ moved to SQL Server exclusively. Any customer on an old Progress-based SyteLine is a candidate for the CSV export path, not direct connect.

---

## 1. Database layer by Infor variant

### CloudSuite Industrial (SyteLine)

SyteLine is Infor's ERP for mid-market discrete manufacturers. It was rebranded as CloudSuite Industrial (CSI) for cloud deployments.

**Database:**
- **Version 10+ (current): Microsoft SQL Server exclusively.** SQL Server 2016+ is the supported platform. The application database holds all business data (customers, items, orders, etc.).
- **Versions 7–9 (legacy): Progress OpenEdge.** These older versions used Progress 4GL (now "OpenEdge ABL") as both the application language and database engine. Progress is a proprietary database with limited external connectivity. These versions are on sustaining maintenance — no active development or critical fixes.

**Architecture:** .NET framework on Windows. Reporting uses SQL Server Reporting Services (SSRS). The planning database is memory-resident for performance, but all transactional data lives in SQL Server.

**Database accessibility (version 10+):**
- Standard SQL Server instance, accessible via ODBC, JDBC, TDS protocol
- BI tools connecting via SQL Server is a documented, supported practice
- Many customers use Power BI connected directly to the SyteLine SQL Server database
- SSRS reports connect via ODBC to the SyteLine database server

**Drivers/protocols:**
- SQL Server ODBC / JDBC / ADO.NET (standard Microsoft drivers)
- Infor ION API (REST-based, for cloud deployments)
- Infor ION Connect (file-based data exchange)

### Infor LN

LN is Infor's complex, project-based ERP for larger discrete manufacturers (aerospace, defense, automotive, industrial equipment). It has roots in the Baan ERP system.

**Supported databases:**
- **Oracle Database**
- **Microsoft SQL Server**
- **IBM DB2**

LN supports all three simultaneously — a single installation can have data in multiple RDBMS products. Each has a dedicated database driver documented in separate Infor technical reference guides.

**Database accessibility:**
- The database driver provides an interface between the LN application virtual machine and the specific RDBMS. All LN application data is stored in standard relational tables managed by the chosen RDBMS.
- The driver communicates with the RDBMS through standard SQL statements and the native API of the RDBMS.
- Direct SQL access to the underlying database is technically possible with appropriate database credentials.

**Drivers/protocols:**
- Oracle: Oracle JDBC, Oracle OCI
- SQL Server: SQL Server Native Client (SNAC), ODBC, JDBC
- DB2: DB2 CLI, ODBC, JDBC
- Infor ION API Gateway (REST endpoints exposing LN business logic)
- BOD (Business Object Document) messaging via ION

### Infor M3

M3 (formerly Movex) is Infor's ERP for process manufacturing and distribution (food & beverage, chemicals, pharmaceuticals, fashion, distribution).

**Supported databases:**
- **IBM DB2** (most common, especially on AS/400/iSeries)
- **Microsoft SQL Server**
- Oracle is mentioned in some contexts but DB2 and SQL Server are the primary supported backends for direct access

**Database accessibility:**
- Direct database access is configurable — Infor documents "direct access to M3 database" with configuration for both DB2 and SQL Server targets
- M3 has a particularly rich API layer: **6,000+ API transactions** making most business logic accessible to external applications
- External clients access M3 APIs through REST via the API Gateway or ION API using OAuth 2.0
- For large-scale data retrieval, Infor recommends the **Data Lake** path rather than direct API calls

**Drivers/protocols:**
- DB2 ODBC/JDBC/CLI (for DB2 deployments)
- SQL Server ODBC/JDBC (for SQL Server deployments)
- Infor Compass JDBC driver (for Data Lake access — latest version: infor-compass-jdbc-2025.06.05.jar)
- ION API (REST, OAuth 2.0)
- JDBC-ODBC bridge available for Compass connectivity

### Infor Lawson

Lawson is Infor's ERP primarily for service industries (healthcare, public sector, hospitality). Lawson S3 handles financials and supply chain; Lawson M3 is the same product as Infor M3 above.

**Supported databases:**
- **IBM DB2** (including DB2 LUW — Linux, Unix, Windows)
- **Oracle Database**
- **Microsoft SQL Server** — recommended for all new on-premises deployments (SQL Server 2019+)

**Database accessibility:**
- The Lawson Database Server (ladb) connects the Lawson runtime to the underlying RDBMS through database-specific drivers
- ladb mediates between the Lawson runtime and the database — external tools would bypass this and connect to the raw RDBMS
- Direct database access is technically possible with database credentials

**Drivers/protocols:**
- Standard drivers for whichever RDBMS is deployed
- Infor ION for application-level integration

---

## 2. Realistic connectivity path

### Connectivity rating by variant

| Variant | Typical DB | Rating | Path | Feasibility for Dashbud |
|---|---|---|---|---|
| **CSI/SyteLine 10+ (on-prem)** | SQL Server | **Direct SQL** | Standard SQL Server ODBC/JDBC | **High** — works today with existing connector |
| **CSI/SyteLine (cloud/MT)** | SQL Server (managed) | API / Export | ION API, Data Lake, or CSV export | Medium — no direct DB access in multi-tenant |
| **SyteLine 7–9 (legacy)** | Progress OpenEdge | **Export only** | CSV/Excel export | **High via CSV** — Progress DB not practically accessible |
| **LN (on SQL Server)** | SQL Server | **Direct SQL** | Standard SQL Server ODBC/JDBC | **High** — works today |
| **LN (on Oracle)** | Oracle | Direct SQL | Oracle ODBC/JDBC | Low — Dashbud doesn't support Oracle |
| **LN (on DB2)** | DB2 | Direct SQL | DB2 ODBC/JDBC | Low — Dashbud doesn't support DB2 |
| **M3 (on SQL Server)** | SQL Server | **Direct SQL** | Standard SQL Server ODBC/JDBC | **High** — works today |
| **M3 (on DB2)** | DB2 | Direct SQL / API | DB2 drivers or ION API | Low — no DB2 support, API would need building |
| **M3 (cloud)** | Managed | API / Data Lake | ION API, Compass JDBC, Data Lake | Low — requires API connector |
| **Lawson (on SQL Server)** | SQL Server | **Direct SQL** | Standard SQL Server ODBC/JDBC | **High** — works today |
| **Lawson (on Oracle/DB2)** | Oracle or DB2 | Direct SQL | Native RDBMS drivers | Low — no Oracle/DB2 support |

### Can Dashbud connect directly to the underlying database?

**Any Infor product on SQL Server (on-premises): Yes, today.** This is a standard SQL Server database. Dashbud's existing SQL Server connector works. The key question is always: "What database is underneath?"

**Infor products on Oracle or DB2: Not currently.** Would require adding Oracle or DB2 as supported databases. DB2 is common in M3 shops (especially former AS/400 environments). Oracle is common in larger LN deployments.

**Infor cloud/multi-tenant deployments: No direct DB access.** Infor's multi-tenant CloudSuite deployments restrict direct database access. The designated paths are:
1. **ION API Gateway** — REST endpoints for real-time, transactional data access
2. **Infor Data Lake** — continuously updated near-real-time data lake, accessible via Compass JDBC driver
3. **ION Connect** — file-based data exchange (essentially managed CSV/XML export)
4. **Birst** — Infor's own BI tool, which has native Data Lake connectors

### Infor ION as an integration layer

ION (Intelligent Open Network) is Infor's middleware platform. It provides three integration mechanisms:

1. **BOD messaging** — event-driven, asynchronous (Business Object Documents). Good for transactional integration, not great for bulk reporting data.
2. **ION API Gateway** — REST APIs exposing application functionality. Supports OAuth 2.0. Good for targeted queries but not designed for full data extraction.
3. **ION Connect** — file-based data exchange (CSV, XML, flat files). Can schedule exports. This is essentially a managed version of what mid-market customers already do manually.

For Dashbud's purposes, ION Connect is the most relevant — it automates the CSV export workflow that many customers already use. A customer could configure ION Connect to export data to Google Drive, and Dashbud's CSV auto-append from Google Drive picks it up.

---

## 3. What users actually do

### Mid-market CSI/SyteLine customers (the dominant Infor mid-market segment)

SyteLine is the most common Infor product in Dashbud's target market. These customers typically get data out through:

1. **SSRS reports + Excel export:** The most common approach. SyteLine ships with SQL Server Reporting Services integration. Users run SSRS reports and export to Excel. Many companies have a library of custom SSRS reports built over years.

2. **Direct SQL queries via Power BI:** Increasingly common. Since SyteLine 10+ is just SQL Server, power users and IT staff connect Power BI directly to the database. This is documented and supported by Infor partners.

3. **Third-party report writers:** Tools like B2Win Suite (25+ years serving Infor customers) specialize in extracting ERP data to Excel, with specific support for Infor LN, CloudSuite Industrial, and M3.

4. **Scheduled exports to Excel/CSV:** Many companies, especially those without strong IT departments, rely on manual or scheduled data dumps. This matches the pattern Dashbud already handles well (e.g., Omega Molding's IBM Informix → Google Drive → Dashbud flow).

5. **Infor Birst:** Infor's own embedded analytics platform. Has native Data Lake connectors. However, Birst is an additional cost and many mid-market companies find it complex and expensive for their needs.

### M3 customers

M3 customers have a broader toolkit:
- **M3 APIs** (6,000+ transactions) for programmatic access
- **Data Lake + Compass** for bulk data access — Python scripts hitting Compass APIs and posting to SQL Server for downstream BI
- **SSIS (SQL Server Integration Services)** ETL pipelines pulling from M3 into analytics databases
- **Direct ODBC** for data warehousing tools like QlikView or Cognos
- **Excel-based reporting** remains very common, with tools like NAZDAQ automating Infor ERP-to-Excel data pipelines

### LN customers

LN tends to serve larger manufacturers with more IT resources:
- Direct database access is more common here because these companies have DBAs
- Infor's XML-based reporting via Adapter4ERP
- ION API for programmatic integration
- Many LN customers have a reporting database or data warehouse separate from the transactional system

### The CSV/Excel reality

Across all Infor products, **the dominant mid-market pattern is export to spreadsheets.** Phocas Software (an analytics vendor with Infor Marketplace accreditation) found that without automated data extraction, most companies "resort to dumping data into spreadsheets." This is exactly the workflow Dashbud's CSV import and Google Sheets connector already serves.

---

## 4. Competitor claims and ecosystem

### BI tools

| Tool | Infor CSI/SyteLine | Infor M3 | Infor LN | Infor Lawson | Method |
|---|---|---|---|---|---|
| **Power BI** | Via SQL Server connector (documented, common) | Via SQL Server or DB2 connector | Via SQL Server/Oracle/DB2 connector | Via SQL Server/Oracle/DB2 connector | Direct DB — no "Infor" connector, connects to underlying RDBMS |
| **Tableau** | Via SQL Server connector | Via SQL Server or DB2 connector | Via SQL Server/Oracle/DB2 connector | Via SQL Server/Oracle/DB2 connector | Direct DB — same approach as Power BI |
| **ThoughtSpot** | No native connector | No native connector | No native connector | No native connector | ThoughtSpot now supports direct SQL Server, MySQL, PostgreSQL, and Oracle connections (in addition to cloud warehouses). Could connect to Infor's underlying SQL Server database — but has no Infor-specific connector or schema awareness. |
| **Sigma Computing** | No connector | No connector | No connector | No connector | Sigma now supports direct SQL Server, MySQL, and PostgreSQL connections (in addition to cloud warehouses like Snowflake, BigQuery, Databricks). Could connect to Infor's underlying SQL Server — but has no Infor-specific connector or schema awareness. |
| **Zenlytic** | No connector | No connector | No connector | No connector | Warehouse-native only |
| **Omni Analytics** | No connector | No connector | No connector | No connector | Warehouse-native only |
| **Infor Birst** | Native (Data Lake connector) | Native (Data Lake connector) | Native (Data Lake connector) | Native (Data Lake connector) | Infor's own BI — tightly integrated |
| **Phocas** | Infor Marketplace accredited connector | Infor Marketplace accredited | Infor Marketplace accredited | N/A | Reads approved tables or API endpoints |

**Key insight:** No major BI tool has a dedicated "Infor connector." Power BI and Tableau connect to Infor by connecting to the underlying SQL Server, Oracle, or DB2 — exactly what Dashbud would do. ThoughtSpot and Sigma have expanded beyond cloud-warehouse-only connectivity and now support direct SQL Server, MySQL, and PostgreSQL connections, so they could also connect to Infor's underlying SQL Server — but they still have no Infor-specific connectors or schema awareness. Zenlytic and Omni remain warehouse-only. Phocas and Birst are the only tools with Infor-specific integration, and both are niche.

### ETL / data movement tools

| Tool | Infor Support | Method | Notes |
|---|---|---|---|
| **Fivetran** | No native Infor connector. Community feature request exists for Infor Data Lake/Cloud connector. | N/A | Notable gap — Fivetran invested heavily in SAP but not Infor |
| **Airbyte** | No native Infor connector | Would use generic database connectors (MySQL, PostgreSQL, SQL Server) against underlying RDBMS | Open-source, could build custom |
| **Stitch** | No native Infor connector | Generic database connectors only | Limited |
| **ZappySys** | Infor Data Lake Connector (ODBC PowerPack) | Compass JDBC-to-ODBC bridge for Power BI, Excel, Informatica, SQL Server | Third-party bridge solution |
| **TimeXtender** | Infor M3 (Movex) adapter; Infor Data Fabric ingestion | Dedicated adapter for M3; Data Fabric API for newer Infor OS | Specialized Infor data warehouse tool |
| **Omnata** | Infor Data Lake plugin for Snowflake | Compass JDBC Driver to extract from Data Lake | For Snowflake-centric architectures |
| **CData** | Generic ODBC/JDBC drivers | Wraps various protocols into standard ODBC | Third-party middleware approach |

**Key insight:** The ETL ecosystem for Infor is underdeveloped compared to SAP. Fivetran — the market leader — does NOT have an Infor connector (there's a community feature request but no product). This means mid-market Infor customers have fewer modern, automated paths to get data out. They're more likely to be stuck on manual exports or older ETL tools (SSIS, Informatica). This is an opportunity for Dashbud's "meet you where you are" positioning.

---

## 5. Implications for Dashbud

### What to build / support

1. **Infor CloudSuite Industrial (SyteLine) on SQL Server: Market this today.** It's just SQL Server. Dashbud already supports it. SyteLine is the most common Infor product in mid-market discrete manufacturing — exactly our PE portfolio company target. The only work is testing against a SyteLine schema and building documentation.

2. **Any Infor product on SQL Server: Also works today.** LN, M3, and Lawson on SQL Server deployments are all accessible. This covers a significant portion of mid-market on-prem Infor installations, especially newer ones (SQL Server is recommended for all new Lawson deployments).

3. **MySQL is NOT relevant here.** Unlike some ERPs, no Infor product uses MySQL as its backend. PostgreSQL is also not used. The relevant Dashbud connectors are SQL Server (primary) and potentially DB2/Oracle (future).

4. **Legacy SyteLine (Progress/OpenEdge) and cloud deployments: CSV import path.** These customers can't do direct SQL. Position CSV auto-append via Google Drive or Google Sheets as the integration path. Many are already exporting to spreadsheets anyway.

5. **Infor ION Connect → Google Drive → Dashbud: Document this flow.** For cloud-hosted Infor customers, ION Connect can schedule file exports. If those land in Google Drive, Dashbud's auto-append picks them up. This is a legitimate, automated pipeline that doesn't require direct DB access.

### What to say on the website

**Do say:**
- "Connect directly to Infor CloudSuite Industrial (SyteLine)" — this is accurate, it's SQL Server underneath
- "Works with Infor LN, M3, and Lawson on SQL Server"
- "Import data from any ERP — including Infor — via CSV or Google Sheets"
- "No Infor-specific connectors needed — we connect to the database your ERP already runs on"

**Do NOT say:**
- "Native Infor connector" — there isn't one, and no competitor has one either
- "Connect to Infor M3" without qualification — many M3 installations run on DB2, which Dashbud doesn't support
- Anything implying connectivity to Infor's multi-tenant cloud without qualification

### Competitive positioning

**Dashbud is on equal footing with every competitor here.** No BI tool — not Power BI, not Tableau, not ThoughtSpot, not Sigma — has a native Infor connector. Everyone connects to the underlying database. ThoughtSpot and Sigma now support direct SQL Server connections (not just cloud warehouses), so they could theoretically connect to Infor on SQL Server — but they have no Infor-specific schema intelligence, making the raw database connection of limited value without significant setup. Since Dashbud supports SQL Server and adds a semantic model layer that can translate cryptic ERP schemas into business terms, it offers a more complete solution.

The real competitive angle: **Fivetran doesn't have an Infor connector.** This means the "modern data stack" path (Infor → Fivetran → Snowflake → Sigma/ThoughtSpot) has a broken link for Infor customers. While ThoughtSpot and Sigma can now connect to SQL Server directly (bypassing the need for a warehouse), they still lack any Infor-specific schema awareness. Dashbud's direct-to-database approach with semantic model translation offers a genuine advantage — we skip the ETL layer entirely, connect to the SQL Server that Infor is already running on, and provide the schema intelligence layer that makes the data usable.

For mid-market PE portfolio companies running Infor:
- **On-prem SQL Server deployments** (the majority): Direct SQL Server connection, same as Power BI would use
- **Legacy Progress/OpenEdge deployments:** CSV export → Google Drive → Dashbud auto-append
- **Cloud/multi-tenant deployments:** ION Connect export → Google Drive → Dashbud, or Data Lake → export → Dashbud

---

## Sources

- [Infor CloudSuite Industrial 10 Guide to Technology](https://support.infor.com/esknowbase/root/DLPublic/58448/csi_guide_to_technology10.pdf)
- [What Is Infor SyteLine (CloudSuite Industrial) ERP? — Godlan](https://godlan.com/what-is-syteline-erp/)
- [Infor CloudSuite Industrial (CSI) — ESSoft](https://www.essoft.com/products/cloudsuite-industrial-erp)
- [Infor LN Technical Reference Guide for Oracle Database Driver](https://docs.infor.com/ln/10.6/en-us/lnolh/docs/ln_10.6_lndboradrvtrg__en-us.pdf)
- [Infor LN Technical Reference Guide for SQL Server](https://docs.infor.com/ln/10.7/en-us/lnolh/docs/ln_10.7_lndbsqldbdrvtrg__en-us.pdf)
- [Infor LN Technical Reference Guide for DB2 Database Driver](https://docs.infor.com/ln/10.7/en-us/lnolh/docs/ln_10.7_lndbdb2drvtrg__en-us.pdf)
- [Configuring for Direct M3 Database Access — Infor Docs](https://docs.infor.com/m3esls/14.x/en-us/useradminlib_on-premises/iecdsug/zzs1592321925321.html)
- [Infor M3 Integration Toolkit — Mathias Wallgren / LinkedIn](https://www.linkedin.com/pulse/infor-m3-integration-toolkit-what-use-when-mathias-wallgren)
- [Building a Mirrored Database for Infor M3 Reporting — LinkedIn](https://www.linkedin.com/pulse/building-mirrored-database-infor-m3-reporting-dirk-hoag)
- [Infor Lawson Database Server — Infor Docs](https://docs.infor.com/lsf/10.0/en-us/lsfwinolh/lsfelasrv_windows_oracle_ibmdb2_mssql_websphere/fks1546290847720.html)
- [DB2 and Lawson Application Lessons Learned — XTIVIA](https://www.xtivia.com/blog/db2-lawson-application-lessons-learned/)
- [Infor ION Integration Guide — SAMA Consulting](https://samaconsultinginc.com/blogs/infor-ion-integration-guide-streamlining-enterprise-systems-for-2025/)
- [Infor ION Connect Integration Guide — Netray](https://www.netray.co/resources/infor-ion-connect-integration-guide)
- [Infor LN ION API Integration — Netray](https://www.netray.co/resources/infor-ln-ion-api-integration)
- [Infor Data Fabric — Infor OS (PDF)](https://infoteam.no/wp-content/uploads/2025/03/Data-Fabric.pdf)
- [Extracting Data from Data Lake — Infor Docs](https://docs.infor.com/inforos/2024.x/en-us/useradminlib_cloud/datafabrug/zkp1631199544812.html)
- [Infor Data Lake Connector for Power BI — ZappySys](https://zappysys.com/api/integration-hub/infor-data-lake-connector/power-bi)
- [Connect Infor Compass JDBC in ODBC Apps — ZappySys](https://zappysys.com/blog/connect-infor-compass-jdbc-driver-odbc-apps-power-bi-excel-informatica-sql-server/)
- [Infor Birst Analytics — Infor](https://www.infor.com/platform/data-insights/birst-analytics)
- [Automate Infor ERP-to-Excel Data Pipelines — NAZDAQ](https://www.nazdaq-it.com/blog/automate-and-optimize-your-infor-erp-to-excel-data-pipelines-with-these-12-game-changing-features/)
- [How to Extract Data from ERP Systems — Phocas](https://www.phocassoftware.com/resources/blog/erp-data-extraction)
- [Infor SyteLine with Power BI Connector — Fidel Softech](https://www.fidelsoftech.com/lp/infor-syteline-power-bi-connector/)
- [Infor SyteLine Reports in Power BI — PowerDAX](https://powerdax.com/infor-syteline-reports-in-power-bi/)
- [ODBC and Power BI Connections — Infor Global Community](https://community.infor.com/discussion/34973/odbc-and-power-bi-connections)
- [Infor ERP Connecting to Power BI — Microsoft Fabric Community](https://community.fabric.microsoft.com/t5/Desktop/Infor-ERP-Connecting-to-Power-BI-Reporting/td-p/3760969)
- [Fivetran Community: New Connector Request — Infor Data Lake](https://support.fivetran.com/hc/en-us/community/posts/18697482391063-New-Connector-Infor-Data-Lake-Infor-Cloud)
- [Infor SyteLine Product Support Lifecycle — ERP Advisors Group](https://www.erpadvisorsgroup.com/blog/infor-syteline-product-support-lifecycle)
- [OpenEdge Advanced Business Language — Wikipedia](https://en.wikipedia.org/wiki/OpenEdge_Advanced_Business_Language)
- [ODBC with Progress Version 8 — ProgressTalk](https://www.progresstalk.com/threads/odbc-with-progress-version-8.24241/)
- [Infor ERP SyteLine — Abbey Code](https://www.abbeycode.com/blog/2019/8/13/infor-erp-syteline)
- [Lawson ERP Guide 2026 — ERP Research](https://www.erpresearch.com/en-us/infor-lawson)
- [Infor LN vs M3 vs CloudSuite Industrial — ERP Research](https://www.erpresearch.com/en-us/infor-ln-vs-m3-vs-cloudsuite)
- [Optimizing Infor LN Performance — SAMA Consulting](https://samaconsultinginc.com/blogs/optimizing-infor-ln-performance-database-tuning-and-memory-management-best-practices/)
- [Infor M3 Movex Adapter — TimeXtender](https://legacysupport.timextender.com/hc/en-us/articles/360051847871-Infor-M3-Movex-Adapter)
- [Infor Data Lake — Omnata Docs](https://docs.omnata.com/omnata-product-documentation/omnata-sync-for-snowflake/apps/infor-data-lake)
