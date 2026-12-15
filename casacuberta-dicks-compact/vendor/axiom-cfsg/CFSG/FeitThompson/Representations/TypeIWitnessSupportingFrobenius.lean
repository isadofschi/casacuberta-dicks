/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIWitnessSupportingFrobenius.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.TypeISmallerPrimeFrobenius
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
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
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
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

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup

variable {p d : ℕ} {X Y : Type*} [Group X] [Group Y]

theorem mem_elementaryAbelianRanks_of_injective {f : X →* Y} (hf : Function.Injective f)
    (h : d ∈ elementaryAbelianRanks p X) : d ∈ elementaryAbelianRanks p Y := by
  obtain ⟨A, ⟨e⟩⟩ := mem_elementaryAbelianRanks.1 h
  exact mem_elementaryAbelianRanks.2 ⟨A.map f, ⟨(A.equivMapOfInjective f hf).symm.trans e⟩⟩

section

variable {G : Type*} [Group G]

open CFSG.FeitThompson.Prep05

theorem not_isTIWithNormalizer_hallCoreSharp_of_centralizer_not_le {L : Subgroup G} {x : G}
    (hx : x ∈ hallCoreOf L) (hx1 : x ≠ 1) (hC : ¬ centralizer ({x} : Set G) ≤ L) :
    ¬ IsTIWithNormalizer (hallCoreSharp L) L := by
  intro hTI
  obtain ⟨g, hgC, hgL⟩ := Set.not_subset.1 hC
  have hxD : x ∈ hallCoreSharp L := mem_hallCoreSharp.2 ⟨hx, hx1⟩
  refine Set.disjoint_left.1 (hTI.disjoint_conj_image g hgL) hxD ⟨x, hxD, ?_⟩
  have hgx : g * x = x * g := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq).1 hgC
  simp only [MulAut.conj_apply]
  rw [hgx]
  group

theorem subgroupOf_le_hallCore_of_le_hallCoreOf {L P : Subgroup G} (hP : P ≤ hallCoreOf L) :
    P.subgroupOf L ≤ hallCore ↥L := by
  have h := Subgroup.comap_mono (f := L.subtype) hP
  rwa [hallCoreOf_eq, Subgroup.comap_map_eq_self_of_injective L.subtype_injective] at h

theorem mem_elementaryAbelianRanks_hallCore_of_le_hallCoreOf {L P : Subgroup G}
    (hP : P ≤ hallCoreOf L) (h : d ∈ elementaryAbelianRanks p ↥P) :
    d ∈ elementaryAbelianRanks p ↥(hallCore ↥L) := by
  have hPL : P ≤ L := hP.trans (hallCoreOf_le L)
  have hsub : P.subgroupOf L ≤ hallCore ↥L := subgroupOf_le_hallCore_of_le_hallCoreOf hP
  refine mem_elementaryAbelianRanks_of_injective
    (f := (Subgroup.inclusion hsub).comp (Subgroup.subgroupOfEquivOfLe hPL).symm.toMonoidHom) ?_ h
  exact (Subgroup.inclusion_injective hsub).comp
    (Subgroup.subgroupOfEquivOfLe hPL).symm.injective

theorem natCard_hallCoreOf_eq (L : Subgroup G) :
    Nat.card ↥(hallCoreOf L) = Nat.card ↥(hallCore ↥L) := by
  rw [hallCoreOf_eq]
  exact (Nat.card_eq_of_bijective _ (Subgroup.equivMapOfInjective _ _
    L.subtype_injective).bijective).symm

theorem map_subtype_ne_bot_of_ne_bot {L : Subgroup G} {U : Subgroup ↥L} (hU : U ≠ ⊥) :
    U.map L.subtype ≠ ⊥ := by
  intro hbot
  refine hU ?_
  rw [← Subgroup.comap_map_eq_self_of_injective L.subtype_injective (H := U), hbot]
  simp

theorem isInternalSemidirectProduct_hallCoreOf_map {L : Subgroup G} {U : Subgroup ↥L}
    (hU : (hallCore ↥L).IsComplement' U) :
    FreeCore.IsInternalSemidirectProduct L (hallCoreOf L) (U.map L.subtype) where
  sup_eq := by
    rw [hallCoreOf_eq, ← Subgroup.map_sup, hU.sup_eq_top]
    exact le_antisymm (Subgroup.map_subtype_le _) fun x hx => ⟨⟨x, hx⟩, trivial, rfl⟩
  le_normalizer := le_normalizer_map_subtype_hallCore L
  disjoint := by
    rw [disjoint_iff, hallCoreOf_eq, ← Subgroup.map_inf_eq _ _ _ L.subtype_injective,
      hU.disjoint.eq_bot]
    simp

theorem isFixedPointFreeOn_map_subtype {L : Subgroup G} {U : Subgroup ↥L}
    (hfree : ∀ u ∈ U, u ≠ 1 → hallCore ↥L ⊓ centralizer {u} = ⊥) :
    IsFixedPointFreeOn (hallCoreOf L) (U.map L.subtype) := by
  intro b hb hb1
  obtain ⟨u, hu, rfl⟩ := hb
  have hu1 : u ≠ 1 := fun h => hb1 (by rw [h]; rfl)
  rw [centralizerIn_eq, centralizer_coe_zpowers]
  refine le_antisymm (fun z hz => ?_) bot_le
  have hzH : z ∈ hallCoreOf L := hz.1
  have hzC : z ∈ centralizer ({(L.subtype u : G)} : Set G) := hz.2
  have hzL : z ∈ L := hallCoreOf_le L hzH
  have hzmem : (⟨z, hzL⟩ : ↥L) ∈ hallCore ↥L ⊓ centralizer {u} :=
    ⟨subgroupOf_le_hallCore_of_le_hallCoreOf (le_refl (hallCoreOf L)) hzH,
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq (G := ↥L)).2
        (Subtype.ext ((CFSG.VendorCompat.mem_centralizer_singleton_iff_eq).1 hzC))⟩
  rw [hfree u hu hu1] at hzmem
  have h1 : (⟨z, hzL⟩ : ↥L) = 1 := hzmem
  simpa [Subtype.ext_iff] using h1

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson.Prep05

universe u

theorem FPF_type_i_witness_supporting_frobenius
    (hdade : Statements.FTS_type_I_dade_support.{u}) :
    Statements.FPF_type_i_witness_supporting_frobenius.{u} := by
  intro G _ _ hG p hp hsmall M L hM hL hMI hLI P hPM hPcomm hPp hrank hPsig x hxP hxord hnorm hnotle
  have hG' : CFSG.FeitThompson.Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨hSL, -, -, -, -, -, -, -, hiv⟩ := hdade G hG' L hL hLI
  have hPH : P ≤ hallCoreOf L := hPsig.trans (le_of_eq hSL)
  have hx1 : x ≠ 1 := by
    intro h
    rw [h, orderOf_one] at hxord
    exact hp.one_lt.ne' hxord.symm
  have hxH : x ∈ hallCoreOf L := hPH hxP
  have hnotTI : ¬ IsTIWithNormalizer (hallCoreSharp L) L :=
    not_isTIWithNormalizer_hallCoreSharp_of_centralizer_not_le hxH hx1 hnotle
  have hplaneP : 2 ∈ elementaryAbelianRanks p ↥P := by
    rw [← hrank]
    exact elementaryAbelianPRank_mem_elementaryAbelianRanks hp.one_lt
  have hplane : 2 ∈ elementaryAbelianRanks p ↥(hallCore ↥L) :=
    mem_elementaryAbelianRanks_hallCore_of_le_hallCoreOf hPH hplaneP
  have hsmall' : ∀ q : ℕ, q.Prime → q < p → 2 ∈ elementaryAbelianRanks q ↥L →
      q ∣ Nat.card ↥(hallCore ↥L) := by
    intro q hq hqp hplaneq
    rw [← natCard_hallCoreOf_eq L]
    exact hsmall q hq hqp L hL hLI (le_elementaryAbelianPRank hq.one_lt hplaneq)
  obtain ⟨U, hUbot, hUcompl, hUfree⟩ :=
    exists_isComplement'_hallCore_of_isTypeI hG.odd_natCard hLI hnotTI hp hplane hsmall'
  have hxA : x ∈ CFSG.FeitThompson.Prep09.coreFixedSet
      (CFSG.FeitThompson.Prep09.hallCoreIn L) L := by
    refine ⟨hallCoreOf_le L hxH, hx1, fun hbot => ?_⟩
    have hmem : x ∈ CFSG.FeitThompson.Prep09.centIn
        (CFSG.FeitThompson.Prep09.hallCoreIn L) {x} :=
      ⟨hxH, (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq).2 rfl⟩
    rw [hbot] at hmem
    exact hx1 hmem
  obtain ⟨-, T, hTu, -, -, hTsd, -, -, -, -⟩ := hiv x hxA hnotle
  have hCM : centralizer ({x} : Set G) ≤ M := by
    refine le_trans ?_ hnorm
    rw [← centralizer_coe_zpowers x]
    exact Subgroup.centralizer_le_normalizer _
  have hTM : T = M := (hTu.eq_of_isCoatom hM hCM).symm
  subst hTM
  refine ⟨hPH, ⟨U.map L.subtype, Subgroup.map_subtype_le _, map_subtype_ne_bot_of_ne_bot hUbot,
    isInternalSemidirectProduct_hallCoreOf_map hUcompl,
    isFixedPointFreeOn_map_subtype hUfree⟩, ?_, hTu⟩
  rw [inf_comm]
  exact hTsd

end CFSG.FeitThompson.Proofs
