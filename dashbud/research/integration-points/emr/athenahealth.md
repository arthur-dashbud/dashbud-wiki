---
title: "Athenahealth"
visibility: private
---

# Athenahealth

Cloud-based ambulatory EHR + PM + RCM. Mid-market focus (strong in independent practices and small groups). PE-owned (Bain Capital + Hellman & Friedman).

## Connectivity

| Path | Status | Notes |
|------|--------|-------|
| **Snowflake (Data View)** | Best path | Nightly replica of customer's data in Snowflake. Standard Snowflake ODBC/JDBC. Would need Snowflake connector. |
| **API** | Available | More Practice/Marketplace APIs. Well-documented. |
| **CSV export** | Works today | Standard report exports |

## What users do today

Built-in athenaOne reporting. Data View (Snowflake) for advanced analytics — but many practices don't use it or don't know how. CSV exports for ad hoc analysis.

## Dashbud path

**Today:** CSV export → import
**Future:** Snowflake connector unlocks Data View. Athena's mid-market focus aligns well with Dashbud's target market.

## Why this matters

PE-owned, mid-market focus, Snowflake-based data access. A Snowflake connector would unlock the entire athenahealth installed base. Good market alignment. **Snowflake connector is a shared priority** — also unlocks NextGen Health Data Hub and general warehouse connectivity.

## Full research

Detailed analysis: `../erp-connectivity/emr-healthcare.md`
