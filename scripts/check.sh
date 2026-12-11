#!/usr/bin/env bash
# MaiPai front-door gate. This repo is static HTML with no code workspaces,
# so it runs only the pinned @maipai/standards core (secrets, PII, prose
# lint, licence, docs gate) and then checks the built home page for a real
# picture. Follows getmaipai/commons scripts/check.sh at the same pin.
set -euo pipefail
cd "$(dirname "$0")/.."

case "${1:-}" in
  ""|--docs|--pre) ;;
  *) echo "unknown option '$1'; use --docs, --pre or no flag (all three run the same standards core here)."; exit 2 ;;
esac

STANDARDS_REPO="${MAIPAI_STANDARDS_DIR:-../.github}"
STANDARDS_REPO="$(cd "$STANDARDS_REPO" && pwd)"
export MAIPAI_STANDARDS_DIR="$STANDARDS_REPO"
STD_TAG="std-v0.4.3"
if [ ! -x "$STANDARDS_REPO/standards/bin/ensure-tag.sh" ]; then
  echo "getmaipai/.github is missing at $STANDARDS_REPO or older than $STD_TAG (set MAIPAI_STANDARDS_DIR to a checkout that has standards/bin/ensure-tag.sh)"
  exit 1
fi
STANDARDS_DIR="$(bash "$STANDARDS_REPO/standards/bin/ensure-tag.sh" "$STD_TAG")"
if [ "$(cat "$STANDARDS_DIR/standards/VERSION")" != "${STD_TAG#std-v}" ]; then
  echo "@maipai/standards at $STANDARDS_DIR is $(cat "$STANDARDS_DIR/standards/VERSION"), but the tag is $STD_TAG"
  exit 1
fi

status=0
bash "$STANDARDS_DIR/standards/bin/check-core.sh" "$(pwd)" || status=1
echo "== standards: front-door picture"
bun "$STANDARDS_DIR/standards/bin/docs-gate.ts" "$(pwd)" --site-html index.html || status=1
exit "$status"
