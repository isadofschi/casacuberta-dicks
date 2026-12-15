/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaMaxEdges
import CDCompact.OS.S6.U3EvenRep.Cond2
import CDCompact.Shared.GroupTheory.Subgroup.Maximal

/-!
# `gamma_max`, part 1: the class graph of the coatoms

For `F = MAX = {H ≠ ⊤}` and `n = 2p` (`p` an odd prime), the linking relation `U3Linked F n`
(`GmLink n`) contains:

* `M1 ∼ M2` via `M2C ⊔ (M2L ⊓ M1^g)` (C1), whenever `p ∣ |M1|` (`gm_link_M1`);
* `M3 ∼ M2` via `M3 ⊓ M2^g` of order `2(q+1)²/d` (C2), whenever `p ∣ |M3|` and (`p ≠ 3` or `k`
  odd) (`gm_link_M3`);
* `M ∼ M2` for an automorphic image `M` of `M4 j` via `L₀ ≅ L₂(2^j)` (C4), whenever
  `p ∣ (2^j)² − 1` (`gm_link_M4`).

`gm_link_main'` assembles these for an arbitrary coatom (the `M3`-case with `p = 3`, `k` even, is
an input here; it is proved in `GammaMaxSix`). Also: the edge relation `GmStep` of `U3GammaConn`.

Split off `FiniteSimpleGroups/U3/EvenRep/GammaMaxEdges.lean`, which keeps the group-theoretic lemmas
(no reference to [OS02] notions); this file has the steps that mention the graphs `Γ_x`, the
linking relations or the conditions of [OS02, Prop. 5.11].
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono)
open TauCeti CDCompact.RankOne CDCompact.ReeRep PSL2
open scoped MatrixGroups

set_option linter.unusedSectionVars false

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G]

/-! ### The linking relation -/

/-- The linking relation `U3Linked MAX n`. -/
abbrev GmLink (n : ℕ) (A B : Subgroup G) : Prop := U3Linked {H : Subgroup G | H ≠ ⊤} n A B

lemma gm_link_symm {n : ℕ} {A B : Subgroup G} (h : GmLink n A B) : GmLink n B A :=
  Relation.EqvGen.symm _ _ h

lemma gm_link_trans {n : ℕ} {A B C : Subgroup G} (h1 : GmLink n A B) (h2 : GmLink n B C) :
    GmLink n A C :=
  Relation.EqvGen.trans _ _ _ h1 h2

lemma gm_link_le {n : ℕ} {A B : Subgroup G} (hle : A ≤ B) (hB : B ≠ ⊤) (hn : n ∣ Nat.card A) :
    GmLink n A B :=
  Relation.EqvGen.rel _ _ ⟨⟨gm_ne_top_of_le hle hB, hn⟩,
    ⟨hB, hn.trans (Subgroup.card_dvd_of_le hle)⟩, Or.inl hle⟩

lemma gm_link_common {n : ℕ} {A B K : Subgroup G} (hA : A ≠ ⊤) (hB : B ≠ ⊤) (hKA : K ≤ A)
    (hKB : K ≤ B) (hn : n ∣ Nat.card K) : GmLink n A B :=
  gm_link_trans (gm_link_symm (gm_link_le hKA hA hn)) (gm_link_le hKB hB hn)

lemma gm_link_conj {n : ℕ} {A : Subgroup G} (hA : A ≠ ⊤) (hn : n ∣ Nat.card A) (g : G) :
    GmLink n A (conjugateBy g A) :=
  Relation.EqvGen.rel _ _ ⟨⟨hA, hn⟩, ⟨gm_conjS_ne_top g hA, by rwa [card_conjugateBy]⟩,
    Or.inr ⟨g, rfl⟩⟩

/-! ### The edge relation of `U3GammaConn` -/

/-- The edge relation of `U3GammaConn MAX` at `x`. -/
abbrev GmStep (x : G) (A B : Subgroup G) : Prop :=
  Maximal (· ∈ {H : Subgroup G | H ≠ ⊤}) B ∧ Even (Nat.card B) ∧ x ∈ B ∧
    ∃ y ∈ A ⊓ B, (orderOf y).Prime ∧
      (orderOf y = 2 ∨ U3Linked {H : Subgroup G | H ≠ ⊤} (2 * orderOf y) A B)

lemma gm_step {x y : G} {A B : Subgroup G} (hB : IsCoatom B) (hBe : Even (Nat.card B))
    (hxB : x ∈ B) (hyA : y ∈ A) (hyB : y ∈ B) (hp : (orderOf y).Prime)
    (hl : GmLink (2 * orderOf y) A B) : GmStep x A B :=
  ⟨Subgroup.maximal_ne_top_iff.mpr hB, hBe, hxB, y, ⟨hyA, hyB⟩, hp, Or.inr hl⟩

variable {k : ℕ}

/-! ### The edges of the class graph -/

/-- **(C1)** `M1 ∼ M2` in `Δ(MAX_{[2p]})/G` for every odd prime `p ∣ |M1|`. -/
theorem gm_link_M1 (S : U3EvenStd G k) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hpM : p ∣ Nat.card S.M1) : GmLink (2 * p) S.M1 S.M2 := by
  obtain ⟨g, hC, hL⟩ := S.M1_M2
  set K := S.M2C ⊔ (S.M2L ⊓ conjugateBy g S.M1) with hK
  have hK2 : K ≤ S.M2 := sup_le S.M2C_le (inf_le_left.trans S.M2L_le)
  have hK1 : K ≤ conjugateBy g S.M1 := sup_le hC inf_le_right
  have hdC : Nat.card S.M2C ∣ Nat.card K := Subgroup.card_dvd_of_le le_sup_left
  have hdL : 2 ^ k * (2 ^ k - 1) ∣ Nat.card K := hL ▸ Subgroup.card_dvd_of_le le_sup_right
  have h2 : 2 ∣ Nat.card K :=
    (dvd_mul_of_dvd_left (dvd_pow_self 2 (std_k_ne_zero S)) _).trans hdL
  have hpK : p ∣ Nat.card K := by
    rw [gm_card_M1_eq S] at hpM
    rcases (Nat.Prime.dvd_mul hp).mp hpM with h | h
    · rcases (Nat.Prime.dvd_mul hp).mp h with h | h
      · exact absurd (rb_prime_dvd_two_pow hp (hp.dvd_of_dvd_pow h)) hp2
      · exact (dvd_mul_of_dvd_right h _).trans hdL
    · exact h.trans hdC
  have h2p : 2 * p ∣ Nat.card K := Nat.Coprime.mul_dvd_of_dvd_of_dvd (gm_coprime_two hp hp2) h2 hpK
  have hM1 : S.M1 ≠ ⊤ := S.M1_coatom.1
  have h2pM1 : 2 * p ∣ Nat.card S.M1 := by
    rw [← card_conjugateBy g]; exact h2p.trans (Subgroup.card_dvd_of_le hK1)
  exact gm_link_trans (gm_link_conj hM1 h2pM1 g)
    (gm_link_common (gm_conjS_ne_top g hM1) S.M2_coatom.1 hK1 hK2 h2p)

/-- **(C2)** `M3 ∼ M2` in `Δ(MAX_{[2p]})/G` for every odd prime `p ∣ |M3|`, unless `p = 3` and `k`
is even. -/
theorem gm_link_M3 (S : U3EvenStd G k) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hpM : p ∣ Nat.card S.M3) (h3 : p ≠ 3 ∨ Odd k) : GmLink (2 * p) S.M3 S.M2 := by
  obtain ⟨g, hg⟩ := S.M3_M2
  set K := S.M3 ⊓ conjugateBy g S.M2 with hK
  have hM3K : Nat.card S.M3 = 3 * Nat.card K := by
    apply u3_eq_of_mul_u3d (q := 2 ^ k)
    rw [S.card_M3, mul_assoc, hg]; ring
  have h2 : 2 ∣ Nat.card K := even_iff_two_dvd.mp (u3_even_of_mul_u3d hg (even_two_mul _))
  have hpK : p ∣ Nat.card K := by
    by_cases hp3 : p = 3
    · subst hp3
      have hk : ¬ Even k := by
        rcases h3 with h | h
        · exact absurd rfl h
        · exact Nat.not_even_iff_odd.mpr h
      have h3q := u3_three_dvd_succ (Nat.not_even_iff_odd.mp hk)
      have hd : u3d (2 ^ k) = 3 := (u3_d_eq_three_iff _).mpr h3q
      obtain ⟨m, hm⟩ := h3q
      rw [hd, hm] at hg
      refine ⟨2 * m ^ 2, Nat.eq_of_mul_eq_mul_right (by norm_num : 0 < 3) ?_⟩
      rw [hg]; ring
    · rw [hM3K] at hpM
      exact ((Nat.Prime.dvd_mul hp).mp hpM).resolve_left
        (fun h => hp3 (gm_prime_ne_three_of_dvd_three hp h))
  have h2p : 2 * p ∣ Nat.card K := Nat.Coprime.mul_dvd_of_dvd_of_dvd (gm_coprime_two hp hp2) h2 hpK
  have hM2 : S.M2 ≠ ⊤ := S.M2_coatom.1
  have h2pM2 : 2 * p ∣ Nat.card S.M2 := by
    rw [← card_conjugateBy g]; exact h2p.trans (Subgroup.card_dvd_of_le inf_le_right)
  exact gm_link_trans
    (gm_link_common S.M3_coatom.1 (gm_conjS_ne_top g hM2) inf_le_left inf_le_right h2p)
    (gm_link_symm (gm_link_conj hM2 h2pM2 g))

/-- **(C4)** an automorphic image `V` of `M4 j` is linked to `M2` in `Δ(MAX_{[2p]})/G` for every
odd prime `p ∣ (2^j)² − 1` (via `L₀ ≅ L₂(2^j)`). -/
theorem gm_link_M4 (S : U3EvenStd G k) {p j : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hj : IsU3SubIndex k j) {V : Subgroup G} (hV : IsCoatom V) (σ : G ≃* G)
    (hσ : V.map σ.toMonoidHom = S.M4 j) (hpj : p ∣ (2 ^ j) ^ 2 - 1) :
    GmLink (2 * p) V S.M2 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hj0 : 0 < j := u3_subIndex_pos (std_k_ne_zero S) hj
  obtain ⟨g0, L0, hL0, ⟨eL⟩⟩ := S.M4_M2 j hj
  obtain ⟨g1, hg1⟩ := map_aut_conj_M2 S σ.symm g0
  set L1 := L0.map σ.symm.toMonoidHom with hL1
  have hL1M : L1 ≤ V := by
    intro x hx
    rw [hL1, Subgroup.mem_map_equiv, MulEquiv.symm_symm] at hx
    have h1 : σ x ∈ V.map σ.toMonoidHom := hσ ▸ (hL0 hx).1
    rw [Subgroup.mem_map_equiv, MulEquiv.symm_apply_apply] at h1
    exact h1
  have hL1M2 : L1 ≤ conjugateBy g1 S.M2 := by
    rw [← hg1]
    exact Subgroup.map_mono (hL0.trans (inf_le_right.trans (conjugateBy_mono S.M2L_le)))
  have hcard : Nat.card L1 = 2 ^ j * ((2 ^ j) ^ 2 - 1) := by
    rw [hL1, Subgroup.card_map_of_injective (MulEquiv.injective _), Nat.card_congr eL.toEquiv, gm_card_PSL j hj0.ne']
  have h2 : 2 ∣ Nat.card L1 := hcard ▸ dvd_mul_of_dvd_left (dvd_pow_self 2 hj0.ne') _
  have hpL : p ∣ Nat.card L1 := hcard ▸ dvd_mul_of_dvd_right hpj _
  have h2p : 2 * p ∣ Nat.card L1 :=
    Nat.Coprime.mul_dvd_of_dvd_of_dvd (gm_coprime_two hp hp2) h2 hpL
  have hM2 : S.M2 ≠ ⊤ := S.M2_coatom.1
  have h2pM2 : 2 * p ∣ Nat.card S.M2 := by
    rw [← card_conjugateBy g1]; exact h2p.trans (Subgroup.card_dvd_of_le hL1M2)
  exact gm_link_trans (gm_link_common hV.1 (gm_conjS_ne_top g1 hM2) hL1M hL1M2 h2p)
    (gm_link_symm (gm_link_conj hM2 h2pM2 g1))

/-- **The class graph**: a coatom `V` with `p ∣ |V|` (`p` an odd prime) which is not a conjugate
of `M5` is linked to `M2` in `Δ(MAX_{[2p]})/G`, given the `M3`-edge and, for automorphic images
of `M4 j`, `p ∣ (2^j)² − 1`. -/
theorem gm_link_main' (S : U3EvenStd G k) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    {V : Subgroup G} (hV : IsCoatom V) (hpV : p ∣ Nat.card V) (h5 : ¬ ∃ g, V = conjugateBy g S.M5)
    (h3 : (∃ g, V = conjugateBy g S.M3) → GmLink (2 * p) S.M3 S.M2)
    (h4 : ∀ j, IsU3SubIndex k j → ∀ σ : G ≃* G, V.map σ.toMonoidHom = S.M4 j →
      p ∣ (2 ^ j) ^ 2 - 1) :
    GmLink (2 * p) V S.M2 := by
  have h2p : 2 * p ∣ Nat.card V := Nat.Coprime.mul_dvd_of_dvd_of_dvd (gm_coprime_two hp hp2)
    (even_iff_two_dvd.mp (gm_even_of_coatom S hV h5)) hpV
  rcases S.max_cover V hV with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | h | ⟨j, hj, σ, hσ⟩
  · rw [card_conjugateBy] at h2p hpV
    exact gm_link_trans (gm_link_symm (gm_link_conj S.M1_coatom.1 h2p g))
      (gm_link_M1 S hp hp2 hpV)
  · rw [card_conjugateBy] at h2p
    exact gm_link_symm (gm_link_conj S.M2_coatom.1 h2p g)
  · rw [card_conjugateBy] at h2p
    exact gm_link_trans (gm_link_symm (gm_link_conj S.M3_coatom.1 h2p g)) (h3 ⟨g, rfl⟩)
  · exact absurd h h5
  · exact gm_link_M4 S hp hp2 hj hV σ hσ (h4 j hj σ hσ)

end CDCompact.U3EvenRep
