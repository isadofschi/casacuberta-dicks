/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Recursion
import CDCompact.Shared.NumberTheory.Zsigmondy

/-!
# `U3EvenRep.zsig`

`p` is a Zsigmondy prime of `2^{6k} − 1` (`ord_p 2 = 6k`, so `ord_p q = 6`): `p ∣ q² − q + 1`,
`p ∤ 6q(q² − 1)`, `p ∤ |M4 j|` (`ord_p 2^j = 6k/j > 6`). `P = ⟨x⟩ ≤ M5C` of order `p` (Cauchy),
`T5 = {x ∈ M5C | x^m = 1}` with `m` the `p′`-part of `|M5C|`.
* (i) a coatom over `P` is a conjugate `M5^g`; then `M5^g = N(P) = M5`;
* (ii) Cauchy in `H`, `P` is the unique subgroup of order `p` of the cyclic `M5C`;
* (iii) L3 (iii″), with `N(H) = M5`;
* (iv) `T5` is the `p′`-part;
* (v) `y = w c^i` (`i ∈ {1, 2}`) acts on `M5C` by `z ↦ z^e`, `e = q^{2i}`, `p ∤ e − 1`; if
  `xyx⁻¹ ∈ T5 ⟨y⟩` (`y` normalizes `T5`), write `xyx⁻¹ = t y^a`; then `y^{a−1} ∈ M5C` is fixed
  by `z ↦ z^e`, so it lies in `T5`, hence `[x, y] = x (x⁻¹)^e ∈ T5`, so `x^m = (x^m)^e`,
  `p ∣ e − 1`: contradiction.
-/

open Subgroup (card_conjugateBy conjugateBy mem_conjugateBy mem_normalizer_of_conjugateBy_eq)
open TauCeti CDCompact.RankOne CDCompact.ReeRep

namespace CDCompact.U3EvenRep

/-- `q⁶ − 1 = (q³ − 1)(q + 1)(q² − q + 1)`. -/
lemma rb_six_id {q : ℕ} (hq : 1 ≤ q) :
    q ^ 6 - 1 = (q ^ 3 - 1) * (q + 1) * (q ^ 2 - q + 1) := by
  have h : q ≤ q ^ 2 := Nat.le_self_pow two_ne_zero q
  have h3 : 1 ≤ q ^ 3 := Nat.one_le_pow _ _ hq
  have h6 : 1 ≤ q ^ 6 := Nat.one_le_pow _ _ hq
  zify [h, h3, h6]; ring

/-- A Zsigmondy prime of `2^{6k} − 1`. -/
lemma rb_zsig_prime {k : ℕ} (hk : 2 ≤ k) :
    ∃ p, p.Prime ∧ p ∣ 2 ^ (6 * k) - 1 ∧ ∀ m, 0 < m → m < 6 * k → ¬ p ∣ 2 ^ m - 1 :=
  Nat.exists_prime_dvd_pow_sub_one_primitive (le_refl 2) (by omega)
    (by intro h; injection h with _ h; omega)

variable {G : Type} [Group G] {k : ℕ}

section Prime

variable {p : ℕ} (hp : p.Prime) (hprim : ∀ m, 0 < m → m < 6 * k → ¬ p ∣ 2 ^ m - 1)
include hp hprim

lemma rb_p_ne_two (hk : 2 ≤ k) (hpd : p ∣ 2 ^ (6 * k) - 1) : p ≠ 2 := by
  rintro rfl
  have h1 : 2 ^ (6 * k) % 2 = 0 := Nat.two_pow_mod_two_eq_zero.mpr (by omega)
  have h2 := Nat.one_le_two_pow (n := 6 * k)
  omega

omit hp in
lemma rb_p_not_dvd_three (hk : 2 ≤ k) : ¬ p ∣ 3 := by
  have := hprim 2 (by norm_num) (by omega)
  norm_num at this
  exact this

omit hp in
lemma rb_p_not_dvd_succ (hk : 2 ≤ k) : ¬ p ∣ 2 ^ k + 1 := by
  intro h
  have h2 := h.trans (rb_succ_dvd_sq_sub_one (rb_one_le_two_pow k))
  rw [← pow_mul] at h2
  exact hprim (k * 2) (by omega) (by omega) h2

lemma rb_p_not_dvd_l3n (hk : 2 ≤ k) (hp2 : p ≠ 2) : ¬ p ∣ l3n k := by
  intro h
  unfold l3n at h
  rcases (Nat.Prime.dvd_mul hp).mp h with h | h
  · rcases (Nat.Prime.dvd_mul hp).mp h with h | h
    · rcases (Nat.Prime.dvd_mul hp).mp (show p ∣ 2 * 3 by simpa using h) with h | h
      · exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h)
      · exact rb_p_not_dvd_three hprim hk h
    · exact hp2 (rb_prime_dvd_two_pow hp h)
  · rw [← pow_mul] at h
    exact hprim (k * 2) (by omega) (by omega) h

lemma rb_p_dvd_M5C (S : U3EvenStd G k) (hpd : p ∣ 2 ^ (6 * k) - 1) : p ∣ Nat.card S.M5C := by
  have hk := S.two_le
  have h6 : 2 ^ (6 * k) - 1 = ((2 ^ k) ^ 3 - 1) * (2 ^ k + 1) * ((2 ^ k) ^ 2 - 2 ^ k + 1) := by
    rw [show 2 ^ (6 * k) = (2 ^ k) ^ 6 by rw [← pow_mul, mul_comm]]
    exact rb_six_id (rb_one_le_two_pow k)
  rw [h6] at hpd
  rcases (Nat.Prime.dvd_mul hp).mp hpd with h | hB
  · rcases (Nat.Prime.dvd_mul hp).mp h with h | h
    · rw [← pow_mul] at h
      exact absurd h (hprim (k * 3) (by omega) (by omega))
    · exact absurd h (rb_p_not_dvd_succ hprim hk)
  · rw [← S.card_M5C] at hB
    rcases (Nat.Prime.dvd_mul hp).mp hB with h | h
    · exact h
    · exact absurd (h.trans (u3_d_dvd_three _)) (rb_p_not_dvd_three hprim hk)

lemma rb_p_not_dvd_M4 (S : U3EvenStd G k) (hp2 : p ≠ 2) {j : ℕ} (hj : IsU3SubIndex k j) :
    ¬ p ∣ Nat.card (S.M4 j) := by
  intro h
  have hk := S.two_le
  have hk0 := rb_k_pos S
  have hj0 := u3_subIndex_pos hk0.ne' hj
  have hjk := u3_subIndex_lt hk0.ne' hj
  have h' : p ∣ Nat.card (S.M4 j) * u3d (2 ^ j) := Dvd.dvd.mul_right h _
  rw [S.card_M4 j hj] at h'
  rcases (Nat.Prime.dvd_mul hp).mp h' with h1 | h1
  · rcases (Nat.Prime.dvd_mul hp).mp h1 with h2 | h2
    · rcases (Nat.Prime.dvd_mul hp).mp h2 with h3 | h3
      · rw [← pow_mul] at h3
        exact hp2 (rb_prime_dvd_two_pow hp h3)
      · rw [← pow_mul] at h3
        exact hprim (j * 2) (by omega) (by omega) h3
    · have hd : (2 ^ j) ^ 3 + 1 ∣ 2 ^ (j * 3 * 2) - 1 := by
        rw [pow_mul, pow_mul, rb_sq_sub_one (Nat.one_le_pow _ _ (by positivity))]
        exact dvd_mul_right _ _
      exact hprim (j * 3 * 2) (by omega) (by omega) (h2.trans hd)
  · exact rb_p_not_dvd_three hprim hk
      ((h1.trans (Nat.gcd_dvd_right _ _)).trans (u3_d_dvd_three _))

end Prime

/-- `T = {x ∈ C | x^m = 1}` is a subgroup when `C` is cyclic. -/
lemma rb_exists_T {C : Subgroup G} (hC : IsCyclic C) (m : ℕ) :
    ∃ T : Subgroup G, ∀ x, x ∈ T ↔ x ∈ C ∧ x ^ m = 1 :=
  ⟨{ carrier := {x | x ∈ C ∧ x ^ m = 1}
     mul_mem' := fun {a b} ha hb => ⟨C.mul_mem ha.1 hb.1, by
        have hab : Commute a b := Subgroup.mul_comm_of_isCyclic hC ha.1 hb.1
        rw [hab.mul_pow m, ha.2, hb.2, one_mul]⟩
     one_mem' := ⟨C.one_mem, one_pow m⟩
     inv_mem' := fun {a} ha => ⟨C.inv_mem ha.1, by rw [inv_pow, ha.2, inv_one]⟩ },
    fun _ => Iff.rfl⟩

/-- `c^n z c^{−n} = z^{(q²)^n}` on `M5C`. -/
lemma rb_conj_pow_act {c : G} {C : Subgroup G} {N : ℕ}
    (hcact : ∀ x ∈ C, c * x * c⁻¹ = x ^ N) (n : ℕ) :
    ∀ z ∈ C, c ^ n * z * (c ^ n)⁻¹ = z ^ (N ^ n) := by
  induction n with
  | zero => intro z _; simp
  | succ n ih =>
    intro z hz
    calc c ^ (n + 1) * z * (c ^ (n + 1))⁻¹ = c ^ n * (c * z * c⁻¹) * (c ^ n)⁻¹ := by
          rw [pow_succ]; group
      _ = c ^ n * z ^ N * (c ^ n)⁻¹ := by rw [hcact z hz]
      _ = (c ^ n * z * (c ^ n)⁻¹) ^ N := by rw [conj_pow]
      _ = (z ^ (N ^ n)) ^ N := by rw [ih z hz]
      _ = z ^ (N ^ (n + 1)) := by rw [← pow_mul, pow_succ]

/-- An element fixed by `z ↦ z^e` has order dividing `e − 1`. -/
lemma rb_fix_not_dvd {p e : ℕ} (he0 : e ≠ 0) (he : ¬ p ∣ e - 1) {z : G} (hz : z ^ e = z) :
    ¬ p ∣ orderOf z := by
  intro h
  apply he
  refine h.trans (orderOf_dvd_of_pow_eq_one ?_)
  have := pow_sub_one_mul he0 z
  rw [hz] at this
  exact mul_eq_right.mp this

/-- **`U3EvenRep.zsig`** (recursion L3, for (iii)). -/
theorem zsig_of (S : U3EvenStd G k) :
    ∃ (p : ℕ) (P T5 : Subgroup G), p.Prime ∧ Nat.card P = p ∧ P ≤ S.M5C ∧
      (∀ K : Subgroup G, K ≠ ⊤ → P ≤ K → K ≤ S.M5) ∧
      (∀ H : Subgroup G, H ≤ S.M5 → p ∣ Nat.card H → P ≤ H) ∧
      (∀ H : Subgroup G, H ≤ S.M5C → H ≠ ⊥ → ¬ p ∣ Nat.card H →
        ∀ K : Subgroup G, K ≠ ⊤ → H < K → H < K ⊓ S.M5) ∧
      T5 ≤ S.M5C ∧ (∀ x ∈ S.M5C, ¬ p ∣ orderOf x → x ∈ T5) ∧
      (∀ y ∈ S.M5, y ∉ S.M5C → ∃ z ∈ S.M5C, z * y * z⁻¹ ∉ T5 ⊔ Subgroup.zpowers y) := by
  have := std_finite S
  have hk := S.two_le
  obtain ⟨p, hp, hpd, hprim⟩ := rb_zsig_prime hk
  have : Fact p.Prime := ⟨hp⟩
  have hp2 := rb_p_ne_two hp hprim hk hpd
  have hp3 : ¬ 3 ∣ p := fun h =>
    rb_p_not_dvd_three hprim hk ((Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp h ▸ dvd_rfl)
  have hpl := rb_p_not_dvd_l3n hp hprim hk hp2
  have hpC := rb_p_dvd_M5C hp hprim S hpd
  obtain ⟨x0, hx0⟩ := exists_prime_orderOf_dvd_card' p hpC
  have hxC : (x0 : G) ∈ S.M5C := x0.2
  have hxo : orderOf (x0 : G) = p := by rw [Subgroup.orderOf_coe]; exact hx0
  have hPC : Subgroup.zpowers (x0 : G) ≤ S.M5C := (Subgroup.zpowers_le).mpr hxC
  have hPcard : Nat.card (Subgroup.zpowers (x0 : G)) = p := by rw [Nat.card_zpowers, hxo]
  have hPbot : Subgroup.zpowers (x0 : G) ≠ ⊥ := by
    intro h; rw [h, Subgroup.card_bot] at hPcard; exact hp.one_lt.ne hPcard
  have hNP := S.M5_normalizer _ hPC hPbot
  -- `T5`
  obtain ⟨T5, hT5⟩ := rb_exists_T S.M5C_cyclic (ordCompl[p] (Nat.card S.M5C))
  have hT5C : T5 ≤ S.M5C := fun x hx => ((hT5 x).mp hx).1
  have hT5mem : ∀ x ∈ S.M5C, ¬ p ∣ orderOf x → x ∈ T5 := by
    intro z hz hpz
    refine (hT5 z).mpr ⟨hz, orderOf_dvd_iff_pow_eq_one.mp ?_⟩
    have h1 : orderOf z ∣ ordProj[p] (Nat.card S.M5C) * ordCompl[p] (Nat.card S.M5C) := by
      rw [Nat.ordProj_mul_ordCompl_eq_self]; exact Subgroup.orderOf_dvd_natCard S.M5C hz
    have hcop : Nat.Coprime (orderOf z) (ordProj[p] (Nat.card S.M5C)) :=
      Nat.Coprime.pow_right _ (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr hpz))
    exact hcop.dvd_of_dvd_mul_left h1
  refine ⟨p, Subgroup.zpowers (x0 : G), T5, hp, hPcard, hPC, ?_, ?_, ?_, hT5C, hT5mem, ?_⟩
  · -- (i)
    intro K hK hPK
    obtain ⟨C, hC, hKC⟩ := (eq_top_or_exists_le_coatom K).resolve_left hK
    have hpCd : p ∣ Nat.card C := hPcard ▸ Subgroup.card_dvd_of_le (hPK.trans hKC)
    rcases S.max_cover C hC with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨j, hj, σ, hσ⟩
    · rw [card_conjugateBy] at hpCd
      exact absurd (hp.dvd_of_dvd_pow (hpCd.trans (rb_card_M1_dvd S))) hpl
    · rw [card_conjugateBy] at hpCd
      exact absurd (hp.dvd_of_dvd_pow (hpCd.trans (rb_card_M2_dvd S))) hpl
    · rw [card_conjugateBy] at hpCd
      exact absurd (hp.dvd_of_dvd_pow (hpCd.trans (rb_card_M3_dvd S))) hpl
    · obtain ⟨P1, hP1⟩ := mapE_surj (e := MulAut.conj g) (Subgroup.zpowers (x0 : G))
      have hP1M : P1 ≤ S.M5 := by
        have : mapE (MulAut.conj g) P1 ≤ mapE (MulAut.conj g) S.M5 := by
          rw [hP1]; exact hPK.trans hKC
        exact mapE_le_mapE.mp this
      have hP1c : Nat.card P1 = p := by rw [← card_mapE (e := MulAut.conj g), hP1, hPcard]
      have hP1C : P1 ≤ S.M5C :=
        rb_le_of_index_three S.M5C_le S.M5C_normal (card_M5_eq S) hP1M (by rw [hP1c]; exact hp3)
      have hP1b : P1 ≠ ⊥ := by
        rintro rfl; rw [mapE_bot] at hP1; exact hPbot hP1.symm
      have hN1 := S.M5_normalizer P1 hP1C hP1b
      have he : conjugateBy g S.M5 = S.M5 :=
        calc conjugateBy g S.M5 = mapE (MulAut.conj g) (Subgroup.normalizer (P1 : Set G)) := by rw [hN1]
          _ = Subgroup.normalizer (mapE (MulAut.conj g) P1 : Set G) := (nrm_mapE P1).symm
          _ = S.M5 := by rw [hP1, hNP]
      rw [he] at hKC
      exact hKC
    · have : p ∣ Nat.card (S.M4 j) := by
        rw [← hσ, show C.map σ.toMonoidHom = mapE σ C from rfl, card_mapE]; exact hpCd
      exact absurd this (rb_p_not_dvd_M4 hp hprim S hp2 hj)
  · -- (ii)
    intro H hH hpH
    obtain ⟨y0, hy0⟩ := exists_prime_orderOf_dvd_card' p hpH
    have hyo : orderOf (y0 : G) = p := by rw [Subgroup.orderOf_coe]; exact hy0
    have hZH : Subgroup.zpowers (y0 : G) ≤ H := (Subgroup.zpowers_le).mpr y0.2
    have hZC : Subgroup.zpowers (y0 : G) ≤ S.M5C :=
      rb_le_of_index_three S.M5C_le S.M5C_normal (card_M5_eq S) (hZH.trans hH)
        (by rw [Nat.card_zpowers, hyo]; exact hp3)
    rw [rb_eq_of_cyclic S.M5C_cyclic hPC hZC (by rw [hPcard, Nat.card_zpowers, hyo])]
    exact hZH
  · -- (iii)
    intro H hHC hH _ K _ hHK
    have hc := (rb_coprime_M5C S).coprime_dvd_left (Subgroup.card_dvd_of_le hHC)
    have := ((l3_all k S) H hH hc).2 K hHK
    rwa [S.M5_normalizer H hHC hH] at this
  · -- (v)
    intro y hy hyC
    set x : G := (x0 : G) with hx
    refine ⟨x, hxC, fun hmem => ?_⟩
    obtain ⟨c, hc5, hc3, hcact⟩ := S.M5_action
    have hcC : c ∉ S.M5C := fun h =>
      rb_not_three_dvd (rb_coprime_M5C S) (hc3 ▸ Subgroup.orderOf_dvd_natCard _ h)
    obtain ⟨w, hw, i, hyeq⟩ := M5_gen S c hc5 hcC y hy
    have hci : c ^ i = c ^ (i % 3) := by rw [← pow_mod_orderOf, hc3]
    have hi' : i % 3 = 1 ∨ i % 3 = 2 := by
      have : i % 3 < 3 := Nat.mod_lt _ (by norm_num)
      rcases (by omega : i % 3 = 0 ∨ i % 3 = 1 ∨ i % 3 = 2) with h | h | h
      · exfalso; apply hyC; rw [hyeq, hci, h, pow_zero, mul_one]; exact hw
      · exact Or.inl h
      · exact Or.inr h
    -- the action of `y` on `M5C`
    have hact : ∀ z ∈ S.M5C, y * z * y⁻¹ = z ^ (((2 ^ k) ^ 2) ^ (i % 3)) := by
      intro z hz
      have h1 := rb_conj_pow_act hcact (i % 3) z hz
      have hcomm := Subgroup.mul_comm_of_isCyclic S.M5C_cyclic hw (S.M5C.pow_mem hz (((2 ^ k) ^ 2) ^ (i % 3)))
      rw [hyeq, hci]
      calc w * c ^ (i % 3) * z * (w * c ^ (i % 3))⁻¹
          = w * (c ^ (i % 3) * z * (c ^ (i % 3))⁻¹) * w⁻¹ := by group
        _ = w * z ^ (((2 ^ k) ^ 2) ^ (i % 3)) * w⁻¹ := by rw [h1]
        _ = z ^ (((2 ^ k) ^ 2) ^ (i % 3)) := by rw [hcomm, mul_inv_cancel_right]
    set e := ((2 ^ k) ^ 2) ^ (i % 3) with he_def
    have he0 : e ≠ 0 := by positivity
    have he : ¬ p ∣ e - 1 := by
      have : e = 2 ^ (k * 2 * (i % 3)) := by rw [he_def, ← pow_mul, ← pow_mul, mul_assoc]
      rw [this]
      rcases hi' with h | h <;> rw [h] <;> exact hprim _ (by omega) (by omega)
    -- `y` normalizes `T5`
    have hyT : y ∈ Subgroup.normalizer (T5 : Set G) := by
      have hle : conjugateBy y T5 ≤ T5 := by
        intro z hz
        rw [mem_conjugateBy] at hz
        have hz' := (hT5 _).mp hz
        have e1 : z = y * (y⁻¹ * z * y) * y⁻¹ := by group
        rw [e1, hact _ hz'.1]
        exact (hT5 _).mpr ⟨S.M5C.pow_mem hz'.1 e,
          by rw [← pow_mul, mul_comm, pow_mul, hz'.2, one_pow]⟩
      exact mem_normalizer_of_conjugateBy_eq (Subgroup.eq_of_le_of_card_ge hle (by rw [card_conjugateBy]))
    have hset := Subgroup.coe_mul_of_right_le_normalizer_left T5 (Subgroup.zpowers y)
      ((Subgroup.zpowers_le).mpr hyT)
    have hmem' : x * y * x⁻¹ ∈ ((T5 ⊔ Subgroup.zpowers y : Subgroup G) : Set G) := hmem
    rw [hset] at hmem'
    obtain ⟨t, ht, s, hs, hts⟩ := hmem'
    obtain ⟨a, rfl⟩ := Subgroup.mem_zpowers_iff.mp hs
    -- the commutator `[x, y] = x (x⁻¹)^e ∈ M5C`
    have hcomm_eq : x * y * x⁻¹ * y⁻¹ = x * x⁻¹ ^ e := by
      rw [← hact _ (S.M5C.inv_mem hxC)]; group
    have hcommC : x * y * x⁻¹ * y⁻¹ ∈ S.M5C := by
      rw [hcomm_eq]; exact S.M5C.mul_mem hxC (S.M5C.pow_mem (S.M5C.inv_mem hxC) e)
    have hu : t⁻¹ * (x * y * x⁻¹ * y⁻¹) = y ^ a * y⁻¹ := by
      rw [← hts]; group
    have huC : y ^ a * y⁻¹ ∈ S.M5C := by
      rw [← hu]; exact S.M5C.mul_mem (S.M5C.inv_mem (hT5C ht)) hcommC
    have hufix : (y ^ a * y⁻¹) ^ e = y ^ a * y⁻¹ := by
      rw [← hact _ huC]; group
    have huT : y ^ a * y⁻¹ ∈ T5 := hT5mem _ huC (rb_fix_not_dvd he0 he hufix)
    have hcT : x * x⁻¹ ^ e ∈ T5 := by
      rw [← hcomm_eq, show x * y * x⁻¹ * y⁻¹ = t * (y ^ a * y⁻¹) by rw [← hu]; group]
      exact T5.mul_mem ht huT
    -- `x^m = (x^m)^e`
    have hxm := ((hT5 _).mp hcT).2
    have hcx : Commute x (x⁻¹ ^ e) := ((Commute.refl x).inv_right).pow_right e
    rw [hcx.mul_pow, ← pow_mul, inv_pow, mul_comm e, pow_mul, mul_inv_eq_one] at hxm
    have hfx := rb_fix_not_dvd he0 he hxm.symm
    have hcop : (orderOf x).Coprime (ordCompl[p] (Nat.card S.M5C)) := by
      rw [hxo]
      exact (Nat.Prime.coprime_iff_not_dvd hp).mpr (Nat.not_dvd_ordCompl hp Nat.card_pos.ne')
    apply hfx
    rw [hcop.orderOf_pow, hxo]

end CDCompact.U3EvenRep
