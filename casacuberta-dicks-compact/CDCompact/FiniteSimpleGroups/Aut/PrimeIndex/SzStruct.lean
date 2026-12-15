/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzFieldAut
import CDCompact.FiniteSimpleGroups.Suzuki.Overgroup

/-!
# `Sz(q)`: field automorphisms are outer; local structure for [OS02, Lemma 6.3]

`G = Sz(q)`, `q = 2^(2n+1)`, `n ≥ 1`.

* `szFa_eq_incl`: `szFa c` is the subfield inclusion `incl c` of `Shared/Suzuki/Subfield`;
  `T`, `B`, `N` are `szFa`-invariant; `szFa` is injective;
* `szFa_outer`: `szFa c = conj x` forces `c = 1` (`x` normalizes `S` and `T`, so `x ∈ T`, and `x`
  fixes `u(0,1)`, so `x = 1`); `eq_one_of_central`: `Z(Sz(q)) = 1`;
* `mem_N_cases`: `N = T ∪ T w`; `N(B) = B`;
* `le_B_of_solvable`: a solvable subgroup containing `1 ≠ s ∈ S` and `1 ≠ t ∈ T` lies in `B`
  (Suzuki's subgroup theorem `ToriData.subgroups`, TI, orders);
* `le_T_of_frobenius`, `mem_B_of_conj_mem`.
-/

open Subgroup (conjugateBy)
open TauCeti TauCeti.Suzuki
open CDCompact.Suzuki.Points (nz tor mem_nz)

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open CDCompact.Suzuki

variable {n : ℕ}

theorem szFa_eq_incl (c : Fq n ≃+* Fq n) (g : G n) :
    szFa c g = incl c.toRingHom (fun a => map_pow c.toRingHom _ _) g := Subtype.ext rfl

theorem szFa_h (c : Fq n ≃+* Fq n) (κ : (Fq n)ˣ) :
    szFa c (h n κ) = h n (Units.map c.toRingHom.toMonoidHom κ) := by
  rw [szFa_eq_incl, incl_h]

theorem szStable_T : SzStable (T n) := by
  intro c g hg
  obtain ⟨κ, rfl⟩ := mem_T.mp hg
  rw [szFa_h]; exact h_mem_T _

theorem szStable_B : SzStable (B n) := by
  intro c g hg
  obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hg
  rw [map_mul, szFa_h, szFa_u]
  exact mem_B.mpr ⟨_, _, _, rfl⟩

theorem szStable_N : SzStable (N n) := szStable_normalizer szStable_T

theorem szFa_injective : Function.Injective (szFa : (Fq n ≃+* Fq n) →* MulAut (G n)) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro c hc
  rw [MonoidHom.mem_ker] at hc
  rw [Subgroup.mem_bot]
  ext a
  have := congrArg (fun f : MulAut (G n) => f (u n a 0)) hc
  simp only [MulAut.one_apply, szFa_u, map_zero] at this
  exact (u_inj.mp this).1

/-- **Field automorphisms of `Sz(q)` are outer.** -/
theorem szFa_outer (hn : 1 ≤ n) {c : Fq n ≃+* Fq n} {x : G n}
    (hc : szFa c = MulAut.conj x) : c = 1 := by
  have hconj : ∀ y, x * y * x⁻¹ = szFa c y := fun y => by rw [hc]; rfl
  have hxS : x ∈ Subgroup.normalizer ((S n : Subgroup (G n)) : Set (G n)) := by
    rw [Subgroup.mem_normalizer_iff]; intro y; rw [hconj, szStable_S.iff]
  have hxT : x ∈ N n := by
    rw [Subgroup.mem_normalizer_iff]; intro y; rw [hconj, szStable_T.iff]
  rw [← B_eq_normalizer hn] at hxS
  have hx : x ∈ T n := by rw [← B_inf_N hn]; exact ⟨hxS, hxT⟩
  obtain ⟨κ, rfl⟩ := mem_T.mp hx
  have h1 := hconj (u n 0 1)
  rw [h_conj_u_zero, szFa_u, map_zero, map_one] at h1
  have h2 := (u_inj.mp h1).2
  have hθ : ((κ : Fq n)) ^ 2 ^ (n + 1) = (1 : Fq n) ^ 2 ^ (n + 1) := by
    rw [one_pow]
    have hne : ((κ : Fq n)) ^ 2 ^ (n + 1) ≠ 0 := pow_ne_zero _ κ.ne_zero
    field_simp at h2
    exact h2.symm
  have hκ : κ = 1 := Units.ext (theta_bijective.1 hθ)
  subst hκ
  have hx1 : h n 1 = 1 := h_eq_one_iff.mpr rfl
  rw [hx1, map_one] at hc
  exact szFa_injective (hc.trans (map_one _).symm)

/-- **`Z(Sz(q)) = 1`.** -/
theorem eq_one_of_central (hn : 1 ≤ n) {x : G n} (hx : ∀ y, x * y = y * x) : x = 1 := by
  by_contra h1
  haveI := isSimpleGroup hn
  have hZ : Subgroup.center (G n) = ⊤ := by
    rcases (inferInstance : (Subgroup.center (G n)).Normal).eq_bot_or_eq_top with h | h
    · exfalso; apply h1
      have : x ∈ Subgroup.center (G n) := Subgroup.mem_center_iff.mpr fun y => (hx y).symm
      rw [h, Subgroup.mem_bot] at this; exact this
    · exact h
  apply not_isSolvable hn
  exact Group.isSolvable_of_comm fun a b => by
    have := Subgroup.mem_center_iff.mp (hZ ▸ Subgroup.mem_top a : a ∈ Subgroup.center (G n)) b
    exact this.symm

/-! ### `N = T ∪ T w` -/

theorem mem_N_cases (hn : 1 ≤ n) {x : G n} (hx : x ∈ N n) : x ∈ T n ∨ x * w n ∈ T n := by
  rw [N, T_eq_tor hn, Points.mem_normalizer_tor_iff (torusData hn) (three_le_q hn)
    (sylowS'_ne hn).symm] at hx
  rw [T_eq_tor hn]
  rcases hx with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨mem_nz.mpr h1, mem_nz.mpr h2⟩
  · right
    have hw1 : w n • sylowS hn = sylowS' hn := rfl
    have hw2 := w_smul_sylowS' hn
    refine ⟨mem_nz.mpr ?_, mem_nz.mpr ?_⟩
    · rw [mul_smul, hw1, h2]
    · rw [mul_smul, hw2, h1]

theorem w_mem_N : w n ∈ N n := w_mem_normalizer_T

theorem N_comp (hn : 1 ≤ n) {x : G n} (hx : x ∈ N n) (c : Fq n ≃+* Fq n) :
    x * (szFa c x)⁻¹ ∈ T n := by
  rcases mem_N_cases hn hx with h | h
  · exact (T n).mul_mem h ((T n).inv_mem (szStable_T c x h))
  · obtain ⟨t, rfl⟩ : ∃ t, x = t * w n := ⟨x * w n, by rw [mul_assoc, w_mul_w, mul_one]⟩
    rw [mul_assoc, w_mul_w, mul_one] at h
    rw [map_mul, szFa_w, mul_inv_rev, w_inv, ← mul_assoc, mul_assoc t, w_mul_w, mul_one]
    exact (T n).mul_mem h ((T n).inv_mem (szStable_T c t h))

/-- An element of `N ∖ T` inverts `T`. -/
theorem inverts_of_mem_N {x : G n} (hn : 1 ≤ n) (hx : x ∈ N n) (hxT : x ∉ T n) {a : G n}
    (ha : a ∈ T n) : x * a * x⁻¹ = a⁻¹ := by
  rcases mem_N_cases hn hx with h | h
  · exact absurd h hxT
  · obtain ⟨t, rfl⟩ : ∃ t, x = t * w n := ⟨x * w n, by rw [mul_assoc, w_mul_w, mul_one]⟩
    rw [mul_assoc, w_mul_w, mul_one] at h
    have hw := w_inverts a ha
    calc t * w n * a * (t * w n)⁻¹ = t * (w n * a * (w n)⁻¹) * t⁻¹ := by group
      _ = t * a⁻¹ * t⁻¹ := by rw [hw]
      _ = a⁻¹ := by rw [T_comm t a⁻¹ h ((T n).inv_mem ha), mul_assoc, mul_inv_cancel, mul_one]

theorem normalizer_B (hn : 1 ≤ n) :
    Subgroup.normalizer ((B n : Subgroup (G n)) : Set (G n)) = B n := by
  rcases (B_isCoatom hn).le_iff.mp (Subgroup.le_normalizer (H := B n)) with h | h
  · exfalso
    have hw : w n ∈ Subgroup.normalizer ((B n : Subgroup (G n)) : Set (G n)) :=
      h ▸ Subgroup.mem_top _
    have := (Subgroup.mem_normalizer_iff.mp hw (u n 1 0)).mp (u_mem_B 1 0)
    rw [w_inv] at this
    have h2 := (weyl_mul_unipotent_mul_weyl_mem_borelSubgroup_iff n (a := 1) (b := 0)).mp
      (Subgroup.mem_subgroupOf.mp this)
    exact one_ne_zero h2.1
  · exact h

/-! ### TI and the conjugation lemma -/

theorem eq_of_mem_S_inf_nz (hn : 1 ≤ n) {s : G n} (hs : s ∈ S n) (hs1 : s ≠ 1)
    {P : Sylow 2 (G n)} (hP : s ∈ nz P) : P = sylowS hn := by
  by_contra hne
  have h := Points.inf_nz_eq_bot (torusData hn) (P := sylowS hn) hne
  have : s ∈ ((sylowS hn : Sylow 2 (G n)) : Subgroup (G n)) ⊓ nz P := ⟨hs, hP⟩
  rw [h, Subgroup.mem_bot] at this
  exact hs1 this

/-- `x s x⁻¹ ∈ B` for some `1 ≠ s ∈ S` forces `x ∈ B`. -/
theorem mem_B_of_conj_mem (hn : 1 ≤ n) {s x : G n} (hs : s ∈ S n) (hs1 : s ≠ 1)
    (hx : x * s * x⁻¹ ∈ B n) : x ∈ B n := by
  rw [B_eq_nz hn] at hx ⊢
  have h1 : s ∈ nz (x⁻¹ • sylowS hn) := by
    rw [← Points.cj_nz, Subgroup.mem_conjugateBy, inv_inv]; exact hx
  have h2 := eq_of_mem_S_inf_nz hn hs hs1 h1
  rw [mem_nz]
  have := congrArg (fun P => x • P) h2
  simp only [smul_inv_smul] at this
  exact this.symm

theorem le_B_of_le_conj (hn : 1 ≤ n) {H : Subgroup (G n)} {s : G n} (hsH : s ∈ H)
    (hsS : s ∈ S n) (hs1 : s ≠ 1) {g : G n} (hg : H ≤ conjugateBy g (B n)) : H ≤ B n := by
  have hsg := hg hsH
  rw [B_eq_nz hn, Points.cj_nz] at hsg
  have := eq_of_mem_S_inf_nz hn hsS hs1 hsg
  rw [B_eq_nz hn, Points.cj_nz, this] at hg
  rwa [B_eq_nz hn]

theorem orderOf_odd_of_mem_T {t : G n} (ht : t ∈ T n) : Odd (orderOf t) := by
  have := Subgroup.orderOf_dvd_natCard _ ht
  exact Odd.of_dvd_nat (card_T (n := n) ▸ odd_q_sub_one) this

theorem eq_one_of_mem_S_of_mem_T {s : G n} (hs : s ∈ S n) (hsT : s ∈ T n) : s = 1 := by
  have := S_inf_T (n := n)
  have h : s ∈ S n ⊓ T n := ⟨hs, hsT⟩
  rw [this, Subgroup.mem_bot] at h
  exact h

/-- A conjugate of `N` cannot contain both `s` and `t`. -/
theorem not_le_conj_N (hn : 1 ≤ n) {H : Subgroup (G n)} {s t : G n} (hsH : s ∈ H)
    (hsS : s ∈ S n) (hs1 : s ≠ 1) (htH : t ∈ H) (htT : t ∈ T n) (ht1 : t ≠ 1) {g : G n}
    (hg : H ≤ conjugateBy g (N n)) : False := by
  have hs' := Subgroup.mem_conjugateBy.mp (hg hsH)
  have ht' := Subgroup.mem_conjugateBy.mp (hg htH)
  -- `g⁻¹ t g ∈ T` (odd order)
  have htT' : g⁻¹ * t * g ∈ T n := by
    by_contra hnot
    have hsq : (g⁻¹ * t * g) * (g⁻¹ * t * g) = 1 := by
      rcases mem_N_cases hn ht' with h | h
      · exact absurd h hnot
      · obtain ⟨a, ha⟩ : ∃ a, a = g⁻¹ * t * g * w n := ⟨_, rfl⟩
        have hx : g⁻¹ * t * g = a * w n := by rw [ha, mul_assoc (g⁻¹ * t * g), w_mul_w, mul_one]
        rw [hx]
        have hw := w_inverts a (ha ▸ h)
        calc a * w n * (a * w n) = a * (w n * a * (w n)⁻¹) := by rw [w_inv]; group
          _ = 1 := by rw [hw, mul_inv_cancel]
    have hodd := orderOf_odd_of_mem_T htT
    have h2 : orderOf (g⁻¹ * t * g) ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact hsq)
    have heq : orderOf (g⁻¹ * t * g) = orderOf t := by
      have := MulEquiv.orderOf_eq (MulAut.conj g⁻¹) t
      rwa [MulAut.conj_apply, inv_inv] at this
    rw [heq] at h2
    have : orderOf t = 1 := by
      rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h | h
      · exact h
      · rw [h] at hodd; exact absurd hodd (by decide)
    exact ht1 (orderOf_eq_one_iff.mp this)
  -- `g⁻¹ s g ∉ T` (a `2`-element), so it inverts `g⁻¹ t g`
  have hsT' : g⁻¹ * s * g ∉ T n := by
    intro h
    have hodd := orderOf_odd_of_mem_T h
    have heq : orderOf (g⁻¹ * s * g) = orderOf s := by
      have := MulEquiv.orderOf_eq (MulAut.conj g⁻¹) s
      rwa [MulAut.conj_apply, inv_inv] at this
    rw [heq] at hodd
    obtain ⟨k, hk⟩ := isPGroup_unipotentSubgroupOf n ⟨s, hsS⟩
    have hk2 : s ^ 2 ^ k = 1 := by
      have := congrArg Subtype.val hk; simpa using this
    have hdvd := orderOf_dvd_of_pow_eq_one hk2
    have hcop : Nat.Coprime (orderOf s) (2 ^ k) := by
      apply Nat.Coprime.pow_right
      rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_two]
      exact fun h2 => (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr h2)
    exact hs1 (orderOf_eq_one_iff.mp (hcop.eq_one_of_dvd hdvd))
  have hinv := inverts_of_mem_N hn hs' hsT' htT'
  have hst : s * t * s⁻¹ = t⁻¹ := by
    have := congrArg (fun z => g * z * g⁻¹) hinv
    simpa [mul_assoc] using this
  have hcomm := commutator_mem_S (S_le_B hsS) (T_le_B htT)
  rw [hst] at hcomm
  have ht2 : t⁻¹ * t⁻¹ = 1 :=
    eq_one_of_mem_S_of_mem_T hcomm ((T n).mul_mem ((T n).inv_mem htT) ((T n).inv_mem htT))
  have hodd := orderOf_odd_of_mem_T htT
  have h2 : orderOf t ∣ 2 := by
    apply orderOf_dvd_of_pow_eq_one
    have : (t * t)⁻¹ = 1 := by rw [mul_inv_rev]; exact ht2
    rw [sq]; exact inv_eq_one.mp this
  have : orderOf t = 1 := by
    rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h | h
    · exact h
    · rw [h] at hodd; exact absurd hodd (by decide)
  exact ht1 (orderOf_eq_one_iff.mp this)

theorem coprime_q_sub_one_q_sq_add_one (n : ℕ) :
    Nat.Coprime (2 ^ (2 * n + 1) - 1) ((2 ^ (2 * n + 1)) ^ 2 + 1) := by
  set q := 2 ^ (2 * n + 1)
  have hq : 1 ≤ q := Nat.one_le_two_pow
  have hodd : Odd (q - 1) := odd_q_sub_one
  have e : q ^ 2 + 1 = (q - 1) * (q + 1) + 2 := by
    obtain ⟨m, hm⟩ : ∃ m, q = m + 1 := ⟨q - 1, by omega⟩
    rw [hm]; simp; ring
  rw [e, Nat.coprime_mul_left_add_right]
  rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_two]
  exact fun h2 => (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr h2)

end CDCompact.AutPrimeIndex

end
