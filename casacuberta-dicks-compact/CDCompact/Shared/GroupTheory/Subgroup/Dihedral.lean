/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Group

/-!
# Dihedral-type subgroups

Let `w` invert every element of a subgroup `A` (`w a w⁻¹ = a⁻¹` for `a ∈ A`), and let
`D = A ∪ A w` (every `x ∈ D` has `x ∈ A` or `x w ∈ A`).

* `Subgroup.inv_mul_mul_eq_inv_of_forall_conj_eq_inv`: `w⁻¹` inverts `A` as well.
* `Subgroup.mul_comm_of_forall_conj_eq_inv`: `A` is commutative.
* `Subgroup.conj_eq_inv_of_mul_mem_of_forall_conj_eq_inv`: every element of `A w` inverts `A`.
* `Subgroup.mul_self_eq_one_of_mul_mem_of_forall_conj_eq_inv`: if `w² = 1`, every element of
  `A w` is an involution.
* `Subgroup.exists_conj_eq_inv_of_mul_mem_of_odd_card`: if `|A|` is odd, every element of `A w`
  is `A`-conjugate to `w⁻¹`;
* `Subgroup.exists_conj_eq_of_orderOf_eq_two_of_odd_card`: hence, for `|A|` odd, all involutions
  of `D` are `D`-conjugate.
-/

namespace Subgroup

variable {G : Type*} [Group G]

theorem inv_mul_mul_eq_inv_of_forall_conj_eq_inv {A : Subgroup G} {w : G}
    (hw : ∀ a ∈ A, w * a * w⁻¹ = a⁻¹) : ∀ a ∈ A, w⁻¹ * a * w = a⁻¹ := by
  intro a ha
  have h := hw a⁻¹ (A.inv_mem ha)
  rw [inv_inv] at h
  calc w⁻¹ * a * w = w⁻¹ * (w * a⁻¹ * w⁻¹) * w := by rw [h]
    _ = a⁻¹ := by group

theorem mul_comm_of_forall_conj_eq_inv {A : Subgroup G} {w : G}
    (hw : ∀ a ∈ A, w * a * w⁻¹ = a⁻¹) {a b : G} (ha : a ∈ A) (hb : b ∈ A) : a * b = b * a := by
  have h := hw (a * b) (A.mul_mem ha hb)
  have h' : w * (a * b) * w⁻¹ = (w * a * w⁻¹) * (w * b * w⁻¹) := by group
  rw [h', hw a ha, hw b hb, _root_.mul_inv_rev] at h
  have := congrArg (·⁻¹) h
  simp only [_root_.mul_inv_rev, inv_inv] at this
  exact this.symm

/-- Elements of `A w` invert `A`. -/
theorem conj_eq_inv_of_mul_mem_of_forall_conj_eq_inv {A : Subgroup G} {w x : G}
    (hw : ∀ a ∈ A, w * a * w⁻¹ = a⁻¹) (hxw : x * w ∈ A) : ∀ b ∈ A, x * b * x⁻¹ = b⁻¹ := by
  intro b hb
  have hb' := inv_mul_mul_eq_inv_of_forall_conj_eq_inv hw b hb
  have hc2 : (x * w) * b⁻¹ = b⁻¹ * (x * w) :=
    mul_comm_of_forall_conj_eq_inv hw hxw (A.inv_mem hb)
  calc x * b * x⁻¹ = (x * w) * (w⁻¹ * b * w) * (x * w)⁻¹ := by group
    _ = (x * w) * b⁻¹ * (x * w)⁻¹ := by rw [hb']
    _ = b⁻¹ := by rw [hc2]; group

/-- In a dihedral-type subgroup `D = A ∪ A w` (`w` inverting `A`, `w² = 1`), every element
outside `A` is an involution. -/
theorem mul_self_eq_one_of_mul_mem_of_forall_conj_eq_inv {A : Subgroup G} {w : G}
    (hw : ∀ a ∈ A, w * a * w⁻¹ = a⁻¹) (hw2 : w * w = 1) {x : G} (hx : x * w ∈ A) :
    x * x = 1 := by
  have hwinv := inv_mul_mul_eq_inv_of_forall_conj_eq_inv hw (x * w) hx
  have hwi : w⁻¹ = w := inv_eq_of_mul_eq_one_right hw2
  have h1 : w * (x * w) * w = w * x := by simp only [mul_assoc, hw2, mul_one]
  rw [hwi] at hwinv
  rw [h1, _root_.mul_inv_rev, hwi] at hwinv
  have hx' : x = x⁻¹ := mul_left_cancel hwinv
  rw [mul_eq_one_iff_eq_inv]
  exact hx'

/-- In a dihedral-type subgroup over an odd-order `A`, every `x ∈ A w` is `A`-conjugate
to `w⁻¹`. -/
theorem exists_conj_eq_inv_of_mul_mem_of_odd_card {A : Subgroup G} {w : G}
    (hw : ∀ a ∈ A, w * a * w⁻¹ = a⁻¹) (hodd : Odd (Nat.card A)) {x : G} (hx : x * w ∈ A) :
    ∃ s ∈ A, s * x * s⁻¹ = w⁻¹ := by
  set t := x * w with ht
  obtain ⟨m, hm⟩ := hodd
  set s := t⁻¹ ^ (m + 1) with hs
  have hsA : s ∈ A := A.pow_mem (A.inv_mem hx) _
  have htm : t ^ Nat.card A = 1 := by
    have := pow_card_eq_one' (G := A) (x := ⟨t, hx⟩)
    exact congrArg Subtype.val this
  have hss : s * s = t⁻¹ := by
    rw [hs, ← pow_add, show m + 1 + (m + 1) = Nat.card A + 1 by omega, pow_succ, inv_pow, htm,
      inv_one, one_mul]
  have hwinv := inv_mul_mul_eq_inv_of_forall_conj_eq_inv hw
  refine ⟨s, hsA, ?_⟩
  have hxe : x = t * w⁻¹ := by rw [ht, mul_inv_cancel_right]
  have h1 : w⁻¹ * s⁻¹ = s * w⁻¹ := by
    have := hwinv s⁻¹ (A.inv_mem hsA)
    rw [inv_inv] at this
    calc w⁻¹ * s⁻¹ = (w⁻¹ * s⁻¹ * w) * w⁻¹ := by group
      _ = s * w⁻¹ := by rw [this]
  have hcomm : t * s = s * t := mul_comm_of_forall_conj_eq_inv hw hx hsA
  calc s * x * s⁻¹ = s * t * (w⁻¹ * s⁻¹) := by rw [hxe]; group
    _ = s * t * (s * w⁻¹) := by rw [h1]
    _ = (s * s) * t * w⁻¹ := by
      rw [show s * t * (s * w⁻¹) = s * (t * s) * w⁻¹ by group, hcomm]; group
    _ = w⁻¹ := by rw [hss, inv_mul_cancel, one_mul]

/-- **Involutions of a dihedral-type subgroup of odd "rotation" order are conjugate.** Here
`D = A ∪ A w`, `w` inverts `A`, `|A|` odd. -/
theorem exists_conj_eq_of_orderOf_eq_two_of_odd_card {A D : Subgroup G} {w : G}
    (hw : ∀ a ∈ A, w * a * w⁻¹ = a⁻¹) (hodd : Odd (Nat.card A)) (hAD : A ≤ D)
    (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A) {x y : G} (hx : x ∈ D) (hy : y ∈ D)
    (hx2 : orderOf x = 2) (hy2 : orderOf y = 2) : ∃ d ∈ D, d * x * d⁻¹ = y := by
  have notA : ∀ z : G, orderOf z = 2 → z ∉ A := by
    intro z hz hzA
    have hdvd : orderOf z ∣ Nat.card A := by
      rw [← Subgroup.orderOf_mk z hzA]
      exact _root_.orderOf_dvd_natCard _
    rw [hz] at hdvd
    exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr hdvd)
  have hxw := (hD x hx).resolve_left (notA x hx2)
  have hyw := (hD y hy).resolve_left (notA y hy2)
  obtain ⟨s, hs, hsx⟩ := exists_conj_eq_inv_of_mul_mem_of_odd_card hw hodd hxw
  obtain ⟨s', hs', hsy⟩ := exists_conj_eq_inv_of_mul_mem_of_odd_card hw hodd hyw
  refine ⟨s'⁻¹ * s, D.mul_mem (D.inv_mem (hAD hs')) (hAD hs), ?_⟩
  calc s'⁻¹ * s * x * (s'⁻¹ * s)⁻¹ = s'⁻¹ * (s * x * s⁻¹) * s' := by group
    _ = y := by rw [hsx, ← hsy]; group

end Subgroup
