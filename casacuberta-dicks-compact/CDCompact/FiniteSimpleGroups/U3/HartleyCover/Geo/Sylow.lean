/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Geo.Bruhat
import CDCompact.Shared.GroupTheory.Subgroup.MapConj

/-!
# The Sylow 2-subgroup `Q̄` of `U₃(2^k)` (G0.3, G0.4)

In `G = PSUJ K 2 k`, `Q̄ = unip Z/Z`:

* **G0.3** `card_Qbar` (`|Q̄| = q³`), `isPGroup_Qbar`, `not_two_dvd_index_Qbar`, `sylowQ` (`Q̄` as a
  `Sylow 2 G`), `exists_le_conjS_Qbar` (every 2-subgroup lies in a conjugate of `Q̄`);
* **G0.4** `normalizer_le_M1E`: `1 ≠ S ≤ Q̄ → N_G(S) ≤ M1E`, and `exists_normalizer_le_conjS_M1E`:
  `1 ≠ S` a 2-subgroup `→ N_G(S) ≤ g M1E g⁻¹` for some `g`;
* `conjugateBy` helpers: `conjugateBy_mul`, `conjugateBy_inv_conjugateBy`, `le_conjugateBy_iff`.
-/

open Subgroup (conjugateBy conjugateBy_conjugateBy_inv conjugateBy_inv_conjugateBy conjugateBy_mul le_conjugateBy_iff mem_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups Pointwise

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

variable (K k) in
/-- `Q̄ = unip Z/Z`. -/
abbrev Qbar : Subgroup (PSUJ K 2 k) := (unip K 2 k).map (proj K 2 k)

theorem Qbar_le_M1E : Qbar K k ≤ M1E K k := Subgroup.map_mono unip_le_borel

include hF hk in
/-- **G0.3** `|Q̄| = q³`. -/
theorem card_Qbar : Nat.card (Qbar K k) = 2 ^ (k * 3) := by
  rw [card_map_of_inf_ker _ (by rw [ker_proj]; exact unip_inf_center hF (two_pow_ne_two hk)),
    card_unip hF, pow_mul]

include hF hk in
theorem isPGroup_Qbar : IsPGroup 2 (Qbar K k) := IsPGroup.of_card (card_Qbar hF hk)

include hF hk in
theorem not_two_dvd_index_Qbar : ¬ 2 ∣ (Qbar K k).index := by
  intro h2
  have hc := (Qbar K k).card_mul_index
  rw [card_Qbar hF hk] at hc
  have hG := card_PSUJ (K := K) hF (two_pow_ne_two hk)
  have hq : 0 < (2 ^ k) ^ 3 := by positivity
  have e : (Qbar K k).index * Nat.gcd 3 (2 ^ k + 1) = ((2 ^ k) ^ 2 - 1) * ((2 ^ k) ^ 3 + 1) := by
    apply Nat.eq_of_mul_eq_mul_left hq
    rw [← mul_assoc, show (2 ^ k) ^ 3 = 2 ^ (k * 3) by rw [pow_mul], hc, hG, pow_mul, mul_assoc]
  -- `index · d = (q² − 1)(q³ + 1)`, which is odd
  have hodd : Odd (((2 ^ k) ^ 2 - 1) * ((2 ^ k) ^ 3 + 1)) := by
    refine (odd_sq_sub_one (by omega)).mul ?_
    have : Even ((2 ^ k) ^ 3) :=
      Nat.even_pow.mpr ⟨Nat.even_pow.mpr ⟨even_two, by omega⟩, by norm_num⟩
    exact this.add_one
  rw [← e] at hodd
  exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr (h2.trans (dvd_mul_right _ _)))

/-- `Q̄` as a Sylow 2-subgroup. -/
def sylowQ : Sylow 2 (PSUJ K 2 k) := (isPGroup_Qbar hF hk).toSylow (not_two_dvd_index_Qbar hF hk)

@[simp] theorem coe_sylowQ : (sylowQ hF hk : Subgroup (PSUJ K 2 k)) = Qbar K k :=
  IsPGroup.toSylow_coe _ _

include hF hk in
/-- **G0.3** Every 2-subgroup lies in a conjugate of `Q̄`. -/
theorem exists_le_conjS_Qbar {S : Subgroup (PSUJ K 2 k)} (hS : IsPGroup 2 S) :
    ∃ g, S ≤ conjugateBy g (Qbar K k) := by
  obtain ⟨P, hP⟩ := hS.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (PSUJ K 2 k) (sylowQ hF hk) P
  refine ⟨g, fun x hx => ?_⟩
  have hx' : x ∈ (↑(g • sylowQ hF hk) : Subgroup (PSUJ K 2 k)) := by rw [hg]; exact hP hx
  rw [Sylow.coe_smul_eq_map_conj, coe_sylowQ] at hx'
  exact hx'

theorem even_card_of_isPGroup {G : Type} [Group G] {S : Subgroup G} (hS : IsPGroup 2 S)
    (hS1 : S ≠ ⊥) [Finite S] : Even (Nat.card S) := by
  obtain ⟨n, hn⟩ := hS.exists_card_eq
  rcases n with _ | n
  · exact absurd (Subgroup.card_eq_one.mp (by rw [hn, pow_zero])) hS1
  · rw [hn, pow_succ]; exact even_two.mul_left _

include hF hk in
/-- **G0.4** `1 ≠ S ≤ Q̄ → N_G(S) ≤ M1E`. -/
theorem normalizer_le_M1E {S : Subgroup (PSUJ K 2 k)} (hS : S ≤ Qbar K k) (hS1 : S ≠ ⊥) :
    Subgroup.normalizer (S : Set (PSUJ K 2 k)) ≤ M1E K k := by
  intro n hn
  by_contra hnM
  have hodd := odd_card_M1E_inf_conjS hF hk hnM
  have hle : S ≤ M1E K k ⊓ conjugateBy n (M1E K k) := by
    intro s hs
    refine ⟨Qbar_le_M1E (hS hs), mem_conjugateBy.mpr (Qbar_le_M1E (hS ?_))⟩
    have := (Subgroup.mem_normalizer_iff''.mp hn s).mp hs
    exact this
  have h2 : IsPGroup 2 S := (isPGroup_Qbar hF hk).to_le hS
  have he := even_card_of_isPGroup h2 hS1
  have hd := Subgroup.card_dvd_of_le hle
  exact (Nat.not_even_iff_odd.mpr (hodd.of_dvd_nat hd)) he

include hF hk in
/-- **G0.4**, conjugated: the normalizer of a nontrivial 2-subgroup lies in a conjugate of `M1E`. -/
theorem exists_normalizer_le_conjS_M1E {S : Subgroup (PSUJ K 2 k)} (hS : IsPGroup 2 S)
    (hS1 : S ≠ ⊥) : ∃ g, Subgroup.normalizer (S : Set (PSUJ K 2 k)) ≤ conjugateBy g (M1E K k) := by
  obtain ⟨g, hg⟩ := exists_le_conjS_Qbar hF hk hS
  refine ⟨g, fun n hn => mem_conjugateBy.mpr ?_⟩
  have hS' : conjugateBy g⁻¹ S ≤ Qbar K k := le_conjugateBy_iff.mp hg
  have hS1' : conjugateBy g⁻¹ S ≠ ⊥ := by
    intro h
    apply hS1
    rw [← conjugateBy_conjugateBy_inv g S, h]
    ext x; simp
  apply normalizer_le_M1E hF hk hS' hS1'
  rw [Subgroup.mem_normalizer_iff'']
  intro h
  rw [mem_conjugateBy, mem_conjugateBy, inv_inv]
  have := (Subgroup.mem_normalizer_iff''.mp hn (g * h * g⁻¹))
  rw [show g * ((g⁻¹ * n * g)⁻¹ * h * (g⁻¹ * n * g)) * g⁻¹ = n⁻¹ * (g * h * g⁻¹) * n by group]
  exact this

end CDCompact.HartleyCover
