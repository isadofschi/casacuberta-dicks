/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SharedRankTwoControlledNoncentralLine.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaResidualLocalNormalizer
import CFSG.FeitThompson.Local.MaximalPlaneDerivedNormalComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonuniqueLinesAlphaCoreTrivial
import CFSG.FeitThompson.Local.NormalProductCoprimeNormalizerFactorization
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeCubeCentralizerCompetingMaximum
import CFSG.FeitThompson.Local.PrimeCubeNonabelianCommutatorCentre
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SharedRankTwoDerivedFactorAlpha
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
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
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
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
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson.Prep08
  Subgroup Pointwise

universe u

variable {G : Type u} [Group G]

theorem normalizer_inf_le_of_normal_product [Finite G] {M T D Z : Subgroup G}
    (hsolv : Group.IsSolvable ↥M) (hDM : D ≤ M) (hMD : M ≤ normalizer (D : Set G))
    (hprod : (M : Set G) = (D : Set G) * ((M ⊓ T : Subgroup G) : Set G))
    (hZMT : Z ≤ M ⊓ T) (hcop : Nat.Coprime (Nat.card ↥D) (Nat.card ↥Z))
    (hCDZ : D ⊓ centralizer (Z : Set G) ≤ T) :
    normalizer (Z : Set G) ⊓ M ≤ T := by
  have := hsolv
  have hZM : Z ≤ M := hZMT.trans inf_le_left
  have hDnormal : (D.subgroupOf M).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hDM).2 hMD
  have hMsup : M ≤ D ⊔ (M ⊓ T) := by
    intro x hx
    have hx' : x ∈ (D : Set G) * ((M ⊓ T : Subgroup G) : Set G) := by rw [← hprod]; exact hx
    obtain ⟨d, hd, y, hy, rfl⟩ := hx'
    exact Subgroup.mul_mem_sup hd hy
  have hDJ : D.subgroupOf M ⊔ (M ⊓ T).subgroupOf M = ⊤ := by
    rw [← Subgroup.subgroupOf_sup hDM inf_le_left, Subgroup.subgroupOf_eq_top]
    exact hMsup
  have hcop' : Nat.Coprime (Nat.card ↥(D.subgroupOf M)) (Nat.card ↥(Z.subgroupOf M)) := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hDM).toEquiv,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hZM).toEquiv]
    exact hcop
  have hform := CFSG.FeitThompson.normalizer_eq_inf_centralizer_sup_inf_normalizer
    (D := D.subgroupOf M) (J := (M ⊓ T).subgroupOf M) (U := Z.subgroupOf M) hDJ
    (Subgroup.comap_mono hZMT) hcop'
  intro x hx
  obtain ⟨hxN, hxM⟩ := Subgroup.mem_inf.1 hx
  have h1 : (⟨x, hxM⟩ : ↥M) ∈ normalizer ((Z.subgroupOf M : Subgroup ↥M) : Set ↥M) :=
    (mem_normalizer_subgroupOf_iff hZM ⟨x, hxM⟩).2 hxN
  rw [hform] at h1
  have hle : (D.subgroupOf M ⊓ centralizer ((Z.subgroupOf M : Subgroup ↥M) : Set ↥M))
      ⊔ ((M ⊓ T).subgroupOf M ⊓ normalizer ((Z.subgroupOf M : Subgroup ↥M) : Set ↥M))
      ≤ T.subgroupOf M := by
    refine sup_le (fun y hy => ?_) (le_trans inf_le_left (Subgroup.comap_mono inf_le_right))
    obtain ⟨hyD, hyC⟩ := Subgroup.mem_inf.1 hy
    exact Subgroup.mem_subgroupOf.2 (hCDZ (Subgroup.mem_inf.2
      ⟨Subgroup.mem_subgroupOf.1 hyD, (mem_centralizer_subgroupOf_iff hZM y).1 hyC⟩))
  exact Subgroup.mem_subgroupOf.1 (hle h1)

theorem isUniqueMaximalOvergroup_of_forall_eq [Finite G] {p : ℕ} (hp : p.Prime)
    (hsimple : IsSimpleGroup G) (hnab : ¬ IsMulCommutative G) {M A₀ : Subgroup G}
    (hM : IsCoatom M) (hcard : Nat.card ↥A₀ = p)
    (hno : ∀ K : Subgroup G, IsCoatom K → normalizer (A₀ : Set G) ≤ K → K = M) :
    IsUniqueMaximalOvergroup (normalizer (A₀ : Set G)) M := by
  have := hsimple
  have hA₀ : A₀ ≠ ⊥ := fun h => by
    rw [h] at hcard; simp at hcard; exact hp.one_lt.ne' hcard.symm
  have hpg : IsPGroup p ↥A₀ := IsPGroup.of_card (n := 1) (by rw [hcard, pow_one])
  have hlt : normalizer (A₀ : Set G) < ⊤ := normalizer_lt_top_of_isPGroup hnab hp hA₀ hpg
  obtain ⟨N, hN, hNle⟩ := exists_isCoatom_ge_of_ne_top hlt.ne
  exact ⟨hM, (hno N hN hNle) ▸ hNle, fun K hK hKle => hno K hK hKle⟩

theorem alphaCoreOf_eq_alphaCoreIn [Finite G] (M : Subgroup G) :
    alphaCoreOf M = _root_.CFSG.FeitThompson.alphaCoreIn M := by
  rw [alphaCoreOf, _root_.CFSG.FeitThompson.alphaCoreIn_eq]

theorem exists_line_forall_isCoatom_eq [Finite G]
    (h₄ : Statements.FTS_nonunique_line_centralizer_bounds.{u})
    (hG : IsMinimalSimpleOddOrder G) {p : ℕ} (hp : p.Prime) {M A : Subgroup G} (hM : IsCoatom M)
    (hAM : A ≤ M) (hA : IsPlaneAt p A) (hB : alphaCoreOf M ≠ ⊥) :
    ∃ A₀ ≤ A, Nat.card ↥A₀ = p ∧
      ∀ K : Subgroup G, IsCoatom K → normalizer (A₀ : Set G) ≤ K → K = M := by
  have key : ¬ ∀ Y ≤ A, Nat.card ↥Y = p →
      ∃ T : Subgroup G, IsCoatom T ∧ T ≠ M ∧ normalizer ((Y : Subgroup G) : Set G) ≤ T := by
    intro hall
    exact hB (FTS_nonunique_lines_alpha_core_trivial h₄ G hG M A p ⟨hM, hp, hAM, hA, hall⟩).1
  by_contra hcon
  refine key fun Y hY hYcard => ?_
  by_contra hno
  refine hcon ⟨Y, hY, hYcard, fun K hK hKle => ?_⟩
  by_contra hKM
  exact hno ⟨K, hK, hKM, hKle⟩

theorem FNI_shared_rank_two_controlled_noncentral_line
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₃ : Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₄ : Statements.FTS_nonunique_line_centralizer_bounds.{u})
    (h₅ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FNI_shared_rank_two_controlled_noncentral_line.{u} := by
  intro G _ _ hG p M T R Q A hM hT hMT hp hpodd hRMT hRnab hRsyl hrank hNR hQR hQnab hQcard
    hQexp hAQ hAplane
  have hfact := Fact.mk hp
  have hGmin : IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  obtain ⟨hDM, hMD, hpD, hprod, hBne⟩ :=
    FNI_shared_rank_two_derived_factor_and_alpha h₁ h₂ G hG p M T R hM hT hMT hp hpodd hRMT
      hRnab hRsyl hrank hNR
  set D : Subgroup G := _root_.CFSG.FeitThompson.pComplCoreIn p (⁅M, M⁆ : Subgroup G) with hDdef
  set Z : Subgroup G := Q ⊓ centralizer (Q : Set G) with hZdef
  have hQMT : Q ≤ M ⊓ T := hQR.trans hRMT
  have hcopD : Nat.Coprime (Nat.card ↥D) p := (hp.coprime_iff_not_dvd.2 hpD).symm
  have hZcard : Nat.card ↥Z = p := by
    rw [hZdef, ← map_center_subtype, Subgroup.card_subtype]
    exact card_center_of_card_eq_prime_cube hp hQcard hQnab
  have hZMT : Z ≤ M ⊓ T := (hZdef ▸ inf_le_left : Z ≤ Q).trans hQMT
  have hCDZ : D ⊓ centralizer (Z : Set G) ≤ T :=
    FNI_prime_cube_centralizer_in_competing_maximum h₁ h₃ h₄ h₅ G hG p M T Q D hM hT hp hpodd
      hQMT hQnab hQcard hQexp hDM hMD hcopD
  have hNMZ : normalizer (Z : Set G) ⊓ M ≤ T :=
    normalizer_inf_le_of_normal_product (hG.isSolvable_of_ne_top M hM.1) hDM hMD hprod hZMT
      (by rw [hZcard]; exact hcopD) hCDZ
  have hZnot : ¬ IsUniqueMaximalOvergroup (normalizer (Z : Set G)) M := fun hu =>
    hMT (hu.eq_of_isCoatom hT (le_trans (le_inf le_rfl hu.le) hNMZ)).symm
  have hAM : A ≤ M := (hAQ.trans hQMT).trans inf_le_left
  have hAplane : IsPlaneAt p A := by
    refine ⟨?_, hAplane.natCard'⟩
    rw [isElementaryAbelian_iff_isElementaryAbelianSubgroup]
    exact hAplane.isElementaryAbelianSubgroup
  obtain ⟨A₀, hA₀A, hA₀card, hA₀no⟩ :=
    exists_line_forall_isCoatom_eq h₄ hGmin hp hM hAM hAplane
      (by rw [alphaCoreOf_eq_alphaCoreIn]; exact hBne)
  have hA₀ := isUniqueMaximalOvergroup_of_forall_eq hp hG.isSimpleGroup
    hG.not_isMulCommutative hM hA₀card hA₀no
  exact ⟨A₀, hA₀A, hA₀card, fun hEq => hZnot (hEq ▸ hA₀), hA₀⟩

end

end CFSG.FeitThompson.Proofs
