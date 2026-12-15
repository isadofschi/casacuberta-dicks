/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops
import TauCeti.Data.Finsupp.MapDomain

/-!
# Restricting a complex of free ℤ-modules to a subfamily of cells

For a complex `d n : ℤ[A (n + 1)] → ℤ[A n]` and a family `P n ⊆ A n`:
* `dRes d P`: the differential restricted to the cells of `P` (on `ℤ[P n]`);
* `dRes_comm`: if `d` preserves chains supported on `P`, then `dRes` commutes with the inclusion.
-/

open Set Finsupp

namespace CDCompact.ChainComplex

section Supported

variable {A : ℕ → Type} (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)) (P : ∀ n, Set (A n))

/-- The differential restricted to the cells of `P`. -/
noncomputable def dRes (n : ℕ) : (↥(P (n + 1)) →₀ ℤ) →ₗ[ℤ] (↥(P n) →₀ ℤ) :=
  Finsupp.lsubtypeDomain (P n) ∘ₗ d n ∘ₗ Finsupp.lmapDomain ℤ ℤ Subtype.val

variable {d P}
variable (hP : ∀ n (x : A (n + 1) →₀ ℤ), x ∈ supported ℤ ℤ (P (n + 1)) →
  d n x ∈ supported ℤ ℤ (P n))

include hP in
lemma dRes_comm (n : ℕ) (x : ↥(P (n + 1)) →₀ ℤ) :
    d n (mapDomain Subtype.val x) = mapDomain Subtype.val (dRes d P n x) := by
  have hx : mapDomain Subtype.val x ∈ supported ℤ ℤ (P (n + 1)) := by
    have := Comb.mapDomain_mem_image (Subtype.val : ↥(P (n + 1)) → A (n + 1))
      (P := univ) (z := x) (by rw [supported_univ]; exact Submodule.mem_top)
    exact supported_mono (by rintro _ ⟨a, -, rfl⟩; exact a.2) this
  exact (mapDomain_subtypeDomain_subtype ((mem_supported ℤ _).mp (hP n _ hx))).symm

end Supported

end CDCompact.ChainComplex
