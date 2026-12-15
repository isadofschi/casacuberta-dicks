/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/MaximalSubgroupTypeDichotomy.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.ProductSubgroupsCardinality
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FiveTypeLocalClassification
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
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.ConjugationTransportsDadeSignalizers
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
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
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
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
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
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
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Std.Tactic.BVDecide.Normalize.Prop

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup Pointwise
open CFSG.FeitThompson

universe u

variable {G : Type u} [Group G]

theorem centralizerWithin_eq_inf (X Y : Subgroup G) :
    centralizerWithin X Y = X ⊓ centralizer (Y : Set G) := (rfl)

theorem sup_eq_and_disjoint_of_isHallPiSubgroup [Finite G] {π : Set ℕ} {M K N : Subgroup G}
    (hKM : K ≤ M) (hNM : N ≤ M) (hnorm : K ≤ normalizer (N : Set G))
    (hHall : IsHallPiSubgroup π (K.subgroupOf M))
    (hcard : Nat.card ↥M = Nat.card ↥N * Nat.card ↥K) :
    N ⊔ K = M ∧ Disjoint N K := by
  have hidx : (K.subgroupOf M).index = Nat.card ↥N := by
    have h := Subgroup.card_mul_index (K.subgroupOf M)
    rw [natCard_subgroupOf hKM] at h
    have h2 : Nat.card ↥K * (K.subgroupOf M).index = Nat.card ↥K * Nat.card ↥N := by
      rw [h, hcard, Nat.mul_comm]
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h2
  have hcop : Nat.Coprime (Nat.card ↥K) (Nat.card ↥N) := by
    have h := hHall.coprime_natCard_index
    rwa [natCard_subgroupOf hKM, hidx] at h
  have hinf : N ⊓ K = ⊥ := by
    have hd1 : Nat.card ↥(N ⊓ K) ∣ Nat.card ↥K := Subgroup.card_dvd_of_le inf_le_right
    have hd2 : Nat.card ↥(N ⊓ K) ∣ Nat.card ↥N := Subgroup.card_dvd_of_le inf_le_left
    exact Subgroup.card_eq_one.1 ((Nat.Coprime.coprime_dvd_left hd1 hcop).eq_one_of_dvd hd2)
  have hcoe : ((N ⊔ K : Subgroup G) : Set G) = (N : Set G) * (K : Set G) :=
    Subgroup.coe_mul_of_right_le_normalizer_left _ _ hnorm
  refine ⟨?_, disjoint_iff.2 hinf⟩
  have hset : Nat.card ↥(N ⊔ K : Subgroup G) = Nat.card ↥M := by
    have h := natCard_mul_mul_natCard_inf N K
    rw [hinf, ← hcoe] at h
    simpa [hcard] using h
  exact Subgroup.eq_of_le_of_card_ge (sup_le hNM hKM) (le_of_eq hset.symm)

theorem sup_commutator_eq_of_isHall [Finite G] {M W : Subgroup G} (hWM : W ≤ M)
    (hHall : IsHallPiSubgroup (kappaPrimes M) (W.subgroupOf M))
    (hcard : Nat.card ↥M = Nat.card ↥(⁅M, M⁆ : Subgroup G) * Nat.card ↥W) :
    ⁅M, M⁆ ⊔ W = M ∧ Disjoint (⁅M, M⁆ : Subgroup G) W :=
  sup_eq_and_disjoint_of_isHallPiSubgroup hWM (Subgroup.commutator_le_self M)
    (le_normalizer_commutator_self (le_trans hWM Subgroup.le_normalizer)) hHall hcard

theorem natCard_eq_natCard_commutator_mul [Finite G] {M K U : Subgroup G}
    (h : IsLocalKappaSetup M K U)
    (hprod : ((⁅M, M⁆ : Subgroup G) : Set G) = (sigmaCore M : Set G) * (U : Set G)) :
    Nat.card ↥M = Nat.card ↥(⁅M, M⁆ : Subgroup G) * Nat.card ↥K := by
  have hinf : sigmaCore M ⊓ U = ⊥ :=
    le_bot_iff.1 (le_trans (inf_le_inf_left _ le_sup_left)
      (le_of_eq h.semidirect_M.inf_eq_bot))
  have hq := natCard_mul_mul_natCard_inf (sigmaCore M) U
  rw [hinf, ← hprod] at hq
  simp only [Subgroup.card_bot, mul_one] at hq
  have hq' : Nat.card ↥(⁅M, M⁆ : Subgroup G) = Nat.card ↥(sigmaCore M) * Nat.card ↥U := by
    simpa using hq
  rw [CFSG.FeitThompson.Proofs.natCard_eq_of_isLocalKappaSetup h, hq', mul_assoc]

theorem natCard_eq_of_isHallPiSubgroupOf [Finite G] {π : Set ℕ} {A B M : Subgroup G}
    (hA : IsHallPiSubgroupOf π A M) (hB : IsHallPiSubgroupOf π B M) :
    Nat.card ↥A = Nat.card ↥B := by
  have h := CFSG.FeitThompson.Proofs.natCard_eq_of_isHallPiSubgroup hA.2 hB.2
  rwa [natCard_subgroupOf hA.1, natCard_subgroupOf hB.1] at h

theorem conj_smul_conjSubgroup (Y : Subgroup G) (g : G) :
    MulAut.conj g • conjSubgroup Y g = Y := by
  ext x
  rw [mem_conj_smul_iff, mem_conjSubgroup]
  refine ⟨?_, fun hx => ⟨x, hx, rfl⟩⟩
  rintro ⟨y, hy, hyx⟩
  exact mul_left_cancel (mul_right_cancel hyx) ▸ hy

theorem kappaPrimes_nonempty_of_ne_bot [Finite G] {M K : Subgroup G} (hKM : K ≤ M)
    (hHall : IsHallPiSubgroup (kappaPrimes M) (K.subgroupOf M)) (hKbot : K ≠ ⊥) :
    (kappaPrimes M).Nonempty := by
  rcases Set.eq_empty_or_nonempty (kappaPrimes M) with hemp | h
  · refine absurd (Subgroup.card_eq_one.1 ?_) hKbot
    have h1 : (Nat.card ↥(K.subgroupOf M)).primeFactors = ∅ := by
      ext p
      simp only [Finset.notMem_empty, iff_false]
      intro hp
      have hmem := isPiSubgroup_iff.1 hHall.isPiSubgroup p hp
      rw [hemp] at hmem
      exact hmem
    rcases Nat.primeFactors_eq_empty.1 h1 with h | h
    · exact absurd h Nat.card_pos.ne'
    · rwa [natCard_subgroupOf hKM] at h
  · exact h

theorem typeIIToV_of_existsUnique_localTypes [Finite G] {M : Subgroup G}
    (h : ∃! i : Fin 5, localTypes M i) (hI : ¬ IsTypeI M) :
    IsTypeII M ∨ IsTypeIII M ∨ IsTypeIV M ∨ IsTypeV M := by
  obtain ⟨i, hi, -⟩ := h
  fin_cases i
  · exact absurd hi hI
  · exact Or.inl hi
  · exact Or.inr (Or.inl hi)
  · exact Or.inr (Or.inr (Or.inl hi))
  · exact Or.inr (Or.inr (Or.inr hi))

theorem exists_isLocalKappaSetup [Finite G]
    (h₁ : CFSG.FeitThompson.Statements.FBG_kappa_complement_structure.{u})
    (hamb : IsFBGAmbient G) {M : Subgroup G} (hM : IsCoatom M) :
    ∃ K U : Subgroup G, IsLocalKappaSetup M K U ∧ IsCyclic ↥K := by
  obtain ⟨K, U, hKM, hcyc, hhall, hUM, hsemiM, hsemiUK, -, -⟩ := h₁ G hamb M hM
  exact ⟨K, U, ⟨hM, hKM, hhall, hUM, hsemiUK.right_le_normalizer, hsemiM, hsemiUK⟩, hcyc⟩

theorem isOddOrderMinimalSimple_of_isFBGAmbient [Finite G] (hamb : IsFBGAmbient G) :
    IsOddOrderMinimalSimple G :=
  ⟨hamb.odd_natCard, hamb.isSimpleGroup, hamb.not_isMulCommutative, hamb.isSolvable⟩

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup
  Pointwise

universe u

theorem FBG_maximal_type_dichotomy
    (h₁ : Statements.FBG_kappa_complement_structure.{u})
    (h₂ : Statements.FBG_local_inertia_and_exponent_complement.{u})
    (h₃ : Statements.FBG_local_nilpotent_hall_core.{u})
    (h₄ : Statements.FBG_local_p_core_centralizer.{u})
    (h₅ : Statements.FBG_local_p_nontrivial_U_case.{u})
    (h₆ : Statements.FBG_local_p_trivial_U_alternative.{u})
    (h₇ : Statements.FBG_local_type_I_alternative.{u})
    (h₈ : Statements.FBG_paired_local_geometry.{u}) :
    Statements.FBG_maximal_type_dichotomy.{u} := by
  intro G _ _ hamb
  have hFin : Fintype G := Fintype.ofFinite G
  have hoo : IsOddOrderMinimalSimple G := isOddOrderMinimalSimple_of_isFBGAmbient hamb
  have hcls := Proofs.FBG_five_type_local_classification.{u} h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ G hamb
  refine ⟨hcls.1, ?_⟩
  by_cases hall : ∀ M : Subgroup G, IsCoatom M → IsTypeI M
  · exact Or.inl hall
  refine Or.inr ?_
  simp only [not_forall] at hall
  obtain ⟨M, hM, hMI⟩ := hall
  obtain ⟨K, U, hsetup, hKcyc⟩ := exists_isLocalKappaSetup h₁ hamb hM
  have hKbot : K ≠ ⊥ := fun hk => hMI ((hcls.2 M K U hsetup).1.2 hk)
  obtain ⟨hKstarbot, hKstarcyc, -, -, hM'prod, -⟩ := h₄ G hamb M K U hsetup hKbot
  obtain ⟨Ms, hMs, hMsne, hKstarhall, -, hinf, hdir, hcycW, hTI, hexh, hlast⟩ :=
    h₈ G hoo M hM K U ⟨hsetup.le_M_K, hsetup.hall_K⟩ hsetup.le_M_U hsetup.semidirect_M
      hsetup.semidirect_UK hsetup.le_normalizer_U hKbot (centralizerWithin (sigmaCore M) K)
      (centralizerWithin_eq_inf _ _)
  obtain ⟨K', U', hsetup', -⟩ := exists_isLocalKappaSetup h₁ hamb hMs
  have hcardK' : Nat.card ↥K' = Nat.card ↥(centralizerWithin (sigmaCore M) K) :=
    natCard_eq_of_isHallPiSubgroupOf ⟨hsetup'.le_M_K, hsetup'.hall_K⟩ hKstarhall
  have hK'bot : K' ≠ ⊥ := by
    intro h
    refine hKstarbot (Subgroup.card_eq_one.1 ?_)
    rw [← hcardK', h, Subgroup.card_bot]
  obtain ⟨-, -, -, -, hMs'prod, -⟩ := h₄ G hamb Ms K' U' hsetup' hK'bot
  refine ⟨M, Ms, K, centralizerWithin (sigmaCore M) K, ?_⟩
  have hsupM := sup_commutator_eq_of_isHall hsetup.le_M_K hsetup.hall_K
    (natCard_eq_natCard_commutator_mul hsetup hM'prod)
  have hsupMs := sup_commutator_eq_of_isHall hKstarhall.1 hKstarhall.2
    (by rw [natCard_eq_natCard_commutator_mul hsetup' hMs'prod, hcardK'])
  refine
  { odd_natCard := hamb.odd_natCard
    isSimpleGroup := hamb.isSimpleGroup
    not_isMulCommutative := hamb.not_isMulCommutative
    isSolvable := hamb.isSolvable
    isCoatom_left := hM
    isCoatom_right := hMs
    ne := fun h => hMsne 1 (by rw [← h, conjSubgroup_one])
    ne_bot_left := hKbot
    ne_bot_right := hKstarbot
    isCyclic_left := hKcyc
    isCyclic_right := hKstarcyc
    isInternalDirectProduct := hinf ▸ hdir
    isCyclic_sup := hinf ▸ hcycW
    sup_commutator_left := hsupM.1
    disjoint_commutator_left := hsupM.2
    sup_commutator_right := hsupMs.1
    disjoint_commutator_right := hsupMs.2
    inf_eq := hinf
    isTIWithNormalizer := hinf ▸ hTI
    typeIIToV_left := typeIIToV_of_existsUnique_localTypes (hcls.1 M hM) hMI
    typeIIToV_right := typeIIToV_of_existsUnique_localTypes (hcls.1 Ms hMs)
      (fun h => hK'bot ((hcls.2 Ms K' U' hsetup').1.1 h))
    typeII := ?_
    conj_of_not_isTypeI := ?_ }
  · rcases hlast with hU | ⟨K'', U'', hK''hall, hU''Ms, hsemi1, hsemi2, hnorm2, hU''bot⟩
    · exact Or.inl ((hcls.2 M K U hsetup).2.1.2 ⟨hKbot, hU⟩)
    · have hsetup'' : IsLocalKappaSetup Ms K'' U'' :=
        ⟨hMs, hK''hall.1, hK''hall.2, hU''Ms, hnorm2, hsemi1, hsemi2⟩
      refine Or.inr ((hcls.2 Ms K' U' hsetup').2.1.2 ⟨hK'bot, ?_⟩)
      exact fun h => hU''bot
        ((CFSG.FeitThompson.Proofs.eq_bot_U_iff_of_isLocalKappaSetup hsetup' hsetup'').1 h)
  · intro L hL hLI
    obtain ⟨KL, UL, hsetupL, -⟩ := exists_isLocalKappaSetup h₁ hamb hL
    have hKLbot : KL ≠ ⊥ := fun hk => hLI ((hcls.2 L KL UL hsetupL).1.2 hk)
    have hκL := kappaPrimes_nonempty_of_ne_bot hsetupL.le_M_K hsetupL.hall_K hKLbot
    rcases hexh L hL hκL with ⟨g, hg⟩ | ⟨g, hg⟩
    · exact Or.inl ⟨g, by rw [hg, conj_smul_conjSubgroup]⟩
    · exact Or.inr ⟨g, by rw [hg, conj_smul_conjSubgroup]⟩

end

end CFSG.FeitThompson.Proofs
