---
title: "Integration Points — System Connectivity Reference"
visibility: private
---

# Integration Points

Living reference for how Dashbud connects to (or can connect to) each system we encounter through prospects, customers, or market research.

## Structure

Each file is a compact reference card — not a research essay. The goal is actionable: when a prospect says "we run [system X]," look it up here and know the path.

```
integration-points/
  erp/         — ERP systems (Dynamics GP, Epicor, SAP B1, Infor, etc.)
  emr/         — EMR/EHR systems (ModMed, Epic, Cerner, athenahealth, etc.)
  pos/         — POS systems (Square, Toast, Lightspeed, Clover)
  accounting/  — Accounting platforms (QuickBooks, Sage, Xero, etc.)
  crm/         — CRM systems (Salesforce, HubSpot, etc.)
```

## Card format

Each system file should cover:

1. **What it is** — one-liner, who uses it, market position
2. **Database layer** — what's under the hood, is it accessible?
3. **Dashbud connectivity path** — rated as: Direct SQL / API / Export-import / ETL-middleware
4. **What users actually do** — how do they get data out today?
5. **Prospect/customer notes** — who's running this, any relationship context
6. **Status** — can we connect today, or what would it take?

## Related resources

The detailed research essays from MKT-51 are in `../erp-connectivity/`. Those cover competitive landscape, licensing analysis, and market context. These cards are the quick-reference version.
