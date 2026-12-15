/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/BorelTits/SpecialLinear.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.BorelTits.CompleteFlag
public import CFSG.LieType.BorelTits.Matrix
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
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LieType.BorelTits

open Matrix CFSG.Assembly.LowTwoRank

theorem containsTransvections_natRep_statedSL (n : ℕ) (K : Type) [Field K] :
    ContainsTransvections (natRep (StatedSL n K)) := by
  intro x φ hφ
  set y : Fin n → K := fun i => φ (Pi.single i 1)
  have hφy : ∀ v, φ v = y ⬝ᵥ v := by
    intro v
    rw [LinearMap.pi_apply_eq_sum_univ φ v, dotProduct]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [smul_eq_mul, mul_comm]
    congr 2
    ext j
    simp [Pi.single_apply, eq_comm]
  set A : Matrix (Fin n) (Fin n) K := 1 + vecMulVec x y with hA
  have hdet : A.det = 1 := by
    rw [hA, vecMulVec_eq Unit, det_one_add_replicateCol_mul_replicateRow, ← hφy, hφ, add_zero]
  let g : GL (Fin n) K := GeneralLinearGroup.mkOfDetNeZero A (by rw [hdet]; exact one_ne_zero)
  have hg : g ∈ StatedSL n K := Subgroup.subset_closure hdet
  refine ⟨⟨g, hg⟩, fun v => ?_⟩
  rw [natRep_apply]
  change A *ᵥ v = v + φ v • x
  rw [hA, add_mulVec, one_mulVec, vecMulVec_mulVec, hφy, op_smul_eq_smul]

theorem holds_statedSL (n : ℕ) (K : Type) [Field K] [Finite K] (p : ℕ) [Fact p.Prime]
    [CharP K p] : Holds (StatedSL n K) p :=
  holds_of_containsTransvections (natRep _) p (natRep_injective _)
    (containsTransvections_natRep_statedSL n K)

end CFSG.LieType.BorelTits
