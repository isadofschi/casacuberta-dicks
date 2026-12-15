/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Geo.Bruhat
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Even.L2

/-!
# Isotropic points and 2-subgroups of `PSU₃(2^k)` (G0.3, G0.4, used by (E))

The isotropic point stabilizers are the conjugates `conjugateBy g M1E`. In `G = PSUJ K 2 k`:

* `Qb = unip Z/Z` has order `q³` and odd index (`card_Qb`, `odd_index_Qb`); every 2-subgroup lies
  in a conjugate of `Qb` (`exists_le_conjS_Qb`, G0.3);
* a nontrivial 2-subgroup fixes a unique point (`mem_M1E_of_two`), and its normalizer fixes that
  point (`normalizer_le_conjS_M1E`, G0.4);
* `exists_move`: two distinct points can be moved to `⟨e₀⟩` and `w⟨e₀⟩ = ⟨e₂⟩` (from `bruhat`);
* involutions of `Qb` commute and lie in `M2LE` (`commute_invol_Qb`, `mem_M2LE_of_invol_Qb`); `w ∈ M2LE`.

-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy conjugateBy_eq_of_mem conjugateBy_mono conjugateBy_one le_conjugateBy_iff mem_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.HartleyCover.Even

/-! ### Conjugation bookkeeping -/

section General

variable {G : Type} [Group G]
theorem two_dvd_card_of_isPGroup [Finite G] {S : Subgroup G} (hS : IsPGroup 2 S) (hne : S ≠ ⊥) :
    2 ∣ Nat.card S := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  rcases hS.card_eq_or_dvd with h | h
  · exact absurd (Subgroup.card_eq_one.mp h) hne
  · exact h

end General

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

local notation "σ" => unitaryInvolution K 2 k

/-! ### `Qb` is a Sylow 2-subgroup -/

variable (K k) in
/-- The unipotent radical `Q Z/Z` of `M1E`. -/
abbrev Qb : Subgroup (PSUJ K 2 k) := (unip K 2 k).map (proj K 2 k)

variable (K k) in
/-- `w = J` in `PSUJ`. -/
abbrev wb : PSUJ K 2 k := proj K 2 k (wJ K k)

theorem Qb_le_M1E : Qb K k ≤ M1E K k := Subgroup.map_mono unip_le_borel

include hF hk in
theorem card_Qb : Nat.card (Qb K k) = (2 ^ k) ^ 3 := by
  rw [card_map_of_inf_ker _ (by rw [ker_proj]; exact unip_inf_center hF (two_pow_ne_two hk)),
    card_unip hF]

include hF hk in
theorem odd_index_Qb : Odd (Qb K k).index := by
  have hG := card_PSUJ hF (two_pow_ne_two hk)
  have hi := (Qb K k).index_mul_card
  rw [card_Qb hF hk] at hi
  rw [← hi] at hG
  have hodd : Odd (((2 ^ k) ^ 2 - 1) * ((2 ^ k) ^ 3 + 1)) := by
    refine Nat.odd_mul.mpr ⟨?_, ?_⟩
    · have he : Even ((2 ^ k) ^ 2) :=
        Nat.even_pow.mpr ⟨Nat.even_pow.mpr ⟨even_two, by omega⟩, two_ne_zero⟩
      exact Nat.Even.sub_odd (Nat.one_le_iff_ne_zero.mpr (by positivity)) he odd_one
    exact (Nat.even_pow.mpr ⟨Nat.even_pow.mpr ⟨even_two, by omega⟩, by norm_num⟩).add_one
  have h3 : (Qb K k).index * Nat.gcd 3 (2 ^ k + 1) = ((2 ^ k) ^ 2 - 1) * ((2 ^ k) ^ 3 + 1) := by
    have hq : 0 < (2 ^ k) ^ 3 := by positivity
    apply Nat.eq_of_mul_eq_mul_left hq
    rw [show (2 ^ k) ^ 3 * ((Qb K k).index * Nat.gcd 3 (2 ^ k + 1)) =
      (Qb K k).index * (2 ^ k) ^ 3 * Nat.gcd 3 (2 ^ k + 1) by ring, hG]
    ring
  rw [← h3] at hodd
  exact (Nat.odd_mul.mp hodd).1

include hF hk in
/-- **G0.3** every 2-subgroup lies in a conjugate of `Qb`. -/
theorem exists_le_conjS_Qb {S : Subgroup (PSUJ K 2 k)} (hS : IsPGroup 2 S) :
    ∃ g, S ≤ conjugateBy g (Qb K k) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hQ : IsPGroup 2 (Qb K k) := IsPGroup.of_card (n := 3 * k) (by rw [card_Qb hF hk, ← pow_mul,
    mul_comm])
  let P : Sylow 2 (PSUJ K 2 k) := hQ.toSylow fun h =>
    (Nat.not_even_iff_odd.mpr (odd_index_Qb hF hk)) (even_iff_two_dvd.mpr h)
  obtain ⟨T, hT⟩ := hS.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (PSUJ K 2 k) P T
  refine ⟨g, hT.trans ?_⟩
  rw [← hg]
  intro y hy
  have hP : (P : Subgroup (PSUJ K 2 k)) = Qb K k := IsPGroup.toSylow_coe _ _
  rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem, hP] at hy
  rw [mem_conjugateBy]
  convert hy using 1
  simp [MulAut.smul_def, MulAut.conj_apply, mul_assoc]

/-! ### Unique fixed point, normalizers -/

include hF hk in
/-- A nontrivial 2-subgroup fixes at most one isotropic point. -/
theorem mem_M1E_of_two {S : Subgroup (PSUJ K 2 k)} (hS : IsPGroup 2 S) (hne : S ≠ ⊥)
    {g g' : PSUJ K 2 k} (h : S ≤ conjugateBy g (M1E K k)) (h' : S ≤ conjugateBy g' (M1E K k)) :
    g⁻¹ * g' ∈ M1E K k := by
  by_contra hx
  have hodd := odd_card_M1E_inf_conjS hF hk hx
  have hle : conjugateBy g⁻¹ S ≤ M1E K k ⊓ conjugateBy (g⁻¹ * g') (M1E K k) := by
    refine le_inf (le_conjugateBy_iff.mp h) ?_
    have := conjugateBy_mono (g := g⁻¹) h'
    rwa [conjugateBy_conjugateBy] at this
  have hdvd := Subgroup.card_dvd_of_le hle
  rw [card_conjugateBy] at hdvd
  exact (Nat.not_even_iff_odd.mpr hodd)
    (even_iff_two_dvd.mpr ((two_dvd_card_of_isPGroup hS hne).trans hdvd))

theorem conjS_eq_of_mem {g g' : PSUJ K 2 k} (h : g⁻¹ * g' ∈ M1E K k) :
    conjugateBy g' (M1E K k) = conjugateBy g (M1E K k) := by
  rw [show g' = g * (g⁻¹ * g') by group, ← conjugateBy_conjugateBy, conjugateBy_eq_of_mem h]

include hF hk in
/-- **G0.4** the normalizer of a nontrivial 2-subgroup fixes its point. -/
theorem normalizer_le_conjS_M1E {S : Subgroup (PSUJ K 2 k)} (hS : IsPGroup 2 S) (hne : S ≠ ⊥)
    {g : PSUJ K 2 k} (h : S ≤ conjugateBy g (M1E K k)) :
    Subgroup.normalizer (S : Set (PSUJ K 2 k)) ≤ conjugateBy g (M1E K k) := by
  intro n hn
  have hS' : S ≤ conjugateBy (n * g) (M1E K k) := by
    intro s hs
    rw [mem_conjugateBy]
    have hn' : n⁻¹ * s * n ∈ S := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hn) s).mp hs
      simpa using this
    have := h hn'
    rw [mem_conjugateBy] at this
    simpa [mul_assoc] using this
  have hm := mem_M1E_of_two hF hk hS hne h hS'
  rw [mem_conjugateBy]
  simpa [mul_assoc] using hm

/-! ### Moving two points to `⟨e₀⟩, ⟨e₂⟩` -/

include hF in
/-- **2-transitivity** (from `bruhat`): if `g₁⁻¹ g₂ ∉ M1E`, there is `x` with `x g₁ ∈ M1E` and
`w⁻¹ x g₂ ∈ M1E`. -/
theorem exists_move {g₁ g₂ : PSUJ K 2 k} (h : g₁⁻¹ * g₂ ∉ M1E K k) :
    ∃ x, x * g₁ ∈ M1E K k ∧ (wb K k)⁻¹ * (x * g₂) ∈ M1E K k := by
  obtain ⟨y, hy⟩ := proj_surjective (g₁⁻¹ * g₂)
  have hyB : y ∉ borel K 2 k := fun hb => h (hy ▸ ⟨y, hb, rfl⟩)
  obtain ⟨u, hu, b, hb, rfl⟩ := bruhat hF hyB
  refine ⟨(g₁ * proj K 2 k u)⁻¹, ?_, ?_⟩
  · rw [show (g₁ * proj K 2 k u)⁻¹ * g₁ = proj K 2 k u⁻¹ by simp [mul_assoc]]
    exact ⟨u⁻¹, (borel K 2 k).inv_mem (unip_le_borel hu), rfl⟩
  · have : (wb K k)⁻¹ * ((g₁ * proj K 2 k u)⁻¹ * g₂) = proj K 2 k b := by
      have hg₂ : g₂ = g₁ * proj K 2 k (u * wJ K k * b) := by rw [hy]; group
      rw [hg₂]
      simp only [map_mul, wb]
      group
    rw [this]
    exact ⟨b, hb, rfl⟩

/-! ### Involutions of `Qb` -/

include hF hk in
theorem lift_invol_Qb {s : PSUJ K 2 k} (hs : s ∈ Qb K k) (h2 : s ^ 2 = 1) :
    ∃ x ∈ unip K 2 k, proj K 2 k x = s ∧ mx x 0 1 = 0 := by
  obtain ⟨x, hx, rfl⟩ := hs
  refine ⟨x, hx, rfl, (sq_eq_one_of_mem_unip_iff hF hx).mp ?_⟩
  have hc : x ^ 2 ∈ unip K 2 k ⊓ Subgroup.center (SUJ K 2 k) := by
    refine ⟨(unip K 2 k).pow_mem hx 2, ?_⟩
    rw [← ker_proj]
    exact MonoidHom.mem_ker.mpr (by rw [map_pow, h2])
  rw [unip_inf_center hF (two_pow_ne_two hk)] at hc
  exact hc

include hF in
theorem mx_eq_t {x : SUJ K 2 k} (hx : x ∈ unip K 2 k) (h0 : mx x 0 1 = 0) :
    mx x = uMat k 0 (mx x 0 2) := by
  have e := congrArg mx (eq_uElt_of_mem_unip hF hx)
  rw [mx_uElt, h0] at e
  exact e

include hF hk in
theorem mem_M2LE_of_invol_Qb {s : PSUJ K 2 k} (hs : s ∈ Qb K k) (h2 : s ^ 2 = 1) :
    s ∈ M2LE K k := by
  obtain ⟨x, hx, rfl, h0⟩ := lift_invol_Qb hF hk hs h2
  refine ⟨x, ⟨h0, ?_, ?_⟩, rfl⟩ <;> rw [mx_eq_t hF hx h0] <;> simp [uMat]

include hF hk in
theorem commute_invol_Qb {a b : PSUJ K 2 k} (ha : a ∈ Qb K k) (ha2 : a ^ 2 = 1)
    (hb : b ∈ Qb K k) (hb2 : b ^ 2 = 1) : a * b = b * a := by
  obtain ⟨x, hx, rfl, hx0⟩ := lift_invol_Qb hF hk ha ha2
  obtain ⟨y, hy, rfl, hy0⟩ := lift_invol_Qb hF hk hb hb2
  rw [← map_mul, ← map_mul]
  congr 1
  apply mx_injective
  rw [mx_mul, mx_mul, mx_eq_t hF hx hx0, mx_eq_t hF hy hy0, uMat_mul, uMat_mul]
  congr 1 <;> simp [add_comm]

theorem wJ_mem_m2l : wJ K k ∈ m2l K k := by
  refine ⟨?_, ?_, ?_⟩ <;>
    change (wMat : Matrix (Fin 3) (Fin 3) K) _ _ = _ <;> simp [wMat]

theorem wb_mem_M2LE : wb K k ∈ M2LE K k := ⟨wJ K k, wJ_mem_m2l, rfl⟩

theorem wb_mul_self : wb K k * wb K k = 1 := by
  rw [wb, ← map_mul, wJ_mul_self, map_one]

theorem wb_inv : (wb K k)⁻¹ = wb K k := inv_eq_of_mul_eq_one_right wb_mul_self

/-! ### Normalizing `Qb`, moving points, `w ∉ M1E` -/

theorem conj_mem_unip {b u : SUJ K 2 k} (hb : b ∈ borel K 2 k) (hu : u ∈ unip K 2 k) :
    b * u * b⁻¹ ∈ unip K 2 k := by
  have := (unip_normal_borel (K := K) (p := 2) (f := k)).conj_mem ⟨u, unip_le_borel hu⟩
    (by rw [Subgroup.mem_subgroupOf]; exact hu) ⟨b, hb⟩
  rwa [Subgroup.mem_subgroupOf] at this

theorem conjS_Qb_of_mem {m : PSUJ K 2 k} (hm : m ∈ M1E K k) : conjugateBy m (Qb K k) = Qb K k := by
  obtain ⟨b, hb, rfl⟩ := hm
  rw [conjS_proj]
  congr 1
  ext y
  rw [mem_conjugateBy]
  constructor
  · intro h
    have := conj_mem_unip hb h
    simpa [mul_assoc] using this
  · intro h
    exact conj_mem_unip ((borel K 2 k).inv_mem hb) (by simpa using h)

include hF hk in
/-- A 2-subgroup of `M1E` lies in `Qb`. -/
theorem le_Qb_of_le_M1E {T : Subgroup (PSUJ K 2 k)} (hT : IsPGroup 2 T) (h : T ≤ M1E K k) :
    T ≤ Qb K k := by
  by_cases hne : T = ⊥
  · rw [hne]; exact bot_le
  obtain ⟨g', hg'⟩ := exists_le_conjS_Qb hF hk hT
  have h1 : T ≤ conjugateBy 1 (M1E K k) := by rwa [conjugateBy_one]
  have hm := mem_M1E_of_two hF hk hT hne h1 (hg'.trans (conjugateBy_mono (g := g') Qb_le_M1E))
  rw [inv_one, one_mul] at hm
  rwa [conjS_Qb_of_mem hm] at hg'

include hF hk in
theorem wb_not_mem_M1E : wb K k ∉ M1E K k := by
  rintro ⟨b, hb, he⟩
  have hz : b⁻¹ * wJ K k ∈ Subgroup.center (SUJ K 2 k) := by
    rw [← ker_proj]
    exact MonoidHom.mem_ker.mpr (by rw [map_mul, map_inv, he, inv_mul_cancel])
  have hw : wJ K k ∈ borel K 2 k := by
    have := (borel K 2 k).mul_mem hb (center_le_borel hF (two_pow_ne_two hk) hz)
    simpa using this
  have h20 : mx (wJ K k) 2 0 = 0 := hw.2
  change (wMat : Matrix (Fin 3) (Fin 3) K) 2 0 = 0 at h20
  simp [wMat] at h20

include hF hk in
theorem mem_M2LE_of_invol_wQb {s : PSUJ K 2 k} (hs : wb K k * s * wb K k ∈ Qb K k)
    (h2 : s ^ 2 = 1) : s ∈ M2LE K k := by
  have h2' : (wb K k * s * wb K k) ^ 2 = 1 := by
    rw [sq, show wb K k * s * wb K k * (wb K k * s * wb K k) =
      wb K k * (s * (wb K k * wb K k) * s) * wb K k by group, wb_mul_self, mul_one, ← sq, h2,
      mul_one, wb_mul_self]
  have := mem_M2LE_of_invol_Qb hF hk hs h2'
  have hw := wb_mem_M2LE (K := K) (k := k)
  have e : s = wb K k * (wb K k * s * wb K k) * wb K k := by
    rw [show wb K k * (wb K k * s * wb K k) * wb K k =
      (wb K k * wb K k) * s * (wb K k * wb K k) by group, wb_mul_self]
    group
  rw [e]
  exact (M2LE K k).mul_mem ((M2LE K k).mul_mem hw this) hw

include hF in
/-- **2-transitivity, subgroup form**: for `h ∉ P = conjugateBy g M1E` there is `x` moving `P` to `M1E`
and `hP` to `w M1E w⁻¹`. -/
theorem exists_move' {g h : PSUJ K 2 k} (hh : h ∉ conjugateBy g (M1E K k)) :
    ∃ x, conjugateBy x (conjugateBy g (M1E K k)) = M1E K k ∧
      conjugateBy x (conjugateBy h (conjugateBy g (M1E K k))) = conjugateBy (wb K k) (M1E K k) := by
  have h' : g⁻¹ * (h * g) ∉ M1E K k := by
    rw [mem_conjugateBy] at hh
    simpa [mul_assoc] using hh
  obtain ⟨x, h1, h2⟩ := exists_move hF h'
  refine ⟨x, ?_, ?_⟩
  · rw [conjugateBy_conjugateBy, conjS_eq_of_mem (g := 1) (by simpa using h1), conjugateBy_one]
  · rw [conjugateBy_conjugateBy, conjugateBy_conjugateBy, conjS_eq_of_mem (g := wb K k) (by simpa [mul_assoc] using h2)]

end CDCompact.HartleyCover.Even
