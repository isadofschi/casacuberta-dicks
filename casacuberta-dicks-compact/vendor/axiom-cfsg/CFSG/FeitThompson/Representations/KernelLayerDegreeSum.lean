/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/KernelLayerDegreeSum.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.KernelFilteredIrreducibleCharacters
public import CFSG.FeitThompson.Representations.QuotientIrreducibleCharsDegreeSum
import CFSG.FeitThompson.Representations.RegularRepresentationContainsIrreducibles
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Nat.Totient
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Rank
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {K : Type*} [Group K]

theorem irrKer_eq_diff (H M : Subgroup K) :
    irrKer ℂ H M = irrTrivialOn M \ irrTrivialOn H := by
  ext χ
  simp only [mem_irrKer_iff_values, Set.mem_sdiff, mem_irrTrivialOn, ← Irr_eq_irrChar, not_and]
  constructor
  · rintro ⟨h1, h2, x, hx, hne⟩
    exact ⟨⟨h1, h2⟩, fun _ h => hne (h x hx)⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩
    refine ⟨h1, h2, ?_⟩
    by_contra hc
    push Not at hc
    exact h3 h1 hc

theorem finite_irrKer [Finite K] (H M : Subgroup K) : (irrKer ℂ H M).Finite := by
  rw [irrKer_eq_diff]
  exact (finite_irrTrivialOn (N := M)).subset Set.sdiff_subset

noncomputable def irrKerFinset [Finite K] (H M : Subgroup K) : Finset (K → ℂ) :=
  (finite_irrKer H M).toFinset

@[simp]
theorem mem_irrKerFinset [Finite K] {H M : Subgroup K} {χ : K → ℂ} :
    χ ∈ irrKerFinset H M ↔ χ ∈ irrKer ℂ H M :=
  Set.Finite.mem_toFinset _

theorem irrKerFinset_eq_sdiff [Finite K] [DecidableEq (K → ℂ)] (H M : Subgroup K) :
    irrKerFinset H M = irrTrivialOnFinset M \ irrTrivialOnFinset H := by
  ext χ
  simp [irrKer_eq_diff]

theorem irrTrivialOnFinset_subset_of_le [Finite K] {H M : Subgroup K} (hMH : M ≤ H) :
    irrTrivialOnFinset H ⊆ irrTrivialOnFinset (G := K) M := by
  intro χ hχ
  rw [mem_irrTrivialOnFinset, mem_irrTrivialOn] at hχ ⊢
  exact ⟨hχ.1, fun n hn => hχ.2 n (hMH hn)⟩

theorem sum_sq_degree_irrKer_eq_sub [Finite K] {H M : Subgroup K} [M.Normal] [H.Normal]
    (hMH : M ≤ H) :
    ∑ χ ∈ irrKerFinset H M, χ 1 ^ 2 = (M.index : ℂ) - (H.index : ℂ) := by
  classical
  rw [irrKerFinset_eq_sdiff, Finset.sum_sdiff_eq_sub (irrTrivialOnFinset_subset_of_le hMH),
    sum_sq_degree_irrTrivialOn_eq_index, sum_sq_degree_irrTrivialOn_eq_index]

theorem sum_sq_degree_irrKer [Finite K] {H M : Subgroup K} [M.Normal] [H.Normal] (hMH : M ≤ H) :
    ∑ χ ∈ irrKerFinset H M, χ 1 ^ 2 = (H.index : ℂ) * ((M.relIndex H : ℂ) - 1) := by
  rw [sum_sq_degree_irrKer_eq_sub hMH, ← Subgroup.relIndex_mul_index hMH]
  push_cast
  ring

theorem irrKerFinset_self [Finite K] (H : Subgroup K) : irrKerFinset H H = ∅ := by
  ext χ
  simp [irrKer_eq_empty_of_le (le_refl H)]

end CFSG.FeitThompson
