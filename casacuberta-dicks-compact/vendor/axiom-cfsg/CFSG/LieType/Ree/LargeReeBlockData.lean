/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/LargeReeBlockData.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedWeylData
public import CFSG.LieType.Ree.FixedWeylStructureData
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.RootSystem.Basic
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

public noncomputable section

namespace CFSG.LieType.Ree

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

namespace ReeTag

@[expose] def largeReeBlockImage (k : Fin F4.fixedWeylOrder) (j : Fin F4.fixedOrbitCount) :
    List (Fin F4.tag.rank → ℤ) :=
  (F4.fixedOrbitRootList j).map fun α =>
    ((F4.fixedRelWord k).flatMap F4.fixedOrbitWord).foldr (reflect F4.tag) α

@[expose] def largeReeBlockTable (i : Fin 16) : List (Fin F4.tag.rank → ℤ) :=
  ([[![0, 0, 0, 1], ![1, 0, 0, 0]],
    [![0, 0, 1, 0], ![0, 1, 0, 0], ![0, 1, 1, 0], ![0, 1, 2, 0]],
    [![0, 0, 0, -1], ![-1, 0, 0, 0]],
    [![0, 0, 1, 1], ![1, 1, 0, 0], ![1, 1, 1, 1], ![1, 1, 2, 2]],
    [![0, 1, 2, 1], ![1, 2, 2, 0]],
    [![0, 0, -1, 0], ![0, -1, 0, 0], ![0, -1, -1, 0], ![0, -1, -2, 0]],
    [![1, 1, 2, 1], ![1, 2, 2, 2]],
    [![0, 0, -1, -1], ![-1, -1, 0, 0], ![-1, -1, -1, -1], ![-1, -1, -2, -2]],
    [![0, -1, -2, -1], ![-1, -2, -2, 0]],
    [![0, 1, 1, 1], ![1, 1, 2, 0], ![1, 2, 3, 1], ![1, 3, 4, 2]],
    [![-1, -1, -2, -1], ![-1, -2, -2, -2]],
    [![1, 1, 1, 0], ![0, 1, 2, 2], ![1, 2, 3, 2], ![2, 3, 4, 2]],
    [![1, 2, 2, 1], ![1, 2, 4, 2]],
    [![0, -1, -1, -1], ![-1, -1, -2, 0], ![-1, -2, -3, -1], ![-1, -3, -4, -2]],
    [![-1, -1, -1, 0], ![0, -1, -2, -2], ![-1, -2, -3, -2], ![-2, -3, -4, -2]],
    [![-1, -2, -2, -1], ![-1, -2, -4, -2]]] : List (List (Fin 4 → ℤ))).getD i []

theorem largeReeBlockImage_check : ∀ k : Fin F4.fixedWeylOrder, ∀ j : Fin F4.fixedOrbitCount,
    ∃ i : Fin 16, largeReeBlockImage k j ⊆ largeReeBlockTable i ∧
      largeReeBlockTable i ⊆ largeReeBlockImage k j := by
  decide +kernel

theorem largeReeBlockTable_check : ∀ i : Fin 16, ∃ k : Fin F4.fixedWeylOrder,
    ∃ j : Fin F4.fixedOrbitCount, largeReeBlockTable i ⊆ largeReeBlockImage k j ∧
      largeReeBlockImage k j ⊆ largeReeBlockTable i := by
  decide +kernel

theorem largeReeBlockTable_disjoint : ∀ i i' : Fin 16, i ≠ i' →
    ∀ x ∈ largeReeBlockTable i, x ∉ largeReeBlockTable i' := by
  decide +kernel

theorem largeReeBlockTable_ne_nil_nodup : ∀ i : Fin 16,
    largeReeBlockTable i ≠ [] ∧ (largeReeBlockTable i).Nodup := by
  decide +kernel

theorem largeReeBlockTable_cover : ∀ m < F4.tag.rootCertificate.roots.length,
    ∃ i : Fin 16, F4.tag.rootCertificate.root m ∈ largeReeBlockTable i := by
  decide +kernel

theorem largeReeBlockTable_card :
    (Finset.univ.filter fun i : Fin 16 => (largeReeBlockTable i).length = 2).card = 8 ∧
    (Finset.univ.filter fun i : Fin 16 => (largeReeBlockTable i).length = 4).card = 8 ∧
    (Finset.univ.filter fun i : Fin 16 =>
      (∀ x ∈ largeReeBlockTable i, 0 < height x) ∧ (largeReeBlockTable i).length = 2).card = 4 ∧
    (Finset.univ.filter fun i : Fin 16 =>
      (∀ x ∈ largeReeBlockTable i, 0 < height x) ∧ (largeReeBlockTable i).length = 4).card = 4 := by
  decide +kernel

theorem dualRoot_mem_fixedOrbitRootList_F4 : ∀ j : Fin F4.fixedOrbitCount,
    ∀ α ∈ F4.fixedOrbitRootList j, F4.dualRoot α ∈ F4.fixedOrbitRootList j := by
  decide +kernel

end ReeTag

end CFSG.LieType.Ree
