/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaCandidateMixedSetTi.lean`.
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
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallKappaSubgroupTI
import CFSG.FeitThompson.Local.KappaFixedCoreMeetsNoConjugateMaximal
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedElementsKappaCandidateTorus
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.CanonicalPiSetComponent
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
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
public import Mathlib.Tactic.Basify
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson
open CFSG.FeitThompson.Prep03

universe u

variable {G : Type*} [Group G]

theorem mem_mixedTorusSet_iff [Finite G] {Z : Subgroup G} {I : Set (Subgroup G)}
    {KT : Subgroup G → Subgroup G} {x : G} :
    x ∈ mixedTorusSet Z I KT ↔ x ∈ Z ∧ x ≠ 1 ∧ ∀ V ∈ I, x ∉ kappaA KT V := by
  constructor
  · rintro ⟨⟨hxZ, hx1⟩, hx⟩
    have hx1' : x ≠ 1 := by simpa using hx1
    exact ⟨hxZ, hx1', fun V hV hmem => hx (Set.mem_biUnion hV ⟨hmem, hx1⟩)⟩
  · rintro ⟨hxZ, hx1, hx⟩
    refine ⟨⟨hxZ, by simpa using hx1⟩, fun hmem => ?_⟩
    obtain ⟨V, hV, hmem'⟩ := Set.mem_iUnion₂.1 hmem
    exact hx V hV hmem'.1

theorem mixedTorusSet_subset [Finite G] {Z : Subgroup G} {I : Set (Subgroup G)}
    {KT : Subgroup G → Subgroup G} : mixedTorusSet Z I KT ⊆ (Z : Set G) :=
  fun _ hx => (mem_mixedTorusSet_iff.1 hx).1

theorem le_normalizer_mixedTorusSet [Finite G] {Z : Subgroup G} {I : Set (Subgroup G)}
    {KT : Subgroup G → Subgroup G}
    (hAnorm : ∀ V ∈ I, Z ≤ normalizer ((kappaA KT V : Subgroup G) : Set G)) :
    Z ≤ normalizer (mixedTorusSet Z I KT) := by
  intro z hz
  rw [mem_set_normalizer_iff]
  intro h
  rw [mem_mixedTorusSet_iff, mem_mixedTorusSet_iff]
  constructor
  · rintro ⟨hhZ, hh1, hhA⟩
    refine ⟨mul_mem (mul_mem hz hhZ) (inv_mem hz), ?_, fun V hV hmem => ?_⟩
    · exact fun hc => hh1 (by
        have hh : h = z⁻¹ * (z * h * z⁻¹) * z := by group
        rw [hh, hc]; group)
    · exact hhA V hV ((mem_normalizer_iff.1 (hAnorm V hV hz) h).2 hmem)
  · rintro ⟨hhZ, hh1, hhA⟩
    have hh : h = z⁻¹ * (z * h * z⁻¹) * z := by group
    refine ⟨by rw [hh]; exact mul_mem (mul_mem (inv_mem hz) hhZ) hz, ?_, fun V hV hmem => ?_⟩
    · exact fun hc => hh1 (by rw [hc]; group)
    · exact hhA V hV ((mem_normalizer_iff.1 (hAnorm V hV hz) h).1 hmem)

theorem mem_of_mem_of_isHallPiOf [Finite G] {π : Set ℕ} {Y X : Subgroup G}
    (hY : IsHallPiOf π Y X) {x : G} (hx : x ∈ Y) {r : ℕ} (hr : r ∈ (orderOf x).primeFactors) :
    r ∈ π :=
  hY.2.1 r (Nat.primeFactors_mono (Y.orderOf_dvd_natCard hx) Nat.card_pos.ne' hr)

theorem isPiNumber_orderOf_of_isHallPiOf [Finite G] {π : Set ℕ} {Y X : Subgroup G}
    (hY : IsHallPiOf π Y X) {x : G} (hx : x ∈ Y) :
    CoprimeComponent.IsPiNumber π (orderOf x) :=
  CoprimeComponent.isPiNumber_iff_forall_prime.2
    ⟨orderOf_pos x, fun _ hr hrd =>
      mem_of_mem_of_isHallPiOf hY hx (Nat.mem_primeFactors.2 ⟨hr, hrd, (orderOf_pos x).ne'⟩)⟩

theorem mem_of_isHallPiOf_of_le_normalizer [Finite G] {π : Set ℕ} {Y X : Subgroup G}
    (hY : IsHallPiOf π Y X) (hn : X ≤ normalizer (Y : Set G))
    {x : G} (hx : x ∈ X) (hprimes : ∀ r ∈ (orderOf x).primeFactors, r ∈ π) : x ∈ Y := by
  have hnormal : (Y.subgroupOf X).Normal := (normal_subgroupOf_iff_le_normalizer hY.1).2 hn
  have hcard : Nat.card ↥(Y.subgroupOf X) = Nat.card ↥Y := by
    rw [← Subgroup.card_subtype X (Y.subgroupOf X), Subgroup.map_subgroupOf_eq_of_le hY.1]
  have hHall : IsHallPiSubgroup π (Y.subgroupOf X) :=
    ⟨isPiSubgroup_iff.2 fun r hr => hY.2.1 r (by rwa [hcard] at hr), fun r hr => hY.2.2 r hr⟩
  have hord : orderOf (⟨x, hx⟩ : ↥X) = orderOf x := (orderOf_coe (⟨x, hx⟩ : ↥X)).symm
  have hiff := hHall.mem_iff (⟨x, hx⟩ : ↥X)
  rw [mem_subgroupOf, hord] at hiff
  exact hiff.2 hprimes

theorem mem_of_mem_mixedTorusSet_of_conj_mem [Finite G] {Z : Subgroup G} {I : Set (Subgroup G)}
    {KT : Subgroup G → Subgroup G}
    (hdesc : mixedTorusSet Z I KT
      = ⋃ V ∈ I, {x : G | ∃ a ∈ kappaA KT V, a ≠ 1 ∧ ∃ b ∈ KT V, b ≠ 1 ∧ x = a * b})
    (hZV : ∀ V ∈ I, Z ≤ V)
    (hAhall : ∀ V ∈ I, IsHallPiOf (sigmaPrimes V) (kappaA KT V) Z)
    (hKhall : ∀ V ∈ I, IsHallPiOf (sigmaPrimes V)ᶜ (KT V) Z)
    (hKnorm : ∀ V ∈ I, Z ≤ normalizer ((KT V : Subgroup G) : Set G))
    (hZeq : ∀ V ∈ I, Z = normalizer ((KT V : Subgroup G) : Set G) ⊓ V)
    (hfix : ∀ V ∈ I, ∀ g : G, g ∉ V → kappaA KT V ⊓ conjBy V g = ⊥)
    (hti : ∀ V ∈ I, ∀ g ∈ V, g ∉ normalizer ((KT V : Subgroup G) : Set G) →
      KT V ⊓ conjBy (KT V) g = ⊥)
    (t g : G) (ht : t ∈ mixedTorusSet Z I KT) (hu : g⁻¹ * t * g ∈ mixedTorusSet Z I KT) :
    g ∈ Z := by
  have huZ : g⁻¹ * t * g ∈ Z := mixedTorusSet_subset hu
  rw [hdesc] at ht
  obtain ⟨V, hV, a, ha, ha1, b, hb, hb1, hab⟩ := Set.mem_iUnion₂.1 ht
  have hcomm : Commute a b := mul_comm_of_mem_kappaA ha hb
  have hapi : CoprimeComponent.IsPiNumber (sigmaPrimes V) (orderOf a) :=
    isPiNumber_orderOf_of_isHallPiOf (hAhall V hV) ha
  have hbpi : CoprimeComponent.IsPiPrimeNumber (sigmaPrimes V) (orderOf b) :=
    CoprimeComponent.isPiPrimeNumber_iff.2 (isPiNumber_orderOf_of_isHallPiOf (hKhall V hV) hb)
  obtain ⟨hae, hbe⟩ := CoprimeComponent.eq_piComponent_of_mul_eq hcomm hab.symm hapi hbpi
  obtain ⟨n, hn⟩ := (Submonoid.mem_powers_iff _ _).1
    (CoprimeComponent.piComponent_mem_powers (sigmaPrimes V) t)
  obtain ⟨m, hm⟩ := (Submonoid.mem_powers_iff _ _).1
    (CoprimeComponent.piComponent_mem_powers (sigmaPrimes V)ᶜ t)
  have hatn : a = t ^ n := by rw [hae, ← hn]
  have hbtm : b = t ^ m := by rw [hbe, ← hm]
  have hconjpow : ∀ k : ℕ, g⁻¹ * t ^ k * g = (g⁻¹ * t * g) ^ k := fun k => by
    have h := conj_pow (a := g⁻¹) (b := t) (i := k)
    simpa using h.symm
  have hag : g⁻¹ * a * g ∈ V := by
    rw [hatn, hconjpow n]; exact hZV V hV (pow_mem huZ n)
  have hginv : g⁻¹ ∈ V := by
    by_contra hgV
    have hmem : a ∈ kappaA KT V ⊓ conjBy V g⁻¹ :=
      Subgroup.mem_inf.2 ⟨ha, mem_conjBy.2 (by simpa using hag)⟩
    rw [hfix V hV g⁻¹ hgV] at hmem
    exact ha1 (by simpa using hmem)
  have hbgZ : g⁻¹ * b * g ∈ Z := by rw [hbtm, hconjpow m]; exact pow_mem huZ m
  have hbgK : g⁻¹ * b * g ∈ KT V := by
    refine mem_of_isHallPiOf_of_le_normalizer (hKhall V hV) (hKnorm V hV) hbgZ fun r hr => ?_
    have horder : orderOf (g⁻¹ * b * g) = orderOf b :=
      (SemiconjBy.orderOf_eq g⁻¹ (show g⁻¹ * b = g⁻¹ * b * g * g⁻¹ by group)).symm
    rw [horder] at hr
    exact mem_of_mem_of_isHallPiOf (hKhall V hV) hb hr
  have hgn : g⁻¹ ∈ normalizer ((KT V : Subgroup G) : Set G) := by
    by_contra hgn
    have hmem : b ∈ KT V ⊓ conjBy (KT V) g⁻¹ :=
      Subgroup.mem_inf.2 ⟨hb, mem_conjBy.2 (by simpa using hbgK)⟩
    rw [hti V hV g⁻¹ hginv hgn] at hmem
    exact hb1 (by simpa using hmem)
  rw [hZeq V hV]
  exact Subgroup.mem_inf.2 ⟨by simpa using inv_mem hgn, by simpa using inv_mem hginv⟩

theorem FNI_kappa_candidate_mixed_set_ti
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_candidate_family_common_factors.{u})
    (h₃ : Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₄ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FNI_kappa_candidate_mixed_set_ti.{u} := by
  intro G _ _ M K A Z I KT hs
  have hamb : Prep03.IsAmbient G := hs.base.ambient
  have hFT : IsFTAmbient G :=
    ⟨hamb.isSimpleGroup, hamb.not_isMulCommutative, hamb.odd_natCard, hamb.forall_isSolvable⟩
  obtain ⟨-, -, hmain, -⟩ := h₂ G M K A Z I hs.base hs.I_eq
  obtain ⟨hknonempty, hb, -⟩ := hmain KT hs.KT_self hs.KT_hall
  have hcoatom : ∀ V ∈ I, IsCoatom V := by
    intro V hV
    rw [hs.I_eq] at hV
    rcases hV with h | h
    · rw [h]; exact hs.base.isCoatom
    · exact h.1
  have hhall : ∀ V ∈ I, IsHallPiOf (kappaPrimes V) (KT V) V := by
    intro V hV
    by_cases hVM : V = M
    · subst hVM; rw [hs.KT_self]; exact hs.base.isHall_K
    · exact (hs.KT_hall V hV hVM).1
  have hhall' : ∀ V ∈ I, IsHallPiSubgroupOf (kappaPrimes V) (KT V) V := fun V hV =>
    isHallPiSubgroupOf_of_isHallPiOf (hhall V hV) fun _ _ => Iff.rfl
  have htiV := FTS_kappa_hall_local_ti h₃ h₄
  have hfixV := FTS_kappa_fixed_core_outside_conjugate_disjoint h₁ h₄ h₅
  obtain ⟨hdesc, hne, -⟩ := FNI_kappa_candidate_mixed_set_description h₂ G M K A Z I KT hs
  have hZV : ∀ V ∈ I, Z ≤ V := fun V hV => le_of_lt (hb V hV).2.2.2.1
  have hAhall : ∀ V ∈ I, IsHallPiOf (sigmaPrimes V) (kappaA KT V) Z := fun V hV =>
    (hb V hV).2.2.2.2.2.2.1
  have hKhall : ∀ V ∈ I, IsHallPiOf (sigmaPrimes V)ᶜ (KT V) Z := fun V hV =>
    (hb V hV).2.2.2.2.1
  have hKnorm : ∀ V ∈ I, Z ≤ normalizer ((KT V : Subgroup G) : Set G) := fun V hV =>
    (hb V hV).2.2.2.2.2.1
  have hAnorm : ∀ V ∈ I, Z ≤ normalizer ((kappaA KT V : Subgroup G) : Set G) := fun V hV =>
    (hb V hV).2.2.2.2.2.2.2
  have hZeq : ∀ V ∈ I, Z = normalizer ((KT V : Subgroup G) : Set G) ⊓ V := fun V hV =>
    (hb V hV).2.2.1
  have hfix : ∀ V ∈ I, ∀ g : G, g ∉ V → kappaA KT V ⊓ conjBy V g = ⊥ := fun V hV g hg =>
    hfixV G hFT V (hcoatom V hV) (hknonempty V hV) (KT V) (hhall' V hV) g hg
  have hti : ∀ V ∈ I, ∀ g ∈ V, g ∉ normalizer ((KT V : Subgroup G) : Set G) →
      KT V ⊓ conjBy (KT V) g = ⊥ := fun V hV g hgV hgn =>
    (htiV G hFT V (hcoatom V hV) (hknonempty V hV) (KT V) (hhall' V hV)).1 g hgV hgn
  have hkey : ∀ t g : G, t ∈ mixedTorusSet Z I KT → g⁻¹ * t * g ∈ mixedTorusSet Z I KT → g ∈ Z :=
    mem_of_mem_mixedTorusSet_of_conj_mem hdesc hZV hAhall hKhall hKnorm hZeq hfix hti
  refine ⟨le_antisymm (fun g hg => ?_) (le_normalizer_mixedTorusSet hAnorm), fun g hg => ?_⟩
  ·
    obtain ⟨t, ht⟩ := hne
    have hginv : g⁻¹ ∈ normalizer (mixedTorusSet Z I KT) := inv_mem hg
    have ht' : g⁻¹ * t * g ∈ mixedTorusSet Z I KT := by
      have h := (mem_set_normalizer_iff.1 hginv t).1 ht
      simpa using h
    exact hkey t g ht ht'
  ·
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    obtain ⟨hx1, t, ht, hxt⟩ := hx
    have hxt' : g⁻¹ * t * g = x := hxt
    exact hg (hkey t g ht (by rw [hxt']; exact hx1))

end

end CFSG.FeitThompson.Proofs
