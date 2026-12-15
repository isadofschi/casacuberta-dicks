/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Arithmetic for the `L₂(3^k)` case: Lemma D′ and the Galois-conjugacy step (case (c))

Throughout `e = (3^k - 1)/2`.

* `CDCompact.ReeKleidman.L2Three.not_dvd_pow_add_pow_sub_one` (**Lemma D′**, the instance used,
  `x = 0`): for `k ≥ 2` and `y, z < k`, `e ∤ 3^y + 3^z - 1`.
* `not_dvd_one_sub_pow_sub_pow`: for `k ≥ 2` and all `a, b`, `e ∤ 1 - 3^a - 3^b` (reduce the
  exponents mod `k`, since `e ∣ 3^k - 1`).
* `exists_eq_pow_of_intertwine` (case (c)): if `λ ∈ 𝔽` (`|𝔽| = 3^k`) has order `e`, `α ∈ K`
  has order `e`, and nonzero additive maps `f, g : 𝔽 → K` satisfy `f (λ x) = α f x`,
  `g (λ x) = β g x`, then `β = α^(3^t)` for some `t < k`. Proof: `p = minpoly_{𝔽₃} λ` has degree
  `≤ k`, `p(α) = p(β) = 0`, and `α, α^3, …, α^(3^(k-1))` are `k` distinct roots of `p`
  (`e ∤ 3^j - 1` for `0 < j < k`). No Galois theory and no irreducibility of `U_T` is needed.
-/

open Polynomial

namespace CDCompact.ReeKleidman.L2Three

/-! ### Lemma D′ -/

lemma three_pow_mod_three (x : ℕ) : 3 ^ x % 3 = if x = 0 then 1 else 0 := by
  cases x with
  | zero => simp
  | succ x => rw [if_neg (Nat.succ_ne_zero x), pow_succ, Nat.mul_mod_left]

lemma two_mul_e (k : ℕ) : 2 * ((3 ^ k - 1) / 2) = 3 ^ k - 1 := by
  have h1 : 1 ≤ 3 ^ k := Nat.one_le_pow _ _ (by norm_num)
  have : (3 ^ k - 1) % 2 = 0 := by
    have h := Nat.pow_mod 3 k 2
    norm_num at h
    omega
  omega

/-- **Lemma D′** (the instance `3^0`): for `k ≥ 2` and `y, z < k`,
`(3^k - 1)/2 ∤ 3^y + 3^z - 1`. -/
theorem not_dvd_pow_add_pow_sub_one {k y z : ℕ} (hk : 2 ≤ k) (hy : y < k) (hz : z < k) :
    ¬ (((3 ^ k - 1) / 2 : ℕ) : ℤ) ∣ (3 : ℤ) ^ y + 3 ^ z - 1 := by
  intro hd
  set e := (3 ^ k - 1) / 2 with he
  have h2e := two_mul_e k
  have hk1 : 3 ^ (k - 1) * 3 = 3 ^ k := by rw [← pow_succ]; congr 1; omega
  have hy' : 3 ^ y ≤ 3 ^ (k - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hz' : 3 ^ z ≤ 3 ^ (k - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h9 : 9 ≤ 3 ^ k := by
    calc 9 = 3 ^ 2 := by norm_num
      _ ≤ 3 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have hy1 : 1 ≤ 3 ^ y := Nat.one_le_pow _ _ (by norm_num)
  have hz1 : 1 ≤ 3 ^ z := Nat.one_le_pow _ _ (by norm_num)
  -- `0 < N < 2 e`, so `N = e`
  obtain ⟨c, hc⟩ := hd
  have hN : (3 : ℤ) ^ y + 3 ^ z - 1 = ((3 ^ y + 3 ^ z - 1 : ℕ) : ℤ) := by
    rw [Nat.cast_sub (by omega), Nat.cast_add, Nat.cast_pow, Nat.cast_pow]; norm_num
  rw [hN] at hc
  have hc' : (3 ^ y + 3 ^ z - 1 : ℕ) = e * c.toNat ∧ 0 ≤ c := by
    have hpos : (0 : ℤ) < ((3 ^ y + 3 ^ z - 1 : ℕ) : ℤ) := by exact_mod_cast (by omega)
    have he0 : (0 : ℤ) < (e : ℤ) := by exact_mod_cast (by omega)
    have hc0 : 0 ≤ c := by
      by_contra hneg
      push_neg at hneg
      nlinarith
    refine ⟨?_, hc0⟩
    have : ((3 ^ y + 3 ^ z - 1 : ℕ) : ℤ) = ((e * c.toNat : ℕ) : ℤ) := by
      rw [hc]; push_cast [Int.toNat_of_nonneg hc0]; ring
    exact_mod_cast this
  obtain ⟨hc1, -⟩ := hc'
  set c' := c.toNat
  have hlt : 3 ^ y + 3 ^ z - 1 < 2 * e := by omega
  have hc'1 : c' = 1 := by
    rcases Nat.lt_or_ge c' 2 with h | h
    · interval_cases c'
      · omega
      · rfl
    · nlinarith
  rw [hc'1, mul_one] at hc1
  -- `3^y + 3^z = e + 1 ≡ 2 (mod 3)` forces `y = z = 0`, i.e. `e = 1`
  have hem : e % 3 = 1 := by
    have h := Nat.pow_mod 3 k 3
    have : 3 ^ k % 3 = 0 := by rw [three_pow_mod_three, if_neg (by omega)]
    omega
  have hym := three_pow_mod_three y
  have hzm := three_pow_mod_three z
  split_ifs at hym hzm with h1 h2 h2
  · subst h1; subst h2; simp at hc1; omega
  all_goals omega

/-- `3^a ≡ 3^(a % k) (mod (3^k-1)/2)`. -/
lemma pow_modEq_pow_mod (k a : ℕ) :
    (3 : ℤ) ^ a ≡ 3 ^ (a % k) [ZMOD (((3 ^ k - 1) / 2 : ℕ) : ℤ)] := by
  have h1 : (3 : ℤ) ^ k ≡ 1 [ZMOD (((3 ^ k - 1) / 2 : ℕ) : ℤ)] := by
    apply Int.ModEq.symm
    rw [Int.modEq_iff_dvd]
    refine ⟨2, ?_⟩
    have := two_mul_e k
    have h1 : 1 ≤ 3 ^ k := Nat.one_le_pow _ _ (by norm_num)
    have : ((3 ^ k - 1 : ℕ) : ℤ) = 3 ^ k - 1 := by push_cast [h1]; ring
    omega
  conv_lhs => rw [← Nat.div_add_mod a k, pow_add, pow_mul]
  calc ((3 : ℤ) ^ k) ^ (a / k) * 3 ^ (a % k) ≡ 1 ^ (a / k) * 3 ^ (a % k)
        [ZMOD (((3 ^ k - 1) / 2 : ℕ) : ℤ)] := (h1.pow _).mul_right _
    _ = 3 ^ (a % k) := by rw [one_pow, one_mul]

/-- `(3^k-1)/2 ∤ 1 - 3^a - 3^b` for `k ≥ 2` and all `a, b`. -/
theorem not_dvd_one_sub_pow_sub_pow {k : ℕ} (hk : 2 ≤ k) (a b : ℕ) :
    ¬ (((3 ^ k - 1) / 2 : ℕ) : ℤ) ∣ 1 - (3 : ℤ) ^ a - 3 ^ b := by
  intro hd
  have hm : 1 - (3 : ℤ) ^ a - 3 ^ b ≡ 1 - 3 ^ (a % k) - 3 ^ (b % k)
      [ZMOD (((3 ^ k - 1) / 2 : ℕ) : ℤ)] :=
    ((Int.ModEq.refl 1).sub (pow_modEq_pow_mod k a)).sub (pow_modEq_pow_mod k b)
  have hd' := (Int.ModEq.dvd hm.symm)
  have : (((3 ^ k - 1) / 2 : ℕ) : ℤ) ∣ 1 - 3 ^ (a % k) - 3 ^ (b % k) := by
    have := dvd_sub hd hd'
    simpa using this
  refine not_dvd_pow_add_pow_sub_one hk (Nat.mod_lt a (by omega)) (Nat.mod_lt b (by omega)) ?_
  have h := dvd_neg.mpr this
  convert h using 1
  ring

/-! ### Case (c): the two characters are Galois conjugate -/

section Conj

variable {F K : Type*} [Field F] [Fintype F] [Field K] [Algebra (ZMod 3) F] [Algebra (ZMod 3) K]

/-- An additive map `f` with `f (λ x) = α f x` satisfies `f (p(λ) x) = p(α) f x` for
`p ∈ 𝔽₃[X]`. -/
lemma map_aeval_mul (lam : F) (α : K) (f : F →+ K) (hf : ∀ x, f (lam * x) = α * f x)
    (p : (ZMod 3)[X]) : ∀ x : F, f (aeval lam p * x) = aeval α p * f x := by
  induction p using Polynomial.induction_on with
  | C a =>
    intro x
    rw [aeval_C, aeval_C]
    have ha : a = ((a.val : ℕ) : ZMod 3) := (ZMod.natCast_zmod_val a).symm
    rw [ha, map_natCast, map_natCast, ← nsmul_eq_mul, map_nsmul, nsmul_eq_mul]
  | add p q hp hq => intro x; rw [map_add, map_add, add_mul, add_mul, map_add, hp, hq]
  | monomial n a h =>
    intro x
    have e1 : aeval lam (C a * X ^ (n + 1)) = aeval lam (C a * X ^ n) * lam := by
      rw [pow_succ, ← mul_assoc, map_mul, aeval_X]
    have e2 : aeval α (C a * X ^ (n + 1)) = aeval α (C a * X ^ n) * α := by
      rw [pow_succ, ← mul_assoc, map_mul, aeval_X]
    rw [e1, e2, mul_assoc, h, hf, mul_assoc]

lemma aeval_eq_zero_of_intertwine (lam : F) (α : K) (f : F →+ K)
    (hf : ∀ x, f (lam * x) = α * f x) (hf0 : f ≠ 0) :
    aeval α (minpoly (ZMod 3) lam) = 0 := by
  obtain ⟨x, hx⟩ : ∃ x, f x ≠ 0 := by
    by_contra h
    push_neg at h
    exact hf0 (AddMonoidHom.ext h)
  have h := map_aeval_mul lam α f hf (minpoly (ZMod 3) lam) x
  rw [minpoly.aeval, zero_mul, map_zero] at h
  exact (mul_eq_zero.mp h.symm).resolve_right hx

lemma aeval_pow_three_pow (p : (ZMod 3)[X]) (α : K) (hα : aeval α p = 0) (i : ℕ) :
    aeval (α ^ 3 ^ i) p = 0 := by
  induction i with
  | zero => simpa using hα
  | succ i ih =>
    rw [pow_succ, pow_mul, ← expand_aeval, ZMod.expand_card, map_pow, ih, zero_pow (by norm_num)]

variable [CharP F 3]

lemma finrank_eq_of_card {k : ℕ} (hF : Fintype.card F = 3 ^ k) :
    Module.finrank (ZMod 3) F = k := by
  have : Module.Finite (ZMod 3) F := Module.Finite.of_finite
  have h := Module.card_eq_pow_finrank (K := ZMod 3) (V := F)
  rw [hF, ZMod.card] at h
  exact (Nat.pow_right_injective (by norm_num : 2 ≤ 3) h).symm

/-- `e ∤ 3^j - 1` for `0 < j < k`, so the `α^(3^i)`, `i < k`, are distinct when `α` has
order `e = (3^k-1)/2`. -/
lemma pow_three_pow_injOn {G : Type*} [Group G] {k : ℕ} (α : G)
    (hα : orderOf α = (3 ^ k - 1) / 2) {i j : ℕ} (hi : i < k) (hj : j < k)
    (h : α ^ 3 ^ i = α ^ 3 ^ j) : i = j := by
  rw [pow_eq_pow_iff_modEq, hα] at h
  have hcop : Nat.Coprime 3 ((3 ^ k - 1) / 2) := by
    rw [Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
    intro hd
    have h2 := two_mul_e k
    have : 3 ∣ 3 ^ k - 1 := h2 ▸ dvd_mul_of_dvd_right hd 2
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · omega
    · have h3 : 3 ∣ 3 ^ k := dvd_pow_self 3 hk.ne'
      have h1 : 1 ≤ 3 ^ k := Nat.one_le_pow _ _ (by norm_num)
      omega
  wlog hij : i ≤ j generalizing i j
  · exact (this hj hi h.symm (by omega)).symm
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
  rcases Nat.eq_zero_or_pos d with rfl | hd
  · rfl
  exfalso
  rw [pow_add] at h
  have h' : 1 ≡ 3 ^ d [MOD (3 ^ k - 1) / 2] := by
    exact Nat.ModEq.cancel_left_of_coprime (c := 3 ^ i)
      (Nat.Coprime.pow_left i hcop).symm.gcd_eq_one (by simpa using h)
  have hdvd := (Nat.modEq_iff_dvd' (Nat.one_le_pow _ _ (by norm_num))).mp h'
  have hle := Nat.le_of_dvd (by
    have : 3 ≤ 3 ^ d := by
      calc 3 = 3 ^ 1 := by norm_num
        _ ≤ 3 ^ d := Nat.pow_le_pow_right (by norm_num) hd
    omega) hdvd
  have h2 := two_mul_e k
  have hdk : 3 ^ d * 3 ≤ 3 ^ k := by
    rw [← pow_succ]; exact Nat.pow_le_pow_right (by norm_num) (by omega)
  have hB : 3 ≤ 3 ^ d := by
    calc 3 = 3 ^ 1 := by norm_num
      _ ≤ 3 ^ d := Nat.pow_le_pow_right (by norm_num) hd
  generalize 3 ^ k = A at h2 hle hdk
  generalize 3 ^ d = B at hle hdk hB
  omega

/-- **Case (c)**: intertwining nonzero additive maps force `β = α^(3^t)`. -/
theorem exists_eq_pow_of_intertwine [CharP K 3] {k : ℕ} (hk : 2 ≤ k)
    (hF : Fintype.card F = 3 ^ k) (lam : F) (α β : K)
    (hα : orderOf α = (3 ^ k - 1) / 2)
    (f g : F →+ K) (hf : ∀ x, f (lam * x) = α * f x) (hg : ∀ x, g (lam * x) = β * g x)
    (hf0 : f ≠ 0) (hg0 : g ≠ 0) : ∃ t < k, β = α ^ 3 ^ t := by
  classical
  set p := minpoly (ZMod 3) lam
  have hint : IsIntegral (ZMod 3) lam := Algebra.IsIntegral.isIntegral lam
  have hp0 : p ≠ 0 := minpoly.ne_zero hint
  have hdeg : p.natDegree ≤ k := by
    have : Module.Finite (ZMod 3) F := Module.Finite.of_finite
    have := minpoly.natDegree_le (A := ZMod 3) lam
    rwa [finrank_eq_of_card hF] at this
  have hαr := aeval_eq_zero_of_intertwine lam α f hf hf0
  have hβr := aeval_eq_zero_of_intertwine lam β g hg hg0
  set S : Finset K := (Finset.range k).image fun i => α ^ 3 ^ i
  have hα0 : α ≠ 0 := by
    rintro rfl
    rw [orderOf_eq_zero_iff'.mpr (fun n hn => by simp [zero_pow hn.ne'])] at hα
    have := two_mul_e k
    have : 9 ≤ 3 ^ k := by
      calc 9 = 3 ^ 2 := by norm_num
        _ ≤ 3 ^ k := Nat.pow_le_pow_right (by norm_num) hk
    omega
  set u : Kˣ := Units.mk0 α hα0
  have hu : orderOf u = (3 ^ k - 1) / 2 := by rw [← orderOf_units]; exact hα
  have hS : S.card = k := by
    rw [Finset.card_image_of_injOn, Finset.card_range]
    intro i hi j hj hij
    refine pow_three_pow_injOn u hu (Finset.mem_range.mp hi) (Finset.mem_range.mp hj) ?_
    apply Units.ext
    simpa [u] using hij
  have hsub : S ⊆ (p.aroots K).toFinset := by
    intro x hx
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
    rw [Multiset.mem_toFinset, mem_aroots]
    exact ⟨hp0, aeval_pow_three_pow p α hαr i⟩
  have hcard : (p.aroots K).toFinset.card ≤ S.card := by
    rw [hS]
    calc (p.aroots K).toFinset.card ≤ Multiset.card (p.aroots K) := Multiset.toFinset_card_le _
      _ ≤ (p.map (algebraMap (ZMod 3) K)).natDegree := card_roots' _
      _ ≤ p.natDegree := natDegree_map_le
      _ ≤ k := hdeg
  have heq := Finset.eq_of_subset_of_card_le hsub hcard
  have hβ : β ∈ S := by
    rw [heq, Multiset.mem_toFinset, mem_aroots]
    exact ⟨hp0, hβr⟩
  obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hβ
  exact ⟨t, Finset.mem_range.mp ht, rfl⟩

end Conj

end CDCompact.ReeKleidman.L2Three
