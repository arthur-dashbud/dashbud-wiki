---
title: "HubSpot CRM"
visibility: private
---

# HubSpot

CRM + marketing/sales/service platform. Dominant in SMB/mid-market. Cloud SaaS.

## Connectivity

| Path | Status | Notes |
|------|--------|-------|
| **Direct SQL** | Not possible | Cloud SaaS |
| **API** | Well-documented REST API | OAuth 2.0 or private app tokens. Contacts, companies, deals, tickets, activities, custom objects. Rate limits: 100 requests/10 sec (private apps), 200/10 sec (OAuth). Pagination via cursors. |
| **CSV export** | Works today | Manual exports from HubSpot UI. Lists, reports, contacts all exportable as CSV |
| **ETL** | Strong ecosystem | Fivetran ✓, Airbyte ✓, Stitch ✓ — all have native HubSpot connectors |

## What users do today

Built-in dashboards and custom reports cover most needs. Power users export to Excel or use Fivetran → warehouse → BI tool. API is mature and well-documented — straightforward integration target.

## Dashbud path

**Today:** CSV export → import
**Future:** API connector (low-medium lift, well-documented API, standard OAuth)

## Notes

HubSpot's API is one of the better-documented SaaS APIs. No exotic auth, no gated access, good rate limits. If we build SaaS API connectors, this is a good early candidate.
