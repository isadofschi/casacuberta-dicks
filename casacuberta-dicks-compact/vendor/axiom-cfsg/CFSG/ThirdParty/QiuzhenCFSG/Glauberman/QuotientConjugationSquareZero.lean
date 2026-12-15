/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/Glauberman/QuotientConjugationSquareZero.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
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
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.Order.SetNotation
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Quadratic commutators as square-zero linear perturbations
-/

namespace CFSG.Glauberman

open scoped Pointwise commutatorElement IsMulCommutative

universe u

/-- A quadratic commutator acting nontrivially by conjugation is a nonzero
square-zero perturbation of the identity on an elementary abelian normal subgroup. -/
public theorem quotient_conjugation_sub_one_sq_eq_zero_and_ne_zero
    {p : ℕ} [Fact p.Prime] {Q : Type u} [Group Q]
    (H : Subgroup Q) [H.Normal] [IsElementaryAbelian p H]
    (ρ : Q ⧸ Subgroup.centralizer (H : Set Q) →*
      LinearMap.GeneralLinearGroup (ZMod p) (Additive H))
    (heval : ∀ (q : Q) (h : Additive H),
      Additive.toMul
        (((ρ (QuotientGroup.mk' (Subgroup.centralizer (H : Set Q)) q) :
          LinearMap.GeneralLinearGroup (ZMod p) (Additive H)) :
            Additive H →ₗ[ZMod p] Additive H) h) =
        MulAut.conjNormal (H := H) q (Additive.toMul h))
    (x : Q)
    (hcomm : ⁅⁅H, Subgroup.zpowers x⁆, Subgroup.zpowers x⁆ = ⊥)
    (hx : x ∉ Subgroup.centralizer (H : Set Q)) :
    ((ρ (QuotientGroup.mk' (Subgroup.centralizer (H : Set Q)) x) :
        Additive H →ₗ[ZMod p] Additive H) - 1) ^ 2 = 0 ∧
      (ρ (QuotientGroup.mk' (Subgroup.centralizer (H : Set Q)) x) :
        Additive H →ₗ[ZMod p] Additive H) - 1 ≠ 0 := by
  constructor
  · apply LinearMap.ext
    intro h
    apply Additive.toMul.injective
    apply Subtype.ext
    let A : Additive H →ₗ[ZMod p] Additive H :=
      (ρ (QuotientGroup.mk' (Subgroup.centralizer (H : Set Q)) x) :
        Additive H →ₗ[ZMod p] Additive H)
    change ((Additive.toMul ((A - 1) ((A - 1) h)) : H) : Q) = 1
    simp only [LinearMap.sub_apply, Module.End.one_apply, map_sub]
    simp only [toMul_sub, div_eq_mul_inv, Subgroup.coe_mul, Subgroup.coe_inv]
    have hAeval (v : Additive H) :
        ((Additive.toMul (A v) : H) : Q) =
          x * ((Additive.toMul v : H) : Q) * x⁻¹ := by
      exact congrArg Subtype.val (by simpa [A] using heval x v)
    rw [hAeval (A h), hAeval h]
    let hv : Q := ((Additive.toMul h : H) : Q)
    have htriple : ⁅⁅hv, x⁆, x⁆ = 1 := by
      rw [← Subgroup.mem_bot, ← hcomm]
      exact Subgroup.commutator_mem_commutator
        (Subgroup.commutator_mem_commutator
          (show hv ∈ H from (Additive.toMul h).2)
          (Subgroup.mem_zpowers x))
        (Subgroup.mem_zpowers x)
    have hc : Commute ⁅hv, x⁆ x :=
      commutatorElement_eq_one_iff_commute.mp htriple
    have hxc : Commute x ⁅x, hv⁆ := by
      rw [← commutatorElement_inv]
      exact hc.inv_left.symm
    have hdouble : ⁅x, ⁅x, hv⁆⁆ = 1 :=
      commutatorElement_eq_one_iff_commute.mpr hxc
    rw [← hdouble]
    simp only [hv, commutatorElement_def]
    group
  · intro hzero
    apply hx
    rw [Subgroup.mem_centralizer_iff]
    intro h hh
    let v : Additive H := Additive.ofMul (⟨h, hh⟩ : H)
    let A : Additive H →ₗ[ZMod p] Additive H :=
      (ρ (QuotientGroup.mk' (Subgroup.centralizer (H : Set Q)) x) :
        Additive H →ₗ[ZMod p] Additive H)
    have hAone : A = 1 := sub_eq_zero.mp hzero
    have hfix : A v = v := by rw [hAone, Module.End.one_apply]
    have hrep := congrArg Subtype.val (heval x v)
    have hrepA : ((Additive.toMul (A v) : H) : Q) = x * h * x⁻¹ := by
      simpa [A, v, MulAut.conjNormal_apply] using hrep
    have hleft : ((Additive.toMul (A v) : H) : Q) = h := by
      rw [hfix]
      rfl
    have hconj : x * h * x⁻¹ = h := hrepA.symm.trans hleft
    calc
      h * x = (x * h * x⁻¹) * x := by rw [hconj]
      _ = x * h := by group

end CFSG.Glauberman
