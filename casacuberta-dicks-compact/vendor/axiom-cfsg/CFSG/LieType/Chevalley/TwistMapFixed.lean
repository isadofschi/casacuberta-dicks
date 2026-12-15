/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/TwistMapFixed.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.TwistMap
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley

variable (t : TwistTag) (K : Type) [Field K] (σ : K →+* K)

theorem twistedFixedGroup_le_adjointGroup : twistedFixedGroup t K σ ≤ adjointGroup t.tag K :=
  inf_le_left

theorem coe_mem_twistedFixedGroup_iff (g : adjointGroup t.tag K) :
    (g : ModGL t.tag K) ∈ twistedFixedGroup t K σ ↔ twistC t K σ g = g :=
  ⟨fun h => Subtype.ext h.2, fun h => ⟨g.2, congrArg Subtype.val h⟩⟩

theorem mem_twistedFixedGroup_iff {g : ModGL t.tag K} :
    g ∈ twistedFixedGroup t K σ ↔
      ∃ x : adjointGroup t.tag K, twistC t K σ x = x ∧ (x : ModGL t.tag K) = g :=
  ⟨fun h => ⟨⟨g, h.1⟩, (coe_mem_twistedFixedGroup_iff t K σ ⟨g, h.1⟩).1 h, rfl⟩,
    fun ⟨x, hx, hxg⟩ => hxg ▸ (coe_mem_twistedFixedGroup_iff t K σ x).2 hx⟩

theorem twistedFixedGroup_eq_map :
    twistedFixedGroup t K σ =
      (MonoidHom.eqLocus (twistC t K σ) (MonoidHom.id _)).map (adjointGroup t.tag K).subtype := by
  ext g
  rw [mem_twistedFixedGroup_iff]
  exact ⟨fun ⟨x, hx, hxg⟩ => ⟨x, hx, hxg⟩, fun ⟨x, hx, hxg⟩ => ⟨x, hx, hxg⟩⟩

theorem twistedFixedGroup_subgroupOf :
    (twistedFixedGroup t K σ).subgroupOf (adjointGroup t.tag K) =
      MonoidHom.eqLocus (twistC t K σ) (MonoidHom.id _) := by
  ext g
  rw [Subgroup.mem_subgroupOf, coe_mem_twistedFixedGroup_iff]
  rfl

@[expose] noncomputable def twistedFixedGroupEquiv :
    twistedFixedGroup t K σ ≃* MonoidHom.eqLocus (twistC t K σ) (MonoidHom.id _) :=
  ((Subgroup.equivMapOfInjective _ (adjointGroup t.tag K).subtype Subtype.val_injective).trans
    (MulEquiv.subgroupCongr (twistedFixedGroup_eq_map t K σ).symm)).symm

theorem coe_twistedFixedGroupEquiv (g : twistedFixedGroup t K σ) :
    ((twistedFixedGroupEquiv t K σ g : adjointGroup t.tag K) : ModGL t.tag K) = g := by
  obtain ⟨g, hg⟩ := g
  obtain ⟨x, hx, rfl⟩ := (mem_twistedFixedGroup_iff t K σ).1 hg
  have h : twistedFixedGroupEquiv t K σ ⟨x, hg⟩ = ⟨x, hx⟩ := by
    rw [twistedFixedGroupEquiv, MulEquiv.symm_apply_eq]
    rfl
  rw [h]

end CFSG.LieType.Chevalley
