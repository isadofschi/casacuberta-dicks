/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2ThreeLocal
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.JT
import CFSG.Walter.ReeOrder.JT.Section5A
import CFSG.Walter.PSL2Facts.Odd

/-!
# `reeWP5WeylStd`: elements inverting a torus element

For `s ≠ 1` of odd order, every `x ∈ ²G₂(q)` inverting `h = h(s)` commutes with `J = h(-1)`.

Proof. Let `H = smallReeJTHyp`: `C(J) = ⟨J⟩ ⊔ F`,
`F ≅ PSL₂(q)` (`κ : PSL₂(q) ↪ F`), `J = H.t`.
* `J' = x J x⁻¹` is an involution commuting with `h` (since `x` inverts `h`).
* JT Theorem A (`jt_theoremA_of_ne_two`): `h ∈ C(J)`, `h ≠ 1`, `|h|` prime to `6`, so
  `C(h) ≤ C(J)`; hence `J' ∈ C(J)`, i.e. `J' = κ y` or `J' = J κ y` (`centralizer_κ`).
* `h = κ y_h` (`h = J κ y_h` is impossible: `|h|` odd would give `J ∈ F`).
* `y² = 1` and `y` commutes with `y_h`. If `y ≠ 1`, then `|C_{PSL₂(q)}(y)| = q + 1`
  (`psl2_odd_centralizer_involution`, `q ≡ 3 (mod 4)`), so `|y_h|` divides `q + 1` and
  `q - 1` (`|s| ∣ |Kˣ|`) and is odd, so `y_h = 1`, contradiction. So `y = 1`, and `J' = J`
  (`J' = 1` is impossible).

The core is the ambient-free `commute_t_of_inv` (any `JTHyp` with JT Theorem A).
-/

open TauCeti CDCompact.RankOne CDCompact.ReeStdProof
open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LieType.Ree.ReeTag CFSG.Walter.Ree.Model CFSG.Walter.JT

namespace CDCompact.ReeKleidman

namespace L2ThreeWeyl

section Abstract

variable {G : Type} [Group G] [Finite G]

omit [Finite G] in
/-- An element inverting `h` conjugates an element commuting with `h` to one commuting with `h`. -/
lemma conj_commute_of_inv {x h t : G} (hht : h * t = t * h) (hx : x * h * x⁻¹ = h⁻¹) :
    x * t * x⁻¹ * h = h * (x * t * x⁻¹) := by
  have hy : x⁻¹ * h * x = h⁻¹ := by
    calc x⁻¹ * h * x = (x⁻¹ * h⁻¹ * x)⁻¹ := by group
      _ = (x⁻¹ * (x * h * x⁻¹) * x)⁻¹ := by rw [hx]
      _ = h⁻¹ := by group
  have hth' : t * h⁻¹ = h⁻¹ * t := by
    calc t * h⁻¹ = h⁻¹ * (h * t) * h⁻¹ := by group
      _ = h⁻¹ * (t * h) * h⁻¹ := by rw [hht]
      _ = h⁻¹ * t := by group
  calc x * t * x⁻¹ * h = x * t * (x⁻¹ * h * x) * x⁻¹ := by group
    _ = x * (t * h⁻¹) * x⁻¹ := by rw [hy]; group
    _ = x * (h⁻¹ * t) * x⁻¹ := by rw [hth']
    _ = (x * h * x⁻¹)⁻¹ * (x * t * x⁻¹) := by group
    _ = h * (x * t * x⁻¹) := by rw [hx, inv_inv]

omit [Finite G] in
/-- An odd power of an involution. -/
lemma pow_odd_of_mul_self {t : G} (ht : t * t = 1) {n : ℕ} (hn : Odd n) : t ^ n = t := by
  obtain ⟨k, rfl⟩ := hn
  rw [pow_succ, pow_mul, sq, ht, one_pow, one_mul]

/-- **Core (ambient-free).** In a group with a `JTHyp` structure satisfying JT Theorem A at
`t`, with `q = p^f ≡ 3 (mod 4)`: if `1 ≠ h ∈ C(t)` has order prime to `6` dividing `q - 1`,
then every element inverting `h` commutes with `t`. -/
theorem commute_t_of_inv (H : JTHyp G) (hp : Odd H.p) (hf : 0 < H.f)
    (h4 : H.p ^ H.f % 4 = 3)
    (hJT : ∀ x ∈ Subgroup.centralizer ({H.t} : Set G), x ≠ 1 → Nat.Coprime (orderOf x) 6 →
      Subgroup.centralizer ({x} : Set G) ≤ Subgroup.centralizer ({H.t} : Set G))
    {h : G} (hht : h * H.t = H.t * h) (h1 : h ≠ 1) (hcop : Nat.Coprime (orderOf h) 6)
    (hdvd : orderOf h ∣ H.p ^ H.f - 1) {x : G} (hx : x * h * x⁻¹ = h⁻¹) :
    x * H.t = H.t * x := by
  have hodd : Odd (orderOf h) :=
    Nat.coprime_two_right.mp (Nat.Coprime.coprime_dvd_right (by norm_num) hcop)
  have htt : H.t * H.t = 1 := H.t_mul_t
  -- `J' = x t x⁻¹` commutes with `h`, hence with `t`
  have hJ'h := conj_commute_of_inv hht hx
  have hJ't : x * H.t * x⁻¹ * H.t = H.t * (x * H.t * x⁻¹) := by
    have hmem := hJT h (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hht) h1 hcop
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hJ'h)
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hmem
  have hJ'2 : x * H.t * x⁻¹ * (x * H.t * x⁻¹) = 1 := by
    calc x * H.t * x⁻¹ * (x * H.t * x⁻¹) = x * (H.t * H.t) * x⁻¹ := by group
      _ = 1 := by rw [htt]; group
  -- `h = κ y_h`
  obtain ⟨yh, hyh⟩ : ∃ yh, h = H.κ yh := by
    obtain ⟨yh, hyh | hyh⟩ := H.centralizer_κ hht
    · exact ⟨yh, hyh⟩
    · exfalso
      have hpow : (H.t * H.κ yh) ^ orderOf h = 1 := by rw [← hyh]; exact pow_orderOf_eq_one h
      rw [(Commute.mul_pow (show Commute H.t (H.κ yh) from (H.κ_comm yh).symm) (orderOf h)),
        pow_odd_of_mul_self htt hodd, ← map_pow] at hpow
      apply H.κ_ne_t ((yh ^ orderOf h)⁻¹)
      rw [map_inv]
      exact (eq_inv_of_mul_eq_one_left hpow).symm
  have hoyh : orderOf yh = orderOf h := by rw [hyh, orderOf_injective _ H.κ_injective]
  have hyh1 : yh ≠ 1 := by rintro rfl; exact h1 (by rw [hyh, map_one])
  -- an involution of `PSL₂(q)` commuting with `y_h` is impossible
  have key : ∀ y, y * y = 1 → y * yh = yh * y → y = 1 := by
    intro y hy2 hyc
    by_contra hy1
    have hoy : orderOf y = 2 := by
      have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      exact orderOf_eq_prime (by rw [sq]; exact hy2) hy1
    have hC := ((CFSG.Walter.psl2_odd_centralizer_involution hp hf hoy).2 h4).1
    have hdC : orderOf yh ∣ H.p ^ H.f + 1 := by
      rw [← hC]
      exact Subgroup.orderOf_dvd_natCard _
        (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hyc.symm)
    have hd2 : orderOf yh ∣ 2 := by
      have h1q : 1 ≤ H.p ^ H.f := Nat.one_le_pow _ _ (by have := hp.pos; omega)
      have := Nat.dvd_sub hdC (hoyh ▸ hdvd)
      rwa [show H.p ^ H.f + 1 - (H.p ^ H.f - 1) = 2 by omega] at this
    have hodd' : Odd (orderOf yh) := hoyh ▸ hodd
    have : orderOf yh = 1 := by
      rcases (Nat.dvd_prime Nat.prime_two).mp hd2 with h | h
      · exact h
      · rw [h] at hodd'; exact absurd hodd' (by decide)
    exact hyh1 (orderOf_eq_one_iff.mp this)
  -- `J' = κ y` or `J' = t κ y`
  obtain ⟨y, hy | hy⟩ := H.centralizer_κ hJ't
  · exfalso
    have hy1 : y = 1 := key y
      (H.κ_injective (by rw [map_mul, map_one, ← hy]; exact hJ'2))
      (H.κ_injective (by rw [map_mul, map_mul, ← hyh, ← hy]; exact hJ'h))
    rw [hy1, map_one] at hy
    have ht1 : H.t = 1 := by
      calc H.t = x⁻¹ * (x * H.t * x⁻¹) * x := by group
        _ = 1 := by rw [hy]; group
    have := H.orderOf_t
    rw [ht1, orderOf_one] at this
    omega
  · have hsq : (H.t * H.κ y) * (H.t * H.κ y) = H.κ y * H.κ y := by
      calc (H.t * H.κ y) * (H.t * H.κ y) = H.t * (H.κ y * H.t) * H.κ y := by group
        _ = H.t * (H.t * H.κ y) * H.κ y := by rw [H.κ_comm]
        _ = H.κ y * H.κ y := by rw [← mul_assoc H.t, htt, one_mul]
    have hy1 : y = 1 := key y
      (H.κ_injective (by rw [map_mul, map_one, ← hsq, ← hy]; exact hJ'2))
      (H.κ_injective (by
        rw [map_mul, map_mul, ← hyh]
        apply mul_left_cancel (a := H.t)
        calc H.t * (H.κ y * h) = (H.t * H.κ y) * h := by rw [mul_assoc]
          _ = h * (H.t * H.κ y) := by rw [← hy]; exact hJ'h
          _ = H.t * (h * H.κ y) := by rw [← mul_assoc, hht, mul_assoc]))
    rw [hy1, map_one, mul_one] at hy
    calc x * H.t = x * H.t * x⁻¹ * x := by group
      _ = H.t * x := by rw [hy]

end Abstract

end L2ThreeWeyl

open L2ThreeWeyl in
/-- Elements inverting a torus element `h(s)` (`s ≠ 1` of odd order) commute
with `J = h(-1)`. -/
theorem reeWP5WeylStd :
    ∀ m : ℕ, 1 ≤ m →
      ∀ s : (GaloisField 3 (2 * m + 1))ˣ, s ≠ 1 → Odd (orderOf s) →
        ∀ x : G2.reeGamma (GaloisField 3 (2 * m + 1)) m,
          (x : ModGL G2.tag (GaloisField 3 (2 * m + 1))) * tE m _ s *
              (x : ModGL G2.tag (GaloisField 3 (2 * m + 1)))⁻¹ = (tE m _ s)⁻¹ →
            (x : ModGL G2.tag (GaloisField 3 (2 * m + 1))) * tE m _ (-1) =
              tE m _ (-1) * (x : ModGL G2.tag (GaloisField 3 (2 * m + 1))) := by
  intro m hm s hs1 hodd x hx
  have := charP_gf m
  have hK : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  set H := smallReeJTHyp hm hK with hH
  have hJT := (H.jt_theoremA_of_ne_two (by show (3 : ℕ) ≠ 2; decide)).2.2.2.1
  let hΓ : G2.reeGamma (GaloisField 3 (2 * m + 1)) m := ⟨tE m _ s, tE_mem hK s⟩
  have hht : hΓ * H.t = H.t * hΓ := by
    apply Subtype.ext
    show tE m _ s * tE m _ (-1) = tE m _ (-1) * tE m _ s
    rw [tE_mul, tE_mul, mul_comm s (-1)]
  have h1 : hΓ ≠ 1 := by
    intro h
    have h' : tE m _ s = 1 := congrArg Subtype.val h
    apply hs1
    apply torusHom_injective (m := m)
    rw [torusHom_apply, h', map_one]
  have hord : orderOf hΓ = orderOf s := by
    rw [← Subgroup.orderOf_coe]
    exact orderOf_injective (torusHom m _) torusHom_injective s
  have hdvd : orderOf s ∣ 3 ^ (2 * m + 1) - 1 := by
    rw [← hK, ← Nat.card_units]
    exact orderOf_dvd_natCard s
  have hcop : Nat.Coprime (orderOf s) 6 := by
    rw [show (6 : ℕ) = 2 * 3 by norm_num]
    refine Nat.Coprime.mul_right (Nat.coprime_two_right.mpr hodd) ?_
    refine Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr ?_)
    intro h3
    have h3' : 3 ∣ 3 ^ (2 * m + 1) := dvd_pow_self 3 (by omega)
    have h1q : 1 ≤ 3 ^ (2 * m + 1) := Nat.one_le_pow _ _ (by norm_num)
    have := Nat.dvd_sub h3' (h3.trans hdvd)
    rw [show 3 ^ (2 * m + 1) - (3 ^ (2 * m + 1) - 1) = 1 by omega] at this
    omega
  have h4 : H.p ^ H.f % 4 = 3 := by
    show 3 ^ (2 * m + 1) % 4 = 3
    rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]
    norm_num
  have hxΓ : x * hΓ * x⁻¹ = hΓ⁻¹ := Subtype.ext hx
  have := commute_t_of_inv H (by show Odd 3; decide) (by show 0 < 2 * m + 1; omega) h4 hJT hht h1
    (by rw [hord]; exact hcop) (by rw [hord]; exact hdvd) hxΓ
  exact congrArg Subtype.val this

end CDCompact.ReeKleidman
