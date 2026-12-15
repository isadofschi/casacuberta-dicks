#!/usr/bin/env bash
# Port fixes applied after bikm_vendor.sh regenerates whitehead-conjecture.
# Upstream is on Lean 4.36.0 / Mathlib fc4f59e; ours is newer. Idempotent.
# Each fix inserts a `-- VENDOR:` line after `module` in the file it touches.
set -euo pipefail
V=${1:-$(cd "$(dirname "$0")/.." && pwd)/casacuberta-dicks/vendor/whitehead-conjecture}
cd "$V"
mark() { grep -qF -- "-- VENDOR: $2" "$1" || { awk -v t="-- VENDOR: $2" '{print} !d && /^module$/ {print t; d=1}' "$1" > "$1.tmp" && mv "$1.tmp" "$1"; }; }

# Our lakefile: no Mathlib requirement of its own (it comes from the root project's TauCeti pin),
# and no Challenge/Solution/Audit default targets.
[ "${BIKM_KEEP_LAKEFILE:-0}" = 1 ] || cat > lakefile.toml <<'EOT'
name = "WhiteheadDirect"
version = "0.1.0"
allowNonModules = true
defaultTargets = ["WhiteheadDirect"]

[[lean_lib]]
name = "OAI"
globs = ["OAI.+"]

[[lean_lib]]
name = "IdentitySystem"
globs = ["IdentitySystem", "IdentitySystem.+"]

[[lean_lib]]
name = "CyclicTowers"

[[lean_lib]]
name = "WhiteheadDirect"
EOT

# --- Source fixes for Lean v4.37.0-rc1 / Mathlib 31ce06e (our pin) -------------------------------------

# `Matrix.rank` is no longer definitionally the finrank of the range of `mulVecLin`.
f=OAI/GroupTheory/Kervaire/FixedSpaces.lean
awk '
/^  change Module\.finrank ℂ \(LinearMap\.range \(\(Matrix\.reindex e e \(M-1\)\)\.mulVecLin\)\) =$/ {
  getline; print "  rw [← Matrix.finrank_range_mulVecLin, ← Matrix.finrank_range_mulVecLin] at hr"; next}
{print}' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
mark "$f" '`change … at hr` → `rw [← Matrix.finrank_range_mulVecLin] at hr` (`Matrix.rank` is not defeq any more).'
