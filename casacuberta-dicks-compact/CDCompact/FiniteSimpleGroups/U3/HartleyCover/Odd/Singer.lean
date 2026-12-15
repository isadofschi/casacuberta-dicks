/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Diag
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.SingerL
import CDCompact.Shared.GroupTheory.Subgroup.Commute

/-!
# (N-a): the Singer case

`singerCase`: an elementary abelian `p`-subgroup `E ≠ 1` (`p ≠ 3`) inside a conjugate `g M5CE g⁻¹`
of the Singer cycle has `N_G(E) = g M5E g⁻¹` (used in `oddNormalizerListed`, `Odd/Main.lean`).

* `M5E` normalizes every subgroup of the cyclic `M5CE` (`M5E_le_normalizer`), so
  `g M5E g⁻¹ ≤ N(E)`.
* `p ∣ q² − q + 1`, `p ≠ 3`, so `p ∤ [G : M5C]`; `E` lies in a conjugate of the explicit Singer
  cycle `sgM5C` of `GF(2^{6k}) ⊃ K` (Sylow), and `normalizer_le_sgM5` (`SingerL.lean`) bounds
  `|N(E)| ≤ |sgM5| = |M5E|`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_le_normalizer_conjugateBy le_conjugateBy_iff normalizer_conjugateBy_le_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

section Conj

variable {G : Type} [Group G]

theorem sg_isPGroup {p : ℕ} {E : Subgroup G} (h : IsElemAbelian p E) : IsPGroup p E :=
  fun x => ⟨1, Subtype.ext (by simpa using h.pow x x.2)⟩

theorem sg_dvd_card [Finite G] {p : ℕ} {E : Subgroup G} (h : IsElemAbelian p E) (hE : E ≠ ⊥) :
    p ∣ Nat.card E := by
  haveI : Fact p.Prime := ⟨h.prime⟩
  obtain ⟨n, hn⟩ := (sg_isPGroup h).exists_card_eq
  rcases n with _ | n
  · exact absurd (Subgroup.card_eq_one.mp (by rw [hn, pow_zero])) hE
  · rw [hn, pow_succ]; exact dvd_mul_left _ _

end Conj

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

/-- `M5E` normalizes every subgroup of `M5CE`. -/
theorem M5E_le_normalizer {E₀ : Subgroup (PSUJ K 2 k)} (h : E₀ ≤ M5CE K k hF hk) :
    M5E K k hF hk ≤ Subgroup.normalizer (E₀ : Set (PSUJ K 2 k)) := by
  have hs := singer_spec hF hk
  have hcomm : ∀ a ∈ M5CE K k hF hk, ∀ b ∈ M5CE K k hF hk, a * b = b * a :=
    fun a ha b hb => Subgroup.mul_comm_of_isCyclic (M5CE_cyclic hF hk) ha hb
  rw [M5E, Subgroup.map_le_iff_le_comap]
  apply sup_le
  · intro s hsS
    rw [Subgroup.mem_comap, Subgroup.mem_normalizer_iff]
    have hsM : proj K 2 k s ∈ M5CE K k hF hk := ⟨s, hsS, rfl⟩
    intro e
    constructor
    · intro he
      rw [hcomm _ hsM e (h he), mul_inv_cancel_right]; exact he
    · intro he
      have heM : e ∈ M5CE K k hF hk := by
        have := (M5CE K k hF hk).mul_mem ((M5CE K k hF hk).mul_mem
          ((M5CE K k hF hk).inv_mem hsM) (h he)) hsM
        simpa [mul_assoc] using this
      rwa [hcomm _ hsM e heM, mul_inv_cancel_right] at he
  · rw [Subgroup.zpowers_le, Subgroup.mem_comap]
    apply Subgroup.mem_normalizer_of_conj_mem_of_pow_three_mem
    · intro e he
      obtain ⟨s, hsS, rfl⟩ := h he
      rw [← map_inv, ← map_mul, ← map_mul, hs.2.2.2.1 s hsS, map_pow]
      exact pow_mem he _
    · rw [← map_pow, QuotientGroup.mk'_apply, (QuotientGroup.eq_one_iff _).2 hs.2.2.2.2.1]
      exact one_mem _

include hF hk in
/-- **(N-a)**: an elementary abelian `p`-subgroup `E ≠ 1` (`p ≠ 3`) inside a conjugate of the
Singer cycle `M5CE` has a listed normalizer. -/
theorem singerCase (p : ℕ) (E : Subgroup (PSUJ K 2 k)) (g : PSUJ K 2 k)
    (hEA : IsElemAbelian p E) (hp3 : p ≠ 3) (hE : E ≠ ⊥)
    (hEg : E ≤ conjugateBy g (M5CE K k hF hk)) :
    Listed hF hk (Subgroup.normalizer (E : Set (PSUJ K 2 k))) := by
  haveI : Fact p.Prime := ⟨hEA.prime⟩
  -- `g M5E g⁻¹ ≤ N(E)`
  have hlow : conjugateBy g (M5E K k hF hk) ≤ Subgroup.normalizer (E : Set (PSUJ K 2 k)) := by
    have := conjugateBy_le_normalizer_conjugateBy g (M5E_le_normalizer hF hk (le_conjugateBy_iff.1 hEg))
    rwa [conjugateBy_conjugateBy_inv] at this
  -- arithmetic: `p ∣ q² − q + 1`, `p ∤ 2(q² − 1)`
  obtain ⟨h1, h2, h3⟩ := q_facts k
  have hpn : p ∣ (2 ^ k) ^ 2 - 2 ^ k + 1 := by
    rw [← card_M5CE hF hk]
    refine Dvd.dvd.mul_right ((sg_dvd_card hEA hE).trans ?_) _
    rw [← card_conjugateBy g (M5CE K k hF hk)]
    exact Subgroup.card_dvd_of_le hEg
  have hr : ((2 : ZMod p) ^ k) ^ 2 - 2 ^ k + 1 = 0 := by
    have := (ZMod.natCast_eq_zero_iff _ p).2 hpn
    push_cast [h3] at this
    exact this
  have hp2 : p ≠ 2 := by
    rintro rfl
    have h0 : (2 : ZMod 2) = 0 := rfl
    rw [h0, zero_pow (by omega)] at hr
    norm_num at hr
  have hr1 : (2 : ZMod p) ^ k ≠ 1 := by
    intro h'; rw [h'] at hr; norm_num at hr
  have hr2 : (2 : ZMod p) ^ k ≠ -1 := by
    intro h'
    rw [h'] at hr
    have h3' : ((3 : ℕ) : ZMod p) = 0 := by
      push_cast; linear_combination hr
    rw [ZMod.natCast_eq_zero_iff] at h3'
    exact hp3 ((Nat.prime_dvd_prime_iff_eq hEA.prime Nat.prime_three).mp h3')
  -- the model `L = GF(2^{6k}) ⊃ K`
  let L := GaloisField 2 (6 * k)
  have hk1 := one_le_k hF
  have hLc : Nat.card L = (2 ^ (3 * k)) ^ 2 := by
    rw [GaloisField.card _ _ (by omega), ← pow_mul]; ring_nf
  have hsub : Nat.card (fixF L (2 * k)) = 2 ^ (2 * k) :=
    card_fixF (k := 3 * k) hLc ⟨3, by ring⟩
  classical
  have := Fintype.ofFinite (fixF L (2 * k))
  have := Fintype.ofFinite K
  let e : fixF L (2 * k) ≃+* K := FiniteField.ringEquivOfCardEq (by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, hsub, hF, ← pow_mul, mul_comm])
  let ι : K →+* L := (fixF L (2 * k)).subtype.comp e.symm.toRingHom
  letI : Algebra K L := ι.toAlgebra
  have := Fintype.ofFinite L
  have hL : Module.finrank K L = 3 := by
    have h := Module.card_eq_pow_finrank (K := K) (V := L)
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, hLc, hF, ← pow_mul, ← pow_mul,
      ← pow_mul] at h
    have h2 := Nat.pow_right_injective (le_refl 2) h
    have : 2 * k * 3 = 2 * k * Module.finrank K L := by linarith
    exact (Nat.eq_of_mul_eq_mul_left (by omega) this).symm
  set hU := unitaryFieldData hF hk1
  -- `p ∤ [G : sgM5C]`
  have hidx : ¬ p ∣ (sgM5C K hL hU).index := by
    have hi : (sgM5C K hL hU).index = (2 ^ k) ^ 3 * ((2 ^ k) ^ 2 - 1) * (2 ^ k + 1) := by
      have h := index_mul_card hF hk (card_sgM5C hL hU hk)
      have hpos : 0 < (2 ^ k) ^ 2 - 2 ^ k + 1 := by omega
      apply Nat.eq_of_mul_eq_mul_right hpos
      rw [h]
      zify [h1, h2, h3]
      ring
    rw [hi]
    apply not_dvd_of_zmod
    push_cast [h2]
    have hr0 : ((2 ^ k : ℕ) : ZMod p) ≠ 0 := two_pow_ne_zero_zmod hp2 k
    push_cast at hr0
    refine mul_ne_zero (mul_ne_zero (pow_ne_zero _ hr0) ?_) ?_
    · intro h0
      have : ((2 : ZMod p) ^ k - 1) * ((2 : ZMod p) ^ k + 1) = 0 := by
        linear_combination h0
      rcases mul_eq_zero.mp this with h | h
      · exact hr1 (sub_eq_zero.mp h)
      · exact hr2 (eq_neg_of_add_eq_zero_left h)
    · intro h0
      exact hr2 (eq_neg_of_add_eq_zero_left h0)
  -- move `E` into `sgM5C` and bound `|N(E)|`
  obtain ⟨g', hg'⟩ := IsPGroup.exists_le_conjugateBy_of_not_dvd_index (sg_isPGroup hEA) hidx
  have hE1 : conjugateBy g'⁻¹ E ≤ sgM5C K hL hU := le_conjugateBy_iff.1 hg'
  have hE1ne : conjugateBy g'⁻¹ E ≠ ⊥ := by
    intro h0; apply hE; rw [← conjugateBy_conjugateBy_inv g' E, h0]; exact Subgroup.map_bot _
  have hup : Subgroup.normalizer (E : Set (PSUJ K 2 k)) ≤ conjugateBy g' (sgM5 K hL hU) := by
    have := normalizer_conjugateBy_le_conjugateBy g' (normalizer_le_sgM5 hL hU hk hE1ne hE1)
    rwa [conjugateBy_conjugateBy_inv] at this
  have hcardle : Nat.card (Subgroup.normalizer (E : Set (PSUJ K 2 k))) ≤
      Nat.card (conjugateBy g (M5E K k hF hk)) := by
    rw [card_conjugateBy]
    calc _ ≤ Nat.card (conjugateBy g' (sgM5 K hL hU)) := Subgroup.card_le_of_le hup
      _ = Nat.card (sgM5 K hL hU) := card_conjugateBy _ _
      _ = Nat.card (M5E K k hF hk) := by
        apply Nat.eq_of_mul_eq_mul_right
          (show 0 < u3d (2 ^ k) from Nat.gcd_pos_of_pos_left _ (by norm_num))
        rw [card_sgM5 hL hU hk, card_M5E hF hk]
  have heq := Subgroup.eq_of_le_of_card_ge hlow hcardle
  unfold Listed
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨g, heq.ge⟩)))

end CDCompact.HartleyCover
