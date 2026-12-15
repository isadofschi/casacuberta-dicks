/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/LargeAbelianizationFrobeniusIsometryCoherence.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
import CFSG.FeitThompson.Foundations.OrderDescentProperSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ChiefSectionsCentralNilpotent
public import CFSG.FeitThompson.Representations.AbelianizationLayerUniformCoherent
public import CFSG.FeitThompson.Representations.CentralLayerCoherenceExtension
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.DisjointConjugateFamiliesOrthogonalImages
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
import CFSG.FeitThompson.Representations.SolvableFrobeniusKernelInducedIndexDegree
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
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
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Finset

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open NormalInducedFamily
open scoped Pointwise

variable {L G : Type*} [Group L] [Fintype L] [Group G] [Fintype G] {H E : Subgroup L}

omit [Fintype L] [Group G] [Fintype G] in
theorem relIndex_le_relIndex_of_le [Finite L] {A B : Subgroup L} (hBA : B ≤ A) :
    A.relIndex H ≤ B.relIndex H :=
  Subgroup.relIndex_le_of_le_left hBA
    (Nat.pos_of_ne_zero (Subgroup.index_ne_zero_of_finite (H := B.subgroupOf H))).ne'

theorem isCoherent_of_isCoherent_restrictBaseline_self {S : Set (L → ℂ)}
    (τ : charSpanZero S →+ virtualChars G)
    (h : IsCoherent S (restrictBaseline (subset_refl S) τ)) : IsCoherent S τ := by
  refine IsCoherent.congr_baseline (fun f => ?_) h
  rw [restrictBaseline_apply]
  congr 1

private theorem isCoherent_kerLayerIndFam_bot_aux [H.Normal] [Group.IsNilpotent ↥H]
    (hodd : Odd (Nat.card L)) (hH : H ≠ ⊥)
    (hmul : (H : Set L) * (E : Set L) = Set.univ) (hinf : H ⊓ E = ⊥)
    (hC : ∀ u ∈ E, u ≠ 1 → H ⊓ Subgroup.centralizer {u} = ⊥)
    (τ : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H) →+ virtualChars G)
    (hτiso : ∀ f g : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H),
      cfInner (τ f : G → ℂ) (τ g : G → ℂ) = cfInner (f : L → ℂ) (g : L → ℂ))
    (hτ1 : ∀ f : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H), (τ f : G → ℂ) 1 = 0) :
    ∀ n : ℕ, ∀ A : Subgroup L, A.Normal → Nat.card A ≤ n → A ≤ ⁅H, H⁆ →
      4 * H.index ^ 2 + 1 < A.relIndex H →
      IsCoherent (kerLayerIndFam A H)
        (restrictBaseline (kerLayerIndFam_anti_left (K := H) (bot_le : (⊥ : Subgroup L) ≤ A)) τ) →
      IsCoherent (kerLayerIndFam (⊥ : Subgroup L) H) τ := by
  intro n
  induction n with
  | zero =>
    intro A _ hcard _ _ _
    exact absurd hcard (by simpa using Nat.card_pos.ne')
  | succ n ih =>
    intro A hAn hcard hAH' hidx hcoh
    have := hAn
    rcases eq_or_ne A ⊥ with rfl | hA
    ·
      exact isCoherent_of_isCoherent_restrictBaseline_self τ hcoh
    ·
      obtain ⟨B, hchief⟩ := exists_isChiefFactor A hA
      have := hchief.normal_den
      have hAH : A ≤ H := hAH'.trans (Subgroup.commutator_le_self H)
      have hHA : ⁅H, A⁆ ≤ B :=
        commutator_le_of_isChiefFactor_of_le ‹H.Normal› ‹Group.IsNilpotent ↥H› hchief hAH
      have hcohB : IsCoherent (kerLayerIndFam B H)
          (restrictBaseline (kerLayerIndFam_anti_left (K := H)
            (bot_le : (⊥ : Subgroup L) ≤ B)) τ) :=
        isCoherent_kerLayerIndFam_of_lt_relIndex (E := E) hodd hH hmul hinf hC hchief.lt.le hAH'
          hHA hidx τ hτiso hτ1 hcoh
      refine ih B hchief.normal_den ?_ (hchief.lt.le.trans hAH') ?_ hcohB
      ·
        have := natCard_lt_natCard_of_lt hchief.lt
        omega
      ·
        exact lt_of_lt_of_le hidx (relIndex_le_relIndex_of_le hchief.lt.le)

theorem isCoherent_kerLayerIndFam_bot_of_lt_relIndex_commutator [H.Normal]
    [Group.IsNilpotent ↥H] (hodd : Odd (Nat.card L)) (hH : H ≠ ⊥)
    (hmul : (H : Set L) * (E : Set L) = Set.univ) (hinf : H ⊓ E = ⊥)
    (hC : ∀ u ∈ E, u ≠ 1 → H ⊓ Subgroup.centralizer {u} = ⊥)
    (hidx : 4 * H.index ^ 2 + 1 < (⁅H, H⁆ : Subgroup L).relIndex H)
    (τ : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H) →+ virtualChars G)
    (hτiso : ∀ f g : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H),
      cfInner (τ f : G → ℂ) (τ g : G → ℂ) = cfInner (f : L → ℂ) (g : L → ℂ))
    (hτ1 : ∀ f : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H), (τ f : G → ℂ) 1 = 0) :
    IsCoherent (kerLayerIndFam (⊥ : Subgroup L) H) τ :=
  isCoherent_kerLayerIndFam_bot_aux (E := E) hodd hH hmul hinf hC τ hτiso hτ1
    (Nat.card (⁅H, H⁆ : Subgroup L)) ⁅H, H⁆ inferInstance le_rfl le_rfl hidx
    (isCoherent_kerLayerIndFam_commutator (E := E) hH hmul hinf hC τ hτiso hτ1)

theorem isCoherent_kerLayerIndFam_bot_of_lt_card_sq [H.Normal]
    [Group.IsNilpotent ↥H] (hodd : Odd (Nat.card L)) (hH : H ≠ ⊥)
    (hmul : (H : Set L) * (E : Set L) = Set.univ) (hinf : H ⊓ E = ⊥)
    (hC : ∀ u ∈ E, u ≠ 1 → H ⊓ Subgroup.centralizer {u} = ⊥)
    (hidx : 4 * Nat.card E ^ 2 + 1 < (⁅H, H⁆ : Subgroup L).relIndex H)
    (τ : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H) →+ virtualChars G)
    (hτiso : ∀ f g : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H),
      cfInner (τ f : G → ℂ) (τ g : G → ℂ) = cfInner (f : L → ℂ) (g : L → ℂ))
    (hτ1 : ∀ f : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H), (τ f : G → ℂ) 1 = 0) :
    IsCoherent (kerLayerIndFam (⊥ : Subgroup L) H) τ :=
  isCoherent_kerLayerIndFam_bot_of_lt_relIndex_commutator (E := E) hodd hH hmul hinf hC
    (by rwa [index_eq_card_of_isComplement'
      (isComplement'_of_mul_eq_univ_of_inf_eq_bot hmul hinf)]) τ hτiso hτ1

end CFSG.FeitThompson
