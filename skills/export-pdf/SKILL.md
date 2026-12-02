---
name: export-pdf
description: >-
  Use when exporting Markdown files to PDF. Renders embedded mermaid diagrams
  as PNG images before conversion. Handles the full pipeline: mermaid rendering,
  HTML generation via pandoc, and PDF output via weasyprint. Don't use for
  simple text-to-PDF, LaTeX-based PDF generation, or non-Markdown source formats.
license: MIT
compatibility: Requires macOS or Linux with pandoc, weasyprint, and Node.js/npx installed
metadata:
  source: https://github.com/tedivm/opencode-config
  author: Robert Hafner
---

# Skill: export-pdf

## Quick start

Run the bundled script to convert a Markdown file to PDF with mermaid diagrams rendered inline:

```bash
bash <skill_base>/scripts/export-pdf.sh input.md [output.pdf]
```

If `output.pdf` is omitted, the output filename matches the input with a `.pdf` extension.

## Workflow

1. **Verify dependencies** — ensure `pandoc`, `weasyprint`, and `npx` are available. See [references/installation_guide.md](references/installation_guide.md) for installation instructions.

2. **Run the export script** — pass the Markdown file path and optional output path:

   ```bash
   bash <skill_base>/scripts/export-pdf.sh path/to/document.md
   ```

3. **The script handles the full pipeline:**

   - **Extract mermaid blocks** — scans for ` ```mermaid ... ``` ` code fences
   - **Render each diagram** — writes to a temp `.mmd` file, renders PNG via `@mermaid-js/mermaid-cli` using config from the `rendering-mermaid` skill
   - **Replace blocks** — substitutes mermaid fences with `![diagram](temp.png)` image references
   - **Convert to HTML** — runs `pandoc` with the bundled `assets/pdf.css` for print-optimized styling
   - **Convert to PDF** — runs `weasyprint` to produce the final PDF

## Configuration

Environment variables override defaults:

| Variable     | Default                                | Description                        |
| ------------ | -------------------------------------- | ---------------------------------- |
| `MMD_CONFIG` | `rendering-mermaid/assets/config.json` | Mermaid theme and rendering config |
| `MMD_CSS`    | `rendering-mermaid/assets/png.css`     | CSS override for mermaid rendering |
| `PDF_CSS`    | `<skill_base>/assets/pdf.css`          | Print stylesheet for HTML→PDF step |
| `WIDTH`      | auto (by line count)                   | Fixed mermaid render width in px   |

Example with custom settings:

```bash
MMD_CONFIG=/path/to/config.json WIDTH=3000 \
  bash <skill_base>/scripts/export-pdf.sh document.md report.pdf
```

## Mermaid width selection

The script auto-selects render width based on diagram line count:

| Lines   | Width | Use case                     |
| ------- | ----- | ---------------------------- |
| < 50    | 1200  | Simple flowchart, sequence   |
| 50–150  | 2000  | Class diagram, state machine |
| 150–300 | 3000  | ERD, architecture            |
| > 300   | 4000  | Full schema, complex system  |

Override with `WIDTH=2000` to force a specific width for all diagrams.

## PDF styling

The bundled `assets/pdf.css` provides:

- A4 page size with 1.5cm/2cm margins
- Page numbers at the bottom center (skipped on the first page)
- Light theme with 10pt serif body text and monospace code
- Justified paragraphs with hyphenation
- URLs displayed after links in brackets
- Page-break-safe headings, code blocks, tables, and images
- Clean table styling with header groups that repeat across pages

Customize by providing your own CSS via `PDF_CSS=/path/to/custom.css`.

## Troubleshooting

- **`weasyprint` not found** — install via `pip3 install weasyprint` or `brew install weasyprint`
- **Puppeteer/Chromium errors** — run `npx puppeteer browsers install chrome`
- **`pandoc` not found** — install via `brew install pandoc`
- **Diagram renders blank** — increase `WIDTH` or check the mermaid syntax in the source block
- **PDF looks wrong** — inspect the intermediate HTML at `$TMP_DIR` before it's cleaned up by commenting out the `trap` line in the script
- **Missing rendering-mermaid assets** — the script searches `../rendering-mermaid` and `~/.config/opencode/skills/rendering-mermaid`. Set `MMD_CONFIG` and `MMD_CSS` explicitly if your layout differs
