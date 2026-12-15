/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.Perm.Cycle.Type

/-!
# Witness-free simple groups

A **witness** in a group `Q` is a triple `c, t, r` with `c` of order `4`, `t` an involution
inverting `c` (so `⟨c, t⟩ ≅ D₈`) and `r` of order `3`. `IsWitnessFreeSimple Q`: `Q` is simple,
not commutative, has at least `60` elements and contains no witness.

These four properties are what the certificates of `FiniteSimpleGroups/Sporadic/` use
about the groups `PSL₂(2^k)`, `PSL₂(q)` (`q ≡ ±3 mod 8`) and `Sz(q)` of [OS02, Theorem A]: a
subgroup none of whose quotients is witness-free simple has no quotient in that list either
([OS02, p. 49]).

## Main declarations

* `IsWitnessFreeSimple Q`;
* `IsWitnessFreeSimple.of_two_dvd_card`: a simple group of even order `≥ 60` without witness is
  witness-free simple (even order excludes the commutative case);
* `IsWitnessFreeSimple.of_mulEquiv`: invariance under isomorphism;
* `eight_dvd_card_of_dihedral`: an element of order `4` inverted by an involution forces
  `8 ∣ |Q|`.
-/

namespace CDCompact

/-- `Q` is simple, not commutative, has at least `60` elements, and has no **witness**: no
element `c` of order `4` inverted by an involution `t`, together with an element `r` of
order `3`. -/
structure IsWitnessFreeSimple (Q : Type) [Group Q] : Prop where
  isSimpleGroup : IsSimpleGroup Q
  not_commutative : ¬ ∀ x y : Q, x * y = y * x
  sixty_le_card : 60 ≤ Nat.card Q
  not_witness : ∀ c t r : Q, orderOf c = 4 → t ^ 2 = 1 → t * c * t⁻¹ = c⁻¹ → orderOf r = 3 →
    False

namespace IsWitnessFreeSimple

variable {Q : Type} [Group Q]

theorem two_lt_card (h : IsWitnessFreeSimple Q) : 2 < Nat.card Q := by
  have := h.sixty_le_card
  omega

theorem finite (h : IsWitnessFreeSimple Q) : Finite Q :=
  Nat.finite_of_card_ne_zero (by have := h.sixty_le_card; omega)

/-- A simple group of even order at least `60` without witness is witness-free simple. -/
theorem of_two_dvd_card (hs : IsSimpleGroup Q) (h2 : 2 ∣ Nat.card Q) (h60 : 60 ≤ Nat.card Q)
    (hw : ∀ c t r : Q, orderOf c = 4 → t ^ 2 = 1 → t * c * t⁻¹ = c⁻¹ → orderOf r = 3 → False) :
    IsWitnessFreeSimple Q where
  isSimpleGroup := hs
  not_commutative := by
    intro hc
    have hfin : Finite Q := Nat.finite_of_card_ne_zero (by omega)
    have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    obtain ⟨g, hg⟩ := exists_prime_orderOf_dvd_card' (G := Q) 2 h2
    haveI hn : (Subgroup.zpowers g).Normal :=
      ⟨fun a _ b => by rwa [hc b a, mul_inv_cancel_right]⟩
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (Subgroup.zpowers g) with hb | ht
    · have : g = 1 := by
        rw [← Subgroup.mem_bot, ← hb]; exact Subgroup.mem_zpowers g
      rw [this, orderOf_one] at hg; omega
    · have := Nat.card_zpowers g
      rw [ht, Subgroup.card_top, hg] at this
      omega
  sixty_le_card := h60
  not_witness := hw

/-- Witness-free simplicity is invariant under isomorphism. -/
theorem of_mulEquiv {Q' : Type} [Group Q'] (e : Q ≃* Q') (h : IsWitnessFreeSimple Q') :
    IsWitnessFreeSimple Q where
  isSimpleGroup := have := h.isSimpleGroup; e.isSimpleGroup
  not_commutative := fun hc ↦ h.not_commutative fun x y ↦ e.symm.injective (by
    rw [map_mul, map_mul, hc])
  sixty_le_card := (Nat.card_congr e.toEquiv) ▸ h.sixty_le_card
  not_witness := fun c t r hc ht htc hr ↦ h.not_witness (e c) (e t) (e r)
    (by rw [MulEquiv.orderOf_eq, hc]) (by rw [← map_pow, ht, map_one])
    (by rw [← map_inv, ← map_mul, ← map_mul, htc, map_inv])
    (by rw [MulEquiv.orderOf_eq, hr])

end IsWitnessFreeSimple

/-! ### `D₈` embeds -/

private lemma pow_mod_four {Q : Type} [Group Q] {c : Q} (hc : c ^ 4 = 1) (m : ℕ) :
    c ^ (m % 4) = c ^ m := by
  conv_rhs => rw [← Nat.mod_add_div m 4, pow_add, pow_mul, hc, one_pow, mul_one]

private lemma pow_val_add {Q : Type} [Group Q] {c : Q} (hc : c ^ 4 = 1) (a b : ZMod 4) :
    c ^ (a + b).val = c ^ a.val * c ^ b.val := by
  rw [ZMod.val_add, pow_mod_four hc, pow_add]

private lemma pow_val_sub {Q : Type} [Group Q] {c : Q} (hc : c ^ 4 = 1) (a b : ZMod 4) :
    c ^ (b - a).val = (c ^ a.val)⁻¹ * c ^ b.val := by
  have h := pow_val_add hc (b - a) a
  rw [sub_add_cancel] at h
  rw [h, (Commute.pow_pow_self c _ _).eq, inv_mul_cancel_left]

/-- `c^k t = t c^{-k}` when `t` (an involution) inverts `c`. -/
private lemma pow_mul_t {Q : Type} [Group Q] {c t : Q} (ht : t ^ 2 = 1)
    (htc : t * c * t⁻¹ = c⁻¹) (k : ℕ) : c ^ k * t = t * (c ^ k)⁻¹ := by
  have hti : t⁻¹ = t := inv_eq_of_mul_eq_one_right (by rw [← sq, ht])
  have hk : t * c ^ k * t⁻¹ = (c ^ k)⁻¹ := by
    rw [← MulAut.conj_apply, map_pow, MulAut.conj_apply, htc, inv_pow]
  rw [← hk, hti]
  have htt : t * t = 1 := by rw [← sq, ht]
  simp only [← mul_assoc, htt, one_mul]

/-- The map `D₈ → Q`, `r i ↦ c^i`, `sr i ↦ t c^i`. -/
private def dihedralHom {Q : Type} [Group Q] (c t : Q) (hc : c ^ 4 = 1) (ht : t ^ 2 = 1)
    (htc : t * c * t⁻¹ = c⁻¹) : DihedralGroup 4 →* Q :=
  MonoidHom.mk' (fun x => match x with
    | .r i => c ^ i.val
    | .sr i => t * c ^ i.val) (by
    have htt : t * t = 1 := by rw [← sq, ht]
    rintro (a | a) (b | b)
    · simp only [DihedralGroup.r_mul_r, pow_val_add hc]
    · simp only [DihedralGroup.r_mul_sr, pow_val_sub hc, ← mul_assoc, pow_mul_t ht htc]
    · simp only [DihedralGroup.sr_mul_r, pow_val_add hc, mul_assoc]
    · simp only [DihedralGroup.sr_mul_sr, pow_val_sub hc]
      rw [mul_assoc, ← mul_assoc (c ^ a.val), pow_mul_t ht htc, ← mul_assoc, ← mul_assoc, htt,
        one_mul])

private lemma dihedralHom_injective {Q : Type} [Group Q] (c t : Q) (hc : orderOf c = 4)
    (ht : t ^ 2 = 1) (htc : t * c * t⁻¹ = c⁻¹) :
    Function.Injective (dihedralHom c t (hc ▸ pow_orderOf_eq_one c) ht htc) := by
  rw [injective_iff_map_eq_one]
  rintro (a | a) h
  · change c ^ a.val = 1 at h
    have hd := orderOf_dvd_of_pow_eq_one h
    rw [hc] at hd
    have hlt := ZMod.val_lt a
    have h0 : a.val = 0 := by
      obtain ⟨m, hm⟩ := hd
      omega
    rw [(ZMod.val_eq_zero a).1 h0]
    rfl
  · exfalso
    change t * c ^ a.val = 1 at h
    have hte : t = (c ^ a.val)⁻¹ := eq_inv_of_mul_eq_one_left h
    have hcomm : t * c * t⁻¹ = c := by
      have hC : Commute t c := hte ▸ ((Commute.refl c).pow_left _).inv_left
      rw [hC.eq, mul_inv_cancel_right]
    rw [htc] at hcomm
    have h2 : c ^ 2 = 1 := by
      rw [sq]; nth_rewrite 1 [← hcomm]; exact inv_mul_cancel c
    have := orderOf_le_of_pow_eq_one (by norm_num) h2
    omega

/-- **An element of order `4` inverted by an involution forces `8 ∣ |Q|`** (`⟨c, t⟩ ≅ D₈`). -/
theorem eight_dvd_card_of_dihedral {Q : Type} [Group Q] (c t : Q) (hc : orderOf c = 4)
    (ht : t ^ 2 = 1) (htc : t * c * t⁻¹ = c⁻¹) : 8 ∣ Nat.card Q := by
  have := Subgroup.card_dvd_of_injective _ (dihedralHom_injective c t hc ht htc)
  rwa [DihedralGroup.nat_card] at this

end CDCompact
