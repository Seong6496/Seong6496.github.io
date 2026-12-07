#!/usr/bin/env bash
#
# R309 (after R308c): no C0 control character other than tab / LF / CR in the site's pages and scripts.
#   bash tools/check-control-chars.sh <site_dir>
# A raw U+0002 in the minified Scan page failed the deploy on 12-07 (html-proofer). This also covers .js / .mjs /
# .css / .xml / .json / .txt, which html-proofer doesn't parse. grep exit 2 (could not check) fails too.
# Skipped: latexflow/tex-to-docx/pdfjs/ = pdfjs-dist 6.5.438 as published (pdf.worker.min.mjs has raw C0 bytes inside
# string literals upstream; byte-identical to the npm package, version pinned by gdla's page-check).

set -u

SITE="$1"
hits=$(LC_ALL=C grep -rlaP '[\x00-\x08\x0B\x0C\x0E-\x1F]' --exclude-dir=pdfjs --include='*.html' --include='*.js' --include='*.mjs' \
  --include='*.css' --include='*.xml' --include='*.json' --include='*.txt' "$SITE")
rc=$?
if [ "$rc" -eq 0 ]; then
  echo "::error::control character (C0, not tab/LF/CR) in:"
  echo "$hits"
  exit 1
fi
if [ "$rc" -ne 1 ]; then
  echo "::error::control character check could not run (grep exit $rc)"
  exit 1
fi
echo "no control characters in $(find "$SITE" -path '*/pdfjs' -prune -o -type f \( -name '*.html' -o -name '*.js' -o -name '*.mjs' -o -name '*.css' -o -name '*.xml' -o -name '*.json' -o -name '*.txt' \) -print | wc -l) files (pdfjs/ skipped)"
