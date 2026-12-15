/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE of cd-compact.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
/- Not part of upstream AxiomMath/CFSG: a compatibility shim written for cd-compact. -/
module

public import Mathlib.GroupTheory.Subgroup.Centralizer

/-! VENDOR shim: the statement of `Subgroup.mem_centralizer_singleton_iff` in Mathlib `0740637`
(AxiomMath/CFSG's pin). In our Mathlib the right-hand side is `Commute k g`; upstream proofs that
`simpa … using` an equation against it fail. `axiom_vendor_fixes.sh` redirects such files here. -/

public section

namespace CFSG.VendorCompat

theorem mem_centralizer_singleton_iff_eq {G : Type*} [Group G] {g k : G} :
    k ∈ Subgroup.centralizer ({g} : Set G) ↔ k * g = g * k :=
  Subgroup.mem_centralizer_singleton_iff

end CFSG.VendorCompat
