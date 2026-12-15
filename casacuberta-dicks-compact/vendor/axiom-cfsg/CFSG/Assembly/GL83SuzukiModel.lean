/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Assembly/GL83SuzukiModel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.GL83LieDefs
public import CFSG.Blueprint.Catalog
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

namespace CFSG.Assembly

open CFSG.Blueprint

theorem largeEvenSzD_eq (a : ℕ) {K : Type} [Field K] (l : Kˣ) :
    Matrix.diagonal ![(l : K) ^ (1 + 2 ^ a), (l : K) ^ 2 ^ a, ((l⁻¹ : Kˣ) : K) ^ 2 ^ a,
      ((l⁻¹ : Kˣ) : K) ^ (1 + 2 ^ a)] = suzukiD a l := by
  have e1 : l ^ (1 + (2 ^ a : ℤ)) = l ^ (1 + 2 ^ a) := by
    rw [show (1 + (2 ^ a : ℤ)) = ((1 + 2 ^ a : ℕ) : ℤ) by simp]
    exact zpow_natCast l _
  have e2 : l ^ (2 ^ a : ℤ) = l ^ (2 ^ a) := by
    rw [show (2 ^ a : ℤ) = ((2 ^ a : ℕ) : ℤ) by simp]
    exact zpow_natCast l _
  have e3 : l ^ (-(2 ^ a : ℤ)) = l⁻¹ ^ (2 ^ a) := by
    rw [show (-(2 ^ a : ℤ)) = -((2 ^ a : ℕ) : ℤ) by simp, zpow_neg, zpow_natCast, inv_pow]
  have e4 : l ^ (-1 - (2 ^ a : ℤ)) = l⁻¹ ^ (1 + 2 ^ a) := by
    rw [show (-1 - (2 ^ a : ℤ)) = -((1 + 2 ^ a : ℕ) : ℤ) by push_cast; ring, zpow_neg,
      zpow_natCast, inv_pow]
  unfold suzukiD
  rw [e1, e2, e3, e4]
  simp only [Units.val_pow_eq_pow_val]

theorem largeEvenSzW_eq {K : Type} [Field K] :
    (!![0, 0, 0, 1; 0, 0, 1, 0; 0, 1, 0, 0; 1, 0, 0, 0] : Matrix (Fin 4) (Fin 4) K) =
      suzukiW K := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [suzukiW]

theorem largeEvenSzGroup_eq_suzukiGroup (a : ℕ) (K : Type) [Field K] :
    LargeEvenSzGroup a K = suzukiGroup a K := by
  unfold LargeEvenSzGroup suzukiGroup LargeEvenSzGens
  congr 1
  ext g
  simp only [Set.mem_ofPred_eq, largeEvenSzD_eq, largeEvenSzW_eq]
  rfl

end CFSG.Assembly
