/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection1/Basic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar
public import Mathlib.GroupTheory.SpecificGroups.ZGroup

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

public section

lemma CFSG.IsPiGroup.of_surjective {π : Set Nat.Primes} {G H : Type*} [Group G] [Finite G] [Group H]
    [Finite H] (hG : IsPiGroup π G) (f : G →* H) (hf : Function.Surjective f) :
    IsPiGroup π H := by
  rw [IsPiGroup_iff π H]
  intro p hp
  exact (IsPiGroup_iff π G).1 hG p (hp.trans (Subgroup.card_dvd_of_surjective hf))

lemma CFSG.IsPiGroup.of_injective {π : Set Nat.Primes} {G H : Type*} [Group G] [Finite G] [Group H]
    [Finite H] (hH : IsPiGroup π H) (f : G →* H) (hf : Function.Injective f) :
    IsPiGroup π G := by
  let e : G ≃* f.range := MulEquiv.ofBijective f.rangeRestrict
    ⟨by
        intro x y hxy
        exact hf (congrArg Subtype.val hxy)
      , f.rangeRestrict_surjective⟩
  rw [IsPiGroup_iff π G]
  intro p hp
  refine (IsPiGroup_iff π f.range).1 (by
    rw [IsPiGroup_iff π f.range]
    intro q hq
    exact (IsPiGroup_iff π H).1 hH q (hq.trans (Subgroup.card_subgroup_dvd_card f.range))) p ?_
  simpa [Nat.card_congr e.toEquiv] using hp

lemma CFSG.IsPiGroup.of_equiv {π : Set Nat.Primes} {G H : Type*} [Group G] [Finite G] [Group H]
    [Finite H] (hH : IsPiGroup π H) (e : G ≃* H) :
    IsPiGroup π G :=
  IsPiGroup.of_injective (π := π) (G := G) (H := H) hH e.toMonoidHom e.injective

lemma CFSG.IsPiSubgroup.isPiGroup {π : Set Nat.Primes} {G : Type*} [Group G] [Finite G] (H : Subgroup G)
    (hH : IsPiSubgroup (G := G) π H) :
    IsPiGroup π ↥H := by
  rw [IsPiGroup_iff π ↥H]
  intro p hp
  exact hH p (by simpa using hp)

lemma CFSG.IsPiGroup.isPiSubgroup {π : Set Nat.Primes} {G : Type*} [Group G] [Finite G] (H : Subgroup G)
    (hH : IsPiGroup π ↥H) :
    IsPiSubgroup (G := G) π H := by
  intro p hp
  exact (IsPiGroup_iff π ↥H).1 hH p (by simpa using hp)

lemma CFSG.IsPiGroup.pi {π : Set Nat.Primes} {α G : Type*} [Finite α] [Group G] [Finite G]
    (hG : IsPiGroup π G) :
    IsPiGroup π (α → G) := by
  rw [IsPiGroup_iff π (α → G)]
  intro p hp
  exact (IsPiGroup_iff π G).1 hG p <|
    p.2.dvd_of_dvd_pow (by simpa [Nat.card_fun] using hp)


lemma CFSG.IsPiGroup.of_normal_subgroup_and_quotient {π : Set Nat.Primes} {G : Type*} [Group G] [Finite G]
    (H : Subgroup G) [H.Normal] (hH : IsPiSubgroup (G := G) π H)
    (hquot : IsPiGroup π (G ⧸ H)) :
    IsPiGroup π G := by
  rw [IsPiGroup_iff π G]
  intro p hp
  rcases p.2.dvd_mul.mp (by
    rw [← H.card_mul_index, H.index_eq_card] at hp
    exact hp) with hpH | hpquot
  · exact hH p hpH
  · exact (IsPiGroup_iff π (G ⧸ H)).1 hquot p hpquot

lemma CFSG.IsPiGroup.quotient {π : Set Nat.Primes} {G : Type*} [Group G] [Finite G]
    (hG : IsPiGroup π G) (H : Subgroup G) [H.Normal] :
    IsPiGroup π (G ⧸ H) :=
  IsPiGroup.of_surjective (π := π) (G := G) (H := G ⧸ H) hG
    (QuotientGroup.mk' H) (QuotientGroup.mk'_surjective (N := H))

lemma CFSG.fixingSubgroupOf_univ_eq_ker_toMulAut {G A : Type*} [Group G] [Group A]
    [MulDistribMulAction A G] :
    fixingSubgroupOf A G (Set.univ : Set G) = (MulDistribMulAction.toMulAut A G).ker := by
  ext a
  rw [MonoidHom.mem_ker, fixingSubgroupOf, mem_fixingSubgroup_iff]
  constructor
  · intro ha
    ext g
    exact ha g (by simp)
  · intro ha g _
    exact DFunLike.congr_fun ha g

theorem CFSG.centerIn_eq_map_center_local {G : Type*} [Group G] (H : Subgroup G) :
    centerIn H = (Subgroup.center H).map H.subtype := by
  simp [centerIn]
  ext x
  constructor
  · rintro ⟨hxH, hx_centralizer⟩
    refine ⟨⟨x, hxH⟩, ?_, rfl⟩
    exact Subgroup.mem_center_iff.mpr fun h =>
      Subtype.ext (Subgroup.mem_centralizer_iff.mp hx_centralizer (h : G) h.property)
  · rintro ⟨h, hh, rfl⟩
    refine ⟨h.property, ?_⟩
    intro g hg
    calc
      g * (h : G) = (⟨g, hg⟩ * h : H).val := by simp
      _ = (h * ⟨g, hg⟩ : H).val := by
            rw [Subgroup.mem_center_iff.mp hh ⟨g, hg⟩]
      _ = (h : G) * g := by simp


end
