---
title: "Nextech"
visibility: private
---

# Nextech

Specialty-focused EHR for dermatology, ophthalmology, plastic surgery, orthopedics. ~13K customers, ~50K+ users. Cloud SaaS. Direct ModMed competitor.

## Connectivity

| Path | Status | Notes |
|------|--------|-------|
| **Direct SQL** | Not possible | Cloud SaaS |
| **FHIR API** | Good | STU3/R4, OAuth 2.0. Patient data, scheduling, clinical records. Developer portal publicly documented. |
| **CSV export** | Works today | Standard report exports, EHI bulk export |
| **No ODBC** | — | Unlike AdvancedMD, no direct data query path |

## What users do today

Built-in reporting (basic). Specialty practices need procedure mix, cosmetic revenue, provider productivity analysis — Nextech's reporting doesn't go deep enough.

## Dashbud path

**Today:** CSV export → import
**Future:** FHIR API connector (standardized, easier than proprietary APIs)

## Why this matters

Same specialty practice segment as ModMed. Derm and ophthalmology practices have strong revenue analytics needs. Basic built-in reporting = analytics gap. FHIR standardization makes integration cleaner than ModMed's gated proprietary API. **HIGH PRIORITY.**
