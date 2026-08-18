---
title: "Cerner / Oracle Health"
visibility: private
---

# Cerner (Oracle Health)

Hospital/health system EHR, now owned by Oracle. Community hospitals, VA system. Being migrated to Oracle Cloud.

## Connectivity

| Path | Status | Notes |
|------|--------|-------|
| **Direct SQL** | Not possible | Proprietary data model (Millennium Objects), queried via CCL (proprietary language), not standard SQL |
| **API** | Limited | FHIR APIs available but Cerner/Oracle is in transition |
| **CSV export** | Works today | CCL scripts output CSV/flat files to SFTP. This is the dominant extraction pattern. |

## What users do today

CCL scripts → CSV/flat file exports → SFTP → downstream tools. HealtheAnalytics (Cerner's analytics platform) for built-in reporting. Oracle migration creating significant uncertainty.

## Dashbud path

**Today:** CSV/flat file import (same as Omega pattern). Matches the dominant Cerner data extraction workflow.

## Why this matters

Large install base but messy transition to Oracle Cloud. Cerner shops are often frustrated with data access. CSV import handles the dominant extraction pattern. Not a first-priority target but the CSV path works.

## Full research

Detailed analysis: `../erp-connectivity/emr-healthcare.md`
