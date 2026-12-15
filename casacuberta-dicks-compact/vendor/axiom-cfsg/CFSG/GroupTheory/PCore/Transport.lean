/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GroupTheory/PCore/Transport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Open.LocalVocabulary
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

namespace CFSG

theorem Open.pCore_eq_pCore (p : ℕ) (G : Type*) [Group G] :
    Open.pCore p G = CFSG.pCore p G :=
  rfl

theorem Assembly.pCore_eq_pCore (p : ℕ) (G : Type*) [Group G] :
    Assembly.pCore p G = CFSG.pCore p G :=
  Open.pCore_eq_pCore p G

theorem Assembly.pCoreOf_eq_map_pCore (p : ℕ) {G : Type*} [Group G] (H : Subgroup G) :
    Assembly.pCoreOf p H = (CFSG.pCore p H).map H.subtype :=
  rfl

end CFSG
