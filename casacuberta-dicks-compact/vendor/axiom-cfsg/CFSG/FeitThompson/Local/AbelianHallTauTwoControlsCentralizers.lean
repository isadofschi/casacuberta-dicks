/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/AbelianHallTauTwoControlsCentralizers.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.FreeActionKernelGrowthProperInvariant
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.InvariantHallPiSubgroupExtension
import CFSG.FeitThompson.Local.KappaPrimeLineFixedEquivalence
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PlaneCentralizingSubgroupUniqueCentralizer
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson

universe u

variable {G : Type*} [Group G] [Finite G]

theorem factorization_natCard_eq_of_isHallPiIn {π : Set ℕ} {N X : Subgroup G} {p : ℕ}
    (hp : p.Prime) (h : CFSG.FeitThompson.Prep06.IsHallPiIn π N X) (hpπ : p ∈ π) :
    (Nat.card ↥X).factorization p = (Nat.card ↥N).factorization p := by
  have hne : N.relIndex X ≠ 0 := fun h0 => by
    simpa [h0] using (natCard_mul_relIndex h.1).trans_ne (Nat.card_pos (α := ↥X)).ne'
  have hp0 : ¬ p ∣ N.relIndex X := fun hdvd =>
    h.2.2 p (Nat.mem_primeFactors.2 ⟨hp, hdvd, hne⟩) hpπ
  rw [← natCard_mul_relIndex h.1, Nat.factorization_mul Nat.card_pos.ne' hne, Finsupp.add_apply,
    Nat.factorization_eq_zero_of_not_dvd hp0, add_zero]

theorem natCard_sigmaCore_mul_natCard_of_isSplitting {M E : Subgroup G} (hEM : E ≤ M)
    (hsup : sigmaCore M ⊔ E = M) (hinf : sigmaCore M ⊓ E = ⊥) :
    Nat.card ↥(sigmaCore M) * Nat.card ↥E = Nat.card ↥M := by
  have hs : ((sigmaCore M).subgroupOf M) ⊔ (E.subgroupOf M) = ⊤ := by
    rw [← Subgroup.subgroupOf_sup (sigmaCore_le M) hEM, hsup, subgroupOf_self]
  have h := natCard_mul_natCard_inf_of_normal_of_sup_eq_top hs
  have hbot : (E.subgroupOf M) ⊓ ((sigmaCore M).subgroupOf M) = ⊥ := by
    have h' : (E ⊓ sigmaCore M).subgroupOf M = E.subgroupOf M ⊓ (sigmaCore M).subgroupOf M :=
      map_subtype_inj.mp rfl
    rw [← h', inf_comm, hinf, bot_subgroupOf]
  rw [hbot] at h
  simp only [Subgroup.card_bot, mul_one] at h
  rw [natCard_subgroupOf_eq_natCard_inf, natCard_subgroupOf_eq_natCard_inf,
    inf_eq_left.2 (sigmaCore_le M), inf_eq_left.2 hEM] at h
  exact h.symm

theorem factorization_natCard_eq_of_notMem_sigmaPrimes {M E : Subgroup G} {p : ℕ}
    (hp : p.Prime) (hpσ : p ∉ sigmaPrimes M) (hEM : E ≤ M)
    (hsup : sigmaCore M ⊔ E = M) (hinf : sigmaCore M ⊓ E = ⊥) :
    (Nat.card ↥M).factorization p = (Nat.card ↥E).factorization p := by
  have hpS : ¬ p ∣ Nat.card ↥(sigmaCore M) := fun hdvd =>
    hpσ (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) p
      (Nat.mem_primeFactors.2 ⟨hp, hdvd, Nat.card_pos.ne'⟩))
  rw [← natCard_sigmaCore_mul_natCard_of_isSplitting hEM hsup hinf,
    Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne', Finsupp.add_apply,
    Nat.factorization_eq_zero_of_not_dvd hpS, zero_add]

theorem exists_isElementaryAbelian_natCard_eq_sq_le_of_isSylow {M P : Subgroup G} {p : ℕ}
    (hp : p.Prime) (hPM : P ≤ M) (hP : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p)
    (hrank : elementaryAbelianPRank p ↥M = 2) :
    ∃ A : Subgroup G, A ≤ P ∧ IsElementaryAbelian p A ∧ Nat.card ↥A = p ^ 2 := by
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨H, hcomm, hexp, hcard⟩ :=
    (mem_elementaryAbelianRanks_iff_exists_subgroup (X := ↥M) hp).1
      (hrank ▸ elementaryAbelianPRank_mem_elementaryAbelianRanks (X := ↥M) hp.one_lt)
  set A₀ : Subgroup G := H.map M.subtype with hA₀
  have hA₀M : A₀ ≤ M := map_subtype_le _
  have hA₀card : Nat.card ↥A₀ = p ^ 2 := by rw [hA₀, Subgroup.card_subtype]; exact hcard
  have hA₀ea : IsElementaryAbelian p A₀ := (isElementaryAbelian_iff.2 ⟨hcomm, hexp⟩).map M.subtype
  have hPsub : Nat.card ↥(P.subgroupOf M) = p ^ (Nat.card ↥M).factorization p := by
    rw [natCard_subgroupOf_eq_natCard_inf, inf_eq_left.2 hPM]; exact hP
  have hmap : Subgroup.map M.subtype (Sylow.ofCard (P.subgroupOf M) hPsub : Subgroup ↥M) = P := by
    rw [Sylow.coe_ofCard, map_subgroupOf_eq_of_le hPM]
  obtain ⟨m, -, hle⟩ := exists_mem_map_conj_le_sylow hA₀M
    (IsPGroup.of_card (n := 2) (by
      rw [natCard_subgroupOf_eq_natCard_inf, inf_eq_left.2 hA₀M, hA₀card]))
    (Sylow.ofCard (P.subgroupOf M) hPsub)
  refine ⟨A₀.map (MulAut.conj m : G →* G), hmap ▸ hle, hA₀ea.map _, ?_⟩
  rw [Subgroup.card_map_of_injective (MulAut.conj m).injective]
  exact hA₀card

theorem centralizer_le_and_isUniqueMaximalOvergroup_of_le_hall_tauTwo
    (h₁ : Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    {G : Type u} [Group G] [Finite G] (hG : CFSG.FeitThompson.IsOddSimpleMinimal G)
    {M E E₂ X : Subgroup G} (hM : IsCoatom M) (hEM : E ≤ M)
    (hsup : sigmaCore M ⊔ E = M) (hinf : sigmaCore M ⊓ E = ⊥) (hE₂E : E₂ ≤ E)
    (hE₂ab : IsMulCommutative ↥E₂) (hE₂ : CFSG.FeitThompson.Prep06.IsHallPiIn (tauTwoPrimes M) E₂ E)
    (hXE₂ : X ≤ E₂) (hX : X ≠ ⊥) (hcent : sigmaCore M ⊓ centralizer (X : Set G) ≠ ⊥) :
    centralizer (X : Set G) ≤ M ∧ IsUniqueMaximalOvergroup (centralizer (X : Set G)) M := by
  obtain ⟨p, hp, hpX⟩ :=
    Nat.exists_prime_and_dvd (n := Nat.card ↥X) fun h => hX (Subgroup.card_eq_one.1 h)
  have hpτ : p ∈ tauTwoPrimes M := hE₂.2.1 p (Nat.mem_primeFactors.2
    ⟨hp, hpX.trans (Subgroup.card_dvd_of_le hXE₂), Nat.card_pos.ne'⟩)
  have hpσ : p ∉ sigmaPrimes M := notMem_sigmaPrimes_of_mem_tauTwoPrimes hpτ
  have hrank : elementaryAbelianPRank p ↥M = 2 :=
    elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes hpτ
  have hfac : (Nat.card ↥M).factorization p = (Nat.card ↥E₂).factorization p := by
    rw [factorization_natCard_eq_of_notMem_sigmaPrimes hp hpσ hEM hsup hinf,
      factorization_natCard_eq_of_isHallPiIn hp hE₂ hpτ]
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨Q⟩ := (inferInstance : Nonempty (Sylow p ↥E₂))
  have hPE₂ : (Q : Subgroup ↥E₂).map E₂.subtype ≤ E₂ := map_subtype_le _
  have hPcard : Nat.card ↥((Q : Subgroup ↥E₂).map E₂.subtype)
      = p ^ (Nat.card ↥M).factorization p := by
    rw [Subgroup.card_subtype, Q.card_eq_multiplicity, hfac]
  obtain ⟨A, hAP, hAea, hAcard⟩ := exists_isElementaryAbelian_natCard_eq_sq_le_of_isSylow hp
    (hPE₂.trans (hE₂E.trans hEM)) hPcard hrank
  have hAE₂ : A ≤ E₂ := hAP.trans hPE₂
  have hXA : ⁅X, A⁆ = ⊥ :=
    commutator_eq_bot_iff_le_centralizer.2 fun x hx =>
      mem_centralizer_iff.2 fun a ha => setLike_mul_comm (s := E₂) (hAE₂ ha) (hXE₂ hx)
  obtain ⟨hle, huniq⟩ := centralizer_le_and_unique_coatom_of_isPlaneAt h₁ hG hM hp hpσ
    (hAE₂.trans (hE₂E.trans hEM)) ⟨hAea, hAcard⟩ (hXE₂.trans (hE₂E.trans hEM)) hX hXA hcent
  exact ⟨hle, hM, hle, fun N hN hCN => huniq N hN hCN⟩

theorem FTS_abelian_rank_two_hall_centralizer_uniqueness
    (h₁ : Statements.FNI_outside_sigma_plane_core_disjoint.{u}) :
    Statements.FTS_abelian_rank_two_hall_centralizer_uniqueness.{u} := by
  intro G _ _ hG M E E₂ hM hEM hsup hinf hE₂E hE₂ab hE₂ X hXE₂ hX hcent
  exact centralizer_le_and_isUniqueMaximalOvergroup_of_le_hall_tauTwo h₁
    ⟨hG.odd, hG.simple, hG.nonabelian, hG.solvable⟩ hM hEM hsup hinf hE₂E hE₂ab hE₂ hXE₂ hX hcent

end

end CFSG.FeitThompson.Proofs
