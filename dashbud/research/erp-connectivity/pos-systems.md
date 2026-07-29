---
title: "POS Systems (Square, Toast, Lightspeed, Clover) — Connectivity Research"
visibility: private
---

# POS Systems: Square, Toast, Lightspeed, Clover

**Research date:** 2026-07-28
**Relevance:** Mid-market retail, restaurant, and hospitality companies commonly run one of these four POS platforms. Unlike legacy ERP/database systems (Informix, SAP, Oracle), these are cloud-native SaaS platforms with no direct SQL access. Understanding the data access model is critical for positioning Dashbud's connectivity story.

---

## Overview: How POS Systems Differ from Legacy ERPs

All four of these systems are **cloud-hosted SaaS platforms**. There is no on-premise database to connect to. The data lives in the vendor's cloud, and the only access paths are:

1. **REST APIs** (primary) — every platform exposes one
2. **CSV/Excel exports** from built-in dashboards (manual, limited)
3. **ETL middleware** (Fivetran, Airbyte, etc.) that wraps the API into a warehouse-friendly pipeline
4. **Webhooks** for real-time event streams (not query-based)

**No platform offers direct SQL access to production data.** This is fundamentally different from connecting to PostgreSQL, MySQL, or even IBM Informix. For Dashbud, the realistic path is: POS API -> ETL/sync -> warehouse (PostgreSQL/MySQL/SQL Server) -> Dashbud connects to the warehouse.

---

## 1. Square

### Database Layer

Square is fully cloud-native. There is no database to connect to directly. All data access is through Square's REST API and (more recently) a read-only GraphQL API.

**API architecture:**
- **REST API** — 20+ APIs, 100+ endpoints. OAuth 2.0 authentication. Well-documented at [developer.squareup.com](https://developer.squareup.com/reference/square).
- **GraphQL API** — Read-only (queries only, no mutations or subscriptions). Allows retrieving data that would require multiple REST calls in a single query. Not all REST endpoints have GraphQL equivalents.
- **Webhooks** — Real-time event notifications (purchase made, inventory changed, etc.)
- **Reporting API (Beta)** — New analytics-oriented API. Introduces "cubes" (pre-aggregated data tables optimized for analytics) and "views" for standard reporting. Designed to eliminate the pain of stitching together 6-7 separate API endpoints to build reports.

**Key data exposed:**

| API | Data |
|-----|------|
| Orders | Items, totals, fulfillment status, payments |
| Payments | Transactions, refunds, disputes |
| Customers | Profiles, groups, segments |
| Inventory | Stock levels, adjustments, transfers |
| Catalog | Items, categories, modifiers, pricing |
| Team | Employees, roles, wages |
| Labor | Shifts, breaks, workweek configs |
| Reporting (Beta) | Pre-aggregated cubes for analytics |

### Realistic Connectivity Path

**Rating: API -> ETL -> Warehouse**

There is no direct SQL path. The integration model is:
1. Use Square's REST/GraphQL API (or an ETL tool) to extract data
2. Load into a data warehouse (PostgreSQL, Snowflake, BigQuery, etc.)
3. Connect Dashbud to the warehouse

**ETL connector availability:**
- **Airbyte** — Has a Square source connector (open-source). Syncs to PostgreSQL, Snowflake, BigQuery, Redshift, and 50+ destinations. Supports selecting specific data streams.
- **Fivetran** — Square connector available in their catalog.
- **Other tools:** Coupler.io, SyncHub, RudderStack all offer Square data loading to warehouses.

### What Users Actually Do

- **Built-in dashboards:** Square Dashboard provides sales summaries, item reports, transaction details. Reports can be exported as CSV/Excel files. Date ranges are limited and wide ranges get split into ZIP archives. No scheduled/recurring exports.
- **Daily sales email:** Optional summary email via settings.
- **CSV export:** Manual download from the dashboard. Limited formatting and no automation.
- **API integrations:** Restaurant365 and similar tools poll Square's API daily to import sales, labor, and payment data for reporting and accounting.
- **Common pain point:** The Square Dashboard is basic. Businesses that need cross-location reporting, trend analysis, or data combined with other sources outgrow it quickly.

### Competitor/ETL Claims

- **Airbyte:** Native Square source connector (open-source, self-hostable or cloud)
- **Fivetran:** Square connector available
- **RudderStack:** Guide for loading Square data to SQL data warehouses
- **Coupler.io:** Square data export automation tool
- **BI tools:** No major BI platform (ThoughtSpot, Sigma, Power BI) claims a native Square POS connector. They all assume the data has already been loaded into a warehouse.

---

## 2. Toast

### Database Layer

Toast is a cloud-based restaurant management platform. No direct database access. All data is exposed through REST APIs with OAuth 2.0 client credentials authentication. Resources are identified by GUIDs.

**API architecture:**
- **REST API** — Multiple endpoint groups covering orders, menus, labor, restaurant config, inventory, and partner integrations.
- **Three tiers of API access:**
  - Standard API Access (self-service for restaurant operators)
  - Analytics API Access (Restaurant Management Suites Pro — higher tier)
  - Partner Integrations (for technology companies building productized integrations)
- **No GraphQL.**

**Key data exposed:**

| API | Data |
|-----|------|
| Orders | Orders, checks, payments. Bulk query by date range or individual by GUID |
| Menus | Items, modifiers, prices, availability. Metadata endpoint for staleness checks |
| Labor | Employees, shifts, schedule data. Syncs with payroll systems |
| Restaurant Config | Location settings, tax rates, service charges |
| Inventory/Stock | Stock levels and management |

**Important limitation:** Toast's API access is gated by plan tier. The Analytics API (which provides the richest reporting data) requires the "Restaurant Management Suites Pro" plan.

### Realistic Connectivity Path

**Rating: API -> ETL -> Warehouse**

No direct SQL path. The integration model mirrors Square:
1. Use Toast's REST API (or an ETL tool with a Toast connector) to extract data
2. Load into a warehouse
3. Connect Dashbud to the warehouse

**ETL connector availability:**
- **Fivetran** — Has a Toast connector built on their Connector SDK. Syncs orders, employees, shifts, menus, and more. Handles nested JSON flattening into relational tables, incremental sync via time-based windowing, rate limiting, and authentication. Runs in 30-day time chunks with state checkpointing. Example code is public on GitHub.
- **Airbyte** — No native Toast connector found in search results. Would require a custom connector.
- **Restaurant365** — Direct integration that polls Toast daily for sales, labor, and payment data.

### What Users Actually Do

- **Built-in reporting:** Toast provides operational reports within the platform. The "Toast Pulse" app gives managers mobile access to real-time sales data.
- **Data exports:** Toast offers manual data exports including AccountingReport.xls (revenue by GL code) and AllItemsReport.csv (menu items). These are downloadable from the Toast admin portal.
- **Intraday polling:** An add-on feature that collects sales and labor data every 15, 30, or 60 minutes for real-time operational dashboards.
- **Third-party integrations:** Restaurant365, xtraCHEF, and similar platforms pull Toast data daily for financial reporting and accounting.
- **Common pain point:** Toast's built-in reporting is restaurant-focused and basic. Multi-location restaurant groups and PE portfolio companies that own multiple restaurant brands need consolidated reporting across locations, which Toast does not provide natively.

### Competitor/ETL Claims

- **Fivetran:** Native Toast connector (Connector SDK-based, public example code)
- **Restaurant365:** Direct Toast integration for financial and operational reporting
- **BI tools:** No major BI platform claims a native Toast connector. Data must go through ETL to a warehouse first.

---

## 3. Lightspeed

### Database Layer

Lightspeed is a cloud POS platform with multiple product lines: Lightspeed Retail (X-Series, formerly Vend), Lightspeed Restaurant (L-Series, O-Series), and Lightspeed eCom (C-Series). Each has its own API. OAuth 2.0 authentication.

**API architecture:**
- **REST API** — OAuth 2.0. Real-time access to sales, inventory, menu items, customers.
- **Rate limiting** — Refined per use case in recent versions. API access requires the Plus plan or higher (not available on Core plan for Retail).
- **Scheduling/Insights exports** — Lightspeed's Insights feature can schedule export of reporting data to external platforms, which is easier than direct API integration for some use cases.

**Key data exposed:**

| Data Category | Available |
|---------------|-----------|
| Sales/Receipts | Transaction data, receipt items, line items |
| Payments | Payment methods, amounts, tips |
| Inventory | Product catalog, stock levels, variants |
| Customers | Profiles, purchase history |
| Employees/Users | Staff data, performance |
| Modifiers | Item modifications and customizations |
| Tax | Tax rates and collected amounts |

### Realistic Connectivity Path

**Rating: API -> ETL -> Warehouse (or CSV export for simpler setups)**

No direct SQL path. Two realistic options:
1. **ETL pipeline:** Use Fivetran's Lightspeed Retail connector or build a custom API integration to load data into a warehouse, then connect Dashbud.
2. **CSV export:** Lightspeed allows manual CSV export of receipts, receipt items, payments, tax, modifier, and user data by date range and location. Lightspeed Retail (X-Series) supports exporting Sales Summary, Sales by Product, Sales by Category, Sales by Employee, etc. **Note: Export files auto-delete after 30 days.**

**ETL connector availability:**
- **Fivetran** — Native Lightspeed Retail connector available. Fully managed setup.
- **Airbyte** — No native Lightspeed connector found. Would require custom development.
- **n8n** — Mentioned as a no-code platform that works with Lightspeed's Insights scheduling feature.

### What Users Actually Do

- **Built-in reporting:** Lightspeed provides sales, staff, and inventory reports. The Core plan includes "advanced" reports; the Plus plan adds custom reporting, forecasting, and API access.
- **CSV exports:** Manual download from the admin dashboard. Available for receipts, items, payments, taxes, modifiers, and user data. Date range and location filtering supported.
- **Third-party integrations:** Accounting (Xero, QuickBooks), marketing tools, and custom workflows via API.
- **Community feedback:** Users in the Lightspeed Community forums have requested automatic/scheduled report exports. The official response points to the API as the solution, but this requires development resources most mid-market retailers do not have.
- **Common pain point:** Multi-location retailers need consolidated views across stores. Lightspeed's built-in reports are per-location. Cross-location analytics requires data extraction and external tooling.

### Competitor/ETL Claims

- **Fivetran:** Native Lightspeed Retail connector
- **clariBI:** Offers guides on exporting Lightspeed CSV data and importing into their BI platform
- **BI tools:** No major BI platform claims native Lightspeed connectivity. Data must be loaded into a warehouse first.

---

## 4. Clover

### Database Layer

Clover (owned by Fiserv) is a cloud POS platform. No direct database access. Data is accessed through the Clover REST API with OAuth 2.0 authentication. Each merchant gets a universally unique identifier (merchantId) that serves as the central association point for all data.

**API architecture:**
- **REST API** — JSON payloads. OAuth 2.0. Endpoints organized by resource type.
- **Sandbox environment** — Full API reference available for testing.
- **No GraphQL. No Reporting-specific API (unlike Square's beta).**

**Key data exposed:**

| API | Operations | Data |
|-----|-----------|------|
| Orders | 4 endpoints | Create, update, manage orders. Real-time tracking and status |
| Payments | 2 endpoints | Transaction processing, multiple payment methods |
| Inventory | 5 endpoints | Stock levels, product info, inventory changes |
| Employees | 3 endpoints | Staff data, scheduling, performance |
| Customers | CRM data | Customer profiles, purchase history |
| Merchants | Config data | Business settings, locations |

**Data model:** Merchant is the central entity. Employees are associated with merchants. Orders are the core transaction object — almost every transaction creates or updates an order. Employees link to zero or more payments and orders.

### Realistic Connectivity Path

**Rating: API -> ETL -> Warehouse (ETL options are thinnest here)**

No direct SQL path. Clover has the weakest ETL ecosystem of the four:
1. **Custom API integration:** Build a sync from Clover's REST API to a warehouse. The API is well-documented but requires development work.
2. **iPaaS/middleware:** ApiX-Drive, Zapier, and similar platforms offer Clover integrations for syncing to other systems.
3. **CSV export:** Clover's dashboard provides basic transaction and reporting exports.

**ETL connector availability:**
- **Fivetran** — No native Clover connector found.
- **Airbyte** — No native Clover connector found.
- **dltHub** — Has Python API docs for Clover, suggesting a community-built connector may exist.
- **ApiX-Drive** — Offers Clover API integration as a no-code platform.
- **Custom build** — Most likely path. Clover's API is straightforward enough for a custom ETL script.

### What Users Actually Do

- **Built-in reporting:** Clover Dashboard provides sales summaries, transaction reports, employee performance, and inventory reports. Adequate for single-location businesses.
- **Third-party integrations:** Common integrations include QuickBooks, Xero (accounting), Shopify, WooCommerce (eCommerce), and DEAR Systems, Cin7 (inventory/ERP).
- **App marketplace:** Clover has an app marketplace where third-party developers publish reporting and analytics add-ons.
- **Common pain point:** Multi-location reporting, franchise reporting, and combining POS data with other business data (accounting, inventory, eCommerce) are all unsupported natively. Clover is designed for single-merchant use.

### Competitor/ETL Claims

- **Fivetran:** No native Clover connector
- **Airbyte:** No native Clover connector
- **BI tools:** No major BI platform claims native Clover connectivity
- **The gap here is real.** Clover merchants who need analytics beyond the built-in dashboard have limited options. This is a potential opportunity for Dashbud if the data can be landed in a warehouse via API sync.

---

## Summary: Connectivity Matrix

| System | Direct SQL? | API Type | API Maturity | Fivetran Connector | Airbyte Connector | CSV Export | Built-in Analytics |
|--------|-------------|----------|-------------|-------------------|-------------------|------------|-------------------|
| **Square** | No | REST + GraphQL (read-only) + Reporting API (beta) | High | Yes | Yes | Manual, limited | Basic dashboard |
| **Toast** | No | REST (tiered access) | Medium-High | Yes (Connector SDK) | No | Manual (XLS/CSV) | Restaurant-focused |
| **Lightspeed** | No | REST (plan-gated) | Medium | Yes (Retail) | No | Manual, 30-day retention | Per-location reports |
| **Clover** | No | REST | Medium | No | No | Basic | Single-merchant |

---

## Implications for Dashbud

### The Pattern is Clear

None of these systems expose a database. The universal pattern for getting POS data into a BI tool is:

**POS API -> ETL/Sync Layer -> Data Warehouse -> BI Tool**

This means Dashbud does not (and should not) connect directly to POS systems. Instead, the positioning is:

1. **ETL tools (Fivetran, Airbyte, custom scripts) land POS data into a warehouse** (PostgreSQL, MySQL, SQL Server — all of which Dashbud already supports)
2. **Dashbud connects to the warehouse** and provides the semantic model + natural language exploration layer
3. **The value proposition:** POS vendors provide basic built-in dashboards. Businesses that need cross-location reporting, trend analysis, or data combined with other sources (accounting, inventory, eCommerce, HR) need to get the data out. Dashbud is the analytics layer on top of the warehouse where that data lands.

### Where the Opportunity Is

- **Multi-location businesses** (restaurant groups, retail chains) that have outgrown their POS's built-in reporting
- **PE portfolio companies** that own multiple businesses on different POS platforms and need consolidated visibility
- **Businesses combining POS data with other data** — accounting (QuickBooks/Xero), inventory (DEAR/Cin7), eCommerce (Shopify), payroll, etc.

### What This Means for the Connectivity Story

The ERP/legacy connectivity narrative has two branches:
1. **Legacy databases (Informix, SAP HANA, Oracle):** Dashbud can potentially connect directly via SQL drivers
2. **Cloud SaaS systems (Square, Toast, Lightspeed, Clover):** Data must flow through an ETL layer first. Dashbud connects to the warehouse where it lands.

Both branches end at the same place: data in a SQL database that Dashbud can connect to and make explorable via natural language.

---

## Sources

- [Square Developer Documentation](https://developer.squareup.com/docs)
- [Square API Reference](https://developer.squareup.com/reference/square)
- [Square GraphQL Documentation](https://developer.squareup.com/docs/devtools/graphql)
- [Square Reporting API Overview (Beta)](https://developer.squareup.com/docs/reporting-api/overview)
- [Square CSV Export Guide — Coupler.io](https://blog.coupler.io/how-to-export-data-from-square/)
- [Square Reports Help](https://squareup.com/help/us/en/article/8362-print-export-or-email-your-reports)
- [Toast Developer Portal](https://doc.toasttab.com/doc/devguide/apiDeveloperPortal.html)
- [Toast Data Export Field Reference](https://doc.toasttab.com/doc/platformguide/adminDataExportFieldReference.html)
- [Toast Menus API Overview](https://doc.toasttab.com/doc/devguide/apiGettingMenuInformationFromTheMenusAPI.html)
- [Lightspeed Retail API](https://www.lightspeedhq.com/pos/retail/api/)
- [Lightspeed Data Export (X-Series)](https://x-series-support.lightspeedhq.com/hc/en-us/articles/25534147956123-Exporting-your-reporting-data-from-Retail-POS-X-Series)
- [Lightspeed Data Export (L-Series)](https://resto-support.lightspeedhq.com/hc/en-us/articles/360047581514-Export-data)
- [Clover Data Model](https://docs.clover.com/dev/docs/clover-data-model)
- [Clover REST API Documentation](https://docs.clover.com/dev/reference/api-reference-overview)
- [Clover REST API Tutorials](https://docs.clover.com/dev/docs/clover-rest-api-index)
- [Fivetran Toast Connector](https://fivetran.com/docs/connectors/applications/toast)
- [Fivetran Lightspeed Retail Connector](https://fivetran.com/docs/connectors/applications/light-speed-retail)
- [Fivetran Toast Connector SDK (GitHub)](https://github.com/fivetran/fivetran_connector_sdk/blob/main/examples/source_examples/toast/README.md)
- [Airbyte Square Connector](https://airbyte.com/connectors/square)
- [RudderStack Square to SQL Guide](https://www.rudderstack.com/guides/how-to-load-data-from-square-to-sql-data-warehouse/)
- [Restaurant365 Toast Integration](https://docs.restaurant365.com/docs/toast-pos-integration)
- [Restaurant365 Square Integration](https://docs.restaurant365.com/docs/square-pos-integration)
- [clariBI Lightspeed CSV Import Guide](https://claribi.com/knowledge-base/how-to-export-csv-data-from-lightspeed-and-import-it-into-claribi/)
- [dltHub Clover Python API Docs](https://dlthub.com/context/source/clover)
