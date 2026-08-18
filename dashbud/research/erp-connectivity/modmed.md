---
title: "ModMed (Modernizing Medicine) — Specialty EMR Connectivity Research"
visibility: private
---

# ModMed (Modernizing Medicine)

**Research date:** 2026-07-28
**Relevance:** Prospect (Trillium Creek Dermatology, 5-location derm practice in Ohio) runs ModMed. Co-founder has a connection to ModMed leadership. This is both a product research question and a potential partnership angle. ModMed serves specialty practices (dermatology, ophthalmology, orthopedics) — exactly the mid-market healthcare segment where Dashbud could land.

---

## 1. What Is ModMed?

### Company Overview

Modernizing Medicine (branded "ModMed") is a healthcare SaaS platform providing specialty-specific EHR, practice management (PM), and revenue cycle management (RCM) solutions. Founded in 2010, headquartered in Boca Raton, Florida.

- **Valuation:** $5.3 billion (March 2025, Clearlake Capital majority investment)
- **Ownership:** Clearlake Capital Group (majority), with earlier backing from Warburg Pincus
- **Scale:** ~50,000 providers on the platform; processes 3+ petabytes of data monthly
- **Cloud:** AWS-native since inception; expanded multi-year AWS agreement announced April 2026
- **Rankings:** #1 in Black Book across all 11 specialty EHR categories; top-ranked EHR in G2's 2026 Best Software Awards

### Specialties Served

ModMed builds specialty-specific products — not a one-size-fits-all EMR. Each specialty gets its own clinical content, workflows, and documentation templates:

| Specialty | Product |
|-----------|---------|
| **Dermatology** | EMA for Dermatology (flagship; includes pathology, Mohs tracking) |
| **Ophthalmology** | EMA for Ophthalmology (subspecialties: retina, glaucoma, cornea, oculoplastics, etc.) |
| **Orthopedics** | EMA for Orthopedics |
| **Gastroenterology** | gGastro (separate product line, acquired) |
| **Plastic Surgery** | EMA for Plastic Surgery |
| **OBGYN** | EMA for OBGYN |
| **Pain Management** | EMA for Pain Management |
| **Otolaryngology (ENT)** | EMA for Otolaryngology |
| **Urology** | EMA for Urology |
| **Podiatry** | EMA for Podiatry |
| **Allergy** | EMA for Allergy |

Additionally: Ambulatory Surgery Centers (ASCs) via separate modules.

### Market Position

ModMed occupies a distinct niche — it is **not** competing with Epic, Cerner, or Athenahealth for hospital systems. It targets **specialty physician practices and groups**, typically 5–200 provider organizations. This is precisely the mid-market gap between single-provider offices (using DrChrono, Practice Fusion, etc.) and large health systems (Epic, Oracle Health).

Key competitors in the specialty EMR space: Nextech (ophthalmology, dermatology, plastic surgery), AdvancedMD (multi-specialty), DrChrono (small practices), eClinicalWorks.

---

## 2. Database Layer

### Architecture

ModMed is a **cloud-native SaaS platform** hosted entirely on AWS. There is no on-premise version, no customer-hosted database, and no direct database access.

- **Cloud provider:** AWS (multi-year strategic agreement, expanded April 2026)
- **Infrastructure:** Multi-tenant, cluster-based architecture
- **Processing scale:** 107 million hours of cluster processing monthly; hundreds of millions of clinical notes, patient messages, and practice metrics
- **Underlying database:** Not publicly documented. Given the AWS infrastructure, likely PostgreSQL (Aurora), MySQL, or DynamoDB — but this is not confirmed and is irrelevant from a connectivity standpoint because **customers cannot access it**

### Direct Database Access?

**No.** Like Athenahealth, ModMed is pure SaaS. There is:
- No ODBC/JDBC path to the production database
- No customer-managed database instance
- No "reporting database" equivalent to Epic's Clarity/Caboodle
- No Snowflake-based analytics layer like Athenahealth's Data View

This is the critical difference from Epic (where Clarity/Caboodle gives you SQL Server access): **ModMed provides no SQL-accessible data layer for customers.**

---

## 3. Data Access and APIs

### FHIR API (Certified)

ModMed provides a certified FHIR R4 API — a tailored implementation that maps EMA and gGastro data to US Core Profiles.

| Attribute | Details |
|-----------|---------|
| **Standard** | FHIR R4 |
| **Operations** | READ and SEARCH only (no WRITE) + Bulk FHIR |
| **Authentication** | OAuth 2.0 |
| **Documentation** | [portal.api.modmed.com](https://portal.api.modmed.com/) |
| **Scope** | Patients, appointments, clinical data (mapped to US Core Profiles) |
| **Purpose** | Interoperability and regulatory compliance (21st Century Cures Act) |

### Proprietary API (via synapSYS)

ModMed also offers a proprietary REST API through its synapSYS integration platform. This is the more feature-rich API intended for third-party application developers.

| Attribute | Details |
|-----------|---------|
| **Platform** | synapSYS (ModMed's developer/integration platform) |
| **Authentication** | OAuth 2.0 |
| **Operations** | CREATE, READ, SEARCH, UPDATE |
| **Resources** | Patients, appointments, schedules, clinical data (specialty exams, diagnoses, treatment plans, pathology), billing/claims, account balances |
| **Sandbox** | Available for development/testing |
| **Access** | Request credentials from practicesolutions@modmed.com; API key from synapsys@modmed.com |
| **Developer portal** | [portal.api.modmed.com](https://portal.api.modmed.com/) |

The proprietary API supports EMA and ModMed Practice Management only (not gGastro).

### Built-in Analytics / Reporting

ModMed has its own analytics module:

**ModMed Analytics (including Premium Analytics)**

- Pulls structured data across financial, clinical, operational compliance, inventory, and patient engagement
- Premium Analytics tier allows custom reports and custom dashboards
- Drill-down capabilities: enterprise view → provider → visit → individual patient
- Three analytics categories: Administrative Analytics, Provider Analytics, Financial Analytics
- Export options: data table, image, or PDF
- **Advanced Clinical Targeting report**: generate patient lists based on criteria (diagnosis, date seen, age, treatment plan) — exportable

**Limitations users report:**
- Limited customization for reporting and dashboard layouts
- Two-year data limitation on historical reporting (must request access to older data)
- Many reporting exports only available through the web interface (not API-accessible)
- Slow support response for reporting issues

### Data Exports

**EHI (Electronic Health Information) Export:**
- Required by the 21st Century Cures Act
- Exports demographic and billing data for single or multiple patients
- Format: **pipe-delimited CSV files** (one file per table)
- Delivered as a zip file containing a "data_extract" folder
- Data dictionary published by ModMed (last updated November 2023)

**Report exports:**
- Standard reports can be exported as CSV/Excel from the analytics web interface
- Manual process — no scheduled/automated export to external storage

**Key gap:** There is no automated, scheduled flat-file export to SFTP or cloud storage. Getting data out of ModMed for external analytics is either a manual web-UI export or an API integration.

---

## 4. Third-Party Integration Ecosystem

### synapSYS Marketplace

ModMed operates the **synapSYS Marketplace** — a curated directory of third-party applications that integrate with EMA and PM. This is their App Store equivalent.

Current marketplace partners tend to be clinical and operational tools, not analytics/BI:
- **Yosi Health** — digital patient intake, scheduling, insurance eligibility
- **RevSpring EngageIQ** — patient communications and payment
- Patient engagement, scheduling, and front-office automation tools

**Notable absence:** No BI or analytics platforms are listed as synapSYS Marketplace partners. The marketplace is focused on clinical workflow extensions, not data analytics.

### Existing BI/Analytics Integrations

**Domo** — The one confirmed BI platform with a native ModMed connector:
- Domo's ModMed connector pulls data about patients, appointments, slots, charge items, etc.
- Uses the synapSYS API with OAuth 2.0 authentication
- Requires API key from synapsys@modmed.com and credentials from practicesolutions@modmed.com
- This is the only major BI platform with a documented, production ModMed connector

**No Fivetran or Airbyte connectors exist for ModMed.** The major ETL platforms do not have ModMed-specific connectors as of July 2026.

### Middleware / Integration Platforms

**Keragon** — HIPAA-compliant healthcare automation platform:
- No-code workflow builder with ModMed integration
- Can sync patient data, appointments, billing between ModMed and 300+ other tools
- Supports ModMed-to-Excel automated exports
- Signs BAAs with healthcare customers
- This is the most viable middleware path for getting ModMed data into external systems without building a custom API integration

**Anchor Browser** — Browser automation for ModMed data export:
- Uses Playwright-based browser automation to export data from the ModMed web portal
- Targets workflows where the API doesn't expose needed data (surgical schedules, specialty workflow data, certain reports)
- Exists because ModMed's API coverage has gaps — some data is only accessible through the web UI
- Raises HIPAA and terms-of-use compliance questions

**Cevi AI** — Another healthcare integration platform listing ModMed support.

---

## 5. What Do ModMed Users Actually Do for Reporting?

Based on user reviews, vendor documentation, and integration ecosystem analysis:

### The Typical Reporting Workflow

1. **Built-in ModMed Analytics** — Most practices use ModMed's built-in reporting for day-to-day needs: daily schedules, A/R aging, provider productivity, clinical quality measures. The Premium Analytics tier adds custom dashboards. For many small-to-mid practices, this is "good enough."

2. **Manual CSV/Excel exports** — When built-in reports don't answer the question, staff export data from the analytics web UI as CSV or data tables, then manipulate in Excel. This is the dominant "workaround" for custom analysis.

3. **EHI bulk export** — For practices that need a full data dump (e.g., switching vendors, external audits), the EHI export produces pipe-delimited CSVs of the full patient record. Not designed for routine analytics.

4. **Keragon/middleware automation** — More sophisticated practices use Keragon or similar tools to automate data flows from ModMed into Excel, Google Sheets, or downstream systems.

5. **API-based extraction (rare)** — Only larger organizations or third-party vendors build direct API integrations. This requires working with ModMed's synapSYS team to get credentials and appropriate ACLs.

### Common Pain Points

- **Reporting is basic.** ModMed's analytics are adequate for standard operational metrics but lack the flexibility of a real BI tool. Users report limited customization for report layouts and dashboards.
- **Data is locked in.** There is no "connect your BI tool here" experience. No reporting database, no data warehouse, no Snowflake layer. Getting data out requires either the API (technical) or manual exports (tedious).
- **Historical data limitations.** Users report a two-year limitation on historical data access in analytics — retrieving older data requires a support request.
- **API gaps.** Some data categories (specialty-specific workflow data, surgical schedules, certain report types) are not accessible via the API and can only be retrieved through the web interface.
- **Billing/RCM reporting friction.** Users report difficulties with billing data accuracy, posting payments visibility, and charge transparency.
- **Support is slow.** Complex reporting issues often go through slow email-only support channels rather than direct phone support.

---

## 6. Realistic Connectivity Path for Dashbud

### Rating the Options

| Path | Feasibility | Lift | Notes |
|------|------------|------|-------|
| **Direct SQL** | Not possible | N/A | SaaS platform, no database access |
| **Proprietary API (synapSYS)** | Best path | Medium-High | Full API with patients, appointments, billing, clinical data. Requires building an API connector, working with ModMed's synapSYS team for credentials and ACLs. OAuth 2.0 auth. |
| **FHIR API** | Feasible, limited | Medium | READ/SEARCH only. Good for clinical data interoperability. Not ideal for financial/operational analytics. |
| **Manual CSV export → import** | Works today | Low | EHI export produces pipe-delimited CSVs. ModMed Analytics exports to CSV. Dashbud already handles CSV import. Manual and tedious but functional. |
| **Keragon middleware** | Viable workaround | Low-Medium | Keragon can automate ModMed-to-CSV/Excel flows. Dashbud ingests those files. HIPAA-compliant with BAA. |
| **Domo connector (reference)** | Not directly useful | N/A | Proves the API is mature enough for BI integration. Domo's existence validates the path. |

### What a Dashbud Integration Would Look Like

**Phase 1 (Today — no engineering required):**
- Practice exports data from ModMed Analytics as CSV files
- Upload CSVs to Dashbud via file import
- Build semantic model over the exported data
- This works but is manual and not refreshable without re-export

**Phase 2 (Low engineering — Keragon or similar):**
- Set up Keragon to automate ModMed data exports to Google Sheets or CSV files in Google Drive
- Dashbud auto-appends from Google Drive (existing capability)
- Scheduled, semi-automated pipeline: ModMed → Keragon → Google Sheets/Drive → Dashbud
- HIPAA-compliant if Keragon BAA is in place

**Phase 3 (Medium engineering — API connector):**
- Build a Dashbud connector using the synapSYS proprietary API
- Pull patients, appointments, billing/claims, and clinical data directly
- OAuth 2.0 authentication per practice
- Scheduled sync (nightly or on-demand)
- This is what Domo has done — it's a proven path

### HIPAA Considerations

| Requirement | Status for Dashbud |
|-------------|-------------------|
| **Business Associate Agreement (BAA)** | Required. Dashbud would need to sign BAAs with each practice (or with ModMed if building a formal integration). |
| **Encryption in transit** | TLS 1.2+ required. Standard for any cloud SaaS. |
| **Encryption at rest** | AES-256 required. Depends on Dashbud's data storage architecture. |
| **Access controls** | Role-based access with MFA. Must be implemented in Dashbud. |
| **Audit logging** | All PHI access must be logged with tamper-proof audit trails. |
| **Minimum Necessary** | Only access the data elements needed for the analytics use case — don't pull entire patient records if you only need billing data. |
| **De-identification option** | If analytics don't require patient-level identification, de-identified data sets (HIPAA Safe Harbor) simplify compliance significantly. |

**Key point:** HIPAA compliance is a process/infrastructure requirement, not a technical blocker. Many SaaS analytics tools operate in healthcare with signed BAAs. But it requires Dashbud to implement specific security controls and go through a compliance process — this is non-trivial but well-understood.

---

## 7. Partnership Angle

The co-founder connection to ModMed leadership creates a potential path beyond just "connect to their API":

### Why ModMed Might Care

1. **Analytics is a known gap.** ModMed's built-in analytics get poor marks compared to their clinical product. Practices want more, and ModMed knows it.
2. **The synapSYS Marketplace has no BI partner.** There are patient engagement tools, scheduling tools, payment tools — but no analytics/BI platform. Dashbud would fill a gap.
3. **Clearlake Capital involvement.** PE ownership means ModMed is focused on growth, expansion, and partner ecosystem. Clearlake would understand the value of analytics tooling for portfolio-company-type customers (PE firms acquiring specialty practice chains).
4. **50,000 providers = distribution.** A marketplace listing or co-sell arrangement gives Dashbud access to ModMed's entire installed base.

### What Dashbud Could Offer ModMed

- **"Analytics for ModMed"** — a BI layer that works natively with ModMed data via the synapSYS API
- **Natural language analytics** — ModMed users (office managers, billing staff, practice administrators) are not SQL users. Dashbud's conversational interface is a fit.
- **Cross-source analytics** — many practices use ModMed alongside other systems (billing clearinghouses, inventory suppliers, marketing tools). Dashbud could unify data that ModMed's built-in analytics can't reach.
- **PE portfolio reporting** — PE firms rolling up specialty practices could use Dashbud to standardize reporting across acquisitions, all pulling from ModMed's API.

### Risks / Considerations

- ModMed could build or acquire their own analytics capability (they already have Premium Analytics)
- Partner program requirements may include certification, security audits, and revenue sharing
- ModMed may want exclusivity or preferred-partner arrangements
- The synapSYS API access process involves ModMed's team reviewing your use case — they gate who gets access

---

## Comparison to Other EMRs

| Factor | Epic | Cerner | Athenahealth | **ModMed** |
|--------|------|--------|-------------|-----------|
| **Target market** | Large health systems | Community hospitals, VA | Small-to-mid practices | **Specialty practices (5-200 providers)** |
| **Direct DB access** | No (but Clarity/Caboodle = SQL Server) | No (CCL required) | No (but Data View = Snowflake) | **No (and no reporting DB)** |
| **Best analytics path** | SQL to Clarity/Caboodle | CCL exports → CSV | Data View (Snowflake) | **API (synapSYS) or CSV export** |
| **Dashbud lift** | Low (already supports SQL Server) | Low (CSV import) | Medium (needs Snowflake connector) | **Medium-High (needs API connector or CSV workflow)** |
| **Market alignment** | Too large for Dashbud target | Mid-market but messy | Good alignment | **Excellent alignment** |
| **Partnership potential** | None (massive vendor, no interest) | None (Oracle-owned) | Low (established analytics ecosystem) | **High (gap in analytics, PE-owned, co-founder connection)** |

---

## Trillium Creek Dermatology — Prospect Context

- **Practice:** Trillium Creek Dermatology & Surgery Center
- **Location:** Medina, Ohio (headquarters) + 4 additional Ohio locations (Brunswick, Strongsville, Wadsworth, Wooster)
- **Specialty:** Dermatology and dermatologic surgery
- **Size:** Multi-provider, multi-location — exactly Dashbud's sweet spot
- **EMR:** ModMed EMA (confirmed by prospect context, though not publicly listed on their website)

**Immediate path:** CSV export from ModMed Analytics → Dashbud import. No engineering required. This is the same export-to-CSV pattern used with Omega Molding (Informix → Google Drive → Dashbud).

**Value proposition for Trillium Creek:** "You're already using ModMed's analytics. Dashbud lets you combine that data with your billing clearinghouse, Google Sheets tracking, and any other data sources — then explore everything with natural language instead of pre-built reports."

---

## Sources

- [ModMed Company Overview — About Us](https://www.modmed.com/who-we-are/about-us/)
- [ModMed Clearlake Capital Investment ($5.3B)](https://www.modmed.com/press-release/modmed-a-leading-healthcare-saas-platform-announces-significant-majority-growth-investment-from-clearlake-capital/)
- [ModMed Selects AWS as Strategic Cloud Partner (April 2026)](https://www.modmed.com/press-release/modmed-selects-aws-as-the-cloud-provider-for-the-ai-powered-practice/)
- [ModMed Public API Developer Portal](https://portal.api.modmed.com/)
- [ModMed FHIR API Documentation (July 2024)](https://www.modmed.com/wp-content/uploads/2024/07/MMI-Certified-FHIR-API-Documentation-July-2024.pdf)
- [ModMed Proprietary API Documentation (April 2023)](https://www.modmed.com/wp-content/uploads/2023/04/MMI-API-Documentation-April-2023.pdf)
- [ModMed synapSYS Platform Launch](https://www.modmed.com/press-release/modmed-synapsys-healthcare-interoperability/)
- [ModMed synapSYS — EMA API Getting Started](https://www.modmed.com/what-we-do/integrations/synapsys/ema-api/)
- [ModMed Healthcare Analytics Solutions](https://www.modmed.com/what-we-do/analytics/)
- [ModMed EHI Export Data Dictionary (November 2023)](https://www.modmed.com/wp-content/uploads/2023/11/Data-Dictionary-for-ModMed-EMA-EHI-Export4.pdf)
- [Domo ModMed Connector Documentation](https://www.domo.com/docs/s/article/000005645)
- [Keragon ModMed Integrations](https://www.keragon.com/integrations/modmed)
- [Yosi Health Joins synapSYS Marketplace](https://www.prnewswire.com/news-releases/yosi-health-joins-modmed-synapsys-marketplace-to-expand-digital-front-door-access-for-healthcare-practices-302591359.html)
- [Anchor Browser — ModMed Data Export Automation](https://anchorbrowser.io/hub/modmed-data-export-automation-api-alternative)
- [ModMed API Overview — Supergood](https://supergood.ai/docs/modmed-api)
- [ModMed Reviews — Software Advice](https://www.softwareadvice.com/medical/electronic-medical-assistant-profile/)
- [ModMed Reviews — Capterra](https://www.capterra.com/p/124590/EMA/)
- [ModMed Pricing and Features — SelectHub](https://www.selecthub.com/p/ehr-software/modmed/)
- [ModMed Dermatology EHR](https://www.modmed.com/specialties/dermatology/)
- [ModMed Company Profile — Tracxn](https://tracxn.com/d/companies/modernizing-medicine/__iUTPwApV8Jd5PJtSE0gVlqYymfuJ9jDGISkHhZS1Edo)
