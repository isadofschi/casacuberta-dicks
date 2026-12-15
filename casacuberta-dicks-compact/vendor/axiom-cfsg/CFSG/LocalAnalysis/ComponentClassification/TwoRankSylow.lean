/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/TwoRankSylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.Helpers
public import CFSG.LocalAnalysis.ComponentClassification.TwoRankTransport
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open

namespace CFSG.ComponentClassification.TwoRankSylow

theorem invariant {G : Type*} [Group G] [Finite G] (sylow : Sylow 2 G) :
    twoRank (sylow : Subgroup G) = twoRank G := by
  apply le_antisymm (TwoRankTransport.injective (sylow : Subgroup G).subtype
    (sylow : Subgroup G).subtype_injective)
  obtain ⟨elementary, helementary, hcard⟩ := Helpers.twoRank_witness G
  have htwo : IsPGroup 2 elementary := IsPGroup.of_card hcard
  obtain ⟨containing, hcontained⟩ := htwo.exists_le_sylow
  obtain ⟨actor, hactor⟩ := MulAction.exists_smul_eq G containing sylow
  have hmap := Subgroup.map_mono (f := (MulAut.conj actor).toMonoidHom) hcontained
  have hsubgroup := congrArg (fun chosen : Sylow 2 G => (chosen : Subgroup G)) hactor
  change (containing : Subgroup G).map (MulAut.conj actor).toMonoidHom = sylow at hsubgroup
  rw [hsubgroup] at hmap
  let image := elementary.map (MulAut.conj actor).toMonoidHom
  have helementaryImage : IsElemAbelian 2 image :=
    TwoRankTransport.elementary_map (MulAut.conj actor).toMonoidHom elementary helementary
  have himageRank : twoRank G ≤ pRank 2 image := by
    apply TwoRankTransport.rank_le image image le_rfl helementaryImage
    rw [Subgroup.card_map_of_injective (MulAut.conj actor).injective]
    exact hcard
  rw [TwoRankTransport.subgroup]
  exact himageRank.trans (TwoRankTransport.mono hmap)

theorem positive {G : Type*} [Group G] [Finite G] (heven : Even (Nat.card G)) : 1 ≤ twoRank G := by
  obtain ⟨member, horder⟩ := exists_prime_orderOf_dvd_card' (G := G) 2 (even_iff_two_dvd.mp heven)
  let cyclic := Subgroup.zpowers member
  have helementary : IsElemAbelian 2 cyclic := by
    constructor
    · infer_instance
    · intro element hmem
      obtain ⟨exponent, rfl⟩ := Subgroup.mem_zpowers_iff.mp hmem
      have hsquare : member ^ 2 = 1 := by rw [← horder]; exact pow_orderOf_eq_one member
      rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast,
        hsquare, one_zpow]
  apply TwoRankTransport.rank_le (⊤ : Subgroup G) cyclic le_top helementary
  rw [Nat.card_zpowers, horder]
  rfl

end CFSG.ComponentClassification.TwoRankSylow
