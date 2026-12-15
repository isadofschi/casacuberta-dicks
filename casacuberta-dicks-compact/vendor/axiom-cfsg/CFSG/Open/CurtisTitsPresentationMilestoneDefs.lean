/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Open/CurtisTitsPresentationMilestoneDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic

public section

namespace CFSG.Open
open scoped MatrixGroups

@[expose] def curtisTitsLevi (m : ℕ) (F : Type) [Field F] (J : Finset (Fin m)) : Subgroup SL(m + 1, F) :=
  Subgroup.closure {A | ∃ k ∈ J, ∃ c : F,
    (A : Matrix (Fin (m + 1)) (Fin (m + 1)) F) = Matrix.transvection k.castSucc k.succ c ∨
    (A : Matrix (Fin (m + 1)) (Fin (m + 1)) F) = Matrix.transvection k.succ k.castSucc c}

end CFSG.Open
