/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Holt/StarCase/Lemma27Basic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Projectivization.Action
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Holt

open MulAction CFSG.Open
open scoped Pointwise

namespace StarLemma27

section Lift

variable {G : Type*} [Group G] {Ω : Type*} [MulAction G Ω]

theorem smul_eq_of_odd_orderOf {x : G} (hx : Odd (orderOf x)) {a b : Ω} (hab : a ≠ b)
    (ha : x • a = a ∨ x • a = b) (hb : x • b = a ∨ x • b = b) : x • a = a := by
  rcases ha with ha | ha
  · exact ha
  exfalso
  have hb' : x • b = a := hb.resolve_right fun h => hab (smul_left_cancel x (ha.trans h.symm))
  have h2 : ∀ k : ℕ, x ^ (2 * k + 1) • a = b := by
    intro k
    induction k with
    | zero => simpa using ha
    | succ k ih => rw [show 2 * (k + 1) + 1 = 2 + (2 * k + 1) by ring, pow_add, mul_smul, ih,
        sq, mul_smul, hb', ha]
  obtain ⟨k, hk⟩ := hx
  have := h2 k
  rw [← hk, pow_orderOf_eq_one, one_smul] at this
  exact hab this

end Lift

end StarLemma27

end CFSG.Holt
