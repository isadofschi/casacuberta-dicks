/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/RootBruhatEquivariance.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.Native
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.PinnedBridge
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.EndoRoots
public import CFSG.LieType.Ree.ExceptionalAutomorphismData
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.RelWeylRee
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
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
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Ree

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

section Generic

variable {G : Type*} [Group G] {C : Subgroup G}

theorem subgroupOf_closure_image (S : Set C) :
    (Subgroup.closure (C.subtype '' S)).subgroupOf C = Subgroup.closure S := by
  rw [← MonoidHom.map_closure]
  exact Subgroup.comap_map_eq_self_of_injective C.subtype_injective _

theorem subgroupOf_sup_of_le {A B : Subgroup G} (hA : A ≤ C) (hB : B ≤ C) :
    (A ⊔ B).subgroupOf C = A.subgroupOf C ⊔ B.subgroupOf C := by
  apply Subgroup.map_injective C.subtype_injective
  rw [Subgroup.subgroupOf_map_subtype, Subgroup.map_sup, Subgroup.subgroupOf_map_subtype,
    Subgroup.subgroupOf_map_subtype, inf_eq_left.2 (sup_le hA hB), inf_eq_left.2 hA,
    inf_eq_left.2 hB]

theorem subgroupOf_biSup_of_le {ι : Type*} {s : Set ι} {X : ι → Subgroup G}
    (h : ∀ i ∈ s, X i ≤ C) : (⨆ i ∈ s, X i).subgroupOf C = ⨆ i ∈ s, (X i).subgroupOf C := by
  apply Subgroup.map_injective C.subtype_injective
  rw [Subgroup.subgroupOf_map_subtype, inf_eq_left.2 (iSup₂_le h)]
  simp only [Subgroup.map_iSup, Subgroup.subgroupOf_map_subtype]
  exact iSup_congr fun i => iSup_congr fun hi => (inf_eq_left.2 (h i hi)).symm

theorem map_eq_of_map_le [Finite G] (F : MulAut G) {X : Subgroup G}
    (h : X.map F.toMonoidHom ≤ X) : X.map F.toMonoidHom = X :=
  Subgroup.eq_of_le_of_card_ge h (by rw [Subgroup.card_map_of_injective F.injective])

end Generic

namespace ReeTag

variable {t : ReeTag} {K : Type} [Field K]

theorem torusSub_eq_closure :
    (torusGroup t.tag K).subgroupOf (adjointGroup t.tag K) =
      Subgroup.closure (Set.range fun x : Fin t.tag.rank × Kˣ =>
        torusElement t.tag K x.1 x.2) := by
  rw [← subgroupOf_closure_image, ← Set.range_comp]
  rfl

theorem monomialSub_eq_monomialGroup :
    (monomialSubgroup t.tag K).subgroupOf (adjointGroup t.tag K) = monomialGroup t.tag K := by
  rw [monomialGroup, ← subgroupOf_closure_image, Set.image_union, ← Set.range_comp,
    ← Set.range_comp, Subgroup.closure_union, sup_comm, monomialSubgroup]
  rfl

theorem rootSpan_le_adjointGroup
    (S : Set (Fin t.tag.rank → ℤ)) :
    rootSpan t.tag K S ≤ adjointGroup t.tag K :=
  iSup₂_le fun α _ => rootSubgroup_le_adjointGroup α

theorem subgroupOf_rootSpan
    (S : Set (Fin t.tag.rank → ℤ)) :
    (rootSpan t.tag K S).subgroupOf (adjointGroup t.tag K) =
      ⨆ α ∈ S, (rootSubgroup t.tag K α).subgroupOf (adjointGroup t.tag K) :=
  subgroupOf_biSup_of_le fun α _ => rootSubgroup_le_adjointGroup α

variable [Finite K] [CharP K t.prime] {a : ℕ}

theorem finiteReeAut_eq_reeAut :
    t.finiteReeAut K a = t.reeAut K a :=
  MulEquiv.ext fun g => DFunLike.congr_fun (finiteReeAut_toMonoidHom a) g

theorem map_finiteReeAut_rootSubgroup
    {α : Fin t.tag.rank → ℤ} (hα : IsRoot t.tag α) :
    ((rootSubgroup t.tag K α).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (rootSubgroup t.tag K (t.dualRoot α)).subgroupOf (adjointGroup t.tag K) := by
  have h := map_reeAut_X (K := K) a ⟨α, hα⟩
  rw [nativeRootSubgroups_X, ← (rootOperatorFamily t.tag).subgroupOf_rootSubgroup_eq K,
    ← (rootOperatorFamily t.tag).subgroupOf_rootSubgroup_eq K] at h
  rw [finiteReeAut_eq_reeAut]
  exact h

theorem map_finiteReeAut_rootSpan_le
    {S : Set (Fin t.tag.rank → ℤ)}
    (hS : ∀ α ∈ S, IsRoot t.tag α ∧ t.dualRoot α ∈ S) :
    ((rootSpan t.tag K S).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom ≤
      (rootSpan t.tag K S).subgroupOf (adjointGroup t.tag K) := by
  rw [subgroupOf_rootSpan, Subgroup.map_iSup]
  refine iSup_le fun α => ?_
  rw [Subgroup.map_iSup]
  refine iSup_le fun hα => ?_
  rw [map_finiteReeAut_rootSubgroup (hS α hα).1]
  exact le_iSup₂_of_le (f := fun β (_ : β ∈ S) =>
    (rootSubgroup t.tag K β).subgroupOf (adjointGroup t.tag K)) _ (hS α hα).2 le_rfl

theorem dualRoot_mem_posRoots
    {α : Fin t.tag.rank → ℤ}
    (hα : α ∈ {β : Fin t.tag.rank → ℤ | IsRoot t.tag β ∧ 0 < height β}) :
    IsRoot t.tag α ∧ t.dualRoot α ∈ {β : Fin t.tag.rank → ℤ | IsRoot t.tag β ∧ 0 < height β} :=
  ⟨hα.1, isRoot_dualRoot hα.1, (height_dualRoot_pos_iff hα.1).2 hα.2⟩

theorem dualRoot_mem_negRoots
    {α : Fin t.tag.rank → ℤ}
    (hα : α ∈ {β : Fin t.tag.rank → ℤ | IsRoot t.tag β ∧ height β < 0}) :
    IsRoot t.tag α ∧ t.dualRoot α ∈ {β : Fin t.tag.rank → ℤ | IsRoot t.tag β ∧ height β < 0} :=
  ⟨hα.1, isRoot_dualRoot hα.1, (height_dualRoot_neg_iff hα.1).2 hα.2⟩

theorem map_finiteReeAut_torusSub :
    ((torusGroup t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (torusGroup t.tag K).subgroupOf (adjointGroup t.tag K) := by
  refine map_eq_of_map_le _ ?_
  rw [torusSub_eq_closure, MonoidHom.map_closure, Subgroup.closure_le]
  rintro _ ⟨_, ⟨⟨i, u⟩, rfl⟩, rfl⟩
  change t.finiteReeAut K a (torusElement t.tag K i u) ∈ _
  rw [finiteReeAut_eq_reeAut, reeAut_torusElement]
  exact Subgroup.subset_closure ⟨(t.perm i, u ^ t.relationExponent a i), rfl⟩

theorem map_finiteReeAut_monomialSub :
    ((monomialSubgroup t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (monomialSubgroup t.tag K).subgroupOf (adjointGroup t.tag K) := by
  refine map_eq_of_map_le _ ?_
  rw [monomialSub_eq_monomialGroup]
  rintro _ ⟨m, hm, rfl⟩
  change t.finiteReeAut K a m ∈ _
  rw [finiteReeAut_eq_reeAut]
  exact reeAut_mem_monomialGroup a hm

theorem map_finiteReeAut_posUnipotentSub :
    ((posUnipotent t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (posUnipotent t.tag K).subgroupOf (adjointGroup t.tag K) :=
  map_eq_of_map_le _ (map_finiteReeAut_rootSpan_le fun _ hα => dualRoot_mem_posRoots hα)

theorem map_finiteReeAut_negUnipotentSub :
    ((negUnipotent t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (negUnipotent t.tag K).subgroupOf (adjointGroup t.tag K) :=
  map_eq_of_map_le _ (map_finiteReeAut_rootSpan_le fun _ hα => dualRoot_mem_negRoots hα)

theorem map_finiteReeAut_borelSub :
    ((borelGroup t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (borelGroup t.tag K).subgroupOf (adjointGroup t.tag K) := by
  have hT : torusGroup t.tag K ≤ adjointGroup t.tag K :=
    le_sup_left.trans borelGroup_le_adjointGroup'
  rw [borelGroup, subgroupOf_sup_of_le hT posUnipotent_le_adjointGroup, Subgroup.map_sup,
    map_finiteReeAut_torusSub, map_finiteReeAut_posUnipotentSub]

end ReeTag

open ReeTag

theorem ree_root_Bruhat_equivariance
    (t : ReeTag) (a : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K t.prime] :
    (∀ α : Fin t.tag.rank → ℤ, IsRoot t.tag α →
      ((rootSubgroup t.tag K α).subgroupOf (adjointGroup t.tag K)).map
          (t.finiteReeAut K a).toMonoidHom =
        (rootSubgroup t.tag K (t.dualRoot α)).subgroupOf (adjointGroup t.tag K)) ∧
    ((torusGroup t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (torusGroup t.tag K).subgroupOf (adjointGroup t.tag K) ∧
    ((monomialSubgroup t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (monomialSubgroup t.tag K).subgroupOf (adjointGroup t.tag K) ∧
    ((posUnipotent t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (posUnipotent t.tag K).subgroupOf (adjointGroup t.tag K) ∧
    ((negUnipotent t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (negUnipotent t.tag K).subgroupOf (adjointGroup t.tag K) ∧
    ((borelGroup t.tag K).subgroupOf (adjointGroup t.tag K)).map
        (t.finiteReeAut K a).toMonoidHom =
      (borelGroup t.tag K).subgroupOf (adjointGroup t.tag K) ∧
    (∀ w : WeylGroup t.tag, t.finiteReeAut K a (nrep t.tag K w) = nrep t.tag K (t.weylPerm w)) ∧
    ∀ w ∈ t.relWeylRee, canonicalRep (coxeterSystem t.tag) K w ∈ t.reeFixedMonomial K a := by
  have hnrep : ∀ w : WeylGroup t.tag,
      t.finiteReeAut K a (nrep t.tag K w) = nrep t.tag K (t.weylPerm w) := fun w => by
    rw [finiteReeAut_eq_reeAut]
    exact reeAut_nrep a w
  refine ⟨fun α hα => map_finiteReeAut_rootSubgroup hα, map_finiteReeAut_torusSub,
    map_finiteReeAut_monomialSub, map_finiteReeAut_posUnipotentSub,
    map_finiteReeAut_negUnipotentSub, map_finiteReeAut_borelSub, hnrep, fun w hw => ?_⟩
  refine Subgroup.mem_inf.2 ⟨Subgroup.mem_sup_right (canonicalRep_mem_closure _ K w), ?_⟩
  refine mem_reeGamma.2 ⟨canonicalRep_mem_adjointGroup _ K w, ?_⟩
  have h := hnrep w
  rw [(mem_relWeylRee t).1 hw] at h
  exact h

end CFSG.LieType.Ree
