#!/usr/bin/env bash
# Regenerate casacuberta-dicks/vendor/whitehead-conjecture from upstream (Bartholdi–Ionin–Kuzminskiy–Mikhailov,
# "On the Whitehead asphericity conjecture", arXiv:2612.22493; Apache-2.0).
#   bash scripts/bikm_vendor.sh [CLONE_DIR]
# Always regenerate; never hand-edit the vendor tree. Port fixes go in scripts/bikm_vendor_fixes.sh,
# which this script calls last. Module names are kept (WhiteheadDirect.*, CyclicTowers.*,
# IdentitySystem.*, OAI.*) so that files diff cleanly against upstream.
set -euo pipefail
URL=https://github.com/madoka-wizard/whitehead-conjecture.git
REV=16729266c77cd8480919bcfce69f2f8c32a479bd
ROOT=$(cd "$(dirname "$0")/.." && pwd)
V="$ROOT/casacuberta-dicks/vendor/whitehead-conjecture"
TMP=${1:-$(mktemp -d)}
if [ ! -d "$TMP/.git" ]; then git clone -q "$URL" "$TMP"; fi
git -C "$TMP" checkout -q "$REV"
rm -rf "$V"; mkdir -p "$V"
( cd "$TMP" && git archive "$REV" -- \
    WhiteheadDirect WhiteheadDirect.lean CyclicTowers CyclicTowers.lean IdentitySystem IdentitySystem.lean \
    OAI Challenge.lean Solution.lean Audit.lean docs LICENSE NOTICE README.md formalization.yaml \
    lakefile.toml lean-toolchain lake-manifest.json ) | tar -x -C "$V"
mv "$V/lakefile.toml" "$V/lakefile.upstream.toml"
mv "$V/lean-toolchain" "$V/lean-toolchain.upstream"
mv "$V/lake-manifest.json" "$V/lake-manifest.upstream.json"
cat > "$V/UPSTREAM.md" <<EOT
# Vendored: madoka-wizard/whitehead-conjecture

- URL: $URL
- Commit: $REV (2026-12-15)
- Licence: Apache-2.0 (LICENSE, NOTICE kept)
- Upstream pins: Lean 4.36.0, Mathlib fc4f59e (kept as \`*.upstream*\` for reference)
- Not vendored: paper/, scripts/, .github/, Gemfile*, comparator.json
- Regenerate with \`../../../scripts/bikm_vendor.sh\`; port fixes are in \`bikm_vendor_fixes.sh\` there.
  Do not edit files here by hand.
EOT
bash "$ROOT/scripts/bikm_vendor_fixes.sh" "$V"
