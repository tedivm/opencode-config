#!/usr/bin/env bash
# export-pdf.sh — Convert a Markdown file to PDF, rendering mermaid diagrams inline.
#
# Usage: export-pdf.sh <input.md> [output.pdf]
#
# Pipeline:
#   1. Extract ```mermaid``` code blocks and render each to PNG via mmdc
#   2. Replace mermaid blocks with image references in the markdown
#   3. Convert the modified markdown to standalone HTML via pandoc
#   4. Convert HTML to PDF via weasyprint
#
# Dependencies: pandoc, weasyprint, npx (@mermaid-js/mermaid-cli)
#
# Optional environment variables:
#   MMD_CONFIG  — path to mermaid config.json (defaults to rendering-mermaid skill assets)
#   MMD_CSS     — path to mermaid CSS override (defaults to rendering-mermaid skill assets)
#   PDF_CSS     — path to PDF styling CSS (defaults to this skill's assets/pdf.css)
#   WIDTH       — mermaid render width override in px (defaults to auto by line count)

set -euo pipefail

# --- Resolve skill base paths ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_BASE="$(dirname "$SCRIPT_DIR")"

# Find the rendering-mermaid skill for shared mermaid assets
MMD_SKILL_BASE=""
for candidate in \
  "$SKILL_BASE"/../rendering-mermaid \
  "$HOME/.config/opencode/skills/rendering-mermaid"
do
  if [ -d "$candidate" ]; then
    MMD_SKILL_BASE="$candidate"
    break
  fi
done

# --- Defaults ---
MMD_CONFIG="${MMD_CONFIG:-${MMD_SKILL_BASE}/assets/config.json}"
MMD_CSS="${MMD_CSS:-${MMD_SKILL_BASE}/assets/png.css}"
PDF_CSS="${PDF_CSS:-${SKILL_BASE}/assets/pdf.css}"

# --- Args ---
if [ $# -lt 1 ]; then
  echo "Usage: export-pdf.sh <input.md> [output.pdf]" >&2
  exit 1
fi

INPUT="$1"
if [ ! -f "$INPUT" ]; then
  echo "Error: input file not found: $INPUT" >&2
  exit 1
fi

BASENAME="$(basename "$INPUT" .md)"
OUTPUT="${2:-${BASENAME}.pdf}"

# --- Temp directory ---
TMP_DIR=$(mktemp -d "${TMPDIR:-/tmp}/export-pdf.XXXXXX")
trap 'rm -rf "$TMP_DIR"' EXIT

# --- Auto-select mermaid width from line count ---
get_width() {
  local lines="${1:-50}"
  if [ "$lines" -gt 300 ]; then echo 4000
  elif [ "$lines" -gt 150 ]; then echo 3000
  elif [ "$lines" -gt 50 ]; then echo 2000
  else echo 1200; fi
}

# --- Step 1: Extract mermaid blocks and build modified markdown ---
# Read the input file line by line. When we hit a ```mermaid fence, collect
# lines until the closing ``` fence. Write each diagram to a temp .mmd file
# and insert an image reference in its place.

# Detect mmdc version once (v10+ uses --size, older uses -w)
MMDc_VER=$(npx -p @mermaid-js/mermaid-cli mmdc --version 2>/dev/null || echo "0")
MMDc_SIZE_FLAG="--size"
if [ "$(echo "$MMDc_VER" | cut -d. -f1)" -lt 10 ] 2>/dev/null; then
  MMDc_SIZE_FLAG="-w"
fi

DIAGRAM_COUNT=0
IN_MERMAID=0
BUFFER=""

{
  while IFS= read -r line || [ -n "$line" ]; do
    # Check for opening mermaid fence: ```mermaid or ``` mermaid
    if [ "$IN_MERMAID" -eq 0 ]; then
      if echo "$line" | grep -qE '^\`\`\`[[:space:]]*mermaid[[:space:]]*$'; then
        IN_MERMAID=1
        BUFFER=""
        continue
      fi
      echo "$line"
    else
      # Inside a mermaid block
      if echo "$line" | grep -qE '^\`\`\`[[:space:]]*$'; then
        # Closing fence — render the diagram
        IN_MERMAID=0
        DIAGRAM_COUNT=$((DIAGRAM_COUNT + 1))
        MMD_FILE="$TMP_DIR/diagram_${DIAGRAM_COUNT}.mmd"
        printf '%s\n' "$BUFFER" > "$MMD_FILE"

        LINES=$(wc -l < "$MMD_FILE" | tr -d ' ')
        W="${WIDTH:-$(get_width "$LINES")}"

        echo "  Rendering diagram $DIAGRAM_COUNT ($LINES lines, ${W}px)..." >&2

        # Build mmdc command
        CMD="npx -p @mermaid-js/mermaid-cli mmdc $MMDc_SIZE_FLAG $W -b transparent"
        [ -f "$MMD_CONFIG" ] && CMD="$CMD --configFile $MMD_CONFIG"
        [ -f "$MMD_CSS" ]   && CMD="$CMD --cssFile $MMD_CSS"
        CMD="$CMD -e png -i $MMD_FILE -o ${MMD_FILE%.mmd}.png"

        if eval "$CMD" 2>/dev/null; then
          echo "![mermaid-diagram-${DIAGRAM_COUNT}](${MMD_FILE%.mmd}.png)"
        else
          echo "  Warning: failed to render diagram $DIAGRAM_COUNT. Including as code block." >&2
          echo '```mermaid'
          printf '%s\n' "$BUFFER"
          echo '```'
        fi
        BUFFER=""
        continue
      fi
      # Accumulate mermaid content
      if [ -z "$BUFFER" ]; then
        BUFFER="$line"
      else
        BUFFER="$BUFFER
$line"
      fi
    fi
  done
} < "$INPUT" > "$TMP_DIR/modified.md"

if [ "$DIAGRAM_COUNT" -gt 0 ]; then
  echo "Rendered $DIAGRAM_COUNT mermaid diagram(s)." >&2
else
  echo "No mermaid diagrams found." >&2
fi

# --- Step 2: Convert modified markdown to standalone HTML ---
echo "Converting to HTML..." >&2

HTML_FILE="$TMP_DIR/${BASENAME}.html"

HTML_CMD="pandoc --standalone --from markdown --to html5 -o $HTML_FILE $TMP_DIR/modified.md"
[ -f "$PDF_CSS" ] && HTML_CMD="$HTML_CMD --css file://$PDF_CSS"

eval "$HTML_CMD"

# --- Step 3: Convert HTML to PDF ---
echo "Converting to PDF..." >&2

if ! weasyprint "$HTML_FILE" "$OUTPUT" 2>/dev/null; then
  echo "Error: weasyprint failed." >&2
  exit 1
fi

SIZE=$(du -h "$OUTPUT" | cut -f1)
echo "PDF exported: $OUTPUT ($SIZE)" >&2
