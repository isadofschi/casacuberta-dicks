/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Open/GriessSchurMultipliersMilestoneDefs.lean`.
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

abbrev griessHopfRelations (X : Type) [Group X] : Subgroup (FreeGroup X) :=
  (FreeGroup.lift (id : X → X)).ker

abbrev griessHopfMultiplier (X : Type) [Group X] : Type :=
  ↥(griessHopfRelations X ⊓ commutator (FreeGroup X)) ⧸
    (⁅(⊤ : Subgroup (FreeGroup X)), griessHopfRelations X⁆).subgroupOf
      (griessHopfRelations X ⊓ commutator (FreeGroup X))

@[expose] def griessPSLExceptional (n q : ℕ) : ℕ × ℕ :=
  if (n = 2 ∧ q = 4) ∨ (n = 3 ∧ q = 2) ∨ (n = 4 ∧ q = 2) then (2, 1)
  else if n = 2 ∧ q = 9 then (3, 1)
  else if n = 3 ∧ q = 4 then (4, 4)
  else (1, 1)

end CFSG.Open
