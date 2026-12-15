/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonconjugateIntersectionExcludesTauTwo.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianPlaneCentralizerNoncentralOrbit
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingModuleHyperplaneDecomposition
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.InvariantHallPiSubgroupExtension
import CFSG.FeitThompson.Local.MaximalPlaneDerivedNormalComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MinimalSimpleProperSubgroupPLengthOne
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PComplementQuotientSylowRank
public import CFSG.FeitThompson.Local.PLengthOneNarrowSylowNormalComplement
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeCentralizerTransitiveHyperplanes
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankTwoComplementPrimeNormalizerBound
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeData
import CFSG.FeitThompson.Local.SinglePrimeOrbitFixedLine
import CFSG.FeitThompson.Local.TwoQuadraticElementsPrimePowerAutomorphisms
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type u} [Group G]

theorem isNormalPComplement_inf_commutator_of_isCoatom [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) {L : Subgroup G} (hL : IsCoatom L)
    {p : ℕ} (hp : p.Prime) (hpL : p ∣ Nat.card ↥L) (hrank : elementaryAbelianPRank p ↥L = 2) :
    IsNormalPComplement p
      ((pComplCore p ↥L ⊓ commutator ↥L).subgroupOf (commutator ↥L)) := by
  have hfp := Fact.mk hp
  have hsolvL : Group.IsSolvable ↥L := hsolv L hL.1
  have hoddL : Odd (Nat.card ↥L) := hodd.of_dvd_nat L.card_subgroup_dvd_card
  let P : Sylow p ↥L := Classical.arbitrary _
  have hPcard : Nat.card ↥(P : Subgroup ↥L) = p ^ (Nat.card ↥L).factorization p :=
    P.card_eq_multiplicity
  have hnarrow : IsPNarrow p ↥(P : Subgroup ↥L) :=
    isPNarrow_of_elementaryAbelianPRank_le_two
      (by rw [← hrank]; exact elementaryAbelianPRank_subgroup_le hp.one_lt _)
  have halt := isCyclic_or_maximal_plane_of_isPNarrow hp (hoddL.of_dvd_nat hpL)
    (IsPGroup.of_card hPcard) hnarrow
  have hV : ¬ p ∣ (pComplPCore p ↥L).index :=
    hasPLengthLeOne_iff_not_dvd_index_pComplPCore.1
      (hasPLengthLeOne_of_isCoatom hna hodd hsolv hL hp)
  exact isNormalPComplement_inf_commutator (P := (P : Subgroup ↥L)) hp hoddL hpL hPcard hV halt

theorem exists_isPGroup_two_le_elementaryAbelianPRank_inf_normalizer [Finite G] {L : Subgroup G}
    {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hrank : elementaryAbelianPRank p ↥L = 2)
    {D : Subgroup ↥L} [D.Normal] (hDp : ¬ p ∣ Nat.card ↥D) (hqD : q ∣ Nat.card ↥D) :
    ∃ Y : Subgroup G, Y ≤ L ∧ Y ≠ ⊥ ∧ IsPGroup q ↥Y ∧
      2 ≤ elementaryAbelianPRank p ↥(L ⊓ normalizer (Y : Set G) : Subgroup G) := by
  have hfp := Fact.mk hp
  have hfq := Fact.mk hq
  let S : Sylow q ↥D := Classical.arbitrary _
  set Y₀ : Subgroup ↥L := (S : Subgroup ↥D).map D.subtype with hY₀
  have hY₀D : Y₀ ≤ D := Subgroup.map_subtype_le _
  have hY₀card : Nat.card ↥Y₀ = q ^ (Nat.card ↥D).factorization q := by
    rw [hY₀, Subgroup.card_subtype, S.card_eq_multiplicity]
  have hfrat : normalizer (Y₀ : Set ↥L) ⊔ D = ⊤ :=
    normalizer_sup_eq_top_of_normal (p := q) hY₀D hY₀card
  set N : Subgroup ↥L := normalizer (Y₀ : Set ↥L) with hN
  have hidx : N.index ∣ Nat.card ↥D := by
    have h := index_subgroupOf_inf_eq_index (K := D) (L := N) (by rw [sup_comm]; exact hfrat)
    rw [← h]
    exact Subgroup.index_dvd_card _
  have hpidx : ¬ p ∣ N.index := fun hd => hDp (hd.trans hidx)
  have hfac : (Nat.card ↥N).factorization p = (Nat.card ↥L).factorization p := by
    have hh := congrArg (fun n => n.factorization p) (Subgroup.card_mul_index N)
    simp only [Nat.factorization_mul Nat.card_pos.ne' Subgroup.index_ne_zero_of_finite,
      Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hpidx] at hh
    simpa using hh
  let Q : Sylow p ↥N := Classical.arbitrary _
  set Qm : Subgroup ↥L := (Q : Subgroup ↥N).map N.subtype with hQm
  have hQmcard : Nat.card ↥Qm = p ^ (Nat.card ↥L).factorization p := by
    rw [hQm, Subgroup.card_subtype, Q.card_eq_multiplicity, hfac]
  have hQrank : elementaryAbelianPRank p ↥Qm = elementaryAbelianPRank p ↥L :=
    elementaryAbelianPRank_eq_of_natCard_eq_pow_factorization hp hQmcard
  have h2N : 2 ≤ elementaryAbelianPRank p ↥N := by
    rw [← hrank, ← hQrank]
    exact elementaryAbelianPRank_le_of_le hp.one_lt (Subgroup.map_subtype_le _)
  refine ⟨Y₀.map L.subtype, Subgroup.map_subtype_le _, ?_, ?_, ?_⟩
  ·
    intro hbot
    have hone : Nat.card ↥(Y₀.map L.subtype) = 1 := by rw [hbot]; simp
    rw [Subgroup.card_subtype, hY₀card] at hone
    have hq1 : 1 ≤ (Nat.card ↥D).factorization q :=
      Nat.Prime.factorization_pos_of_dvd hq Nat.card_pos.ne' hqD
    have := Nat.one_lt_pow (by omega : (Nat.card ↥D).factorization q ≠ 0) hq.one_lt
    omega
  · exact IsPGroup.of_card (n := (Nat.card ↥D).factorization q)
      (by rw [Subgroup.card_subtype, hY₀card])
  · have hle : N.map L.subtype ≤ (L ⊓ normalizer ((Y₀.map L.subtype : Subgroup G) : Set G)) := by
      rintro x ⟨n, hn, rfl⟩
      exact ⟨n.2, mem_normalizer_map_subtype hn⟩
    calc 2 ≤ elementaryAbelianPRank p ↥N := h2N
      _ = elementaryAbelianPRank p ↥(N.map L.subtype) :=
        elementaryAbelianPRank_eq_of_mulEquiv hp.one_lt
          (N.equivMapOfInjective L.subtype L.subtype_injective)
      _ ≤ _ := elementaryAbelianPRank_le_of_le hp.one_lt hle

theorem notMem_tauTwoPrimes_of_commutator_ne_bot [Finite G]
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FBG_sigma_prime_normalizer_narrow_rank_bound.{u})
    (h₃ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (hG : IsFBGAmbient G) {M L E : Subgroup G} {p : ℕ}
    (hsetup : IsNonconjugateSetup M L E p)
    (hne : ⁅(sigmaCore M ⊓ L : Subgroup G), (M ⊓ L : Subgroup G)⁆ ≠ ⊥) :
    p ∉ tauTwoPrimes L := by
  intro hpτ
  have hsimple := hG.isSimpleGroup
  have : Fintype G := Fintype.ofFinite G
  have hGmin : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨hM, hL, hnc, hEM, hsd, hp, hpE, hpL⟩ := hsetup
  have hfp := Fact.mk hp
  obtain ⟨hHallOf, -, -⟩ := h₁ G hGmin M hM
  have hpσ : p ∉ sigmaPrimes M := by
    have h := hHallOf.2.notMem_of_mem_primeFactors_index
    rw [index_subgroupOf_left_eq hsd] at h
    exact h p (Nat.mem_primeFactors.2 ⟨hp, hpE, Nat.card_pos.ne'⟩)
  set R : Subgroup G := ⁅(sigmaCore M ⊓ L : Subgroup G), (M ⊓ L : Subgroup G)⁆ with hR
  have hnormML : (M ⊓ L : Subgroup G) ≤ normalizer ((sigmaCore M ⊓ L : Subgroup G) : Set G) :=
    le_normalizer_inf (le_trans inf_le_left (le_normalizer_sigmaCore M))
      (le_trans inf_le_right Subgroup.le_normalizer)
  have hRS : R ≤ sigmaCore M :=
    (commutator_le_left_of_le_normalizer hnormML).trans inf_le_left
  have hRcomm : R ≤ (⁅L, L⁆ : Subgroup G) := Subgroup.commutator_mono inf_le_right inf_le_right
  obtain ⟨q, hq, hqR⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥R)
    (fun h1 => hne (Subgroup.card_eq_one.1 h1))
  have hqσ : q ∈ sigmaPrimes M :=
    isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) q
      (Nat.mem_primeFactors.2 ⟨hq, hqR.trans (Subgroup.card_dvd_of_le hRS), Nat.card_pos.ne'⟩)
  have hqp : q ≠ p := fun h => hpσ (h ▸ hqσ)
  have hqL' : q ∣ Nat.card ↥(commutator ↥L) := by
    rw [natCard_commutator_subtype]
    exact hqR.trans (Subgroup.card_dvd_of_le hRcomm)
  set D : Subgroup ↥L := pComplCore p ↥L ⊓ commutator ↥L with hD
  have hDnormal : D.Normal := by rw [hD]; exact Subgroup.normal_inf_normal _ _
  have hDp : ¬ p ∣ Nat.card ↥D :=
    fun hd => not_dvd_natCard_pComplCore hp ↥L (hd.trans (Subgroup.card_dvd_of_le inf_le_left))
  obtain ⟨n, hn⟩ :=
    (isNormalPComplement_inf_commutator_of_isCoatom hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable hL hp (dvd_natCard_of_mem_tauTwoPrimes hpτ)
      (elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes hpτ)).exists_index_eq_pow
  have hqD : q ∣ Nat.card ↥D := by
    have hmul := Subgroup.card_mul_index (D.subgroupOf (commutator ↥L))
    rw [natCard_subgroupOf (inf_le_right : D ≤ commutator ↥L), hn] at hmul
    rcases (Nat.Prime.dvd_mul hq).1 (hmul ▸ hqL') with h | h
    · exact h
    · exact absurd ((Nat.prime_dvd_prime_iff_eq hq hp).1 (hq.dvd_of_dvd_pow h)) hqp
  obtain ⟨Y, hYL, hYne, hYq, h2⟩ :=
    have := hDnormal
    exists_isPGroup_two_le_elementaryAbelianPRank_inf_normalizer hp hq
      (elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes hpτ) hDp hqD
  have hbound := elementaryAbelianPRank_inf_normalizer_le_one_of_mem_tauTwoPrimes h₂ h₃ hGmin
    hM hL hnc hsd hp hpE hpτ hq hqσ hYL hYne hYq
  omega

theorem FBG_nonconjugate_intersection_excludes_tau_two
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FBG_sigma_prime_normalizer_narrow_rank_bound.{u})
    (h₃ : Statements.FNI_outside_sigma_plane_sylow.{u}) :
    Statements.FBG_nonconjugate_intersection_excludes_tau_two.{u} := by
  intro G _ _ hG M L E p hsetup hne
  exact notMem_tauTwoPrimes_of_commutator_ne_bot h₁ h₂ h₃ hG hsetup hne

end

end CFSG.FeitThompson.Proofs
