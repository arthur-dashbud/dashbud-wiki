#!/bin/bash
# Build step: copy marketing/planning docs into Starlight's docs dir with frontmatter.
# Source: ./dashbud/  Dest: ./src/content/docs/dashbud/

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
    - text: Product Reality
      link: /dashbud/product-reality-june2026/
      icon: right-arrow
---
EOF

# Copy all markdown files, adding frontmatter and slugifying filenames
for src in "$SRC"/*.md; do
  [ -f "$src" ] || continue
  filename=$(basename "$src")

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
  } > "$DOCS/dashbud/${slug}.md"
done

echo "Docs synced: $(ls "$DOCS/dashbud/"*.md | wc -l) files from $SRC"
