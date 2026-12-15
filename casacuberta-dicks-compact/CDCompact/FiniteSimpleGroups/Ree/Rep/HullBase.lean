/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.HullGroup
import CDCompact.FiniteSimpleGroups.PSL2.Subfield

/-!
# The base `²G₂(3) ≅ PΓL₂(8)` of the hull Claim (`j = 0`)

`X` a finite group with `L ⊴ X`, `|X : L| = 3`, `L ≅ L₂(8)` (`ReePGaml28`), so `|X| = 1512`.

* `base_nrm`: every subgroup `E` of order `8` has `|N_X(E)| = 168` (Frattini: `N_X(E) L = X`,
  and `N_L(E)` is a Borel subgroup of order `56`).
* `base_claim`: if `|H| = 7`, `H` commutative, `H < K` and `K ∩ N(H) = H`, then `|K| = 56` and
  `K` normalizes a subgroup `E ≤ K` of order `8`. Proof: `H` is a Sylow `7`-subgroup of `K`, so
  `|K|/7 = n₇(K) ≡ 1 (7)` divides `216`, i.e. `|K| ∈ {7, 56, 252}`; `7` contradicts `H < K`;
  `252` gives a subgroup of order `252` or `84` of the simple group `L₂(8)` (index `2` or `6`);
  `56`: Burnside's transfer theorem gives a normal complement of order `8`.
  (Dickson's list is not needed.)
-/

open scoped MatrixGroups

namespace CDCompact.ReeRep

open CDCompact.RankOne

local notation "F8" => GaloisField 2 3

/-! ### Facts on `L₂(8)` -/

lemma card_F8 : Nat.card F8 = 8 := by
  rw [GaloisField.card 2 3 (by norm_num)]; norm_num

lemma card_psl8 : Nat.card PSL(2, F8) = 504 := by
  have h := PSL2.card_PSL_galois 2 3 (by norm_num)
  rw [show Nat.gcd 2 (2 ^ 3 - 1) = 1 by decide, mul_one] at h
  rw [h]; norm_num

lemma isSimple_psl8 : IsSimpleGroup PSL(2, F8) :=
  Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard (by rw [card_F8]; norm_num)

/-- `L₂(8)` has no subgroup of order `252` or `84` (index `2` or `6` in a simple group of
order `504`). -/
lemma psl8_card_ne (Y : Subgroup PSL(2, F8)) (hY : Nat.card Y = 252 ∨ Nat.card Y = 84) :
    False := by
  have := isSimple_psl8
  have hc := Y.card_mul_index
  rw [card_psl8] at hc
  rcases hY with h | h
  · rw [h] at hc
    have hi : Y.index = 2 := by omega
    have := Subgroup.normal_of_index_eq_two hi
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal Y with h' | h'
    · rw [h', Subgroup.card_bot] at h; omega
    · rw [h', Subgroup.index_top] at hi; omega
  · rw [h] at hc
    have hi : Y.index = 6 := by omega
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal Y.normalCore with h' | h'
    · have hd := Y.index_normalCore_dvd_factorial_index
      rw [h', hi, Subgroup.index_bot, card_psl8] at hd
      norm_num [Nat.factorial] at hd
    · have : Y = ⊤ := top_le_iff.mp (h' ▸ Y.normalCore_le)
      rw [this, Subgroup.index_top] at hi; omega

/-- In `L₂(8)`, a subgroup of order `8` (a Sylow `2`-subgroup) has normalizer of order `56`. -/
lemma psl8_card_nrm (A : Subgroup PSL(2, F8)) (hA : Nat.card A = 8) : Nat.card (Subgroup.normalizer (A : Set PSL(2, F8))) = 56 := by
  classical
  let _ : Fintype F8 := Fintype.ofFinite _
  have hF : Fintype.card F8 = 8 := by rw [Fintype.card_eq_nat_card, card_F8]
  have hU : Nat.card (PSL2.unipotent F8) = 8 := by rw [PSL2.card_unipotent, hF]
  have hB : Nat.card (PSL2.borel F8) = 56 := by
    have h := PSL2.card_borel (F := F8)
    rw [hF, show Nat.gcd 2 (8 - 1) = 1 by decide, mul_one] at h
    exact h
  have idx : ∀ B : Subgroup PSL(2, F8), Nat.card B = 8 → B.index = 63 := by
    intro B hB'
    have := B.card_mul_index
    rw [hB', card_psl8] at this; omega
  let PA : Sylow 2 PSL(2, F8) :=
    (IsPGroup.of_card (n := 3) (by rw [hA]; norm_num)).toSylow (by rw [idx A hA]; norm_num)
  let PU : Sylow 2 PSL(2, F8) :=
    (IsPGroup.of_card (n := 3) (by rw [hU]; norm_num)).toSylow (by rw [idx _ hU]; norm_num)
  have h1 := PA.card_eq_index_normalizer
  have h2 := PU.card_eq_index_normalizer
  have hPU : Subgroup.normalizer (PU : Set PSL(2, F8)) = PSL2.borel F8 :=
    PSL2.normalizer_unipotent (F := F8)
  rw [hPU] at h2
  have hBi : (PSL2.borel F8).index = 9 := by
    have := (PSL2.borel F8).card_mul_index
    rw [hB, card_psl8] at this; omega
  have hAi : (Subgroup.normalizer (A : Set PSL(2, F8))).index = 9 := by
    have : (Subgroup.normalizer (PA : Set PSL(2, F8))).index = 9 := by
      rw [← h1, h2, hBi]
    exact this
  have := (Subgroup.normalizer (A : Set PSL(2, F8))).card_mul_index
  rw [hAi, card_psl8] at this; omega

/-! ### Helpers -/

lemma card_nrm_map_equiv {Y Z : Type} [Group Y] [Group Z] (e : Y ≃* Z) (A : Subgroup Y) :
    Nat.card (Subgroup.normalizer ((A.map e.toMonoidHom : Subgroup Z) : Set Z)) = Nat.card (Subgroup.normalizer (A : Set Y)) := by
  change Nat.card (Subgroup.normalizer ((A.map e.toMonoidHom : Subgroup Z) : Set Z)) = _
  rw [← Subgroup.map_normalizer_eq_of_bijective A (f := e.toMonoidHom) e.bijective,
    Subgroup.card_map_of_injective e.injective]

lemma d_cases {d : ℕ} (h1 : d ∣ 216) (h2 : d % 7 = 1) : d = 1 ∨ d = 8 ∨ d = 36 := by
  have : d ≤ 216 := Nat.le_of_dvd (by norm_num) h1
  interval_cases d <;> omega

/-! ### The base `PΓL₂(8)` -/

lemma card_L {X : Type} [Group X] {L : Subgroup X} (e : L ≃* PSL(2, F8)) : Nat.card L = 504 :=
  (Nat.card_congr e.toEquiv).trans card_psl8

section Base

variable {X : Type} [Group X] [Finite X] (L : Subgroup X) [L.Normal]
  (hX : Nat.card X = 3 * Nat.card L) (e : L ≃* PSL(2, F8))
include hX e


omit [Finite X] [L.Normal] in
lemma card_X : Nat.card X = 1512 := by rw [hX, card_L e]

omit [Finite X] [L.Normal] in
lemma index_L : L.index = 3 := by
  have := L.card_mul_index
  rw [card_L e, card_X L hX e] at this; omega

/-- `|N_X(E)| = 168` for `|E| = 8`. -/
theorem base_nrm (E : Subgroup X) (hE : Nat.card E = 8) : Nat.card (Subgroup.normalizer (E : Set X)) = 168 := by
  have hEL : E ≤ L := fun x hx =>
    Subgroup.mem_of_pow_eq_one_of_coprime_index (Subgroup.pow_card_eq_one_of_mem hx) (by rw [hE, index_L L hX e]; norm_num)
  have hEi : E.index = 189 := by
    have := E.card_mul_index
    rw [hE, card_X L hX e] at this; omega
  let PE : Sylow 2 X :=
    (IsPGroup.of_card (n := 3) (by rw [hE]; norm_num)).toSylow (by rw [hEi]; norm_num)
  have hF : Subgroup.normalizer E ⊔ L = ⊤ := Sylow.normalizer_sup_eq_top' PE hEL
  have hri : L.relIndex (Subgroup.normalizer E) = 3 := by
    rw [← Subgroup.relIndex_sup_right, hF, Subgroup.relIndex_top_right, index_L L hX e]
  have hc := (L.subgroupOf (Subgroup.normalizer E)).card_mul_index
  rw [← Subgroup.relIndex, hri, Subgroup.card_subgroupOf_comm] at hc
  have h56 : Nat.card ((Subgroup.normalizer (E : Set X)).subgroupOf L) = 56 := by
    have h1 : (Subgroup.normalizer (E : Set X)).subgroupOf L = Subgroup.normalizer (E.subgroupOf L) := Subgroup.subgroupOf_normalizer_eq hEL
    rw [h1, ← card_nrm_map_equiv e]
    apply psl8_card_nrm
    rw [Subgroup.card_map_of_injective (MulEquiv.injective _), Subgroup.card_subgroupOf_of_le hEL, hE]
  rw [h56] at hc; omega

/-- **The Claim for `PΓL₂(8)`**. -/
theorem base_claim {H K : Subgroup X} (hH : Nat.card H = 7)
    (hcomm : ∀ x ∈ H, ∀ y ∈ H, x * y = y * x) (hHK : H < K) (hK : K ⊓ Subgroup.normalizer H = H) :
    Nat.card K = 56 ∧ ∃ E : Subgroup X, E ≤ K ∧ Nat.card E = 8 ∧ K ≤ Subgroup.normalizer E := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have hX' := card_X L hX e
  have hH' : Nat.card (H.subgroupOf K) = 7 := by rw [Subgroup.card_subgroupOf_of_le hHK.le, hH]
  have hKd : Nat.card K ∣ 1512 := hX' ▸ Subgroup.card_subgroup_dvd_card K
  set d := (H.subgroupOf K).index with hd
  have hKc : Nat.card K = 7 * d := by
    rw [← (H.subgroupOf K).card_mul_index, hH']
  have hd216 : d ∣ 216 := by
    rw [hKc, show (1512 : ℕ) = 7 * 216 by norm_num] at hKd
    exact Nat.dvd_of_mul_dvd_mul_left (by norm_num) hKd
  have hd7 : ¬ 7 ∣ d := fun h => by
    have := h.trans hd216; norm_num at this
  let P : Sylow 7 K := (IsPGroup.of_card (n := 1) (by rw [hH']; norm_num)).toSylow hd7
  have hPc : (P : Subgroup K) = H.subgroupOf K := rfl
  have hN : Subgroup.normalizer (P : Set K) = H.subgroupOf K := by
    show Subgroup.normalizer ((H.subgroupOf K : Subgroup K) : Set K) = _
    rw [← Subgroup.subgroupOf_normalizer_eq hHK.le, ← Subgroup.inf_subgroupOf_left]
    change (K ⊓ Subgroup.normalizer H).subgroupOf K = _
    rw [hK]
  have hmod := card_sylow_modEq_one 7 K
  rw [P.card_eq_index_normalizer, hN, ← hd] at hmod
  have hd1 : d % 7 = 1 := hmod
  rcases d_cases hd216 hd1 with h | h | h
  · -- `K = H`
    exfalso
    apply hHK.ne
    exact Subgroup.eq_of_le_of_card_ge hHK.le (by rw [hKc, h, hH])
  · -- `|K| = 56`: Burnside transfer
    refine ⟨by rw [hKc, h], ?_⟩
    have hP : Subgroup.normalizer (P : Set K) ≤
        Subgroup.centralizer (P : Set K) := by
      rw [hN]
      intro z hz
      rw [Subgroup.mem_centralizer_iff]
      intro w hw
      exact Subtype.ext (hcomm _ (Subgroup.mem_subgroupOf.mp hw) _ (Subgroup.mem_subgroupOf.mp hz))
    have hcomp := MonoidHom.ker_transferSylow_isComplement' P hP
    have hcard := hcomp.card_mul_card
    rw [show Nat.card (P : Subgroup K) = 7 from hH', hKc, h] at hcard
    set Q := (MonoidHom.transferSylow P hP).ker
    refine ⟨Q.map K.subtype, Subgroup.map_subtype_le Q, ?_, ?_⟩
    · rw [Subgroup.card_map_of_injective K.subtype_injective]; omega
    · rw [← Subgroup.normal_subgroupOf_iff_le_normalizer (Subgroup.map_subtype_le Q)]
      have : (Q.map K.subtype).subgroupOf K = Q :=
        Subgroup.comap_map_eq_self_of_injective K.subtype_injective Q
      rw [this]
      exact MonoidHom.normal_ker _
  · -- `|K| = 252`: impossible in `L₂(8)`
    exfalso
    have hr : L.relIndex K ∣ 3 := index_L L hX e ▸ Subgroup.relIndex_dvd_index_of_normal L K
    have hc := (L.subgroupOf K).card_mul_index
    rw [← Subgroup.relIndex, hKc, h, Subgroup.card_subgroupOf_comm] at hc
    apply psl8_card_ne ((K.subgroupOf L).map e.toMonoidHom)
    rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]
    rcases (Nat.dvd_prime Nat.prime_three).mp hr with h' | h'
    · rw [h'] at hc; omega
    · rw [h'] at hc; omega

end Base

end CDCompact.ReeRep
