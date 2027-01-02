#!/usr/bin/env bash
# The Orange Paper lives in BTCDecoded/blvm-spec and is published on
# thebitcoincommons.org. This docs repo must not vendor any copy of it.
set -euo pipefail

ROOT="${1:-.}"
cd "$ROOT"

fail=0

if [[ -f .gitmodules ]] && grep -Eq 'path[[:space:]]*=[[:space:]]*modules/blvm-spec|url[[:space:]]*=[[:space:]]*.*blvm-spec' .gitmodules; then
  echo "::error::.gitmodules must not register a blvm-spec submodule"
  fail=1
fi

if git ls-files --error-unmatch modules/blvm-spec >/dev/null 2>&1 \
  || git ls-files | grep -Eq '^modules/blvm-spec(/|$)'; then
  echo "::error::modules/blvm-spec must not be tracked in blvm-docs"
  fail=1
fi

spec_files="$(git ls-files | grep -E '(^|/)(THE_ORANGE_PAPER|PROTOCOL|ARCHITECTURE|CONSENSUS_SPEC|TIERS|ORANGE_PAPER_FORMAT_GUIDE|SPEC_CORE_DELTA)\.md$' || true)"
if [[ -n "$spec_files" ]]; then
  echo "::error::spec markdown must not be committed in blvm-docs:"
  echo "$spec_files"
  fail=1
fi

if [[ "$fail" -ne 0 ]]; then
  exit 1
fi

echo "OK no Orange Paper copy in blvm-docs"
