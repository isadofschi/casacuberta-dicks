/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Between
import CDCompact.FiniteSimpleGroups.Data.RankOneData

/-!
# `Sz(q)`: subfield subgroups `Sz(q₀) ≤ Sz(q)`

For `q₀ = 2^(2j+1)`, `q = 2^(2n+1)` with `2j+1 ∣ 2n+1`, a field embedding `φ : 𝔽_{q₀} → 𝔽_q`
commutes with the two exponents `θ₀ = 2^(j+1)`, `θ = 2^(n+1)` (`n ≡ j (mod 2j+1)`), so applying `φ`
entrywise maps `Sz(q₀)` injectively into `Sz(q)` (`incl`), sending `u(a,b) ↦ u(φa, φb)`,
`h(κ) ↦ h(φκ)`, `w ↦ w`. `G0 n j` is its image (and `⊤` if `2j+1 ∤ 2n+1`).

For `ψ = incl φ` and `G₀ = range ψ`: `comap ψ X = X₀` for `X = S, T, B, N, Z` (`comap_B`, …), hence
`G₀ ⊓ X = ψ(X₀)`, and
* `card_G0`, `card_G0_T`, `card_G0_B`, `card_G0_N`, `card_R` (`R = szR S T G₀ = ψ(R₀)`);
* `G0_B_coatom` (from `B₀` maximal in `Sz(q₀)`), `G0_T_between` (from `T_between` in `Sz(q₀)`),
  `G0_nonsolvable`;
* `G0_normalizers`: `N(G₀) ⊓ N(B₀) ⊓ N(T₀) = T₀` (an element normalizing `T₀ ≠ 1` lies in
  `N = T ∪ T w`; `w`-type elements do not normalize `B₀`; `h(κ)` normalizes `S₀` only if
  `κ ∈ φ(𝔽_{q₀})`).
-/

open TauCeti TauCeti.Suzuki

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.Suzuki

/-! ### Field facts -/

theorem pow_q {n : ℕ} (x : Fq n) : x ^ 2 ^ (2 * n + 1) = x := by
  let _ : Fintype (Fq n) := Fintype.ofFinite _
  have hcard : Fintype.card (Fq n) = 2 ^ (2 * n + 1) :=
    Nat.card_eq_fintype_card.symm.trans (card_Fq n)
  rw [← hcard]
  exact FiniteField.pow_card x

theorem pow_q_pow {n : ℕ} (t : ℕ) (x : Fq n) : x ^ (2 ^ (2 * n + 1)) ^ t = x := by
  induction t with
  | zero => simp
  | succ t ih => rw [pow_succ, pow_mul, ih, pow_q]

/-- `n ≡ j (mod 2j+1)` when `2j+1 ∣ 2n+1`. -/
theorem exists_eq_of_dvd {j n : ℕ} (hdvd : (2 * j + 1) ∣ (2 * n + 1)) :
    ∃ t, n + 1 = (j + 1) + (2 * j + 1) * t := by
  obtain ⟨m, hm⟩ := hdvd
  have hodd : Odd m := (Nat.odd_mul.mp (hm ▸ odd_two_mul_add_one n)).2
  obtain ⟨t, rfl⟩ := hodd
  exact ⟨t, by linarith⟩

theorem exists_embedding {j n : ℕ} (hdvd : (2 * j + 1) ∣ (2 * n + 1)) :
    ∃ φ : Fq j →+* Fq n, ∀ a, φ (a ^ 2 ^ (j + 1)) = φ a ^ 2 ^ (n + 1) := by
  have hfr : Module.finrank (ZMod 2) (Fq j) ∣ Module.finrank (ZMod 2) (Fq n) := by
    rw [GaloisField.finrank 2 (by omega), GaloisField.finrank 2 (by omega)]
    exact hdvd
  obtain ⟨f⟩ := FiniteField.nonempty_algHom_of_finrank_dvd hfr
  obtain ⟨t, ht⟩ := exists_eq_of_dvd hdvd
  refine ⟨f.toRingHom, fun a => ?_⟩
  have e : 2 ^ (n + 1) = 2 ^ (j + 1) * (2 ^ (2 * j + 1)) ^ t := by rw [ht, pow_add, pow_mul]
  rw [← map_pow, e, pow_mul, pow_q_pow]

/-! ### The inclusion `Sz(q₀) → Sz(q)` -/

section Incl

variable {j n : ℕ} (φ : Fq j →+* Fq n) (hφ : ∀ a, φ (a ^ 2 ^ (j + 1)) = φ a ^ 2 ^ (n + 1))
include hφ

theorem map_unipotent (a b : Fq j) :
    Matrix.GeneralLinearGroup.map φ (unipotent j a b) = unipotent n (φ a) (φ b) := by
  apply Matrix.GeneralLinearGroup.ext
  intro r s
  rw [coe_unipotent]
  change φ ((unipotent j a b : Matrix (Fin 4) (Fin 4) (Fq j)) r s) = _
  rw [coe_unipotent]
  fin_cases r <;> fin_cases s <;> simp [hφ]

theorem map_weyl : Matrix.GeneralLinearGroup.map φ (weyl j) = weyl n := by
  apply Matrix.GeneralLinearGroup.ext
  intro r s
  rw [coe_weyl]
  change φ ((weyl j : Matrix (Fin 4) (Fin 4) (Fq j)) r s) = _
  rw [coe_weyl]
  fin_cases r <;> fin_cases s <;> simp

theorem map_torus (κ : (Fq j)ˣ) :
    Matrix.GeneralLinearGroup.map φ (torus j κ) = torus n (Units.map φ.toMonoidHom κ) := by
  apply Matrix.GeneralLinearGroup.ext
  intro r s
  rw [coe_torus]
  change φ ((torus j κ : Matrix (Fin 4) (Fin 4) (Fq j)) r s) = _
  rw [coe_torus]
  fin_cases r <;> fin_cases s <;> simp [hφ, map_inv₀]

theorem suzukiGroup_le_comap :
    suzukiGroup j ≤ (suzukiGroup n).comap (Matrix.GeneralLinearGroup.map φ) := by
  rw [suzukiGroup_le_iff]
  refine ⟨fun a b => ?_, ?_⟩
  · rw [Subgroup.mem_comap, map_unipotent φ hφ]
    exact unipotent_mem_suzukiGroup _ _
  · rw [Subgroup.mem_comap, map_weyl φ hφ]
    exact weyl_mem_suzukiGroup

/-- The inclusion `Sz(q₀) → Sz(q)` induced by `φ`. -/
def incl : G j →* G n :=
  ((Matrix.GeneralLinearGroup.map φ).comp (suzukiGroup j).subtype).codRestrict (suzukiGroup n)
    fun x => suzukiGroup_le_comap φ hφ x.2

@[simp] theorem coe_incl (x : G j) :
    ((incl φ hφ x : G n) : GL (Fin 4) (Fq n)) = Matrix.GeneralLinearGroup.map φ (x : GL _ _) :=
  rfl

theorem incl_u (a b : Fq j) : incl φ hφ (u j a b) = u n (φ a) (φ b) :=
  Subtype.ext (map_unipotent φ hφ a b)

theorem incl_h (κ : (Fq j)ˣ) : incl φ hφ (h j κ) = h n (Units.map φ.toMonoidHom κ) :=
  Subtype.ext (map_torus φ hφ κ)

theorem incl_w : incl φ hφ (w j) = w n := Subtype.ext (map_weyl φ hφ)

theorem incl_injective : Function.Injective (incl φ hφ) := by
  intro x y hxy
  apply Subtype.ext
  apply Matrix.GeneralLinearGroup.ext
  intro r s
  have := congrArg (fun z : G n => ((z : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) r s) hxy
  exact φ.injective this

theorem units_map_injective : Function.Injective (Units.map φ.toMonoidHom) := by
  intro κ μ h
  apply Units.ext
  exact φ.injective (congrArg Units.val h)

/-! ### Preimages -/

theorem comap_B (hj : 1 ≤ j) : (B n).comap (incl φ hφ) = B j := by
  have hle : B j ≤ (B n).comap (incl φ hφ) := fun x hx => by
    obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hx
    rw [Subgroup.mem_comap, map_mul, incl_h, incl_u]
    exact mem_B.mpr ⟨_, _, _, rfl⟩
  rcases (B_isCoatom hj).le_iff.mp hle with h | h
  · exfalso
    have : w j ∈ (B n).comap (incl φ hφ) := h ▸ Subgroup.mem_top _
    rw [Subgroup.mem_comap, incl_w] at this
    exact w_not_mem_B this
  · exact h

theorem comap_S (hj : 1 ≤ j) : (S n).comap (incl φ hφ) = S j := by
  refine le_antisymm (fun x hx => ?_) (fun x hx => ?_)
  · have hB : x ∈ B j := comap_B φ hφ hj ▸ Subgroup.comap_mono S_le_B hx
    obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hB
    rw [Subgroup.mem_comap, map_mul, incl_h, incl_u, h_mul_u_mem_S_iff] at hx
    rw [h_mul_u_mem_S_iff]
    exact units_map_injective φ hφ (hx.trans (map_one _).symm)
  · obtain ⟨a, b, rfl⟩ := mem_S.mp hx
    rw [Subgroup.mem_comap, incl_u]
    exact u_mem_S _ _

theorem comap_T (hj : 1 ≤ j) : (T n).comap (incl φ hφ) = T j := by
  refine le_antisymm (fun x hx => ?_) (fun x hx => ?_)
  · have hB : x ∈ B j := comap_B φ hφ hj ▸ Subgroup.comap_mono T_le_B hx
    obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hB
    rw [Subgroup.mem_comap, map_mul, incl_h, incl_u, h_mul_u_mem_T_iff] at hx
    rw [h_mul_u_mem_T_iff]
    exact ⟨φ.injective (hx.1.trans (map_zero φ).symm), φ.injective (hx.2.trans (map_zero φ).symm)⟩
  · obtain ⟨κ, rfl⟩ := mem_T.mp hx
    rw [Subgroup.mem_comap, incl_h]
    exact h_mem_T _

theorem mem_T_of_incl (hj : 1 ≤ j) {x : G j} (hx : incl φ hφ x ∈ T n) : x ∈ T j :=
  (comap_T φ hφ hj).le (Subgroup.mem_comap.mpr hx)

theorem incl_mem_T (hj : 1 ≤ j) {x : G j} (hx : x ∈ T j) : incl φ hφ x ∈ T n :=
  Subgroup.mem_comap.mp ((comap_T φ hφ hj).ge hx)

theorem comap_N (hj : 1 ≤ j) (hn : 1 ≤ n) : (N n).comap (incl φ hφ) = N j := by
  refine le_antisymm (fun x hx => ?_) (fun x hx => ?_)
  · rcases N_dihedral hn _ (Subgroup.mem_comap.mp hx) with h1 | h1
    · exact T_le_N (mem_T_of_incl φ hφ hj h1)
    · have hxw : x * w j ∈ T j := by
        refine mem_T_of_incl φ hφ hj ?_
        rw [map_mul, incl_w]
        exact h1
      have : x = (x * w j) * w j := by rw [mul_assoc, w_mul_w, mul_one]
      rw [this]
      exact (N j).mul_mem (T_le_N hxw) w_mem_normalizer_T
  · rw [Subgroup.mem_comap]
    rcases N_dihedral hj x hx with h1 | h1
    · exact T_le_N (incl_mem_T φ hφ hj h1)
    · have : incl φ hφ x = incl φ hφ (x * w j) * w n := by
        rw [map_mul, incl_w, mul_assoc, w_mul_w, mul_one]
      rw [this]
      exact (N n).mul_mem (T_le_N (incl_mem_T φ hφ hj h1)) w_mem_normalizer_T

theorem comap_Z (hj : 1 ≤ j) (hn : 1 ≤ n) : (Z n).comap (incl φ hφ) = Z j := by
  refine le_antisymm (fun x hx => ?_) (fun x hx => ?_)
  · have hS : x ∈ S j := (comap_S φ hφ hj).le (Subgroup.comap_mono inf_le_left hx)
    obtain ⟨a, b, rfl⟩ := mem_S.mp hS
    rw [Subgroup.mem_comap, incl_u] at hx
    obtain ⟨b', hb'⟩ := (mem_Z hn).mp hx
    have ha : φ a = 0 := (u_inj.mp hb').1.symm
    rw [φ.injective (ha.trans (map_zero φ).symm)]
    exact u_zero_mem_Z hj b
  · obtain ⟨b, rfl⟩ := (mem_Z hj).mp hx
    rw [Subgroup.mem_comap, incl_u, map_zero]
    exact u_zero_mem_Z hn _

/-! ### The subfield subgroup `G₀ = range ψ` -/

theorem range_inf_eq_map (X : Subgroup (G n)) :
    (incl φ hφ).range ⊓ X = (X.comap (incl φ hφ)).map (incl φ hφ) :=
  (Subgroup.map_comap_eq _ X).symm

theorem card_map_incl (K : Subgroup (G j)) : Nat.card (K.map (incl φ hφ)) = Nat.card K :=
  Subgroup.card_map_of_injective (incl_injective φ hφ)

theorem card_range_incl : Nat.card (incl φ hφ).range = Nat.card (G j) := by
  rw [MonoidHom.range_eq_map, card_map_incl, Subgroup.card_top]

theorem card_range_inf (X : Subgroup (G n)) :
    Nat.card ↥((incl φ hφ).range ⊓ X) = Nat.card ↥(X.comap (incl φ hφ)) := by
  rw [range_inf_eq_map, card_map_incl]

theorem card_G0 (hj : 1 ≤ j) : Nat.card (incl φ hφ).range =
    (2 ^ (2 * j + 1)) ^ 2 * ((2 ^ (2 * j + 1)) ^ 2 + 1) * (2 ^ (2 * j + 1) - 1) := by
  rw [card_range_incl, card_suzukiGroup hj]

theorem card_G0_T (hj : 1 ≤ j) :
    Nat.card ↥((incl φ hφ).range ⊓ T n) = 2 ^ (2 * j + 1) - 1 := by
  rw [card_range_inf, comap_T φ hφ hj, card_T]

theorem card_G0_B (hj : 1 ≤ j) :
    Nat.card ↥((incl φ hφ).range ⊓ B n) = (2 ^ (2 * j + 1)) ^ 2 * (2 ^ (2 * j + 1) - 1) := by
  rw [card_range_inf, comap_B φ hφ hj, card_B]

theorem card_G0_N (hj : 1 ≤ j) (hn : 1 ≤ n) :
    Nat.card ↥((incl φ hφ).range ⊓ N n) = 2 * (2 ^ (2 * j + 1) - 1) := by
  rw [card_range_inf, comap_N φ hφ hj hn, card_N hj]

theorem G0_nonsolvable (hj : 1 ≤ j) : ¬ Group.IsSolvable (incl φ hφ).range := by
  intro hs
  exact not_isSolvable hj (Group.isSolvable_of_isSolvable_injective
    (f := (incl φ hφ).rangeRestrict) (MonoidHom.rangeRestrict_injective_iff.mpr
      (incl_injective φ hφ)))

/-- A subgroup of `G₀ = range ψ` is the image of its preimage. -/
theorem eq_map_comap {H : Subgroup (G n)} (hH : H ≤ (incl φ hφ).range) :
    H = (H.comap (incl φ hφ)).map (incl φ hφ) := by
  rw [Subgroup.map_comap_eq, inf_eq_right.mpr hH]

theorem comap_range_inf (X : Subgroup (G n)) :
    ((incl φ hφ).range ⊓ X).comap (incl φ hφ) = X.comap (incl φ hφ) := by
  ext x
  simp only [Subgroup.mem_comap, Subgroup.mem_inf, MonoidHom.mem_range, exists_apply_eq_apply,
    true_and]

/-- **`B₀` is maximal in `G₀`.** -/
theorem G0_B_coatom (hj : 1 ≤ j) (H : Subgroup (G n)) (h1 : (incl φ hφ).range ⊓ B n ≤ H)
    (h2 : H ≤ (incl φ hφ).range) : H = (incl φ hφ).range ⊓ B n ∨ H = (incl φ hφ).range := by
  have hH := eq_map_comap φ hφ h2
  have hle : B j ≤ H.comap (incl φ hφ) := by
    rw [← comap_B φ hφ hj, ← comap_range_inf]
    exact Subgroup.comap_mono h1
  rcases (B_isCoatom hj).le_iff.mp hle with h | h
  · right; rw [hH, h, ← MonoidHom.range_eq_map]
  · left; rw [hH, h, range_inf_eq_map, comap_B φ hφ hj]

/-- **The subgroups between `T₀` and `B₀`** are `T₀`, `ψ(R₀)` and `B₀`. -/
theorem G0_T_between (hj : 1 ≤ j) (H : Subgroup (G n)) (h1 : (incl φ hφ).range ⊓ T n ≤ H)
    (h2 : H ≤ (incl φ hφ).range ⊓ B n) :
    H = (incl φ hφ).range ⊓ T n ∨ H = (R j).map (incl φ hφ) ∨ H = (incl φ hφ).range ⊓ B n := by
  have hH := eq_map_comap φ hφ (h2.trans inf_le_left)
  have hT : T j ≤ H.comap (incl φ hφ) := by
    rw [← comap_T φ hφ hj, ← comap_range_inf]
    exact Subgroup.comap_mono h1
  have hB : H.comap (incl φ hφ) ≤ B j :=
    calc H.comap (incl φ hφ) ≤ ((incl φ hφ).range ⊓ B n).comap (incl φ hφ) :=
          Subgroup.comap_mono h2
      _ = B j := by rw [comap_range_inf, comap_B φ hφ hj]
  rcases T_between hj hT hB with h | h | h
  · left; rw [hH, h, range_inf_eq_map, comap_T φ hφ hj]
  · right; left; rw [hH, h]
  · right; right; rw [hH, h, range_inf_eq_map, comap_B φ hφ hj]

/-- `szR S T G₀ = ψ(R₀)`. -/
theorem szR_eq (hj : 1 ≤ j) :
    RankOne.szR (S n) (T n) (incl φ hφ).range = (R j).map (incl φ hφ) := by
  rw [RankOne.szR, R, Subgroup.map_sup, range_inf_eq_map φ hφ (T n), comap_T φ hφ hj]
  congr 1
  ext x
  constructor
  · rintro ⟨⟨⟨y, rfl⟩, hxS⟩, hxC⟩
    have hyS : y ∈ S j := (comap_S φ hφ hj).le hxS
    refine ⟨y, ⟨hyS, Subgroup.mem_centralizer_iff.mpr fun s hs => incl_injective φ hφ ?_⟩, rfl⟩
    rw [map_mul, map_mul]
    exact Subgroup.mem_centralizer_iff.mp hxC (incl φ hφ s)
      ⟨⟨s, rfl⟩, Subgroup.mem_comap.mp ((comap_S φ hφ hj).ge hs)⟩
  · rintro ⟨y, ⟨hyS, hyC⟩, rfl⟩
    refine ⟨⟨⟨y, rfl⟩, Subgroup.mem_comap.mp ((comap_S φ hφ hj).ge hyS)⟩,
      Subgroup.mem_centralizer_iff.mpr ?_⟩
    rintro _ ⟨⟨s, rfl⟩, hs⟩
    rw [← map_mul, ← map_mul,
      Subgroup.mem_centralizer_iff.mp hyC s ((comap_S φ hφ hj).le (Subgroup.mem_comap.mpr hs))]

/-- **`|R| = q₀(q₀ - 1)`**. -/
theorem card_szR (hj : 1 ≤ j) :
    Nat.card (RankOne.szR (S n) (T n) (incl φ hφ).range) =
      2 ^ (2 * j + 1) * (2 ^ (2 * j + 1) - 1) := by
  rw [szR_eq φ hφ hj, card_map_incl, card_R hj]

/-- An element `u(c, d)` of `G₀` has `c, d ∈ φ(𝔽_{q₀})`. -/
theorem exists_of_u_mem (hj : 1 ≤ j) {c d : Fq n} (hm : u n c d ∈ (incl φ hφ).range) :
    (∃ a, φ a = c) ∧ ∃ b, φ b = d := by
  have : u n c d ∈ (incl φ hφ).range ⊓ S n := ⟨hm, u_mem_S c d⟩
  rw [range_inf_eq_map, comap_S φ hφ hj] at this
  obtain ⟨y, hy, hyx⟩ := this
  obtain ⟨a, b, rfl⟩ := mem_S.mp hy
  rw [incl_u, u_inj] at hyx
  exact ⟨⟨a, hyx.1⟩, ⟨b, hyx.2⟩⟩

theorem mem_range_of_h {κ : (Fq n)ˣ}
    (h1 : (κ : Fq n) ^ 2 ^ (n + 1) / (κ : Fq n) ^ 2 ∈ Set.range φ)
    (h2 : 1 / (κ : Fq n) ^ 2 ^ (n + 1) ∈ Set.range φ) : h n κ ∈ (incl φ hφ).range := by
  obtain ⟨a₁, ha₁⟩ := h1
  obtain ⟨a₂, ha₂⟩ := h2
  have hκ0 : (κ : Fq n) ≠ 0 := κ.ne_zero
  have hsq : φ ((a₂ * a₁)⁻¹) = (κ : Fq n) ^ 2 := by
    rw [map_inv₀, map_mul, ha₁, ha₂]
    field_simp
  have hκ : φ (((a₂ * a₁)⁻¹) ^ 2 ^ (2 * n)) = κ := by
    rw [map_pow, hsq, ← pow_mul, ← pow_succ']
    exact pow_q _
  have hc : ((a₂ * a₁)⁻¹) ^ 2 ^ (2 * n) ≠ 0 := by
    intro h0
    rw [h0, map_zero] at hκ
    exact hκ0 hκ.symm
  refine ⟨h j (Units.mk0 _ hc), ?_⟩
  rw [incl_h]
  congr 1
  exact Units.ext hκ

/-- **`N(G₀) ⊓ N(B₀) ⊓ N(T₀) = T₀`.** -/
theorem G0_normalizers (hj : 1 ≤ j) (hn : 1 ≤ n) :
    Subgroup.normalizer (((incl φ hφ).range : Subgroup (G n)) : Set (G n)) ⊓
        Subgroup.normalizer ((((incl φ hφ).range ⊓ B n : Subgroup (G n))) : Set (G n)) ⊓
        Subgroup.normalizer ((((incl φ hφ).range ⊓ T n : Subgroup (G n))) : Set (G n)) =
      (incl φ hφ).range ⊓ T n := by
  set G₀ := (incl φ hφ).range
  refine le_antisymm ?_ (le_inf (le_inf (fun x hx => Subgroup.le_normalizer hx.1)
    (fun x hx => Subgroup.le_normalizer ⟨hx.1, T_le_B hx.2⟩)) Subgroup.le_normalizer)
  rintro x ⟨⟨-, hxB⟩, hxT⟩
  have hne : G₀ ⊓ T n ≠ ⊥ := by
    intro h0
    have := card_G0_T φ hφ hj
    rw [h0, Subgroup.card_bot] at this
    have := eight_le_q hj
    omega
  have hN : x ∈ N n := by
    have := Points.normalizer_le_normalizer_tor (torusData hn) (three_le_q hn) (sylowS'_ne hn).symm
      (T₀ := G₀ ⊓ T n) (by rw [← T_eq_tor hn]; exact inf_le_right) hne hxT
    rwa [← T_eq_tor hn] at this
  have hu : ∀ c d : Fq j, u n (φ c) (φ d) ∈ G₀ ⊓ B n := fun c d =>
    ⟨⟨u j c d, incl_u φ hφ c d⟩, u_mem_B _ _⟩
  have hconj : ∀ c d : Fq j, x * u n (φ c) (φ d) * x⁻¹ ∈ G₀ ⊓ B n := fun c d =>
    (Subgroup.mem_normalizer_iff.mp hxB _).mp (hu c d)
  rcases N_dihedral hn x hN with hx | hx
  · obtain ⟨κ, rfl⟩ := mem_T.mp hx
    refine ⟨?_, hx⟩
    have e1 := (hconj 1 0).1
    have e2 := (hconj 0 1).1
    rw [map_one, map_zero, h_conj_u, mul_one, zero_div] at e1
    rw [map_one, map_zero, h_conj_u, mul_zero] at e2
    exact mem_range_of_h φ hφ (exists_of_u_mem φ hφ hj e1).1 (exists_of_u_mem φ hφ hj e2).2
  · exfalso
    have e := (hconj 1 0).2
    rw [map_one, map_zero] at e
    have : w n * u n 1 0 * w n ∈ B n := by
      have h' : w n * u n 1 0 * w n = (x * w n)⁻¹ * (x * u n 1 0 * x⁻¹) * (x * w n) := by
        rw [show (x * w n)⁻¹ * (x * u n 1 0 * x⁻¹) * (x * w n) = (w n)⁻¹ * u n 1 0 * w n by
          group, w_inv]
      rw [h']
      exact (B n).mul_mem ((B n).mul_mem ((B n).inv_mem (T_le_B hx)) e) (T_le_B hx)
    have := (weyl_mul_unipotent_mul_weyl_mem_borelSubgroup_iff n (a := 1) (b := 0)).mp
      (Subgroup.mem_subgroupOf.mp this)
    exact one_ne_zero this.1

end Incl

/-! ### The subfield subgroups `G0 n j` -/

/-- **The subfield subgroup `G0 n j ≅ Sz(2^(2j+1))` of `Sz(2^(2n+1))`** (for `2j+1 ∣ 2n+1`;
`⊤` otherwise). -/
def G0 (n j : ℕ) : Subgroup (G n) :=
  if h : (2 * j + 1) ∣ (2 * n + 1) then
    (incl (exists_embedding h).choose (exists_embedding h).choose_spec).range
  else ⊤

theorem G0_eq {n j : ℕ} (h : (2 * j + 1) ∣ (2 * n + 1)) :
    G0 n j = (incl (exists_embedding h).choose (exists_embedding h).choose_spec).range := by
  simp [G0, h]

theorem G0_mulEquiv {n j : ℕ} (h : (2 * j + 1) ∣ (2 * n + 1)) : Nonempty (G0 n j ≃* G j) := by
  rw [G0_eq h]
  exact ⟨(MonoidHom.ofInjective (incl_injective _ _)).symm⟩

section Clauses

variable {n : ℕ} (hn : 1 ≤ n)
include hn

/-! The clauses of `SzSubgroupData` for `G0` (`Data/RankOneData.lean`). -/

theorem card_G0_T' : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card ↥(G0 n j ⊓ T n) = 2 ^ (2 * j + 1) - 1 := fun j hj hd => by
  rw [G0_eq hd]; exact card_G0_T _ _ hj

theorem card_G0_B' : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card ↥(G0 n j ⊓ B n) = (2 ^ (2 * j + 1)) ^ 2 * (2 ^ (2 * j + 1) - 1) := fun j hj hd => by
  rw [G0_eq hd]; exact card_G0_B _ _ hj

theorem card_G0_N' : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card ↥(G0 n j ⊓ N n) = 2 * (2 ^ (2 * j + 1) - 1) := fun j hj hd => by
  rw [G0_eq hd]; exact card_G0_N _ _ hj hn

theorem G0_B_coatom' : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) → ∀ H : Subgroup (G n),
    G0 n j ⊓ B n ≤ H → H ≤ G0 n j → H = G0 n j ⊓ B n ∨ H = G0 n j := fun j hj hd => by
  rw [G0_eq hd]; exact G0_B_coatom _ _ hj

theorem G0_T_between' : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) → ∀ H : Subgroup (G n),
    G0 n j ⊓ T n ≤ H → H ≤ G0 n j ⊓ B n →
      H = G0 n j ⊓ T n ∨ H = RankOne.szR (S n) (T n) (G0 n j) ∨ H = G0 n j ⊓ B n :=
  fun j hj hd => by
    rw [G0_eq hd, szR_eq _ _ hj]; exact G0_T_between _ _ hj

theorem G0_normalizers' : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Subgroup.normalizer (G0 n j) ⊓ Subgroup.normalizer (G0 n j ⊓ B n) ⊓ Subgroup.normalizer (G0 n j ⊓ T n) =
      G0 n j ⊓ T n := fun j hj hd => by
  rw [G0_eq hd]; exact G0_normalizers _ _ hj hn

theorem card_G0' : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card (G0 n j) =
      (2 ^ (2 * j + 1)) ^ 2 * ((2 ^ (2 * j + 1)) ^ 2 + 1) * (2 ^ (2 * j + 1) - 1) :=
  fun j hj hd => by
    rw [G0_eq hd]; exact card_G0 _ _ hj

theorem G0_nonsolvable' : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    ¬ Group.IsSolvable (G0 n j) := fun j hj hd => by
  rw [G0_eq hd]; exact G0_nonsolvable _ _ hj

theorem card_R' : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card (RankOne.szR (S n) (T n) (G0 n j)) = 2 ^ (2 * j + 1) * (2 ^ (2 * j + 1) - 1) :=
  fun j hj hd => by
    rw [G0_eq hd]; exact card_szR _ _ hj

end Clauses

end CDCompact.Suzuki
