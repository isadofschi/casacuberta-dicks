/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaMax
import CDCompact.OS.S6.U3EvenRep.GammaMaxExc
import CDCompact.Shared.GroupTheory.Subgroup.Maximal

/-!
# `U3EvenRep.gamma_max`

`x` of odd prime order `r`; the vertices of `Γ_x` are the even order coatoms containing `x`.

* **Case A** (`r ≠ 3`, `r ∣ q² − q + 1`): `r` divides none of `|M1|, |M2|, |M3|`, and
  `r ∤ (2^j)² − 1`; so every vertex is an automorphic image of some `M4 j` with `k/j ≠ 3`, hence a
  `G`-conjugate of `M4 j` (`M4_class`), with `r ∣ (2^j)³ + 1`. For `j ≠ j'`,
  `r ∣ (2^g)³ + 1 ∣ |U₃(2^g)|`, `g = gcd(j, j')`, so `M4 j ∼ M4 j'` in `Δ(MAX_{[2r]})/G` by (C6).
  All vertices are linked: `Γ_x` is complete (edges via `y = x`).
* **Case B** (otherwise): every vertex other than an exceptional `M₄` is linked to `M2` in
  `Δ(MAX_{[2r]})/G` (`gm_link_main`); an exceptional `M₄` is adjacent (via `y` of order `3`) to a
  vertex linked to `M2` (`gm_exc`). Path `M — W — W' — M'`.

Split off `FiniteSimpleGroups/U3/EvenRep/GammaMax.lean`, which keeps the group-theoretic lemmas
(no reference to [OS02] notions); this file has the steps that mention the graphs `Γ_x`, the
linking relations or the conditions of [OS02, Prop. 5.11].
-/

open Subgroup (card_conjugateBy conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep PSL2
open scoped MatrixGroups

set_option linter.unusedSectionVars false

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G] {k : ℕ}

/-! ### Case A: `r ∣ q² − q + 1`, `r ≠ 3` -/

/-- Case A, (C6): `M4 j ∼ M4 j'` in `Δ(MAX_{[2r]})/G` when `r ∣ (2^j)³ + 1`, `r ∣ (2^{j'})³ + 1`. -/
lemma gm_caseA_link (S : U3EvenStd G k) {r j j' : ℕ} (hr : r.Prime) (hr2 : r ≠ 2) (hr3 : r ≠ 3)
    (hj : IsU3SubIndex k j) (hj' : IsU3SubIndex k j') (h8 : r ∣ (2 ^ j) ^ 3 + 1)
    (h8' : r ∣ (2 ^ j') ^ 3 + 1) : GmLink (2 * r) (S.M4 j) (S.M4 j') := by
  by_cases hjj : j = j'
  · subst hjj; exact Relation.EqvGen.refl _
  have := Fact.mk hr
  obtain ⟨g0, hg0⟩ := S.M4_M4 j j' hj hj' hjj
  obtain ⟨g, hg⟩ : ∃ g, g = Nat.gcd j j' := ⟨_, rfl⟩
  rw [← hg] at hg0
  have hgpos : 0 < g := hg ▸ Nat.gcd_pos_of_pos_left _ (u3_subIndex_pos (std_k_ne_zero S) hj)
  obtain ⟨c, hcdef⟩ : ∃ c : ZMod r, c = 2 ^ 3 := ⟨_, rfl⟩
  have e : ∀ i : ℕ, ((2 : ZMod r) ^ i) ^ 3 = c ^ i := fun i => by
    rw [hcdef, ← pow_mul, ← pow_mul, mul_comm]
  have hc : ∀ i, r ∣ (2 ^ i) ^ 3 + 1 → c ^ i = -1 := by
    intro i h
    have := gm_natCast_eq_zero' (r := r) h
    push_cast at this
    rw [e] at this
    linear_combination this
  have hsq : ∀ i, c ^ i = -1 → c ^ (2 * i) = 1 := fun i h => by rw [pow_mul', h]; norm_num
  have h6 : c ^ (2 * g) = 1 := by
    rw [hg, ← Nat.gcd_mul_left]
    exact pow_gcd_eq_one.mpr ⟨hsq j (hc j h8), hsq j' (hc j' h8')⟩
  have hne : (1 : ZMod r) ≠ -1 := by
    intro h
    have h2 : ((2 : ℕ) : ZMod r) = 0 := by push_cast; linear_combination h
    exact hr2 ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp (gm_natCast_eq_zero h2))
  have hcg : c ^ g = -1 := by
    have h2' : c ^ g * c ^ g = 1 := by rw [← pow_add, ← two_mul]; exact h6
    rcases mul_self_eq_one_iff.mp h2' with h | h
    · exfalso; apply hne
      obtain ⟨m, hm⟩ := Nat.gcd_dvd_left j j'
      rw [← hg] at hm
      calc (1 : ZMod r) = (c ^ g) ^ m := by rw [h, one_pow]
        _ = c ^ j := by rw [← pow_mul, ← hm]
        _ = -1 := hc j h8
    · exact h
  have hr8 : r ∣ (2 ^ g) ^ 3 + 1 := by
    apply gm_natCast_eq_zero
    push_cast
    rw [e]
    linear_combination hcg
  set K := S.M4 j ⊓ conjugateBy g0 (S.M4 j') with hK
  have hrK : r ∣ Nat.card K :=
    u3_dvd_of_mul_u3d ((Nat.coprime_primes hr Nat.prime_three).mpr hr3)
      ((dvd_mul_of_dvd_right hr8 _).trans hg0)
  have h2K : 2 ∣ Nat.card K :=
    u3_dvd_of_mul_u3d (by norm_num)
      ((dvd_mul_of_dvd_left (dvd_mul_of_dvd_left
        (dvd_pow (dvd_pow_self 2 hgpos.ne') three_ne_zero) _) _).trans hg0)
  have h2rK : 2 * r ∣ Nat.card K :=
    Nat.Coprime.mul_dvd_of_dvd_of_dvd (gm_coprime_two hr hr2) h2K hrK
  have hM4' : S.M4 j' ≠ ⊤ := (S.M4_coatom j' hj').1
  have h2rM : 2 * r ∣ Nat.card (S.M4 j') := by
    rw [← card_conjugateBy g0]; exact h2rK.trans (Subgroup.card_dvd_of_le inf_le_right)
  exact gm_link_trans
    (gm_link_common (S.M4_coatom j hj).1 (gm_conjS_ne_top g0 hM4') inf_le_left inf_le_right h2rK)
    (gm_link_symm (gm_link_conj hM4' h2rM g0))

/-- Case A: any two vertices are linked in `Δ(MAX_{[2r]})/G`. -/
lemma gm_caseA_linked (S : U3EvenStd G k) {x : G} {r : ℕ} (hr : r.Prime) (hxr : orderOf x = r)
    (hr3 : r ≠ 3) (hA : r ∣ (2 ^ k) ^ 2 - 2 ^ k + 1) {M M' : Subgroup G} (hM : IsCoatom M)
    (hMe : Even (Nat.card M)) (hxM : x ∈ M) (hM' : IsCoatom M') (hM'e : Even (Nat.card M'))
    (hxM' : x ∈ M') : GmLink (2 * r) M M' := by
  obtain ⟨hr2, -, -⟩ := gm_caseA_arith (rb_k_pos S) hr hr3 hA
  have h2r : ∀ {j : ℕ} {g : G}, IsU3SubIndex k j → x ∈ conjugateBy g (S.M4 j) →
      2 * r ∣ Nat.card (S.M4 j) := by
    intro j g hj hx
    have h1 : r ∣ Nat.card (S.M4 j) := by
      rw [← card_conjugateBy g, ← hxr]; exact Subgroup.orderOf_dvd_natCard _ hx
    exact Nat.Coprime.mul_dvd_of_dvd_of_dvd (gm_coprime_two hr hr2)
      (even_iff_two_dvd.mp (even_card_M4 S hj)) h1
  obtain ⟨j, hj, h8, g, rfl⟩ := gm_caseA_vertex S hr hxr hr3 hA hM hMe hxM
  obtain ⟨j', hj', h8', g', rfl⟩ := gm_caseA_vertex S hr hxr hr3 hA hM' hM'e hxM'
  exact gm_link_trans (gm_link_symm (gm_link_conj (S.M4_coatom j hj).1 (h2r hj hxM) g))
    (gm_link_trans (gm_caseA_link S hr hr2 hr3 hj hj' h8 h8')
      (gm_link_conj (S.M4_coatom j' hj').1 (h2r hj' hxM') g'))

/-! ### Case B -/

/-- Case B: every vertex `V` is `V` itself or adjacent (via `y` of order `3`) to a vertex `W`
linked to `M2` in `Δ(MAX_{[2r]})/G`. -/
lemma gm_vertex_B (S : U3EvenStd G k) {x : G} {r : ℕ} (hr : r.Prime)
    (hr2 : r ≠ 2) (hxr : orderOf x = r) (hB : ¬ r ∣ (2 ^ k) ^ 2 - 2 ^ k + 1 ∨ r = 3)
    {V : Subgroup G} (hV : IsCoatom V) (hVe : Even (Nat.card V)) (hxV : x ∈ V) :
    ∃ W : Subgroup G, IsCoatom W ∧ Even (Nat.card W) ∧ x ∈ W ∧ GmLink (2 * r) W S.M2 ∧
      (W = V ∨ ∃ y ∈ V ⊓ W, orderOf y = 3 ∧ GmLink 6 V W) := by
  have hrV : r ∣ Nat.card V := hxr ▸ Subgroup.orderOf_dvd_natCard V hxV
  by_cases h4 : ∀ j, IsU3SubIndex k j → ∀ σ : G ≃* G, V.map σ.toMonoidHom = S.M4 j →
      r ∣ (2 ^ j) ^ 2 - 1
  · exact ⟨V, hV, hVe, hxV, gm_link_main S hr hr2 hV hrV (gm_not_M5_of_even S hVe) h4,
      Or.inl rfl⟩
  · obtain ⟨j, hj, σ, hσ, hrj⟩ : ∃ j, IsU3SubIndex k j ∧ ∃ σ : G ≃* G,
        V.map σ.toMonoidHom = S.M4 j ∧ ¬ r ∣ (2 ^ j) ^ 2 - 1 := by
      by_contra hc
      exact h4 fun j hj σ hσ => by_contra fun hd => hc ⟨j, hj, σ, hσ, hd⟩
    have hB' : ¬ r ∣ (2 ^ k) ^ 2 - 2 ^ k + 1 := by
      rcases hB with hB | rfl
      · exact hB
      · exact absurd (gm_three_dvd_sq_sub j) hrj
    obtain ⟨W, hW, hWe, hxW, hl, y, hy, hy3, hl6⟩ :=
      gm_exc S hr hr2 hxr hB' hV hxV hj σ hσ hrj
    exact ⟨W, hW, hWe, hxW, hl, Or.inr ⟨y, hy, hy3, hl6⟩⟩

/-! ### `gamma_max` -/

/-- **`U3EvenRep.gamma_max`**: (1♮) for `F = MAX`. -/
theorem gamma_max_of (S : RankOne.U3EvenStd G k) :
    U3GammaConn {H : Subgroup G | H ≠ ⊤} := by
  intro x hxp hxo M M' hM hMe hxM hM' hM'e hxM'
  have hMc := Subgroup.maximal_ne_top_iff.mp hM
  have hM'c := Subgroup.maximal_ne_top_iff.mp hM'
  have hr2 : orderOf x ≠ 2 := fun h => by
    rw [h] at hxo; exact (Nat.not_odd_iff_even.mpr even_two) hxo
  show Relation.ReflTransGen (GmStep x) M M'
  by_cases hA : orderOf x ∣ (2 ^ k) ^ 2 - 2 ^ k + 1 ∧ orderOf x ≠ 3
  · exact Relation.ReflTransGen.single (gm_step hM'c hM'e hxM' hxM hxM' hxp
      (gm_caseA_linked S hxp rfl hA.2 hA.1 hMc hMe hxM hM'c hM'e hxM'))
  · have hB : ¬ orderOf x ∣ (2 ^ k) ^ 2 - 2 ^ k + 1 ∨ orderOf x = 3 := by
      rcases not_and_or.mp hA with h | h
      · exact Or.inl h
      · exact Or.inr (not_not.mp h)
    obtain ⟨W, hW, hWe, hxW, hlW, hWM⟩ := gm_vertex_B S hxp hr2 rfl hB hMc hMe hxM
    obtain ⟨W', hW', hW'e, hxW', hlW', hW'M'⟩ := gm_vertex_B S hxp hr2 rfl hB hM'c hM'e hxM'
    have h1 : Relation.ReflTransGen (GmStep x) M W := by
      rcases hWM with rfl | ⟨y, ⟨hyM, hyW⟩, hy3, hl⟩
      · exact Relation.ReflTransGen.refl
      · refine Relation.ReflTransGen.single (gm_step hW hWe hxW hyM hyW ?_ ?_)
        · rw [hy3]; exact Nat.prime_three
        · rw [hy3]; exact hl
    have h2 : GmStep x W W' :=
      gm_step hW' hW'e hxW' hxW hxW' hxp (gm_link_trans hlW (gm_link_symm hlW'))
    have h3 : Relation.ReflTransGen (GmStep x) W' M' := by
      rcases hW'M' with rfl | ⟨y, ⟨hyM, hyW⟩, hy3, hl⟩
      · exact Relation.ReflTransGen.refl
      · refine Relation.ReflTransGen.single (gm_step hM'c hM'e hxM' hyW hyM ?_ ?_)
        · rw [hy3]; exact Nat.prime_three
        · rw [hy3]; exact gm_link_symm hl
    exact h1.trans (Relation.ReflTransGen.head h2 h3)

end CDCompact.U3EvenRep
