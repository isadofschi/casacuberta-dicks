/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/MacWilliamsReduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianCoordinates
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianGeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianNormalRank
public import CFSG.LocalAnalysis.LargeEvenClassification.ConjugationGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.GeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.LocalCore
public import CFSG.LocalAnalysis.LargeEvenClassification.LocalRank
public import CFSG.LocalAnalysis.LargeEvenClassification.MaximalAbelian
public import CFSG.LocalAnalysis.LargeEvenClassification.NormalFourGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallAbelianModels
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

theorem exists_maximal_abelian_normal {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] : ∃ Normal : Subgroup Ambient, Normal.Normal ∧ IsMulCommutative Normal ∧
      ∀ Larger : Subgroup Ambient,
        Larger.Normal → IsMulCommutative Larger → Normal ≤ Larger → Larger ≤ Normal := by
  have hbottom : (⊥ : Subgroup Ambient).Normal ∧ IsMulCommutative (⊥ : Subgroup Ambient) :=
    ⟨inferInstance, inferInstance⟩
  obtain ⟨Normal, _, hmaximal⟩ := Finite.exists_le_maximal
    (p := fun Normal : Subgroup Ambient => Normal.Normal ∧ IsMulCommutative Normal) hbottom
  refine ⟨Normal, hmaximal.1.1, hmaximal.1.2, ?_⟩
  intro Larger hnormal hcommutative hle
  exact hmaximal.2 ⟨hnormal, hcommutative⟩ hle

theorem small_rank_two_selfCentralizing_four_generators {Ambient : Type groupUniverse}
    [Group Ambient] [Finite Ambient] (hpgroup : IsPGroup 2 Ambient)
    (Normal : Subgroup Ambient) [Normal.Normal] {upper lower : ℕ}
    (hlower : 0 < lower) (hordered : lower ≤ upper) (hsmall : upper + lower ≤ 3)
    (coordinates : Normal ≃* Multiplicative (ZMod (2 ^ upper)) ×
      Multiplicative (ZMod (2 ^ lower)))
    (hselfCentralizing : Subgroup.centralizer (Normal : Set Ambient) = Normal)
    (SubgroupOfAmbient : Subgroup Ambient) :
    ∃ generators : Finset SubgroupOfAmbient,
      Subgroup.closure (generators : Set SubgroupOfAmbient) = ⊤ ∧ generators.card ≤ 4 := by
  have hcases : (upper = 1 ∧ lower = 1) ∨ (upper = 2 ∧ lower = 1) := by omega
  rcases hcases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · have hcommutative : IsMulCommutative Normal := by
      apply isMulCommutative_iff.mpr
      intro first second
      apply coordinates.injective
      rw [map_mul, map_mul, mul_comm]
    have hcard : Nat.card Normal = 4 := by
      rw [Nat.card_congr coordinates.toEquiv, Nat.card_eq_fintype_card]
      decide
    obtain ⟨generators, hgenerates, hcardBound⟩ := abelian_normal_four_three_generators hpgroup Normal
      hcommutative hcard hselfCentralizing SubgroupOfAmbient
    exact ⟨generators, hgenerates, hcardBound.trans (by decide)⟩
  · exact fourTwo_selfCentralizing_four_generators hpgroup Normal coordinates
      hselfCentralizing SubgroupOfAmbient

theorem no_normal_eight_large_generator_rank_coordinates {Ambient : Type groupUniverse}
    [Group Ambient] [Finite Ambient] (hpgroup : IsPGroup 2 Ambient)
    (hnoEight : ∀ Elementary : Subgroup Ambient, Elementary.Normal →
      IsElemAbelian 2 Elementary → Nat.card Elementary ≠ 8)
    (hlarge : 5 ≤ pGeneratorRank 2 Ambient) :
    ∃ (Normal : Subgroup Ambient) (upper lower : ℕ), Normal.Normal ∧ IsMulCommutative Normal ∧
      Subgroup.centralizer (Normal : Set Ambient) = Normal ∧ 0 < lower ∧ lower ≤ upper ∧
      4 ≤ upper + lower ∧
      Nonempty (Normal ≃* Multiplicative (ZMod (2 ^ upper)) ×
        Multiplicative (ZMod (2 ^ lower))) := by
  obtain ⟨Normal, hnormal, hcommutative, hmaximal⟩ := exists_maximal_abelian_normal (Ambient := Ambient)
  let := hnormal
  let : CommGroup Normal := { (inferInstance : Group Normal) with
    mul_comm := @mul_comm' Normal _ hcommutative }
  have hselfCentralizing := maximal_abelian_normal_selfCentralizing Nat.prime_two hpgroup
    Normal hcommutative hmaximal
  obtain ⟨normalGenerators, hnormalGenerates, hnormalCard⟩ :=
    no_normal_eight_abelian_normal_two_generators hpgroup hnoEight Normal hcommutative
  have hnormalRank := (pGeneratorRank_le_generators Nat.prime_two
    (hpgroup.to_subgroup Normal) normalGenerators hnormalGenerates).trans hnormalCard
  have hrankTop : pGeneratorRank 2 (⊤ : Subgroup Ambient) = pGeneratorRank 2 Ambient :=
    pGeneratorRank_mulEquiv Nat.prime_two (hpgroup.to_subgroup ⊤) Subgroup.topEquiv
  rcases commutative_pGroup_rank_two_coordinates Nat.prime_two (hpgroup.to_subgroup Normal)
      hnormalRank with hcyclic | ⟨upper, lower, hlower, hordered, ⟨coordinates⟩⟩
  · let := hcyclic
    obtain ⟨generators, hgenerates, hcard⟩ := cyclic_maximal_abelian_normal_three_generators
      hpgroup Normal hmaximal ⊤
    have hbound := (pGeneratorRank_le_generators Nat.prime_two (hpgroup.to_subgroup ⊤)
      generators hgenerates).trans hcard
    rw [hrankTop] at hbound
    omega
  · have hlargeExponents : 4 ≤ upper + lower := by
      by_contra hsmall
      obtain ⟨generators, hgenerates, hcard⟩ := small_rank_two_selfCentralizing_four_generators
        hpgroup Normal hlower hordered (by omega) coordinates hselfCentralizing ⊤
      have hbound := (pGeneratorRank_le_generators Nat.prime_two (hpgroup.to_subgroup ⊤)
        generators hgenerates).trans hcard
      rw [hrankTop] at hbound
      omega
    exact ⟨Normal, upper, lower, hnormal, hcommutative, hselfCentralizing,
      hlower, hordered, hlargeExponents, ⟨coordinates⟩⟩

theorem large_even_local_core_pGeneratorRank (Ambient : Type groupUniverse) [Group Ambient]
    [Finite Ambient] [IsSimpleGroup Ambient]
    (hnonab : ∃ first second : Ambient, first * second ≠ second * first)
    (hK : IsKProperByOrder Ambient) (hchar : IsCharTwoType Ambient) (hrank : 4 ≤ evenRank Ambient) :
    ∃ (prime : ℕ) (Local Elementary : Subgroup Ambient),
      prime ∈ oddLocalPrimes 4 Ambient ∧ IsTwoLocal Local ∧ Local ≠ ⊤ ∧ IsKProperByOrder Local ∧
      Elementary ≤ Local ∧ IsElemAbelian prime Elementary ∧
      Nat.card Elementary = prime ^ evenRank Ambient ∧ pCoreOf 2 Local ≠ ⊥ ∧
      2 * evenRank Ambient ≤ pGeneratorRank 2 (CFSG.Open.pCore 2 Local) := by
  obtain ⟨prime, Local, Elementary, hprime, hlocal, hproper, hlocalK, hle, helementary,
    hcard, hcore, hgenerators⟩ :=
    large_even_local_core_generator_bound Ambient hnonab hK hchar hrank
  obtain ⟨generators, hgenerates, hgeneratorCard⟩ :=
    pGeneratorRank_generators Nat.prime_two (pCore_isPGroup Local 2)
  refine ⟨prime, Local, Elementary, hprime, hlocal, hproper, hlocalK, hle, helementary,
    hcard, hcore, ?_⟩
  exact hgeneratorCard ▸ hgenerators generators hgenerates

theorem large_even_core_rank_two_alternative (Ambient : Type groupUniverse) [Group Ambient]
    [Finite Ambient] [IsSimpleGroup Ambient]
    (hnonab : ∃ first second : Ambient, first * second ≠ second * first)
    (hK : IsKProperByOrder Ambient) (hchar : IsCharTwoType Ambient) (hrank : 4 ≤ evenRank Ambient) :
    ∃ (prime : ℕ) (Local Elementary : Subgroup Ambient),
      prime ∈ oddLocalPrimes 4 Ambient ∧ IsTwoLocal Local ∧ Local ≠ ⊤ ∧ IsKProperByOrder Local ∧
      Elementary ≤ Local ∧ IsElemAbelian prime Elementary ∧
      Nat.card Elementary = prime ^ evenRank Ambient ∧ pCoreOf 2 Local ≠ ⊥ ∧
      2 * evenRank Ambient ≤ pGeneratorRank 2 (CFSG.Open.pCore 2 Local) ∧
      ((∃ Eight : Subgroup (CFSG.Open.pCore 2 Local),
        Eight.Normal ∧ IsElemAbelian 2 Eight ∧ Nat.card Eight = 8) ∨
      ∃ (Normal : Subgroup (CFSG.Open.pCore 2 Local)) (upper lower : ℕ),
        Normal.Normal ∧ IsMulCommutative Normal ∧
        Subgroup.centralizer (Normal : Set (CFSG.Open.pCore 2 Local)) = Normal ∧
        0 < lower ∧ lower ≤ upper ∧ 4 ≤ upper + lower ∧
        Nonempty (Normal ≃* Multiplicative (ZMod (2 ^ upper)) ×
          Multiplicative (ZMod (2 ^ lower)))) := by
  obtain ⟨prime, Local, Elementary, hprime, hlocal, hproper, hlocalK, hle, helementary,
    hcard, hcore, hgeneratorRank⟩ :=
    large_even_local_core_pGeneratorRank Ambient hnonab hK hchar hrank
  refine ⟨prime, Local, Elementary, hprime, hlocal, hproper, hlocalK, hle, helementary,
    hcard, hcore, hgeneratorRank, ?_⟩
  classical
  by_cases hexists : ∃ Eight : Subgroup (CFSG.Open.pCore 2 Local),
      Eight.Normal ∧ IsElemAbelian 2 Eight ∧ Nat.card Eight = 8
  · exact Or.inl hexists
  · right
    apply no_normal_eight_large_generator_rank_coordinates (pCore_isPGroup Local 2)
    · intro Eight hnormal helementary height
      exact hexists ⟨Eight, hnormal, helementary, height⟩
    · omega

end CFSG.LargeEvenClassification.Helpers
