/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GroupTheory/PCore/Construction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import Mathlib.GroupTheory.PGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.QuotientGroup.Basic

public section

namespace CFSG

variable (p : ℕ) (G : Type*) [Group G]

theorem pCore_eq_iSup :
    pCore p G = ⨆ (N : Subgroup G) (_ : N.Normal) (_ : IsPGroup p N), N := by
  unfold pCore
  rw [sSup_eq_iSup]
  apply le_antisymm
  · exact iSup₂_le fun N hN => le_iSup₂_of_le N hN.1 (le_iSup_of_le hN.2 le_rfl)
  · exact iSup₂_le fun N hN => iSup_le fun hN' => le_iSup₂_of_le N ⟨hN, hN'⟩ le_rfl

end CFSG
