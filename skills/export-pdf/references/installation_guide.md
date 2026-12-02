# Installation Guide — export-pdf

## Required dependencies

### pandoc

Converts Markdown to HTML. Available via package managers:

```bash
# macOS
brew install pandoc

# Linux (Debian/Ubuntu)
sudo apt install pandoc

# Linux (Fedora)
sudo dnf install pandoc
```

Verify: `pandoc --version` (requires 3.0+)

### weasyprint

Converts HTML to PDF. Python-based:

```bash
# macOS
pip3 install weasyprint

# Or via Homebrew
brew install weasyprint
```

Verify: `weasyprint --version`

### Node.js / npx

Required for `@mermaid-js/mermaid-cli` (mermaid diagram rendering):

```bash
# macOS
brew install node

# Verify
node --version   # requires 18+
npx --version
```

### Puppeteer Chromium

`@mermaid-js/mermaid-cli` uses Puppeteer under the hood. Install Chromium once:

```bash
npx puppeteer browsers install chrome
```

## Optional dependencies

### xmllint

Required only for SVG output (not needed for PDF). Install if you want SVG diagrams:

```bash
brew install libxml2
```

## Verifying the full stack

Run this to check all dependencies are in place:

```bash
pandoc --version && weasyprint --version && npx -p @mermaid-js/mermaid-cli mmdc --version
```

All three should return version numbers without errors.
