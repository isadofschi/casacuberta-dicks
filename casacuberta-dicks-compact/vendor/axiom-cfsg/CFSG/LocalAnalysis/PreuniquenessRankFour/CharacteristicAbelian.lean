/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/PreuniquenessRankFour/CharacteristicAbelian.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.PreuniquenessRankFour.Confinement
public import CFSG.LocalAnalysis.PreuniquenessRankFour.CriticalSubgroup
public import CFSG.LocalAnalysis.PreuniquenessRankFour.CriticalSymplectic
public import CFSG.LocalAnalysis.PreuniquenessRankFour.Helpers
public import CFSG.LocalAnalysis.PreuniquenessRankFour.InvolutionCentralizer
public import CFSG.LocalAnalysis.PreuniquenessRankFour.Nongeneration
public import CFSG.LocalAnalysis.PreuniquenessRankFour.RankTwo
public import CFSG.LocalAnalysis.PreuniquenessRankFour.SamePrimeAction
public import CFSG.Open.GLBDefs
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
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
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
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open
open CFSG.Open

namespace CFSG.PreuniquenessRankFour.Helpers

universe u

theorem centralPrimeTorsion_rank_eq_center_rank
    {source : Type u} [Group source] [Finite source]
    (prime : ℕ) (hprime : prime.Prime) :
    pRank prime (centralPrimeTorsion prime source) = pRank prime (Subgroup.center source) := by
  apply le_antisymm
  · apply pRank_mono prime hprime
    intro member hmember
    exact ((mem_centralPrimeTorsion prime member).mp hmember).1
  · obtain ⟨elementary, hcontained, helementary, hcard⟩ :=
      pRank_attained prime hprime (Subgroup.center source)
    apply le_csSup (pRank_bddAbove prime hprime _)
    refine ⟨elementary, ?_, helementary, hcard⟩
    intro member hmember
    exact (mem_centralPrimeTorsion prime member).mpr
      ⟨hcontained hmember, helementary.2 member hmember⟩

theorem noncyclic_commutative_pGroup_rank_at_least_two
    {source : Type u} [CommGroup source] [Finite source]
    (prime : ℕ) (hprime : prime.Prime) (hsource : IsPGroup prime source)
    (hnoncyclic : ¬ IsCyclic source) : 2 ≤ pRank prime (⊤ : Subgroup source) := by
  by_contra hsmall
  exact hnoncyclic (commutative_pGroup_isCyclic_of_rank_le_one prime hprime hsource (by omega))

theorem noncyclic_characteristic_abelian_pGroup_has_characteristic_elementary
    {source : Type u} [Group source] [Finite source]
    (prime : ℕ) (hprime : prime.Prime) (hsource : IsPGroup prime source)
    (abelian : Subgroup source) [abelian.Characteristic]
    (habelian : IsMulCommutative abelian) (hnoncyclic : ¬ IsCyclic abelian) :
    ∃ elementary : Subgroup source, elementary.Characteristic ∧
      elementary ≤ abelian ∧ IsElemAbelian prime elementary ∧ 2 ≤ pRank prime elementary := by
  let : IsMulCommutative abelian := habelian
  let : CommGroup abelian := IsMulCommutative.instCommGroup
  let torsion := centralPrimeTorsion prime abelian
  let : torsion.Characteristic := centralPrimeTorsion_characteristic prime
  let elementary := torsion.map abelian.subtype
  have htorsionRank : 2 ≤ pRank prime torsion := by
    rw [centralPrimeTorsion_rank_eq_center_rank prime hprime,
      Subgroup.center_eq_top]
    exact noncyclic_commutative_pGroup_rank_at_least_two prime hprime
      (hsource.to_subgroup abelian) hnoncyclic
  refine ⟨elementary, inferInstance, Subgroup.map_subtype_le torsion,
    elementary_abelian_map prime (centralPrimeTorsion_elementary prime) abelian.subtype, ?_⟩
  rw [pRank_map_of_injective prime hprime abelian.subtype Subtype.val_injective]
  exact htorsionRank

theorem no_large_characteristic_elementary_forces_characteristic_abelian_cyclic
    {source : Type u} [Group source] [Finite source]
    (prime : ℕ) (hprime : prime.Prime) (hsource : IsPGroup prime source)
    (hsmall : ∀ elementary : Subgroup source, elementary.Characteristic →
      IsElemAbelian prime elementary → pRank prime elementary ≤ 1)
    (abelian : Subgroup source) [abelian.Characteristic]
    (habelian : IsMulCommutative abelian) : IsCyclic abelian := by
  by_contra hnoncyclic
  obtain ⟨elementary, hcharacteristic, _, helementary, hrank⟩ :=
    noncyclic_characteristic_abelian_pGroup_has_characteristic_elementary prime hprime hsource
      abelian habelian hnoncyclic
  have hbound := hsmall elementary hcharacteristic helementary
  omega

theorem twoCore_has_cyclic_critical_center_or_large_characteristic_elementary
    {source : Type u} [Group source] [Finite source] :
    (∃ elementary : Subgroup (pCore 2 source), elementary.Characteristic ∧
      IsElemAbelian 2 elementary ∧ 2 ≤ pRank 2 elementary) ∨
    ∃ critical : Subgroup (pCore 2 source), critical.Characteristic ∧
      (frattini critical).map critical.subtype ≤ (Subgroup.center critical).map critical.subtype ∧
      ⁅(⊤ : Subgroup (pCore 2 source)), critical⁆ ≤ (Subgroup.center critical).map critical.subtype ∧
      Subgroup.centralizer (critical : Set (pCore 2 source)) =
        (Subgroup.center critical).map critical.subtype ∧ IsCyclic (Subgroup.center critical) := by
  classical
  by_cases hlarge : ∃ elementary : Subgroup (pCore 2 source), elementary.Characteristic ∧
      IsElemAbelian 2 elementary ∧ 2 ≤ pRank 2 elementary
  · exact Or.inl hlarge
  apply Or.inr
  let : Fact (Nat.Prime 2) := ⟨by norm_num⟩
  obtain ⟨critical, hcharacteristic, hfrattini, hcommutator, hcentralizer⟩ :=
    pGroup_has_characteristic_critical_subgroup 2 (pCore_isPGroup 2 (G := source))
  let : critical.Characteristic := hcharacteristic
  let center := (Subgroup.center critical).map critical.subtype
  let : center.Characteristic := inferInstance
  have hcenterCommutative : IsMulCommutative center := IsMulCommutative.of_comm (by
    intro first second
    apply Subtype.ext
    change (first : pCore 2 source) * (second : pCore 2 source) =
      (second : pCore 2 source) * (first : pCore 2 source)
    obtain ⟨firstLift, hfirst, hfirsteq⟩ := first.property
    obtain ⟨secondLift, hsecond, hsecondeq⟩ := second.property
    rw [← hfirsteq, ← hsecondeq]
    exact congrArg (fun member : critical => (member : pCore 2 source))
      (Subgroup.mem_center_iff.mp hfirst secondLift).symm)
  have hcenterCyclic : IsCyclic center :=
    no_large_characteristic_elementary_forces_characteristic_abelian_cyclic 2 (by norm_num)
      (pCore_isPGroup 2) (fun elementary hcharacteristic helementary => by
        by_contra hnotSmall
        exact hlarge ⟨elementary, hcharacteristic, helementary, by omega⟩) center hcenterCommutative
  have hcyclic : IsCyclic (Subgroup.center critical) :=
    ((Subgroup.center critical).equivMapOfInjective critical.subtype Subtype.val_injective).isCyclic.mpr hcenterCyclic
  exact ⟨critical, hcharacteristic, hfrattini, hcommutator, hcentralizer, hcyclic⟩

theorem escaping_primeCore_quotient_normal_pGroup_characteristic_abelian_isCyclic
    {ambient : Type u} [Group ambient] [Finite ambient]
    (prime : ℕ) (hprime : prime.Prime) (sylow : Sylow prime ambient)
    {overgroup source : Subgroup ambient}
    (hsylow : (sylow : Subgroup ambient) ≤ overgroup)
    (hcore : GLBWeakCore prime (sylow : Subgroup ambient) ≤ overgroup)
    (hrank : 3 ≤ pRank prime (source ⊓ overgroup))
    (hescape : ¬ source ≤ overgroup)
    [((GLBPrimeCore prime source).subgroupOf source).Normal]
    (normal : Subgroup (source ⧸ (GLBPrimeCore prime source).subgroupOf source))
    [normal.Normal] (hnormal : IsPGroup prime normal)
    (abelian : Subgroup normal) [abelian.Characteristic]
    (habelian : IsMulCommutative abelian) : IsCyclic abelian := by
  apply no_large_characteristic_elementary_forces_characteristic_abelian_cyclic
    prime hprime hnormal _ abelian habelian
  intro elementary hcharacteristic helementary
  let : elementary.Characteristic := hcharacteristic
  let image := elementary.map normal.subtype
  let : image.Normal := inferInstance
  have himageElementary : IsElemAbelian prime image :=
    elementary_abelian_map prime helementary normal.subtype
  have hbound := escaping_rank_three_primeCore_quotient_normal_elementary_rank_le_one
    prime hprime sylow hsylow hcore hrank hescape image himageElementary
  rw [pRank_map_of_injective prime hprime normal.subtype Subtype.val_injective] at hbound
  exact hbound

theorem escaping_primeCore_quotient_normal_pGroup_center_isCyclic
    {ambient : Type u} [Group ambient] [Finite ambient]
    (prime : ℕ) (hprime : prime.Prime) (sylow : Sylow prime ambient)
    {overgroup source : Subgroup ambient}
    (hsylow : (sylow : Subgroup ambient) ≤ overgroup)
    (hcore : GLBWeakCore prime (sylow : Subgroup ambient) ≤ overgroup)
    (hrank : 3 ≤ pRank prime (source ⊓ overgroup))
    (hescape : ¬ source ≤ overgroup)
    [((GLBPrimeCore prime source).subgroupOf source).Normal]
    (normal : Subgroup (source ⧸ (GLBPrimeCore prime source).subgroupOf source))
    [normal.Normal] (hnormal : IsPGroup prime normal) : IsCyclic (Subgroup.center normal) :=
  escaping_primeCore_quotient_normal_pGroup_characteristic_abelian_isCyclic prime hprime sylow
    hsylow hcore hrank hescape normal hnormal (Subgroup.center normal) inferInstance

theorem escaping_primeCore_quotient_normal_pGroup_critical_center_isCyclic
    {ambient : Type u} [Group ambient] [Finite ambient]
    (prime : ℕ) (hprime : prime.Prime) (sylow : Sylow prime ambient)
    {overgroup source : Subgroup ambient}
    (hsylow : (sylow : Subgroup ambient) ≤ overgroup)
    (hcore : GLBWeakCore prime (sylow : Subgroup ambient) ≤ overgroup)
    (hrank : 3 ≤ pRank prime (source ⊓ overgroup))
    (hescape : ¬ source ≤ overgroup)
    [((GLBPrimeCore prime source).subgroupOf source).Normal]
    (normal : Subgroup (source ⧸ (GLBPrimeCore prime source).subgroupOf source))
    [normal.Normal] (hnormal : IsPGroup prime normal)
    (critical : Subgroup normal) [critical.Characteristic] : IsCyclic (Subgroup.center critical) := by
  let center := (Subgroup.center critical).map critical.subtype
  let : center.Characteristic := inferInstance
  have hcommutative : IsMulCommutative center := IsMulCommutative.of_comm (by
    intro first second
    apply Subtype.ext
    change (first : normal) * (second : normal) = (second : normal) * (first : normal)
    obtain ⟨firstLift, hfirst, hfirsteq⟩ := first.property
    obtain ⟨secondLift, hsecond, hsecondeq⟩ := second.property
    rw [← hfirsteq, ← hsecondeq]
    exact congrArg (fun member : critical => (member : normal))
      (Subgroup.mem_center_iff.mp hfirst secondLift).symm)
  have hcyclic : IsCyclic center :=
    escaping_primeCore_quotient_normal_pGroup_characteristic_abelian_isCyclic prime hprime sylow
      hsylow hcore hrank hescape normal hnormal center hcommutative
  exact ((Subgroup.center critical).equivMapOfInjective critical.subtype Subtype.val_injective).isCyclic.mpr hcyclic

theorem maximal_local_without_large_characteristic_elementary_has_involution_and_common_sylow
    {ambient : Type u} [Group ambient] [Finite ambient]
    (hchar : IsCharTwoType ambient)
    {localGroup : Subgroup ambient} (hmaximal : GLBIsMaxTwoLocal localGroup)
    (hsmall : ∀ elementary : Subgroup (pCore 2 localGroup), elementary.Characteristic →
      IsElemAbelian 2 elementary → pRank 2 elementary ≤ 1) :
    (∃ subgroup : Subgroup ambient, Nat.card subgroup = 2 ∧
      subgroup ≤ pCoreOf 2 localGroup ∧ Subgroup.centralizer (subgroup : Set ambient) = localGroup) ∧
    ∀ sylow : Sylow 2 localGroup, ∃ ambientSylow : Sylow 2 ambient,
      (ambientSylow : Subgroup ambient) = (sylow : Subgroup localGroup).map localGroup.subtype := by
  rcases twoCore_has_cyclic_critical_center_or_large_characteristic_elementary
      (source := localGroup) with hlarge | hcritical
  · obtain ⟨elementary, hcharacteristic, helementary, hrank⟩ := hlarge
    have hbound := hsmall elementary hcharacteristic helementary
    omega
  obtain ⟨critical, hcharacteristic, _, _, hcentralizer, hcenter⟩ := hcritical
  let : critical.Characteristic := hcharacteristic
  have hselfcentralizer : Subgroup.centralizer (critical : Set (pCore 2 localGroup)) ≤ critical := by
    rw [hcentralizer]
    exact Subgroup.map_subtype_le _
  let : Nontrivial (pCore 2 localGroup) := (pCore 2 localGroup).nontrivial_iff_ne_bot.mpr
    (charTwo_local_twoCore_nontrivial localGroup hmaximal.1)
  let : Nontrivial critical := critical.nontrivial_iff_ne_bot.mpr
    (characteristic_critical_subgroup_nontrivial critical inferInstance hselfcentralizer)
  refine ⟨maximal_local_cyclic_critical_center_has_order_two_centralizer
    hmaximal critical hcenter inferInstance, ?_⟩
  intro sylow
  exact maximal_local_cyclic_critical_center_has_common_two_sylow
    hchar hmaximal critical hselfcentralizer hcenter inferInstance sylow

end CFSG.PreuniquenessRankFour.Helpers
