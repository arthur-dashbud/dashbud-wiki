#!/bin/bash
# Build step: copy marketing/planning docs from parent repo into Starlight's docs dir.
# The wiki is for internal strategy and planning — not website production content.

set -e
WIKI="$(cd "$(dirname "$0")" && pwd)"
PARENT="$(dirname "$WIKI")"
DOCS="$WIKI/src/content/docs"

rm -rf "$DOCS"
mkdir -p "$DOCS/dashbud"

copy_md() {
  local src="$1" dest="$2" title="$3"
  {
    echo "---"
    echo "title: \"${title}\""
    echo "---"
    echo ""
    # Skip the first H1 line (Starlight renders title from frontmatter)
    sed '1{/^# /d;}' "$src"
  } > "$dest"
}

# ── Index page ──
cat > "$DOCS/index.mdx" << 'EOF'
---
title: Dashbud Wiki
description: Internal strategy, research, and planning docs.
template: splash
hero:
  tagline: Internal strategy, research, and planning docs for the Dashbud marketing refresh.
  actions:
    - text: Product Reality
      link: /dashbud/product-reality/
      icon: right-arrow
---
EOF

# ── Strategy & Research ──
copy_md "$PARENT/dashbud/product_reality_june2026.md" "$DOCS/dashbud/product-reality.md" "Product Reality — June 2026"
copy_md "$PARENT/dashbud/offer_framework.md" "$DOCS/dashbud/offer-framework.md" "Offer Framework"
copy_md "$PARENT/dashbud/elevator_pitches.md" "$DOCS/dashbud/elevator-pitches.md" "Elevator Pitches"
copy_md "$PARENT/dashbud/messaging_workstreams.md" "$DOCS/dashbud/messaging-workstreams.md" "Messaging Workstreams"
copy_md "$PARENT/dashbud/research_bi_competitors.md" "$DOCS/dashbud/research-bi-competitors.md" "BI Competitor Research"
copy_md "$PARENT/dashbud/research_b2b_saas_messaging.md" "$DOCS/dashbud/research-b2b-saas-messaging.md" "B2B SaaS Messaging Research"

# ── Reference Docs ──
copy_md "$PARENT/dashbud/Dashbud - Product and Company Overview.md" "$DOCS/dashbud/product-overview.md" "Product & Company Overview"
copy_md "$PARENT/dashbud/Blueprint Conversation UX design.md" "$DOCS/dashbud/blueprint-ux.md" "Blueprint / Semantic Model UX Design"
copy_md "$PARENT/dashbud/INVENTORY.md" "$DOCS/dashbud/inventory.md" "Deliverables Inventory"
copy_md "$PARENT/dashbud/project_context.md" "$DOCS/dashbud/project-context.md" "Project Context"

# ── Content ──
copy_md "$PARENT/dashbud/First Blog Post - The Lost Promise of BI.md" "$DOCS/dashbud/lost-promise-of-bi.md" "The Lost Promise of Business Intelligence"
copy_md "$PARENT/dashbud/Dashbud website - How It Works page.md" "$DOCS/dashbud/how-it-works-2025.md" "How It Works Page (2025)"

echo "Docs synced from $PARENT/dashbud/ to $DOCS"
