#!/usr/bin/env bash
#
# R309: get the LaTeXFlow web tools build for this deploy, as <out_dir>/web-build.tgz.
#   bash tools/fetch-web-tools.sh <out_dir>
# A failed fetch of the private build must not stop a blog deploy, so it falls back, in order:
#   1. release        the private repo's release web-latest (web-build.tgz + .sha256), token GDLA_TOKEN.
#   2. previous-deploy the tool folders of the newest run of this workflow whose deploy job succeeded
#                     (its github-pages artifact = what is live now), token GITHUB_TOKEN.
#   3. gh-pages       the tool folders of branch gh-pages (the last legacy build, kept as the rollback target).
# A fallback prints ::warning:: and writes source=<tier> to $GITHUB_OUTPUT; pages-deploy.yml's report job then turns
# the run red after the deploy (GitHub emails the failure). Fails only when all three fail.

set -uo pipefail

OUT="$1"
REPO="${GITHUB_REPOSITORY:-Seong6496/Seong6496.github.io}"
SRC_REPO="Seong6496/google-docs-latex-addon"
WORKFLOW="pages-deploy.yml"
mkdir -p "$OUT"
TMP="$(mktemp -d)"

out() { [ -n "${GITHUB_OUTPUT:-}" ] && echo "$1" >>"$GITHUB_OUTPUT"; echo "$1"; }

# repack <dir with latexflow/web and latexflow/tex-to-docx> → $OUT/web-build.tgz
repack() {
  [ -d "$1/latexflow/web" ] && [ -d "$1/latexflow/tex-to-docx" ] || return 1
  tar -C "$1" -czf "$OUT/web-build.tgz" latexflow/web latexflow/tex-to-docx
}

from_release() {
  [ -n "${GDLA_TOKEN:-}" ] || { echo "GDLA_TOKEN is empty"; return 1; }
  GH_TOKEN="$GDLA_TOKEN" gh release download web-latest --repo "$SRC_REPO" --clobber \
    --pattern web-build.tgz --pattern web-build.tgz.sha256 --dir "$OUT" || return 1
  (cd "$OUT" && sha256sum -c web-build.tgz.sha256) || return 1
}

from_previous_deploy() {
  local id ok
  for id in $(GH_TOKEN="$GITHUB_TOKEN" gh run list -R "$REPO" --workflow "$WORKFLOW" --branch master \
      --status completed --limit 30 --json databaseId -q '.[].databaseId'); do
    ok=$(GH_TOKEN="$GITHUB_TOKEN" gh run view "$id" -R "$REPO" --json jobs \
      -q '.jobs[] | select(.name == "deploy") | .conclusion' 2>/dev/null)
    [ "$ok" = "success" ] || continue
    rm -rf "$TMP/art" "$TMP/site" && mkdir -p "$TMP/site"
    GH_TOKEN="$GITHUB_TOKEN" gh run download "$id" -R "$REPO" -n github-pages -D "$TMP/art" || continue
    tar -xf "$TMP/art/artifact.tar" -C "$TMP/site" || continue
    repack "$TMP/site" && { PREV_RUN="$id"; return 0; }
  done
  return 1
}

from_gh_pages() {
  git fetch -q --depth=1 origin gh-pages || return 1
  rm -rf "$TMP/ghp" && mkdir -p "$TMP/ghp"
  git archive FETCH_HEAD latexflow/web latexflow/tex-to-docx | tar -x -C "$TMP/ghp" || return 1
  repack "$TMP/ghp"
}

if from_release; then
  out "source=release"
  exit 0
fi
echo "::warning::LaTeXFlow web tools: could not fetch release web-latest from $SRC_REPO (secret GDLA_WEB_READ expired or missing, or GitHub outage). Deploying the previous tool build instead."

PREV_RUN=""
if from_previous_deploy; then
  out "source=previous-deploy run $PREV_RUN"
  exit 0
fi
echo "::warning::LaTeXFlow web tools: no earlier successful deploy with a github-pages artifact; using branch gh-pages."

if from_gh_pages; then
  out "source=gh-pages"
  exit 0
fi
echo "::error::LaTeXFlow web tools: release, previous deploy and gh-pages all failed - nothing to deploy them from."
exit 1
