---
title: "AdvancedMD"
visibility: private
---

# AdvancedMD

Cloud-based multi-specialty EHR + PM. ~65K practitioners, ~14K practices. ~2.9% EHR market share. Owned by Global Payments. Strong in independent multi-specialty groups.

## Connectivity

| Path | Status | Notes |
|------|--------|-------|
| **ODBC** | **Best path** | Read-only direct data access via custom ODBC driver. Most PM/EHR tables exposed — demographics, appointments, financials. This is their headline analytics play. |
| **REST + XML-RPC APIs** | Available | Full CRUD across PM and EHR. Requires Certified API Developer Agreement (fees + sandbox). |
| **FHIR API** | Available | Standard interoperability |
| **CSV export** | Works today | Standard report exports |

## What users do today

AdvancedInsight built-in reporting (limited). ODBC is the escape hatch for custom analytics but practices lack tools to use it.

## Dashbud path

**Today:** CSV export → import
**Near-term:** ODBC connection — treat it like a database. Most accessible cloud EMR for external BI.

## Why this matters

ODBC access is unusual for a cloud EMR — most lock you out entirely. Practices have the data access but no BI tool to use it with. AdvancedInsight is limited. **HIGH PRIORITY.**
