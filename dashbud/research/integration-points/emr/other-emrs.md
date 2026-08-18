---
title: "Other EMR Systems (Lower Priority)"
visibility: private
---

# Other EMR Systems

Compact notes on EMRs that are lower priority for Dashbud due to market segment, data access limitations, or both.

## Greenway Health (Intergy / Prime Suite)

Mid-market ambulatory. Primary care, multi-specialty, OB-GYN, FQHCs. ~0.5% market share. FHIR R4 API, no ODBC or direct DB. IPA/ACO customer base has analytics needs but smaller install base limits TAM.

**Dashbud path:** FHIR API for clinical, CSV for financial. Moderate priority.

## DrChrono (EverHealth)

iPad-first cloud EHR for small practices. Part of EverHealth (EverCommerce). Good REST API (OAuth 2.0), bulk EHI export. Limited built-in analytics.

**Dashbud path:** API or CSV. Customer segment (very small practices) isn't Dashbud's sweet spot.

## Kareo / Tebra

Cloud PM + EHR for small independent practices. 165K+ providers. SOAP API only (not REST) — legacy architecture. Reporting is a known pain point as practices grow.

**Dashbud path:** SOAP API (clunky) or CSV. Too small practice segment for Dashbud.

## Practice Fusion

Free/low-cost cloud EHR. ~31K clinicians. Owned by Veradigm. No public API, manual CSV export only. Tiny practices with no budget.

**Dashbud path:** CSV only. Not worth pursuing.
