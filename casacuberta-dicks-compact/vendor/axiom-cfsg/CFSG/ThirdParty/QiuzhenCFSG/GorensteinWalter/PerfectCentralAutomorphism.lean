/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PerfectCentralAutomorphism.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import Mathlib.GroupTheory.IsPerfect
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Perfect groups have no nontrivial central automorphism discrepancy

This is the lifting step used when an ambient action is trivial on a
centerless component quotient.  Two automorphisms whose pointwise quotient
is central agree on commutators, hence agree everywhere on a perfect group.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- Two automorphisms of a perfect group that differ pointwise by central
elements are equal. -/
public theorem perfect_central_automorphism_eq
    {E : Type u} [Group E]
    (hperf : Group.IsPerfect E) (α β : E ≃* E)
    (hdelta : ∀ x : E, α x * (β x)⁻¹ ∈ Subgroup.center E) :
    α = β := by
  apply MulEquiv.ext
  intro x
  let : Bracket E E := commutatorElement
  have hcomm : ∀ a b : E, α ⁅a, b⁆ = β ⁅a, b⁆ := by
    intro a b
    have hza := Subgroup.mem_center_iff.mp (hdelta a)
    have hzb := Subgroup.mem_center_iff.mp (hdelta b)
    have htarget : ⁅α a, α b⁆ = ⁅β a, β b⁆ := by
      rw [show α a = (α a * (β a)⁻¹) * β a by group,
        show α b = (α b * (β b)⁻¹) * β b by group]
      let za : E := α a * (β a)⁻¹
      let zb : E := α b * (β b)⁻¹
      have hza_center : za ∈ Subgroup.center E := by
        simpa [za] using hdelta a
      have hzb_center : zb ∈ Subgroup.center E := by
        simpa [zb] using hdelta b
      have hleft : ∀ z x y : E, z ∈ Subgroup.center E →
          ⁅z * x, y⁆ = ⁅x, y⁆ := by
        intro z x y hz
        rw [commutatorElement_mul_left_eq_conj_mul]
        have hzy : ⁅z, y⁆ = 1 := by
          rw [commutatorElement_eq_one_iff_mul_comm]
          exact (Subgroup.mem_center_iff.mp hz y).symm
        have hzc : z * ⁅x, y⁆ * z⁻¹ = ⁅x, y⁆ := by
          rw [(Subgroup.mem_center_iff.mp hz ⁅x, y⁆).symm]
          simp
        rw [hzy, hzc]
        simp
      have hright : ∀ z x y : E, z ∈ Subgroup.center E →
          ⁅x, y * z⁆ = ⁅x, y⁆ := by
        intro z x y hz
        rw [commutatorElement_mul_right_eq_mul_conj]
        have hxy : ⁅x, z⁆ = 1 := by
          rw [commutatorElement_eq_one_iff_mul_comm]
          exact Subgroup.mem_center_iff.mp hz x
        have hzc : z * ⁅x, y⁆ * z⁻¹ = ⁅x, y⁆ := by
          rw [(Subgroup.mem_center_iff.mp hz ⁅x, y⁆).symm]
          simp
        rw [hxy]
        simp [mul_assoc]
      rw [hleft za (β a) (zb * β b) hza_center]
      rw [show zb * β b = β b * zb by
        exact (Subgroup.mem_center_iff.mp hzb_center (β b)).symm]
      rw [hright zb (β a) (β b) hzb_center]
    simpa only [map_commutatorElement] using htarget
  have hx : x ∈ ⁅(⊤ : Subgroup E), (⊤ : Subgroup E)⁆ := by
    have htop : Group.IsPerfect (↥(⊤ : Subgroup E)) := by
      let : Group.IsPerfect E := hperf
      infer_instance
    have hcommtop : ⁅(⊤ : Subgroup E), (⊤ : Subgroup E)⁆ = ⊤ :=
      (Subgroup.isPerfect_iff (H := (⊤ : Subgroup E))).mp htop
    rw [hcommtop]
    trivial
  rw [Subgroup.commutator_def] at hx
  refine Subgroup.closure_induction (p := fun y _hy => α y = β y)
    ?_ ?_ ?_ ?_ hx
  · intro y hy
    rcases hy with ⟨a, _ha, b, _hb, rfl⟩
    exact hcomm a b
  · simp
  · intro a b _ha _hb ha hb
    rw [map_mul, ha, hb, map_mul]
  · intro a _ha ha
    rw [map_inv, ha, map_inv]

end CFSG.GorensteinWalter
