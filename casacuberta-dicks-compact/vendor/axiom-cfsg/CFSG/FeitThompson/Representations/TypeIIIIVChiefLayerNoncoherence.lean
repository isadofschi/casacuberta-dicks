/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIIIIVChiefLayerNoncoherence.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeSupportExtension
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Definitions.WeightedSubcoherenceBlockData
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.OddPrimePowerQuadraticBound
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.TypeIIIIVChiefData
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CoherentImageAntirealBlockSelection
public import CFSG.FeitThompson.Representations.CoreDetectingFamilyAntirealBlocksSupport
public import CFSG.FeitThompson.Representations.EqualDegreeDifferenceSaturatesAntirealBlocks
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
public import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.NilpotentNormalSectionCoherenceDescent
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.OrientedSeparationFullCoreDadeSupports
import CFSG.FeitThompson.Representations.SolvableFrobeniusKernelInducedIndexDegree
public import CFSG.FeitThompson.Representations.TypeIIIAndIVWeightedNormalFamily
public import CFSG.FeitThompson.Representations.WeightedFeitInequalityConjugatePairExtension
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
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
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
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
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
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
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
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
import all CFSG.FeitThompson.Representations.WeightedFeitInequalityConjugatePairExtension
import all CFSG.FeitThompson.Representations.OrientedSeparationFullCoreDadeSupports

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup CFSG.FeitThompson.Prep05 NormalInducedFamily

universe u

variable {G : Type*} [Group G] [Finite G] {M U W₁ W₂ : Subgroup G}

theorem subgroupOf_fittingOf (M : Subgroup G) : (fittingOf M).subgroupOf M = fittingRaw ↥M := by
  rw [fittingOf_eq]
  exact Subgroup.comap_map_eq_self_of_injective M.subtype_injective _

theorem hallCoreOf_le_fittingOf (M : Subgroup G) : hallCoreOf M ≤ fittingOf M := by
  rw [hallCoreOf_eq, fittingOf_eq]
  exact Subgroup.map_mono hallCore_le_fittingRaw

omit [Finite G] in
theorem subgroupOf_commutator_self (M : Subgroup G) :
    (⁅M, M⁆ : Subgroup G).subgroupOf M = CFSG.FeitThompson.Prep06.derivedOf M := by
  rw [CFSG.FeitThompson.Prep06.derivedOf_eq, ← Subgroup.map_subtype_commutator M]
  exact Subgroup.comap_map_eq_self_of_injective M.subtype_injective _

theorem index_derivedOf (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    (CFSG.FeitThompson.Prep06.derivedOf M).index = Nat.card ↥W₁ := by
  rw [← subgroupOf_commutator_self M, hc.isComplement'_subgroupOf_commutator_W₁.symm.index_eq_card]
  exact Nat.card_congr (Subgroup.subgroupOfEquivOfLe hc.le_M_W₁).toEquiv

theorem fittingRaw_le_derivedOf (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    fittingRaw ↥M ≤ CFSG.FeitThompson.Prep06.derivedOf M := by
  rw [← subgroupOf_fittingOf M, ← subgroupOf_commutator_self M]
  exact Subgroup.subgroupOf_mono M (by rw [fittingOf_eq]; exact hc.fittingRaw_le_commutator)

theorem sup_le_fittingOf (hc : IsWitnessedPConfiguration M U W₁ W₂)
    (hsolv : Group.IsSolvable ↥M) (hq : (Nat.card ↥W₁).Prime) (hU : U ≠ ⊥)
    {H₀ : Subgroup G} (hlayer : IsChiefLayer M H₀ (hallCoreOf M)) :
    H₀ ⊔ centralizerIn U (hallCoreOf M) ≤ fittingOf M :=
  sup_le (hlayer.2.1.le.trans (hallCoreOf_le_fittingOf M))
    (chiefData_fitting_product hsolv hq hU hc).2.1.right_le

theorem four_mul_index_sq_add_one_lt_relIndex {G : Type u} [Group G] [Finite G]
    (hprime : CFSG.FeitThompson.Statements.FPF_type_iii_v_second_factor_prime.{u})
    (hG : IsMinimalSimpleOdd G) {M U W₁ W₂ : Subgroup G} (hM : IsCoatom M)
    (htype : IsTypeIII M ∨ IsTypeIV M) (hc : IsWitnessedPConfiguration M U W₁ W₂)
    {H₀ : Subgroup G} (hH₀ : centralizerIn (hallCoreOf M) U ≤ H₀)
    (hlayer : IsChiefLayer M H₀ (hallCoreOf M)) :
    4 * (CFSG.FeitThompson.Prep06.derivedOf M).index ^ 2 + 1
      < ((H₀ ⊔ centralizerIn U (hallCoreOf M)).subgroupOf M).relIndex (fittingRaw ↥M) := by
  obtain ⟨hp, hq, hpodd, hqodd, hpq, -, -, -, -, -, -, -, -, -, -, hlayers⟩ :=
    CFSG.FeitThompson.Proofs.FPF_type_iii_iv_chief_data hprime G hG M U W₁ W₂ hM htype hc _ _ rfl rfl
  obtain ⟨-, -, -, hidx⟩ := (hlayers H₀ hH₀ hlayer).1
  obtain ⟨-, -, -, -, hn1, hn2, hequiv⟩ := hlayers H₀ hH₀ hlayer
  obtain ⟨e⟩ := hequiv hn1 hn2
  rw [← subgroupOf_fittingOf M, Subgroup.relIndex_subgroupOf (fittingOf_le M), index_derivedOf hc]
  have h1 : (H₀ ⊔ centralizerIn U (hallCoreOf M)).relIndex (fittingOf M)
      = H₀.relIndex (hallCoreOf M) := by
    rw [Subgroup.relIndex, Subgroup.index, Subgroup.relIndex, Subgroup.index]
    exact Nat.card_congr e.toEquiv
  rw [h1, hidx]
  exact four_mul_sq_add_one_lt_pow_of_odd_primes hp hq hpodd hqodd hpq

theorem cfInner_inst {α : Type*} (i j : Fintype α) (f g : α → ℂ) :
    @cfInner α i f g = @cfInner α j f g := by
  have h : i = j := Subsingleton.elim i j
  subst h; rfl

theorem cfIP_eq_cfInner_of_finite {α : Type*} [Finite α] [Fintype α] (f g : α → ℂ) :
    CFSG.FeitThompson.Prep05.cfIP f g = cfInner f g :=
  cfInner_inst _ _ f g

theorem kerLayerIndFam_inst {L : Type*} [Group L] (A B : Subgroup L) (i j : Fintype L) :
    @kerLayerIndFam L _ A B i = @kerLayerIndFam L _ A B j := by
  have h : i = j := Subsingleton.elim i j
  subst h; rfl

theorem charSpanZero_le_span' {L : Type*} [Group L] (S : Set (L → ℂ)) :
    charSpanZero S ≤ Submodule.span ℤ S := fun _ hf => (mem_charSpanZero.1 hf).1

theorem mem_virtualCharSpan_of_mem_virtualChars {X : Type*} [Group X] {f : X → ℂ}
    (h : f ∈ virtualChars X) : f ∈ virtualCharSpan X :=
  mem_virtualCharSpan_of_mem_span_Irr (by rwa [← virtualChars_eq_span_Irr])

theorem subTauHom_coe {L : Type*} {X : Type*} [Group L] [Fintype L] [Group X] [Fintype X]
    {S : Finset (L → ℂ)} {tau : (L → ℂ) → X → ℂ} {R : (L → ℂ) → Finset (X → ℂ)}
    (hc : IsSubcoherent S tau R) {V : Set (L → ℂ)} (hV : V ⊆ ↑S) (f : charSpanZero V) :
    ((WeightedFeitExtension.subTauHom hc hV f : virtualChars X) : X → ℂ) = tau (f : L → ℂ) := by
  with_unfolding_all rfl

theorem kerLayerIndFam_subset_bot {L : Type*} [Group L] [Fintype L] (A K : Subgroup L) :
    kerLayerIndFam A K ⊆ kerLayerIndFam ⊥ K := by
  intro f hf
  rw [mem_kerLayerIndFam] at hf
  obtain ⟨ψ, hψ, rfl⟩ := hf
  obtain ⟨hirr, -, hne⟩ := mem_kerLayerIrr.1 hψ
  rw [mem_kerLayerIndFam]
  refine ⟨ψ, mem_kerLayerIrr.2 ⟨hirr, fun n hn => ?_, hne⟩, rfl⟩
  rw [Subgroup.mem_bot] at hn
  rw [(Subtype.ext hn : n = 1)]

theorem indBetween_eq_indClassFun (M K : Subgroup G) (hKM : K ≤ M) (θ : ↥K → ℂ) :
    letI : Fintype ↥M := Fintype.ofFinite _
    indBetween K M θ
      = indClassFun (K.subgroupOf M) (θ ∘ (Subgroup.subgroupOfEquivOfLe hKM)) := by
  let _ : Fintype ↥M := Fintype.ofFinite _
  rw [indBetween]
  congr 1
  funext z
  rw [Function.comp_apply, extendZero]
  have h : ((z : ↥M) : G) = (K.subtype ((Subgroup.subgroupOfEquivOfLe hKM) z)) := rfl
  rw [h, K.subtype_injective.extend_apply]

theorem derivedIndFamKer_eq_kerLayerIndFam (M A : Subgroup G) :
    letI : Fintype ↥M := Fintype.ofFinite _
    derivedIndFamKer M A
      = kerLayerIndFam (A.subgroupOf M) ((⁅M, M⁆ : Subgroup G).subgroupOf M) := by
  let _ : Fintype ↥M := Fintype.ofFinite _
  have hKM : (⁅M, M⁆ : Subgroup G) ≤ M := Subgroup.commutator_le_self M
  set e := Subgroup.subgroupOfEquivOfLe hKM with he
  have hcomp₁ : ∀ θ : ↥(⁅M, M⁆ : Subgroup G) → ℂ, (θ ∘ ⇑e) ∘ ⇑e.symm = θ := fun θ => by
    funext x; simp
  have hcomp₂ : ∀ ψ : ↥((⁅M, M⁆ : Subgroup G).subgroupOf M) → ℂ, (ψ ∘ ⇑e.symm) ∘ ⇑e = ψ :=
    fun ψ => by funext x; simp
  ext f
  rw [derivedIndFamKer, mem_kerLayerIndFam]
  simp only [Set.mem_image, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨θ, ⟨hirr, hne, hker⟩, rfl⟩
    refine ⟨θ ∘ ⇑e, ?_, (indBetween_eq_indClassFun M _ hKM θ).symm⟩
    refine mem_kerLayerIrr.2 ⟨mem_Irr_of_comp_mulEquiv e.symm (by rw [hcomp₁]; exact hirr), ?_, ?_⟩
    · intro n hn
      have h1 : ((e n : ↥(⁅M, M⁆ : Subgroup G)) : G) ∈ A := Subgroup.mem_subgroupOf.1 hn
      simpa [he] using hker (e n) h1
    · intro hcon
      refine hne (funext fun x => ?_)
      have h := congrFun hcon (e.symm x)
      simpa using h
  · rintro ⟨ψ, hψ, rfl⟩
    obtain ⟨hirr, hker, hne⟩ := mem_kerLayerIrr.1 hψ
    refine ⟨ψ ∘ ⇑e.symm, ⟨mem_Irr_of_comp_mulEquiv e (by rw [hcomp₂]; exact hirr), ?_, ?_⟩, ?_⟩
    · intro hcon
      refine hne (funext fun n => ?_)
      have h := congrFun hcon (e n)
      simpa using h
    · intro x hx
      have h1 : ((e.symm x : ↥((⁅M, M⁆ : Subgroup G).subgroupOf M)) : ↥M) ∈ A.subgroupOf M := by
        rw [Subgroup.mem_subgroupOf]; exact hx
      simpa using hker (e.symm x) h1
    · rw [indBetween_eq_indClassFun M _ hKM, hcomp₂]

open scoped Classical in
theorem kerLayerIndFam_bot_eq_indFamNonprincipal {G : Type*} [Group G] [Fintype G]
    (M : Subgroup G) :
    kerLayerIndFam (⊥ : Subgroup ↥M) ((⁅M, M⁆ : Subgroup G).subgroupOf M)
      = CFSG.FeitThompson.Prep06.indFamNonprincipal M (CFSG.FeitThompson.Prep06.derivedOf M) := by
  rw [subgroupOf_commutator_self, CFSG.FeitThompson.Prep06.indFamNonprincipal_eq]
  ext θ
  rw [mem_kerLayerIndFam, mem_indFam]
  refine ⟨fun ⟨ψ, hψ, h⟩ => ⟨ψ, ?_, h⟩, fun ⟨ψ, hψ, h⟩ => ⟨ψ, ?_, h⟩⟩
  · obtain ⟨hirr, -, hne⟩ := mem_kerLayerIrr.1 hψ
    exact mem_nonprincipalIrr.2 ⟨hirr, hne⟩
  · obtain ⟨hirr, hne⟩ := mem_nonprincipalIrr.1 hψ
    refine mem_kerLayerIrr.2 ⟨hirr, fun n hn => ?_, hne⟩
    rw [Subgroup.mem_bot] at hn
    rw [(Subtype.ext hn : n = 1)]

omit [Finite G] in
theorem extendZero_eq_extendByZero (M : Subgroup G) (f : ↥M → ℂ) :
    extendZero f = extendByZero M f := by
  funext x
  rw [extendZero]
  by_cases hx : x ∈ M
  · have h : x = M.subtype ⟨x, hx⟩ := rfl
    rw [h, M.subtype_injective.extend_apply]
    exact (extendByZero_apply_coe M f ⟨x, hx⟩).symm
  · rw [Function.extend_apply' _ _ _ (by rintro ⟨a, rfl⟩; exact hx a.2),
      extendByZero_of_notMem _ _ hx]
    rfl

theorem derSignalizer_eq_dadeT (M : Subgroup G) :
    derSignalizer M = CFSG.FeitThompson.Prep06.dadeT M := by
  funext a
  rw [derSignalizer, signalizerOn, CFSG.FeitThompson.Prep06.dadeT]
  congr 1

theorem tauDerived_eq_dadeTau (M W₁ W₂ : Subgroup G) (f : ↥M → ℂ) :
    tauDerived M W₁ W₂ f = CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂ f := by
  have key : ∀ (L : Subgroup G) (A : Set G) (J : G → Subgroup G) (g : ↥L → ℂ),
      dadeMapFun L A J g = dadeSupportExtension A J (extendByZero L g) := by
    intro L A J g; with_unfolding_all rfl
  rw [tauDerived, CFSG.FeitThompson.Prep06.dadeTau_eq, key, derSignalizer_eq_dadeT,
    extendZero_eq_extendByZero]
  congr 1

open scoped Classical in
theorem isSubcoherent_of_weighted {G : Type u} [Group G] [Fintype G]
    {M W₁ W₂ : Subgroup G} [Fintype ↥M]
    {Sset : Set (↥M → ℂ)} (hfin : Sset.Finite)
    (hchar : ∀ f ∈ Sset, f ≠ 0 ∧ IsCharacter (↥M) f)
    (hstar : ∀ f ∈ Sset, star f ∈ Sset)
    (hstarne : ∀ f ∈ Sset, star f ≠ f)
    (horth : ∀ f ∈ Sset, ∀ g ∈ Sset, f ≠ g → cfInner f g = 0)
    (htau : ∀ f ∈ Submodule.span ℤ Sset, ∀ g ∈ Submodule.span ℤ Sset, f 1 = 0 → g 1 = 0 →
      CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂ (f + g)
          = CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂ f + CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂ g ∧
        cfInner (CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂ f) (CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂ g)
          = cfInner f g ∧
        CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂ f 1 = 0 ∧
        CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂ f ∈ virtualChars G)
    {R : (↥M → ℂ) → Set (G → ℂ)}
    (hR : ∀ f ∈ Sset, (R f).Finite ∧ R f ⊆ (virtualChars G : Set (G → ℂ)) ∧
      (∀ r ∈ R f, ∀ s ∈ R f, cfInner r s = if r = s then 1 else 0) ∧
      CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂ (f - star f) = ∑ᶠ r ∈ R f, r)
    (hRR : ∀ f ∈ Sset, ∀ g ∈ Sset, g ≠ f → g ≠ star f →
      ∀ r ∈ R f, ∀ s ∈ R g, cfInner r s = 0) :
    IsSubcoherent hfin.toFinset (CFSG.FeitThompson.Prep06.dadeTau M W₁ W₂)
      (fun f => if h : (R f).Finite then h.toFinset else ∅) := by
  have hmem : ∀ f, f ∈ hfin.toFinset ↔ f ∈ Sset := by intro f; simp
  have hspan : ∀ f ∈ intSpanZeroAtOne (hfin.toFinset : Set (↥M → ℂ)),
      f ∈ Submodule.span ℤ Sset ∧ f 1 = 0 := by
    intro f hf
    obtain ⟨h1, h2⟩ := mem_intSpanZeroAtOne.mp hf
    rw [Set.Finite.coe_toFinset] at h1
    exact ⟨h1, h2⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro χ hχ; exact (hchar χ ((hmem χ).1 hχ)).2
  · intro χ hχ; exact (hchar χ ((hmem χ).1 hχ)).1
  · intro χ hχ; exact (hmem _).2 (hstar χ ((hmem χ).1 hχ))
  · intro χ hχ; exact hstarne χ ((hmem χ).1 hχ)
  · intro χ hχ ψ hψ hne
    rw [charInner_eq_cfInner]
    exact horth χ ((hmem χ).1 hχ) ψ ((hmem ψ).1 hψ) hne
  · intro f hf h hh
    obtain ⟨hf1, hf2⟩ := hspan f hf
    obtain ⟨hh1, hh2⟩ := hspan h hh
    exact (htau f hf1 h hh1 hf2 hh2).1
  · intro f hf
    obtain ⟨hf1, hf2⟩ := hspan f hf
    exact mem_virtualCharSpan_of_mem_virtualChars (htau f hf1 f hf1 hf2 hf2).2.2.2
  · intro f hf h hh
    obtain ⟨hf1, hf2⟩ := hspan f hf
    obtain ⟨hh1, hh2⟩ := hspan h hh
    rw [charInner_eq_cfInner, charInner_eq_cfInner]
    exact (htau f hf1 h hh1 hf2 hh2).2.1
  · intro f hf
    obtain ⟨hf1, hf2⟩ := hspan f hf
    exact (htau f hf1 f hf1 hf2 hf2).2.2.1
  · intro χ hχ r hr
    have hχ' := (hmem χ).1 hχ
    rw [dite_eq_left (hR χ hχ').1, Set.Finite.mem_toFinset] at hr
    exact mem_virtualCharSpan_of_mem_virtualChars ((hR χ hχ').2.1 hr)
  · intro χ hχ r hr
    have hχ' := (hmem χ).1 hχ
    rw [dite_eq_left (hR χ hχ').1, Set.Finite.mem_toFinset] at hr
    rw [charInner_eq_cfInner, (hR χ hχ').2.2.1 r hr r hr, ite_eq_left rfl]
  · intro χ hχ r hr s hs hne
    have hχ' := (hmem χ).1 hχ
    rw [dite_eq_left (hR χ hχ').1, Set.Finite.mem_toFinset] at hr hs
    rw [charInner_eq_cfInner, (hR χ hχ').2.2.1 r hr s hs, ite_eq_right hne]
  · intro χ hχ
    have hχ' := (hmem χ).1 hχ
    have hfinR := (hR χ hχ').1
    rw [(hR χ hχ').2.2.2, dite_eq_left hfinR, ← finsum_mem_coe_finset, hfinR.coe_toFinset]
  · intro χ hχ ψ hψ hne1 hne2 r hr s hs
    have hχ' := (hmem χ).1 hχ
    have hψ' := (hmem ψ).1 hψ
    rw [dite_eq_left (hR χ hχ').1, Set.Finite.mem_toFinset] at hr
    rw [dite_eq_left (hR ψ hψ').1, Set.Finite.mem_toFinset] at hs
    rw [charInner_eq_cfInner]
    exact hRR χ hχ' ψ hψ' hne1 hne2 r hr s hs

theorem isCoherent_of_isCoherentAt {X : Type u} [Group X] [Finite X] [Fintype X]
    {N V₁ V₂ : Subgroup X} [Fintype ↥N] {Sfin : Finset (↥N → ℂ)}
    {tau : (↥N → ℂ) → X → ℂ} {R : (↥N → ℂ) → Finset (X → ℂ)}
    (hc : IsSubcoherent Sfin tau R)
    (htau : ∀ f, tau f = CFSG.FeitThompson.Prep06.dadeTau N V₁ V₂ f)
    {S S₀ : Set (↥N → ℂ)} (hUS : S ⊆ ↑Sfin) (hS : S = S₀)
    (ν : Submodule.span ℤ S₀ →+ (X → ℂ))
    (hν : IsCoherentAt N S₀ (tauDerived N V₁ V₂) ν) :
    IsCoherent S (WeightedFeitExtension.subTauHom hc hUS) := by
  subst hS
  rw [isCoherent_iff]
  refine ⟨AddMonoidHom.mk' (fun f => (⟨ν f, hν.mem_virtualChars f⟩ : virtualChars X))
      (fun f g => Subtype.ext (by simp)), ?_, ?_⟩
  · intro f g
    have h := hν.isometry f g
    rw [cfIP_eq_cfInner_of_finite, cfIP_eq_cfInner_of_finite] at h
    exact h.trans (cfInner_inst _ _ _ _)
  · intro f
    refine Subtype.ext ?_
    have hz : ((Submodule.inclusion (charSpanZero_le_span' S) f : Submodule.span ℤ S) : ↥N → ℂ) 1
        = 0 := (mem_charSpanZero.1 f.2).2
    have h := hν.eq_tau (Submodule.inclusion (charSpanZero_le_span' S) f) hz
    change (ν _ : X → ℂ) = _
    rw [subTauHom_coe, htau, h, tauDerived_eq_dadeTau]
    rfl

theorem hasCoherentMap_of_isCoherent_subTauHom_of_tau_eq {X : Type u} [Group X] [Fintype X]
    {N V₁ V₂ : Subgroup X} [Fintype ↥N] {Sfin : Finset (↥N → ℂ)}
    {tau : (↥N → ℂ) → X → ℂ} {R : (↥N → ℂ) → Finset (X → ℂ)}
    (hc : IsSubcoherent Sfin tau R)
    (htau : ∀ f, tau f = CFSG.FeitThompson.Prep06.dadeTau N V₁ V₂ f)
    {S : Set (↥N → ℂ)} (hUS : S ⊆ ↑Sfin)
    (h : IsCoherent S (WeightedFeitExtension.subTauHom hc hUS)) :
    CFSG.FeitThompson.Prep06.HasCoherentMap N V₁ V₂ S := by
  rw [isCoherent_iff] at h
  obtain ⟨ν, hinner, heq⟩ := h
  refine ⟨ν, fun f g => (hinner f g).trans (cfInner_inst _ _ _ _), ?_⟩
  intro f hf1
  have hfz : (f : ↥N → ℂ) ∈ charSpanZero S := mem_charSpanZero.2 ⟨f.2, hf1⟩
  have h2 := heq ⟨(f : ↥N → ℂ), hfz⟩
  have h3 : Submodule.inclusion (charSpanZero_le_span' S) ⟨(f : ↥N → ℂ), hfz⟩ = f :=
    Subtype.ext rfl
  rw [h3] at h2
  rw [h2, subTauHom_coe, htau]

theorem hasCoherentMap_of_isCoherentAt_chiefLayer
    (_h₁ : CFSG.FeitThompson.Statements.FPF_type_iii_v_extended_dade_support.{u})
    (_h₂ : CFSG.FeitThompson.Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (_h₃ : CFSG.FeitThompson.Statements.FPF_type_iii_v_second_factor_prime.{u})
    {G : Type u} [Group G] [Finite G] (_hG : IsMinimalSimpleOdd G)
    {M U W₁ W₂ : Subgroup G} (_hM : IsCoatom M) (_htype : IsTypeIII M ∨ IsTypeIV M)
    (_hc : IsWitnessedPConfiguration M U W₁ W₂)
    {H₀ : Subgroup G} (_hH₀ : centralizerIn (hallCoreOf M) U ≤ H₀)
    (_hlayer : IsChiefLayer M H₀ (hallCoreOf M))
    (_ν : Submodule.span ℤ
        (derivedIndFamKer M (H₀ ⊔ centralizerIn U (hallCoreOf M))) →+ (G → ℂ))
    (_hν : IsCoherentAt M (derivedIndFamKer M (H₀ ⊔ centralizerIn U (hallCoreOf M)))
      (tauDerived M W₁ W₂) _ν) :
    letI := Fintype.ofFinite G
    CFSG.FeitThompson.Prep06.HasCoherentMap M W₁ W₂
      (CFSG.FeitThompson.Prep06.indFamNonprincipal M (CFSG.FeitThompson.Prep06.derivedOf M)) := by
  classical
  let iG : Fintype G := Fintype.ofFinite G
  change CFSG.FeitThompson.Prep06.HasCoherentMap M W₁ W₂
    (CFSG.FeitThompson.Prep06.indFamNonprincipal M (CFSG.FeitThompson.Prep06.derivedOf M))
  have hG6 : CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨_hG.odd_natCard, _hG.isSimpleGroup, _hG.not_isMulCommutative, _hG.isSolvable_of_ne_top⟩
  have hsolvM : Group.IsSolvable ↥M := _hG.isSolvable_of_ne_top M _hM.1
  have hKsolv : Group.IsSolvable ↥(CFSG.FeitThompson.Prep06.derivedOf M) := inferInstance
  have hKnormal : (CFSG.FeitThompson.Prep06.derivedOf M).Normal := by
    rw [CFSG.FeitThompson.Prep06.derivedOf_eq]; infer_instance
  obtain ⟨hp, hq, hpodd, hqodd, hpq, hUne, -, -, -, -, -, -, -, -, -, hlayers⟩ :=
    CFSG.FeitThompson.Proofs.FPF_type_iii_iv_chief_data _h₃ G _hG M U W₁ W₂ _hM _htype _hc _ _ rfl rfl
  obtain ⟨-, -, hnormH1, -, -, -, -⟩ := hlayers H₀ _hH₀ _hlayer
  have hH1normal : ((H₀ ⊔ centralizerIn U (hallCoreOf M)).subgroupOf M).Normal :=
    Subgroup.normal_subgroupOf_of_le_normalizer hnormH1
  obtain ⟨hchar, hstar, hstarne, horth, htauC, ⟨R, hR, hRR⟩, hnoncoh⟩ :=
    CFSG.FeitThompson.Proofs.FPF_type_iii_iv_weighted_normal_family _h₁ _h₂ G hG6 M U W₁ W₂ _hM _htype
      _hc _ rfl
  have hfin :
      (CFSG.FeitThompson.Prep06.indFamNonprincipal M (CFSG.FeitThompson.Prep06.derivedOf M)).Finite := by
    rw [← kerLayerIndFam_bot_eq_indFamNonprincipal M]
    exact finite_kerLayerIndFam
  have hsub := isSubcoherent_of_weighted (M := M) (W₁ := W₁) (W₂ := W₂) hfin
    (fun f hf => ⟨(hchar f hf).1, (hchar f hf).2⟩) hstar hstarne horth htauC hR hRR
  have hStar : (hfin.toFinset : Set (↥M → ℂ))
      = kerLayerIndFam (⊥ : Subgroup ↥M) (CFSG.FeitThompson.Prep06.derivedOf M) := by
    rw [hfin.coe_toFinset, ← subgroupOf_commutator_self M,
      kerLayerIndFam_bot_eq_indFamNonprincipal M, subgroupOf_commutator_self]
  have hUS : kerLayerIndFam ((H₀ ⊔ centralizerIn U (hallCoreOf M)).subgroupOf M)
      (CFSG.FeitThompson.Prep06.derivedOf M) ⊆ (hfin.toFinset : Set (↥M → ℂ)) := by
    rw [hStar]; exact kerLayerIndFam_subset_bot _ _
  have hSeq : kerLayerIndFam ((H₀ ⊔ centralizerIn U (hallCoreOf M)).subgroupOf M)
      (CFSG.FeitThompson.Prep06.derivedOf M)
      = derivedIndFamKer M (H₀ ⊔ centralizerIn U (hallCoreOf M)) := by
    rw [derivedIndFamKer_eq_kerLayerIndFam M (H₀ ⊔ centralizerIn U (hallCoreOf M)),
      subgroupOf_commutator_self]
    exact kerLayerIndFam_inst _ _ _ _
  have hcoh1 := isCoherent_of_isCoherentAt hsub (fun _ => rfl) hUS hSeq _ν _hν
  have hnilF : Group.IsNilpotent ↥(fittingRaw ↥M) := fittingRaw_isNilpotent ↥M
  have hnil := Group.nilpotent_quotient_of_nilpotent
    ((⊥ : Subgroup ↥M).subgroupOf (fittingRaw ↥M))
  have hH1H : (H₀ ⊔ centralizerIn U (hallCoreOf M)).subgroupOf M ≤ fittingRaw ↥M := by
    rw [← subgroupOf_fittingOf M]
    exact Subgroup.subgroupOf_mono M (sup_le_fittingOf _hc hsolvM hq hUne _hlayer)
  have hthr := four_mul_index_sq_add_one_lt_relIndex _h₃ _hG _hM _htype _hc _hH₀ _hlayer
  have hfinal :=
    NilpotentSectionCoherence.isCoherent_kerLayerIndFam_of_isNilpotent_quotient_of_eq_bot
      (K := CFSG.FeitThompson.Prep06.derivedOf M) (M := (⊥ : Subgroup ↥M)) (H := fittingRaw ↥M)
      (H1 := (H₀ ⊔ centralizerIn U (hallCoreOf M)).subgroupOf M) hsub hStar
      (fittingRaw_normal ↥M) hnil bot_le hH1H (fittingRaw_le_derivedOf _hc) hthr hcoh1
  have hres :=
    hasCoherentMap_of_isCoherent_subTauHom_of_tau_eq hsub (fun _ => rfl) hStar.ge hfinal
  rw [← hStar, hfin.coe_toFinset] at hres
  exact hres

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson.Prep05

universe u

theorem FPF_type_iii_iv_chief_layer_noncoherence
    (h₁ : Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₂ : Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₃ : Statements.FPF_type_iii_v_second_factor_prime.{u}) :
    Statements.FPF_type_iii_iv_chief_layer_noncoherence.{u} := by
  intro G _ _ hG M U W₁ W₂ hM htype hc H₀ hH₀ hlayer
  rintro ⟨ν, hν⟩
  let _ : Fintype G := Fintype.ofFinite G
  have hG6 : CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  exact h₂ G hG6 M U W₁ W₂ hM (htype.imp_right Or.inl) hc
    (hasCoherentMap_of_isCoherentAt_chiefLayer h₁ h₂ h₃ hG hM htype hc hH₀ hlayer ν hν)

end CFSG.FeitThompson.Proofs
