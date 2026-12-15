/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/SubgroupTransport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.GroupTheory.ElementaryAbelianTransport
public import CFSG.LocalAnalysis.LargeEvenClassification.Helpers
public import CFSG.Open.LocalVocabulary
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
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

namespace CFSG.LargeEvenClassification.Helpers

universe groupUniverse targetUniverse

theorem subgroup_map_inverse_mulEquiv {Ambient : Type groupUniverse} [Group Ambient]
    {Target : Type targetUniverse} [Group Target] (coordinates : Ambient ≃* Target)
    (SubgroupOfAmbient : Subgroup Ambient) :
    (SubgroupOfAmbient.map coordinates.toMonoidHom).map coordinates.symm.toMonoidHom =
      SubgroupOfAmbient := by
  have hcomposition : coordinates.symm.toMonoidHom.comp coordinates.toMonoidHom =
      MonoidHom.id Ambient := by
    ext element
    exact coordinates.symm_apply_apply element
  rw [Subgroup.map_map, hcomposition, Subgroup.map_id]

theorem subgroup_map_forward_inverse_mulEquiv {Ambient : Type groupUniverse} [Group Ambient]
    {Target : Type targetUniverse} [Group Target] (coordinates : Ambient ≃* Target)
    (SubgroupOfTarget : Subgroup Target) :
    (SubgroupOfTarget.map coordinates.symm.toMonoidHom).map coordinates.toMonoidHom =
      SubgroupOfTarget := by
  have hcomposition : coordinates.toMonoidHom.comp coordinates.symm.toMonoidHom =
      MonoidHom.id Target := by
    ext element
    exact coordinates.apply_symm_apply element
  rw [Subgroup.map_map, hcomposition, Subgroup.map_id]

theorem elementary_map {Ambient : Type groupUniverse} [Group Ambient]
    {Target : Type targetUniverse} [Group Target] {prime : ℕ} (Elementary : Subgroup Ambient)
    (helementary : IsElemAbelian prime Elementary) (homomorphism : Ambient →* Target) :
    IsElemAbelian prime (Elementary.map homomorphism) := CFSG.Open.IsElemAbelian.map helementary _

theorem pRank_map_mulEquiv {Ambient : Type groupUniverse} [Group Ambient] [Finite Ambient]
    {Target : Type targetUniverse} [Group Target] [Finite Target] {prime : ℕ}
    (hprime : 1 < prime) (coordinates : Ambient ≃* Target) (SubgroupOfAmbient : Subgroup Ambient) :
    pRank prime (SubgroupOfAmbient.map coordinates.toMonoidHom) = pRank prime SubgroupOfAmbient := by
  have hforward : ∀ (Source : Subgroup Ambient),
      pRank prime Source ≤ pRank prime (Source.map coordinates.toMonoidHom) := by
    intro Source
    obtain ⟨Elementary, hle, helementary, hcard⟩ := pRank_witness hprime Source
    apply le_csSup
    · refine ⟨Nat.card Target, ?_⟩
      rintro rank ⟨OtherElementary, _, _, hotherCard⟩
      exact rank_exponent_le_card hprime OtherElementary hotherCard
    · exact ⟨Elementary.map coordinates.toMonoidHom, Subgroup.map_mono hle,
        elementary_map Elementary helementary coordinates.toMonoidHom,
        (Nat.card_congr (coordinates.subgroupMap Elementary).toEquiv).symm.trans hcard⟩
  have hbackward : pRank prime (SubgroupOfAmbient.map coordinates.toMonoidHom) ≤
      pRank prime SubgroupOfAmbient := by
    obtain ⟨Elementary, hle, helementary, hcard⟩ :=
      pRank_witness hprime (SubgroupOfAmbient.map coordinates.toMonoidHom)
    have hsourceLe : Elementary.map coordinates.symm.toMonoidHom ≤ SubgroupOfAmbient := by
      have hmap := Subgroup.map_mono (f := coordinates.symm.toMonoidHom) hle
      simpa only [subgroup_map_inverse_mulEquiv] using hmap
    apply le_csSup
    · refine ⟨Nat.card Ambient, ?_⟩
      rintro rank ⟨OtherElementary, _, _, hotherCard⟩
      exact rank_exponent_le_card hprime OtherElementary hotherCard
    · exact ⟨Elementary.map coordinates.symm.toMonoidHom, hsourceLe,
        elementary_map Elementary helementary coordinates.symm.toMonoidHom,
        (Nat.card_congr (coordinates.symm.subgroupMap Elementary).toEquiv).symm.trans hcard⟩
  exact le_antisymm hbackward (hforward SubgroupOfAmbient)

theorem centralizer_map_mulEquiv {Ambient : Type groupUniverse} [Group Ambient]
    {Target : Type targetUniverse} [Group Target] (coordinates : Ambient ≃* Target)
    (SubgroupOfAmbient : Subgroup Ambient) :
    (Subgroup.centralizer (SubgroupOfAmbient : Set Ambient)).map coordinates.toMonoidHom =
      Subgroup.centralizer (SubgroupOfAmbient.map coordinates.toMonoidHom : Set Target) := by
  ext element
  rw [Subgroup.map_equiv_eq_comap_symm']
  change coordinates.symm element ∈ Subgroup.centralizer (SubgroupOfAmbient : Set Ambient) ↔
    element ∈ Subgroup.centralizer (SubgroupOfAmbient.map coordinates.toMonoidHom : Set Target)
  rw [Subgroup.mem_centralizer_iff, Subgroup.mem_centralizer_iff]
  constructor
  · intro hcommutes other hother
    obtain ⟨source, hsource, rfl⟩ := hother
    have heq := congrArg coordinates (hcommutes source hsource)
    change coordinates source * element = element * coordinates source
    simpa only [map_mul, coordinates.apply_symm_apply] using heq
  · intro hcommutes other hother
    have heq := hcommutes (coordinates other) (Subgroup.mem_map.mpr ⟨other, hother, rfl⟩)
    have hmapped := congrArg coordinates.symm heq
    simpa only [map_mul, coordinates.symm_apply_apply] using hmapped

theorem isTwoLocal_map_mulEquiv {Ambient : Type groupUniverse} [Group Ambient]
    {Target : Type targetUniverse} [Group Target] (coordinates : Ambient ≃* Target)
    (Local : Subgroup Ambient) (hlocal : IsTwoLocal Local) :
    IsTwoLocal (Local.map coordinates.toMonoidHom) := by
  obtain ⟨TwoSubgroup, hnontrivial, hpgroup, rfl⟩ := hlocal
  refine ⟨TwoSubgroup.map coordinates.toMonoidHom, ?_, hpgroup.map coordinates.toMonoidHom,
    Subgroup.map_equiv_normalizer_eq TwoSubgroup coordinates⟩
  intro hzero
  apply hnontrivial
  have hmap := congrArg (Subgroup.map coordinates.symm.toMonoidHom) hzero
  simpa only [subgroup_map_inverse_mulEquiv, Subgroup.map_bot] using hmap

end CFSG.LargeEvenClassification.Helpers
