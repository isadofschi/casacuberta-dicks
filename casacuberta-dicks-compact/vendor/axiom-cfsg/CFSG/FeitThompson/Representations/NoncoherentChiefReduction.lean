/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/NoncoherentChiefReduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
import CFSG.FeitThompson.Local.FixedFreeComplementNilpotentSections
import CFSG.FeitThompson.Local.NilpotentFrobeniusAbelianizationPrimePower
import CFSG.FeitThompson.Local.SmallAbelianizationChiefFactor
import CFSG.FeitThompson.Local.SmallFrobeniusCyclicKernel
import CFSG.FeitThompson.Representations.AbelianNormalDetectingRestrictionSplit
import CFSG.FeitThompson.Representations.AbelianizationLayerUniformCoherent
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.EqualDegreeFamilyCoherence
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.LargeAbelianizationFrobeniusIsometryCoherence
public import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
import CFSG.FeitThompson.Representations.SolvableFrobeniusKernelInducedIndexDegree
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.ZMod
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
public import Mathlib.Tactic.Abel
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

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent
open scoped Pointwise

variable {L G : Type*} [Group L] [Fintype L] [Group G] [Fintype G] {H E : Subgroup L}

section Main

variable [H.Normal] [Group.IsNilpotent ↥H]
  (hodd : Odd (Nat.card L)) (hH : H ≠ ⊥)
  (hmul : (H : Set L) * (E : Set L) = Set.univ) (hinf : H ⊓ E = ⊥)
  (hC : ∀ u ∈ E, u ≠ 1 → H ⊓ Subgroup.centralizer {u} = ⊥)
  (τ : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H) →+ virtualChars G)
  (hτiso : ∀ f g : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H),
    cfInner (τ f : G → ℂ) (τ g : G → ℂ) = cfInner (f : L → ℂ) (g : L → ℂ))
  (hτ1 : ∀ f : charSpanZero (kerLayerIndFam (⊥ : Subgroup L) H), (τ f : G → ℂ) 1 = 0)
  (hnc : ¬ IsCoherent (kerLayerIndFam (⊥ : Subgroup L) H) τ)

include hodd hH hmul hinf hC hτiso hτ1 hnc

theorem relIndex_commutator_self_le_of_not_isCoherent :
    (⁅H, H⁆ : Subgroup L).relIndex H ≤ 4 * Nat.card ↥E ^ 2 + 1 :=
  le_of_not_gt fun hlt => hnc
    (isCoherent_kerLayerIndFam_bot_of_lt_card_sq (E := E) hodd hH hmul hinf hC hlt τ hτiso hτ1)

theorem relIndex_commutator_self_le_index_sq_of_not_isCoherent :
    (⁅H, H⁆ : Subgroup L).relIndex H ≤ 4 * H.index ^ 2 + 1 := by
  rw [index_eq_natCard_of_isComplement'
    (isComplement'_of_mul_eq_univ_of_inf_eq_bot hmul hinf)]
  exact relIndex_commutator_self_le_of_not_isCoherent hodd hH hmul hinf hC τ hτiso hτ1 hnc

omit hodd [Group.IsNilpotent ↥H] in
theorem not_isMulCommutative_of_not_isCoherent : ¬ IsMulCommutative ↥H := fun hab => by
  have := hab
  refine hnc (isCoherent_of_forall_apply_one_eq (d := (Nat.card ↥E : ℂ))
    finite_kerLayerIndFam
    (kerLayerIndFam_subset_Irr_of_frobenius (E := E) ⊥ hH hmul hinf hC) ?_ τ hτiso hτ1)
  intro χ hχ
  obtain ⟨θ, hθ, rfl⟩ := mem_kerLayerIndFam.1 hχ
  obtain ⟨hθIrr, -, -⟩ := mem_kerLayerIrr.1 hθ
  exact indClassFun_one_eq_card (isComplement'_of_mul_eq_univ_of_inf_eq_bot hmul hinf)
    (Irr.apply_one_eq_one_of_isMulCommutative hθIrr)

theorem nontrivial_quotientFactor_commutator_self_of_not_isCoherent :
    Nontrivial ↥(quotientFactor H ⁅H, H⁆) :=
  nontrivial_quotientFactor_commutator_self (E := E) hodd hH hC
    (relIndex_commutator_self_le_of_not_isCoherent hodd hH hmul hinf hC τ hτiso hτ1 hnc)

theorem eq_bot_of_normal_lt_quotientFactor_commutator_self_of_not_isCoherent
    (K : Subgroup (L ⧸ ⁅H, H⁆)) (hK : K.Normal) (hKlt : K < quotientFactor H ⁅H, H⁆) : K = ⊥ :=
  eq_bot_of_normal_lt_quotientFactor_commutator_self (E := E) hodd hH hC
    (relIndex_commutator_self_le_of_not_isCoherent hodd hH hmul hinf hC τ hτiso hτ1 hnc) K hK hKlt

theorem exists_prime_pow_natCard_not_dvd_sub_one_of_not_isCoherent :
    ∃ p a d : ℕ, p.Prime ∧ 1 ≤ a ∧ 1 ≤ d ∧ Nat.card ↥H = p ^ a ∧
      Nonempty (↥(quotientFactor H ⁅H, H⁆) ≃* Multiplicative (Fin d → ZMod p)) ∧
      ¬ Nat.card ↥E ∣ p - 1 := by
  have hbd := relIndex_commutator_self_le_of_not_isCoherent hodd hH hmul hinf hC τ hτiso hτ1 hnc
  obtain ⟨p, a, d, hp, ha, hd, hcard, he⟩ :=
    exists_prime_pow_natCard_nonempty_mulEquiv_quotientFactor_commutator_self
      (E := E) hodd hH hC hbd
  refine ⟨p, a, d, hp, ha, hd, hcard, he, fun hdvd => ?_⟩
  have hpH : p ∣ Nat.card ↥H := hcard ▸ dvd_pow_self p (by omega)
  have : IsCyclic ↥H :=
    isCyclic_of_relIndex_commutator_self_le_of_prime_dvd (E := E) hodd hH hC hp hpH hbd hdvd
  exact not_isMulCommutative_of_not_isCoherent hH hmul hinf hC τ hτiso hτ1 hnc
    IsCyclic.isMulCommutative

theorem obstruction_of_not_isCoherent_kerLayerIndFam :
    (Nontrivial ↥(quotientFactor H ⁅H, H⁆) ∧
      ∀ K : Subgroup (L ⧸ ⁅H, H⁆), K.Normal → K < quotientFactor H ⁅H, H⁆ → K = ⊥) ∧
    (⁅H, H⁆ : Subgroup L).relIndex H ≤ 4 * Nat.card ↥E ^ 2 + 1 ∧
    ¬ IsMulCommutative ↥H ∧
    ∃ p a d : ℕ, p.Prime ∧ 1 ≤ a ∧ 1 ≤ d ∧ Nat.card ↥H = p ^ a ∧
      Nonempty (↥(quotientFactor H ⁅H, H⁆) ≃* Multiplicative (Fin d → ZMod p)) ∧
      ¬ Nat.card ↥E ∣ p - 1 :=
  ⟨⟨nontrivial_quotientFactor_commutator_self_of_not_isCoherent
      (E := E) hodd hH hmul hinf hC τ hτiso hτ1 hnc,
    eq_bot_of_normal_lt_quotientFactor_commutator_self_of_not_isCoherent
      (E := E) hodd hH hmul hinf hC τ hτiso hτ1 hnc⟩,
   relIndex_commutator_self_le_of_not_isCoherent hodd hH hmul hinf hC τ hτiso hτ1 hnc,
   not_isMulCommutative_of_not_isCoherent hH hmul hinf hC τ hτiso hτ1 hnc,
   exists_prime_pow_natCard_not_dvd_sub_one_of_not_isCoherent
     hodd hH hmul hinf hC τ hτiso hτ1 hnc⟩

end Main

end CFSG.FeitThompson

end
