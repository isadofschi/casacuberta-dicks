/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/BorelTits/ProjectiveSpecialLinear.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.ProjectiveSpecialLinear
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.BorelTits.CentralQuotient
public import CFSG.LieType.BorelTits.SpecialLinear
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

open CFSG.Assembly.LowTwoRank

theorem holds_statedProj_statedSL (n : ℕ) (K : Type) [Field K] [Finite K] (p : ℕ)
    [Fact p.Prime] [CharP K p] : Holds (StatedProj (StatedSL n K)) p :=
  Holds.statedProj _ (holds_statedSL n K p)

theorem holds_projectiveSpecialLinearGroup (n : ℕ) (K : Type) [Field K] [Finite K] (p : ℕ)
    [Fact p.Prime] [CharP K p] : Holds (Matrix.ProjectiveSpecialLinearGroup (Fin n) K) p :=
  (holds_statedProj_statedSL n K p).of_mulEquiv
    (projectiveSpecialLinearGroupEquivStatedProj n K).symm

end CFSG.LieType.BorelTits
