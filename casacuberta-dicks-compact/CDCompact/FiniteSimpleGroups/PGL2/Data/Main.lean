/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.A4
import CDCompact.FiniteSimpleGroups.PSL2.Data.L2

/-!
# `L2Data` for `PGL₂(p^k)` (the PGL half of `RankOne.l2DataExt`)

**`CDCompact.l2DataPGLExt`**. The statement is
consumed only through [OS02, Lemma 6.1] for `p` odd and `q = p^k ≡ ±3 (8)` (`Prop64Perm`, and
`PGL₂(5)` in `Lemma63Main`), and `l2DataPGLExt` is stated for exactly these `q`.

For `F = GaloisField p k` the data are the subgroups of the `PGLTwo` library
(`CDCompact/Shared/GroupTheory/PGL2/`): `S` translations, `T` split torus, `B = G_∞`,
`N = N(T)`, `Tp` = stabilizer of `ω ∈ P¹(𝔽_{q²})`, `Np = N(Tp)`, and the subfield subgroups
`G0 j = PGL₂(𝔽_{p^j})`. New here: `PGLTwo.one_overgroups` (`K₁ = PGL₂(3)` has only nonsolvable
proper overgroups in `PGL₂(3^k)`, by `PGLTwo.dickson_conj`).
-/

open Matrix MulAction OnePoint
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PGLTwo

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- **`L2Data.G0_one_overgroups`** for `PGL₂(3^k)`: a subfield subgroup `PGL₂(3)` (order `24`)
has only nonsolvable proper overgroups. -/
theorem one_overgroups {k : ℕ} [Fact (Nat.Prime 3)] (hF : Fintype.card F = 3 ^ k)
    (h4 : 4 ≤ 3 ^ k) (K : Subfield F) [Fintype K] [DecidableEq K] (hK : Fintype.card K = 3)
    (H : Subgroup PGL(2, F)) (hlt : G0 K < H) : ¬ Group.IsSolvable H := by
  classical
  intro hsol
  have hG0 : Nat.card (G0 K) = 24 := by rw [card_G0, hK]; norm_num
  have hle := hlt.le
  have hdvd : 24 ∣ Nat.card H := hG0 ▸ Subgroup.card_dvd_of_le hle
  have hlt' : 24 < Nat.card H := hG0 ▸ Subgroup.card_lt_of_lt hlt
  have hk : k ≠ 0 := by rintro rfl; simp at h4
  have hq3 : 3 ≤ Fintype.card F := by rw [hF]; omega
  have hu := aff_one_one_mem_G0 K
  have hw := wl_mem_G0 K
  have h3H : 3 ∣ Nat.card H := (by norm_num : 3 ∣ 24).trans hdvd
  have h3Q : 3 ∣ 3 ^ k := dvd_pow_self 3 hk
  rcases dickson_conj hF h4 H with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ |
      ⟨j, hj1, -, ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩⟩
  · rw [conj_borel] at hg
    have h1 : (aff 1 1 : PGL(2, F)) • (g • (∞ : OnePoint F)) = g • ∞ := hg (hle hu)
    have h2 := eq_infty_of_aff_one_smul (one_ne_zero (α := F)) h1
    have h3 : wl F • (g • (∞ : OnePoint F)) = g • ∞ := hg (hle hw)
    rw [h2, wl_smul_infty] at h3
    exact coe_ne_infty 0 h3
  · have h3 := h3H.trans (Subgroup.card_dvd_of_le hg)
    rw [Subgroup.card_map_of_injective (MulEquiv.injective _), card_monomial hq3, hF] at h3
    omega
  · have h3 := h3H.trans (Subgroup.card_dvd_of_le hg)
    rw [Subgroup.card_map_of_injective (MulEquiv.injective _), card_nsNormalizer, hF] at h3
    omega
  · have h12 : Nat.card H = 12 := by
      rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup]; simp [Nat.factorial]
    omega
  · have h24 : Nat.card H = 24 := by
      rw [Nat.card_congr e.toEquiv, Nat.card_perm]; simp [Nat.factorial]
    omega
  · have h60 : Nat.card H = 60 := by
      rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup]; simp [Nat.factorial]
    omega
  · let := Fintype.ofFinite (GaloisField 3 j)
    by_cases hj : j = 1
    · subst hj
      have h := PSL2.card_PSL_galois 3 1 one_ne_zero
      rw [← Nat.card_congr e.toEquiv] at h
      rw [show Nat.gcd 2 (3 ^ 1 - 1) = 2 by norm_num,
        show 3 ^ 1 * (3 ^ (2 * 1) - 1) = 24 by norm_num] at h
      omega
    · have h9 : 4 ≤ Fintype.card (GaloisField 3 j) := by
        rw [GaloisField.fintype_card 3 j (by omega)]
        calc 4 ≤ 3 ^ 2 := by norm_num
          _ ≤ 3 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
      exact Group.not_isSolvable_of_mulEquiv e (PSL2.not_isSolvable_PSL _ h9) hsol
  · let := Fintype.ofFinite (GaloisField 3 j)
    by_cases hj : j = 1
    · subst hj
      have h := PSL2.card_PGL_of_card (GaloisField 3 1) (GaloisField.fintype_card 3 1 one_ne_zero)
      rw [← Nat.card_congr e.toEquiv] at h
      rw [show 3 ^ 1 * (3 ^ (2 * 1) - 1) = 24 by norm_num] at h
      omega
    · have h9 : 4 ≤ Fintype.card (GaloisField 3 j) := by
        rw [GaloisField.fintype_card 3 j (by omega)]
        calc 4 ≤ 3 ^ 2 := by norm_num
          _ ≤ 3 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
      exact Group.not_isSolvable_of_mulEquiv e (PSL2.not_isSolvable_PGL _ h9) hsol

end PGLTwo

namespace CDCompact

open PGLTwo RankOne

theorem subDelta_true (p k j : ℕ) : subDelta p k j true = 1 := by
  simp [subDelta, subIsPGL]

theorem l2Delta_true (q : ℕ) : l2Delta q true = 1 := rfl

section Galois

variable {p k : ℕ} [Fact p.Prime] [Fintype (GaloisField p k)] [DecidableEq (GaloisField p k)]

local notation "𝔽" => GaloisField p k

/-- `|𝔽_{p^j}| = p^j` as a `Fintype.card`. -/
theorem fcard_K (h4 : 4 ≤ p ^ k) {j : ℕ} (hj : 1 ≤ j) (hjk : j ∣ k)
    [Fintype (PSL2.subfieldPow (F := 𝔽) j)] :
    Fintype.card (PSL2.subfieldPow (F := 𝔽) j) = p ^ j := by
  rw [← Nat.card_eq_fintype_card]; exact card_K h4 hj hjk

theorem three_le_pow_of_odd (hp2 : p ≠ 2) {j : ℕ} (hj : 1 ≤ j) : 3 ≤ p ^ j := by
  have hp := (Fact.out : p.Prime).two_le
  have : 3 ≤ p := by omega
  calc 3 ≤ p := this
    _ = p ^ 1 := (pow_one p).symm
    _ ≤ p ^ j := Nat.pow_le_pow_right (by omega) hj

theorem two_ne_zero_subfield (hp2 : p ≠ 2) (j : ℕ) : (2 : PSL2.subfieldPow (F := 𝔽) j) ≠ 0 := by
  intro h
  have h' : (2 : 𝔽) = 0 := by
    have := congrArg (PSL2.subfieldPow (F := 𝔽) j).subtype h
    rwa [map_ofNat, map_zero] at this
  apply PSL2.two_ne_zero_of_ringChar (F := 𝔽) _ h'
  rwa [GaloisField.ringChar_eq]

/-- **`L2Data` for `PGL₂(p^k)`**, `p` odd, `p^k ≡ ±3 (8)`. -/
def l2DataPGL (hp2 : p ≠ 2) (h8 : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) (h4 : 4 ≤ p ^ k) :
    L2Data (PGL(2, 𝔽)) p k true := by
  classical
  have hF := card_F (p := p) (k := k) h4
  have hq3 : 3 ≤ Fintype.card 𝔽 := by rw [hF]; omega
  have hchar : ringChar 𝔽 = p := GaloisField.ringChar_eq p k
  exact
  { four_le := h4
    iso_psl := fun h => absurd h (by decide)
    iso_pgl := fun _ => ⟨MulEquiv.refl _⟩
    card_G := by
      rw [l2Delta_true, mul_one, PGLTwo.card_PGL, hF, ← pow_mul, mul_comm k 2]
    S := unipotent 𝔽
    T := splitTorus 𝔽
    B := borel 𝔽
    N := monomial 𝔽
    Tp := nsTorus 𝔽
    Np := nsNormalizer 𝔽
    card_S := by rw [card_unipotent, hF]
    card_T := by rw [l2Delta_true, mul_one, card_splitTorus, hF]
    card_B := by rw [l2Delta_true, mul_one, card_borel, hF]
    card_N := by rw [l2Delta_true, mul_one, card_monomial hq3, hF]
    card_Tp := by rw [l2Delta_true, mul_one, card_nsTorus, hF]
    card_Np := by rw [l2Delta_true, mul_one, card_nsNormalizer, hF]
    S_le_B := unipotent_le_borel
    T_le_B := splitTorus_le_borel
    T_le_N := splitTorus_le_monomial
    Tp_le_Np := nsTorus_le_nsNormalizer
    S_inf_T := unipotent_inf_splitTorus
    B_inf_N := borel_inf_monomial hq3
    T_cyclic := isCyclic_splitTorus
    Tp_cyclic := isCyclic_nsTorus
    normalizer_T := rfl
    normalizer_Tp := rfl
    B_coatom := isCoatom_borel
    borel_unique := fun H hp g g' hg hg' => PGLTwo.borel_unique (by rwa [hchar]) hg hg'
    torus_unique := fun H hH hHB hcop => PGLTwo.torus_unique hH hHB (by rwa [hchar])
    borel_even_normalizer := fun hp _ x hx _ _ =>
      PGLTwo.borel_even_normalizer (by rwa [hchar]) hx
    dickson := fun H => dickson_conj hF h4 H
    A4_one_class := fun h => absurd h (by decide)
    A4_le_S4 := fun _ _ H => by
      rintro ⟨e⟩
      exact exists_solvable_overgroup_A4 (hF ▸ h4) (by rw [hF]; exact h8) e
    G0 := fun j => PGLTwo.G0 (PSL2.subfieldPow (F := 𝔽) j)
    card_G0_T := fun j hj hjk => by
      letI := Fintype.ofFinite (PSL2.subfieldPow (F := 𝔽) j)
      rw [subDelta_true, mul_one, G0_inf_splitTorus, card_map_psi, card_splitTorus,
        fcard_K h4 hj hjk]
    card_G0_B := fun j hj hjk => by
      letI := Fintype.ofFinite (PSL2.subfieldPow (F := 𝔽) j)
      rw [subDelta_true, mul_one, G0_inf_borel, card_map_psi, card_borel, fcard_K h4 hj hjk]
    card_G0_N := fun j hj hjk => by
      letI := Fintype.ofFinite (PSL2.subfieldPow (F := 𝔽) j)
      have hK3 : 3 ≤ Fintype.card (PSL2.subfieldPow (F := 𝔽) j) := by
        rw [fcard_K h4 hj hjk]; exact three_le_pow_of_odd hp2 hj
      rw [subDelta_true, mul_one, G0_inf_monomial _ hK3 hq3, card_map_psi, card_monomial hK3,
        fcard_K h4 hj hjk]
    G0_B_coatom := fun j _ _ _ H h1 h2 => PGLTwo.G0_B_coatom _ h1 h2
    G0_T_max := fun j _ _ _ H h1 h2 => PGLTwo.G0_T_max _ (two_ne_zero_subfield hp2 j) h1 h2
    G0_normalizers := fun j hj hjk _ => by
      letI := Fintype.ofFinite (PSL2.subfieldPow (F := 𝔽) j)
      exact PGLTwo.G0_normalizers _ (by rw [fcard_K h4 hj hjk]; exact three_le_pow_of_odd hp2 hj)
    G0_one_overgroups := fun hp3 _ H hlt => by
      letI := Fintype.ofFinite (PSL2.subfieldPow (F := 𝔽) 1)
      haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
      exact PGLTwo.one_overgroups (k := k) (by rw [hF, hp3]) (by rw [← hp3]; exact h4) _
        (by rw [fcard_K h4 le_rfl (one_dvd k), hp3]; norm_num) H hlt
    card_G0 := fun j hj hjk => by
      letI := Fintype.ofFinite (PSL2.subfieldPow (F := 𝔽) j)
      rw [subDelta_true, mul_one, card_G0, fcard_K h4 hj hjk, ← pow_mul, mul_comm j 2]
    G0_nonsolvable := fun j hj hjk hj4 => by
      letI := Fintype.ofFinite (PSL2.subfieldPow (F := 𝔽) j)
      exact not_isSolvable_G0 _ (by rw [fcard_K h4 hj hjk]; exact hj4)
    B_solvable := isSolvable_borel
    N_solvable := isSolvable_monomial hq3
    overgroup := fun h => absurd h (by decide) }

end Galois

/-- **The PGL half of `RankOne.l2DataExt`**: `PGL₂(p^k)` carries `L2Data`
(Theorem A only), stated only for the `q = p^k` that are consumed: `p` odd and `q ≡ ±3 (8)`
([OS02, Lemma 6.1] via `Prop64Perm`, and `PGL₂(5)` in `Lemma63Main`). -/
theorem l2DataPGLExt :
    ∀ (p k : ℕ) [Fact p.Prime], p ≠ 2 → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) → 4 ≤ p ^ k →
      Nonempty (L2Data (PGL2 (GaloisField p k)) p k true) := by
  intro p k _ hp2 h8 h4
  classical
  let : Fintype (GaloisField p k) := Fintype.ofFinite _
  exact ⟨l2DataPGL hp2 h8 h4⟩

/-- **Both halves** (`l2DataPSLExt`, `l2DataPGLExt`): `L₂(p^k)` (`p^k ≥ 4`)
and `PGL₂(p^k)` (`p` odd, `p^k ≡ ±3 (8)`) carry `L2Data`. -/
theorem RankOne.l2DataExt :
    ∀ (p k : ℕ) [Fact p.Prime], 4 ≤ p ^ k →
      Nonempty (L2Data (PSL(2, GaloisField p k)) p k false) ∧
      (p ≠ 2 → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) →
        Nonempty (L2Data (PGL2 (GaloisField p k)) p k true)) :=
  fun p k _ h4 => ⟨l2DataPSLExt p k h4, fun hp h8 => l2DataPGLExt p k hp h8 h4⟩

end CDCompact

end
