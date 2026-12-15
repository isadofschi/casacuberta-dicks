/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OutsideSigmaKappaSylowCoreNilpotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CriticalSubgroupFixedLine
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.HallCutoffPrimeTorsionNormal
import CFSG.FeitThompson.Local.KappaPrimeLineFixedEquivalence
import CFSG.FeitThompson.Local.MaximalPlaneDerivedNormalComplement
import CFSG.FeitThompson.Local.MetacyclicOddGroupUniqueTorsionPlane
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PComplementQuotientSylowRank
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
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
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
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
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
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
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type u} [Group G]

theorem elementaryAbelianPRank_eq_of_isSylowSubgroupOf [Finite G] {p : ℕ} (hp : p.Prime)
    {M P : Subgroup G} (hP : IsSylowIn p M P) :
    elementaryAbelianPRank p ↥P = elementaryAbelianPRank p ↥M := by
  have := Fact.mk hp
  obtain ⟨S, rfl⟩ := hP
  have h1 : elementaryAbelianPRank p ↥(S : Subgroup ↥M) = elementaryAbelianPRank p ↥M :=
    elementaryAbelianPRank_eq_of_natCard_eq_pow_factorization hp S.card_eq_multiplicity
  have h2 : elementaryAbelianPRank p ↥((S : Subgroup ↥M).map M.subtype)
      = elementaryAbelianPRank p ↥(S : Subgroup ↥M) :=
    (elementaryAbelianPRank_eq_of_mulEquiv hp.one_lt
      ((S : Subgroup ↥M).equivMapOfInjective M.subtype M.subtype_injective)).symm
  rw [h2, h1]

theorem exists_isElementaryAbelianPlane_le [Finite G] {p : ℕ} (hp : p.Prime) {P : Subgroup G}
    (h : 2 ≤ elementaryAbelianPRank p ↥P) :
    ∃ B : Subgroup G, B ≤ P ∧ IsElementaryAbelianPlane p B := by
  obtain ⟨H, ⟨e⟩⟩ := mem_elementaryAbelianRanks.1 ((le_elementaryAbelianPRank_iff hp.one_lt).1 h)
  exact ⟨H.map P.subtype, map_subtype_le _,
    ⟨(H.equivMapOfInjective P.subtype P.subtype_injective).symm.trans e⟩⟩

theorem isSylowSubgroupOf_ne_bot [Finite G] {p : ℕ} (hp : p.Prime) {M P : Subgroup G}
    (hP : IsSylowIn p M P) (hpM : p ∣ Nat.card ↥M) : P ≠ ⊥ := by
  have := Fact.mk hp
  obtain ⟨S, rfl⟩ := hP
  have hcard : Nat.card ↥((S : Subgroup ↥M).map M.subtype)
      = p ^ (Nat.card ↥M).factorization p := by
    rw [Subgroup.card_subtype, S.card_eq_multiplicity]
  intro hbot
  rw [hbot, Subgroup.card_bot] at hcard
  have hv : 0 < (Nat.card ↥M).factorization p := hp.factorization_pos_of_dvd Nat.card_pos.ne' hpM
  exact hp.one_lt.ne' (Nat.dvd_one.1 (hcard ▸ dvd_pow_self p hv.ne'))

theorem isPGroup_of_isSylowSubgroupOf {p : ℕ} {M P : Subgroup G} (hP : IsSylowIn p M P) :
    IsPGroup p ↥P := by
  obtain ⟨S, rfl⟩ := hP
  exact S.isPGroup.map M.subtype

theorem exists_sylow_isCyclic_of_isSylowSubgroupOf {p : ℕ} {M P : Subgroup G}
    (hP : IsSylowIn p M P) (hcyc : IsCyclic ↥P) :
    ∃ S : Sylow p ↥M, IsCyclic ↥((S : Subgroup ↥M).map M.subtype) := by
  obtain ⟨S, rfl⟩ := hP
  exact ⟨S, hcyc⟩

theorem zpowers_eq_of_natCard_eq_prime {p : ℕ} (hp : p.Prime) {A : Subgroup G}
    (hA : Nat.card ↥A = p) {e : G} (he : e ∈ A) (he1 : e ≠ 1) : zpowers e = A := by
  have := Fact.mk hp
  have hle : zpowers e ≤ A := zpowers_le.2 he
  have hne : (⟨e, he⟩ : ↥A) ≠ 1 := by simpa [Subtype.ext_iff] using he1
  refine le_antisymm hle fun x hx => ?_
  obtain ⟨k, hk⟩ := mem_zpowers_of_prime_card (G := ↥A) hA hne (g' := (⟨x, hx⟩ : ↥A))
  exact ⟨k, by simpa [Subtype.ext_iff] using congrArg (Subgroup.subtype A) hk⟩

theorem natCard_powEqOneSubgroup_of_isCyclic [Finite G] {p : ℕ} (hp : p.Prime) {P : Subgroup G}
    [IsMulCommutative ↥P] (hcyc : IsCyclic ↥P) (hPp : IsPGroup p ↥P) (hPbot : P ≠ ⊥) :
    Nat.card ↥(powEqOneSubgroup p P) = p := by
  have := hcyc
  have : Nontrivial ↥P := P.nontrivial_iff_ne_bot.2 hPbot
  obtain ⟨K, hKcard, hKmem⟩ := exists_natCard_eq_prime_forall_pow_eq_one_mem hp hPp
  have hmap : K.map P.subtype = powEqOneSubgroup p P := by
    refine le_antisymm ?_ ?_
    · rintro x hx
      obtain ⟨y, hy, rfl⟩ := Subgroup.mem_map.1 hx
      refine mem_powEqOneSubgroup_of_pow_eq_one y.2 ?_
      have h1 : (⟨y, hy⟩ : ↥K) ^ Nat.card ↥K = 1 := pow_card_eq_one'
      rw [hKcard] at h1
      have hy' : y ^ p = 1 := by simpa [Subtype.ext_iff] using congrArg (Subgroup.subtype K) h1
      simpa [Subtype.ext_iff] using congrArg (Subgroup.subtype P) hy'
    · intro x hx
      obtain ⟨hxP, hxp⟩ := mem_powEqOneSubgroup.1 hx
      have h2 : (⟨x, hxP⟩ : ↥P) ^ p = 1 := Subtype.ext (by simpa using hxp)
      exact Subgroup.mem_map.2 ⟨⟨x, hxP⟩, hKmem _ h2, rfl⟩
  rw [← hmap, Subgroup.card_subtype, hKcard]

theorem coe_powEqOneSubgroup_eq {p : ℕ} {P : Subgroup G} [IsMulCommutative ↥P] :
    ((powEqOneSubgroup p P : Subgroup G) : Set G) = {x ∈ (P : Set G) | x ^ p = 1} := by
  ext x; simp [mem_powEqOneSubgroup]

theorem isElementaryAbelianSubgroup_powEqOneSubgroup {p : ℕ} {P : Subgroup G}
    [IsMulCommutative ↥P] : IsElementaryAbelianSubgroup p (powEqOneSubgroup p P) :=
  ⟨fun _ hx _ hy =>
    setLike_mul_comm (s := P) (powEqOneSubgroup_le hx) (powEqOneSubgroup_le hy),
   fun _ hx => pow_eq_one_of_mem_powEqOneSubgroup hx⟩

theorem isNilpotent_sigmaCore_of_line [Finite G] {p : ℕ} (hp : p.Prime)
    (hsolv : ∀ H : Subgroup G, H ≠ ⊤ → Group.IsSolvable ↥H) {M A : Subgroup G} (hM : IsCoatom M)
    (hAM : A ≤ M) (hAcard : Nat.card ↥A = p)
    (hC : sigmaCore M ⊓ centralizer (A : Set G) = ⊥) :
    Group.IsNilpotent ↥(sigmaCore M) := by
  have := Fact.mk hp
  have : Group.IsSolvable ↥(sigmaCore M) :=
    hsolv _ (fun h => hM.1 (top_le_iff.1 (h ▸ sigmaCore_le M)))
  have hcyc : IsCyclic ↥A := isCyclic_of_prime_card hAcard
  have hcomm : IsMulCommutative ↥A := inferInstance
  have hAbot : A ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hAcard
    exact hp.one_lt.ne' hAcard.symm
  refine isNilpotent_of_isSolvable_of_le_normalizer ?_ hAbot
    (hAM.trans (le_normalizer_sigmaCore M)) ?_
  · exact le_bot_iff.1 (hC ▸ inf_le_inf_left _ (Subgroup.le_centralizer A))
  · intro e he he1
    have hz : zpowers e = A := zpowers_eq_of_natCard_eq_prime hp hAcard he he1
    have hcz : centralizer ({e} : Set G) = centralizer (A : Set G) := by
      rw [← hz, zpowers_eq_closure, Subgroup.centralizer_closure]
    rw [hcz]
    exact hC

theorem sylow_outside_sigma_kappa [Finite G]
    (h₂ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₃ : Statements.FTS_outside_sigma_plane_structure.{u})
    (hG : IsOddSimpleMinimal G) {p : ℕ} {M P : Subgroup G} (hM : IsCoatom M) (hp : p.Prime)
    (hpM : p ∣ Nat.card ↥M) (hpσ : p ∉ sigmaPrimes M) (hpκ : p ∉ kappaPrimes M)
    (hP : IsSylowIn p M P) :
    IsMulCommutative ↥P ∧
      (∃ A : Subgroup G, (A : Set G) = {x ∈ (P : Set G) | x ^ p = 1} ∧
        IsElementaryAbelianSubgroup p A ∧ (Nat.card ↥A = p ∨ Nat.card ↥A = p ^ 2) ∧
        sigmaCore M ⊓ centralizer (A : Set G) = ⊥) ∧
      Group.IsNilpotent ↥(sigmaCore M) := by
  have hG08 : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hPM : P ≤ M := hP.le
  rcases le_or_gt 2 (elementaryAbelianPRank p ↥P) with hge | hlt
  ·
    obtain ⟨B, hBP, hB⟩ := exists_isElementaryAbelianPlane_le hp hge
    have hplane : IsOutsideSigmaPlane p M B := ⟨hM, hp, hpσ, hBP.trans hPM, hB⟩
    obtain ⟨-, -, hsyl, -⟩ := h₂ G hG p M B hplane
    obtain ⟨hPcomm, hBeq⟩ := hsyl P hP
    obtain ⟨hnil, hCB, -⟩ := h₃ G hG08 M B p hM hp hpσ (hBP.trans hPM)
      ⟨isElementaryAbelian_iff_isElementaryAbelianSubgroup.2 hB.isElementaryAbelianSubgroup,
        hB.natCard'⟩
    exact ⟨hPcomm, ⟨B, (hBeq hBP).1, hB.isElementaryAbelianSubgroup, Or.inr hB.natCard', hCB⟩, hnil⟩
  ·
    have hodd : Odd p := Odd.of_dvd_nat hG.odd_natCard (hpM.trans M.card_subgroup_dvd_card)
    have hPp : IsPGroup p ↥P := isPGroup_of_isSylowSubgroupOf hP
    have hcyc : IsCyclic ↥P := isCyclic_of_elementaryAbelianPRank_le_one hp hodd hPp (by omega)
    have hPcomm : IsMulCommutative ↥P := inferInstance
    have hPbot : P ≠ ⊥ := isSylowSubgroupOf_ne_bot hp hP hpM
    set A : Subgroup G := powEqOneSubgroup p P with hAdef
    have hAcard : Nat.card ↥A = p := natCard_powEqOneSubgroup_of_isCyclic hp hcyc hPp hPbot
    have hAM : A ≤ M := (powEqOneSubgroup_le (p := p) (Q := P)).trans hPM
    have hCA : sigmaCore M ⊓ centralizer (A : Set G) = ⊥ := by
      by_contra hne
      exact hpκ ((mem_kappaPrimes_iff_inf_centralizer_ne_bot hp hpσ
        (exists_sylow_isCyclic_of_isSylowSubgroupOf hP hcyc) hAM hAcard).2 hne)
    exact ⟨hPcomm, ⟨A, coe_powEqOneSubgroup_eq, isElementaryAbelianSubgroup_powEqOneSubgroup,
      Or.inl hAcard, hCA⟩,
      isNilpotent_sigmaCore_of_line hp hG.isSolvable_of_ne_top hM hAM hAcard hCA⟩

theorem FNI_outside_sigma_kappa_sylow_core_nilpotent
    (_h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₃ : Statements.FTS_outside_sigma_plane_structure.{u}) :
    Statements.FNI_outside_sigma_kappa_sylow_core_nilpotent.{u} := by
  intro G _ _ hG p M P hM hp hpM hpσκ hP
  exact sylow_outside_sigma_kappa h₂ h₃ hG hM hp hpM
    (fun h => hpσκ (Set.mem_union_left _ h)) (fun h => hpσκ (Set.mem_union_right _ h)) hP

end

end CFSG.FeitThompson.Proofs
