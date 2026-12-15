/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TypePFieldInnerComplementOrder.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
import CFSG.FeitThompson.Foundations.GeomSumDivisorsCongruentOne
import CFSG.FeitThompson.Foundations.KernelRatioCoefficientLowerBounds
import CFSG.FeitThompson.Foundations.NormOneIndexBoundTwoQ
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.PCoreLinearAlternativePConfiguration
import CFSG.FeitThompson.Local.TypePInnerActionFaithful
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.GeometricSumCongruences
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.MobiusNormIteration
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
import CFSG.FeitThompson.OddOrder.ScalarFreePlaneGroupOrderDividesPPlusOne
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.TypePNoFittingInducedWitness
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

theorem odd_geomSum {p q : ℕ} (hop : Odd p) (hoq : Odd q) :
    Odd (∑ i ∈ Finset.range q, p ^ i) := by
  rw [Nat.odd_iff, Finset.sum_nat_mod]
  have h : ∀ i ∈ Finset.range q, p ^ i % 2 = 1 := fun i _ => Nat.odd_iff.1 hop.pow
  rw [Finset.sum_congr rfl h]
  simp [Nat.odd_iff.1 hoq]

theorem eq_of_dvd_of_odd_of_le {q b : ℕ} (hq : q.Prime) (hoq : Odd q) (hob : Odd b)
    (hqb : q ∣ b) (hb : b ≤ 2 * q) : b = q := by
  rw [Nat.odd_iff] at hob hoq
  obtain ⟨k, hk⟩ := hqb
  have hq3 : 3 ≤ q := by have := hq.two_le; omega
  have hk2 : k ≤ 2 := by
    by_contra hcon
    have h3 : q * 3 ≤ q * k := Nat.mul_le_mul_left q (by omega)
    omega
  interval_cases k <;> omega

theorem eq_one_of_modEq_one_of_odd_of_le {q b : ℕ} (hoq : Odd q) (hob : Odd b) (hb0 : 0 < b)
    (hbq : b ≡ 1 [MOD q]) (hb : b ≤ 2 * q) : b = 1 := by
  rw [Nat.odd_iff] at hob hoq
  obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' hb0).1 hbq.symm
  have ht1 : t ≤ 1 := by
    by_contra hcon
    have h2 : q * 2 ≤ q * t := Nat.mul_le_mul_left q (by omega)
    omega
  interval_cases t <;> omega

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson Module

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent
open CFSG.FeitThompson.Prep05

attribute [local instance] CFSG.FeitThompson.subgroupFintype

universe u v

theorem index_le_two_mul_of_hyps
    (h₁ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₂ : Statements.FNI_type_p_elementary_core_structure.{u})
    (G : Type u) [Group G] [Finite G] [Fintype G]
    (hA : CFSG.FeitThompson.Prep03.IsAmbient G)
    (M U W₁ W₂ : Subgroup G) (hM : IsCoatom M) (hc : IsWitnessedPConfiguration M U W₁ W₂)
    (p q N b : ℕ) (hp : p = Nat.card ↥W₂) (hq : q = Nat.card ↥W₁)
    (hN : N = (p ^ q - 1) / (p - 1)) (hpp : p.Prime) (hqp : q.Prime)
    (hop : Odd p) (hoq : Odd q) (hpq : p ≠ q)
    (hCbot : centralizerIn U (hallCoreOf M) = ⊥)
    (hb0 : 0 < b) (hu0 : 0 < Nat.card ↥U) (hbu : b * Nat.card ↥U = N) :
    b ≤ 2 * q := by
  set u : ℕ := Nat.card ↥U with hudef
  have hueq : (centralizerIn U (hallCoreOf M)).relIndex U = u := by
    rw [hCbot, Subgroup.relIndex_bot_left]
  by_cases hw : ∃ ψ ∈ Irr ↥(fittingRaw ↥M), ψ 1 = 1 ∧
      indClassFun (fittingRaw ↥M) ψ ∈ Irr ↥M ∧
      ¬ ∀ x : ↥M, (x : G) ∈ CFSG.FeitThompson.Prep03.hallCoreIn M →
        indClassFun (fittingRaw ↥M) ψ x = indClassFun (fittingRaw ↥M) ψ 1
  ·
    have hc1 : Nat.card ↥(CFSG.FeitThompson.Prep03.cent U
        (CFSG.FeitThompson.Prep03.hallCoreIn M : Set G)) = 1 := by
      rw [show CFSG.FeitThompson.Prep03.cent U (CFSG.FeitThompson.Prep03.hallCoreIn M : Set G)
          = centralizerIn U (hallCoreOf M) from rfl, hCbot]
      simp
    have hratio := h₁ G hA M U W₁ W₂ ⟨hA, hM, hc⟩ p q u 1 hp hq hueq.symm hc1.symm
      (1 - 1 / ((q : ℚ) - 1) - ((q : ℚ) - 1) / (q : ℚ) ^ p
        + 1 / (((q : ℚ) - 1) * (q : ℚ) ^ p)) rfl hw
    have hlt : kernelRatioCoeff p q * (p : ℝ) ^ (q - 1) / (q : ℝ) < (u : ℝ) := by
      have h := (Rat.cast_lt (K := ℝ)).2 hratio
      push_cast at h
      rw [div_one] at h
      rw [kernelRatioCoeff_eq]
      exact h
    exact index_le_two_mul_of_kernelRatioCoeff_lt hpp hqp
      (by rintro rfl; simp [Nat.odd_iff] at hop) (by rintro rfl; simp [Nat.odd_iff] at hoq)
      hpq hu0 hb0 (by rw [hbu, hN]) hlt
  ·
    obtain ⟨-, -, -, -, -, -, -, -, hmul, -⟩ :=
      FCH_type_p_no_fitting_induced_witness.{u} h₂ G hA M U W₁ W₂ ⟨hA, hM, hc⟩ p q u hp hq
        hueq.symm hw
    have hNu : N = u := by
      rw [hN, ← hmul, Nat.mul_div_cancel]
      have := hpp.two_le
      omega
    have hb1 : b = 1 := by
      rw [hNu] at hbu
      exact Nat.eq_of_mul_eq_mul_right hu0 (by rw [hbu, one_mul])
    have hq2 := hqp.two_le
    omega

theorem FNI_type_p_field_inner_complement_order
    (h₁ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₂ : Statements.FNI_type_p_elementary_core_structure.{u}) :
    Statements.FNI_type_p_field_inner_complement_order.{u, v} := by
  intro G _ _ hG M U W₁ W₂ hM hc p q N hp hq hN V _ _ e ρ hρ hirr
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨-, hpp, hqp, hop, hoq, hpq, -, hUab, -, -, -, -, -, hcardH, -, -, -, -, -, -, -, -, -,
    -⟩ := h₂ G hG M U W₁ W₂ hM hc p q hp hq
  obtain ⟨hCbot, -⟩ := FNI_type_p_inner_action_faithful.{u} h₁ h₂ G hG M U W₁ W₂ hM hc
  have hA : CFSG.FeitThompson.Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hueq : (centralizerIn U (hallCoreOf M)).relIndex U = Nat.card ↥U := by
    rw [hCbot, Subgroup.relIndex_bot_left]
  obtain ⟨-, -, -, -, hDcop, -, -, -, -, hxor, -⟩ :=
    FNI_type_p_core_linear_alternative.{u, v} h₂ G hG M U W₁ W₂ hM hc p q
      ((centralizerIn U (hallCoreOf M)).relIndex U) N hp hq rfl hN V e ρ hρ _ _ rfl rfl
  have hudvd : Nat.card ↥U ∣ N := by
    rcases hxor with ⟨hred, -⟩ | ⟨hfield, -⟩
    · exact absurd hirr hred.1
    · obtain ⟨-, E, _, _, -, φ, -, -, -, -, hd⟩ := hfield
      exact hueq ▸ hd.2
  have hucop : (Nat.card ↥U).Coprime q := hueq ▸ hDcop
  have hUM : U ≤ M := hc.le_M_E
  have hHM : M ≤ normalizer ((hallCoreOf M : Subgroup G) : Set G) :=
    le_normalizer_map_subtype_hallCore M
  have hfinV : Finite V :=
    Finite.of_equiv ↥(hallCoreOf M) (e.toEquiv.trans (Multiplicative.toAdd (α := V)))
  have hfp : Fact p.Prime := ⟨hpp⟩
  have hdimV : finrank (ZMod p) V = q := by
    have hcV : Nat.card V = p ^ q := by
      rw [← hcardH]
      exact (Nat.card_congr (e.toEquiv.trans (Multiplicative.toAdd (α := V)))).symm
    have h := FiniteField.pow_finrank_eq_natCard p V
    rw [hcV] at h
    exact Nat.pow_right_injective hpp.two_le h
  have hfd : FiniteDimensional (ZMod p) V :=
    FiniteDimensional.of_finrank_pos (by rw [hdimV]; exact hqp.pos)
  have hntV : Nontrivial V :=
    Module.nontrivial_of_finrank_pos (R := ZMod p) (by rw [hdimV]; exact hqp.pos)
  have hirr' : (linearGroupRep ((U.subgroupOf M).map ρ)).IsIrreducible :=
    isIrreducibleLinear_iff.1 hirr
  have hDab : IsMulCommutative ↥((U.subgroupOf M).map ρ) := isMulCommutative_map hUab
  have hDcyc : IsCyclic ↥((U.subgroupOf M).map ρ) := isCyclic_of_abelian_irreducible
  have hcyc : IsCyclic ↥U := by
    refine isCyclic_of_injective
      ((ρ.comp (Subgroup.inclusion hUM)).codRestrict ((U.subgroupOf M).map ρ)
        (fun x => Subgroup.mem_map.2 ⟨Subgroup.inclusion hUM x,
          Subgroup.mem_subgroupOf.2 x.2, rfl⟩)) ?_
    rw [injective_iff_map_eq_one]
    intro x hx
    have hx1 : ρ (Subgroup.inclusion hUM x) = 1 := by
      simpa using congrArg (Subtype.val (p := fun z => z ∈ (U.subgroupOf M).map ρ)) hx
    have hmem : (x : G) ∈ centralizerIn U (hallCoreOf M) :=
      Subgroup.mem_inf.2 ⟨x.2, (rho_eq_one_iff hρ hHM _).1 hx1⟩
    rw [hCbot, Subgroup.mem_bot] at hmem
    exact Subtype.ext hmem
  have hNgeom : N = ∑ i ∈ Finset.range q, p ^ i := eq_geomSum_of_eq_div hpp hN
  have hNodd : Odd N := hNgeom ▸ odd_geomSum hop hoq
  have hu0 : 0 < Nat.card ↥U := Nat.card_pos
  have hN0 : 0 < N := hNodd.pos
  set b : ℕ := N / Nat.card ↥U with hbdef
  have hbu : b * Nat.card ↥U = N := Nat.div_mul_cancel hudvd
  have hb0 : 0 < b := by
    rcases Nat.eq_zero_or_pos b with h | h
    · rw [h, zero_mul] at hbu; omega
    · exact h
  have hbodd : Odd b := hNodd.of_dvd_nat ⟨Nat.card ↥U, hbu.symm⟩
  have hble : b ≤ 2 * q := index_le_two_mul_of_hyps h₁ h₂ G hA M U W₁ W₂ hM hc p q N b hp hq hN
    hpp hqp hop hoq hpq hCbot hb0 hu0 hbu
  refine ⟨hcyc, fun hqd => ?_, fun hqd => ?_⟩
  ·
    have hpmod : p ≡ 1 [MOD q] := ((Nat.modEq_iff_dvd' hpp.one_le).2 hqd).symm
    obtain ⟨-, -, -, hdvd0, -⟩ := sum_range_pow_congruences hpp hqp
    have hqN : q ∣ N := by
      have h := hdvd0 hpmod
      rw [← hNgeom] at h
      exact (Nat.modEq_zero_iff_dvd).1 h
    have hqb : q ∣ b := Nat.Coprime.dvd_of_dvd_mul_right hucop.symm (hbu ▸ hqN)
    have hbq : b = q := eq_of_dvd_of_odd_of_le hqp hoq hbodd hqb hble
    refine ⟨hqN, ?_⟩
    rw [hbq] at hbu
    rw [← hbu, Nat.mul_div_cancel_left _ hqp.pos]
  ·
    have hbdvdN : b ∣ N := ⟨Nat.card ↥U, hbu.symm⟩
    have hbmod : b ≡ 1 [MOD q] :=
      modEq_one_of_dvd_pow_sub_one_div_sub_one hqp hqd hb0 (hN ▸ hbdvdN)
    have hb1 : b = 1 := eq_one_of_modEq_one_of_odd_of_le hoq hbodd hb0 hbmod hble
    rw [hb1, one_mul] at hbu
    exact hbu

end

end CFSG.FeitThompson.Proofs
