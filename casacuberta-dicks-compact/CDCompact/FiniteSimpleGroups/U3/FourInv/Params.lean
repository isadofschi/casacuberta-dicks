/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.FourInv.Field

/-!
# Parameters of the configuration

* `Config σ`: the data `S = s`, `V = ν = 1/(1 - s²)` (both fixed by `σ`, `s ≠ 0`, `s² ≠ 1`),
  `β` with `N(β) = σβ·β = ν` and `σβ ≠ β`, `φ` with `N(φ) = -1`. Everything downstream
  (Gram table, frames) only uses these fields.
* **Lemma 1.1** (`dvd_of_nu_frob`): if `s` generates `F₀ˣ`,
  `|F₀| = p^k`, then `ν^{p^j} = ν ⇒ k ∣ j`; also for `τ = 4ν` (`dvd_of_four_nu_frob`), the
  form consumed by `LemmaB.index_le_two_of_gens` (`hgen`).
* `four_nu_q9`: for `q = 9`, `τ = 4ν` is not a root of `X² - 3X + 1` (the `h9` hypothesis).
* `exists_norm_nonreal`: `N : K → F₀` hits every nonzero real `d` at a non-real point.
* `exists_config`: a `Config` exists over `K = nsE F₀` for `q = p^k ≥ 4`, `p` odd, with
  `S = ι s`, `V = ι ν` for a generator `s` of `F₀ˣ`.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.BorelTits PSL2

noncomputable section

namespace CDCompact.U3FourInv

/-! ### Lemma 1.1 -/

/-- `p^k - 1 ∣ 2 (p^j - 1)`, `k ≥ 1` ⇒ `k ∣ j`. -/
theorem dvd_of_dvd_two_mul {p k j : ℕ} (hp : p.Prime) (hk : k ≠ 0)
    (h : p ^ k - 1 ∣ 2 * (p ^ j - 1)) : k ∣ j := by
  set g := Nat.gcd k j with hg
  have hgk : g ∣ k := Nat.gcd_dvd_left k j
  have h1 : p ^ k - 1 ∣ 2 * (p ^ g - 1) := by
    have := Nat.dvd_gcd (dvd_mul_left (p ^ k - 1) 2) h
    rwa [Nat.gcd_mul_left, Nat.pow_sub_one_gcd_pow_sub_one] at this
  by_cases hgk' : g = k
  · rw [← hgk']; exact Nat.gcd_dvd_right k j
  exfalso
  obtain ⟨m, hm⟩ := hgk
  have hg0 : g ≠ 0 := by intro h0; apply hk; rw [hm, h0, zero_mul]
  have hm2 : 2 ≤ m := by
    by_contra hlt
    interval_cases m
    · exact hk (by simpa using hm)
    · exact hgk' (by simpa using hm.symm)
  have hx : 2 ≤ p ^ g := Nat.one_lt_pow hg0 hp.one_lt
  have hk2 : p ^ g * p ^ g ≤ p ^ k := by
    rw [← pow_add, hm]
    exact Nat.pow_le_pow_right hp.pos (by nlinarith)
  have hle := Nat.le_of_dvd (by omega) h1
  have : 2 * p ^ g ≤ p ^ g * p ^ g := Nat.mul_le_mul_right _ hx
  omega

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F] {p k : ℕ} [hp : Fact p.Prime] [CharP F p]

/-- **Lemma 1.1**: for a generator `s` of `F₀ˣ` and `ν = 1/(1 - s²)`,
`ν^{p^j} = ν ⇒ k ∣ j`. -/
theorem dvd_of_nu_frob (hF : Fintype.card F = p ^ k) {s : Fˣ}
    (hs : ∀ x, x ∈ Subgroup.zpowers s) {j : ℕ}
    (h : ((1 - (s : F) ^ 2)⁻¹) ^ p ^ j = (1 - (s : F) ^ 2)⁻¹) : k ∣ j := by
  have hk : k ≠ 0 := by
    rintro rfl
    have := Fintype.one_lt_card (α := F)
    rw [hF, pow_zero] at this
    exact lt_irrefl _ this
  rw [inv_pow, inv_inj, sub_pow_char_pow, one_pow, sub_right_inj, ← pow_mul] at h
  have hu : s ^ (2 * p ^ j) = s ^ 2 := Units.ext (by simpa [mul_comm] using h)
  have hpj : 1 ≤ p ^ j := Nat.one_le_pow _ _ hp.out.pos
  have h1 : s ^ (2 * (p ^ j - 1)) = 1 := by
    have e : 2 * p ^ j = 2 * (p ^ j - 1) + 2 := by omega
    rw [e, pow_add] at hu
    exact mul_eq_right.mp hu
  have hord := orderOf_dvd_of_pow_eq_one h1
  rw [orderOf_eq_card_of_forall_mem_zpowers hs, Nat.card_eq_fintype_card, Fintype.card_units,
    hF] at hord
  exact dvd_of_dvd_two_mul hp.out hk hord

omit [Fintype F] [DecidableEq F] in
theorem natCast_pow_char_pow (n j : ℕ) : (n : F) ^ p ^ j = n := by
  rw [← iterateFrobenius_def (R := F) (p := p), map_natCast]

/-- Lemma 1.1 for `τ = 4ν` (`p` odd). -/
theorem dvd_of_four_nu_frob (hF : Fintype.card F = p ^ k) (hp2 : p ≠ 2) {s : Fˣ}
    (hs : ∀ x, x ∈ Subgroup.zpowers s) {j : ℕ}
    (h : (4 * (1 - (s : F) ^ 2)⁻¹) ^ p ^ j = 4 * (1 - (s : F) ^ 2)⁻¹) : k ∣ j := by
  apply dvd_of_nu_frob hF hs
  have h4 : (4 : F) ≠ 0 := by
    intro h0
    have h0' : ((4 : ℕ) : F) = 0 := by exact_mod_cast h0
    have h4 : p ∣ 2 ^ 2 := (CharP.cast_eq_zero_iff F p 4).mp h0'
    exact hp2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp
      (hp.out.dvd_of_dvd_pow h4))
  rw [mul_pow, show (4 : F) = ((4 : ℕ) : F) by norm_cast, natCast_pow_char_pow] at h
  exact mul_left_cancel₀ (by exact_mod_cast h4) h

/-- `s² ≠ 1` for a generator `s` of `F₀ˣ`, `q ≥ 4`. -/
theorem sq_ne_one_of_gen (hq : 4 ≤ Fintype.card F) {s : Fˣ}
    (hs : ∀ x, x ∈ Subgroup.zpowers s) : (s : F) ^ 2 ≠ 1 := by
  intro h
  have h1 : s ^ 2 = 1 := Units.ext (by simpa using h)
  have := orderOf_le_of_pow_eq_one (by norm_num) h1
  rw [orderOf_eq_card_of_forall_mem_zpowers hs, Nat.card_eq_fintype_card,
    Fintype.card_units] at this
  omega

/-- **`q = 9`**: `τ = 4ν` is not a root of `X² - 3X + 1`. -/
theorem four_nu_q9 (hF : Fintype.card F = 9) (hp3 : p = 3) {s : Fˣ}
    (hs : ∀ x, x ∈ Subgroup.zpowers s) :
    (4 * (1 - (s : F) ^ 2)⁻¹) ^ 2 - 3 * (4 * (1 - (s : F) ^ 2)⁻¹) + 1 ≠ 0 := by
  subst hp3
  have h3 : (3 : F) = 0 := by exact_mod_cast CharP.cast_eq_zero F 3
  have hord : orderOf s = 8 := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hs, Nat.card_eq_fintype_card, Fintype.card_units,
      hF]
  -- `u := s²` satisfies `u² = -1`
  have h8 : (s : F) ^ 8 = 1 := by
    have := pow_orderOf_eq_one s
    rw [hord] at this
    simpa using congrArg Units.val this
  have h4ne : (s : F) ^ 4 ≠ 1 := by
    intro h
    have h' : s ^ 4 = 1 := Units.ext (by simpa using h)
    have := orderOf_le_of_pow_eq_one (by norm_num) h'
    omega
  have hu : (s : F) ^ 4 = -1 := by
    have : ((s : F) ^ 4 - 1) * ((s : F) ^ 4 + 1) = 0 := by linear_combination h8
    rcases mul_eq_zero.mp this with h | h
    · exact absurd (sub_eq_zero.mp h) h4ne
    · linear_combination h
  have hne : (1 : F) - (s : F) ^ 2 ≠ 0 := by
    intro h
    apply h4ne
    linear_combination (-(s : F) ^ 2 - 1) * h
  intro h
  field_simp at h
  have h2 : (2 : F) ≠ 0 := by
    intro h0
    have : (3 : F) - 2 = 1 := by ring
    rw [h3, h0] at this
    norm_num at this
  -- in char 3, `h` reads `1 + (1 - u)² = 0`, i.e. `u = -1`, so `u² = 1 ≠ -1`
  have hu1 : (s : F) ^ 2 = -1 := by
    linear_combination h - hu - (1 + 3 * (s : F) ^ 2) * h3
  have : (1 : F) = -1 := by rw [← hu, show (s : F) ^ 4 = ((s : F) ^ 2) ^ 2 by ring, hu1]; ring
  apply h2
  linear_combination this

/-! ### Norms in `K` -/

section Norm

variable {K : Type*} [Field K] {σ : K ≃+* K}

/-- An element of norm one that is not real. -/
theorem exists_norm_one_nonreal (hσ : IsUnitaryInvolution σ) (h2 : (2 : K) ≠ 0) :
    ∃ u : K, σ u * u = 1 ∧ σ u ≠ u := by
  obtain ⟨c₀, hc₀⟩ := hσ.exists_ne
  obtain ⟨c, hc, hct⟩ : ∃ c : K, σ c ≠ c ∧ c + σ c ≠ 0 := by
    by_cases h : c₀ + σ c₀ = 0
    · refine ⟨c₀ + 1, ?_, ?_⟩
      · rw [map_add, map_one]
        intro h'
        apply hc₀
        have h0 : c₀ = 0 := by
          have : 2 * c₀ = 0 := by linear_combination h - h'
          exact (mul_eq_zero.mp this).resolve_left h2
        rw [h0, map_zero]
      · rw [map_add, map_one]
        intro h'
        apply h2
        linear_combination h' - h
    · exact ⟨c₀, hc₀, h⟩
  have hc0 : c ≠ 0 := by rintro rfl; exact hc (map_zero σ)
  have hσc0 : σ c ≠ 0 := (map_ne_zero σ).mpr hc0
  refine ⟨c / σ c, ?_, ?_⟩
  · rw [map_div₀, hσ.invol]
    field_simp
  · rw [map_div₀, hσ.invol]
    intro h
    field_simp at h
    have : (c - σ c) * (c + σ c) = 0 := by linear_combination -h
    rcases mul_eq_zero.mp this with h' | h'
    · exact hc (sub_eq_zero.mp h').symm
    · exact hct h'

/-- The norm hits every nonzero real `d` at a non-real point. -/
theorem exists_norm_nonreal (hσ : IsUnitaryInvolution σ) (h2 : (2 : K) ≠ 0) {d : K}
    (hd : σ d = d) (hd0 : d ≠ 0) : ∃ β : K, σ β * β = d ∧ σ β ≠ β := by
  obtain ⟨β₀, hβ₀⟩ := hσ.exists_norm hd
  by_cases h : σ β₀ = β₀
  · obtain ⟨u, hu1, hu⟩ := exists_norm_one_nonreal hσ h2
    have hβ0 : β₀ ≠ 0 := by rintro rfl; apply hd0; rw [← hβ₀, map_zero, zero_mul]
    refine ⟨β₀ * u, ?_, ?_⟩
    · rw [map_mul]
      linear_combination σ β₀ * β₀ * hu1 + hβ₀
    · rw [map_mul, h]
      intro h'
      exact hu (mul_left_cancel₀ hβ0 h')
  · exact ⟨β₀, hβ₀, h⟩

end Norm

/-! ### The configuration -/

/-- The parameters inside `K`: `S = s`, `V = ν = 1/(1-s²)`, `β`, `φ`. -/
structure Config {K : Type*} [Field K] (σ : K ≃+* K) where
  S : K
  V : K
  β : K
  φ : K
  hS : σ S = S
  hV : σ V = V
  hS0 : S ≠ 0
  hS2 : S ^ 2 ≠ 1
  hVS : V * (1 - S ^ 2) = 1
  hβ : σ β * β = V
  hβr : σ β ≠ β
  hφ : σ φ * φ = -1

/-- A configuration over `K = nsE F₀` with `S = ι s`, `V = ι ν`, `s` a generator of `F₀ˣ`. -/
theorem exists_config {F' : Type} [Field F'] [Fintype F'] [DecidableEq F']
    [CharP F' p] (hF : Fintype.card F' = p ^ k) (hp2 : p ≠ 2) (hq : 4 ≤ p ^ k) :
    ∃ (s : F'ˣ) (_ : ∀ x, x ∈ Subgroup.zpowers s) (C : Config (unitaryInvolution (nsE F') p k)),
      C.S = algebraMap F' (nsE F') s ∧
        C.V = algebraMap F' (nsE F') (1 - (s : F') ^ 2)⁻¹ := by
  obtain ⟨s, hs⟩ := IsCyclic.exists_generator (α := F'ˣ)
  have hR := realStr hF hp2
  have hσ := isUnitaryInvolution_sig (F := F') hF
  set ι := algebraMap F' (nsE F')
  have hs2 : (s : F') ^ 2 ≠ 1 := sq_ne_one_of_gen (by rw [hF]; exact hq) hs
  have hsub : (1 : F') - (s : F') ^ 2 ≠ 0 := fun h => hs2 (sub_eq_zero.mp h).symm
  set ν : F' := (1 - (s : F') ^ 2)⁻¹
  have hν0 : ν ≠ 0 := inv_ne_zero hsub
  obtain ⟨β, hβ, hβr⟩ := exists_norm_nonreal hσ hR.two_ne_zero (hR.fix ν)
    ((map_ne_zero ι).mpr hν0)
  obtain ⟨φ, hφ⟩ := hσ.exists_norm_neg_one
  refine ⟨s, hs, ⟨ι s, ι ν, β, φ, hR.fix _, hR.fix _, (map_ne_zero ι).mpr s.ne_zero, ?_, ?_,
    hβ, hβr, hφ⟩, rfl, rfl⟩
  · rw [← map_pow, Ne, ← map_one ι, ι.injective.eq_iff]; exact hs2
  · rw [← map_pow, ← map_one ι, ← map_sub, ← map_mul, inv_mul_cancel₀ hsub, map_one]

end CDCompact.U3FourInv
