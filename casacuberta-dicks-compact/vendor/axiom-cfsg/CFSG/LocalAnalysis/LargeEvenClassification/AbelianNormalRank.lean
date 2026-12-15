/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/AbelianNormalRank.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.ElementaryLinear
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniElementary
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.GeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.NormalElementary
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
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

@[expose] def normalElementarySquareKernel {Ambient : Type groupUniverse} [Group Ambient]
    (Normal : Subgroup Ambient) (hcommutative : IsMulCommutative Normal) : Subgroup Ambient := by
  let : CommGroup Normal := { (inferInstance : Group Normal) with
    mul_comm := @mul_comm' Normal _ hcommutative }
  exact (powMonoidHom 2 : Normal →* Normal).ker.map Normal.subtype

theorem normalElementarySquareKernel_normal {Ambient : Type groupUniverse} [Group Ambient]
    (Normal : Subgroup Ambient) [Normal.Normal] (hcommutative : IsMulCommutative Normal) :
    (normalElementarySquareKernel Normal hcommutative).Normal := by
  let : CommGroup Normal := { (inferInstance : Group Normal) with
    mul_comm := @mul_comm' Normal _ hcommutative }
  constructor
  intro element helement conjugator
  obtain ⟨entry, hentry, rfl⟩ := Subgroup.mem_map.mp helement
  refine Subgroup.mem_map.mpr ⟨MulAut.conjNormal conjugator entry, ?_, rfl⟩
  change (MulAut.conjNormal conjugator entry) ^ 2 = 1
  change entry ^ 2 = 1 at hentry
  rw [← map_pow, hentry, map_one]

theorem normalElementarySquareKernel_elementary {Ambient : Type groupUniverse} [Group Ambient]
    (Normal : Subgroup Ambient) (hcommutative : IsMulCommutative Normal) :
    IsElemAbelian 2 (normalElementarySquareKernel Normal hcommutative) := by
  have hle : normalElementarySquareKernel Normal hcommutative ≤ Normal := Subgroup.map_subtype_le _
  constructor
  · apply isMulCommutative_iff.mpr
    intro first second
    apply Subtype.ext
    change (first : Ambient) * second = (second : Ambient) * first
    exact congrArg (fun entry : Normal => (entry : Ambient))
      (@mul_comm' Normal _ hcommutative ⟨first, hle first.property⟩ ⟨second, hle second.property⟩)
  · intro element helement
    obtain ⟨entry, hentry, rfl⟩ := Subgroup.mem_map.mp helement
    have hpow : entry ^ 2 = 1 := hentry
    exact congrArg (fun normalElement : Normal => (normalElement : Ambient)) hpow

theorem commutative_frattini_card_le_square_kernel {Ambient : Type groupUniverse}
    [CommGroup Ambient] [Finite Ambient] (hpgroup : IsPGroup 2 Ambient) :
    Nat.card (Ambient ⧸ frattini Ambient) ≤ Nat.card (powMonoidHom 2 : Ambient →* Ambient).ker := by
  let powerMap := (powMonoidHom 2 : Ambient →* Ambient)
  have hrangeLe : powerMap.range ≤ frattini Ambient := by
    intro element helement
    obtain ⟨source, rfl⟩ := helement
    exact pGroup_pow_mem_frattini Nat.prime_two hpgroup source
  let : powerMap.range.Normal := inferInstance
  let projection := QuotientGroup.map powerMap.range (frattini Ambient) (MonoidHom.id Ambient)
    (by simpa only [Subgroup.comap_id] using hrangeLe)
  have hprojection : Function.Surjective projection := by
    intro coset
    obtain ⟨element, helement⟩ := QuotientGroup.mk'_surjective (frattini Ambient) coset
    refine ⟨QuotientGroup.mk' powerMap.range element, ?_⟩
    change QuotientGroup.map powerMap.range (frattini Ambient) (MonoidHom.id Ambient) _
      (QuotientGroup.mk' powerMap.range element) = coset
    rw [QuotientGroup.map_mk']
    exact helement
  have hquotientCard : Nat.card (Ambient ⧸ powerMap.range) = Nat.card powerMap.ker := by
    have hfirst := Subgroup.card_eq_card_quotient_mul_card_subgroup powerMap.range
    have hsecond := Subgroup.card_eq_card_quotient_mul_card_subgroup powerMap.ker
    rw [Nat.card_congr (QuotientGroup.quotientKerEquivRange powerMap).toEquiv] at hsecond
    have hpositive : 0 < Nat.card powerMap.range := Nat.card_pos
    nlinarith
  rw [← hquotientCard]
  exact Nat.card_le_card_of_surjective projection hprojection

theorem no_normal_eight_abelian_normal_frattini_card {Ambient : Type groupUniverse}
    [Group Ambient] [Finite Ambient] (hpgroup : IsPGroup 2 Ambient)
    (hnoEight : ∀ Elementary : Subgroup Ambient, Elementary.Normal →
      IsElemAbelian 2 Elementary → Nat.card Elementary ≠ 8)
    (Normal : Subgroup Ambient) [Normal.Normal] (hcommutative : IsMulCommutative Normal) :
    Nat.card (Normal ⧸ frattini Normal) ≤ 4 := by
  let : CommGroup Normal := { (inferInstance : Group Normal) with
    mul_comm := @mul_comm' Normal _ hcommutative }
  let Elementary := normalElementarySquareKernel Normal hcommutative
  let : Elementary.Normal := normalElementarySquareKernel_normal Normal hcommutative
  have helementary := normalElementarySquareKernel_elementary Normal hcommutative
  have hcardSmall : Nat.card Elementary < 8 := by
    by_contra hlarge
    obtain ⟨Eight, hnormal, _, helementaryEight, hcardEight⟩ :=
      normal_elementary_subgroup_order 3 Nat.prime_two hpgroup Elementary helementary (by omega)
    exact hnoEight Eight hnormal helementaryEight (by norm_num at hcardEight ⊢; exact hcardEight)
  have hpElementary : IsPGroup 2 Elementary := hpgroup.to_subgroup Elementary
  obtain ⟨rank, hcard⟩ := hpElementary.exists_card_eq
  have hrank : rank ≤ 2 := by
    by_contra hlarge
    have hpower : 2 ^ 3 ≤ 2 ^ rank := Nat.pow_le_pow_right (by decide) (by omega)
    rw [← hcard] at hpower
    norm_num at hpower
    omega
  have hcardBound : Nat.card Elementary ≤ 4 := by
    rw [hcard]
    exact (Nat.pow_le_pow_right (by decide : 0 < 2) hrank).trans (by norm_num)
  have hkernelCard : Nat.card (powMonoidHom 2 : Normal →* Normal).ker = Nat.card Elementary := by
    exact (Subgroup.card_map_of_injective Subtype.val_injective).symm
  exact (commutative_frattini_card_le_square_kernel (hpgroup.to_subgroup Normal)).trans
    (hkernelCard ▸ hcardBound)

theorem no_normal_eight_abelian_normal_two_generators {Ambient : Type groupUniverse}
    [Group Ambient] [Finite Ambient] (hpgroup : IsPGroup 2 Ambient)
    (hnoEight : ∀ Elementary : Subgroup Ambient, Elementary.Normal →
      IsElemAbelian 2 Elementary → Nat.card Elementary ≠ 8)
    (Normal : Subgroup Ambient) [Normal.Normal] (hcommutative : IsMulCommutative Normal) :
    ∃ generators : Finset Normal,
      Subgroup.closure (generators : Set Normal) = ⊤ ∧ generators.card ≤ 2 := by
  let hpnormal := hpgroup.to_subgroup Normal
  let : CommGroup (Normal ⧸ frattini Normal) := pGroupFrattiniCommGroup Nat.prime_two hpnormal
  let module : Module (ZMod 2) (Additive (Normal ⧸ frattini Normal)) :=
    elementaryZModModule (pGroup_frattini_quotient_exponent Nat.prime_two hpnormal)
  obtain ⟨generators, hgenerates, hgeneratorCard⟩ :=
    exists_frattini_basis_generators Nat.prime_two hpnormal module
  have hcard := no_normal_eight_abelian_normal_frattini_card hpgroup hnoEight Normal hcommutative
  have hdimension : Module.finrank (ZMod 2) (Additive (Normal ⧸ frattini Normal)) ≤ 2 := by
    have hlinearCard := Module.natCard_eq_pow_finrank
      (K := ZMod 2) (V := Additive (Normal ⧸ frattini Normal))
    have heq : Nat.card (Additive (Normal ⧸ frattini Normal)) =
        Nat.card (Normal ⧸ frattini Normal) := Nat.card_congr Additive.ofMul.symm
    rw [heq] at hlinearCard
    have hfieldCard : Nat.card (ZMod 2) = 2 := by
      rw [Nat.card_eq_fintype_card, ZMod.card]
    rw [hfieldCard] at hlinearCard
    rw [hlinearCard] at hcard
    exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hcard
  exact ⟨generators, hgenerates, hgeneratorCard.trans hdimension⟩

end CFSG.LargeEvenClassification.Helpers
