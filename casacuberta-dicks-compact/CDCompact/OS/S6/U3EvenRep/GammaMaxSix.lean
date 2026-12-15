/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaMaxSix
import CDCompact.OS.S6.U3EvenRep.GammaMaxEdges

/-!
# `gamma_max`, part 2: `M3 ∼ M2` in `Δ(MAX_{[6]})/G` for `k` even (replaces (C3))

The natural argument uses (C3) `6 ∣ |M3 ∩ M2^g|` for `k` even, which is not a `U3EvenStd` clause. We
derive the weaker statement `M3 ∼ M2` in `Δ(MAX_{[6]})/G` (`gm_link_six`), which is all that is
used:

* (Frattini, `gm_frattini`) for `y ∈ M3` of order `3` (`k` even, so `3 ∤ |T₃|`), some `n ∈ M3` of
  even order normalizes `⟨y⟩`;
* (`gm_core_six`) `C_G(y)` lies in no conjugate of `M3` containing `y`: by Sylow
  (`3 ∤ |G : M2| = q²(q² − q + 1)`) `y ∈ M2^g`; if `C_G(y) ≤ M3^h` then `C = M2C^g ≤ M3^h`,
  hence `C ≤ T₃^h` (`gcd(q+1, 6) = 1`), hence `T₃^h ≤ C_G(C) = M2^g` (L0), and
  `P = T₃^h ⟨y⟩ ≤ M2^g` has odd order `3(q+1)²`; but an odd order subgroup of `C × L₂(q)` has
  order at most `|C| (q+1) = (q+1)²` (odd order subgroups of `L₂(q)` lie in a torus);
* so a coatom `W ⊇ N_G(⟨y⟩)` is not a conjugate of `M3` (nor of `M5`, being even), and
  `M3 ∼ W ∼ M2` (`6 ∣ |M3 ∩ W|`, and `gm_link_main'` for `W`).

Split off `FiniteSimpleGroups/U3/EvenRep/GammaMaxSix.lean`, which keeps the group-theoretic lemmas
(no reference to [OS02] notions); this file has the steps that mention the graphs `Γ_x`, the
linking relations or the conditions of [OS02, Prop. 5.11].
-/

open Subgroup (card_conjugateBy conjugateBy mem_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep PSL2
open scoped MatrixGroups

set_option linter.unusedSectionVars false

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G] {k : ℕ}

/-! ### `M3 ∼ M2` in `Δ(MAX_{[6]})/G` for `k` even -/

/-- **(C3) replacement** (`k` even): `M3 ∼ M2` in `Δ(MAX_{[6]})/G`. -/
theorem gm_link_six (S : U3EvenStd G k) (hk : Even k) : GmLink 6 S.M3 S.M2 := by
  have := std_finite S
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hd := u3_d_even hk
  have h3M : 3 ∣ Nat.card S.M3 := by
    have h := S.card_M3; rw [hd, mul_one] at h; rw [h]
    exact dvd_mul_of_dvd_left (by norm_num) _
  obtain ⟨y0, hy0⟩ := exists_prime_orderOf_dvd_card' (G := S.M3) 3 h3M
  have hy3 : orderOf (y0 : G) = 3 := by rw [Subgroup.orderOf_coe]; exact hy0
  obtain ⟨n, hnM3, hnN, hn2⟩ := gm_frattini S hk y0.2 hy3
  have hZt : Subgroup.zpowers (y0 : G) ≠ ⊤ :=
    gm_ne_top_of_le (Subgroup.zpowers_le.mpr y0.2) S.M3_coatom.1
  have hZb : Subgroup.zpowers (y0 : G) ≠ ⊥ := gm_zpowers_ne_bot (by rw [hy3]; norm_num)
  obtain ⟨W, hW, hNW⟩ := (eq_top_or_exists_le_coatom (Subgroup.normalizer (Subgroup.zpowers (y0 : G) : Set G))).resolve_left
    (gm_nrm_ne_top S hZb hZt)
  have hyW : (y0 : G) ∈ W := hNW (Subgroup.le_normalizer (Subgroup.mem_zpowers _))
  have hnW : n ∈ W := hNW hnN
  have hW3 : ¬ ∃ h, W = conjugateBy h S.M3 := by
    rintro ⟨h, rfl⟩
    have hP : IsPGroup 3 (Subgroup.zpowers (y0 : G)) :=
      IsPGroup.zpowers_of_pow_eq_one _ (by rw [← hy3, pow_orderOf_eq_one])
    obtain ⟨g, hg⟩ := u3_exists_conj_of_not_dvd_index (M := S.M2) (gm_not_three_dvd_index_M2 S hk) hP
    have hyo : orderOf (g⁻¹ * (y0 : G) * g) = 3 := by
      have e := orderOf_conj g⁻¹ (y0 : G)
      rw [inv_inv] at e
      rw [e, hy3]
    refine gm_core_six S hk (y := g⁻¹ * y0 * g) (h := g⁻¹ * h)
      (mem_conjugateBy.mp (hg (Subgroup.mem_zpowers _))) hyo ?_ ?_
    · rw [mem_conjugateBy]
      have := mem_conjugateBy.mp hyW
      convert this using 1
      group
    · intro c hc
      have hc' : (g * c * g⁻¹) * (y0 : G) = (y0 : G) * (g * c * g⁻¹) := by
        calc (g * c * g⁻¹) * (y0 : G) = g * (c * (g⁻¹ * y0 * g)) * g⁻¹ := by group
          _ = g * ((g⁻¹ * y0 * g) * c) * g⁻¹ := by rw [hc]
          _ = _ := by group
      have := mem_conjugateBy.mp (hNW (Subgroup.mem_normalizer_zpowers_of_commute hc'))
      rw [mem_conjugateBy]
      convert this using 1
      group
  have hW5 : ¬ ∃ h, W = conjugateBy h S.M5 := by
    rintro ⟨h, rfl⟩
    have h2 : 2 ∣ Nat.card (conjugateBy h S.M5) := hn2.trans (Subgroup.orderOf_dvd_natCard _ hnW)
    rw [card_conjugateBy] at h2
    exact Nat.not_even_iff_odd.mpr (odd_card_M5 S) (even_iff_two_dvd.mpr h2)
  have h3MW : 3 ∣ Nat.card ↥(S.M3 ⊓ W) :=
    hy3 ▸ Subgroup.orderOf_dvd_natCard _ (show (y0 : G) ∈ S.M3 ⊓ W from ⟨y0.2, hyW⟩)
  have h2MW : 2 ∣ Nat.card ↥(S.M3 ⊓ W) :=
    hn2.trans (Subgroup.orderOf_dvd_natCard _ (show n ∈ S.M3 ⊓ W from ⟨hnM3, hnW⟩))
  have h6 : 2 * 3 ∣ Nat.card ↥(S.M3 ⊓ W) :=
    Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num) h2MW h3MW
  have h3W : 3 ∣ Nat.card W := hy3 ▸ Subgroup.orderOf_dvd_natCard _ hyW
  have hlW : GmLink (2 * 3) W S.M2 :=
    gm_link_main' S Nat.prime_three (by norm_num) hW h3W hW5 (fun h => absurd h hW3)
      (fun j _ _ _ => gm_three_dvd_sq_sub j)
  exact gm_link_trans (gm_link_common S.M3_coatom.1 hW.1 inf_le_left inf_le_right h6) hlW

/-- `M3 ∼ M2` in `Δ(MAX_{[2p]})/G` for every odd prime `p ∣ |M3|`. -/
theorem gm_link_M3_all (S : U3EvenStd G k) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hpM : p ∣ Nat.card S.M3) : GmLink (2 * p) S.M3 S.M2 := by
  by_cases h : p ≠ 3 ∨ Odd k
  · exact gm_link_M3 S hp hp2 hpM h
  · obtain ⟨hp3, hk⟩ := not_or.mp h
    rw [not_not] at hp3
    subst hp3
    exact gm_link_six S (Nat.not_odd_iff_even.mp hk)

/-- **The class graph**: a coatom `V` with `p ∣ |V|` (`p` an odd prime), not a conjugate of `M5`,
is linked to `M2` in `Δ(MAX_{[2p]})/G` provided `p ∣ (2^j)² − 1` whenever `V` is an automorphic
image of `M4 j`. -/
theorem gm_link_main (S : U3EvenStd G k) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    {V : Subgroup G} (hV : IsCoatom V) (hpV : p ∣ Nat.card V) (h5 : ¬ ∃ g, V = conjugateBy g S.M5)
    (h4 : ∀ j, IsU3SubIndex k j → ∀ σ : G ≃* G, V.map σ.toMonoidHom = S.M4 j →
      p ∣ (2 ^ j) ^ 2 - 1) :
    GmLink (2 * p) V S.M2 :=
  gm_link_main' S hp hp2 hV hpV h5
    (fun ⟨g, hg⟩ => gm_link_M3_all S hp hp2 (by rw [← card_conjugateBy g, ← hg]; exact hpV)) h4

end CDCompact.U3EvenRep
