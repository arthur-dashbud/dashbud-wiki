---
title: "Epic"
visibility: private
---

# Epic

Dominant hospital/health system EHR. >250M patient records. Privately held (Verona, WI). Not mid-market — large health systems, academic medical centers.

## Connectivity

| Path | Status | Notes |
|------|--------|-------|
| **Direct SQL (Clarity/Caboodle)** | **Works today** | Clarity and Caboodle are SQL Server reporting databases maintained by Epic. Dashbud connects to SQL Server natively. Access governed by the health system, not by Epic. |
| **FHIR API** | Available | Epic's FHIR APIs are well-documented. Open.epic.com for developer access. |
| **CSV export** | Works | Standard report exports, Crystal Reports |

## What users do today

Clarity (transactional reporting DB) and Caboodle (enterprise data warehouse) are the standard analytics paths. Crystal Reports, SSRS, Power BI, Tableau all connect via SQL Server. Epic also has SlicerDicer for self-service analytics and Cogito for advanced analytics.

## Dashbud path

**Today:** Direct SQL Server connection to Clarity or Caboodle. Zero development needed. Access is the health system's decision.

## Why this matters

Already claimed on the website ("Dashbud connects to Clarity or Caboodle"). Technically true — it's SQL Server. But Epic health systems are large organizations with data teams, governance committees, and long procurement cycles. Not Dashbud's mid-market sweet spot. Best as a credibility signal, not a primary target.

## Full research

Detailed analysis: `../erp-connectivity/emr-healthcare.md`
