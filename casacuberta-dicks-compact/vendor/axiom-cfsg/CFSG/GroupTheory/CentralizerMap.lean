/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GroupTheory/CentralizerMap.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import Mathlib.GroupTheory.Subgroup.Centralizer

public section

namespace CFSG

variable {G H : Type*} [Group G] [Group H]

theorem centralizer_singleton_map (e : G ≃* H) (t : G) :
    (Subgroup.centralizer ({t} : Set G)).map e.toMonoidHom =
      Subgroup.centralizer ({e t} : Set H) := by
  ext y
  rw [Subgroup.mem_map_equiv, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq,
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  constructor
  · intro h
    simpa using congrArg e h
  · intro h
    simpa using congrArg e.symm h

theorem centralizer_inter_map (e : G ≃* H) (N : Subgroup G) (t : G) :
    (N ⊓ Subgroup.centralizer ({t} : Set G)).map e.toMonoidHom =
      N.map e.toMonoidHom ⊓ Subgroup.centralizer ({e t} : Set H) := by
  rw [Subgroup.map_inf _ _ _ e.injective, centralizer_singleton_map]

end CFSG
