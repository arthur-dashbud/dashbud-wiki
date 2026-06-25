# Homepage Build Checklist — best-practices-comp branch

## Hero
- [x] Headline: "AI-powered analytics that scales"
- [x] Subheadline: rotating 3 variants (leverage your data / leverage your expertise / free your data team)
- [x] Primary CTA: "Try Dashbud free"
- [x] Secondary CTA: "Book a demo"
- [ ] Hero image: product screenshot carousel (3 slides: Spreadsheets, Databases, Mission-Critical)
  - [ ] Slide 1 — Spreadsheets: Google Sheets source → DE chat → dashboard
  - [ ] Slide 2 — Databases: schema view → SM conversation → report
  - [ ] Slide 3 — Mission-critical: ERP screen → data casting → weekly report
  - [ ] Carousel component built
  - For now: single DE screenshot as placeholder

## Conversational Demo Strip
- [x] HSS component built (HSSConversation.astro)
- [x] YAML config system working (forge-frame-revenue.yaml)
- [x] Chart rendering pipeline (render_hss_chart.mjs → SVG)
- [x] Browser chrome frame
- [x] Three-column layout (sidebar, chat, My Reports)
- [x] Dashbud UI styling matches app (colors, bubbles, tabs, avatars)
- [x] Saved reports list with icons (bar, line, pie, table)
- [x] Chart gradient and rounded corners
- [x] First chart rendered (revenue by channel)
- [ ] Second chart rendered (revenue by region, parametrized)
- [ ] Consider: add a table result example to show both output types
- [ ] Final copy polish on assistant commentary
- [ ] Real Dashbud icon in avatar circle (currently placeholder dot)

## Feature Pillars (4 sections, alternating layout)
- [x] Sanity content pushed to staging (4 features)
- [x] Alternating left/right layout in Astro
- [ ] Screenshots for each section:
  - [ ] Connect: data source connection / upload interface
  - [ ] Model: SM conversation or workspace view (Arthur capturing live)
  - [ ] Explore: DE conversation with chart (could reuse HSS render)
  - [ ] Share: dashboard view
- [ ] Copy review — does it still read well after all our revisions?

## Trust & Governance
- [x] Section built — single flowing paragraph, not tiles
- [x] Copy: AI never reads data, deterministic reports, version history, no third-party sharing
- [ ] Review: does this need a visual? Or is text-only the right call here?

## Personas (3 cards)
- [x] Section built — Operations & Finance / Data-Savvy Teams / Executives
- [x] Copy written
- [ ] Consider: icons for each persona card?
- [ ] Review: "Built for the people who actually use the data" — is this the right headline?

## Speed to Value
- [x] Section built — "Start getting answers in minutes, not months."
- [x] Copy written
- [ ] Consider: add a quantified claim? ("Most teams are up and running in days")

## Social Proof
- [x] Placeholder line: "Trusted by operations teams, finance leaders, and growing companies"
- [ ] Swap in customer logos when available
- [ ] Swap in named testimonials when available

## Blog / Content Link
- [x] LPBI card linking to /blog/the-lost-promise-of-bi
- [ ] Verify: does the blog route work on the current site?

## Bottom CTA
- [x] "Get started today" + "minutes, not months"
- [x] Try Dashbud free + Book a demo
- [ ] Consider: FAQ section before bottom CTA (Omni/Hex pattern)

## Infrastructure
- [x] Sanity staging dataset created and populated
- [x] Push script working (push_homepage_staging.py)
- [x] Astro reads from staging via env var
- [x] Branch: website/mkt-47-best-practices-comp
- [ ] Vercel preview deployment tested with staging content
- [ ] Privacy policy updated with Google Sheets section (done in prod)
- [ ] Product screenshots captured and placed

## Before Go-Live
- [ ] Scott review
- [ ] All placeholder chart/images replaced with real content
- [ ] Mobile responsive check
- [ ] Pricing page review — current tiers may be stale
- [ ] Blog section cleanup (remove Payflo placeholder posts)
- [ ] Push staging content to production Sanity
- [ ] Merge branch to main
- [ ] Verify production deployment
