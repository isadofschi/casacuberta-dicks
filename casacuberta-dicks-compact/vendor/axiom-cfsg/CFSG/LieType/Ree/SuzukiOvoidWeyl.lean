/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/SuzukiOvoidWeyl.lean`.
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
public import CFSG.LieType.Ree.SuzukiLocalData
public import CFSG.LieType.Ree.SuzukiNorm
public import CFSG.LieType.Ree.SuzukiNormInversion
public import CFSG.LieType.Ree.SuzukiOvoidTorus
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LieType.Ree

open CFSG.Blueprint Matrix
open scoped LinearAlgebra.Projectivization

variable (a : ℕ) (K : Type) [Field K]

@[expose] noncomputable def suzukiWElt : suzukiGroup a K :=
  ⟨⟨suzukiW K, suzukiW K, suzukiW_mul_self K, suzukiW_mul_self K⟩,
    Subgroup.subset_closure (Or.inr (Or.inr rfl))⟩

theorem coe_suzukiWElt :
    (((suzukiWElt a K : suzukiGroup a K) : Matrix.GeneralLinearGroup (Fin 4) K) :
      Matrix (Fin 4) (Fin 4) K) = suzukiW K :=
  rfl

theorem suzukiW_mulVec (x : Fin 4 → K) : suzukiW K *ᵥ x = ![x 3, x 2, x 1, x 0] := by
  ext i
  fin_cases i <;> simp [suzukiW, mulVec, dotProduct, Fin.sum_univ_four]

variable {K}

theorem suzuki_ovoid_weyl_action
    [Finite K] (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    suzukiWElt a K • suzukiInfty K = suzukiLine a K 0 0 ∧
    suzukiWElt a K • suzukiLine a K 0 0 = suzukiInfty K ∧
    ∀ u v : K, (u, v) ≠ (0, 0) → suzukiWElt a K • suzukiLine a K u v =
      suzukiLine a K (v / suzukiN a u v) (u / suzukiN a u v) := by
  have hN0 : suzukiN a (0 : K) 0 = 0 := ((suzuki_norm_nonzero a K hK 0 0).2 ⟨rfl, rfl⟩)
  refine ⟨suzuki_smul_mk_eq a _ _ _ 1 ?_, suzuki_smul_mk_eq a _ _ _ 1 ?_, fun u v huv => ?_⟩
  · rw [coe_suzukiWElt, suzukiW_mulVec]
    ext i
    fin_cases i <;> simp [hN0]
  · rw [coe_suzukiWElt, suzukiW_mulVec]
    ext i
    fin_cases i <;> simp [hN0]
  · have ht : suzukiN a u v ≠ 0 := fun h => huv (Prod.ext
      ((suzuki_norm_nonzero a K hK u v).1 h).1 ((suzuki_norm_nonzero a K hK u v).1 h).2)
    have hinv := (suzuki_norm_inversion a hK).2 u v huv
    refine suzuki_smul_mk_eq a _ _ _ (Units.mk0 _ ht) ?_
    rw [coe_suzukiWElt, suzukiW_mulVec]
    ext i
    fin_cases i <;> simp [hinv, Units.smul_def, mul_div_cancel₀ _ ht, ht]

end CFSG.LieType.Ree
