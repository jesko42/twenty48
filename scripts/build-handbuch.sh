#!/usr/bin/env bash
# Joins the handbook chapters into one Markdown file and builds a PDF from it.
# PDF path: pandoc (Markdown -> HTML with CSS) + LibreOffice headless (HTML -> PDF).
# LibreOffice from snap cannot read /tmp, so the conversion runs under $HOME.
# Usage: scripts/build-handbuch.sh [out-dir]   (default: build/handbuch)
set -euo pipefail
cd "$(dirname "$0")/.."

OUT="$(realpath -m "${1:-build/handbuch}")"
SRC="$PWD/docs/handbuch"
mkdir -p "$OUT"

# 1. One Markdown file: index, chapters in order, templates as code blocks.
{
    cat "$SRC/README.md"
    for f in "$SRC"/[0-9][0-9]-*.md; do
        printf '\n\n---\n\n'
        cat "$f"
    done
    printf '\n\n---\n\n# Vorlagen\n\nZum Kopieren in das eigene Projekt. Die Dateien liegen auch einzeln unter `docs/handbuch/vorlagen/`.\n'
    for f in "$SRC"/vorlagen/*.md; do
        printf '\n\n## Vorlage: %s\n\n```markdown\n' "$(basename "$f")"
        cat "$f"
        printf '\n```\n'
    done
} > "$OUT/HANDBUCH.md"
echo "wrote $OUT/HANDBUCH.md"

command -v pandoc >/dev/null || { echo "pandoc missing, no PDF"; exit 0; }
command -v libreoffice >/dev/null || { echo "libreoffice missing, no PDF"; exit 0; }

# 2. Print version: links between chapters and into the repo become plain text.
B="$HOME/pdfbuild-tmp/handbuch"
rm -rf "$B"; mkdir -p "$B"
sed -E 's/\[([^]]+)\]\((\.\.\/|vorlagen\/|[0-9]{2}-)[^)]*\)/\1/g' "$OUT/HANDBUCH.md" > "$B/doc.md"
cp -r "$SRC/figures" "$B/figures"

cat > "$B/style.css" <<'CSS'
@page { size: A4 portrait; margin: 18mm; }
body { font-family: "Liberation Sans", Arial, sans-serif; font-size: 10.5pt; line-height: 1.35; }
h1 { font-size: 20pt; margin-top: 18pt; }
h2 { font-size: 14pt; margin-top: 14pt; }
table { border-collapse: collapse; width: 100%; margin: 6pt 0; }
th, td { border: 1px solid #666; padding: 3pt 5pt; vertical-align: top; font-size: 9.5pt; }
th { background: #e8e8e8; }
code { font-family: "Liberation Mono", monospace; font-size: 9pt; }
pre { font-family: "Liberation Mono", monospace; font-size: 8.5pt; background: #f4f4f4; padding: 5pt; white-space: pre-wrap; }
hr { border: 0; border-top: 1px solid #999; margin: 14pt 0; }
CSS

cd "$B"
pandoc doc.md -f gfm -t html5 -s --css style.css --metadata pagetitle="Methodenhandbuch" -o doc.html
python3 - <<'PY'
import re, base64
s = open('doc.html').read()
# LibreOffice ignores most CSS in headless HTML import: repeat the table styling as attributes.
s = s.replace('<table>', '<table border="1" cellpadding="4" cellspacing="0" width="100%">')
s = s.replace('<th>', '<th bgcolor="#e8e8e8" valign="top" align="left">').replace('<td>', '<td valign="top">')
# Headings would otherwise fall back to a serif font in LibreOffice.
for tag in ('h1', 'h2', 'h3'):
    s = s.replace(f'<{tag} ', f'<{tag} style="font-family: Liberation Sans, Arial, sans-serif" ').replace(f'<{tag}>', f'<{tag} style="font-family: Liberation Sans, Arial, sans-serif">')
# SVG figures need explicit width/height for LibreOffice, and are embedded as data URIs
# (linked images are dropped in headless conversion). 640 px fits the text width of A4 portrait with 18 mm margins.
def size(m):
    tag, src = m.group(0), m.group(1)
    svg = open(src).read()
    w = float(re.search(r'width="([\d.]+)"', svg).group(1)); h = float(re.search(r'height="([\d.]+)"', svg).group(1))
    nw = 640; nh = round(h * nw / w)
    data = base64.b64encode(svg.encode()).decode()
    return tag.replace('<img ', f'<img width="{nw}" height="{nh}" ', 1).replace(f'src="{src}"', f'src="data:image/svg+xml;base64,{data}"')
s = re.sub(r'<img [^>]*src="(figures/[^"]+\.svg)"[^>]*>', size, s)
open('doc.html', 'w').write(s)
PY
PDFOPT='pdf:writer_web_pdf_Export:{"UseLosslessCompression":{"type":"boolean","value":"true"},"ReduceImageResolution":{"type":"boolean","value":"false"}}'
libreoffice --headless --convert-to "$PDFOPT" doc.html >/dev/null 2>&1
cp doc.pdf "$OUT/HANDBUCH.pdf"
echo "wrote $OUT/HANDBUCH.pdf ($(pdfinfo doc.pdf 2>/dev/null | grep Pages || true))"
