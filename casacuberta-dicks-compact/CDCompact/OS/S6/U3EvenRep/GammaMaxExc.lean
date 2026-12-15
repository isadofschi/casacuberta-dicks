/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaMaxExc
import CDCompact.OS.S6.U3EvenRep.GammaMaxSix

/-!
# `gamma_max`, part 3: arithmetic of the `M4`-vertices and the exceptional `M₄`

Let `x` have odd prime order `r` and lie in an automorphic image `V` of `M4 j`
(`q = q₀^b`, `q₀ = 2^j`, `b = k/j`). If `r ∤ q₀² − 1` (so `V` is not linked to `M2` by (C4)),
then `r ≠ 3`, `r ∣ q₀³ + 1`, and (`gm_m4_arith`):
* `b ≠ 3`: `r ∣ q² − q + 1` (`q ≡ q₀^{±1}` mod `r`, a primitive 6th root of unity);
* `b = 3`: `r ∣ q + 1` and `j ≥ 2` — the **exceptional** `M₄`.

**Exceptional case** (`gm_exc`, `r ∤ q² − q + 1`): by (Z′) in `U ≅ U₃(q₀)` (L3 with
`gcd(r, 6q₀(q₀²−1)) = 1`) some `y ∈ V` of order `3` normalizes `⟨x⟩`. By Sylow
(`r ∤ [G : T₃] = q³(q − 1)(q² − q + 1)`) `x ∈ T₃^g`, so `T₃^g ≤ C_G(x) ≤ N_G(⟨x⟩) ≤ W` for a
coatom `W`. Then `W` is even, contains `x` and `y`, is not a conjugate of `M5` (`r ∤ |M5|`), and is
not an exceptional `M₄` (`|T₃|_r = |q+1|_r² > |q+1|_r = |M₄|_r`), so `W ∼ M2` in
`Δ(MAX_{[2r]})/G`; and `V ∼ M2 ∼ W` in `Δ(MAX_{[6]})/G`, giving the edge `V — W` via `y`.

Split off `FiniteSimpleGroups/U3/EvenRep/GammaMaxExc.lean`, which keeps the group-theoretic lemmas
(no reference to [OS02] notions); this file has the steps that mention the graphs `Γ_x`, the
linking relations or the conditions of [OS02, Prop. 5.11].
-/

open Subgroup (card_conjugateBy conjugateBy mem_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep PSL2
open scoped MatrixGroups

set_option linter.unusedSectionVars false

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G] {k : ℕ}

/-- **The exceptional `M₄`**. -/
theorem gm_exc (S : U3EvenStd G k) {x : G} {r : ℕ} (hr : r.Prime)
    (hr2 : r ≠ 2) (hxr : orderOf x = r) (hB : ¬ r ∣ (2 ^ k) ^ 2 - 2 ^ k + 1)
    {V : Subgroup G} (hV : IsCoatom V) (hxV : x ∈ V) {j : ℕ} (hj : IsU3SubIndex k j)
    (σ : G ≃* G) (hσ : V.map σ.toMonoidHom = S.M4 j) (hrj : ¬ r ∣ (2 ^ j) ^ 2 - 1) :
    ∃ W : Subgroup G, IsCoatom W ∧ Even (Nat.card W) ∧ x ∈ W ∧ GmLink (2 * r) W S.M2 ∧
      ∃ y ∈ V ⊓ W, orderOf y = 3 ∧ GmLink 6 V W := by
  have := std_finite S
  have := Fact.mk hr
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hrV : r ∣ Nat.card V := hxr ▸ Subgroup.orderOf_dvd_natCard V hxV
  have hrM : r ∣ Nat.card (S.M4 j) := by rw [← hσ, Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact hrV
  obtain ⟨hr3, hr8, hb3, hbn3⟩ := gm_m4_arith S hr hr2 hj hrM hrj
  have hb : k / j = 3 := by by_contra hb; exact hB (hbn3 hb)
  obtain ⟨hq1, hj2⟩ := hb3 hb
  have hj0 : 0 < j := by omega
  -- (Z′): `y ∈ V` of order `3` normalizing `⟨x⟩`
  have hx1 : orderOf x ≠ 1 := by rw [hxr]; exact hr.one_lt.ne'
  have hZb : Subgroup.zpowers x ≠ ⊥ := gm_zpowers_ne_bot hx1
  have hZt : Subgroup.zpowers x ≠ ⊤ := gm_ne_top_of_le (Subgroup.zpowers_le.mpr hxV) hV.1
  have hcop : Nat.Coprime (Nat.card (Subgroup.zpowers x)) (l3n j) := by
    rw [Nat.card_zpowers, hxr, Nat.Prime.coprime_iff_not_dvd hr]
    intro h
    rw [l3n] at h
    rcases (Nat.Prime.dvd_mul hr).mp h with h | h
    · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
      · have : r ∣ 2 * 3 := h
        rcases (Nat.Prime.dvd_mul hr).mp this with h | h
        · exact hr2 ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp h)
        · exact hr3 (gm_prime_ne_three_of_dvd_three hr h)
      · exact hr2 (rb_prime_dvd_two_pow hr h)
    · exact hrj h
  have hLR := gm_lr_aut S hj hj2 σ hσ (Subgroup.zpowers_le.mpr hxV) hZb hcop
  obtain ⟨y0, hy0⟩ := exists_prime_orderOf_dvd_card' (G := ↥(V ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set G))) 3 hLR.1
  have hy3 : orderOf (y0 : G) = 3 := by rw [Subgroup.orderOf_coe]; exact hy0
  have hyV : (y0 : G) ∈ V := y0.2.1
  have hyN : (y0 : G) ∈ Subgroup.normalizer (Subgroup.zpowers x : Set G) := y0.2.2
  -- Sylow: `x ∈ T₃^g`
  have hidx : ¬ r ∣ (T3 S).index := by
    rw [gm_index_T3 S]
    intro h
    rcases (Nat.Prime.dvd_mul hr).mp h with h | h
    · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
      · rw [← pow_mul] at h
        exact hr2 (rb_prime_dvd_two_pow hr h)
      · have h2 : r ∣ (2 ^ k + 1) - (2 ^ k - 1) := Nat.dvd_sub hq1 h
        have : (2 ^ k + 1) - (2 ^ k - 1) = 2 := by have := std_four_le S; omega
        rw [this] at h2
        exact hr2 ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp h2)
    · exact hB h
  have hPx : IsPGroup r (Subgroup.zpowers x) :=
    IsPGroup.zpowers_of_pow_eq_one x (by rw [← hxr, pow_orderOf_eq_one])
  obtain ⟨g, hg⟩ := u3_exists_conj_of_not_dvd_index (M := T3 S) hidx hPx
  have hxT : x ∈ conjugateBy g (T3 S) := hg (Subgroup.mem_zpowers x)
  have hTN : conjugateBy g (T3 S) ≤ Subgroup.normalizer (Subgroup.zpowers x : Set G) := by
    intro t ht
    apply Subgroup.mem_normalizer_zpowers_of_commute
    have ht' := mem_conjugateBy.mp ht
    have hx' := mem_conjugateBy.mp hxT
    have e := T3_comm S _ ht' _ hx'
    calc t * x = g * ((g⁻¹ * t * g) * (g⁻¹ * x * g)) * g⁻¹ := by group
      _ = g * ((g⁻¹ * x * g) * (g⁻¹ * t * g)) * g⁻¹ := by rw [e]
      _ = x * t := by group
  -- the coatom `W ⊇ N(⟨x⟩)`
  obtain ⟨W, hW, hNW⟩ := (eq_top_or_exists_le_coatom (Subgroup.normalizer (Subgroup.zpowers x : Set G))).resolve_left
    (gm_nrm_ne_top S hZb hZt)
  have hxW : x ∈ W := hNW (Subgroup.le_normalizer (Subgroup.mem_zpowers x))
  have hyW : (y0 : G) ∈ W := hNW hyN
  have hTW : conjugateBy g (T3 S) ≤ W := hTN.trans hNW
  have hrW : r ∣ Nat.card W := hxr ▸ Subgroup.orderOf_dvd_natCard W hxW
  have hW5 : ¬ ∃ h, W = conjugateBy h S.M5 := by
    rintro ⟨h, rfl⟩
    rw [card_conjugateBy, card_M5_eq S] at hrW
    have h1 : r ∣ Nat.card S.M5C := ((Nat.Prime.dvd_mul hr).mp hrW).resolve_left
      (fun h => hr3 (gm_prime_ne_three_of_dvd_three hr h))
    apply hB
    rw [← S.card_M5C]
    exact dvd_mul_of_dvd_left h1 _
  have hWe : Even (Nat.card W) := gm_even_of_coatom S hW hW5
  -- `W` is not an exceptional `M₄`
  have hW4 : ∀ j', IsU3SubIndex k j' → ∀ σ' : G ≃* G, W.map σ'.toMonoidHom = S.M4 j' →
      r ∣ (2 ^ j') ^ 2 - 1 := by
    intro j' hj' σ' hσ'
    by_contra hrj'
    have hrM' : r ∣ Nat.card (S.M4 j') := by rw [← hσ', Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact hrW
    obtain ⟨-, -, -, hbn3'⟩ := gm_m4_arith S hr hr2 hj' hrM' hrj'
    have hb' : k / j' = 3 := by by_contra hb'; exact hB (hbn3' hb')
    have hq3 : (2 ^ j') ^ 3 = 2 ^ k := by
      rw [← pow_mul, ← hb', u3_subIndex_mul hj']
    -- `|T₃| ∣ |M4 j'|`
    have hTM : Nat.card (T3 S) ∣ Nat.card (S.M4 j') := by
      rw [← hσ', Subgroup.card_map_of_injective (MulEquiv.injective _), ← card_conjugateBy g (T3 S)]
      exact Subgroup.card_dvd_of_le hTW
    obtain ⟨e, m, hm, hqe⟩ := Nat.exists_eq_pow_mul_and_not_dvd (n := 2 ^ k + 1) (by positivity)
      r hr.one_lt.ne'
    have he : 1 ≤ e := by
      by_contra he
      have : e = 0 := by omega
      rw [this, pow_zero, one_mul] at hqe
      exact hm (hqe ▸ hq1)
    have hcop3 : ∀ n, n ∣ 3 → Nat.Coprime (r ^ (2 * e)) n := fun n hn =>
      Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hr).mpr
        (fun h => hr3 (gm_prime_ne_three_of_dvd_three hr (h.trans hn))))
    -- `r^{2e} ∣ |T₃|`
    have h1 : r ^ (2 * e) ∣ Nat.card (T3 S) := by
      have h := card_T3 S
      have : r ^ (2 * e) ∣ Nat.card (T3 S) * u3d (2 ^ k) := by
        rw [h, hqe, mul_pow, ← pow_mul, mul_comm e 2]
        exact dvd_mul_right _ _
      exact (hcop3 _ (u3_d_dvd_three _)).dvd_of_dvd_mul_right this
    -- `r^{2e} ∣ |M4 j'| u3d = q₀³ (q₀² − 1)(q + 1) c`
    have h2 : r ^ (2 * e) ∣ (2 ^ j') ^ 3 * ((2 ^ j') ^ 2 - 1) * ((2 ^ j') ^ 3 + 1) *
        Nat.gcd (k / j') (u3d (2 ^ k)) := by
      rw [← S.card_M4 j' hj']
      exact (h1.trans hTM).trans (dvd_mul_right _ _)
    have h3 : r ^ (2 * e) ∣ (2 ^ j') ^ 3 + 1 := by
      have hc1 : Nat.Coprime (r ^ (2 * e)) (Nat.gcd (k / j') (u3d (2 ^ k))) :=
        hcop3 _ ((Nat.gcd_dvd_right _ _).trans (u3_d_dvd_three _))
      have hc2 : Nat.Coprime (r ^ (2 * e)) ((2 ^ j') ^ 3) :=
        Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hr).mpr
          (fun h => hr2 (rb_prime_dvd_two_pow hr (by rw [← pow_mul] at h; exact h))))
      have hc3 : Nat.Coprime (r ^ (2 * e)) ((2 ^ j') ^ 2 - 1) :=
        Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hr).mpr hrj')
      have := hc1.dvd_of_dvd_mul_right h2
      rw [mul_assoc] at this
      have := hc2.dvd_of_dvd_mul_left this
      exact hc3.dvd_of_dvd_mul_left this
    rw [hq3, hqe, show 2 * e = e + e by ring, pow_add] at h3
    have h4 : r ^ e ∣ m := Nat.dvd_of_mul_dvd_mul_left (pow_pos hr.pos e) h3
    exact hm ((dvd_pow_self r (by omega)).trans h4)
  refine ⟨W, hW, hWe, hxW, gm_link_main S hr hr2 hW hrW hW5 hW4, y0, ⟨hyV, hyW⟩, hy3, ?_⟩
  have hl1 : GmLink (2 * 3) V S.M2 :=
    gm_link_M4 S Nat.prime_three (by norm_num) hj hV σ hσ (gm_three_dvd_sq_sub j)
  have hl2 : GmLink (2 * 3) W S.M2 :=
    gm_link_main S Nat.prime_three (by norm_num) hW (hy3 ▸ Subgroup.orderOf_dvd_natCard W hyW)
      hW5 (fun j' _ _ _ => gm_three_dvd_sq_sub j')
  exact gm_link_trans hl1 (gm_link_symm hl2)

end CDCompact.U3EvenRep
