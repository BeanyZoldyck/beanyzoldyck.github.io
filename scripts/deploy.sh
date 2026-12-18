#!/usr/bin/env bash
# Deploys chukaze.dev through .github/workflows/pages.yml.
#
#   scripts/deploy.sh             upload the portfolio and resume if they changed, then deploy
#   scripts/deploy.sh portfolio   only check the portfolio
#   scripts/deploy.sh resume      only check the resume
#   scripts/deploy.sh site        upload nothing, just redeploy (site changes deploy from pushed main)
#
# Every deploy publishes the whole site; the options only pick which uploads are checked.
set -euo pipefail

REPO=BeanyZoldyck/beanyzoldyck.github.io
PORTFOLIO_DIR=${PORTFOLIO_DIR:-$HOME/magichour/portfolio}
RESUME_DIR=${RESUME_DIR:-$HOME/Documents/resume}

portfolio=false resume=false
for target in "${@:-all}"; do
  case $target in
    all) portfolio=true resume=true ;;
    portfolio) portfolio=true ;;
    resume) resume=true ;;
    site) ;;
    *) echo "Unknown target '$target' (use portfolio, resume, site or all)" >&2; exit 1 ;;
  esac
done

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

if $portfolio; then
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
fi

if $resume; then
  if [ -d "$RESUME_DIR" ]; then
    if [ "$RESUME_DIR/resume.tex" -nt "$RESUME_DIR/resume.pdf" ]; then
      echo "resume.tex changed, rebuilding"
      "$RESUME_DIR/build.sh"
    fi
    upload_if_changed resume "$RESUME_DIR/resume.pdf"
  else
    echo "No resume at $RESUME_DIR, deploying the current release"
  fi
fi

if [ -n "$(git log origin/main..main --oneline 2>/dev/null)" ]; then
  echo "Note: main has unpushed commits; they won't be deployed until you push"
fi

latest_run() {
  gh run list -w pages.yml -R "$REPO" -L 1 --json databaseId --jq '.[0].databaseId // 0'
}

# gh doesn't return the new run's id, so wait for a run newer than the last one
before=$(latest_run)
gh workflow run pages.yml -R "$REPO" --ref main
echo "Deploying..."
run=$before
for _ in $(seq 30); do
  sleep 2
  run=$(latest_run)
  [ "$run" != "$before" ] && break
done
if [ "$run" = "$before" ]; then
  echo "The workflow run didn't start; check https://github.com/$REPO/actions" >&2
  exit 1
fi

# deploy-pages sometimes can't find the artifact it was just given; a rerun fixes it
if ! gh run watch "$run" -R "$REPO" --exit-status >/dev/null; then
  echo "Run failed, retrying once: https://github.com/$REPO/actions/runs/$run"
  gh run rerun "$run" --failed -R "$REPO"
  sleep 5
  gh run watch "$run" -R "$REPO" --exit-status >/dev/null || {
    echo "Deploy failed: https://github.com/$REPO/actions/runs/$run" >&2
    exit 1
  }
fi
echo "Deployed: https://chukaze.dev  https://chukaze.dev/portfolio/  https://chukaze.dev/resume"
