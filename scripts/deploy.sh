#!/usr/bin/env bash
# Deploys chukaze.dev through .github/workflows/pages.yml.
# If the portfolio or resume changed, its asset on the matching draft release is replaced first.
set -euo pipefail

REPO=BeanyZoldyck/beanyzoldyck.github.io
PORTFOLIO_DIR=${PORTFOLIO_DIR:-$HOME/magichour/portfolio}
RESUME_DIR=${RESUME_DIR:-$HOME/Documents/resume}

# upload_if_changed RELEASE FILE: replaces the release's asset of the same name unless the hashes match
upload_if_changed() {
  local local_sha remote_sha
  local_sha=sha256:$(sha256sum "$2" | cut -d' ' -f1)
  remote_sha=$(gh api "repos/$REPO/releases" \
    --jq ".[] | select(.tag_name == \"$1\") | .assets[] | select(.name == \"$(basename "$2")\") | .digest")
  if [ "$local_sha" = "$remote_sha" ]; then
    echo "${1^} unchanged"
  else
    echo "Uploading ${1}"
    gh release upload "$1" "$2" --clobber -R "$REPO"
  fi
}

if [ -d "$PORTFOLIO_DIR" ]; then
  cd "$PORTFOLIO_DIR"
  if [ index.html -nt portfolio-appendix.pdf ]; then
    echo "index.html changed, regenerating portfolio-appendix.pdf"
    # the time budget lets the web font load before printing
    google-chrome --headless=new --no-pdf-header-footer --virtual-time-budget=5000 \
      --print-to-pdf=portfolio-appendix.pdf index.html 2>/dev/null
  fi

  zip=$(mktemp -d)/portfolio.zip
  # -X keeps the zip byte-identical when nothing changed, so its hash can be compared
  zip -qrX "$zip" index.html portfolio-appendix.pdf media -x 'media/*.json'
  upload_if_changed portfolio "$zip"
  cd - >/dev/null
else
  echo "No portfolio at $PORTFOLIO_DIR, deploying the current release"
fi

if [ -d "$RESUME_DIR" ]; then
  if [ "$RESUME_DIR/resume.tex" -nt "$RESUME_DIR/resume.pdf" ]; then
    echo "resume.tex changed, rebuilding"
    "$RESUME_DIR/build.sh"
  fi
  upload_if_changed resume "$RESUME_DIR/resume.pdf"
else
  echo "No resume at $RESUME_DIR, deploying the current release"
fi

if [ -n "$(git log origin/main..main --oneline 2>/dev/null)" ]; then
  echo "Note: main has unpushed commits; they won't be deployed until you push"
fi

gh workflow run pages.yml -R "$REPO" --ref main
sleep 5
gh run watch "$(gh run list -w pages.yml -R "$REPO" -L 1 --json databaseId --jq '.[0].databaseId')" \
  -R "$REPO" --exit-status > /dev/null
echo "Deployed: https://chukaze.dev  https://chukaze.dev/portfolio/  https://chukaze.dev/resume"
