/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/Native.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Comm
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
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

open CFSG.Blueprint.Chevalley

variable (τ : Tag) (K : Type) [Field K]

@[expose] noncomputable def nativeRootSubgroups : RootSubgroups τ K :=
  (rootOperatorFamily τ).toRootSubgroups K fun i β hβ hne =>
    commContained_simpleRoot τ K i β hβ hne

theorem nativeRootSubgroups_X :
    (nativeRootSubgroups τ K).X = (rootOperatorFamily τ).rootSubgroup K :=
  rfl

@[expose] noncomputable def nativeData [Finite K] :
    RootGroupData (rootCombinatorics τ) (adjointGroup τ K) :=
  (nativeRootSubgroups τ K).toRootGroupData

@[expose] noncomputable def nrep (w : WeylGroup τ) : adjointGroup τ K :=
  ⟨canonicalRep (coxeterSystem τ) K w, canonicalRep_mem_adjointGroup (coxeterSystem τ) K w⟩

theorem nrep_eq_prod {ω : List (Fin τ.rank)} (hω : (coxeterSystem τ).IsReduced ω) :
    nrep τ K ((coxeterSystem τ).wordProd ω) = (ω.map (weylElement τ K)).prod := by
  apply Subtype.ext
  change canonicalRep (coxeterSystem τ) K ((coxeterSystem τ).wordProd ω) = _
  rw [canonicalRep_wordProd hω, Subgroup.val_list_prod, List.map_map]
  rfl

theorem nrep_mem_monomialGroup (w : WeylGroup τ) : nrep τ K w ∈ monomialGroup τ K := by
  obtain ⟨ω, hω, rfl⟩ := (coxeterSystem τ).exists_isReduced w
  rw [nrep_eq_prod τ K hω]
  refine list_prod_mem fun x hx => ?_
  obtain ⟨i, -, rfl⟩ := List.mem_map.1 hx
  exact weylElement_mem_monomialGroup i

theorem weylHom_nrep [Finite K] (w : WeylGroup τ) :
    weylHom τ K ⟨nrep τ K w, nrep_mem_monomialGroup τ K w⟩ = w := by
  obtain ⟨ω, hω, rfl⟩ := (coxeterSystem τ).exists_isReduced w
  have hprod : (⟨nrep τ K ((coxeterSystem τ).wordProd ω), nrep_mem_monomialGroup τ K _⟩ :
      monomialGroup τ K) =
      (ω.map fun i => (⟨weylElement τ K i, weylElement_mem_monomialGroup i⟩ :
        monomialGroup τ K)).prod := by
    apply Subtype.ext
    change nrep τ K ((coxeterSystem τ).wordProd ω) = _
    rw [nrep_eq_prod τ K hω, Subgroup.val_list_prod, List.map_map]
    rfl
  rw [hprod, map_list_prod, List.map_map]
  change _ = (ω.map (coxeterSystem τ).simple).prod
  congr 1
  refine List.map_congr_left fun i _ => ?_
  exact weylHom_weylElement i

@[expose] noncomputable def Uminus (w : WeylGroup τ) : Subgroup (adjointGroup τ K) :=
  ⨆ (α : Root τ) (_ : 0 < height α.1 ∧ height (w • α).1 < 0), (nativeRootSubgroups τ K).X α

@[expose] noncomputable def Uplus (w : WeylGroup τ) : Subgroup (adjointGroup τ K) :=
  ⨆ (α : Root τ) (_ : 0 < height α.1 ∧ 0 < height (w • α).1), (nativeRootSubgroups τ K).X α

end CFSG.LieType.Chevalley
