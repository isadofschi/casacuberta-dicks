/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/OddOrder/DoubleNormNontrivialPoint.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.FeitThompson.Foundations.CoprimeActionFittingFaithful
import CFSG.FeitThompson.Foundations.CounterorderedPrimeParity
public import CFSG.FeitThompson.Foundations.FrobeniusNormPrimeDegree
import CFSG.FeitThompson.OddOrder.AffineFieldCentralizers
import CFSG.FeitThompson.OddOrder.CubicNormOnePoint
import CFSG.FeitThompson.OddOrder.LargeDegreeNumericalGap
import CFSG.FeitThompson.OddOrder.NormPointCharacterBound
public import CFSG.FeitThompson.OddOrder.ShiftedInversionIteration
import CFSG.FeitThompson.Representations.AbelianByAbelianFrobeniusCharacters
import CFSG.FeitThompson.Representations.CentralElementsSeparatedIrreducibles
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.TrivialDeterminantKernelAbelianOrder
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.ComputeDegree
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Order.CompletePartialOrder

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open Finset

variable {F : Type*} [Field F] {p q m : ℕ}

theorem exists_ne_one_mem_normOneShiftSet_of_config (hp : p.Prime) (hq : q.Prime)
    (hqp : q < p) (hFcard : Nat.card F = p ^ q) (hm : m = (p ^ q - 1) / (p - 1))
    (hcop : Nat.Coprime m (p - 1)) :
    ∃ a ∈ normOneShiftSet F m, a ≠ 1 := by
  obtain ⟨hp5, -, -, hqodd⟩ := odd_of_coprime_pow_sub_one_div_sub_one hp hq hqp (hm ▸ hcop)
  have hq3 := hq.two_le
  have hgeom : m = ∑ i ∈ range q, p ^ i := by rw [hm, Nat.geomSum_eq hp.two_le]
  rcases eq_or_ne q 3 with rfl | hq3'
  ·
    have hm3 : m = 1 + p + p ^ 2 := by rw [hgeom, sum_range_three_pow]
    subst hm3
    exact exists_ne_one_mem_normOneShiftSet hp hFcard
  ·
    have hq5 : 5 ≤ q := by
      rw [Nat.odd_iff] at hqodd
      omega
    have : Finite F := finite_of_natCard_eq_prime_pow hp hFcard
    have hbound := abs_natCard_mul_ncard_normOneShiftSet_sub_sq_le_of_config
      (F := F) hp hq hqp hFcard hm hcop
    have h1 : (1 : ℝ) < ((normOneShiftSet F m).ncard : ℝ) :=
      one_lt_of_abs_mul_sub_geomSum_sq_le hp5 hq5 rfl hgeom hbound
    have h1' : 1 < (normOneShiftSet F m).ncard := by exact_mod_cast h1
    exact (Set.one_lt_ncard_iff_nontrivial_and_finite.mp h1').1.exists_ne 1

theorem exists_ne_one_pow_eq_one_and_two_sub_pow_eq_one_of_config (hp : p.Prime) (hq : q.Prime)
    (hqp : q < p) (hFcard : Nat.card F = p ^ q) (hm : m = (p ^ q - 1) / (p - 1))
    (hcop : Nat.Coprime m (p - 1)) :
    ∃ a : F, a ≠ 1 ∧ a ^ m = 1 ∧ (2 - a) ^ m = 1 := by
  obtain ⟨a, ha, ha1⟩ := exists_ne_one_mem_normOneShiftSet_of_config hp hq hqp hFcard hm hcop
  obtain ⟨h, h'⟩ := mem_normOneShiftSet.mp ha
  exact ⟨a, ha1, h, h'⟩

theorem exists_ne_one_norm_bot_eq_one_of_config (hp : p.Prime) (hq : q.Prime)
    (hqp : q < p) (hFcard : Nat.card F = p ^ q) (hm : m = (p ^ q - 1) / (p - 1))
    (hcop : Nat.Coprime m (p - 1)) :
    haveI : Finite F := finite_of_natCard_eq_prime_pow hp hFcard
    ∃ a : F, a ≠ 1 ∧ Algebra.norm (⊥ : Subfield F) a = 1 ∧
      Algebra.norm (⊥ : Subfield F) (2 - a) = 1 := by
  have : Fact p.Prime := ⟨hp⟩
  have : Finite F := finite_of_natCard_eq_prime_pow hp hFcard
  have : CharP F p := charP_of_natCard_eq_prime_pow hp hFcard
  have hgeom : m = ∑ i ∈ range q, p ^ i := by rw [hm, Nat.geomSum_eq hp.two_le]
  obtain ⟨a, ha1, ha, ha'⟩ :=
    exists_ne_one_pow_eq_one_and_two_sub_pow_eq_one_of_config hp hq hqp hFcard hm hcop
  refine ⟨a, ha1, ?_, ?_⟩ <;> refine Subtype.ext ?_ <;>
    rw [coe_norm_bot_eq_pow_sum p F hFcard, ← hgeom] <;> simpa using ‹_›

end

end CFSG.FeitThompson
