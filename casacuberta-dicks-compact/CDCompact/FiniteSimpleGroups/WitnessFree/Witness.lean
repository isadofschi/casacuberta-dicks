/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.WitnessFree.Defs

/-!
# Witnesses kill subgroups in witness-free simple quotients

`KillsWitnessFree H`: `H` maps to `⊥` under every surjection onto a witness-free simple group
(`IsWitnessFreeSimple`). It is closed under subgroups, joins and normal closures, and holds for
`H ≤ ⟨⟨c²⟩⟩ ⊓ ⟨⟨r⟩⟩` given a witness `c, t, r` (`c⁴ = 1`, `t² = 1`, `t c t⁻¹ = c⁻¹`, `r³ = 1`;
`killsWitnessFree_of_witness`), since the images of `c` and `r` cannot have orders `4` and `3`
at the same time. If moreover `K = H ⊔ ⟨g⟩` with `g² ∈ H`, then no quotient of `K` is
witness-free simple (`noWitnessFreeQuotient_of_killsWitnessFree`); with a metacyclic top
`⟨x, y⟩` of order `< 60` the same holds (`noWitnessFreeQuotient_of_killsWitnessFree₂`).
-/

namespace CDCompact

/-! ### The witness -/

/-- `H` dies under every surjection onto a witness-free simple group. -/
def KillsWitnessFree {K : Type} [Group K] (H : Subgroup K) : Prop :=
  ∀ (Q : Type) [Group Q], IsWitnessFreeSimple Q → ∀ φ : K →* Q, Function.Surjective φ →
    H.map φ = ⊥

/-- If `φ` kills `x`, it kills `⟨⟨x⟩⟩`. -/
private lemma map_normalClosure_singleton_eq_bot {K Q : Type} [Group K] [Group Q] (φ : K →* Q)
    {x : K} (hx : φ x = 1) : (Subgroup.normalClosure {x}).map φ = ⊥ := by
  rw [eq_bot_iff]
  refine (Subgroup.map_normalClosure_le _ φ).trans ?_
  rw [Set.image_singleton, hx]
  exact Subgroup.normalClosure_le_normal (by simp)

theorem killsWitnessFree_of_witness {K : Type} [Group K] (H : Subgroup K) (c t r : K)
    (hc : c ^ 4 = 1) (ht : t ^ 2 = 1) (htc : t * c * t⁻¹ = c⁻¹) (hr : r ^ 3 = 1)
    (h1 : H ≤ Subgroup.normalClosure {c ^ 2}) (h2 : H ≤ Subgroup.normalClosure {r}) :
    KillsWitnessFree H := by
  intro Q _ hQ φ _
  by_cases hc2 : φ (c ^ 2) = 1
  · exact eq_bot_iff.2 ((Subgroup.map_mono h1).trans
      (map_normalClosure_singleton_eq_bot φ hc2).le)
  by_cases hr1 : φ r = 1
  · exact eq_bot_iff.2 ((Subgroup.map_mono h2).trans
      (map_normalClosure_singleton_eq_bot φ hr1).le)
  exfalso
  have hfact3 : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hoc : orderOf (φ c) = 4 := by
    have := orderOf_eq_prime_pow (p := 2) (n := 1) (x := φ c)
      (by rw [pow_one, ← map_pow]; exact hc2)
      (by rw [show 2 ^ (1 + 1) = 4 by norm_num, ← map_pow, hc, map_one])
    rw [this]; norm_num
  have hor : orderOf (φ r) = 3 :=
    orderOf_eq_prime (by rw [← map_pow, hr, map_one]) hr1
  refine hQ.not_witness (φ c) (φ t) (φ r) hoc ?_ ?_ hor
  · rw [← map_pow, ht, map_one]
  · rw [← map_inv, ← map_mul, ← map_mul, htc, map_inv]

theorem KillsWitnessFree.mono {K : Type} [Group K] {H H' : Subgroup K} (h : KillsWitnessFree H)
    (hle : H' ≤ H) :
    KillsWitnessFree H' := by
  intro Q _ hQ φ hφ
  exact eq_bot_iff.2 ((Subgroup.map_mono hle).trans (h Q hQ φ hφ).le)

theorem KillsWitnessFree.sup {K : Type} [Group K] {H H' : Subgroup K} (h : KillsWitnessFree H)
    (h' : KillsWitnessFree H') :
    KillsWitnessFree (H ⊔ H') := by
  intro Q _ hQ φ hφ
  rw [Subgroup.map_sup, h Q hQ φ hφ, h' Q hQ φ hφ, bot_sup_eq]

theorem KillsWitnessFree.normalClosure {K : Type} [Group K] {H : Subgroup K}
    (h : KillsWitnessFree H) :
    KillsWitnessFree (Subgroup.normalClosure (H : Set K)) := by
  intro Q _ hQ φ hφ
  rw [Subgroup.map_normalClosure _ φ hφ, eq_bot_iff]
  refine Subgroup.normalClosure_le_normal ?_
  rw [← Subgroup.coe_map, h Q hQ φ hφ]

theorem noWitnessFreeQuotient_of_killsWitnessFree {K : Type} [Group K] (H : Subgroup K) (g : K)
    (hK : H ⊔ Subgroup.closure {g} = ⊤) (hg : g ^ 2 ∈ H) (hH : KillsWitnessFree H) :
    ∀ (N : Subgroup K) [N.Normal], ¬ IsWitnessFreeSimple (K ⧸ N) := by
  intro N _ hQ
  set φ := QuotientGroup.mk' N
  have hφ : Function.Surjective φ := QuotientGroup.mk'_surjective N
  have hb := hH _ hQ φ hφ
  have htop : (⊤ : Subgroup (K ⧸ N)) = Subgroup.zpowers (φ g) := by
    rw [← Subgroup.map_top_of_surjective φ hφ, ← hK, Subgroup.map_sup, hb, bot_sup_eq,
      MonoidHom.map_closure, Set.image_singleton, Subgroup.zpowers_eq_closure]
  have hg2 : φ g ^ 2 = 1 := by
    rw [← map_pow, ← Subgroup.mem_bot, ← hb]
    exact Subgroup.mem_map_of_mem φ hg
  have hcard : Nat.card (K ⧸ N) ≤ 2 := by
    rw [← Subgroup.card_top, htop, Nat.card_zpowers]
    exact orderOf_le_of_pow_eq_one (by norm_num) hg2
  have := hQ.two_lt_card
  omega

/-! ### Relative witnesses and metacyclic tops -/

/-- **Relative witness.** If `H₀` is killed and `c, t, r` satisfy the witness relations modulo
`H₀`, then every `W ≤ (⟨⟨c²⟩⟩ ⊔ H₀) ⊓ (⟨⟨r⟩⟩ ⊔ H₀)` is killed. -/
theorem killsWitnessFree_of_witness_rel {K : Type} [Group K] (H₀ W : Subgroup K)
    (h₀ : KillsWitnessFree H₀)
    (c t r : K) (hc : c ^ 4 ∈ H₀) (ht : t ^ 2 ∈ H₀) (htc : t * c * t⁻¹ * c ∈ H₀)
    (hr : r ^ 3 ∈ H₀) (h1 : W ≤ Subgroup.normalClosure {c ^ 2} ⊔ H₀)
    (h2 : W ≤ Subgroup.normalClosure {r} ⊔ H₀) : KillsWitnessFree W := by
  intro Q _ hQ φ hφ
  have hb := h₀ Q hQ φ hφ
  have hmem : ∀ z ∈ H₀, φ z = 1 := fun z hz => by
    rw [← Subgroup.mem_bot, ← hb]; exact Subgroup.mem_map_of_mem φ hz
  by_cases hc2 : φ (c ^ 2) = 1
  · refine eq_bot_iff.2 ((Subgroup.map_mono h1).trans ?_)
    rw [Subgroup.map_sup, hb, sup_bot_eq]
    exact (map_normalClosure_singleton_eq_bot φ hc2).le
  by_cases hr1 : φ r = 1
  · refine eq_bot_iff.2 ((Subgroup.map_mono h2).trans ?_)
    rw [Subgroup.map_sup, hb, sup_bot_eq]
    exact (map_normalClosure_singleton_eq_bot φ hr1).le
  exfalso
  have hfact3 : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hoc : orderOf (φ c) = 4 := by
    have := orderOf_eq_prime_pow (p := 2) (n := 1) (x := φ c)
      (by rw [pow_one, ← map_pow]; exact hc2)
      (by rw [show 2 ^ (1 + 1) = 4 by norm_num, ← map_pow]; exact hmem _ hc)
    rw [this]; norm_num
  have hor : orderOf (φ r) = 3 :=
    orderOf_eq_prime (by rw [← map_pow]; exact hmem _ hr) hr1
  refine hQ.not_witness (φ c) (φ t) (φ r) hoc ?_ ?_ hor
  · rw [← map_pow]; exact hmem _ ht
  · have h := hmem _ htc
    simp only [map_mul, map_inv] at h
    exact eq_inv_of_mul_eq_one_left h

/-- `y^j x y^{-j} = x^(k^j)` when `y x y⁻¹ = x^k`. -/
private lemma conj_pow_of_conj {Q : Type} [Group Q] {a b : Q} {k : ℕ} (h : b * a * b⁻¹ = a ^ k)
    (j : ℕ) : b ^ j * a * (b ^ j)⁻¹ = a ^ (k ^ j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    calc b ^ (j + 1) * a * (b ^ (j + 1))⁻¹ = b * (b ^ j * a * (b ^ j)⁻¹) * b⁻¹ := by
          rw [pow_succ', mul_inv_rev]; simp only [mul_assoc]
      _ = (b * a * b⁻¹) ^ (k ^ j) := by
          rw [ih, ← MulAut.conj_apply, map_pow, MulAut.conj_apply]
      _ = a ^ (k ^ (j + 1)) := by rw [h, ← pow_mul, pow_succ, mul_comm]

/-- **Metacyclic top.** If `K = H ⊔ ⟨x, y⟩` with `x^m, y^n, y x y⁻¹ x^{-k} ∈ H`, `m n < 60`, and
`H` is killed, then no quotient of `K` is witness-free simple. -/
theorem noWitnessFreeQuotient_of_killsWitnessFree₂ {K : Type} [Group K] (H : Subgroup K) (x y : K)
    {m n k : ℕ}
    (hK : H ⊔ Subgroup.closure {x, y} = ⊤) (hx : x ^ m ∈ H) (hy : y ^ n ∈ H)
    (hyx : y * x * y⁻¹ * (x ^ k)⁻¹ ∈ H) (hmn : m * n < 60) (hm : 0 < m) (hn : 0 < n)
    (hH : KillsWitnessFree H) :
    ∀ (N : Subgroup K) [N.Normal], ¬ IsWitnessFreeSimple (K ⧸ N) := by
  intro N _ hQ
  set φ := QuotientGroup.mk' N
  have hφ : Function.Surjective φ := QuotientGroup.mk'_surjective N
  have hb := hH _ hQ φ hφ
  have hmem : ∀ z ∈ H, φ z = 1 := fun z hz => by
    rw [← Subgroup.mem_bot, ← hb]; exact Subgroup.mem_map_of_mem φ hz
  set a := φ x
  set b := φ y
  have htop : Subgroup.closure {a, b} = ⊤ := by
    rw [← Subgroup.map_top_of_surjective φ hφ, ← hK, Subgroup.map_sup, hb, bot_sup_eq,
      MonoidHom.map_closure, Set.image_pair]
  have ha : a ^ m = 1 := by rw [← map_pow]; exact hmem _ hx
  have hbn : b ^ n = 1 := by rw [← map_pow]; exact hmem _ hy
  have hba : b * a * b⁻¹ = a ^ k := by
    have h := hmem _ hyx
    simp only [map_mul, map_inv, map_pow] at h
    exact mul_inv_eq_one.1 h
  set A := Subgroup.zpowers a
  have hconj : ∀ g : K ⧸ N, g * a * g⁻¹ ∈ A → ∀ z ∈ A, g * z * g⁻¹ ∈ A := by
    intro g hg z hz
    obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.1 hz
    rw [← MulAut.conj_apply, map_zpow, MulAut.conj_apply]
    exact zpow_mem hg i
  have hbinv : b⁻¹ = b ^ (n - 1) := by
    rw [eq_comm, ← mul_eq_one_iff_eq_inv, ← pow_succ, Nat.sub_add_cancel hn, hbn]
  have hbA : b ∈ Subgroup.normalizer (A : Set (K ⧸ N)) := by
    rw [Subgroup.mem_normalizer_iff]
    intro z
    constructor
    · exact hconj b (by rw [hba]; exact pow_mem (Subgroup.mem_zpowers a) k) z
    · intro hz
      have h' := hconj b⁻¹ (by
        rw [show b⁻¹ * a * b⁻¹⁻¹ = b ^ (n - 1) * a * (b ^ (n - 1))⁻¹ by rw [← hbinv],
          conj_pow_of_conj hba]; exact pow_mem (Subgroup.mem_zpowers a) _) _ hz
      simpa [mul_assoc] using h'
  have hnorm : A.Normal := by
    rw [← Subgroup.normalizer_eq_top_iff, eq_top_iff, ← htop, Subgroup.closure_le]
    intro g hg
    rcases hg with h | h
    · rw [h]; exact Subgroup.le_normalizer (Subgroup.mem_zpowers _)
    · rw [Set.mem_singleton_iff.1 h]; exact hbA
  set ψ := QuotientGroup.mk' A
  have hψa : ψ a = 1 := (QuotientGroup.eq_one_iff a).2 (Subgroup.mem_zpowers a)
  have htopQ : (⊤ : Subgroup ((K ⧸ N) ⧸ A)) = Subgroup.zpowers (ψ b) := by
    rw [← Subgroup.map_top_of_surjective ψ (QuotientGroup.mk'_surjective A), ← htop,
      MonoidHom.map_closure, Set.image_pair, hψa, Subgroup.closure_insert_one,
      Subgroup.zpowers_eq_closure]
  have hcardQ : Nat.card ((K ⧸ N) ⧸ A) ≤ n := by
    rw [← Subgroup.card_top, htopQ, Nat.card_zpowers]
    exact orderOf_le_of_pow_eq_one hn (by rw [← map_pow, hbn, map_one])
  have hcardA : Nat.card A ≤ m := by
    rw [Nat.card_zpowers]
    exact orderOf_le_of_pow_eq_one hm ha
  have hcard := Subgroup.card_eq_card_quotient_mul_card_subgroup A
  have := hQ.sixty_le_card
  have : Nat.card ((K ⧸ N) ⧸ A) * Nat.card A ≤ n * m := Nat.mul_le_mul hcardQ hcardA
  rw [mul_comm n m] at this
  omega

end CDCompact
