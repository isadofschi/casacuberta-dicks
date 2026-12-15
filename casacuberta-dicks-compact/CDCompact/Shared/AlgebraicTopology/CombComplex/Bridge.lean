/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Hurewicz
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge

/-!
# The topological bridge

* `euler_cw`: a finite acyclic CW complex of dimension `≤ 2` has `#0-cells - #1-cells + #2-cells =
  1`, by `exact_cd_iff` and rank–nullity.
* The bridge itself: a finite admissible 2-dimensional acyclic `G`-CW complex `X` has a
  combinatorial model `M` with an equivariant vertex map, the same numbers of cells, connected
  graph, and a **surjection** `π₁(X) → π₁(M)`; it is proved in
  `Model/CombModelProof.lean` (`Bridge.combModel`). The form for complexes of any cardinality
  (cell bijections, `M` acyclic) is `Bridge.combModelGen` in `Model/ModelH2.lean`.

Its consequences (`model_of_combModel`, `CombRepThm`, `hasNontrivialUnitaryRep_of_comb`) are in
`CD/Reduction/CombBridge.lean`.
-/

open CategoryTheory Finsupp Set MulAction Topology Topology.RelCWComplex

namespace CDCompact.Comb

open CombComplex

/-- **Euler characteristic of a finite acyclic CW complex of dimension `≤ 2`.** -/
theorem euler_cw {X : Type} [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
    [RelCWComplex.Finite C] (hdim : DimLE C 2) (hac : IsAcyclic C) :
    (Nat.card (cell C 0) : ℤ) - Nat.card (cell C 1) + Nat.card (cell C 2) = 1 := by
  have hex := (Smith.exact_cd_iff (Y := C) ℤ).mpr hac
  have hfin : ∀ n, Finite (Smith.cS C n) := fun n => by
    match n with
    | 0 => exact inferInstanceAs (Finite PEmpty)
    | 1 => exact inferInstanceAs (Finite PUnit)
    | n + 2 => exact RelCWComplex.FiniteType.finite_cell n
  have h3 : IsEmpty (Smith.cS C 5) := hdim 3 (by norm_num)
  have h := Smith.euler_eq_zero (A := Smith.cS C) (Smith.cd C ℤ) (Smith.cd_cd ℤ) hex
    (inferInstanceAs (IsEmpty PEmpty)) h3
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h
  have h0 : Nat.card (Smith.cS C 0) = 0 := Nat.card_of_isEmpty (α := PEmpty)
  have h1 : Nat.card (Smith.cS C 1) = 1 := Nat.card_unique (α := PUnit)
  have h5 : Nat.card (Smith.cS C 5) = 0 := @Nat.card_of_isEmpty _ h3
  have e2 : Nat.card (Smith.cS C 2) = Nat.card (cell C 0) := rfl
  have e3 : Nat.card (Smith.cS C 3) = Nat.card (cell C 1) := rfl
  have e4 : Nat.card (Smith.cS C 4) = Nat.card (cell C 2) := rfl
  rw [h0, h1, h5, e2, e3, e4] at h
  push_cast at h
  linarith

end CDCompact.Comb
