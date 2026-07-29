---
title: "Top 25 SaaS Integrations — Future Roadmap"
visibility: private
---

# Top 25 SaaS Integrations for Dashbud

**Date:** 2026-07-29
**Purpose:** Prioritized list of SaaS platforms whose data mid-market companies would want to analyze in Dashbud. These are operational tools where data is a byproduct of doing work — not primary data stores (those are handled as data source connections).

**Implementation pattern:** OAuth or API key → REST/GraphQL pull → materialize as tables in Dashbud's Postgres layer. Same architecture as Google Sheets (DS-331 API Data Sources epic). Each connector is a bounded task once the API pattern is established.

---

## Tier 1: High demand, strong mid-market fit, clean APIs

These are the platforms most likely to be requested by Dashbud's target customers (mid-market, PE portfolio companies, ops-heavy businesses). Build priority when customers ask.

| # | Platform | Category | API | Mid-market relevance | Notes |
|---|----------|----------|-----|---------------------|-------|
| 1 | **Salesforce** | CRM | REST + SOQL | Ubiquitous in mid-market sales orgs | Complex object model, but well-documented. Huge reporting gap for companies without Salesforce admins. |
| 2 | **HubSpot** | CRM / Marketing | REST | Very common in SMB/mid-market | Clean API, generous free tier. Contacts, deals, companies, marketing events. |
| 3 | **QuickBooks Online** | Accounting | REST (Intuit API) | Core financials for SMB/mid-market | Revenue, expenses, invoices, P&L data. Privacy-sensitive — good Dashbud fit. |
| 4 | **Xero** | Accounting | REST | Strong outside US, growing in US mid-market | Similar to QuickBooks, often preferred by accountants. |
| 5 | **Stripe** | Payments | REST | Any company with online payments | Clean API, well-documented. Revenue, subscriptions, refunds, payouts. |
| 6 | **Shopify** | E-commerce | REST + GraphQL | Product-based businesses, DTC | Orders, products, customers, inventory. Core data for e-commerce analytics. |
| 7 | **Square** | POS / Payments | REST | Retail, food service, services | Transactions, items, customers, inventory. Already in ERP research. |
| 8 | **Google Analytics** | Web analytics | GA4 Data API | Nearly universal | Sessions, conversions, traffic sources. Useful for marketing ROI analysis. |

## Tier 2: Strong demand in specific verticals

These serve particular segments of Dashbud's target market. Build when a customer in that segment asks.

| # | Platform | Category | API | Mid-market relevance | Notes |
|---|----------|----------|-----|---------------------|-------|
| 9 | **Monday.com** | Project mgmt / Ops | GraphQL | Ops-heavy teams | Rachel's use case: customer service call analytics from Monday data. GraphQL is slightly different implementation pattern. |
| 10 | **Jira** | Project mgmt | REST | Software/product teams | Sprint velocity, ticket flow, cycle time. Engineering analytics. |
| 11 | **Zendesk** | Customer support | REST | Any company with a support team | Ticket volume, resolution time, CSAT, agent performance. |
| 12 | **Intercom** | Customer comms | REST | SaaS companies | Conversation volume, response time, customer engagement. |
| 13 | **Toast** | Restaurant POS | REST | Food service | Already in ERP research. Revenue, menu items, labor. |
| 14 | **ServiceTitan** | Field service mgmt | REST | Home services (HVAC, plumbing, etc.) | A huge PE portfolio company vertical. Jobs, invoices, technician performance. |
| 15 | **Gusto** | Payroll / HR | REST | SMB/mid-market | Payroll, headcount, compensation data. Privacy-sensitive — good Dashbud fit. |
| 16 | **Lightspeed** | POS / E-commerce | REST | Retail, restaurants | Already in ERP research. Unified commerce data. |
| 17 | **Klaviyo** | Email marketing | REST | E-commerce / DTC | Campaign performance, customer segments, revenue attribution. |
| 18 | **Mailchimp** | Email marketing | REST | Broad SMB | Campaigns, audiences, engagement metrics. |

## Tier 3: Valuable but narrower or more complex

These would differentiate Dashbud in specific niches or round out the platform for data-savvy users.

| # | Platform | Category | API | Mid-market relevance | Notes |
|---|----------|----------|-----|---------------------|-------|
| 19 | **Asana** | Project mgmt | REST | Ops / professional services | Task completion, workload, project progress. |
| 20 | **Pipedrive** | CRM | REST | Sales-focused SMBs | Simpler than Salesforce, popular with smaller sales teams. |
| 21 | **Freshworks** (Freshdesk, Freshsales) | CRM / Support | REST | Cost-conscious mid-market | Alternative to Salesforce + Zendesk. |
| 22 | **WooCommerce** | E-commerce | REST | WordPress-based stores | Orders, products, customers. Self-hosted, so API access varies. |
| 23 | **Clover** | POS | REST | Retail, food service | Already in ERP research. Fiserv-owned, API is adequate. |
| 24 | **ADP / Paylocity** | Payroll / HR | REST (limited) | Mid-market HR analytics | Payroll, benefits, headcount. APIs are less open than others — may need partner access. |
| 25 | **Meta Ads / Google Ads** | Advertising | REST | Any company running paid ads | Ad spend, ROAS, campaign performance. Powerful when combined with revenue data from Stripe/Shopify. |

---

## Implementation notes

### Architecture (from DS-331)
All SaaS integrations follow the same pattern:
1. OAuth or API key authentication
2. Pull data via REST/GraphQL → JSON
3. Materialize as tables in Dashbud's managed Postgres
4. Refresh on demand or on schedule
5. Data treated as file import (type inference, versioning, metadata in DynamoDB)

### What makes this different from Fivetran/Airbyte
Dashbud is not an ETL tool. We don't replicate entire SaaS databases into a warehouse. We pull the specific data objects a user needs for analysis:
- Salesforce: deals + contacts + accounts, not every custom object
- Shopify: orders + products + customers, not webhooks and metafields
- Stripe: charges + subscriptions + payouts, not every event

This is simpler to build, cheaper to run, and doesn't require the user to manage a warehouse.

### Prioritization framework
When a customer asks for a connector:
1. Does the platform have a clean REST API? → Fast build (<24 hrs)
2. Does it require OAuth with complex scopes? → Medium build (1-3 days)
3. Does it use GraphQL or non-standard auth? → Slightly longer but still bounded
4. Is the data model complex (Salesforce)? → Need to scope which objects to support

### The PE portfolio company angle
PE firms typically use a standard operational stack across portfolio companies:
- QuickBooks or Xero for accounting
- Salesforce or HubSpot for CRM
- Gusto or ADP for payroll
- Vertical-specific tools (ServiceTitan for home services, Toast for restaurants)

A PE firm deploying Dashbud across its portfolio would want connectors for whatever stack the portco runs. The top 10 on this list covers ~80% of that need.

---

## Not on this list (and why)

- **Snowflake, BigQuery, Redshift** — these are data warehouses, not SaaS operational tools. Handled as direct database connections.
- **Airtable, Google Sheets** — these are structured data stores, handled as data source connections.
- **Slack, Teams, Email** — communication tools, not data sources for analytics.
- **GitHub, GitLab** — developer tools; niche analytics use case, not mid-market priority.
- **Notion** — mostly unstructured content; database feature is lightweight. Low priority.
- **Tableau, Power BI, Looker** — competing BI tools, not data sources.
