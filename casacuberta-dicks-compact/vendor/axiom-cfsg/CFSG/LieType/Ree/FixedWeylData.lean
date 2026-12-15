/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/FixedWeylData.lean`.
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
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.EndoRoots
public import CFSG.LieType.Ree.RelWeylRee
public import CFSG.LieType.Ree.ShortModule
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

variable (t : ReeTag)

theorem weylPerm_smul_eq_dualRoot
    (w : WeylGroup t.tag) {β : Fin t.tag.rank → ℤ}
    (hβ : IsRoot t.tag β) : t.weylPerm w • β = t.dualRoot (w • t.dualRoot β) := by
  rw [dualRoot_smul w (isRoot_dualRoot hβ), dualRoot_dualRoot hβ]

@[expose] def fixedOrbitCount : ReeTag → ℕ
  | G2 => 1
  | F4 => 2

@[expose] def fixedOrbitSet : (t : ReeTag) → Fin t.fixedOrbitCount → Set (Fin t.tag.rank)
  | G2, _ => ({0, 1} : Set (Fin 2))
  | F4, j => if j.val = 0 then ({0, 3} : Set (Fin 4)) else ({1, 2} : Set (Fin 4))

@[expose] def fixedOrbitWord : (t : ReeTag) → Fin t.fixedOrbitCount → List (Fin t.tag.rank)
  | G2, _ => ([0, 1, 0, 1, 0, 1] : List (Fin 2))
  | F4, j => if j.val = 0 then ([0, 3] : List (Fin 4)) else ([1, 2, 1, 2] : List (Fin 4))

@[expose] def fixedOrbitElement
    (j : Fin t.fixedOrbitCount) : WeylGroup t.tag :=
  (coxeterSystem t.tag).wordProd (t.fixedOrbitWord j)

@[expose] def fixedOrbitWeyl
    (j : Fin t.fixedOrbitCount) : Subgroup (WeylGroup t.tag) :=
  parabolicWeylGroup t.tag (t.fixedOrbitSet j)

@[expose] def fixedOrbitRoots (j : Fin t.fixedOrbitCount) : Set (Fin t.tag.rank → ℤ) :=
  parabolicPosRoots t.tag (t.fixedOrbitSet j)

@[expose] def fixedOrbitComplementRoots (j : Fin t.fixedOrbitCount) :
    Set (Fin t.tag.rank → ℤ) :=
  parabolicRadicalRoots t.tag (t.fixedOrbitSet j)

theorem mem_fixedOrbitRoots {j : Fin t.fixedOrbitCount} {α : Fin t.tag.rank → ℤ} :
    α ∈ t.fixedOrbitRoots j ↔
      (IsRoot t.tag α ∧ 0 < height α) ∧ ∀ i ∉ t.fixedOrbitSet j, α i = 0 :=
  ⟨fun h => ⟨h.2, h.1.2⟩, fun h => ⟨⟨h.1.1, h.2⟩, h.1⟩⟩

theorem fixedOrbitComplementRoots_eq (j : Fin t.fixedOrbitCount) :
    t.fixedOrbitComplementRoots j =
      {α : Fin t.tag.rank → ℤ | IsRoot t.tag α ∧ 0 < height α} \ t.fixedOrbitRoots j :=
  rfl

theorem ree_fixed_Weyl_data :
    (∀ (w : WeylGroup t.tag) (β : Fin t.tag.rank → ℤ), IsRoot t.tag β →
      t.weylPerm w • β = t.dualRoot (w • t.dualRoot β)) ∧
    (∀ w : WeylGroup t.tag, w ∈ t.relWeylRee ↔ t.weylPerm w = w) ∧
    (∀ j, t.fixedOrbitWeyl j = Subgroup.closure (simple t.tag '' t.fixedOrbitSet j)) ∧
    (∀ j, t.fixedOrbitElement j = (coxeterSystem t.tag).wordProd (t.fixedOrbitWord j)) ∧
    (∀ j (α : Fin t.tag.rank → ℤ), α ∈ t.fixedOrbitRoots j ↔
      (IsRoot t.tag α ∧ 0 < height α) ∧ ∀ i ∉ t.fixedOrbitSet j, α i = 0) ∧
    ∀ j, t.fixedOrbitComplementRoots j =
      {α : Fin t.tag.rank → ℤ | IsRoot t.tag α ∧ 0 < height α} \ t.fixedOrbitRoots j :=
  ⟨fun w _ hβ => t.weylPerm_smul_eq_dualRoot w hβ, fun _ => Iff.rfl, fun _ => rfl,
    fun _ => rfl, fun _ _ => t.mem_fixedOrbitRoots, t.fixedOrbitComplementRoots_eq⟩

end ReeTag

end CFSG.LieType.Ree
