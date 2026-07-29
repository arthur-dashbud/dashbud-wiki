---
title: "IBM Informix — ERP/Legacy Connectivity Research"
visibility: private
---

# IBM Informix

**Research date:** 2026-07-28
**Relevance:** Omega Molding (first customer) runs Informix as their ERP database. Currently exports CSVs to Google Drive for Dashbud ingestion.

---

## 1. Database Layer

### What is it?

IBM Informix is a full relational database management system (RDBMS) — not an application with a proprietary data store. It speaks SQL directly and has been around since the 1980s. It is widely used in retail point-of-sale, financial services, manufacturing, and IoT/time-series applications. It is known for a very low memory footprint and high reliability, which is why it persists in embedded and mid-market environments where "it just works" and nobody touches it.

### Current versions

- **Informix 14.10** — current release, fully supported
- **Informix 12.10** — end of support April 30, 2026 (just expired or expiring)
- **Informix 11.70** — end of support September 2020
- **Informix 11.50** — end of support April 2018
- **Informix 4GL** — the application development language historically used with Informix. Still in use via third-party successors (4Js Genero, Querix Lycia). IBM withdrew continuing support for all Informix products including 4GL effective April 30, 2025.

**Mid-market reality:** Companies like Omega are very likely running 11.70 or 12.10 — versions that are at or past end of support. Upgrading Informix is not something a 50-person manufacturer with no DBA is going to do voluntarily.

### Is the database directly accessible?

**Yes.** Unlike some ERP systems where the database is locked behind an application layer, Informix is an exposed RDBMS. If you have credentials and network access, you can connect and run SQL queries against it. The data model will be application-specific (whatever the ERP/4GL app created), but the database itself is fully queryable.

### Available drivers and protocols

Informix supports multiple connectivity paths:

| Protocol | Details |
|----------|---------|
| **ODBC** | IBM Informix ODBC Driver (ODBC 3.8 compliant). Ships with the Informix Client SDK. Also available from Progress DataDirect (certified with Power BI, Tableau, Informatica, Cognos, SAS). Third-party: CData ODBC driver. |
| **JDBC** | IBM Informix JDBC Driver (current version 25.0.9539, updated Feb 2026). Standard JDBC architecture. |
| **DRDA** | Distributed Relational Database Architecture — IBM's standard protocol for cross-platform DB access. Default port 9089. This is the protocol Microsoft's Power BI connector uses. |
| **Native protocol** | Proprietary IBM Informix client-to-server protocol. Requires Informix Client SDK. |
| **Python** | Multiple options: PyInformix (via ibm_db ODBC or ifx_jdbc JDBC), CData Python Connector, OpenInformix native driver. SQLAlchemy adapter available (InformixAlchemy on GitHub). |
| **REST API** | Not native to Informix itself. Would require middleware. |

**Bottom line:** Informix is one of the more accessible legacy databases. It has standard ODBC/JDBC drivers, a DRDA protocol, and even Python/SQLAlchemy support. Technically, connecting is straightforward.

---

## 2. Realistic Connectivity Path

### Rating: Direct SQL is technically feasible; Export-import is what actually happens

**Technical assessment:** A tool like Dashbud that connects via standard database drivers (as it does with PostgreSQL, MySQL, SQL Server) could connect directly to Informix. The path would be:

1. Install the IBM Informix ODBC or JDBC driver
2. Get connection credentials (host, port, database name, user/pass)
3. Connect and query via SQL

This is conceptually identical to how Dashbud connects to PostgreSQL today.

### Why it doesn't happen in practice

For mid-market PE portfolio companies, several barriers make direct connection unlikely even though it's technically possible:

1. **Network access:** The Informix server is almost certainly behind a firewall, often on a factory floor or in a closet server room. Opening a port (default 9089 for DRDA, or the native protocol port) requires IT involvement that may not exist.

2. **Credentials:** Someone needs to know the Informix admin credentials or create a read-only user. In a 50-person manufacturer, the person who set up the system may have left years ago.

3. **Licensing uncertainty:** IBM Informix licensing is complex. Editions range from Express to Enterprise, with PVU-based pricing ($57-$540/PVU depending on edition). Adding external connections may raise licensing questions — does the BI tool count as an "Authorized User"? Mid-market companies with limited IT staff are unlikely to want to investigate this.

4. **Version risk:** If the company is running 11.70 or 12.10 (past or near end of support), adding new external connections to an unsupported database feels risky. Nobody wants to be the person who broke the ERP.

5. **Data model complexity:** Even with SQL access, the tables created by a 4GL application may use cryptic naming conventions, proprietary schemas, and undocumented relationships. You can query `SELECT * FROM some_table`, but knowing which tables contain the data you need is non-trivial without documentation.

6. **DRDA configuration:** The Informix server must be explicitly configured to accept DRDA connections. Older installations may not have this enabled. The alternative (native protocol) requires the Informix Client SDK on the connecting machine.

### What Dashbud would actually need to build

If Dashbud wanted to offer "direct Informix connection":

- Support for ODBC or JDBC Informix drivers in the connection layer
- Handle the DRDA protocol (if going through that path) or the native Informix protocol
- SSL/TLS support for encrypted connections
- Likely: guidance documentation for customers on how to configure their Informix server to accept external connections

The engineering lift is moderate — it's a standard SQL database with standard drivers. The harder problem is customer-side: getting them to open network access and provide credentials for a system they treat as a black box.

---

## 3. What Users Actually Do

### The CSV export pattern is the norm, not the exception

For mid-market companies running Informix, the dominant data extraction pattern is:

1. **Scheduled exports from the ERP application** — The 4GL application has built-in report/export functionality. Users run reports that output CSV or flat files.
2. **Manual exports** — Users run queries or reports on demand and save the output.
3. **File-based ETL** — Export files land on a shared drive, FTP server, or (increasingly) cloud storage like Google Drive. A downstream tool picks them up.

This is exactly what Omega does: export from Informix to Google Drive, Dashbud auto-appends from Google Drive.

### Why direct DB access is uncommon

- **No DBA:** Mid-market companies rarely have a database administrator. The ERP vendor or a consultant set up the system years ago.
- **Fear of breaking production:** The Informix database is the live production system. Companies are wary of external tools connecting and potentially impacting performance or data integrity.
- **Vendor lock-in:** The ERP application vendor may discourage or not support direct database access, preferring customers use their built-in reporting tools.
- **Good enough:** The CSV export workflow, while manual and limited, works well enough for companies that have never had real BI.

### ETL tools used in this space

When companies do move beyond CSV exports, they typically use:

- **SSIS (SQL Server Integration Services)** — common in Microsoft shops; connects to Informix via ODBC driver
- **IBM InfoSphere DataStage** — IBM's own ETL tool, naturally supports Informix
- **Python scripts** — increasingly common; PyInformix or CData connector with pandas/petl
- **Power Query** — for companies already in the Microsoft ecosystem

These are all IT-driven solutions that require technical staff to set up and maintain — not self-service.

---

## 4. Competitor Claims

### BI Tools

| Tool | Informix Support | Details |
|------|-----------------|---------|
| **Power BI** | Yes — built-in connector | Microsoft has a native Informix connector using DRDA protocol. Available in Power BI Desktop and Power BI dataflows. Requires Informix server to have DRDA enabled (port 9089). Does NOT use ODBC — uses DRDA only. |
| **Tableau** | Via ODBC only | No native Informix connector. Users connect through "Other Databases (ODBC)" with the IBM Informix ODBC driver installed. Third-party CData connector also available. 64-bit driver required for Desktop 2023.3+. |
| **ThoughtSpot** | No | ThoughtSpot connects to cloud data warehouses (Snowflake, BigQuery, Redshift, Databricks) and standard databases (SQL Server, MySQL, PostgreSQL, Oracle, SAP HANA). Does NOT support Informix or other legacy databases. Offers "Generic JDBC" as a fallback but Informix is not a listed source. |
| **Sigma** | No | Sigma connects to cloud data warehouses (Snowflake, BigQuery, Redshift, Databricks), standard databases (PostgreSQL, MySQL, SQL Server 2022/Azure SQL Managed Instance), and other sources (Starburst, AlloyDB). No legacy database support — Informix is not listed. |

**Key insight:** Power BI is the only major BI tool with a built-in Informix connector. ThoughtSpot and Sigma have expanded beyond cloud warehouses to support standard databases like SQL Server, PostgreSQL, and MySQL — but they still do not support legacy systems like Informix. This is a meaningful gap for companies running older infrastructure that can't simply swap in a supported database.

### ETL / Data Integration Tools

| Tool | Informix Support | Details |
|------|-----------------|---------|
| **Fivetran** | No native connector | Feature has been requested by users. Fivetran provides Connector SDK examples (Python with ibm_db or jaydebeapi/JDBC) for building a custom connector, but does not offer a managed Informix connector. |
| **Airbyte** | Not listed | Informix does not appear in Airbyte's connector catalog (~600+ connectors). A custom connector could theoretically be built. |
| **Stitch** | Not listed | No Informix connector in Stitch's catalog. |
| **CData** | Yes — comprehensive | CData offers ODBC, JDBC, Python, Power BI, Tableau, and ADO.NET drivers for Informix. CData is effectively the third-party ecosystem solution for Informix connectivity. Commercial product. |
| **Progress DataDirect** | Yes — ODBC/JDBC | DataDirect offers certified Informix ODBC and JDBC drivers. Positioned for enterprise connectivity. |

**Key insight:** The modern cloud-native ETL tools (Fivetran, Airbyte, Stitch) do not support Informix. If a company wants to get Informix data into a cloud warehouse for use with ThoughtSpot or Sigma, they would need to build a custom pipeline or use CData/DataDirect drivers manually. This is a significant friction point for mid-market companies.

### What this means for Dashbud

Nobody in the modern analytics stack is making it easy to connect to Informix. The market assumption is that data lives in a cloud warehouse. For mid-market PE portfolio companies running legacy Informix:

- ThoughtSpot and Sigma now support standard databases (SQL Server, PostgreSQL, MySQL) but still have no Informix support
- Power BI can connect directly (via DRDA) but requires configuration
- Tableau can connect via ODBC with manual driver setup
- Fivetran/Airbyte can't help without custom development

Dashbud's CSV-import-from-Google-Drive approach is actually well-suited to how these companies operate today. A future direct Informix connector would be a genuine differentiator, but the CSV/file path should not be positioned as a workaround — it's the pragmatic solution that matches how these companies actually work.

---

## Dashbud Implications

### Short term (current product)
- **CSV auto-append from Google Drive is the right approach** for Informix customers today
- Position this as a feature, not a limitation: "Works with your existing data export workflows"
- Do not claim "Informix connector" on the website

### Medium term (if demand warrants)
- A direct Informix connector is technically feasible using ODBC/JDBC drivers
- Engineering effort: moderate (standard SQL database with available drivers)
- Customer effort: significant (network access, credentials, DRDA configuration)
- Licensing: needs investigation per customer — could be a blocker

### Positioning
- Against ThoughtSpot/Sigma: "ThoughtSpot and Sigma support standard databases but still can't touch legacy systems like Informix — Dashbud works with your data however it comes out"
- Against Power BI: "We make it simple — no DRDA configuration, no driver installation"
- General: "Whether you connect directly or export to Google Drive, Dashbud works with your legacy data"

---

## Sources

- [IBM Informix ODBC Driver Documentation](https://www.ibm.com/docs/en/informix-servers/14.10.0?topic=driver-what-is-informix-odbc)
- [Informix JDBC Driver — DbSchema](https://dbschema.com/jdbc-driver/informix.html)
- [Progress DataDirect Informix ODBC Driver](https://www.progress.com/odbc/ibm-informix)
- [CData IBM Informix Drivers & Connectors](https://www.cdata.com/drivers/ibminformix/)
- [OpenInformix / InformixAlchemy — GitHub](https://github.com/OpenInformix/InformixAlchemy)
- [PyInformix — PyPI](https://pypi.org/project/PyInformix/)
- [IBM Informix DRDA Overview](https://www.ibm.com/docs/en/informix-servers/14.10.0?topic=communications-overview-drda)
- [Compare IBM Informix v.15 Editions — IIUG](https://www.iiug.org/en/2019/10/08/compare-informix/)
- [IBM Informix Licensing — IBM Licensing Experts](https://ibmlicensingexperts.com/blog/ibm-informix-licensing)
- [Informix Licensing Metrics — OMTCO](https://omtco.eu/references/ibm/ibm-informix-product-editions-metrics-and-licensing-restrictions/)
- [Informix Products Lifecycle — CURSOR Distribution](https://www.cursor-distribution.de/en/support-informix/informix-lifecycle)
- [Continuing Support for IBM Informix Ends April 2025 — IBM](https://www.ibm.com/support/pages/continuing-support-ibm-informix-ends-30-april-2025)
- [Informix Connector — Microsoft Learn (Power BI)](https://learn.microsoft.com/en-us/connectors/informix/)
- [Informix Connector in Power BI Dataflows — Microsoft](https://learn.microsoft.com/en-us/power-platform-release-plan/2022wave2/data-integration/informix-connector-power-bi-dataflows)
- [Tableau ODBC Documentation](https://help.tableau.com/current/pro/desktop/en-us/odbc_tableau.htm)
- [ThoughtSpot Cloud Connections](https://docs.thoughtspot.com/cloud/latest/connections)
- [Sigma Computing — Connect to Data Sources](https://help.sigmacomputing.com/docs/connect-to-data-sources)
- [Fivetran Informix Feature Request](https://support.fivetran.com/hc/en-us/community/posts/4440813334167-New-Connector-IBM-Informix)
- [Fivetran Connector SDK Examples](https://fivetran.com/docs/connector-sdk/examples)
- [SSIS Extraction from Informix — David Bridge](https://davidbridge.wordpress.com/2012/05/30/extraction-from-informix-database-using-ssis-data-warehouse-etl/)
- [Power BI to Informix DRDA Issue — Community](https://community.powerbi.com/t5/Desktop/Power-Bi-to-Informix-DRDA-issue/td-p/1052226)
- [Informix End of Support Dates — IIUG](https://www.iiug.org/en/informix/informix-end-of-support-dates/)
