---
title: "EMR/EHR Systems — Healthcare Connectivity Research"
visibility: private
---

# EMR/EHR Systems: Epic, Cerner (Oracle Health), Athenahealth

**Research date:** 2026-07-28
**Relevance:** Mid-market healthcare organizations are a potential Dashbud target vertical. Understanding how data gets out of EMR systems is critical for positioning — healthcare has unique constraints (HIPAA, locked-down architectures) that make connectivity fundamentally different from ERP/legacy database scenarios.

---

## Overview: EMRs Are Not Databases

The single most important thing to understand about EMR connectivity is that **EMR systems are not databases you connect to.** Unlike IBM Informix, PostgreSQL, or SQL Server where you connect with credentials and run SQL, EMR systems are locked-down clinical applications where the underlying database is intentionally inaccessible for regulatory, performance, and patient safety reasons.

Each of the three major EMRs has a different architecture, but they share a common pattern: the production clinical database is off-limits, and data access happens through approved reporting layers, APIs, or exports.

| EMR | Underlying DB | Direct DB Access? | Primary Reporting Path | Cloud/On-Prem |
|-----|--------------|-------------------|----------------------|---------------|
| **Epic** | InterSystems Caché/IRIS | No (Chronicles is locked) | Clarity (SQL Server) / Caboodle (SQL Server EDW) | On-prem (customer-hosted) |
| **Cerner (Oracle Health)** | Proprietary (Millennium Objects) | No (CCL layer required) | CCL exports, HealtheAnalytics, FHIR APIs | Migrating to Oracle Cloud |
| **Athenahealth** | Cloud SaaS (not exposed) | No | Data View (Snowflake), REST/FHIR APIs | Cloud-only SaaS |

---

## Epic

### Market position
Epic dominates the large hospital and health system market, holding roughly 36% of the U.S. acute care EHR market. It is the EHR at most major academic medical centers and large integrated delivery networks. Increasingly relevant in mid-market as smaller systems adopt Epic Community Connect (hosted by a larger Epic customer).

### 1. Database Layer

**Production database: InterSystems Caché/IRIS (Chronicles)**

Epic's live clinical system runs on InterSystems technology. Historically this was InterSystems Caché; since the August 2020 release, Epic has been transitioning to InterSystems IRIS. These are object/hierarchical databases — not relational. You cannot connect to Chronicles with a standard SQL driver.

- Chronicles uses a proprietary data model optimized for clinical workflows
- It is designed for real-time patient care: high-speed reads/writes for thousands of concurrent clinicians
- InterSystems IRIS processes roughly 1.8 billion database accesses per second across all Epic customers
- **Direct access is architecturally prohibited.** Epic does not expose Chronicles to external tools. There is no ODBC/JDBC driver path to the production clinical database.

**Reporting databases: Clarity and Caboodle (SQL Server)**

Epic provides two separate SQL Server databases specifically designed for reporting and analytics:

| Layer | Engine | Purpose | Refresh | Use Case |
|-------|--------|---------|---------|----------|
| **Clarity** | SQL Server (or Oracle) | Normalized relational reporting database | Nightly ETL from Chronicles (some near-real-time extracts) | Operational reports, day-to-day clinical/financial reporting |
| **Caboodle** | SQL Server | Dimensional star-schema enterprise data warehouse | ETL from Clarity | Population health analytics, longitudinal BI, cross-domain analytics |

The data flow is: **Chronicles (live) → Clarity (normalized SQL) → Caboodle (dimensional EDW) → dashboards/reports.**

Clarity and Caboodle run on standard SQL Server instances hosted in the customer's data center. They are accessible via standard ODBC/JDBC drivers to authorized internal users.

**FHIR APIs**

Epic provides FHIR R4 APIs through the "Epic on FHIR" program. All API access requires OAuth 2.0 authentication and must go through Epic's App Orchard marketplace review process. FHIR APIs are designed for application integration (patient portals, clinical apps), not bulk analytics.

### 2. Realistic Connectivity Path

**Rating: Clarity/Caboodle SQL (if you can get access) > FHIR API > Export-import**

| Path | Feasibility | Notes |
|------|------------|-------|
| **Direct SQL to Chronicles** | Not possible | Architecturally prohibited. Not a HIPAA issue — it's a technical and contractual restriction. |
| **SQL to Clarity/Caboodle** | Technically feasible, access is the barrier | These are standard SQL Server databases. A tool that connects to SQL Server (like Dashbud) could connect. But: access is tightly controlled by the health system's IT/analytics team, requires being on the hospital's network or VPN, and is governed by BAA/data governance policies. |
| **FHIR API** | Possible but not designed for analytics | FHIR APIs return individual patient records, not bulk data sets. Paging through thousands of patients via API is slow and resource-intensive. Bulk FHIR export exists but is still maturing. |
| **Export-import (CSV/flat file)** | Common in practice | Many organizations export from Clarity/Caboodle to CSV for downstream use. Crystal Reports, SSRS, and Tableau extracts are standard workflows. |
| **ETL/middleware** | Standard enterprise pattern | SSIS, Informatica, or custom Python scripts pulling from Clarity into a separate data warehouse. |

**HIPAA considerations:**
- Any tool accessing Epic data must be covered by a Business Associate Agreement (BAA)
- The health system (Covered Entity) is responsible for ensuring all data access complies with the HIPAA Minimum Necessary standard
- Audit trails are mandatory — every query against Clarity/Caboodle is logged
- De-identified data sets (per HIPAA Safe Harbor or Expert Determination) can be shared more freely, but de-identification is the customer's responsibility
- Epic's BAA framework is well-established — getting a BAA in place is a process but not a blocker for legitimate analytics vendors

### 3. What Users Actually Do

The typical analytics workflow at an Epic health system:

1. **Cogito (Epic's analytics suite)** — Epic's built-in reporting platform. Includes SlicerDicer (self-service analytics), Reporting Workbench, and radar dashboards. Many organizations rely heavily on these built-in tools.

2. **SQL queries against Clarity** — Analysts with Clarity certification write SQL queries against the Clarity reporting database. This is the bread-and-butter of Epic operational reporting. Tools used: SSMS (SQL Server Management Studio), Crystal Reports, SSRS (SQL Server Reporting Services).

3. **BI tools connected to Caboodle** — Organizations with more mature analytics connect Tableau, Power BI, or Qlik to Caboodle for enterprise dashboards. This requires Epic Caboodle certification and is typically managed by a dedicated analytics team.

4. **Extracts to downstream warehouses** — Larger organizations ETL data from Clarity/Caboodle into a separate enterprise data warehouse (Snowflake, Azure Synapse, etc.) where it's combined with non-Epic data sources.

5. **Crystal Reports** — Still widely used for scheduled operational reports (daily census, billing summaries, etc.), though declining in favor of Power BI/Tableau.

**Key reality:** Epic reporting requires Epic-specific certifications (Clarity Certification, Caboodle Certification). Health systems invest significant resources in training analysts. The data model is proprietary and complex — you cannot just connect and start querying without understanding Epic's table structures.

### 4. Competitor Claims

| Vendor | Claim | Reality |
|--------|-------|---------|
| **Health Catalyst** | Native Epic integration | Health Catalyst's DOS (Data Operating System) has purpose-built Epic adapters. They ETL from Clarity/Caboodle into their own platform. Major healthcare analytics vendor, top KLAS rankings. |
| **Dimensional Insight** | Pre-built Epic content | Offers pre-built analytics content for Epic. #1 in KLAS 2025 Data & Analytics Platforms (91.7 score). |
| **Arcadia** | EMR-agnostic platform | Connects to 50+ EHR vendors including Epic. Manages data for 170M+ patients. Cloud-based data platform that unifies clinical, claims, and ancillary data. |
| **Power BI** | Connects to Clarity/Caboodle | True — connects via standard SQL Server drivers. Microsoft BAA available. Increasingly the default BI tool in Epic environments. |
| **Tableau** | Connects to Clarity/Caboodle | True — connects via SQL Server ODBC. Tableau Healthcare Accelerators provide starter dashboards. |
| **ThoughtSpot** | Healthcare analytics | ThoughtSpot now supports direct connections to SQL Server, MySQL, PostgreSQL, Oracle, and cloud warehouses (Snowflake, BigQuery, Redshift, Databricks, and others). This means it could connect directly to Epic Clarity/Caboodle (SQL Server) without requiring ETL to a cloud warehouse. However, ThoughtSpot has no EMR-specific connectors or schema awareness — understanding Epic's data model is still left to the user. |
| **Precision BI** | Pre-integrated with Epic | Claims pre-built Epic connectors and content specifically for healthcare. |

---

## Cerner (Oracle Health)

### Market position
Cerner (acquired by Oracle in 2022, now branded Oracle Health) is the second-largest U.S. EHR vendor, strong in community hospitals, federal/VA systems, and mid-market health systems. Oracle is actively migrating Cerner infrastructure to Oracle Cloud Infrastructure (OCI).

### 1. Database Layer

**Production database: Millennium Objects (proprietary)**

Cerner Millennium stores clinical data in a proprietary data model called Millennium Objects (MObj). Unlike a standard RDBMS where you write SQL, Millennium's internal data store is accessed through Cerner Command Language (CCL) — a proprietary scripting language similar to SQL but designed specifically for the Millennium data model.

- CCL is the only way to query the live Millennium database
- CCL is syntactically similar to SQL but uses Cerner-specific table and field names
- Direct SQL access to the underlying database tables is not standard practice
- Since Oracle's acquisition, there is a path for SQL-based access in some configurations, but this is not the norm for most Cerner sites

**Reporting and analytics layers:**

| Layer | Technology | Purpose |
|-------|-----------|---------|
| **Discern Analytics / Discern Explorer** | Cerner proprietary | GUI-based report builder within Millennium. Uses CCL under the hood. |
| **Cerner Report Writer** | Cerner proprietary | Standard operational reporting templates (clinical, financial, operational). |
| **HealtheAnalytics** | Hadoop/Hive → migrating to OCI | Cerner's enterprise data warehouse for population health and longitudinal analytics. |
| **HealtheDataLab** | AWS (S3 + EMR + Hive) | Data lake environment for advanced analytics. Uses Amazon S3 for storage, Amazon EMR for processing. |

**FHIR APIs**

Cerner/Oracle Health supports FHIR R4 APIs, including Bulk Data Access (Flat FHIR) for patient export operations. The API layer is increasingly the approved path for third-party integrations.

### 2. Realistic Connectivity Path

**Rating: CCL exports (CSV) > FHIR API > HealtheAnalytics/HealtheDataLab > Direct SQL**

| Path | Feasibility | Notes |
|------|------------|-------|
| **Direct SQL to Millennium** | Not standard | The Millennium data model is proprietary. Even if SQL access were available, the table/field names are Cerner-specific and not documented for external use. |
| **CCL queries → flat file export** | Most common | CCL scripts extract data and export to CSV/flat files. These can be scheduled and dropped to SFTP. This is the dominant data extraction pattern. |
| **FHIR R4 APIs** | Growing adoption | Supports individual and bulk data access. OAuth-based authentication. Better suited for integration than bulk analytics. |
| **HealtheAnalytics / HealtheDataLab** | Requires licensing | Access to Cerner's analytics platforms requires specific licensing agreements. Not all Cerner customers have this. |
| **Export-import (CSV/flat file)** | Very common | CCL scripts or Report Writer exports → CSV → downstream consumption. Standard workflow. |

**HIPAA considerations:**
- Same BAA requirements as Epic — any vendor accessing PHI must have a BAA in place
- Oracle Health provides HIPAA-compliant hosting environments
- The February 2025 breach (unauthorized access to legacy Cerner data migration servers) has heightened security awareness at Cerner sites
- Access governance is increasingly managed through Oracle Identity Governance integration

**Oracle migration impact:**
Oracle is actively migrating Cerner hosting from Cerner-managed data centers to Oracle Cloud Infrastructure. This migration affects network connectivity, API endpoints, security architecture, and performance. Organizations mid-migration may face additional complexity in establishing new data access patterns.

### 3. What Users Actually Do

The typical analytics workflow at a Cerner/Oracle Health site:

1. **CCL queries** — Analysts write CCL scripts to extract data from Millennium. These scripts run against the live database (with appropriate scheduling to avoid peak hours) and output flat files (CSV, Excel).

2. **Discern Analytics** — GUI-based tool for building reports without writing raw CCL. Provides report templates and a visual report builder. Used by less-technical report writers.

3. **Report Writer** — Standard operational reports using pre-built templates. Most common for routine reporting needs.

4. **Scheduled CCL → SFTP → Data Warehouse** — The most common analytics pipeline: write a CCL script, schedule it to run (typically overnight), output drops to an SFTP location, then an ETL process ingests it into a separate data warehouse or BI tool.

5. **Power BI / Tableau** — Connected via ODBC/JDBC to the downstream data warehouse (not directly to Millennium). Some organizations use Power BI connecting to HealtheAnalytics.

6. **HealtheDataLab** — For organizations with the licensing, provides a Hive-based analytics environment for population health and research queries.

**Key reality:** Cerner's analytics ecosystem is more fragmented than Epic's. There is no single clean "Clarity equivalent." Data extraction often relies on CCL expertise, which is a specialized skill. The Oracle acquisition has introduced uncertainty about the future analytics roadmap, pushing some organizations to build more independent analytics pipelines.

### 4. Competitor Claims

| Vendor | Claim | Reality |
|--------|-------|---------|
| **Health Catalyst** | Native Cerner integration | Offers adapters for Cerner data extraction. ETLs into their DOS platform. |
| **Arcadia** | Cerner connectivity | Part of their 50+ EHR vendor support. Extracts and normalizes Cerner data into their cloud platform. |
| **Vizier** | "Cerner data for analytics in 24 hours" | Markets rapid Cerner data onboarding. Targets organizations wanting analytics independence from Oracle's roadmap. |
| **Power BI** | ODBC/JDBC to Cerner data | Connects to downstream warehouses, HealtheAnalytics, or exported data. Not a direct Millennium connection. Microsoft markets healthcare-specific content (FHIR R4 integration, healthcare data solutions in Fabric). |
| **Santeware** | Cerner BI and reporting services | Cerner-focused BI consulting and managed analytics services. |

---

## Athenahealth

### Market position
Athenahealth is a cloud-native, SaaS-only EHR targeting small to mid-size physician practices and hospitals. All 160,000+ clinicians on the platform run on a single instance of the software. This is the most relevant EMR for Dashbud's mid-market target, as it serves the same organizational size profile.

### 1. Database Layer

**Production database: Cloud SaaS — not accessible**

Athenahealth is a pure SaaS platform. There is no on-premise database, no customer-hosted instance, and no direct database access of any kind. The underlying database technology is not exposed or documented for customers.

- All data is stored and managed in athenahealth's cloud infrastructure
- Customers access the system through a web browser — no local software, no database server
- There is no ODBC/JDBC path to the production database
- The SaaS model means athenahealth controls all infrastructure, updates, and data management

**Data View (Snowflake-based analytics)**

Athenahealth's primary data access product for analytics is **Data View**, which leverages Snowflake technology:

| Feature | Details |
|---------|---------|
| **Technology** | Snowflake cloud data platform |
| **Refresh** | Nightly — data updated daily by athenahealth |
| **Access** | Browser-based SQL editor, ODBC driver, linked server via SQL Server |
| **Scope** | Near-comprehensive replica of the client's athenaNet database |
| **Connection** | Standard Snowflake ODBC driver; many customers set up Data View as a linked server on their existing SQL Server |

**APIs**

| API | Purpose |
|-----|---------|
| **REST API (athenahealth API)** | Core integration API. REST-based, uses HTTP protocols. Developer portal available. |
| **FHIR R4 API** | Standards-based clinical data access. Supports standard HL7 FHIR resources. |
| **Bulk Data Export (FHIR)** | Large-scale data extraction conforming to Cures Act requirements. Recommended for initial data loads and periodic full syncs. |
| **Marketplace Data Exchange** | Webhooks and batch export for analytics, population health, quality reporting. |

### 2. Realistic Connectivity Path

**Rating: Data View (Snowflake) > FHIR Bulk Export > REST API > CSV export**

| Path | Feasibility | Notes |
|------|------------|-------|
| **Direct database access** | Not possible | SaaS — no database to connect to. |
| **Data View (Snowflake)** | Best path for analytics | Snowflake ODBC driver allows connection from BI tools. Can be set up as a linked server in SQL Server. Nightly refresh. This is the closest thing to "connecting to the database." |
| **FHIR Bulk Export** | Good for initial loads | Designed for large-scale data extraction. Flat FHIR format. Best for periodic full syncs rather than real-time analytics. |
| **REST API** | Record-level access | Good for individual patient lookups, appointment data, billing info. Not designed for bulk analytics. |
| **CSV/Excel export** | Basic but available | Standard report exports from the athenahealth UI. Manual process. |

**HIPAA considerations:**
- Athenahealth handles HIPAA compliance as part of their SaaS platform — they are the custodian of the data
- Data View access is governed by the customer's subscription and data access agreement
- API access requires registration through the athenahealth developer portal
- BAA is part of the standard athenahealth service agreement
- The Snowflake-based Data View provides a HIPAA-compliant analytics environment without customers needing to manage their own security infrastructure

### 3. What Users Actually Do

The typical analytics workflow at an athenahealth practice/hospital:

1. **Built-in athenahealth reports** — The platform includes standard operational, clinical, and financial reports. For small practices, this is often sufficient.

2. **Data View (Snowflake SQL)** — Organizations with analytics needs connect to Data View using the browser-based SQL editor or connect their BI tools via the Snowflake ODBC driver. This is the primary path for custom reporting.

3. **Linked server to SQL Server** — A common pattern: set up athenahealth Data View as a linked server on an existing SQL Server instance, then query it alongside other organizational data using T-SQL.

4. **BI tool connection** — Power BI, Tableau, or other BI tools connect to the Snowflake-based Data View via ODBC. The Snowflake driver handles authentication and data transfer.

5. **FHIR Bulk Export** — For organizations building data warehouses or data lakes, FHIR Bulk Export provides structured clinical data in standardized formats.

6. **Marketplace apps** — Third-party analytics apps available through the athenahealth marketplace handle specific use cases (population health, quality measures, etc.).

**Key reality:** Athenahealth's Data View (Snowflake) is the most BI-friendly data access path of the three EMRs studied. It's a standard Snowflake connection — any tool that can connect to Snowflake can access athenahealth data. The nightly refresh limitation means it's not real-time, but for most analytics use cases this is acceptable.

### 4. Competitor Claims

| Vendor | Claim | Reality |
|--------|-------|---------|
| **TextQL** | AI-powered athenahealth analytics | Markets AI analytics specifically for athenahealth Data View. Claims to transform data strategy with natural language queries. |
| **Power BI** | Connects to Data View | Via Snowflake ODBC driver. Standard connection path. |
| **Tableau** | Connects to Data View | Via Snowflake connector (native Snowflake support in Tableau). |
| **Arcadia** | Athenahealth integration | Part of their multi-EHR platform. |
| **Various marketplace apps** | Embedded analytics | Available through athenahealth's marketplace for specific use cases. |

---

## Dashbud Implications

### The fundamental challenge

EMR connectivity is structurally different from ERP/legacy database connectivity:

- **ERP databases (Informix, Oracle EBS, SAP):** The database is technically accessible if you have credentials and network access. The barrier is practical (network, credentials, licensing), not architectural.
- **EMR systems:** The production database is architecturally locked. Data access happens through vendor-approved layers (Clarity/Caboodle, Data View, APIs) that sit between the live system and external tools.

This means Dashbud cannot simply "add an Epic connector" the way it might add an Informix connector. The connectivity path depends on which reporting layer the health system has deployed and how they've configured access.

### Realistic Dashbud paths by EMR

| EMR | Dashbud Path | What Dashbud Needs | Lift |
|-----|-------------|-------------------|------|
| **Epic** | Connect to Clarity/Caboodle (SQL Server) | Nothing new — Dashbud already supports SQL Server. Customer needs to grant access. | Low (technical), High (access/governance) |
| **Cerner** | Ingest CCL exports (CSV) or connect to downstream warehouse | CSV import already supported. If customer has data in SQL Server/PostgreSQL warehouse, connect directly. | Low |
| **Athenahealth** | Connect to Data View (Snowflake) | Would need Snowflake connector. Data View uses standard Snowflake ODBC. | Medium (new connector) |
| **All EMRs** | FHIR Bulk Export → CSV → Dashbud | CSV import handles this today. | Low |

### Key takeaways

1. **Epic Clarity/Caboodle is SQL Server.** Dashbud already connects to SQL Server. If a health system grants access to their Clarity or Caboodle database, Dashbud can connect today with zero new engineering. The barrier is access governance, not technology.

2. **Athenahealth Data View is Snowflake.** Adding a Snowflake connector would unlock the entire athenahealth installed base. Given athenahealth's mid-market focus, this aligns well with Dashbud's target market.

3. **Cerner is the messiest.** The CCL-based ecosystem, Oracle migration uncertainty, and fragmented analytics layers make Cerner the hardest to standardize against. CSV export workflows are the pragmatic path.

4. **HIPAA is a process, not a wall.** Getting a BAA in place, implementing appropriate access controls, and maintaining audit trails is standard vendor procedure in healthcare. It adds sales cycle complexity but is not a technical blocker.

5. **Healthcare-specific BI is a crowded niche.** Health Catalyst, Dimensional Insight, and Arcadia have deep EMR integrations and healthcare domain expertise. Dashbud should not position as a "healthcare analytics platform" — instead, position as a general-purpose BI tool that works with healthcare data when it's accessible via standard paths (SQL Server, Snowflake, CSV).

6. **The "works with your data where it lives" positioning holds.** Whether data comes from Clarity (SQL Server), Data View (Snowflake), or CCL exports (CSV), Dashbud's existing connector portfolio covers the downstream paths. The key message: "You don't need a healthcare-specific analytics platform if your data is already in SQL Server or a warehouse."

### What NOT to claim

- Do not claim "Epic connector" or "Cerner connector" — these are meaningless terms. The connection is to the reporting layer (SQL Server, Snowflake), not to the EMR itself.
- Do not claim HIPAA compliance without actually implementing the required administrative, physical, and technical safeguards and executing BAAs.
- Do not position against healthcare-specific analytics platforms (Health Catalyst, Dimensional Insight) — they have years of healthcare domain content that Dashbud does not.

---

## Sources

- [InterSystems IRIS Adopted by Epic](https://www.intersystems.com/news/intersystems-iris-data-platform-adopted-by-epic-for-its-new-generation-of-high-performance-scalability-and-architecture-flexibility/)
- [Epic Clarity: Database, Reporting & Certification Guide](https://digitalhealth.folio3.com/blog/epic-clarity-database-reporting-certification-guide/)
- [Guide to Epic Caboodle: Data Model & Certification](https://digitalhealth.folio3.com/blog/guide-to-epic-caboodle/)
- [Epic Clarity Guide: Architecture, Caboodle & Best Practices](https://www.mindbowser.com/understanding-epic-clarity/)
- [How to Securely Access and Unlock Epic Data](https://blog.dreamfactory.com/how-to-securely-access-and-unlock-epic-epiccare-data-2025-guide-to-integration-options-for-apps-ai-and-analytics)
- [Epic FHIR APIs: Integration Strategy Guide](https://www.mindbowser.com/epic-fhir-apis-integration-guide/)
- [Epic EHR Integration Guide 2026 — SMART on FHIR](https://www.tactionsoft.com/blog/epic-ehr-integration-guide/)
- [Epic BAA: How to Get a HIPAA Business Associate Agreement](https://www.accountablehq.com/post/epic-baa-how-to-get-a-hipaa-business-associate-agreement-with-epic)
- [Epic Architecture Overview — NetApp](https://docs.netapp.com/us-en/ontap-apps-dbs/epic/epic-arch-overview.html)
- [How to Extract Data from Cerner — MediQuant](https://mediquant.com/how-to-extract-data-from-cerner/)
- [Healthcare Analytics with Cerner: Part 1 — Data Acquisition](https://boristyukin.com/healthcare-analytics-with-cerner-part-1-data-acquisition/)
- [Healthcare Analytics with Cerner: Part 2 — Data Model](https://boristyukin.com/healthcare-analytics-with-cerner-part-2-cerner-millennium-data-model/)
- [Cerner CCL — Grokipedia](https://grokipedia.com/page/Cerner_CCL)
- [Cerner HealtheDataLab Overview — AWS](https://docs.aws.amazon.com/whitepapers/latest/cerner-healthedatalab-overview/service-description.html)
- [Cerner to Oracle Health Migration — Vizier](https://vizier.health/blog/cerner-oracle-health-migration/)
- [Cerner/Oracle Health Integration Guide — Tactionsoft](https://www.tactionsoft.com/blog/cerner-oracle-health-integration-guide/)
- [Is Cerner HIPAA Compliant? (2026)](https://www.paubox.com/blog/is-cerner-hipaa-compliant-2025-update)
- [Athenahealth Data View Documentation v25.7](https://docs.athenahealth.com/downloads/data-view-technical-documentation)
- [Athenahealth API Integration Guide](https://www.tactionsoft.com/blog/athenahealth-api-integration-guide/)
- [Athenahealth Integration: 3 Available Pathways](https://alsgaardmiller.com/blog/athenahealth-integration-understanding-the-3-available-pathways)
- [AthenaHealth Data View vs Data Warehouse Feed](https://dataartisans.tech/athenahealth-data-view-vs-data-warehouse-feed/)
- [Athenahealth Developer Portal](https://www.athenahealth.com/developer-portal)
- [Epic & Cerner to Power BI: Healthcare 2026 Guide](https://www.epcgroup.net/blog/epic-cerner-power-bi-healthcare-integration)
- [Healthcare BI Tools: Research-Based Buyer's Guide (2026)](https://www.holistics.io/blog/healthcare-bi-software/)
- [Healthcare Analytics Companies — Arcadia](https://arcadia.io/resources/healthcare-analytics-companies)
- [KLAS Data Analytics Platforms Rankings](https://klasresearch.com/compare/data-analytics-platforms/97)
- [Top Healthcare Data Analytics Platforms — Becker's](https://www.beckershospitalreview.com/healthcare-information-technology/innovation/top-healthcare-data-analytics-platforms-klas/)
