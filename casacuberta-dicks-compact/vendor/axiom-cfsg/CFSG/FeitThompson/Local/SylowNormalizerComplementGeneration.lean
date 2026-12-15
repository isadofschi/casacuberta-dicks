/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SylowNormalizerComplementGeneration.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.SolvableHallExistence
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonPrimeFixedComplementLayout
import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
import CFSG.FeitThompson.Local.NormalComplementDerivedIntersection
import CFSG.FeitThompson.Local.NormalComplementSylowDerivedIntersection
import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SolvableDerivedKernelCommutators
import CFSG.FeitThompson.Local.SylowNormalizerDerivedSubgroup
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson

universe u

private theorem natCard_subgroupOf_eq_of_le' {G : Type*} [Group G] {M P : Subgroup G}
    (h : P ≤ M) : Nat.card (P.subgroupOf M) = Nat.card P := by
  have e := Subgroup.equivMapOfInjective (P.subgroupOf M) M.subtype M.subtype_injective
  rw [Subgroup.map_subgroupOf_eq_of_le h] at e
  exact Nat.card_congr e.toEquiv

theorem FPL_global_sylow_complement_generation
    (h₁ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FPL_global_sylow_complement_generation.{u} := by
  intro G _ _ hG p hp P hPne hPsyl L hL
  subst hL
  have := Fact.mk hp
  have := hG.simple
  have : Finite G := Finite.of_fintype G
  obtain ⟨-, hPcard⟩ := hPsyl
  rw [Subgroup.card_top] at hPcard
  have hPp : IsPGroup p P := IsPGroup.of_card hPcard
  have hLne : (normalizer (P : Set G)) ≠ ⊤ :=
    (normalizer_lt_top_of_isPGroup hG.nonabelian hp hPne hPp).ne
  have hLsol : Group.IsSolvable ↥(normalizer (P : Set G)) := hG.solvable _ hLne
  have hPL : P ≤ normalizer (P : Set G) := Subgroup.le_normalizer
  have hPLn : (P.subgroupOf (normalizer (P : Set G))).Normal := Subgroup.normal_in_normalizer
  have hPLcard : Nat.card (P.subgroupOf (normalizer (P : Set G)))
      = p ^ (Nat.card ↥(normalizer (P : Set G))).factorization p := by
    rw [natCard_subgroupOf_eq_of_le' hPL]
    exact natCard_eq_pow_factorization_of_le hp hPL hPcard
  set SP : Sylow p ↥(normalizer (P : Set G)) := Sylow.ofCard _ hPLcard with hSP
  have hSPcoe : (SP : Subgroup ↥(normalizer (P : Set G))) = P.subgroupOf (normalizer (P : Set G)) :=
    Sylow.coe_ofCard _ _
  have hmapP : Subgroup.map (normalizer (P : Set G)).subtype
      (P.subgroupOf (normalizer (P : Set G))) = P := Subgroup.map_subgroupOf_eq_of_le hPL
  constructor
  ·
    obtain ⟨H, hH⟩ := exists_isHallSubgroup (X := ↥(normalizer (P : Set G))) ({p}ᶜ)
    refine ⟨H.map (normalizer (P : Set G)).subtype, Subgroup.map_subtype_le _, ?_, ?_⟩
    · have hcard : Nat.card (H.map (normalizer (P : Set G)).subtype) = Nat.card H :=
        (Nat.card_congr (Subgroup.equivMapOfInjective H _
          (normalizer (P : Set G)).subtype_injective).toEquiv).symm
      rw [hcard]
      intro hdvd
      exact isPiNumber_iff.1 hH.natCard p
        (Nat.mem_primeFactors.2 ⟨hp, hdvd, Nat.card_pos.ne'⟩) rfl
    · have hsub : (H.map (normalizer (P : Set G)).subtype).subgroupOf
          (normalizer (P : Set G)) = H :=
        Subgroup.comap_map_eq_self_of_injective (normalizer (P : Set G)).subtype_injective H
      have heq : (H.map (normalizer (P : Set G)).subtype).relIndex (normalizer (P : Set G))
          = H.index := by rw [Subgroup.relIndex, hsub]
      rw [heq]
      refine exists_eq_pow_of_isPiNumber_singleton Subgroup.index_ne_zero_of_finite ?_
      simpa using hH.index
  · intro V hVL hVp ⟨k, hVk⟩
    have hVsub : Nat.card (V.subgroupOf (normalizer (P : Set G))) = Nat.card V :=
      natCard_subgroupOf_eq_of_le' hVL
    have hidx : (V.subgroupOf (normalizer (P : Set G))).index = p ^ k := by
      rw [← hVk]; rfl
    have hcompl := isComplement'_sylow_of_index_eq_pow hp (by rw [hVsub]; exact hVp) hidx SP
    rw [hSPcoe] at hcompl
    have hsup : V ⊔ P = normalizer (P : Set G) := by
      have h := congrArg (Subgroup.map (normalizer (P : Set G)).subtype) hcompl.sup_eq_top
      rw [Subgroup.map_sup, Subgroup.map_subgroupOf_eq_of_le hVL, hmapP,
        ← MonoidHom.range_eq_map, Subgroup.range_subtype] at h
      exact h
    have hinf : P ⊓ V = ⊥ := by
      have h := congrArg (Subgroup.map (normalizer (P : Set G)).subtype)
        (disjoint_iff.1 hcompl.disjoint)
      rw [Subgroup.map_inf _ _ _ (normalizer (P : Set G)).subtype_injective,
        Subgroup.map_subgroupOf_eq_of_le hVL, hmapP, Subgroup.map_bot] at h
      rw [inf_comm]; exact h
    refine ⟨by rw [sup_comm]; exact hsup, hinf, ?_, ?_, ?_⟩
    ·
      have hder : P ≤ ⁅normalizer (P : Set G), normalizer (P : Set G)⁆ :=
        FPL_global_sylow_normalizer_derived h₁ G hG p hp P hPne ⟨le_top, by
          rw [Subgroup.card_top]; exact hPcard⟩
      have hderL : P.subgroupOf (normalizer (P : Set G))
          ≤ _root_.commutator ↥(normalizer (P : Set G)) := by
        rw [commutator_eq_subgroupOf_commutator]
        exact Subgroup.subgroupOf_mono _ hder
      have hsup' : P.subgroupOf (normalizer (P : Set G))
          ⊔ V.subgroupOf (normalizer (P : Set G)) = ⊤ := by
        rw [sup_comm]; exact hcompl.sup_eq_top
      have hinf' : P.subgroupOf (normalizer (P : Set G))
          ⊓ V.subgroupOf (normalizer (P : Set G)) = ⊥ := by
        rw [inf_comm]; exact disjoint_iff.1 hcompl.disjoint
      have hcc := eq_commutator_of_isSolvable_of_le_commutator
        (P.subgroupOf (normalizer (P : Set G))) (V.subgroupOf (normalizer (P : Set G)))
        hsup' hinf' hderL
      have h := congrArg (Subgroup.map (normalizer (P : Set G)).subtype) hcc
      rw [hmapP, Subgroup.map_commutator, hmapP, Subgroup.map_subgroupOf_eq_of_le hVL] at h
      exact h.symm
    ·
      exact Odd.of_dvd_nat (Odd.of_dvd_nat hG.odd (Subgroup.card_subgroup_dvd_card V))
        (by rw [← Subgroup.index_eq_card]; exact Subgroup.index_dvd_card _)
    ·
      intro hdvd
      exact hVp (hdvd.trans (by rw [← Subgroup.index_eq_card]; exact Subgroup.index_dvd_card _))

end

end CFSG.FeitThompson.Proofs
