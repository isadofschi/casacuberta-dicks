/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE of cd-compact.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
/-
Compatibility shims for code vendored from AxiomMath/CFSG, written for cd-compact; not part of
upstream AxiomMath/CFSG.
Upstream targets Mathlib `0740637`; this project uses a newer Mathlib (see `lake-manifest.json`).
-/
module

public import Mathlib.Algebra.Group.Subgroup.Defs

public section

namespace CFSG.VendorCompat

/-- The old signature of `Subgroup.Normal.conj_mem` (explicit normality proof). In our Mathlib
`Subgroup.Normal` is a class and the field takes the instance implicitly. -/
theorem normal_conj_mem {G : Type*} [Group G] {H : Subgroup G} (hH : H.Normal) (n : G)
    (hn : n ∈ H) (g : G) : g * n * g⁻¹ ∈ H :=
  @Subgroup.Normal.conj_mem G _ H hH n hn g

end CFSG.VendorCompat
