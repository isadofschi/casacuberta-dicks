/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/GroupAction/FixedPointTransport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Basic.Finite.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

section FixedPointTransport

variable {G A : Type*} [Group G] [Group A] [MulDistribMulAction A G]

/-- Triviality on a subgroup is equivalent to subgroup containment in fixed points. -/
public theorem CFSG.actsTriviallyOnSubgroup_iff_le_fixedPointSubgroup (H : Subgroup G) :
    ActsTriviallyOnSubgroup (A := A) (G := G) H ↔ H ≤ fixedPointSubgroup A G := by
  constructor
  · intro htriv x hx
    change ∀ a : A, a • x = x
    intro a
    exact htriv a x hx
  · intro hle a x hx
    have hxfix : x ∈ fixedPointSubgroup A G := hle hx
    have hxfix' : ∀ b : A, b • x = x := by
      simpa [fixedPointSubgroup] using hxfix
    exact hxfix' a

/-- A subgroup contained in fixed points is fixed pointwise. -/
public theorem CFSG.actsTriviallyOnSubgroup_of_le_fixedPointSubgroup {H : Subgroup G}
    (hle : H ≤ fixedPointSubgroup A G) :
    ActsTriviallyOnSubgroup (A := A) (G := G) H :=
  (actsTriviallyOnSubgroup_iff_le_fixedPointSubgroup (A := A) (G := G) H).2 hle


end FixedPointTransport
