/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/RankOneAbelian.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianGeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianNormalRank
public import CFSG.LocalAnalysis.LargeEvenClassification.ConjugationGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.CyclicTwoAction
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.LocalRank
public import CFSG.LocalAnalysis.LargeEvenClassification.MaximalAbelian
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.WeakCoreTwoSubgroups
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open

namespace CFSG.LargeEvenClassification.Helpers

universe groupUniverse

theorem pGroup_generator_rank_one_cyclic {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] {prime : ℕ} (hprime : prime.Prime) (hpgroup : IsPGroup prime Ambient)
    (hrank : pGeneratorRank prime Ambient ≤ 1) : IsCyclic Ambient := by
  classical
  obtain ⟨generators, hgenerates, hcard⟩ := pGeneratorRank_generators hprime hpgroup
  obtain ⟨generator, hsubset⟩ := Finset.card_le_one_iff_subset_singleton.mp (hcard.le.trans hrank)
  have hclosureLe : Subgroup.closure (generators : Set Ambient) ≤ Subgroup.zpowers generator := by
    apply (Subgroup.closure_le _).mpr
    intro element helement
    have heq : element = generator := Finset.mem_singleton.mp (hsubset helement)
    exact heq ▸ Subgroup.mem_zpowers generator
  have htop : Subgroup.zpowers generator = ⊤ := top_unique (hgenerates ▸ hclosureLe)
  exact IsCyclic.mk ⟨generator, fun element => by
    obtain ⟨exponent, hexponent⟩ := Subgroup.mem_zpowers_iff.mp (htop ▸ Subgroup.mem_top element)
    exact ⟨exponent, hexponent⟩⟩

theorem rank_one_abelian_subgroup_cyclic {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] (Whole Abelian : Subgroup Ambient) (hle : Abelian ≤ Whole)
    (hpgroup : IsPGroup 2 Whole) (hrank : pRank 2 Whole ≤ 1)
    (hcommutative : IsMulCommutative Abelian) : IsCyclic Abelian := by
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let : CommGroup Abelian := { (inferInstance : Group Abelian) with
    mul_comm := @mul_comm' Abelian _ hcommutative }
  let Elementary := normalElementarySquareKernel Abelian hcommutative
  have helementaryLe : Elementary ≤ Abelian := Subgroup.map_subtype_le _
  have helementary := normalElementarySquareKernel_elementary Abelian hcommutative
  have helementaryPGroup : IsPGroup 2 Elementary :=
    (hpgroup.to_le hle).to_le helementaryLe
  obtain ⟨rank, hcard⟩ := helementaryPGroup.exists_card_eq
  have helementaryRank : rank ≤ 1 := by
    have hbound := pRank_mono (by decide : 1 < 2) (helementaryLe.trans hle)
    rw [elementary_pRank_card (by decide : 1 < 2) Elementary helementary hcard] at hbound
    exact hbound.trans hrank
  have hkernelCard : Nat.card (powMonoidHom 2 : Abelian →* Abelian).ker = 2 ^ rank := by
    exact (Nat.card_congr ((powMonoidHom 2 : Abelian →* Abelian).ker.equivMapOfInjective
      Abelian.subtype Abelian.subtype_injective).toEquiv).trans hcard
  have hgeneratorRank : pGeneratorRank 2 Abelian = rank := by
    unfold pGeneratorRank
    rw [commutative_frattini_card_eq_power_kernel Nat.prime_two (hpgroup.to_le hle), hkernelCard]
    exact Nat.log_pow (by decide : 1 < 2) rank
  exact pGroup_generator_rank_one_cyclic Nat.prime_two (hpgroup.to_le hle)
    (hgeneratorRank ▸ helementaryRank)

theorem rank_one_two_group_abelian_normal_cyclic {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] (hpgroup : IsPGroup 2 Ambient) (hrank : twoRank Ambient ≤ 1) :
    ∃ Normal : Subgroup Ambient, Normal.Normal ∧ IsCyclic Normal ∧
      Subgroup.centralizer (Normal : Set Ambient) = Normal := by
  have hbot : (⊥ : Subgroup Ambient).Normal ∧ IsMulCommutative (⊥ : Subgroup Ambient) :=
    ⟨inferInstance, inferInstance⟩
  obtain ⟨Normal, _, hmaximal⟩ := Finite.exists_le_maximal
    (p := fun Normal : Subgroup Ambient => Normal.Normal ∧ IsMulCommutative Normal) hbot
  obtain ⟨hnormal, hcommutative⟩ := hmaximal.prop
  let := hnormal
  have hcyclic : IsCyclic Normal := rank_one_abelian_subgroup_cyclic (⊤ : Subgroup Ambient) Normal le_top
    (hpgroup.to_subgroup ⊤) hrank hcommutative
  have hselfCentralizing := maximal_abelian_normal_selfCentralizing Nat.prime_two hpgroup Normal
    hcommutative (fun Larger hnormalLarger hcommutativeLarger hlarger =>
      hmaximal.2 ⟨hnormalLarger, hcommutativeLarger⟩ hlarger)
  exact ⟨Normal, hnormal, hcyclic, hselfCentralizing⟩

theorem rank_one_two_group_three_generators {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] (hpgroup : IsPGroup 2 Ambient) (hrank : twoRank Ambient ≤ 1)
    (Candidate : Subgroup Ambient) :
    ∃ generators : Finset Candidate,
      Subgroup.closure (generators : Set Candidate) = ⊤ ∧ generators.card ≤ 3 := by
  obtain ⟨Normal, hnormal, hcyclic, hselfCentralizing⟩ :=
    rank_one_two_group_abelian_normal_cyclic hpgroup hrank
  let := hnormal
  let := hcyclic
  exact selfCentralizing_conj_subgroup_generator_bound Nat.prime_two hpgroup Normal inferInstance
    hselfCentralizing Candidate (cyclic_pGeneratorRank_le_one Nat.prime_two (hpgroup.to_subgroup Normal))
    (cyclic_two_aut_subgroup_generator_rank (hpgroup.to_subgroup Normal)
      ((MulAut.conjNormal (H := Normal)).comp Candidate.subtype).range)

theorem rank_one_two_group_generator_rank_le_three {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] (hpgroup : IsPGroup 2 Ambient) (hrank : twoRank Ambient ≤ 1) :
    pGeneratorRank 2 Ambient ≤ 3 := by
  obtain ⟨generators, hgenerates, hcard⟩ := rank_one_two_group_three_generators hpgroup hrank ⊤
  have hbound : pGeneratorRank 2 (⊤ : Subgroup Ambient) ≤ 3 :=
    (pGeneratorRank_le_generators Nat.prime_two (hpgroup.to_subgroup ⊤) generators hgenerates).trans hcard
  rw [← pGeneratorRank_mulEquiv Nat.prime_two hpgroup (Subgroup.topEquiv.symm)] at hbound
  exact hbound

end CFSG.LargeEvenClassification.Helpers
