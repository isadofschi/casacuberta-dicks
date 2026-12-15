/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/BlockFactorInvolutions.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.BlockFusion
public import CFSG.LocalAnalysis.ComponentClassification.ComponentFamilyPumpUpFusion
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UniversalComponentBlock
public import CFSG.LocalAnalysis.ComponentClassification.UniversalOrbitBlock
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open

namespace CFSG.ComponentClassification.BlockFactorInvolutions

theorem mem_fusion_set {G : Type*} [Group G] [Finite G]
    (component : Subgroup G) (heven : Even (Nat.card component))
    (huniversal : UniversalComponentBlock.Universal component)
    (hcard : 3 ≤ Nat.card ↥(UniversalOrbitBlock.block component))
    (factor : Subgroup G) (hfactor : factor ∈ UniversalOrbitBlock.block component)
    (member : G) (hmember : member ∈ factor) (horder : orderOf member = 2) :
    member ∈ BlockFusion.involutions component := by
  classical
  let Index := ↥(UniversalOrbitBlock.block component)
  let : Fintype Index := Fintype.ofFinite Index
  have hfamilyCard : 3 ≤ Fintype.card Index := by simpa only [Nat.card_eq_fintype_card] using hcard
  let first : Index := ⟨factor, hfactor⟩
  obtain ⟨other, hother, _⟩ := ComponentFamilyPumpUpFusion.exists_outside_two hfamilyCard first first
  exact ⟨horder, other.val, other.property,
    Subgroup.commutator_eq_bot_iff_le_centralizer.mp
      (UniversalOrbitBlock.block_commutes component heven huniversal factor hfactor other.val other.property
        (fun heq => hother (Subtype.ext heq.symm))) hmember⟩

theorem complement_le {G : Type*} [Group G] (proper containing : Subgroup G)
    (hproper : proper ≠ ⊤) (hcomplement : ∀ member : G, member ∉ proper → member ∈ containing) :
    containing = ⊤ := by
  have houtside : ∃ member : G, member ∉ proper := by
    by_contra hnone
    apply hproper
    apply top_unique
    intro member _
    exact Classical.not_not.mp (fun hnot => hnone ⟨member, hnot⟩)
  obtain ⟨outside, houtside⟩ := houtside
  apply top_unique
  intro member _
  by_cases hmember : member ∈ proper
  · have hproductOutside : outside * member ∉ proper := by
      intro hproduct
      have houtsideMem := proper.mul_mem hproduct (proper.inv_mem hmember)
      exact houtside (by simpa only [mul_inv_cancel_right] using houtsideMem)
    have hmem := containing.mul_mem (containing.inv_mem (hcomplement outside houtside))
      (hcomplement (outside * member) hproductOutside)
    simpa only [inv_mul_cancel_left] using hmem
  · exact hcomplement member hmember

end CFSG.ComponentClassification.BlockFactorInvolutions
