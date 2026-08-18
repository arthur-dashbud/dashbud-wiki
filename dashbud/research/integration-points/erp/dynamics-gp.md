---
title: "Microsoft Dynamics GP"
visibility: private
---

# Dynamics GP

Mid-market ERP, ~68K customers. Approaching end-of-life (support ends 2029, security patches 2031). New sales already ended. Runs on SQL Server.

## Connectivity

| Path | Status | Notes |
|------|--------|-------|
| **Direct SQL** | **Works today** | It's SQL Server — Dashbud connects natively. No additional Dynamics licensing needed for read-only access |
| **API** | Not the play | OData/eConnect exist but unnecessary when you have direct SQL |
| **CSV export** | Also works | SmartList exports, SSRS reports to CSV |

Schema uses cryptic table names (GL00100 = GL accounts, PM20000 = AP transactions, SOP10100 = sales orders). Semantic model is the differentiator — maps these to business terms.

## What users do today

SSRS reports, SmartList exports to Excel, Crystal Reports. Some Power BI via SQL Server. 0-2 IT staff at a typical mid-market GP shop.

## Dashbud path

**Today:** Direct SQL Server connection. Zero development needed.
Pre-built semantic model mapping GP tables would accelerate time-to-value.

## Full research

Detailed analysis: `../erp-connectivity/microsoft-dynamics.md`
