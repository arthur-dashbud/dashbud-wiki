#!/bin/bash
# Build step: copy marketing/planning docs into Starlight's docs dir with frontmatter.
# Source: ./dashbud/  Dest: ./src/content/docs/dashbud/
# Handles subdirectories. Skips files with `visibility: private` in frontmatter.
# Default visibility is public — no frontmatter needed for public files.

set -e
WIKI="$(cd "$(dirname "$0")" && pwd)"
SRC="$WIKI/dashbud"
DOCS="$WIKI/src/content/docs"

rm -rf "$DOCS"
mkdir -p "$DOCS/dashbud"

# Index page
cat > "$DOCS/index.mdx" << 'EOF'
---
title: Dashbud Wiki
description: Internal strategy, research, and planning docs.
template: splash
hero:
  tagline: Internal strategy, research, and planning docs for the Dashbud marketing refresh.
  actions:
    - text: Product Status
      link: /dashbud/background/product-status-june2026/
      icon: right-arrow
---
EOF

# Copy all markdown files recursively
find "$SRC" -name "*.md" -type f | while read -r src; do
  filename=$(basename "$src")
  reldir=$(dirname "$src" | sed "s|^$SRC||; s|^/||")

  # Check for visibility: private in frontmatter
  if head -20 "$src" | grep -q "^visibility:.*private"; then
    continue
  fi

  # Create output subdirectory if needed
  if [ -n "$reldir" ]; then
    mkdir -p "$DOCS/dashbud/$reldir"
    outdir="$DOCS/dashbud/$reldir"
  else
    outdir="$DOCS/dashbud"
  fi

  # Check if file has frontmatter (starts with ---)
  first_line=$(head -1 "$src")
  has_frontmatter=false
  if [ "$first_line" = "---" ]; then
    has_frontmatter=true
  fi

  # Slugify filename
  slug=$(echo "$filename" | sed 's/\.md$//; s/[^a-zA-Z0-9]/-/g; s/--*/-/g; s/^-//; s/-$//' | tr '[:upper:]' '[:lower:]')

  if [ "$has_frontmatter" = true ]; then
    # File has frontmatter — extract title from it, strip visibility field, ensure title exists
    existing_title=$(sed -n '/^---$/,/^---$/{ /^title:/p; }' "$src" | head -1 | sed 's/^title:[[:space:]]*//' | sed 's/^["'"'"']\(.*\)["'"'"']$/\1/')

    if [ -n "$existing_title" ]; then
      # Has frontmatter with title — copy as-is but strip visibility field
      sed '/^visibility:/d' "$src" > "$outdir/${slug}.md"
    else
      # Has frontmatter but no title — extract from H1 after frontmatter
      title=$(sed -n '/^---$/,/^---$/!p' "$src" | head -5 | grep "^# " | head -1 | sed 's/^# //')
      [ -z "$title" ] && title="$filename"
      # Insert title into frontmatter
      sed '0,/^---$/{/^---$/a\
title: "'"$title"'"
}' "$src" | sed '/^visibility:/d' > "$outdir/${slug}.md"
    fi
  else
    # No frontmatter — extract title from first H1, wrap with frontmatter
    title=$(head -1 "$src" | sed 's/^# //')
    [ -z "$title" ] && title="$filename"

    {
      echo "---"
      echo "title: \"${title}\""
      echo "---"
      echo ""
      sed '1{/^# /d;}' "$src"
    } > "$outdir/${slug}.md"
  fi
done

total=$(find "$DOCS/dashbud" -name "*.md" | wc -l | tr -d ' ')
echo "Docs synced: $total files from $SRC"
