---
title: "NextGen Healthcare"
visibility: private
---

# NextGen Healthcare

Mid-market ambulatory EHR + PM. Independent and mid-size physician groups, FQHCs. PE-owned (Thoma Bravo, $1.8B, 2023). #1 PM vendor per Black Book Research.

## Connectivity

| Path | Status | Notes |
|------|--------|-------|
| **Direct SQL (MSSQL)** | **Strong path** | Legacy/on-prem installs have MSSQL reporting database. SSRS is the standard reporting tool. Dashbud connects today. |
| **Snowflake (Health Data Hub)** | Future path | Cloud installs use Snowflake-based EDW (built with phData on AWS). Would need Snowflake connector. |
| **FHIR API** | Available | R4 APIs for clinical data exchange |
| **CSV export** | Works today | SSRS exports, standard report exports |

## What users do today

SSRS reports (rigid, hard to customize). NextGen Data Intelligence for out-of-the-box dashboards. Health Data Hub Insights for cloud analytics. Practices often find these insufficient for custom analysis.

## Dashbud path

**Today:** Direct SQL to on-prem MSSQL reporting DB — works now, zero development.
**Future:** Snowflake connector unlocks cloud installs.

## Why this matters

PE-owned, mid-market ambulatory, MSSQL access for legacy installs, Snowflake for cloud — multiple strong paths. Practices have the data warehouse but lack good self-service BI. Squarely in Dashbud's sweet spot. **HIGH PRIORITY.**
