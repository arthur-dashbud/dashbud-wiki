---
title: "ModMed (Modernizing Medicine)"
visibility: private
---

# ModMed

Specialty-specific EMR/PM for 11 specialties. ~50K providers across ~10-15K practices. Cloud-native SaaS on AWS. PE-owned (Clearlake, $5.3B valuation, April 2025). ~$296M revenue, ~2,970 employees.

## Install base & specialties

| Specialty | Position | Notes |
|-----------|----------|-------|
| **Dermatology** | **#1, flagship** (~30%+ share) | Founded as derm-first. Black Book #1 for 6+ years. Est. 5-8K providers. |
| **Ophthalmology** | Top 3 | Competes with Nextech (won 2025 KLAS) and Compulink (6K+ practices) |
| **Orthopedics** | Top 3 | Active AI investment (AAOS 2025). Market consolidating into larger groups. |
| **Gastroenterology** | **#1 via gGastro** | Acquired gMed 2015. Black Book #1 for GI, 5 years running. |
| **Other** (plastics, OBGYN, pain, ENT, urology, podiatry, allergy) | Niche | Smaller installed bases. Podiatry via TRAKnet acquisition (2021). |

US-only. Sweet spot: mid-sized specialty groups (3-10 providers). Not available in WI or NV. Many ModMed customers are themselves PE-backed practice consolidation plays — aligns with Dashbud's target market.

## Connectivity

| Path | Status | Notes |
|------|--------|-------|
| **Direct SQL** | Not possible | Pure SaaS, no database access, no reporting DB |
| **API (synapSYS)** | Best path, but gated | REST API via synapSYS platform. OAuth 2.0. Patients, appointments, billing, clinical data. CRUD operations. Sandbox available. **Not self-serve** — must request credentials from ModMed (synapsys@modmed.com). They review your use case before granting access. May require certification/partnership. |
| **FHIR API** | Available, read-only | R4, READ/SEARCH only. Clinical data (patients, encounters, diagnoses, procedures, observations). Could support clinical analytics (visit volume, procedure mix, diagnosis trends) without needing synapSYS access. |
| **CSV export** | Works today | Manual export from ModMed Analytics web UI. EHI bulk export produces pipe-delimited CSVs |
| **Middleware** | Viable | Keragon (HIPAA-compliant, signs BAAs) can automate ModMed → Google Sheets/Drive |

No Fivetran or Airbyte connectors. Domo is the only BI tool with a native connector (proves the API path works).

## What users do today

Built-in ModMed Analytics for daily ops. Manual CSV exports when they need more. Pain points: limited customization, 2-year historical data cap, no "connect your BI tool" experience, API has coverage gaps.

## Dashbud path

**Today:** CSV export → Dashbud import (same as Omega pattern)
**Near-term:** Keragon → Google Drive → Dashbud auto-append
**Future:** API connector via synapSYS (medium lift)

## Prospect/relationship context

- Trillium Creek Dermatology (5-location derm practice, Ohio) is a prospect running ModMed
- Scott may have a connection to ModMed leadership — TBD, he needs to check
- Partnership angle exists (synapSYS Marketplace has zero BI partners) but API access is gated and may require formal partnership/certification
- For Trillium Creek: don't wait on API access. CSV export path works today.

## Full research

Detailed analysis with sources: `../erp-connectivity/modmed.md`

---

## Addendum: API tier analysis (2026-08-18, Corey — demo prep)

Deeper evaluation of FHIR vs proprietary API read-access coverage, conducted during TC demo preparation.

### Key finding: FHIR alone is insufficient for analytics

The FHIR R4 API is more limited than initially assessed. Read-access comparison:

| Data | FHIR API | Proprietary (synapSYS) |
|------|----------|----------------------|
| Patients | Yes | Yes |
| Immunizations | Yes | No |
| Vitals/Observations | Yes | No |
| Conditions/Diagnoses | Yes | Yes |
| Medications/Allergies | Yes | Yes |
| Bulk export (NDJSON) | Yes | No |
| **Encounters** | **No** | **Yes** |
| **Appointments** | **No** | **Yes** |
| **Clinical Notes** | **No** | **Yes** |
| **Lab Results** | **No** | **Yes** |
| **Billing/Claims** | **No** | **Yes** |
| **Coverage/Insurance** | **No** | **Yes** |
| **Referrals** | **No** | **Yes** |

Encounters, appointments, and billing are the core of practice analytics. Without them, the FHIR API supports only a clinical data snapshot — not operational or financial reporting.

### Implication for Dashbud

The proprietary (synapSYS) API is the required path. Partner approval is gated — ModMed reviews use cases, provisions sandboxes (~2 weeks), and requires a proficiency demo before production access.

The co-founder connection to ModMed leadership is the accelerator. Without it, this is a weeks-long onboarding process.

### Competitive gap confirmed

Domo is the only BI tool with a ModMed connector. The synapSYS Marketplace has zero analytics/BI partners. This is a real market gap — Dashbud would be the first purpose-built analytics platform for ModMed practices.

Sources: [ModMed Developer Portal](https://portal.api.modmed.com/), [Cobalt ModMed API Explorer](https://explorer.usecobalt.com/ehr/modmed), [Domo ModMed Connector](https://www.domo.com/docs/s/article/000005645)
