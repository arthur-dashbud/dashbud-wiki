# Website Structure — July 2026

## Pages

### Homepage
Hero, scroll demo, feature pillars, trust, personas, CTA.
Content: Sanity (hero, features) + YAML (demo steps, homepage copy) + HSS components.

### Why Dashbud (`/why-dashbud`) — comparison and migration
The analytical page: how current approaches compare, and how to switch.
1. The trade-offs table — every approach has problems
2. AI workflow drilldown — competence penalty, auditing, privacy (accordion)
3. "Dashbud versus..." — direct answers to each pain point (vs. grid)
4. "Switching is easy" — your spreadsheets →, your SaaS →, your ERP →, your AI workflow →
5. Trust & privacy

### Who It's For (`/who-its-for`) — main pitch
The identification page: "is this for me?" organized by situation and use cases.
1. Hero — "Self-service analytics that works" + 2x2 segment cards with illustrations
2. How teams use Dashbud — tabbed use cases (6 sectors)
3. Your data is locked up (Who) — bottlenecked access, semantic modeling, ERP connectivity
4. Your sources are scattered (Where) — multi-platform, one semantic model
5. Your reporting is ad hoc (How) — DIY culture, dueling reports, shared business rules
6. Your data is sensitive (What) — schema-only AI, auditable queries, compliance
7. How Dashbud is different — 4 differentiator cards
8. CTA

### Pricing
Existing page. Three tiers: Starter, Scale, Enterprise.

### Blog
Existing. LPBI article + future posts.

### Signup
Existing.

### Legal
Privacy, terms, cookies. Existing.

## Removed / Archived
- **Product** — redundant with homepage features. Remove or redirect.
- **How It Works** — replaced by Why Dashbud. Content archived at `website/_archive/pages-july2026/`.
- **Foundational Questions** — too academic. Content archived.
- **Traditional Workflow** — replaced by trade-offs content. Content archived.
- **Use Cases** — replaced by Who It's For page (situation-based, not taxonomy-based). Content retained as reference at `website/pages/use-cases.md`.

Archived content can be repurposed for blog posts.

## Content Management
- Hero + features → Sanity (via push_content.py from local markdown/YAML)
- Who It's For copy → `website/pages/who-its-for.md`
- Why Dashbud copy → `website/pages/why-dashbud.md`
- AI drilldown → `website/pages/ai-workflow-traps.md`
- HSS configs → `src/content/hss/`
- Homepage sections (trust, personas, speed, etc.) → `src/content/homepage-copy.yaml`
