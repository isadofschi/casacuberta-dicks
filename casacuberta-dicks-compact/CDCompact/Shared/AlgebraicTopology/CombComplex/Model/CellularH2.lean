/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge

/-!
# injectivity of the cellular `∂₂` on subcomplexes

For an acyclic `2`-dimensional CW complex `C`, the cellular boundary `2`-cells → `1`-cells
(`Smith.cd C ℤ 3`, shifted indexing: `cd Y k (n + 2)` is the boundary of the `(n+1)`-cells)
is injective, and so is its restriction to every (not necessarily invariant) subcomplex `E`.
-/

open Set Topology Topology.RelCWComplex Finsupp CDCompact

namespace CDCompact.Bridge

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- `cd C ℤ 3` is the boundary of the 2-cells; it is injective on an acyclic 2-dimensional
complex. -/
theorem cellular_d2_injective {C : Set X} [CWComplex C] (hac : IsAcyclic C) (hdim : DimLE C 2) :
    Function.Injective (Smith.cd C ℤ 3) := by
  have hex := (Smith.exact_cd_iff (Y := C) ℤ).mpr hac 3
  have h3 : IsEmpty (cell C 3) := hdim 3 (by omega)
  rw [injective_iff_map_eq_zero]
  intro z hz
  obtain ⟨w, -, hw⟩ := hex z Submodule.mem_top hz
  have : w = 0 := by
    ext i
    exact h3.elim i
  rw [← hw, this, map_zero]

/-- The cellular boundary `2`-cells → `1`-cells restricted to a subcomplex is injective. -/
theorem cellular_d2_injective_sub {C : Set X} [CWComplex C] (hac : IsAcyclic C)
    (hdim : DimLE C 2) (E : CWComplex.Subcomplex C) :
    Function.Injective (Smith.cd (E : Set X) ℤ 3) := by
  have hinj := cellular_d2_injective hac hdim
  have key : ∀ f : cell (E : Set X) 2 →₀ ℤ,
      Smith.cd C ℤ 3 (mapDomain Subtype.val f) =
        mapDomain Subtype.val (Smith.cd (E : Set X) ℤ 3 f) := by
    intro f
    induction f using Finsupp.induction_linear with
    | zero => simp
    | add f g hf hg => simp only [mapDomain_add, map_add, hf, hg]
    | single j a =>
      simp only [mapDomain_single]
      change linearCombination ℤ (TauCeti.cellularBoundaryColumn C ℤ 1) _ =
        mapDomain _ (linearCombination ℤ (TauCeti.cellularBoundaryColumn (E : Set X) ℤ 1) _)
      simp only [linearCombination_single, map_smul, mapDomain_smul]
      rw [Smith.cellularBoundaryColumn_subcomplex ℤ E 1 j]
      rfl
  intro f g hfg
  have : mapDomain Subtype.val (Smith.cd (E : Set X) ℤ 3 f) =
      mapDomain Subtype.val (Smith.cd (E : Set X) ℤ 3 g) := by
    rw [hfg]
  rw [← key, ← key] at this
  exact mapDomain_injective Subtype.val_injective (hinj this)

end CDCompact.Bridge
