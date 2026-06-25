#!/bin/bash
# Build step: copy marketing/planning docs into Starlight's docs dir with frontmatter.
# Source: ./dashbud/  Dest: ./src/content/docs/dashbud/
# Handles subdirectories (e.g. comparators/).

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

# Copy all markdown files recursively, adding frontmatter and slugifying filenames
find "$SRC" -name "*.md" -type f | while read -r src; do
  filename=$(basename "$src")
  reldir=$(dirname "$src" | sed "s|^$SRC||; s|^/||")

  # Create output subdirectory if needed
  if [ -n "$reldir" ]; then
    mkdir -p "$DOCS/dashbud/$reldir"
    outdir="$DOCS/dashbud/$reldir"
  else
    outdir="$DOCS/dashbud"
  fi

  # Extract title from first H1, or fall back to filename
  title=$(head -1 "$src" | sed 's/^# //')
  [ -z "$title" ] && title="$filename"

  # Slugify filename
  slug=$(echo "$filename" | sed 's/\.md$//; s/[^a-zA-Z0-9]/-/g; s/--*/-/g; s/^-//; s/-$//' | tr '[:upper:]' '[:lower:]')

  {
    echo "---"
    echo "title: \"${title}\""
    echo "---"
    echo ""
    sed '1{/^# /d;}' "$src"
  } > "$outdir/${slug}.md"
done

total=$(find "$DOCS/dashbud" -name "*.md" | wc -l | tr -d ' ')
echo "Docs synced: $total files from $SRC"
