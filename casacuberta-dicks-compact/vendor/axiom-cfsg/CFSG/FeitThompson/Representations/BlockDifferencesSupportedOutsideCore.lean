/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/BlockDifferencesSupportedOutsideCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.DegreeZeroVirtualCharactersNormTwo
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
public import CFSG.FeitThompson.Representations.FrobeniusTypeLocalBlockData
public import CFSG.FeitThompson.Representations.NormalInducedBlockPartition
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.SignedPairInducedBlockSpans
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open scoped ComplexOrder

variable {L : Type*} [Group L]

def coreCentralizerSupportOutsideCore (H : Subgroup L) : Set L :=
  coreCentralizerSupport H \ ((H : Set L) \ {1})

theorem mem_coreCentralizerSupportOutsideCore {H : Subgroup L} {x : L} :
    x ∈ coreCentralizerSupportOutsideCore H ↔
      x ∈ coreCentralizerSupport H ∧ x ∉ (H : Set L) \ {1} := Iff.rfl

theorem coreCentralizerSupportOutsideCore_subset (H : Subgroup L) :
    coreCentralizerSupportOutsideCore H ⊆ coreCentralizerSupport H := Set.sdiff_subset

theorem mem_coreCentralizerSupportOutsideCore_iff {H : Subgroup L} {x : L} :
    x ∈ coreCentralizerSupportOutsideCore H ↔ x ∈ coreCentralizerSupport H ∧ x ∉ H :=
  ⟨fun hx => ⟨hx.1, fun hxH => hx.2 ⟨hxH, (mem_coreCentralizerSupport.1 hx.1).1⟩⟩,
    fun hx => ⟨hx.1, fun h => hx.2 h.1⟩⟩

theorem coreCentralizerSupportOutsideCore_eq_diff (H : Subgroup L) :
    coreCentralizerSupportOutsideCore H = coreCentralizerSupport H \ (H : Set L) := by
  ext x; simpa using mem_coreCentralizerSupportOutsideCore_iff

theorem one_notMem_coreCentralizerSupportOutsideCore (H : Subgroup L) :
    (1 : L) ∉ coreCentralizerSupportOutsideCore H := fun h =>
  (mem_coreCentralizerSupport.1 h.1).1 rfl

theorem coreCentralizerSupportOutsideCore_bot :
    coreCentralizerSupportOutsideCore (⊥ : Subgroup L) = ∅ := by
  rw [coreCentralizerSupportOutsideCore, coreCentralizerSupport_bot, Set.empty_sdiff]

variable {H U U₁ : Subgroup L} [H.Normal] [Fintype L]

theorem support_sub_subset_coreCentralizerSupportOutsideCore
    (hD : IsFrobeniusTypeLocalData H U U₁) {θ : L → ℂ}
    (hθ : θ ∈ indFam H (nonprincipalIrr H))
    {χ ψ : L → ℂ} (hχ : χ ∈ irrConstituents θ) (hψ : ψ ∈ irrConstituents θ) :
    Function.support (χ - ψ) ⊆ coreCentralizerSupportOutsideCore H := by
  obtain ⟨lam, hlam, rfl⟩ := (mem_indFam H).1 hθ
  refine Function.support_subset_iff'.2 fun x hx => ?_
  rw [Pi.sub_apply, sub_eq_zero]
  rw [mem_coreCentralizerSupportOutsideCore_iff] at hx
  push Not at hx
  by_cases hxA : x ∈ coreCentralizerSupport H
  ·
    have := congrFun (resClassFun_eq_of_mem_irrConstituents hD hlam hχ hψ) ⟨x, hx hxA⟩
    rwa [resClassFun_apply, resClassFun_apply] at this
  · by_cases hx1 : x = 1
    ·
      subst hx1
      rw [apply_one_of_mem_irrConstituents hD hlam hχ,
        apply_one_of_mem_irrConstituents hD hlam hψ]
    ·
      have hxn : x ∉ insert (1 : L) (coreCentralizerSupport H) := by
        simp only [Set.mem_insert_iff]
        exact fun h => h.elim hx1 fun h => hxA h
      rw [eq_zero_of_notMem_insert_one_coreCentralizerSupport
          (irrConstituents_subset_irrDetect H hθ hχ) hxn,
        eq_zero_of_notMem_insert_one_coreCentralizerSupport
          (irrConstituents_subset_irrDetect H hθ hψ) hxn]

theorem sub_apply_one_eq_zero_of_mem_irrConstituents
    (hD : IsFrobeniusTypeLocalData H U U₁) {θ : L → ℂ}
    (hθ : θ ∈ indFam H (nonprincipalIrr H))
    {χ ψ : L → ℂ} (hχ : χ ∈ irrConstituents θ) (hψ : ψ ∈ irrConstituents θ) :
    (χ - ψ) 1 = 0 := by
  obtain ⟨lam, hlam, rfl⟩ := (mem_indFam H).1 hθ
  rw [Pi.sub_apply, apply_one_of_mem_irrConstituents hD hlam hχ,
    apply_one_of_mem_irrConstituents hD hlam hψ, sub_self]

theorem cfInner_sub_self_eq_two_of_mem_irrConstituents {θ χ ψ : L → ℂ}
    (hχ : χ ∈ irrConstituents θ) (hψ : ψ ∈ irrConstituents θ) (hne : χ ≠ ψ) :
    cfInner (χ - ψ) (χ - ψ) = 2 :=
  cfInner_self_sub_of_mem_Irr (mem_irrConstituents.1 hχ).1 (mem_irrConstituents.1 hψ).1 hne

theorem coreCentralizerSupportOutsideCore_nonempty (hD : IsFrobeniusTypeLocalData H U U₁)
    {θ : L → ℂ} (hθ : θ ∈ indFam H (nonprincipalIrr H))
    {χ ψ : L → ℂ} (hχ : χ ∈ irrConstituents θ) (hψ : ψ ∈ irrConstituents θ) (hne : χ ≠ ψ) :
    (coreCentralizerSupportOutsideCore H).Nonempty := by
  rcases Set.eq_empty_or_nonempty (coreCentralizerSupportOutsideCore H) with hemp | h
  · have hz : χ - ψ = 0 := by
      have hs := support_sub_subset_coreCentralizerSupportOutsideCore hD hθ hχ hψ
      rw [hemp, Set.subset_empty_iff, Function.support_eq_empty_iff] at hs
      exact hs
    have h2 := cfInner_sub_self_eq_two_of_mem_irrConstituents hχ hψ hne
    rw [hz, cfInner_zero_left] at h2
    exact absurd h2 (by norm_num)
  · exact h

theorem isFrobeniusTypeLocalData_sub_irrConstituents_facts
    (hD : IsFrobeniusTypeLocalData H U U₁) {θ : L → ℂ}
    (hθ : θ ∈ indFam H (nonprincipalIrr H))
    {χ ψ : L → ℂ} (hχ : χ ∈ irrConstituents θ) (hψ : ψ ∈ irrConstituents θ) :
    Function.support (χ - ψ) ⊆ coreCentralizerSupportOutsideCore H ∧ (χ - ψ) 1 = 0 ∧
      (χ ≠ ψ → cfInner (χ - ψ) (χ - ψ) = 2 ∧
        (coreCentralizerSupportOutsideCore H).Nonempty) :=
  ⟨support_sub_subset_coreCentralizerSupportOutsideCore hD hθ hχ hψ,
    sub_apply_one_eq_zero_of_mem_irrConstituents hD hθ hχ hψ,
    fun hne => ⟨cfInner_sub_self_eq_two_of_mem_irrConstituents hχ hψ hne,
      coreCentralizerSupportOutsideCore_nonempty hD hθ hχ hψ hne⟩⟩

end

end CFSG.FeitThompson
