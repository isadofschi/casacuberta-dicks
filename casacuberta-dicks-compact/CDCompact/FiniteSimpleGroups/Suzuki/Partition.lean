/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Tori

/-!
# `Sz(q)`: the partition into Sylow `2`-subgroups and tori

`G` is a finite group with `IsSz f G`. Every nonidentity element lies in a Sylow `2`-subgroup
`P` (`2`-elements), in a two-point stabilizer `tor P P' = N(P) ⊓ N(P')` (odd elements with a
fixed point), or in an anisotropic torus (fixed-point-free elements), and in exactly one subgroup
of exactly one of these kinds.

Main results (namespace `CDCompact.Suzuki.Ovoid`):
* `exists_tor_of_odd_fix`: an odd element `≠ 1` fixing `P` fixes a second point `P'` and lies in
  `tor P P'`;
* `mem_partition`: the trichotomy; `partition_unique_*`: exclusivity (by orders and fixed
  points); `mem_cj_plus_or_minus` (fixed-point-free elements lie in a conjugate of `A₊` or `A₋`);
* `card_covA_plus`, `card_covA_minus`: the numbers of elements conjugate into `A₊^#`, `A₋^#`:
  `4 N₊ = q²(q-1)(q²-q+r)`, `4 N₋ = q²(q-1)(q²-q-r)` ([Sz, Prop. 16]);
* `exists_le_of_partition`: a generic Frobenius-type counting lemma (a subgroup `K` covered by
  a conjugation-stable TI family of subgroups that are self-normalizing in `K` lies in one of
  them);
* **`odd_subgroup_le`**: a subgroup of odd order is trivial, or lies in some `tor P P'`, or in an
  anisotropic torus.
-/

open Subgroup (conjugateBy)
open Subgroup MulAction
open CDCompact.Suzuki.Points (nz tor mem_nz le_nz tor_comm cj_tor smul_ne_smul)

set_option linter.unusedSectionVars false

namespace CDCompact.Suzuki.Ovoid

variable {G : Type} [Group G] [Finite G] {f : ℕ}

/-! ### The three kinds of elements -/

theorem exists_sylow_of_twoPow {g : G} {k : ℕ} (hk : orderOf g = 2 ^ k) :
    ∃ Q : Sylow 2 G, g ∈ Q := by
  have : IsPGroup 2 (zpowers g) := IsPGroup.of_card (by rw [Nat.card_zpowers, hk])
  obtain ⟨Q, hQ⟩ := this.exists_le_sylow
  exact ⟨Q, hQ (mem_zpowers g)⟩

/-- An odd element `g ≠ 1` with a fixed point `P` fixes a second point `P'`. -/
theorem exists_tor_of_odd_fix (hG : CFSG.Quasithin.IsSz f G) {g : G} (h1 : g ≠ 1)
    (hodd : Odd (orderOf g)) {P : Sylow 2 G} (hP : g • P = P) :
    ∃ P' : Sylow 2 G, P' ≠ P ∧ g ∈ tor P P' := by
  have hord1 : orderOf g ≠ 1 := fun h => h1 (orderOf_eq_one_iff.mp h)
  obtain ⟨p, hp, hpg⟩ : ∃ p, p.Prime ∧ p ∣ orderOf g :=
    ⟨_, Nat.minFac_prime hord1, Nat.minFac_dvd _⟩
  have hord := orderOf_pow_div hpg
  have hhP : g ^ (orderOf g / p) • P = P := by
    have : g ∈ stabilizer G P := hP
    exact pow_mem this _
  have hc : Commute g (g ^ (orderOf g / p)) := Commute.self_pow g _
  generalize g ^ (orderOf g / p) = h at hord hhP hc
  have hh1 : h ≠ 1 := by intro e; rw [e, orderOf_one] at hord; exact hp.one_lt.ne hord
  have hp2 : p ≠ 2 := by
    rintro e
    exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr (e ▸ hpg))
  rcases prime_dvd_cases hG hp (hpg.trans (orderOf_dvd_natCard g)) hp2 with hq | hq
  · exact absurd hhP (fpf_of_prime hG hp hord hq P)
  · have h2 := card_fix_eq_two_of_prime hG hp hord hq
    have hnt : Nontrivial {Q : Sylow 2 G // h • Q = Q} :=
      Finite.one_lt_card_iff_nontrivial.mp (by omega)
    obtain ⟨⟨P', hP'⟩, hne⟩ := exists_ne (⟨P, hhP⟩ : {Q : Sylow 2 G // h • Q = Q})
    have hne' : P' ≠ P := fun e => hne (Subtype.ext e)
    have hgP' : g • P' = P' := fix_of_commute hc hP hhP (by omega) hP'
    exact ⟨P', hne', mem_nz.mpr hP, mem_nz.mpr hgP'⟩

/-- **The partition** ([Sz, §§ 6–10]): a nonidentity element lies in a Sylow `2`-subgroup, in a
two-point stabilizer, or in an anisotropic torus. -/
theorem mem_partition (hG : CFSG.Quasithin.IsSz f G) {g : G} (h1 : g ≠ 1) :
    (∃ Q : Sylow 2 G, g ∈ Q) ∨ (∃ P P' : Sylow 2 G, P ≠ P' ∧ g ∈ tor P P') ∨
      (∃ A : Subgroup G, IsAniso A ∧ g ∈ A) := by
  rcases twoPow_or_odd hG g with ⟨k, hk⟩ | hodd
  · exact Or.inl (exists_sylow_of_twoPow hk)
  · by_cases hf : IsFPF g
    · exact Or.inr (Or.inr ⟨_, isAniso_centralizer hf, mem_centralizer_singleton.mpr rfl⟩)
    · simp only [IsFPF, not_forall, not_not] at hf
      obtain ⟨P, hP⟩ := hf
      obtain ⟨P', hne, hmem⟩ := exists_tor_of_odd_fix hG h1 hodd hP
      exact Or.inr (Or.inl ⟨P, P', hne.symm, hmem⟩)

theorem odd_card_tor (hG : CFSG.Quasithin.IsSz f G) {P P' : Sylow 2 G} (hne : P ≠ P') :
    Odd (Nat.card (tor P P')) := by
  rw [CDCompact.Suzuki.Points.card_tor (torusData hG) hne]
  have := not_two_dvd_q1 hG
  exact Nat.odd_iff.mpr (by omega)

theorem eq_one_of_mem_sylow_of_odd {Q : Sylow 2 G} {H : Subgroup G} (hH : Odd (Nat.card H))
    {g : G} (hgQ : g ∈ Q) (hgH : g ∈ H) : g = 1 := by
  obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp Q.isPGroup) ⟨g, hgQ⟩
  rw [Subgroup.orderOf_mk] at hk
  have hd : orderOf g ∣ Nat.card H := by
    rw [← Subgroup.orderOf_mk g hgH]; exact orderOf_dvd_natCard _
  rw [hk] at hd
  have hk0 : k = 0 := by
    rcases k with _ | k
    · rfl
    · exact absurd ((dvd_pow_self 2 (Nat.succ_ne_zero k)).trans hd)
        (Nat.not_even_iff_odd.mpr hH ∘ even_iff_two_dvd.mpr)
  rw [hk0, pow_zero] at hk
  exact orderOf_eq_one_iff.mp hk

/-- Exclusivity: a `2`-element is in no two-point stabilizer. -/
theorem partition_unique_sylow_tor (hG : CFSG.Quasithin.IsSz f G) {Q : Sylow 2 G}
    {P P' : Sylow 2 G} (hne : P ≠ P') {g : G} (hgQ : g ∈ Q) (hgT : g ∈ tor P P') : g = 1 :=
  eq_one_of_mem_sylow_of_odd (odd_card_tor hG hne) hgQ hgT

/-- Exclusivity: a `2`-element is in no anisotropic torus. -/
theorem partition_unique_sylow_aniso (hG : CFSG.Quasithin.IsSz f G) {Q : Sylow 2 G}
    {A : Subgroup G} (hA : IsAniso A) {g : G} (hgQ : g ∈ Q) (hgA : g ∈ A) : g = 1 :=
  eq_one_of_mem_sylow_of_odd (hA.odd_card hG) hgQ hgA

/-- Exclusivity: an element of a two-point stabilizer is in no anisotropic torus. -/
theorem partition_unique_tor_aniso (hG : CFSG.Quasithin.IsSz f G) {P P' : Sylow 2 G}
    {A : Subgroup G} (hA : IsAniso A) {g : G} (hgT : g ∈ tor P P') (hgA : g ∈ A) : g = 1 := by
  by_contra h1
  exact hA.fpf hG hgA h1 P (mem_nz.mp hgT.1)

/-- Uniqueness of the Sylow `2`-subgroup through a nonidentity `2`-element (TI). -/
theorem partition_unique_sylow (hG : CFSG.Quasithin.IsSz f G) {Q Q' : Sylow 2 G} {g : G}
    (hg : g ∈ Q) (hg' : g ∈ Q') (h1 : g ≠ 1) : Q = Q' := by
  by_contra hne
  have := CDCompact.Suzuki.Points.inf_eq_bot (torusData hG) (Ne.symm hne)
  exact h1 ((Subgroup.mem_bot).mp (this ▸ ⟨hg, hg'⟩))

/-- Uniqueness of the two-point stabilizer through a nonidentity element. -/
theorem partition_unique_tor (hG : CFSG.Quasithin.IsSz f G) {P P' R R' : Sylow 2 G}
    (hne : P ≠ P') (hne' : R ≠ R') {g : G} (hg : g ∈ tor P P') (hg' : g ∈ tor R R')
    (h1 : g ≠ 1) : tor P P' = tor R R' := by
  have T := torusData hG
  have hR := CDCompact.Suzuki.Points.eq_or_eq_of_fix T hne hg h1 (mem_nz.mp hg'.1)
  have hR' := CDCompact.Suzuki.Points.eq_or_eq_of_fix T hne hg h1 (mem_nz.mp hg'.2)
  rcases hR with rfl | rfl <;> rcases hR' with rfl | rfl
  · exact absurd rfl hne'
  · rfl
  · exact tor_comm _ _
  · exact absurd rfl hne'

variable {n : ℕ}

/-- Fixed-point-free elements lie in a conjugate of `A₊` or of `A₋`. -/
theorem mem_cj_plus_or_minus {Ap Am : Subgroup G}
    (hcl : ∀ A, IsAniso A → (∃ x, A = conjugateBy x Ap) ∨ (∃ x, A = conjugateBy x Am)) {g : G} (hg : IsFPF g) :
    (∃ x, g ∈ conjugateBy x Ap) ∨ (∃ x, g ∈ conjugateBy x Am) := by
  have hgg : g ∈ centralizer ({g} : Set G) := mem_centralizer_singleton.mpr rfl
  rcases hcl _ (isAniso_centralizer hg) with ⟨x, hx⟩ | ⟨x, hx⟩
  · exact Or.inl ⟨x, hx ▸ hgg⟩
  · exact Or.inr ⟨x, hx ▸ hgg⟩

/-- Exclusivity: conjugates of `A₊` and `A₋` meet trivially (coprime orders). -/
theorem partition_unique_plus_minus {Ap Am : Subgroup G}
    (hp : Nat.card Ap = 2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1)
    (hm : Nat.card Am = 2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1) {x y g : G} (hx : g ∈ conjugateBy x Ap)
    (hy : g ∈ conjugateBy y Am) : g = 1 := by
  have d1 : orderOf g ∣ Nat.card Ap := by
    rw [← card_cnj x Ap, ← Subgroup.orderOf_mk g hx]; exact orderOf_dvd_natCard _
  have d2 : orderOf g ∣ Nat.card Am := by
    rw [← card_cnj y Am, ← Subgroup.orderOf_mk g hy]; exact orderOf_dvd_natCard _
  rw [hp] at d1; rw [hm] at d2
  have := Nat.dvd_one.mp ((coprime_plus_minus n).gcd_eq_one ▸ Nat.dvd_gcd d1 d2)
  exact orderOf_eq_one_iff.mp this

/-! ### The counts `N₊`, `N₋` -/

theorem rq_le (n : ℕ) : 2 ^ (n + 1) ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)

theorem rr_eq (n : ℕ) : 2 ^ (n + 1) * 2 ^ (n + 1) = 2 * 2 ^ (2 * n + 1) := by
  rw [← pow_add, ← pow_succ']; congr 1; ring

theorem plus_minus_mul (n : ℕ) : (2 ^ (2 * n + 1)) ^ 2 + 1 =
    (2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1) * (2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1) := by
  have hrq := rq_le n
  have hrr := rr_eq n
  zify [hrq]; nlinarith [hrr]

theorem ncard_covA_mul (hG : CFSG.Quasithin.IsSz (2 * n + 1) G) {A : Subgroup G}
    (hA : IsAniso A) {a a' : ℕ} (ha : Nat.card A = a) (hq : (2 ^ (2 * n + 1)) ^ 2 + 1 = a * a') :
    4 * (covA A).ncard = a' * ((2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1)) * (a - 1) := by
  have h := hA.ncard_covA_eq hG
  rw [hA.relIndex_eq_four hG, card_eq hG, ha, hq] at h
  have hpos : 0 < a := ha ▸ Nat.card_pos
  apply Nat.eq_of_mul_eq_mul_left hpos
  calc a * (4 * (covA A).ncard) = (covA A).ncard * (4 * a) := by ring
    _ = _ := h
    _ = _ := by ring

/-- `4 N₊ = q²(q-1)(q² - q + r)` for an anisotropic torus of order `q + r + 1`. -/
theorem card_covA_plus (hG : CFSG.Quasithin.IsSz (2 * n + 1) G) {A : Subgroup G}
    (hA : IsAniso A) (hp : Nat.card A = 2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1) :
    4 * (covA A).ncard = (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) *
      ((2 ^ (2 * n + 1)) ^ 2 - 2 ^ (2 * n + 1) + 2 ^ (n + 1)) := by
  rw [ncard_covA_mul hG hA hp (plus_minus_mul n)]
  have hrq := rq_le n
  have hrr := rr_eq n
  have : 2 ^ (2 * n + 1) ≤ (2 ^ (2 * n + 1)) ^ 2 := Nat.le_self_pow (by norm_num) _
  have hs : (2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1) * (2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1 - 1) =
      (2 ^ (2 * n + 1)) ^ 2 - 2 ^ (2 * n + 1) + 2 ^ (n + 1) := by
    zify [hrq, this]; push_cast; nlinarith [hrr]
  rw [← hs]; ring

/-- `4 N₋ = q²(q-1)(q² - q - r)` for an anisotropic torus of order `q - r + 1`. -/
theorem card_covA_minus (hG : CFSG.Quasithin.IsSz (2 * n + 1) G) {A : Subgroup G}
    (hA : IsAniso A) (hm : Nat.card A = 2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1) :
    4 * (covA A).ncard = (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) *
      ((2 ^ (2 * n + 1)) ^ 2 - 2 ^ (2 * n + 1) - 2 ^ (n + 1)) := by
  rw [ncard_covA_mul hG hA hm ((plus_minus_mul n).trans (mul_comm _ _))]
  have hrq := rq_le n
  have hrr := rr_eq n
  have h8 := eight_le_q hG
  have h1 : 2 ^ (2 * n + 1) + 2 ^ (n + 1) ≤ (2 ^ (2 * n + 1)) ^ 2 := by nlinarith
  have h2 : 2 ^ (2 * n + 1) ≤ (2 ^ (2 * n + 1)) ^ 2 := Nat.le_self_pow (by norm_num) _
  have h4 : 2 ^ (n + 1) ≤ (2 ^ (2 * n + 1)) ^ 2 - 2 ^ (2 * n + 1) := by omega
  have h3 : 1 ≤ 2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1 := by omega
  have hs : (2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1) * (2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1 - 1) =
      (2 ^ (2 * n + 1)) ^ 2 - 2 ^ (2 * n + 1) - 2 ^ (n + 1) := by
    zify [hrq, h1, h2, h3, h4]; nlinarith [hrr]
  rw [← hs]; ring

/-! ### A Frobenius-type counting lemma -/

theorem cov_subset (K Y : Subgroup G) : cov K Y ⊆ (K : Set G) \ {1} := by
  rintro _ ⟨x, hx, a, -, haK, ha1, rfl⟩
  refine ⟨mul_mem (mul_mem hx haK) (inv_mem hx), fun h => ha1 ?_⟩
  have h' : x * a * x⁻¹ = 1 := h
  have : a = x⁻¹ * (x * a * x⁻¹) * x := by group
  rw [this, h']; group

theorem cov_count (K Y : Subgroup G)
    (hTI : ∀ a ∈ Y, a ∈ K → a ≠ 1 → ∀ x ∈ K, x * a * x⁻¹ ∈ Y → x ∈ normalizer (Y : Set G))
    (hsn : ∀ x ∈ K, x ∈ normalizer (Y : Set G) → x ∈ Y) (hK : ¬ K ≤ Y) {k : G} (hk : k ∈ K)
    (hkY : k ∈ Y) (hk1 : k ≠ 1) :
    ∃ i, (cov K Y).ncard + i = Nat.card K ∧ 2 ≤ i ∧ 2 * i ≤ Nat.card K := by
  have h := card_cov_mul K Y hTI
  have hNY : K ⊓ normalizer (Y : Set G) = Y ⊓ K :=
    le_antisymm (fun x hx => ⟨hsn x hx.1 hx.2, hx.1⟩) (fun x hx => ⟨hx.2, le_normalizer hx.1⟩)
  rw [hNY, Nat.card_coe_set_eq] at h
  obtain ⟨i, hi⟩ := card_dvd_of_le (inf_le_right : Y ⊓ K ≤ K)
  have hy2 : 2 ≤ Nat.card ↥(Y ⊓ K) := by
    have : Nontrivial ↥(Y ⊓ K) :=
      nontrivial_of_ne ⟨k, hkY, hk⟩ 1 (fun e => hk1 (congrArg Subtype.val e))
    exact Finite.one_lt_card_iff_nontrivial.mpr this
  have hlt : Nat.card ↥(Y ⊓ K) < Nat.card K := by
    refine lt_of_le_of_ne (Nat.le_of_dvd Nat.card_pos ⟨i, hi⟩) fun e => hK ?_
    have := Subgroup.eq_of_le_of_card_ge (inf_le_right : Y ⊓ K ≤ K) e.symm.le
    rw [← this]; exact inf_le_left
  have hi2 : 2 ≤ i := by
    by_contra hc
    interval_cases i <;> simp_all
  refine ⟨i, ?_, hi2, ?_⟩
  · generalize Nat.card ↥(Y ⊓ K) = y at *
    rw [hi] at h ⊢
    obtain ⟨y', rfl⟩ : ∃ y', y = y' + 1 := ⟨y - 1, by omega⟩
    rw [Nat.add_sub_cancel] at h
    have : (cov K Y).ncard * (y' + 1) = (i * y' + i - i) * (y' + 1) := by
      rw [h]; rw [Nat.add_sub_cancel]; ring
    have := Nat.eq_of_mul_eq_mul_right (by omega) this
    rw [this, Nat.add_sub_cancel]
    nlinarith
  · rw [hi]; nlinarith

/-- **A Frobenius-type counting lemma.** If the nonidentity elements of `K` are covered by a
family `Fam` of subgroups which is stable under conjugation by `K`, TI on `K`, and
self-normalizing in `K`, then `K` lies in a member of `Fam` (or is trivial). -/
theorem exists_le_of_partition (K : Subgroup G) (Fam : Set (Subgroup G))
    (hcov : ∀ k ∈ K, k ≠ 1 → ∃ Y ∈ Fam, k ∈ Y)
    (hconj : ∀ Y ∈ Fam, ∀ x ∈ K, conjugateBy x Y ∈ Fam)
    (hTI : ∀ Y ∈ Fam, ∀ Y' ∈ Fam, ∀ y ∈ K, y ∈ Y → y ∈ Y' → y ≠ 1 → Y = Y')
    (hsn : ∀ Y ∈ Fam, ∀ x ∈ K, x ∈ normalizer (Y : Set G) → x ∈ Y) :
    K = ⊥ ∨ ∃ Y ∈ Fam, K ≤ Y := by
  by_contra hcon
  push Not at hcon
  obtain ⟨hKb, hKY⟩ := hcon
  have hTI' : ∀ Y ∈ Fam, ∀ a ∈ Y, a ∈ K → a ≠ 1 → ∀ x ∈ K, x * a * x⁻¹ ∈ Y →
      x ∈ normalizer (Y : Set G) := by
    intro Y hY a haY haK ha1 x hx hxa
    apply mem_normalizer_of_cnj_eq
    have hne : x * a * x⁻¹ ≠ 1 := by
      intro h; apply ha1
      have : a = x⁻¹ * (x * a * x⁻¹) * x := by group
      rw [this, h]; group
    exact hTI _ (hconj Y hY x hx) Y hY _ (mul_mem (mul_mem hx haK) (inv_mem hx))
      (mem_cnj.mpr (by simpa [mul_assoc] using haY)) hxa hne
  obtain ⟨⟨k₁, hk₁⟩, hk₁1⟩ := (ne_bot_iff_exists_ne_one).mp hKb
  have hk₁1' : k₁ ≠ 1 := fun e => hk₁1 (Subtype.ext e)
  obtain ⟨Y₁, hY₁, hk₁Y⟩ := hcov k₁ hk₁ hk₁1'
  obtain ⟨i₁, hc₁, hi₁, hi₁'⟩ := cov_count K Y₁ (hTI' Y₁ hY₁) (hsn Y₁ hY₁) (hKY Y₁ hY₁) hk₁
    hk₁Y hk₁1'
  have hK1 : ((K : Set G) \ {1}).ncard = Nat.card K - 1 := by
    rw [Set.ncard_sdiff_singleton_of_mem (one_mem K), ← Nat.card_coe_set_eq]; rfl
  obtain ⟨k₂, ⟨hk₂K, hk₂1⟩, hk₂c⟩ : ∃ k₂ ∈ (K : Set G) \ {1}, k₂ ∉ cov K Y₁ := by
    by_contra hc
    push Not at hc
    have := Set.ncard_le_ncard (fun z hz => hc z hz)
    omega
  have hk₂1' : k₂ ≠ 1 := hk₂1
  obtain ⟨Y₂, hY₂, hk₂Y⟩ := hcov k₂ hk₂K hk₂1'
  obtain ⟨i₂, hc₂, hi₂, hi₂'⟩ := cov_count K Y₂ (hTI' Y₂ hY₂) (hsn Y₂ hY₂) (hKY Y₂ hY₂) hk₂K
    hk₂Y hk₂1'
  have hdisj : Disjoint (cov K Y₁) (cov K Y₂) := by
    rw [Set.disjoint_left]
    rintro z ⟨x₁, hx₁, a₁, ha₁Y, ha₁K, ha₁1, rfl⟩ ⟨x₂, hx₂, a₂, ha₂Y, ha₂K, ha₂1, hz⟩
    apply hk₂c
    set x := x₂⁻¹ * x₁ with hxdef
    have hxK : x ∈ K := mul_mem (inv_mem hx₂) hx₁
    have hxa : x * a₁ * x⁻¹ = a₂ := by
      rw [hxdef]
      calc x₂⁻¹ * x₁ * a₁ * (x₂⁻¹ * x₁)⁻¹ = x₂⁻¹ * (x₁ * a₁ * x₁⁻¹) * x₂ := by group
        _ = a₂ := by rw [hz]; group
    have hmem : a₂ ∈ conjugateBy x Y₁ := mem_cnj.mpr (by rw [← hxa]; simpa [mul_assoc] using ha₁Y)
    have heq := hTI _ (hconj Y₁ hY₁ x hxK) Y₂ hY₂ a₂ ha₂K hmem ha₂Y ha₂1
    rw [← heq, mem_cnj] at hk₂Y
    refine ⟨x, hxK, x⁻¹ * k₂ * x, hk₂Y, mul_mem (mul_mem (inv_mem hxK) hk₂K) hxK, ?_, by group⟩
    intro h; apply hk₂1'
    have : k₂ = x * (x⁻¹ * k₂ * x) * x⁻¹ := by group
    rw [this, h]; group
  have hU := Set.ncard_le_ncard (Set.union_subset (cov_subset K Y₁) (cov_subset K Y₂))
  rw [Set.ncard_union_eq hdisj, hK1] at hU
  omega

/-! ### Subgroups of odd order -/

theorem pow_four_mem_of_mem_normalizer (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) {x : G} (hx : x ∈ normalizer (A : Set G)) : x ^ 4 ∈ A := by
  have : (A.subgroupOf (normalizer (A : Set G))).Normal := normal_in_normalizer
  have h := pow_index_mem (A.subgroupOf (normalizer (A : Set G))) ⟨x, hx⟩
  have hi : (A.subgroupOf (normalizer (A : Set G))).index = 4 := hA.relIndex_eq_four hG
  rw [hi, mem_subgroupOf] at h
  simpa using h

/-- **Subgroups of odd order** ([Sz, Thm 9]): a subgroup of odd order is trivial, or lies in a
two-point stabilizer `tor P P'`, or in an anisotropic torus. -/
theorem odd_subgroup_le (hG : CFSG.Quasithin.IsSz f G) {W : Subgroup G}
    (hW : Odd (Nat.card W)) :
    W = ⊥ ∨ (∃ P P' : Sylow 2 G, P ≠ P' ∧ W ≤ tor P P') ∨ (∃ A, IsAniso A ∧ W ≤ A) := by
  have T := torusData hG
  have hq3 : 3 ≤ 2 ^ f := by have := eight_le_q hG; omega
  have hoddW : ∀ w ∈ W, Odd (orderOf w) := fun w hw => by
    have : orderOf w ∣ Nat.card W := by
      rw [← Subgroup.orderOf_mk w hw]; exact orderOf_dvd_natCard _
    exact Odd.of_dvd_nat hW this
  let Fam : Set (Subgroup G) :=
    {Y | (∃ P P' : Sylow 2 G, P ≠ P' ∧ Y = tor P P') ∨ IsAniso Y}
  have key := exists_le_of_partition W Fam ?_ ?_ ?_ ?_
  · rcases key with h | ⟨Y, hY | hY, hWY⟩
    · exact Or.inl h
    · obtain ⟨P, P', hne, rfl⟩ := hY
      exact Or.inr (Or.inl ⟨P, P', hne, hWY⟩)
    · exact Or.inr (Or.inr ⟨Y, hY, hWY⟩)
  · intro k hk hk1
    rcases mem_partition hG hk1 with ⟨Q, hQ⟩ | ⟨P, P', hne, hPP⟩ | ⟨A, hA, hkA⟩
    · exact absurd (eq_one_of_mem_sylow_of_odd hW hQ hk) hk1
    · exact ⟨_, Or.inl ⟨P, P', hne, rfl⟩, hPP⟩
    · exact ⟨A, Or.inr hA, hkA⟩
  · rintro Y (⟨P, P', hne, rfl⟩ | hY) x -
    · exact Or.inl ⟨x • P, x • P', smul_ne_smul hne, cj_tor x P P'⟩
    · exact Or.inr (hY.conj x)
  · rintro Y (⟨P, P', hne, rfl⟩ | hY) Y' (⟨R, R', hne', rfl⟩ | hY') y - hy hy' hy1
    · exact partition_unique_tor hG hne hne' hy hy' hy1
    · exact absurd (partition_unique_tor_aniso hG hY' hy hy') hy1
    · exact absurd (partition_unique_tor_aniso hG hY hy' hy) hy1
    · exact hY.eq_of_mem hG hY' hy hy' hy1
  · rintro Y (⟨P, P', hne, rfl⟩ | hY) x hxW hxN
    · rcases (CDCompact.Suzuki.Points.mem_normalizer_tor_iff T hq3 hne).mp hxN with
        ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact ⟨mem_nz.mpr h1, mem_nz.mpr h2⟩
      · exfalso
        have hsq : (x ^ 2) • P = P := by rw [sq, mul_smul, h1, h2]
        exact hne ((smul_eq_of_sq_smul_eq (hoddW x hxW) hsq).symm.trans h1)
    · have h4 := pow_four_mem_of_mem_normalizer hG hY hxN
      have hx := hoddW x hxW
      have hx2 : Odd (orderOf (x ^ 2)) := by
        rw [orderOf_pow' _ (by norm_num : 2 ≠ 0)]
        exact Odd.of_dvd_nat hx (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left _ _))
      have m1 := CDCompact.Suzuki.Points.mem_zpowers_sq_of_odd hx
      have m2 := CDCompact.Suzuki.Points.mem_zpowers_sq_of_odd hx2
      rw [← pow_mul] at m2
      have : zpowers x ≤ Y := by
        rw [zpowers_le]
        exact (zpowers_le.mpr ((zpowers_le.mpr h4) m2)) m1
      exact this (mem_zpowers x)

end CDCompact.Suzuki.Ovoid
