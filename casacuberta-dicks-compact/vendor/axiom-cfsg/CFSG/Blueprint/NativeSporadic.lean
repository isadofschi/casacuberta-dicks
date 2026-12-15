/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Blueprint/NativeSporadic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: trimmed to the Mathieu groups `M11`…`M24` (seed data and other carriers dropped by `axiom_stage_fixes.sh`).

public import Mathlib.GroupTheory.Perm.List
public import Mathlib.Algebra.Group.Subgroup.Lattice

public noncomputable section

namespace CFSG.Blueprint.NativeSporadic

@[expose] def M11 : Subgroup (Equiv.Perm (Fin 11)) :=
  Subgroup.closure {(List.formPerm [1, 9] * List.formPerm [3, 10] * List.formPerm [4, 6] * List.formPerm [7, 8]),
    (List.formPerm [0, 3, 2, 7] * List.formPerm [1, 4, 5, 8])}

@[expose] def M12 : Subgroup (Equiv.Perm (Fin 12)) :=
  Subgroup.closure {(List.formPerm [0, 3] * List.formPerm [2, 9] * List.formPerm [4, 10] * List.formPerm [5, 11]),
    (List.formPerm [0, 7, 8] * List.formPerm [1, 2, 3] * List.formPerm [4, 11, 10] * List.formPerm [5, 9, 6])}

@[expose] def M22 : Subgroup (Equiv.Perm (Fin 22)) :=
  Subgroup.closure {(List.formPerm [0, 12] * List.formPerm [1, 7] * List.formPerm [2, 15] * List.formPerm [3, 11] * List.formPerm [5, 21] * List.formPerm [6, 16] * List.formPerm [8, 9] * List.formPerm [10, 13]),
    (List.formPerm [0, 21, 2, 20] * List.formPerm [1, 17, 3, 12] * List.formPerm [4, 11] * List.formPerm [5, 10, 6, 14] * List.formPerm [7, 13, 19, 9] * List.formPerm [16, 18])}

@[expose] def M23 : Subgroup (Equiv.Perm (Fin 23)) :=
  Subgroup.closure {(List.formPerm [0, 1] * List.formPerm [2, 3] * List.formPerm [6, 7] * List.formPerm [8, 9] * List.formPerm [12, 13] * List.formPerm [14, 15] * List.formPerm [18, 19] * List.formPerm [20, 21]),
    (List.formPerm [0, 15, 10, 2] * List.formPerm [1, 8, 20, 11] * List.formPerm [3, 4, 7, 22] * List.formPerm [5, 21, 13, 17] * List.formPerm [12, 19] * List.formPerm [14, 16])}

@[expose] def M24 : Subgroup (Equiv.Perm (Fin 24)) :=
  Subgroup.closure {(List.formPerm [0, 3] * List.formPerm [1, 6] * List.formPerm [2, 16] * List.formPerm [4, 12] * List.formPerm [5, 8] * List.formPerm [7, 14] * List.formPerm [9, 18] * List.formPerm [10, 17] * List.formPerm [11, 20] * List.formPerm [13, 15] * List.formPerm [19, 23] * List.formPerm [21, 22]),
    (List.formPerm [0, 3, 5] * List.formPerm [1, 20, 13] * List.formPerm [2, 8, 14] * List.formPerm [4, 17, 9] * List.formPerm [12, 16, 15] * List.formPerm [18, 23, 22])}

end CFSG.Blueprint.NativeSporadic
