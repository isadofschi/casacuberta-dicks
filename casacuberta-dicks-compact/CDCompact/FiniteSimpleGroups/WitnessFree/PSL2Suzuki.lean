/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.Groups
import CDCompact.FiniteSimpleGroups.PSL2.Basic
import CDCompact.FiniteSimpleGroups.Suzuki.Basic
import TauCeti.LinearAlgebra.Projectivization.PSL.Simple
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Simple

/-!
# Orders, simplicity and elements of `PSL₂(q)` and `Sz(q)`

Facts about the groups `G ≅ PSL₂(p^k)` (`IsPSL2 G p k`) and `G ≅ Sz(2^(2n+1))`
(`IsSuzuki G n`):

* orders: `|PSL₂(q)| · gcd(2, q - 1) = q (q² - 1)` (`IsPSL2.card_mul_gcd`) and
  `|Sz(q)| = q² (q² + 1) (q - 1)` (`IsSuzuki.card_eq`); both are even and at least `60` for
  `q ≥ 4`, resp. `n ≥ 1`;
* simplicity for `q ≥ 4`, resp. `n ≥ 1`;
* `PSL₂(2^k)` has no element of order `4` (`IsPSL2.sq_eq_one_of_pow_four`: a lift `M ∈ SL₂` of
  an element with `g⁴ = 1` has `(M + 1)⁴ = 0`, so `(M + 1)² = 0` and `M² = -1`);
* `8 ∤ |PSL₂(q)|` for `q ≡ ±3 mod 8` (`IsPSL2.not_eight_dvd_card`);
* `3 ∤ |Sz(q)|` (`IsSuzuki.not_three_dvd_card`).
-/

open scoped MatrixGroups

namespace CDCompact

/-! ### `PSL₂(q)` -/

/-- `|PSL₂(GF(p^k))| · gcd(2, p^k - 1) = p^k ((p^k)² - 1)`. -/
private lemma card_PSL2_mul_gcd {p k : ℕ} [Fact p.Prime] (hk : k ≠ 0) :
    Nat.card PSL(2, GaloisField p k) * Nat.gcd 2 (p ^ k - 1) = p ^ k * ((p ^ k) ^ 2 - 1) := by
  classical
  let : Fintype (GaloisField p k) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField p k) = p ^ k := by
    rw [← Nat.card_eq_fintype_card, GaloisField.card p k hk]
  have h := PSL2.card_PSL (F := GaloisField p k)
  rwa [hF] at h

/-- **`|PSL₂(q)| · gcd(2, q - 1) = q (q² - 1)`**, `q = p^k`. -/
theorem IsPSL2.card_mul_gcd {G : Type} [Group G] {p k : ℕ} (h : IsPSL2 G p k) (hk : k ≠ 0) :
    Nat.card G * Nat.gcd 2 (p ^ k - 1) = p ^ k * ((p ^ k) ^ 2 - 1) := by
  obtain ⟨hp, ⟨e⟩⟩ := h
  have := Fact.mk hp
  rw [Nat.card_congr e.toEquiv]
  exact card_PSL2_mul_gcd hk

/-- **`PSL₂(q)` is simple for `q ≥ 4`.** -/
theorem IsPSL2.isSimpleGroup {G : Type} [Group G] {p k : ℕ} (h : IsPSL2 G p k)
    (hq : 4 ≤ p ^ k) : IsSimpleGroup G := by
  obtain ⟨hp, ⟨e⟩⟩ := h
  have := Fact.mk hp
  have hk : k ≠ 0 := by rintro rfl; simp at hq
  have hF : 4 ≤ Nat.card (GaloisField p k) := by
    rw [GaloisField.card p k hk]; exact hq
  have := Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard (ι := Fin 2) hF
  exact e.isSimpleGroup

/-- **`|PSL₂(q)| ≥ 60` for `q ≥ 4`.** -/
theorem IsPSL2.sixty_le_card {G : Type} [Group G] {p k : ℕ} (h : IsPSL2 G p k)
    (hq : 4 ≤ p ^ k) : 60 ≤ Nat.card G := by
  have hk : k ≠ 0 := by rintro rfl; simp at hq
  have hc := h.card_mul_gcd hk
  set q := p ^ k
  have hg1 : 1 ≤ Nat.gcd 2 (q - 1) := Nat.gcd_pos_of_pos_left _ (by norm_num)
  have hg2 : Nat.gcd 2 (q - 1) ≤ 2 := Nat.gcd_le_left _ (by norm_num)
  rcases Nat.eq_or_lt_of_le hq with h4 | h5
  · have hg : Nat.gcd 2 (q - 1) = 1 := by rw [← h4]; norm_num
    have h60 : q * (q ^ 2 - 1) = 60 := by rw [← h4]; norm_num
    rw [hg, h60] at hc
    omega
  · have h25 : 25 ≤ q ^ 2 := by nlinarith
    have : 5 * 24 ≤ q * (q ^ 2 - 1) := Nat.mul_le_mul h5 (by omega)
    interval_cases hgv : Nat.gcd 2 (q - 1) <;> omega

/-- **`|PSL₂(q)|` is even.** -/
theorem IsPSL2.two_dvd_card {G : Type} [Group G] {p k : ℕ} (h : IsPSL2 G p k) (hk : k ≠ 0) :
    2 ∣ Nat.card G := by
  have hp : p.Prime := h.1
  have hc := h.card_mul_gcd hk
  set q := p ^ k
  have hq1 : 1 ≤ q := Nat.one_le_pow _ _ hp.pos
  rcases Nat.even_or_odd q with he | ho
  · have hg : Nat.gcd 2 (q - 1) = 1 := by
      obtain ⟨r, hr⟩ := he
      rw [PSL2.gcd_two_eq]; split <;> omega
    rw [hg, mul_one] at hc
    rw [hc]
    exact Dvd.dvd.mul_right (even_iff_two_dvd.1 he) _
  · have hg : Nat.gcd 2 (q - 1) = 2 := by
      obtain ⟨r, hr⟩ := ho
      rw [PSL2.gcd_two_eq]; split <;> omega
    rw [hg] at hc
    obtain ⟨r, hr⟩ := ho
    -- `q² - 1 = 4 r (r + 1)`
    have h8 : 4 ∣ q ^ 2 - 1 := by
      refine ⟨r * (r + 1), ?_⟩
      have : q ^ 2 = 4 * (r * (r + 1)) + 1 := by rw [hr]; ring
      omega
    obtain ⟨m, hm⟩ := Dvd.dvd.mul_left h8 q
    refine ⟨m, ?_⟩
    have : Nat.card G * 2 = 2 * m * 2 := by rw [hc, hm]; ring
    omega

/-- In `PSL₂(F)`, `char F = 2`, every `g` with `g⁴ = 1` has `g² = 1`. -/
private lemma PSL2_sq_eq_one_of_pow_four {F : Type} [Field F] [Fintype F] [DecidableEq F]
    [CharP F 2] (g : PSL(2, F)) (hg : g ^ 4 = 1) : g ^ 2 = 1 := by
  obtain ⟨A, rfl⟩ := PSL2.mk_surjective g
  have h4 : A ^ 4 ∈ Subgroup.center SL(2, F) := by
    rw [← PSL2.ker_mk, MonoidHom.mem_ker, map_pow]; exact hg
  rw [PSL2.mem_center_SL_iff] at h4
  set M : Matrix (Fin 2) (Fin 2) F := (A : Matrix (Fin 2) (Fin 2) F) with hM
  have hM4 : M ^ 4 = 1 ∨ M ^ 4 = -1 := by
    rcases h4 with h | h
    · left; rw [hM, ← Matrix.SpecialLinearGroup.coe_pow, h, Matrix.SpecialLinearGroup.coe_one]
    · right; rw [hM, ← Matrix.SpecialLinearGroup.coe_pow, h, Matrix.SpecialLinearGroup.coe_neg,
        Matrix.SpecialLinearGroup.coe_one]
  have hfact : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hN4 : (M + 1) ^ 4 = 0 := by
    have := add_pow_char_pow_of_commute (p := 2) (n := 2) (Commute.one_right M)
    norm_num at this
    rw [this]
    rcases hM4 with h | h
    · rw [h]; exact CharTwo.add_self_eq_zero 1
    · rw [h, neg_add_cancel]
  have hN2 : (M + 1) ^ 2 = 0 := by
    have hnil : IsNilpotent (M + 1) := ⟨4, hN4⟩
    have h := (Matrix.isNilpotent_charpoly_sub_pow_of_isNilpotent hnil).eq_zero
    rw [sub_eq_zero, Fintype.card_fin] at h
    have := Matrix.aeval_self_charpoly (M + 1)
    rwa [h, map_pow, Polynomial.aeval_X] at this
  have hM2 : M ^ 2 = -1 := by
    have := add_pow_char_of_commute (p := 2) (Commute.one_right M)
    rw [hN2, one_pow] at this
    exact eq_neg_of_add_eq_zero_left this.symm
  have hA2 : A ^ 2 = -1 := by
    apply Subtype.ext
    rw [Matrix.SpecialLinearGroup.coe_pow, Matrix.SpecialLinearGroup.coe_neg,
      Matrix.SpecialLinearGroup.coe_one]
    exact hM2
  rw [← map_pow, hA2, ← MonoidHom.mem_ker, PSL2.ker_mk, PSL2.mem_center_SL_iff]
  exact Or.inr rfl

/-- **`PSL₂(2^k)` has no element of order `4`**: `g⁴ = 1` implies `g² = 1`. -/
theorem IsPSL2.sq_eq_one_of_pow_four {G : Type} [Group G] {k : ℕ} (h : IsPSL2 G 2 k)
    (g : G) (hg : g ^ 4 = 1) : g ^ 2 = 1 := by
  obtain ⟨hp, ⟨e⟩⟩ := h
  have := Fact.mk hp
  classical
  let : Fintype (GaloisField 2 k) := Fintype.ofFinite _
  apply e.injective
  rw [map_pow, map_one]
  exact PSL2_sq_eq_one_of_pow_four (e g) (by rw [← map_pow, hg, map_one])

/-- **`8 ∤ |PSL₂(q)|` for `q ≡ ±3 mod 8`.** -/
theorem IsPSL2.not_eight_dvd_card {G : Type} [Group G] {p k : ℕ} (h : IsPSL2 G p k)
    (hq8 : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) : ¬ 8 ∣ Nat.card G := by
  have hk : k ≠ 0 := by
    rintro rfl
    simp at hq8
  have hc := h.card_mul_gcd hk
  set q := p ^ k
  have hg : Nat.gcd 2 (q - 1) = 2 := by
    rw [PSL2.gcd_two_eq]; split <;> omega
  rw [hg] at hc
  rintro ⟨m, hm⟩
  rw [hm] at hc
  have h16 : 16 ∣ q * (q ^ 2 - 1) := ⟨m, by rw [← hc]; ring⟩
  have hcop : Nat.Coprime 16 q := by
    have : Nat.Coprime 2 q := (Nat.coprime_two_left).2 (Nat.odd_iff.2 (by omega))
    exact Nat.Coprime.pow_left 4 this
  have h16' := hcop.dvd_of_dvd_mul_left h16
  have hsq : q ^ 2 % 16 = (q % 16) ^ 2 % 16 := Nat.pow_mod _ _ _
  have hr : q % 16 = 3 ∨ q % 16 = 5 ∨ q % 16 = 11 ∨ q % 16 = 13 := by omega
  have hq1 : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ (by omega)
  rcases hr with hr | hr | hr | hr <;> rw [hr] at hsq <;> norm_num at hsq <;> omega

/-! ### `Sz(q)` -/

/-- **`|Sz(q)| = q² (q² + 1) (q - 1)`**, `q = 2^(2n+1)`. -/
theorem IsSuzuki.card_eq {G : Type} [Group G] {n : ℕ} (h : IsSuzuki G n) (hn : 1 ≤ n) :
    Nat.card G =
      (2 ^ (2 * n + 1)) ^ 2 * ((2 ^ (2 * n + 1)) ^ 2 + 1) * (2 ^ (2 * n + 1) - 1) := by
  obtain ⟨e⟩ := h
  rw [Nat.card_congr e.toEquiv]
  exact Suzuki.card_suzukiGroup hn

/-- **`Sz(q)` is simple.** -/
theorem IsSuzuki.isSimpleGroup {G : Type} [Group G] {n : ℕ} (h : IsSuzuki G n) (hn : 1 ≤ n) :
    IsSimpleGroup G := by
  obtain ⟨e⟩ := h
  have := TauCeti.Suzuki.isSimpleGroup_suzukiGroup (m := n) (by omega)
  exact e.isSimpleGroup

/-- **`|Sz(q)| ≥ 60`.** -/
theorem IsSuzuki.sixty_le_card {G : Type} [Group G] {n : ℕ} (h : IsSuzuki G n) (hn : 1 ≤ n) :
    60 ≤ Nat.card G := by
  rw [h.card_eq hn]
  set q := 2 ^ (2 * n + 1)
  have hq : 8 ≤ q := by
    calc 8 = 2 ^ 3 := by norm_num
      _ ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h64 : 64 ≤ q ^ 2 := by nlinarith
  have : 64 * 65 * 7 ≤ q ^ 2 * (q ^ 2 + 1) * (q - 1) :=
    Nat.mul_le_mul (Nat.mul_le_mul h64 (by omega)) (by omega)
  omega

/-- **`|Sz(q)|` is even.** -/
theorem IsSuzuki.two_dvd_card {G : Type} [Group G] {n : ℕ} (h : IsSuzuki G n) (hn : 1 ≤ n) :
    2 ∣ Nat.card G := by
  rw [h.card_eq hn]
  refine Dvd.dvd.mul_right (Dvd.dvd.mul_right ?_ _) _
  exact Dvd.dvd.pow (dvd_pow_self 2 (by omega)) (by norm_num)

/-- **`3 ∤ |Sz(q)|`.** -/
theorem IsSuzuki.not_three_dvd_card {G : Type} [Group G] {n : ℕ} (h : IsSuzuki G n)
    (hn : 1 ≤ n) : ¬ 3 ∣ Nat.card G := by
  rw [h.card_eq hn]
  have hq : 2 ^ (2 * n + 1) % 3 = 2 := by
    rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]; norm_num
  have hq1 : 1 ≤ 2 ^ (2 * n + 1) := Nat.one_le_two_pow
  set q := 2 ^ (2 * n + 1)
  have hsq : q ^ 2 % 3 = 1 := by rw [Nat.pow_mod, hq]
  have p3 : Nat.Prime 3 := Nat.prime_three
  intro h
  rcases (Nat.Prime.dvd_mul p3).1 h with h | h
  · rcases (Nat.Prime.dvd_mul p3).1 h with h | h <;> omega
  · omega

end CDCompact
