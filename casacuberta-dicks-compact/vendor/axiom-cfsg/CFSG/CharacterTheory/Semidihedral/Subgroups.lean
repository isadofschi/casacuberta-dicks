/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Semidihedral/Subgroups.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Semidihedral.Model
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.Catalog
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer

public section

namespace CFSG.Semidihedral

open CFSG.Open

@[expose] def z (n : ℕ) : SemidihedralGroup n := r n ^ half n

@[expose] def rotationSubgroup (n : ℕ) : Subgroup (SemidihedralGroup n) :=
  Subgroup.zpowers (r n)

@[expose] def dihedralSubgroup (n : ℕ) : Subgroup (SemidihedralGroup n) :=
  Subgroup.closure {r n ^ 2, s n}

@[expose] def quaternionSubgroup (n : ℕ) : Subgroup (SemidihedralGroup n) :=
  Subgroup.closure {r n ^ 2, r n * s n}

end CFSG.Semidihedral
