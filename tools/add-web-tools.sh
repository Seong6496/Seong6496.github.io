#!/usr/bin/env bash
#
# R309: put the LaTeXFlow web tools (the private repo's web-build.tgz) into a built _site.
#   bash tools/add-web-tools.sh <web-build.tgz> <site_dir>
# The archive holds latexflow/web/** and latexflow/tex-to-docx/** only. The stub pages this repo keeps at those two
# URLs (for the Jekyll build and sitemap.xml) are replaced; a stub left over, a missing file or anything outside the
# two folders fails the deploy. Used by .github/workflows/pages-deploy.yml and by local dry runs.

set -euo pipefail

TGZ="$1"
SITE="$2"

LIST="$(tar -tzf "$TGZ")"   # an unreadable archive stops here (set -e)
if grep -v -E '^latexflow/$|^latexflow/(web|tex-to-docx)(/|$)' <<<"$LIST"; then
  echo "::error::web-build.tgz has files outside latexflow/web and latexflow/tex-to-docx"
  exit 1
fi

rm -rf "$SITE/latexflow/web" "$SITE/latexflow/tex-to-docx"
tar -xzf "$TGZ" -C "$SITE"

if grep -rl 'LFX-TOOL-STUB' "$SITE/latexflow/web" "$SITE/latexflow/tex-to-docx"; then
  echo "::error::a LaTeXFlow tool stub is still in $SITE"
  exit 1
fi

for f in latexflow/web/index.html latexflow/tex-to-docx/index.html latexflow/tex-to-docx/tex2docx.bundle.js \
  latexflow/tex-to-docx/pdfjs/build/pdf.min.mjs latexflow/tex-to-docx/pdfjs/build/pdf.worker.min.mjs; do
  if [[ ! -s "$SITE/$f" ]]; then
    echo "::error::$f missing after the web build was added"
    exit 1
  fi
done

echo "web tools added: $(grep -c -v '/$' <<<"$LIST") files"
