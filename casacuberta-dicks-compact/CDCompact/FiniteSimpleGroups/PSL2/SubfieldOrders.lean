/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Subfield

/-!
# `PSL₂(q)`: orders and structure of the subfield subgroups

`F` finite, `K ≤ F` a subfield, `G0 = subfieldSubgroup K = G ∩ PGL₂(K)`.

* `PSL2.mk_mem_subfieldSubgroup_iff`: `[A] ∈ G0 ↔ ∃ c ≠ 0, c·A` has entries in `K`;
* membership of translations (`x ∈ K`), of `diag(a, a⁻¹)` (`a² ∈ K`) and of the Weyl element;
  `G0` maps `∞` and `0` into `P¹(K) ⊆ P¹(F)`;
* `T₀ = G0 ⊓ T = {[diag(a, a⁻¹)] : a² ∈ K}` and `|T₀| = |K^× ∩ F^{×2}|` (`card_inf_splitTorus`);
  `card_sqImg_mul`: `|T₀| · δ₀ = q₀ - 1` with `δ₀ = 1` if `p = 2` or `[F : K]` even (every element of
  `K` is a square in `F`), `δ₀ = gcd(2, q₀ - 1)` otherwise (Euler's criterion: a nonsquare of `K`
  stays a nonsquare in `F` when `[F : K]` is odd);
* `|S₀| = q₀`, `B₀ = S₀ T₀` (`card_inf_borel`), `|N₀| = 2|T₀|` (`card_inf_monomial`), and
  `|G0| = (q₀ + 1)|B₀|` (`card_subfieldSubgroup_eq`, orbit of `∞` is `P¹(K)`);
* `inf_borel_coatom` (`B₀` maximal in `G0`, via Bruhat `g = u w b`), `inf_splitTorus_max` (`T₀`
  maximal in `B₀`: every element of `K` is a sum of two squares), `normalizers_inf`
  (`N(G0) ⊓ N(B₀) ⊓ N(T₀) = T₀` when `T₀ ≠ 1`), `not_isSolvable_subfieldSubgroup` (`G0 ⊇` image of
  `SL₂(K)`, `|K| ≥ 4`);
* `card_subfieldPow_galoisField`: `|𝔽_{p^j}| = p^j` inside `GaloisField p k` for `j ∣ k`.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open CFSG.Glauberman.Dickson
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-! ### Membership -/

theorem mk_mem_subfieldSubgroup_iff (K : Subfield F) (A : SL(2, F)) :
    (A : PSL(2, F)) ∈ subfieldSubgroup K ↔ ∃ c : F, c ≠ 0 ∧ ∀ i j, c * A i j ∈ K := by
  rw [mem_subfieldSubgroup_iff]
  have hA : h826_pslToPGL (A : PSL(2, F)) =
      Matrix.ProjGenLinGroup.mk (Matrix.SpecialLinearGroup.toGL A) := h826_pslToPGL_mk A
  rw [hA]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨M, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective y
    rw [h826_pglMap_mk, Matrix.ProjGenLinGroup.mk_eq_mk_iff] at hy
    obtain ⟨u, hu⟩ := hy
    refine ⟨(u⁻¹ : Fˣ), Units.ne_zero _, fun i j => ?_⟩
    have h := congrArg (fun g : GL (Fin 2) F => (g : Matrix (Fin 2) (Fin 2) F) i j) hu
    have h' : A i j = K.subtype ((M : Matrix (Fin 2) (Fin 2) K) i j) * (u : F) := by
      simp [Matrix.GeneralLinearGroup.map] at h
      exact h.symm
    rw [h']
    have : (u⁻¹ : Fˣ) * (K.subtype ((M : Matrix (Fin 2) (Fin 2) K) i j) * (u : F)) =
        K.subtype ((M : Matrix (Fin 2) (Fin 2) K) i j) := by
      rw [mul_comm, mul_assoc, Units.mul_inv, mul_one]
    rw [this]
    exact ((M : Matrix (Fin 2) (Fin 2) K) i j).2
  · rintro ⟨c, hc, hK⟩
    let M : Matrix (Fin 2) (Fin 2) K := fun i j => ⟨c * A i j, hK i j⟩
    have hdet : (M.det : F) = c ^ 2 := by
      rw [Matrix.det_fin_two]
      simp only [M, Subfield.coe_sub, Subfield.coe_mul]
      have := SL_det A
      linear_combination c ^ 2 * this
    have hdet0 : M.det ≠ 0 := by
      intro h
      rw [h] at hdet
      exact pow_ne_zero 2 hc (by simpa using hdet.symm)
    refine ⟨Matrix.ProjGenLinGroup.mk (Matrix.GeneralLinearGroup.mkOfDetNeZero M hdet0), ?_⟩
    rw [h826_pglMap_mk, eq_comm, Matrix.ProjGenLinGroup.mk_eq_mk_iff]
    refine ⟨Units.mk0 c hc, ?_⟩
    ext i j
    simp [Matrix.GeneralLinearGroup.map, Matrix.GeneralLinearGroup.mkOfDetNeZero, M, mul_comm]
    rfl

variable (K : Subfield F)

theorem mk_mem_subfieldSubgroup_of_entries {A : SL(2, F)} (h : ∀ i j, A i j ∈ K) :
    (A : PSL(2, F)) ∈ subfieldSubgroup K :=
  (mk_mem_subfieldSubgroup_iff K A).mpr ⟨1, one_ne_zero, fun i j => by rw [one_mul]; exact h i j⟩

theorem transvection_entries (x : F) :
    (SpecialLinearGroup.transvection (zero_ne_one' (Fin 2)) x : SL(2, F)) 0 0 = 1 ∧
    (SpecialLinearGroup.transvection (zero_ne_one' (Fin 2)) x : SL(2, F)) 0 1 = x ∧
    (SpecialLinearGroup.transvection (zero_ne_one' (Fin 2)) x : SL(2, F)) 1 0 = 0 ∧
    (SpecialLinearGroup.transvection (zero_ne_one' (Fin 2)) x : SL(2, F)) 1 1 = 1 := by
  simp [SpecialLinearGroup.transvection_coe]

/-- A translation `z ↦ z + x` lies in `G0` iff `x ∈ K`. -/
theorem upperRightHom_mem_subfieldSubgroup_iff {x : F} :
    upperRightHom x ∈ subfieldSubgroup K ↔ x ∈ K := by
  obtain ⟨e00, e01, e10, e11⟩ := transvection_entries x
  rw [upperRightHom_apply, mk_mem_subfieldSubgroup_iff]
  constructor
  · rintro ⟨c, hc, h⟩
    have h0 := h 0 0
    have h1 := h 0 1
    rw [e00, mul_one] at h0
    rw [e01] at h1
    have : x = c⁻¹ * (c * x) := by field_simp
    rw [this]
    exact K.mul_mem (K.inv_mem h0) h1
  · intro hx
    refine ⟨1, one_ne_zero, fun i j => ?_⟩
    fin_cases i <;> fin_cases j
    · simp only [Fin.zero_eta, Fin.isValue, e00, mul_one]; exact K.one_mem
    · simp only [Fin.zero_eta, Fin.isValue, Fin.mk_one, e01, one_mul]; exact hx
    · simp only [Fin.mk_one, Fin.isValue, Fin.zero_eta, e10, mul_zero]; exact K.zero_mem
    · simp only [Fin.mk_one, Fin.isValue, e11, mul_one]; exact K.one_mem

/-- `[diag(a, a⁻¹)] ∈ G0` iff `a² ∈ K`. -/
theorem diagHom_mem_subfieldSubgroup_iff {a : Fˣ} :
    diagHom F a ∈ subfieldSubgroup K ↔ (a : F) ^ 2 ∈ K := by
  rw [diagHom_apply, mk_mem_subfieldSubgroup_iff]
  have ha : (a : F) ≠ 0 := a.ne_zero
  constructor
  · rintro ⟨c, hc, h⟩
    have h0 := h 0 0
    have h1 := h 1 1
    simp only [diagSL, Fin.isValue] at h0 h1
    simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.empty_val',
      Matrix.cons_val_fin_one, Matrix.cons_val_one, Fin.isValue] at h0 h1
    have : (a : F) ^ 2 = (c * a) * (c * (a⁻¹ : Fˣ))⁻¹ := by
      rw [Units.val_inv_eq_inv_val]; field_simp
    rw [this]
    exact K.mul_mem h0 (K.inv_mem h1)
  · intro h
    refine ⟨a, ha, fun i j => ?_⟩
    fin_cases i <;> fin_cases j <;> simp [diagSL, ← sq, h, K.zero_mem, K.one_mem]

theorem weyl_mem_subfieldSubgroup : weyl F ∈ subfieldSubgroup K := by
  apply mk_mem_subfieldSubgroup_of_entries
  intro i j
  fin_cases i <;> fin_cases j <;> simp [weylSL, K.zero_mem, K.one_mem, K.neg_mem]

/-- `G0` maps `∞` into `P¹(K)`. -/
theorem smul_infty_of_mem_subfieldSubgroup {g : PSL(2, F)} (hg : g ∈ subfieldSubgroup K) :
    g • (∞ : OnePoint F) = ∞ ∨ ∃ x ∈ K, g • (∞ : OnePoint F) = (x : OnePoint F) := by
  obtain ⟨A, rfl⟩ := mk_surjective g
  rw [mk_apply] at hg ⊢
  by_cases h10 : A 1 0 = 0
  · exact Or.inl ((mk_smul_infty_eq_infty_iff A).mpr h10)
  · right
    obtain ⟨c, hc, h⟩ := (mk_mem_subfieldSubgroup_iff K A).mp hg
    refine ⟨(c * A 0 0) * (c * A 1 0)⁻¹, K.mul_mem (h 0 0) (K.inv_mem (h 1 0)), ?_⟩
    rw [mk_smul_infty_eq_coe_iff]
    refine ⟨h10, ?_⟩
    field_simp

/-- `G0` maps `0` into `P¹(K)`. -/
theorem smul_zero_of_mem_subfieldSubgroup {g : PSL(2, F)} (hg : g ∈ subfieldSubgroup K) :
    g • ((0 : F) : OnePoint F) = ∞ ∨ ∃ x ∈ K, g • ((0 : F) : OnePoint F) = (x : OnePoint F) := by
  obtain ⟨A, rfl⟩ := mk_surjective g
  rw [mk_apply] at hg ⊢
  by_cases h11 : A 1 1 = 0
  · exact Or.inl ((mk_smul_zero_eq_infty_iff A).mpr h11)
  · right
    obtain ⟨c, hc, h⟩ := (mk_mem_subfieldSubgroup_iff K A).mp hg
    refine ⟨(c * A 0 1) * (c * A 1 1)⁻¹, K.mul_mem (h 0 1) (K.inv_mem (h 1 1)), ?_⟩
    rw [mk_smul_zero_eq_coe_iff]
    refine ⟨h11, ?_⟩
    field_simp
/-! ### The torus `T₀ = G0 ⊓ T` -/

/-- `{a ∈ Fˣ : a² ∈ K}`. -/
def sqPre : Subgroup Fˣ where
  carrier := {a | (a : F) ^ 2 ∈ K}
  one_mem' := by simp [K.one_mem]
  mul_mem' := by
    intro a b ha hb
    simp only [Set.mem_ofPred_eq, Units.val_mul, mul_pow] at *
    exact K.mul_mem ha hb
  inv_mem' := by
    intro a ha
    simp only [Set.mem_ofPred_eq, Units.val_inv_eq_inv_val, inv_pow] at *
    exact K.inv_mem ha

theorem mem_sqPre {a : Fˣ} : a ∈ sqPre K ↔ (a : F) ^ 2 ∈ K := Iff.rfl

/-- `T₀ = {[diag(a, a⁻¹)] : a² ∈ K}`. -/
theorem subfieldSubgroup_inf_splitTorus :
    subfieldSubgroup K ⊓ splitTorus F = (sqPre K).map (diagHom F) := by
  ext t
  constructor
  · rintro ⟨h0, hT⟩
    rw [splitTorus_eq_range] at hT
    obtain ⟨a, rfl⟩ := hT
    exact ⟨a, (diagHom_mem_subfieldSubgroup_iff K).mp h0, rfl⟩
  · rintro ⟨a, ha, rfl⟩
    refine ⟨(diagHom_mem_subfieldSubgroup_iff K).mpr ha, ?_⟩
    rw [splitTorus_eq_range]
    exact ⟨a, rfl⟩

theorem diagSL_eq_one_iff (a : Fˣ) : diagSL F a = 1 ↔ (a : F) = 1 := by
  constructor
  · intro h
    have := congrArg (fun A : SL(2, F) => A 0 0) h
    simpa [diagSL] using this
  · intro h
    ext i j
    fin_cases i <;> fin_cases j <;> simp [diagSL, h]

theorem diagSL_eq_neg_one_iff (a : Fˣ) : diagSL F a = -1 ↔ (a : F) = -1 := by
  constructor
  · intro h
    have := congrArg (fun A : SL(2, F) => A 0 0) h
    simpa [diagSL] using this
  · intro h
    ext i j
    fin_cases i <;> fin_cases j <;> simp [diagSL, h]

theorem ker_diagHom : (diagHom F).ker = (powMonoidHom 2 : Fˣ →* Fˣ).ker := by
  ext a
  rw [MonoidHom.mem_ker, MonoidHom.mem_ker, diagHom_apply, mk_eq_one_iff, mem_center_SL_iff,
    diagSL_eq_one_iff, diagSL_eq_neg_one_iff, powMonoidHom_apply, Units.ext_iff, Units.val_pow_eq_pow_val,
    Units.val_one, sq, mul_self_eq_one_iff]

theorem ker_sq_le_sqPre : (powMonoidHom 2 : Fˣ →* Fˣ).ker ≤ sqPre K := by
  intro a ha
  rw [MonoidHom.mem_ker, powMonoidHom_apply] at ha
  rw [mem_sqPre, ← Units.val_pow_eq_pow_val, ha, Units.val_one]
  exact K.one_mem

/-- The squares of `sqPre K`: `{b ∈ Kˣ : b is a square in F}`. -/
def sqImg : Subgroup Fˣ := (sqPre K).map (powMonoidHom 2)

/-- `|T₀| = |sqImg K|`. -/
theorem card_inf_splitTorus :
    Nat.card ↥(subfieldSubgroup K ⊓ splitTorus F) = Nat.card (sqImg K) := by
  have h1 := Subgroup.card_map_mul_card_ker (diagHom F) (A := sqPre K)
    (by rw [ker_diagHom]; exact ker_sq_le_sqPre K)
  have h2 := Subgroup.card_map_mul_card_ker (powMonoidHom 2 : Fˣ →* Fˣ) (A := sqPre K) (ker_sq_le_sqPre K)
  rw [ker_diagHom] at h1
  rw [subfieldSubgroup_inf_splitTorus, sqImg]
  exact Nat.eq_of_mul_eq_mul_right Nat.card_pos (h1.trans h2.symm)

/-- The units of `K`, as a subgroup of `Fˣ`. -/
def unitsK : Subgroup Fˣ := (Units.map K.subtype.toMonoidHom).range

theorem mem_unitsK {b : Fˣ} : b ∈ unitsK K ↔ (b : F) ∈ K := by
  constructor
  · rintro ⟨c, rfl⟩
    exact (c : K).2
  · intro h
    have hb : (⟨b, h⟩ : K) ≠ 0 := fun e => b.ne_zero (congrArg Subtype.val e)
    exact ⟨Units.mk0 _ hb, Units.ext rfl⟩

theorem card_unitsK : Nat.card (unitsK K) = Nat.card K - 1 := by
  rw [unitsK, ← Nat.card_congr (MonoidHom.ofInjective (Units.map_injective
    (f := K.subtype.toMonoidHom) Subtype.val_injective)).toEquiv, Nat.card_units]

theorem sqImg_le_unitsK : sqImg K ≤ unitsK K := by
  rintro _ ⟨a, ha, rfl⟩
  rw [mem_unitsK, powMonoidHom_apply, Units.val_pow_eq_pow_val]
  exact ha

theorem mem_sqImg_iff {b : Fˣ} : b ∈ sqImg K ↔ b ∈ unitsK K ∧ IsSquare b := by
  constructor
  · intro h
    refine ⟨sqImg_le_unitsK K h, ?_⟩
    obtain ⟨a, -, rfl⟩ := h
    exact ⟨a, by rw [powMonoidHom_apply, sq]⟩
  · rintro ⟨hb, a, rfl⟩
    refine ⟨a, ?_, by rw [powMonoidHom_apply, sq]⟩
    show (a : F) ^ 2 ∈ K
    rw [sq, ← Units.val_mul]
    exact (mem_unitsK K).mp hb

/-! ### Counting `sqImg K` -/

theorem exists_pow_eq_mul_add_one (r : ℕ) (hr : Even r) (m : ℕ) :
    ∃ s, (r + 1) ^ m = r * s + 1 ∧ (Even s ↔ Even m) := by
  induction m with
  | zero => exact ⟨0, by simp, by simp⟩
  | succ m ih =>
    obtain ⟨s, hs, hpar⟩ := ih
    refine ⟨s * (r + 1) + 1, by rw [pow_succ, hs]; ring, ?_⟩
    have hr1 : ¬ Even (r + 1) := by rw [Nat.even_add_one]; exact not_not.mpr hr
    rw [Nat.even_add_one, Nat.even_add_one, Nat.even_mul, ← hpar]
    tauto

theorem coe_pow_card_sub_one_of_mem {b : Fˣ} (hb : (b : F) ∈ K) :
    (b : F) ^ (Nat.card K - 1) = 1 := by
  have := Fintype.ofFinite K
  have h0 : (⟨b, hb⟩ : K) ≠ 0 := fun e => b.ne_zero (congrArg Subtype.val e)
  have h := FiniteField.pow_card_sub_one_eq_one (⟨b, hb⟩ : K) h0
  rw [← Nat.card_eq_fintype_card] at h
  have := congrArg Subtype.val h
  simpa using this

theorem ringChar_subfield_ne_two (h2 : ringChar F ≠ 2) : ringChar K ≠ 2 := by
  classical
  have := Fintype.ofFinite K
  intro hK
  have h := two_eq_zero_of_ringChar (F := K) hK
  apply two_ne_zero_of_ringChar h2
  calc (2 : F) = K.subtype 2 := (map_ofNat _ 2).symm
    _ = 0 := by rw [h, map_zero]
theorem isSquare_unit_of_char_two (h2 : ringChar F = 2) (b : Fˣ) : IsSquare b := by
  obtain ⟨r, hr⟩ := FiniteField.isSquare_of_char_two h2 (b : F)
  have hr0 : r ≠ 0 := by
    rintro rfl
    exact b.ne_zero (by rw [hr, mul_zero])
  exact ⟨Units.mk0 r hr0, Units.ext (by simpa using hr)⟩

theorem card_eq_pow_of_dvd {p j k : ℕ} (hF : Fintype.card F = p ^ k) (hjk : j ∣ k) :
    Fintype.card F = (p ^ j) ^ (k / j) := by
  rw [hF, ← pow_mul, Nat.mul_div_cancel' hjk]

theorem k_ne_zero_of_card {p k : ℕ} (hF : Fintype.card F = p ^ k) : k ≠ 0 := by
  rintro rfl
  have := Fintype.one_lt_card (α := F)
  rw [hF, pow_zero] at this
  omega

/-- Every element of `K` is a square in `F` when `p = 2` or `[F : K]` is even. -/
theorem isSquare_of_mem {p j k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (hK : Nat.card K = p ^ j) (hjk : j ∣ k) (h : p = 2 ∨ (k / j) % 2 = 0)
    {b : Fˣ} (hb : (b : F) ∈ K) : IsSquare b := by
  have hk := k_ne_zero_of_card hF
  have hpF : ringChar F = p := ringChar_eq_of_card hF hk
  by_cases hp2 : p = 2
  · exact isSquare_unit_of_char_two (hpF.trans hp2) b
  have hm : (k / j) % 2 = 0 := h.resolve_left hp2
  have hF2 : ringChar F ≠ 2 := hpF ▸ hp2
  rw [FiniteField.unit_isSquare_iff hF2]
  have hodd : Odd (p ^ j) := (hp.out.odd_of_ne_two hp2).pow
  obtain ⟨t, ht⟩ := hodd
  obtain ⟨s, hs, hpar⟩ := exists_pow_eq_mul_add_one (2 * t) (even_two_mul t) (k / j)
  obtain ⟨u, hu⟩ := hpar.mpr (Nat.even_iff.mpr hm)
  have hcard : Fintype.card F = 2 * (2 * t * u) + 1 := by
    rw [card_eq_pow_of_dvd hF hjk, ht, hs, hu]; ring
  have hdiv : Fintype.card F / 2 = 2 * t * u := by
    rw [hcard]; generalize 2 * t * u = x; omega
  have hb1 : (b : F) ^ (2 * t) = 1 := by
    have := coe_pow_card_sub_one_of_mem K hb
    rwa [hK, ht, Nat.add_sub_cancel] at this
  rw [hdiv, pow_mul, Units.ext_iff, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, hb1]
  simp

/-- For `p` odd and `[F : K]` odd, a nonsquare of `K` stays a nonsquare in `F`. -/
theorem exists_mem_pow_eq_neg_one {p j k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (hK : Nat.card K = p ^ j) (hjk : j ∣ k) (hp2 : p ≠ 2) (hm : (k / j) % 2 = 1) :
    ∃ b : Fˣ, (b : F) ∈ K ∧ b ^ (Fintype.card F / 2) = -1 := by
  classical
  have := Fintype.ofFinite K
  have hk := k_ne_zero_of_card hF
  have hpF : ringChar F = p := ringChar_eq_of_card hF hk
  have hF2 : ringChar F ≠ 2 := hpF ▸ hp2
  have hK2 := ringChar_subfield_ne_two K hF2
  obtain ⟨c, hc⟩ := FiniteField.exists_nonsquare hK2
  have hc0 : c ≠ 0 := by rintro rfl; exact hc ⟨0, by simp⟩
  have hcK : c ^ (Fintype.card K / 2) = -1 :=
    (FiniteField.pow_dichotomy hK2 hc0).resolve_left
      (fun h => hc ((FiniteField.isSquare_iff hK2 hc0).mpr h))
  have hodd : Odd (p ^ j) := (hp.out.odd_of_ne_two hp2).pow
  obtain ⟨t, ht⟩ := hodd
  have hKt : Fintype.card K / 2 = t := by
    rw [Fintype.card_eq_nat_card, hK, ht]; omega
  rw [hKt] at hcK
  obtain ⟨s, hs, hpar⟩ := exists_pow_eq_mul_add_one (2 * t) (even_two_mul t) (k / j)
  have hsodd : Odd s := by
    rw [← Nat.not_even_iff_odd, hpar, Nat.not_even_iff_odd, Nat.odd_iff]; exact hm
  have hcard : Fintype.card F = 2 * (t * s) + 1 := by
    rw [card_eq_pow_of_dvd hF hjk, ht, hs]; ring
  have hdiv : Fintype.card F / 2 = t * s := by
    rw [hcard]; generalize t * s = x; omega
  have hc0' : (c : F) ≠ 0 := fun e => hc0 (Subtype.ext e)
  refine ⟨Units.mk0 (c : F) hc0', c.2, ?_⟩
  rw [hdiv, pow_mul, Units.ext_iff, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val,
    Units.val_mk0]
  have : (c : F) ^ t = -1 := by
    have := congrArg Subtype.val hcK
    simpa using this
  rw [this, hsodd.neg_one_pow, Units.val_neg, Units.val_one]

theorem neg_one_ne_one_units (hF2 : ringChar F ≠ 2) : (-1 : Fˣ) ≠ 1 := by
  intro h
  apply Ring.neg_one_ne_one_of_char_ne_two hF2
  have := congrArg Units.val h
  simpa using this

/-- **`|T₀| · δ₀ = q₀ - 1`** in terms of `sqImg K`, with `δ₀ = 1` if `p = 2` or `[F : K]` is
even, `δ₀ = gcd(2, q₀ - 1)` otherwise. -/
theorem card_sqImg_mul {p j k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (hK : Nat.card K = p ^ j) (hjk : j ∣ k) :
    Nat.card (sqImg K) * (if p ≠ 2 ∧ (k / j) % 2 = 0 then 1 else Nat.gcd 2 (p ^ j - 1)) =
      p ^ j - 1 := by
  have hk := k_ne_zero_of_card hF
  have hpF : ringChar F = p := ringChar_eq_of_card hF hk
  by_cases hall : p = 2 ∨ (k / j) % 2 = 0
  · have heq : sqImg K = unitsK K := by
      refine le_antisymm (sqImg_le_unitsK K) fun b hb => ?_
      exact (mem_sqImg_iff K).mpr ⟨hb, isSquare_of_mem K hF hK hjk hall ((mem_unitsK K).mp hb)⟩
    rw [heq, card_unitsK, hK]
    by_cases hp2 : p = 2
    · subst hp2
      have hj : j ≠ 0 := by
        rintro rfl
        rw [pow_zero] at hK
        have := Fintype.ofFinite K
        have := Fintype.one_lt_card (α := K)
        rw [Fintype.card_eq_nat_card, hK] at this
        omega
      have hodd : (2 ^ j - 1) % 2 = 1 := by
        have h2 : 2 ≤ 2 ^ j := Nat.le_self_pow hj 2
        have := Nat.two_pow_mod_two_eq_zero.mpr (Nat.pos_of_ne_zero hj)
        omega
      have h1 : Nat.gcd 2 (2 ^ j - 1) = 1 := by
        rw [gcd_two_eq]; simp [hodd]
      simp [h1]
    · have hm := hall.resolve_left hp2
      simp [hp2, hm]
  · push Not at hall
    obtain ⟨hp2, hm⟩ := hall
    have hm1 : (k / j) % 2 = 1 := by omega
    have hF2 : ringChar F ≠ 2 := hpF ▸ hp2
    rw [ite_eq_right (fun h => hm h.2)]
    have hodd : Odd (p ^ j) := (hp.out.odd_of_ne_two hp2).pow
    have hg : Nat.gcd 2 (p ^ j - 1) = 2 := by
      obtain ⟨t, ht⟩ := hodd
      rw [ht, Nat.add_sub_cancel]
      exact Nat.gcd_eq_left (dvd_mul_right 2 t)
    rw [hg]
    obtain ⟨b0, hb0K, hb0⟩ := exists_mem_pow_eq_neg_one K hF hK hjk hp2 hm1
    set χ : Fˣ →* Fˣ := powMonoidHom (Fintype.card F / 2)
    have hχ : ∀ x : Fˣ, χ x = 1 ∨ χ x = -1 := by
      intro x
      rcases FiniteField.pow_dichotomy hF2 x.ne_zero with h | h
      · left; exact Units.ext (by simpa [χ] using h)
      · right; exact Units.ext (by simpa [χ] using h)
    have hne := neg_one_ne_one_units hF2
    have hmap : sqImg K = (χ.ker.subgroupOf (unitsK K)).map (unitsK K).subtype := by
      rw [Subgroup.subgroupOf_map_subtype]
      ext b
      rw [mem_sqImg_iff, Subgroup.mem_inf, MonoidHom.mem_ker, FiniteField.unit_isSquare_iff hF2,
        and_comm]
      rfl
    have hidx : (χ.ker.subgroupOf (unitsK K)).index = 2 := by
      rw [Subgroup.index_eq_two_iff]
      refine ⟨⟨b0, (mem_unitsK K).mpr hb0K⟩, fun y => ?_⟩
      rw [Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf, MonoidHom.mem_ker, MonoidHom.mem_ker,
        Subgroup.coe_mul, map_mul]
      have hb : χ b0 = -1 := hb0
      rw [hb]
      rcases hχ y with h | h <;> rw [h]
      · simp [hne]
      · simp [hne]
    have h := Subgroup.card_mul_index (χ.ker.subgroupOf (unitsK K))
    rw [hidx, card_unitsK, hK] at h
    rw [hmap, Subgroup.card_map_of_injective (unitsK K).subtype_injective]
    exact h
/-! ### `S₀`, `B₀ = S₀ T₀`, `N₀ = T₀ ∪ T₀ w` -/

theorem upperRightHom_mem_borel (x : F) : upperRightHom x ∈ borel F := upperRightHom_smul_infty x

/-- `|S₀| = |K|`. -/
theorem card_inf_unipotent : Nat.card ↥(subfieldSubgroup K ⊓ unipotent F) = Nat.card K := by
  symm
  refine Nat.card_eq_of_bijective (fun x : K => (⟨upperRightHom (x : F),
    (upperRightHom_mem_subfieldSubgroup_iff K).mpr x.2, upperRightHom_mem_unipotent _⟩ :
      ↥(subfieldSubgroup K ⊓ unipotent F))) ⟨?_, ?_⟩
  · intro x y h
    exact Subtype.ext (upperRightHom_injective (congrArg Subtype.val h))
  · rintro ⟨g, hg0, hgS⟩
    obtain ⟨x, rfl⟩ := mem_unipotent_iff.mp hgS
    exact ⟨⟨x, (upperRightHom_mem_subfieldSubgroup_iff K).mp hg0⟩, rfl⟩

/-- Every `b ∈ B₀` is a translation by an element of `K` times an element of `T₀`. -/
theorem exists_decomp_inf_borel {b : PSL(2, F)} (hb0 : b ∈ subfieldSubgroup K)
    (hb : b ∈ borel F) :
    ∃ x ∈ K, (upperRightHom x)⁻¹ * b ∈ subfieldSubgroup K ⊓ splitTorus F := by
  rcases smul_zero_of_mem_subfieldSubgroup K hb0 with h | ⟨x, hxK, hx⟩
  · exfalso
    rw [← mem_borel_iff.mp hb, smul_left_cancel_iff] at h
    exact coe_ne_infty 0 h
  · refine ⟨x, hxK, Subgroup.mul_mem _ (Subgroup.inv_mem _
      ((upperRightHom_mem_subfieldSubgroup_iff K).mpr hxK)) hb0, ?_, ?_⟩
    · show ((upperRightHom x)⁻¹ * b) • (∞ : OnePoint F) = ∞
      rw [mul_smul, mem_borel_iff.mp hb, inv_smul_eq_iff, upperRightHom_smul_infty]
    · show ((upperRightHom x)⁻¹ * b) • ((0 : F) : OnePoint F) = (0 : F)
      rw [mul_smul, hx, inv_smul_eq_iff, upperRightHom_smul_coe, zero_add]

/-- `|B₀| = |K| |T₀|`. -/
theorem card_inf_borel : Nat.card ↥(subfieldSubgroup K ⊓ borel F) =
    Nat.card K * Nat.card ↥(subfieldSubgroup K ⊓ splitTorus F) := by
  rw [← Nat.card_prod]
  symm
  refine Nat.card_eq_of_bijective
    (fun st : K × ↥(subfieldSubgroup K ⊓ splitTorus F) => (⟨upperRightHom (st.1 : F) * st.2.1,
      Subgroup.mul_mem _ (upperRightHom_mem_subfieldSubgroup_iff K |>.mpr st.1.2) st.2.2.1,
      Subgroup.mul_mem _ (upperRightHom_mem_borel _) (splitTorus_le_borel st.2.2.2)⟩ :
        ↥(subfieldSubgroup K ⊓ borel F))) ⟨?_, ?_⟩
  · rintro ⟨s, t⟩ ⟨s', t'⟩ h
    have h' : upperRightHom (s : F) * t.1 = upperRightHom (s' : F) * t'.1 := congrArg Subtype.val h
    have hmem : (upperRightHom (s' : F))⁻¹ * upperRightHom (s : F) ∈ unipotent F ⊓ splitTorus F := by
      refine ⟨Subgroup.mul_mem _ (Subgroup.inv_mem _ (upperRightHom_mem_unipotent _))
        (upperRightHom_mem_unipotent _), ?_⟩
      have : (upperRightHom (s' : F))⁻¹ * upperRightHom (s : F) = t'.1 * t.1⁻¹ := by
        rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← h', mul_inv_cancel_right]
      rw [this]
      exact Subgroup.mul_mem _ t'.2.2 (Subgroup.inv_mem _ t.2.2)
    rw [unipotent_inf_splitTorus, Subgroup.mem_bot, inv_mul_eq_one] at hmem
    have hs : s = s' := Subtype.ext (upperRightHom_injective hmem.symm)
    subst hs
    have ht : t = t' := Subtype.ext (mul_left_cancel h')
    rw [ht]
  · rintro ⟨b, hb0, hb⟩
    obtain ⟨x, hxK, hx⟩ := exists_decomp_inf_borel K hb0 hb
    exact ⟨(⟨x, hxK⟩, ⟨_, hx⟩), Subtype.ext (by simp)⟩

/-- `|N₀| = 2 |T₀|` (`q ≥ 4`). -/
theorem card_inf_monomial (hq : 4 ≤ Fintype.card F) :
    Nat.card ↥(subfieldSubgroup K ⊓ monomial F) =
      2 * Nat.card ↥(subfieldSubgroup K ⊓ splitTorus F) := by
  have hle : subfieldSubgroup K ⊓ splitTorus F ≤ subfieldSubgroup K ⊓ monomial F :=
    inf_le_inf_left _ splitTorus_le_monomial
  have hw : weyl F ∈ subfieldSubgroup K ⊓ monomial F :=
    ⟨weyl_mem_subfieldSubgroup K, weyl_mem_monomial hq⟩
  have hidx : ((subfieldSubgroup K ⊓ splitTorus F).subgroupOf
      (subfieldSubgroup K ⊓ monomial F)).index = 2 := by
    rw [Subgroup.index_eq_two_iff]
    refine ⟨⟨weyl F, hw⟩, fun b => ?_⟩
    rw [Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf, Subgroup.coe_mul]
    have hb0 : (b : PSL(2, F)) ∈ subfieldSubgroup K := b.2.1
    have hbw0 : (b : PSL(2, F)) * weyl F ∈ subfieldSubgroup K :=
      Subgroup.mul_mem _ hb0 (weyl_mem_subfieldSubgroup K)
    unfold Xor
    rcases (mem_monomial_iff' hq).mp b.2.2 with h | h
    · refine Or.inr ⟨⟨hb0, h⟩, fun h' => weyl_notMem_splitTorus (F := F) ?_⟩
      have := Subgroup.mul_mem _ (Subgroup.inv_mem _ h) h'.2
      rwa [inv_mul_cancel_left] at this
    · refine Or.inl ⟨⟨hbw0, h⟩, fun h' => weyl_notMem_splitTorus (F := F) ?_⟩
      have := Subgroup.mul_mem _ (Subgroup.inv_mem _ h'.2) h
      rwa [inv_mul_cancel_left] at this
  have h := Subgroup.card_mul_index ((subfieldSubgroup K ⊓ splitTorus F).subgroupOf
    (subfieldSubgroup K ⊓ monomial F))
  rw [hidx, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv] at h
  rw [← h, mul_comm]

/-! ### `|G0| = (|K| + 1) |B₀|` -/

theorem orbit_infty_subfieldSubgroup :
    MulAction.orbit (subfieldSubgroup K) (∞ : OnePoint F) =
      insert ∞ (Set.range (fun x : K => ((x : F) : OnePoint F))) := by
  ext y
  constructor
  · rintro ⟨g, rfl⟩
    rcases smul_infty_of_mem_subfieldSubgroup K g.2 with h | ⟨x, hxK, hx⟩
    · left; exact h
    · right; exact ⟨⟨x, hxK⟩, hx.symm⟩
  · rintro (rfl | ⟨x, rfl⟩)
    · exact ⟨1, one_smul _ _⟩
    · refine ⟨⟨upperRightHom (x : F) * weyl F, Subgroup.mul_mem _
        ((upperRightHom_mem_subfieldSubgroup_iff K).mpr x.2) (weyl_mem_subfieldSubgroup K)⟩, ?_⟩
      show (upperRightHom (x : F) * weyl F) • (∞ : OnePoint F) = _
      rw [mul_smul, weyl_smul_infty, upperRightHom_smul_coe, zero_add]

theorem card_subfieldSubgroup_eq :
    Nat.card (subfieldSubgroup K) = (Nat.card K + 1) * Nat.card ↥(subfieldSubgroup K ⊓ borel F) := by
  have hst : MulAction.stabilizer (subfieldSubgroup K) (∞ : OnePoint F) =
      (borel F).subgroupOf (subfieldSubgroup K) := by
    ext g
    rw [MulAction.mem_stabilizer_iff, Subgroup.mem_subgroupOf]
    rfl
  have hidx := MulAction.index_stabilizer (subfieldSubgroup K) (∞ : OnePoint F)
  rw [orbit_infty_subfieldSubgroup, Set.ncard_insert_of_notMem, Set.ncard_range_of_injective,
    hst] at hidx
  · have h := Subgroup.card_mul_index ((borel F).subgroupOf (subfieldSubgroup K))
    rw [hidx] at h
    have hc : Nat.card ((borel F).subgroupOf (subfieldSubgroup K)) =
        Nat.card ↥(subfieldSubgroup K ⊓ borel F) := by
      rw [← Subgroup.card_map_of_injective (subfieldSubgroup K).subtype_injective,
        Subgroup.subgroupOf_map_subtype, inf_comm]
    rw [← h, hc, mul_comm]
  · intro x y h
    exact Subtype.ext (OnePoint.coe_injective h)
  · rintro ⟨x, hx⟩
    exact coe_ne_infty _ hx

/-! ### Nonsolvability -/

/-- `G0 ⊇` the image of `SL₂(K)`, hence `G0` is not solvable for `|K| ≥ 4`. -/
theorem not_isSolvable_subfieldSubgroup (hK4 : 4 ≤ Nat.card K) :
    ¬ Group.IsSolvable (subfieldSubgroup K) := by
  classical
  have := Fintype.ofFinite K
  intro hsol
  let f : SL(2, K) →* PSL(2, F) := mk.comp (Matrix.SpecialLinearGroup.map K.subtype)
  have hrange : f.range ≤ subfieldSubgroup K := by
    rintro _ ⟨A, rfl⟩
    apply mk_mem_subfieldSubgroup_of_entries
    intro i j
    exact (A i j).2
  have hmapinj : Function.Injective (Matrix.SpecialLinearGroup.map (n := Fin 2) K.subtype) := by
    intro A B h
    ext i j
    have := congrArg (fun M : SL(2, F) => M i j) h
    exact this
  have : Group.IsSolvable f.range :=
    Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion hrange)
      (Subgroup.inclusion_injective hrange)
  have : Group.IsSolvable f.ker := by
    apply Group.isSolvable_of_comm
    intro a b
    apply Subtype.ext
    apply hmapinj
    have ha : Matrix.SpecialLinearGroup.map K.subtype (a : SL(2, K)) ∈ Subgroup.center SL(2, F) :=
      mk_eq_one_iff.mp a.2
    have hb : Matrix.SpecialLinearGroup.map K.subtype (b : SL(2, K)) ∈ Subgroup.center SL(2, F) :=
      mk_eq_one_iff.mp b.2
    simp only [Subgroup.coe_mul, map_mul]
    exact (Subgroup.mem_center_iff.mp hb _)
  have : Group.IsSolvable SL(2, K) :=
    Group.isSolvable_of_ker_le_range f.ker.subtype f.rangeRestrict (by
      intro x hx
      exact ⟨⟨x, by rw [← MonoidHom.ker_rangeRestrict]; exact hx⟩, rfl⟩)
  have h4 : 4 ≤ Fintype.card K := by rwa [Fintype.card_eq_nat_card]
  exact not_isSolvable_PSL K h4
    (Group.isSolvable_of_surjective (QuotientGroup.mk'_surjective (Subgroup.center SL(2, K))))
/-! ### Maximality and normalizers -/

/-- Bruhat decomposition in `G0`: `g ∈ G0 ∖ B` is `u w b` with `u, b ∈ B₀`. -/
theorem exists_bruhat_of_notMem_borel {g : PSL(2, F)} (hg : g ∈ subfieldSubgroup K)
    (hgB : g ∉ borel F) :
    ∃ u ∈ subfieldSubgroup K ⊓ borel F, ∃ b ∈ subfieldSubgroup K ⊓ borel F,
      g = u * weyl F * b := by
  rcases smul_infty_of_mem_subfieldSubgroup K hg with h | ⟨x, hxK, hx⟩
  · exact absurd h hgB
  have hu0 := (upperRightHom_mem_subfieldSubgroup_iff K).mpr hxK
  have hw0 := weyl_mem_subfieldSubgroup K
  refine ⟨upperRightHom x, ⟨hu0, upperRightHom_mem_borel x⟩, (weyl F)⁻¹ * (upperRightHom x)⁻¹ * g,
    ⟨Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.inv_mem _ hw0) (Subgroup.inv_mem _ hu0)) hg,
      ?_⟩, by group⟩
  show ((weyl F)⁻¹ * (upperRightHom x)⁻¹ * g) • (∞ : OnePoint F) = ∞
  have hux : (upperRightHom x)⁻¹ • ((x : F) : OnePoint F) = ((0 : F) : OnePoint F) := by
    rw [inv_smul_eq_iff, upperRightHom_smul_coe, zero_add]
  rw [mul_smul, mul_smul, hx, hux, weyl_inv, weyl_smul_zero]

/-- **`G0_B_coatom`**: `B₀` is maximal in `G0`. -/
theorem inf_borel_coatom (H : Subgroup PSL(2, F)) (h1 : subfieldSubgroup K ⊓ borel F ≤ H)
    (h2 : H ≤ subfieldSubgroup K) : H = subfieldSubgroup K ⊓ borel F ∨ H = subfieldSubgroup K := by
  by_cases hH : H ≤ borel F
  · exact Or.inl (le_antisymm (le_inf h2 hH) h1)
  right
  obtain ⟨g, hgH, hgB⟩ := Set.not_subset.mp hH
  obtain ⟨u, hu, b, hb, rfl⟩ := exists_bruhat_of_notMem_borel K (h2 hgH) hgB
  have hw : weyl F ∈ H := by
    have : weyl F = u⁻¹ * (u * weyl F * b) * b⁻¹ := by group
    rw [this]
    exact H.mul_mem (H.mul_mem (H.inv_mem (h1 hu)) hgH) (H.inv_mem (h1 hb))
  refine le_antisymm h2 fun g' hg' => ?_
  by_cases hg'B : g' ∈ borel F
  · exact h1 ⟨hg', hg'B⟩
  obtain ⟨u', hu', b', hb', rfl⟩ := exists_bruhat_of_notMem_borel K hg' hg'B
  exact H.mul_mem (H.mul_mem (h1 hu') hw) (h1 hb')

theorem diagHom_conj_upperRightHom (a : Fˣ) (x : F) :
    diagHom F a * upperRightHom x * (diagHom F a)⁻¹ = upperRightHom ((a : F) ^ 2 * x) := by
  rw [diagHom_apply, mk_mul_upperRightHom_mul_inv (diagSL F a) (by simp [diagSL])]
  simp [diagSL]

/-- **`G0_T_max`**: `T₀` is maximal in `B₀`. -/
theorem inf_splitTorus_max (H : Subgroup PSL(2, F)) (h1 : subfieldSubgroup K ⊓ splitTorus F ≤ H)
    (h2 : H ≤ subfieldSubgroup K ⊓ borel F) :
    H = subfieldSubgroup K ⊓ splitTorus F ∨ H = subfieldSubgroup K ⊓ borel F := by
  classical
  by_cases hS : ∃ x ∈ K, x ≠ 0 ∧ upperRightHom x ∈ H
  · right
    obtain ⟨x, hxK, hx0, hxH⟩ := hS
    -- translations by `c² x`, `c ∈ K`, lie in `H`
    have hsq : ∀ c ∈ K, upperRightHom (c ^ 2 * x) ∈ H := by
      intro c hc
      by_cases hc0 : c = 0
      · rw [hc0]; simp [H.one_mem]
      have ht : diagHom F (Units.mk0 c hc0) ∈ subfieldSubgroup K ⊓ splitTorus F := by
        rw [subfieldSubgroup_inf_splitTorus]
        exact ⟨Units.mk0 c hc0, show ((Units.mk0 c hc0 : Fˣ) : F) ^ 2 ∈ K from K.pow_mem hc 2, rfl⟩
      have := H.mul_mem (H.mul_mem (h1 ht) hxH) (H.inv_mem (h1 ht))
      rwa [diagHom_conj_upperRightHom] at this
    -- all translations by `K`
    have hall : ∀ y ∈ K, upperRightHom y ∈ H := by
      intro y hy
      have := Fintype.ofFinite K
      obtain ⟨c, d, hcd⟩ := exists_c_sq_add (F := K) one_ne_zero ⟨y * x⁻¹, K.mul_mem hy (K.inv_mem hxK)⟩
      have hcd' : (c : F) ^ 2 + (d : F) ^ 2 = y * x⁻¹ := by
        have := congrArg Subtype.val hcd
        simpa using this
      have hy' : y = (c : F) ^ 2 * x + (d : F) ^ 2 * x := by
        rw [← add_mul, hcd', inv_mul_cancel_right₀ hx0]
      rw [hy', AddChar.map_add_eq_mul]
      exact H.mul_mem (hsq _ c.2) (hsq _ d.2)
    refine le_antisymm h2 fun b hb => ?_
    obtain ⟨y, hyK, hy⟩ := exists_decomp_inf_borel K hb.1 hb.2
    have : b = upperRightHom y * ((upperRightHom y)⁻¹ * b) := by group
    rw [this]
    exact H.mul_mem (hall y hyK) (h1 hy)
  · left
    push Not at hS
    refine le_antisymm (fun h hh => ?_) h1
    obtain ⟨y, hyK, hy⟩ := exists_decomp_inf_borel K (h2 hh).1 (h2 hh).2
    have hu : upperRightHom y ∈ H := by
      have : upperRightHom y = h * ((upperRightHom y)⁻¹ * h)⁻¹ := by group
      rw [this]
      exact H.mul_mem hh (H.inv_mem (h1 hy))
    by_cases hy0 : y = 0
    · rw [hy0, AddChar.map_zero_eq_one, inv_one, one_mul] at hy
      exact hy
    · exact absurd hu (hS y hyK hy0)

/-- **`G0_normalizers`**: `N(G0) ⊓ N(B₀) ⊓ N(T₀) = T₀` when `T₀ ≠ 1`. -/
theorem normalizers_inf (hT : ∃ t ∈ subfieldSubgroup K ⊓ splitTorus F, t ≠ 1) :
    Subgroup.normalizer (subfieldSubgroup K : Set PSL(2, F)) ⊓
        Subgroup.normalizer ((subfieldSubgroup K ⊓ borel F : Subgroup PSL(2, F)) : Set PSL(2, F)) ⊓
        Subgroup.normalizer ((subfieldSubgroup K ⊓ splitTorus F : Subgroup PSL(2, F)) :
          Set PSL(2, F)) =
      subfieldSubgroup K ⊓ splitTorus F := by
  have hu1 : upperRightHom (1 : F) ∈ subfieldSubgroup K :=
    (upperRightHom_mem_subfieldSubgroup_iff K).mpr K.one_mem
  apply le_antisymm
  · rintro x ⟨⟨hxG, hxB⟩, hxT⟩
    -- `x ∈ B`
    have hB : x • (∞ : OnePoint F) = ∞ := by
      have h1 : x⁻¹ * upperRightHom 1 * x⁻¹⁻¹ ∈ subfieldSubgroup K ⊓ borel F :=
        (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hxB) _).mp
          ⟨hu1, upperRightHom_mem_borel 1⟩
      have h2 : (x⁻¹ * upperRightHom 1 * x⁻¹⁻¹) • (∞ : OnePoint F) = ∞ := h1.2
      rw [mul_smul, mul_smul, inv_inv, inv_smul_eq_iff] at h2
      exact eq_infty_of_upperRightHom_smul one_ne_zero h2
    -- `x ∈ T`
    obtain ⟨t, ht, ht1⟩ := hT
    have h0 : x • ((0 : F) : OnePoint F) = (0 : F) := by
      have h1 : x⁻¹ * t * x⁻¹⁻¹ ∈ subfieldSubgroup K ⊓ splitTorus F :=
        (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hxT) _).mp ht
      have h2 : (x⁻¹ * t * x⁻¹⁻¹) • ((0 : F) : OnePoint F) = (0 : F) := h1.2.2
      rw [mul_smul, mul_smul, inv_inv, inv_smul_eq_iff] at h2
      rcases eq_zero_or_infty_of_mem_splitTorus ht.2 ht1 h2 with h | h
      · exact h
      · exfalso
        rw [← hB, smul_left_cancel_iff] at h
        exact coe_ne_infty 0 h
    have hxT' : x ∈ splitTorus F := ⟨hB, h0⟩
    refine ⟨?_, hxT'⟩
    -- `x ∈ G0`
    rw [splitTorus_eq_range] at hxT'
    obtain ⟨a, rfl⟩ := hxT'
    have h1 : diagHom F a * upperRightHom 1 * (diagHom F a)⁻¹ ∈ subfieldSubgroup K :=
      (Subgroup.mem_normalizer_iff.mp hxG _).mp hu1
    rw [diagHom_conj_upperRightHom, mul_one, upperRightHom_mem_subfieldSubgroup_iff] at h1
    exact (diagHom_mem_subfieldSubgroup_iff K).mpr h1
  · intro t ht
    refine ⟨⟨Subgroup.le_normalizer ht.1, Subgroup.le_normalizer ⟨ht.1, splitTorus_le_borel ht.2⟩⟩,
      Subgroup.le_normalizer ht⟩
/-! ### `|𝔽_{p^j}| = p^j` inside `GaloisField p k` -/

/-- For `j ∣ k`, the subfield `subfieldPow j` of `GaloisField p k` has `p^j` elements. -/
theorem card_subfieldPow_galoisField (p k j : ℕ) [Fact p.Prime] [Fintype (GaloisField p k)]
    [DecidableEq (GaloisField p k)] (hk : k ≠ 0) (hj : j ≠ 0) (hjk : j ∣ k) :
    Nat.card (subfieldPow (F := GaloisField p k) j) = p ^ j := by
  obtain ⟨φ⟩ := FiniteField.nonempty_algHom_of_finrank_dvd (F := ZMod p) (K := GaloisField p j)
    (L := GaloisField p k) (by rw [GaloisField.finrank p hj, GaloisField.finrank p hk]; exact hjk)
  have hc : Nat.card φ.fieldRange.toSubfield = p ^ j := by
    rw [← GaloisField.card p j hj]
    exact (Nat.card_congr (AlgEquiv.ofInjectiveField φ).toEquiv).symm
  have he := eq_subfieldPow_of_card hj φ.fieldRange.toSubfield
    (by rw [hc, GaloisField.ringChar_eq])
  rw [← he, hc]

end PSL2

end
