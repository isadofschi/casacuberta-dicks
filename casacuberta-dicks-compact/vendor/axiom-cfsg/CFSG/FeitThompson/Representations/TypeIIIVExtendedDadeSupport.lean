/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIIIVExtendedDadeSupport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreFusion
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.CoreDetectingFamilyAntirealBlocks
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FreeCentralSectionTISylowRestriction
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.LinearTwistCyclicTIIsometry
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.OrientedSeparationFullCoreDadeSupports
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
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
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.GroupTheory.GroupAction.Ring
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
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
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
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
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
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
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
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
public import Mathlib.Tactic.LinearCombination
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson (IsFTAmbient sigmaSupport mem_sigmaSupport
  sigmaSignalizer mem_sigmaSupportingMaximals sigmaSignalizer_le_centralizer)

universe u

variable {G : Type u} [Group G]

theorem orderOf_dvd_natCard_of_mem [Finite G] {W : Subgroup G} {w : G} (hw : w ∈ W) :
    orderOf w ∣ Nat.card ↥W := by
  have h : orderOf ((⟨w, hw⟩ : ↥W) : G) ∣ Nat.card ↥W := by
    rw [Subgroup.orderOf_coe]; exact orderOf_dvd_natCard _
  exact h

theorem orderOf_eq_of_isConj {a b : G} (h : IsConj a b) : orderOf a = orderOf b := by
  obtain ⟨c, hc⟩ := isConj_iff.1 h
  have he : ((MulAut.conj c).toMonoidHom) a = b := hc
  rw [← he, orderOf_injective (MulAut.conj c).toMonoidHom (MulAut.conj c).injective a]

theorem mem_mixedConj {M W₁ W₂ : Subgroup G} {x : G} :
    x ∈ Prep06.mixedConj M W₁ W₂ ↔ ∃ m ∈ M, ∃ v ∈ cyclicTIset W₁ W₂, m⁻¹ * v * m = x := by
  rw [Prep06.mixedConj_eq]
  simp only [Set.mem_iUnion, Set.mem_image, SetLike.mem_coe, exists_prop]

theorem mem_of_conj_mem_of_isTIWithNormalizer {D : Set G} {L : Subgroup G}
    (h : IsTIWithNormalizer D L) {v g : G} (hv : v ∈ D) (hvg : g⁻¹ * v * g ∈ D) : g ∈ L := by
  by_contra hg
  exact Set.disjoint_left.1 (h.disjoint_image_conj_inv hg) hvg ⟨v, hv, rfl⟩

theorem centralizer_le_of_isTIWithNormalizer {D : Set G} {L : Subgroup G}
    (h : IsTIWithNormalizer D L) {v : G} (hv : v ∈ D) : centralizer ({v} : Set G) ≤ L := by
  intro g hg
  refine mem_of_conj_mem_of_isTIWithNormalizer h hv ?_
  have hcomm : v * g = g * v := (Subgroup.mem_centralizer_iff.1 hg) v rfl
  have he : g⁻¹ * v * g = v := by
    calc g⁻¹ * v * g = g⁻¹ * (v * g) := by group
      _ = g⁻¹ * (g * v) := by rw [hcomm]
      _ = v := by group
  rw [he]; exact hv

theorem mem_centralizer_conj {m v g : G} (hg : g ∈ centralizer ({m⁻¹ * v * m} : Set G)) :
    m * g * m⁻¹ ∈ centralizer ({v} : Set G) := by
  rw [Subgroup.mem_centralizer_iff]
  intro y hy
  have hcomm : (m⁻¹ * v * m) * g = g * (m⁻¹ * v * m) := (Subgroup.mem_centralizer_iff.1 hg) _ rfl
  rw [Set.mem_singleton_iff] at hy
  rw [hy]
  calc v * (m * g * m⁻¹) = m * ((m⁻¹ * v * m) * g) * m⁻¹ := by group
    _ = m * (g * (m⁻¹ * v * m)) * m⁻¹ := by rw [hcomm]
    _ = (m * g * m⁻¹) * v := by group

theorem one_notMem_mixedConj (M W₁ W₂ : Subgroup G) : (1 : G) ∉ Prep06.mixedConj M W₁ W₂ := by
  intro hx
  obtain ⟨m, hm, v, hv, hv1⟩ := mem_mixedConj.1 hx
  have hveq : v = 1 := by
    have he : m * (m⁻¹ * v * m) * m⁻¹ = v := by group
    rw [hv1] at he; simpa using he.symm
  exact (mem_cyclicTIset.1 hv).2.1 (hveq ▸ one_mem W₁)

theorem mixedConj_subset {M W₁ W₂ : Subgroup G} (hW : W₁ ⊔ W₂ ≤ M) :
    Prep06.mixedConj M W₁ W₂ ⊆ (M : Set G) := by
  intro x hx
  obtain ⟨m, hm, v, hv, rfl⟩ := mem_mixedConj.1 hx
  exact mul_mem (mul_mem (inv_mem hm) (hW (mem_cyclicTIset.1 hv).1)) hm

theorem mixedConj_conj_mem {M W₁ W₂ : Subgroup G} {a : G} (ha : a ∈ Prep06.mixedConj M W₁ W₂)
    {x : G} (hx : x ∈ M) : x * a * x⁻¹ ∈ Prep06.mixedConj M W₁ W₂ := by
  obtain ⟨m, hm, v, hv, rfl⟩ := mem_mixedConj.1 ha
  refine mem_mixedConj.2 ⟨m * x⁻¹, mul_mem hm (inv_mem hx), v, hv, ?_⟩
  group

theorem exists_mem_conj_eq_of_mem_mixedConj [Finite G] {M E W₁ W₂ : Subgroup G}
    (hc : IsWitnessedPConfiguration M E W₁ W₂) {a b : G}
    (ha : a ∈ Prep06.mixedConj M W₁ W₂) (hb : b ∈ Prep06.mixedConj M W₁ W₂) (hab : IsConj a b) :
    ∃ x ∈ M, x * a * x⁻¹ = b := by
  obtain ⟨m, hm, v, hv, rfl⟩ := mem_mixedConj.1 ha
  obtain ⟨n, hn, w, hw, rfl⟩ := mem_mixedConj.1 hb
  obtain ⟨c, hcv⟩ := isConj_iff.1 hab
  set g : G := m * c⁻¹ * n⁻¹ with hgdef
  have hgvw : g⁻¹ * v * g = w := by
    have h1 : c * (m⁻¹ * v * m) * c⁻¹ = n⁻¹ * w * n := hcv
    have h2 : n * (c * (m⁻¹ * v * m) * c⁻¹) * n⁻¹ = w := by rw [h1]; group
    rw [hgdef]
    calc (m * c⁻¹ * n⁻¹)⁻¹ * v * (m * c⁻¹ * n⁻¹)
        = n * (c * (m⁻¹ * v * m) * c⁻¹) * n⁻¹ := by group
      _ = w := h2
  have hgM : g ∈ M := hc.le_M_sup_W₁_W₂
    (mem_of_conj_mem_of_isTIWithNormalizer hc.isTIWithNormalizer_cyclicTIset hv (hgvw ▸ hw))
  refine ⟨n⁻¹ * g⁻¹ * m, mul_mem (mul_mem (inv_mem hn) (inv_mem hgM)) hm, ?_⟩
  calc (n⁻¹ * g⁻¹ * m) * (m⁻¹ * v * m) * (n⁻¹ * g⁻¹ * m)⁻¹
      = n⁻¹ * (g⁻¹ * v * g) * n := by group
    _ = n⁻¹ * w * n := by rw [hgvw]

theorem exists_mem_conj_eq_of_mem_commutator [Finite G]
    (h₄ : Statements.FTS_canonical_signalizer_structure.{u})
    (hG : Prep06.IsMinimalOddSimple G) {M : Subgroup G} (hM : IsCoatom M)
    (hS : sigmaCore M = ⁅M, M⁆) {a b : G} (ha : a ∈ (⁅M, M⁆ : Subgroup G))
    (hb : b ∈ (⁅M, M⁆ : Subgroup G)) (hab : IsConj a b) : ∃ x ∈ M, x * a * x⁻¹ = b := by
  have hfus := FTS_sigma_core_fusion h₄
  have hamb8 : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    { isSimpleGroup := hG.simple, not_isMulCommutative := hG.nonabelian,
      odd_natCard := hG.odd, isSolvable_of_ne_top := hG.solvable }
  obtain ⟨c, hc⟩ := isConj_iff.1 hab
  have hb' : (c⁻¹)⁻¹ * a * c⁻¹ = b := by
    have he : (c⁻¹)⁻¹ * a * c⁻¹ = c * a * c⁻¹ := by group
    rw [he, hc]
  obtain ⟨m, hm, hmeq⟩ := hfus G hamb8 M hM a (hS ▸ ha) c⁻¹ (by rw [hS, hb']; exact hb)
  refine ⟨m⁻¹, inv_mem hm, ?_⟩
  rw [← hb', hmeq]
  group

theorem not_coprime_orderOf_of_mem_cyclicTIset [Finite G] {M E W₁ W₂ : Subgroup G}
    (hc : IsWitnessedPConfiguration M E W₁ W₂) {v : G} (hv : v ∈ cyclicTIset W₁ W₂) :
    ¬ (orderOf v).Coprime (Nat.card ↥W₁) := by
  obtain ⟨hvW, hvW₁, hvW₂⟩ := mem_cyclicTIset.1 hv
  obtain ⟨w₁, hw₁, w₂, hw₂, rfl⟩ : v ∈ (W₁ : Set G) * (W₂ : Set G) := by
    rw [← hc.coe_sup_W₁_W₂]; exact hvW
  have hw₁1 : w₁ ≠ 1 := fun h => hvW₂ (by simpa [h] using hw₂)
  have hd₁ : orderOf w₁ ∣ Nat.card ↥W₁ := orderOf_dvd_natCard_of_mem hw₁
  have hw₂M : w₂ ∈ (⁅M, M⁆ : Subgroup G) := hc.hallCore_le_commutator (hc.le_hallCore_W₂ hw₂)
  have hcop12 : (orderOf w₁).Coprime (orderOf w₂) :=
    Nat.Coprime.coprime_dvd_left hd₁ (Nat.Coprime.coprime_dvd_right
      (orderOf_dvd_natCard_of_mem hw₂M) hc.coprime_natCard_W₁_natCard_commutator)
  have hord : orderOf (w₁ * w₂) = orderOf w₁ * orderOf w₂ :=
    (hc.commute_W₁_W₂ hw₁ hw₂).orderOf_mul_eq_mul_orderOf_of_coprime hcop12
  intro hcop
  have hdvd : orderOf w₁ ∣ orderOf (w₁ * w₂) := hord ▸ Dvd.intro _ rfl
  exact hw₁1 (orderOf_eq_one_iff.1
    (Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left hdvd hcop) hd₁))

theorem not_isConj_mixedConj_commutator [Finite G] {M E W₁ W₂ : Subgroup G}
    (hc : IsWitnessedPConfiguration M E W₁ W₂) {a b : G}
    (ha : a ∈ Prep06.mixedConj M W₁ W₂) (hb : b ∈ (⁅M, M⁆ : Subgroup G)) : ¬ IsConj a b := by
  intro hab
  obtain ⟨m, hm, v, hv, rfl⟩ := mem_mixedConj.1 ha
  have hva : IsConj v (m⁻¹ * v * m) := isConj_iff.2 ⟨m⁻¹, by group⟩
  refine not_coprime_orderOf_of_mem_cyclicTIset hc hv ?_
  rw [orderOf_eq_of_isConj (hva.trans hab)]
  exact Nat.Coprime.coprime_dvd_left (orderOf_dvd_natCard_of_mem hb)
    hc.coprime_natCard_W₁_natCard_commutator.symm

theorem notMem_sdiff_of_mem_mixedConj [Finite G] {M E W₁ W₂ : Subgroup G}
    (hc : IsWitnessedPConfiguration M E W₁ W₂) {a : G} (ha : a ∈ Prep06.mixedConj M W₁ W₂) :
    a ∉ ((⁅M, M⁆ : Subgroup G) : Set G) \ {1} :=
  fun h => not_isConj_mixedConj_commutator hc ha h.1 (IsConj.refl a)

theorem dadeT_of_mem_mixedConj [Finite G] {M E W₁ W₂ : Subgroup G}
    (hc : IsWitnessedPConfiguration M E W₁ W₂) {a : G} (ha : a ∈ Prep06.mixedConj M W₁ W₂) :
    Prep06.dadeT M a = ⊥ :=
  Prep06.dadeT_of_notMem (notMem_sdiff_of_mem_mixedConj hc ha)

theorem centralizer_le_M_of_mem_mixedConj [Finite G] {M E W₁ W₂ : Subgroup G}
    (hc : IsWitnessedPConfiguration M E W₁ W₂) {a : G} (ha : a ∈ Prep06.mixedConj M W₁ W₂) :
    centralizer ({a} : Set G) ≤ M := by
  obtain ⟨m, hm, v, hv, rfl⟩ := mem_mixedConj.1 ha
  intro g hg
  have hmg : m * g * m⁻¹ ∈ M := hc.le_M_sup_W₁_W₂
    (centralizer_le_of_isTIWithNormalizer hc.isTIWithNormalizer_cyclicTIset hv
      (mem_centralizer_conj hg))
  have he : g = m⁻¹ * (m * g * m⁻¹) * m := by group
  rw [he]
  exact mul_mem (mul_mem (inv_mem hm) hmg) hm

theorem dadeA0_subset [Finite G] {M E W₁ W₂ : Subgroup G}
    (hc : IsWitnessedPConfiguration M E W₁ W₂) :
    Prep06.dadeA0 M W₁ W₂ ⊆ (M : Set G) \ {1} := by
  rw [Prep06.dadeA0_eq]
  refine Set.union_subset (fun x hx => ⟨Subgroup.commutator_le_self M hx.1, hx.2⟩) ?_
  intro x hx
  refine ⟨mixedConj_subset hc.le_M_sup_W₁_W₂ hx, fun h => ?_⟩
  exact one_notMem_mixedConj M W₁ W₂ (by rw [← Set.mem_singleton_iff.1 h]; exact hx)

theorem dadeA0_conj_mem {M W₁ W₂ : Subgroup G} {a : G} (ha : a ∈ Prep06.dadeA0 M W₁ W₂)
    {x : G} (hx : x ∈ M) : x * a * x⁻¹ ∈ Prep06.dadeA0 M W₁ W₂ := by
  rw [Prep06.dadeA0_eq] at ha ⊢
  rcases ha with ha | ha
  · refine Or.inl ⟨?_, fun h => ha.2 ?_⟩
    · have hMn := (Subgroup.normalizer_commutator_ge_left M M) hx
      rw [Subgroup.mem_normalizer_iff] at hMn
      exact (hMn a).1 ha.1
    · have he : a = x⁻¹ * (x * a * x⁻¹) * x := by group
      rw [Set.mem_singleton_iff, he, Set.mem_singleton_iff.1 h]
      simp
  · exact Or.inr (mixedConj_conj_mem ha hx)

open scoped Classical in
theorem dadeTau_isometry_clauses [Fintype G] {M W₁ W₂ : Subgroup G}
    (hD : IsDadeData M (Prep06.dadeA0 M W₁ W₂) (Prep06.dadeT M))
    (f g : ↥M → ℂ) (hf : f ∈ classFun ↥M) (hg : g ∈ classFun ↥M)
    (hf0 : ∀ x : ↥M, (x : G) ∉ Prep06.dadeA0 M W₁ W₂ → f x = 0)
    (hg0 : ∀ x : ↥M, (x : G) ∉ Prep06.dadeA0 M W₁ W₂ → g x = 0) :
    Prep06.dadeTau M W₁ W₂ (f + g)
        = Prep06.dadeTau M W₁ W₂ f + Prep06.dadeTau M W₁ W₂ g ∧
      (∀ c : ℂ, Prep06.dadeTau M W₁ W₂ (c • f) = c • Prep06.dadeTau M W₁ W₂ f) ∧
      cfInner (Prep06.dadeTau M W₁ W₂ f) (Prep06.dadeTau M W₁ W₂ g) = cfInner f g ∧
      (f ∈ virtualChars ↥M → Prep06.dadeTau M W₁ W₂ f ∈ virtualChars G) ∧
      Prep06.dadeTau M W₁ W₂ f ∈ classFun G := by
  have hfd : f ∈ dadeDomain M (Prep06.dadeA0 M W₁ W₂) := mem_dadeDomain.2 ⟨hf, hf0⟩
  have hgd : g ∈ dadeDomain M (Prep06.dadeA0 M W₁ W₂) := mem_dadeDomain.2 ⟨hg, hg0⟩
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp only [Prep06.dadeTau_eq]
    exact dadeMapFun_add M (Prep06.dadeA0 M W₁ W₂) (Prep06.dadeT M) f g
  · intro c
    simp only [Prep06.dadeTau_eq]
    exact dadeMapFun_smul M (Prep06.dadeA0 M W₁ W₂) (Prep06.dadeT M) c f
  · simp only [Prep06.dadeTau_eq]
    exact PrimeDadeSubcoherence.cfInner_dadeMapFun hD hfd hgd
  · intro hfv
    simp only [Prep06.dadeTau_eq]
    exact mem_virtualChars_of_mem_span_Irr
      (PrimeDadeSubcoherence.dadeMapFun_mem_span_Irr hD hfd (virtualChars_le_span_Irr hfv))
  · have h := (dadeMap hD ⟨f, hfd⟩).2
    rw [coe_dadeMap hD ⟨f, hfd⟩] at h
    simpa only [Prep06.dadeTau_eq] using h

theorem isDadeData_dadeA0
    (h₁ : Statements.FNI_p_configuration_kappa_factors.{u})
    (h₂ : Statements.FPF_non_type_i_sigma_core_identities.{u})
    (h₃ : Statements.FTS_canonical_signalizer_full_support_coprimality.{u})
    (h₄ : Statements.FTS_canonical_signalizer_structure.{u})
    [Fintype G] (hG : Prep06.IsMinimalOddSimple G)
    {M U W₁ W₂ : Subgroup G} (hM : IsCoatom M)
    (htype : IsTypeIII M ∨ IsTypeIV M ∨ IsTypeV M)
    (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    IsDadeData M (Prep06.dadeA0 M W₁ W₂) (Prep06.dadeT M) := by
  classical
  have hamb7 : IsFTAmbient G :=
    { isSimpleGroup := hG.simple, not_isMulCommutative := hG.nonabelian,
      odd_natCard := hG.odd, isSolvable := hG.solvable }
  have hamb5 : CFSG.FeitThompson.Prep05.IsMinimalSimpleOdd G :=
    { odd_natCard := hG.odd, isSimpleGroup := hG.simple,
      not_isMulCommutative := hG.nonabelian, isSolvable_of_ne_top := hG.solvable }
  have hamb4 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    { odd_natCard := hG.odd, isSimpleGroup := hG.simple,
      not_isMulCommutative := hG.nonabelian, isSolvable_of_ne_top := hG.solvable }
  have hS : sigmaCore M = ⁅M, M⁆ := (h₂ G hamb5 M hM).2 htype
  have hkappa : (kappaPrimes M).Nonempty := (h₁ G hamb4 M U W₁ W₂ hM hc).1
  have hcoreU : ∀ a ∈ ((⁅M, M⁆ : Subgroup G) : Set G) \ {1}, a ∈ sigmaSupport G := by
    intro a ha
    exact mem_sigmaSupport.2 ⟨M, hM, hS ▸ ha.1, by simpa using ha.2⟩
  refine
    { subset_sdiff := dadeA0_subset hc
      conj_mem := fun {a} ha {x} hx => dadeA0_conj_mem ha hx
      fusion := ?_
      le_centralizer := ?_
      normal_subgroupOf := ?_
      inf_eq_bot := ?_
      mul_eq := ?_
      coprime_card := ?_ }
  ·
    intro a ha b hb hab
    rw [Prep06.dadeA0_eq] at ha hb
    rcases ha with ha | ha
    · rcases hb with hb | hb
      ·
        exact exists_mem_conj_eq_of_mem_commutator h₄ hG hM hS ha.1 hb.1 hab
      ·
        exact absurd hab.symm (not_isConj_mixedConj_commutator hc hb ha.1)
    · rcases hb with hb | hb
      ·
        exact absurd hab (not_isConj_mixedConj_commutator hc ha hb.1)
      ·
        exact exists_mem_conj_eq_of_mem_mixedConj hc ha hb hab
  ·
    intro a ha
    rw [Prep06.dadeA0_eq] at ha
    rcases ha with ha | ha
    · rw [Prep06.dadeT_of_mem ha]; exact sigmaSignalizer_le_centralizer a
    · rw [dadeT_of_mem_mixedConj hc ha]; exact bot_le
  ·
    intro a ha
    rw [Prep06.dadeA0_eq] at ha
    rcases ha with ha | ha
    · rw [Prep06.dadeT_of_mem ha]; exact (h₄ G hamb7 a (hcoreU a ha)).1
    · rw [dadeT_of_mem_mixedConj hc ha, Subgroup.bot_subgroupOf]; infer_instance
  ·
    intro a ha
    rw [Prep06.dadeA0_eq] at ha
    rcases ha with ha | ha
    · rw [Prep06.dadeT_of_mem ha]
      exact ((h₄ G hamb7 a (hcoreU a ha)).2.2.2.2.1 M
        (mem_sigmaSupportingMaximals.2 ⟨hM, hS ▸ ha.1⟩)).1.inf_eq_bot
    · rw [dadeT_of_mem_mixedConj hc ha]; exact bot_inf_eq _
  ·
    intro a ha
    rw [Prep06.dadeA0_eq] at ha
    rcases ha with ha | ha
    · rw [Prep06.dadeT_of_mem ha]
      exact (((h₄ G hamb7 a (hcoreU a ha)).2.2.2.2.1 M
        (mem_sigmaSupportingMaximals.2 ⟨hM, hS ▸ ha.1⟩)).1.coe_eq_mul).symm
    · rw [dadeT_of_mem_mixedConj hc ha]
      have hle : centralizer ({a} : Set G) ≤ M := centralizer_le_M_of_mem_mixedConj hc ha
      have hinf : M ⊓ centralizer ({a} : Set G) = centralizer ({a} : Set G) :=
        inf_eq_right.2 hle
      rw [hinf]
      simp
  ·
    intro a ha b hb
    rw [Prep06.dadeA0_eq] at ha
    rcases ha with ha | ha
    · rw [Prep06.dadeT_of_mem ha]
      exact Nat.Coprime.coprime_dvd_right
        (Subgroup.card_dvd_of_le (inf_le_left : M ⊓ centralizer ({b} : Set G) ≤ M))
        ((h₃ G hamb7 M hM).2 hkappa a (hS ▸ ha.1) (by simpa using ha.2))
    · rw [dadeT_of_mem_mixedConj hc ha]
      simp [Nat.Coprime]

open scoped Classical in
theorem FPF_type_iii_v_extended_dade_support
    (h₁ : Statements.FNI_p_configuration_kappa_factors.{u})
    (h₂ : Statements.FPF_non_type_i_sigma_core_identities.{u})
    (h₃ : Statements.FTS_canonical_signalizer_full_support_coprimality.{u})
    (h₄ : Statements.FTS_canonical_signalizer_structure.{u}) :
    Statements.FPF_type_iii_v_extended_dade_support.{u} := by
  intro G _ _ hG M U W₁ W₂ hM htype hc
  have hD : IsDadeData M (Prep06.dadeA0 M W₁ W₂) (Prep06.dadeT M) :=
    isDadeData_dadeA0 h₁ h₂ h₃ h₄ hG hM htype hc
  refine ⟨hD.subset_sdiff, ?_, ?_, hD, ?_⟩
  ·
    intro a ha m hm
    simpa using hD.conj_mem ha (inv_mem hm)
  ·
    intro a ha b hb hab
    obtain ⟨x, hx, hxab⟩ := hD.fusion ha hb hab
    exact ⟨x⁻¹, inv_mem hx, by simpa using hxab⟩
  ·
    intro f g hf hg hf0 hg0
    exact dadeTau_isometry_clauses hD f g hf hg hf0 hg0

end

end CFSG.FeitThompson.Proofs
