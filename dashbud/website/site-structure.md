# Website Structure — July 2026

## Pages

### Homepage
Hero, scroll demo, feature pillars, trust, personas, CTA.
Content: Sanity (hero, features) + YAML (demo steps, homepage copy) + HSS components.

### Why Dashbud (replaces How It Works, Traditional Workflow, Foundational Questions)
The sales argument: problem → solution.
1. The trade-offs table — every approach has problems
2. AI workflow drilldown — competence penalty, auditing, privacy
3. "Dashbud versus..." — direct answers to each pain point
4. "Switching is easy" — your spreadsheets →, your SaaS →, your ERP →, your AI workflow →
5. Product flow — Connect → Model → Explore → Share (brief, with screenshots)
6. Trust & privacy

### Use Cases (new page)
Who it's for + what Dashbud enables.
1. Who is Dashbud for — product, service, SaaS, healthcare/regulated with specific analysis examples
2. What Dashbud enables — calculated KPIs, shared business rules, clean data from messy sources, privacy-safe analysis
3. Customer stories (placeholder until we have real ones)

### Pricing
Existing page. May need tier updates.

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

Archived content can be repurposed for blog posts.

## Content Management
- Hero + features → Sanity (via push_content.py from local markdown/YAML)
- Why Dashbud copy → markdown files in `website/`
- Use Cases copy → markdown files in `website/`
- HSS configs → `src/content/hss/`
- Homepage sections (trust, personas, speed, etc.) → `src/content/homepage-copy.yaml`
