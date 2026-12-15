/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Blueprint/SuzukiDeterminants.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.CatalogGenerators
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Blueprint

variable {K : Type} [Field K]

theorem suzukiW_eq_permMatrix :
    suzukiW K = (Fin.revPerm : Equiv.Perm (Fin 4)).permMatrix K := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [suzukiW, Equiv.Perm.permMatrix, PEquiv.toMatrix]

theorem det_suzukiW_eq_one : (suzukiW K).det = 1 := by
  rw [suzukiW_eq_permMatrix, Matrix.det_permutation]
  have h : Equiv.Perm.sign (Fin.revPerm : Equiv.Perm (Fin 4)) = 1 := by decide
  rw [h]
  simp

theorem suzuki_generator_determinants (a : ℕ) (K : Type) [Field K] [Finite K]
    (_hK : Nat.card K = 2 ^ (2 * a + 1)) :
    (∀ u v : K, (suzukiS a u v).det = 1) ∧ (∀ l : Kˣ, (suzukiD a l).det = 1) ∧
    (suzukiW K).det = 1 ∧
    (∀ u v : K, ∃ g : Matrix.SpecialLinearGroup (Fin 4) K,
      (g : Matrix (Fin 4) (Fin 4) K) = suzukiS a u v) ∧
    (∀ l : Kˣ, ∃ g : Matrix.SpecialLinearGroup (Fin 4) K,
      (g : Matrix (Fin 4) (Fin 4) K) = suzukiD a l) ∧
    ∃ g : Matrix.SpecialLinearGroup (Fin 4) K, (g : Matrix (Fin 4) (Fin 4) K) = suzukiW K :=
  ⟨det_suzukiS a, det_suzukiD a, det_suzukiW_eq_one,
    fun u v => ⟨⟨suzukiS a u v, det_suzukiS a u v⟩, rfl⟩,
    fun l => ⟨⟨suzukiD a l, det_suzukiD a l⟩, rfl⟩, ⟨⟨suzukiW K, det_suzukiW_eq_one⟩, rfl⟩⟩

end CFSG.Blueprint
