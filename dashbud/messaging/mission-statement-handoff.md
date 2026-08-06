---
title: "Mission Statement — Strategy Handoff"
visibility: private
---

# Mission Statement — Strategy Handoff

Handoff from coding agent to strategy agent, 2026-08-06. Context for continuing the mission statement and elevator pitch work (MKT-55).

## What exists

- **Working draft:** `wiki/dashbud/messaging/mission-statement.md` — structured as Option C (universal convictions + who we're building for first)
- **Elevator pitches:** `wiki/dashbud/messaging/elevator_pitches.md` — organized by audience (casual, business peer, prospect, technical, investor, PE). Arthur wants to restructure around business types and personas.
- **Jira ticket:** `MKT-55` in `tickets/marketing/` — updated with key themes, AI hierarchy of needs framework, and output spec
- **LPBI article:** `website/blog/the-lost-promise-of-bi.md` — source material for convictions
- **Competitor scrapes:** `wiki/dashbud/comparators/full-pages/zenlytic/we-believe.md` and `manifesto.md` — the only competitor doing conviction-driven content. Others (Omni, ThoughtSpot, Sigma) only have feature-benefit "why us" pages.

## Decisions made

1. **Structure: Option C** — universal convictions (durable, market-independent) separated from "who we're building for first" (specific, can evolve). Arthur liked this over Option A (Zenlytic-like beliefs list — felt like copying their format) and Option B (narrative essay — less modular).

2. **Four universal convictions, in logical sequence:**
   - Data has come a long way, but access is still uneven — acknowledge 20-30 years of real progress before naming the gap
   - You need a system, not just an agent (managed self-service, made affordable by AI)
   - AI should be applied from the bottom up (the hierarchy of needs from MKT-55)
   - Privacy is architecture, not policy (AI never sees raw data)

3. **Three business types:**
   - Mid-market companies (multiple systems, no data team) — broadest, most relatable, lead with this
   - Multi-site / roll-up operations (model once, clone-filter per site) — NOT portfolio management from the PE investor's perspective; focus is the operating company with many sites or acquired businesses
   - Regulated industries (medical providers, pharma, financial services) — governance as compliance requirement. Don't mention ADAPT by name.

4. **Two personas:**
   - The data wonk — not a data professional, but the person who gets special access because they're good with data. Pulls exports, cleans in Excel or Jupyter. The real problem is everything before the analysis: getting data out, cleaning, shaping. Arthur identifies as this persona.
   - The overstretched data team — small (2-4 people), constantly triaging urgent exec requests vs. migration projects vs. building self-service. The queue never empties. Dashbud is the self-service layer they can't get around to building.

## Key guidance from Arthur

- **Don't lead with straw men or oppositional reasoning.** State what's true, don't argue against other framings. Conviction #1 should acknowledge real progress in data access over the past 20-30 years before naming the gap. Avoid sounding defensive.
- **Tighten the writing.** First drafts were overwritten. Keep conviction statements to 3-4 sentences each.
- **Don't overstate.** "Has always been the right model" is heroic gloss on something functional. Say "works." Avoid inflating claims.
- **Don't say "the promise was never wrong."** That's recycled phrasing, not a real thought.
- **PE focus is the operating company, not portfolio management.** The roll-up or multi-site company is the use case, not PE firms managing portfolios.
- **Mid-market is more relatable than "legacy ERP."** Lead with the business type, not the technology.
- **Data sources come in three flavors:** API-based, direct database connections, and file exports. Need a good shorthand for direct DB connection (Arthur floated "DCDB" but was thinking out loud).
- **The data wonk's real problem is before the analysis.** Getting data clean and in the right shape is the hard part; Excel or Jupyter at the end is fine.

## What's next for strategy agent

- Refine the conviction language (current draft is functional but first-pass)
- Restructure elevator pitches by business type and persona rather than audience
- Develop the "who we're building for first" section with pitch-level specificity
- Consider how the convictions map to website sections (feature anchors, Why Dashbud page, About page)
- Consider how the AI hierarchy of needs (from MKT-55) can be visualized or referenced on the site
- Draft the actual 800-word mission statement called for in MKT-55

## What's next for coding agent

- Build a website page for the mission/beliefs content once the strategy agent and Arthur have finalized the copy
- The page will likely live at `/about` or `/mission` or similar
- May also involve updating feature section headers on the homepage with belief-anchored framing
