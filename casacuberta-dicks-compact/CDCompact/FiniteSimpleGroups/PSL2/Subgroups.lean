/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Basic

/-!
# `PSL₂(q)`: the Borel subgroup, the split torus and its normalizer

For a finite field `F` with `q` elements, in `G = PSL(2, F)` acting on `P¹(F)`:

* `PSL2.borel F = G_∞` (the Borel subgroup), `PSL2.splitTorus F = G_∞ ⊓ G_0`,
  `PSL2.unipotent F` the translations `z ↦ z + x` (TauCeti's `upperRightHom`),
  `PSL2.monomial F = N_G(T)`, and `PSL2.weyl F` the class of `!![0, -1; 1, 0]`;
* orders ([Hu, II.8.2–8.4]): `|S| = q`, `|B|·d = q(q-1)`, `|T|·d = q-1`, `|N| = 2|T|` (`q ≥ 4`),
  `d = gcd(2, q-1)`;
* `S ⊓ T = ⊥`, `S ⊔ T = B`, `S ⊴ B`, `N_G(S) = B`, `B ⊓ N = T`, `T` cyclic, `B` a coatom;
* the structure of `N`: `g ∈ N ↔ g` fixes or swaps `0, ∞`; `N = T ∪ T w`; `w` inverts `T`;
  `w² = 1`.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

variable (F : Type*) [Field F] [Fintype F] [DecidableEq F]

/-- The Borel subgroup `B = G_∞`. -/
def borel : Subgroup PSL(2, F) := MulAction.stabilizer PSL(2, F) (∞ : OnePoint F)

/-- The split torus `T = G_∞ ⊓ G_0` (classes of diagonal matrices). -/
def splitTorus : Subgroup PSL(2, F) :=
  borel F ⊓ MulAction.stabilizer PSL(2, F) ((0 : F) : OnePoint F)

/-- The unipotent subgroup `S` of translations `z ↦ z + x`. -/
def unipotent : Subgroup PSL(2, F) :=
  (upperRightHom (R := F)).toMonoidHom.range

/-- The monomial subgroup `N = N_G(T)`. -/
def monomial : Subgroup PSL(2, F) := Subgroup.normalizer (splitTorus F : Set PSL(2, F))

/-- The Weyl matrix `!![0, -1; 1, 0]`. -/
def weylSL : SL(2, F) := ⟨!![0, -1; 1, 0], by simp [det_fin_two]⟩

/-- The Weyl element `w`, swapping `0` and `∞`. -/
def weyl : PSL(2, F) := (weylSL F : PSL(2, F))

/-- The diagonal matrix `diag(a, a⁻¹)`. -/
def diagSL (a : Fˣ) : SL(2, F) := ⟨!![(a : F), 0; 0, (a⁻¹ : Fˣ)], by simp [det_fin_two]⟩

/-- `a ↦ [diag(a, a⁻¹)]`. -/
def diagHom : Fˣ →* PSL(2, F) where
  toFun a := (diagSL F a : PSL(2, F))
  map_one' := by
    rw [← QuotientGroup.mk_one]
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;> simp [diagSL]
  map_mul' a b := by
    rw [← QuotientGroup.mk_mul]
    congr 1
    ext i j
    simp only [SL_mul_apply]
    fin_cases i <;> fin_cases j <;> simp [diagSL, mul_comm]

variable {F}

/-! ### Membership -/

theorem mem_borel_iff {g : PSL(2, F)} : g ∈ borel F ↔ g • (∞ : OnePoint F) = ∞ := Iff.rfl

theorem mem_splitTorus_iff {g : PSL(2, F)} :
    g ∈ splitTorus F ↔ g • (∞ : OnePoint F) = ∞ ∧ g • ((0 : F) : OnePoint F) = (0 : F) :=
  Iff.rfl

theorem mk_mem_borel_iff (A : SL(2, F)) : (A : PSL(2, F)) ∈ borel F ↔ A 1 0 = 0 :=
  mk_smul_infty_eq_infty_iff A

theorem mem_unipotent_iff {g : PSL(2, F)} : g ∈ unipotent F ↔ ∃ x : F, upperRightHom x = g := by
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨x.toAdd, rfl⟩
  · rintro ⟨x, rfl⟩
    exact ⟨Multiplicative.ofAdd x, rfl⟩

theorem upperRightHom_mem_unipotent (x : F) : upperRightHom x ∈ unipotent F :=
  mem_unipotent_iff.mpr ⟨x, rfl⟩

theorem splitTorus_le_borel : splitTorus F ≤ borel F := inf_le_left

theorem unipotent_le_borel : unipotent F ≤ borel F := by
  rintro _ ⟨x, rfl⟩
  exact upperRightHom_smul_infty _

theorem splitTorus_le_monomial : splitTorus F ≤ monomial F := Subgroup.le_normalizer

theorem weyl_smul_zero : weyl F • ((0 : F) : OnePoint F) = ∞ := by
  rw [weyl, mk_smul_zero_eq_infty_iff]
  simp [weylSL]

theorem weyl_smul_infty : weyl F • (∞ : OnePoint F) = ((0 : F) : OnePoint F) := by
  rw [weyl, mk_smul_infty_eq_coe_iff]
  simp [weylSL]

theorem weyl_mul_self : weyl F * weyl F = 1 := by
  rw [weyl, ← QuotientGroup.mk_mul, mk_eq_one_iff, mem_center_SL_iff]
  right
  ext i j
  simp only [SL_mul_apply]
  fin_cases i <;> fin_cases j <;> simp [weylSL]

theorem weyl_inv : (weyl F)⁻¹ = weyl F := inv_eq_of_mul_eq_one_right weyl_mul_self

theorem diagHom_apply (a : Fˣ) : diagHom F a = (diagSL F a : PSL(2, F)) := rfl

/-- Translations fix only `∞`. -/
theorem eq_infty_of_upperRightHom_smul {x : F} (hx : x ≠ 0) {c : OnePoint F}
    (h : upperRightHom x • c = c) : c = ∞ := by
  induction c using OnePoint.rec with
  | infty => rfl
  | coe k =>
    rw [upperRightHom_smul_coe, coe_eq_coe] at h
    exact absurd (by linear_combination h) hx

/-- `T` is the image of `a ↦ diag(a, a⁻¹)`. -/
theorem splitTorus_eq_range : splitTorus F = (diagHom F).range := by
  ext g
  constructor
  · intro hg
    obtain ⟨A, rfl⟩ := QuotientGroup.mk_surjective g
    have h10 : A 1 0 = 0 := (mk_smul_infty_eq_infty_iff A).mp hg.1
    have h0 := (mk_smul_zero_eq_coe_iff (A := A) (e := (0 : F))).mp hg.2
    have h01 : A 0 1 = 0 := by simpa using h0.2
    have hdet : A 0 0 * A 1 1 = 1 := by
      simpa [h10] using A.fin_two_mul_sub_mul_eq_one
    have h00 : A 0 0 ≠ 0 := left_ne_zero_of_mul_eq_one hdet
    refine ⟨Units.mk0 (A 0 0) h00, ?_⟩
    rw [diagHom_apply]
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;> simp [diagSL, h10, h01, eq_inv_of_mul_eq_one_right hdet]
  · rintro ⟨a, rfl⟩
    refine ⟨?_, ?_⟩
    · show (diagSL F a : PSL(2, F)) • (∞ : OnePoint F) = ∞
      rw [mk_smul_infty_eq_infty_iff]
      simp [diagSL]
    · show (diagSL F a : PSL(2, F)) • ((0 : F) : OnePoint F) = (0 : F)
      rw [mk_smul_zero_eq_coe_iff]
      simp [diagSL]

/-- `T` is cyclic ([Hu, II.8.3]). -/
theorem isCyclic_splitTorus : IsCyclic (splitTorus F) := by
  rw [splitTorus_eq_range]
  exact isCyclic_of_surjective _ (diagHom F).rangeRestrict_surjective

/-- `w` inverts `T`. -/
theorem weyl_conj_of_mem_splitTorus {t : PSL(2, F)} (ht : t ∈ splitTorus F) :
    weyl F * t * (weyl F)⁻¹ = t⁻¹ := by
  rw [splitTorus_eq_range] at ht
  obtain ⟨a, rfl⟩ := ht
  rw [diagHom_apply, weyl, ← QuotientGroup.mk_inv, ← QuotientGroup.mk_inv,
    ← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul]
  congr 1
  ext i j
  simp only [SL_mul_apply, SL_inv_apply]
  fin_cases i <;> fin_cases j <;>
    simp [diagSL, weylSL]

/-! ### `B = S ⋊ T` -/

/-- `B ⊓ T`-decomposition: every `b ∈ B` is a translation times an element of `T`. -/
theorem exists_unipotent_mul_splitTorus {b : PSL(2, F)} (hb : b ∈ borel F) :
    ∃ x : F, (upperRightHom x)⁻¹ * b ∈ splitTorus F := by
  have hne : b • ((0 : F) : OnePoint F) ≠ ∞ := by
    intro h
    rw [← mem_borel_iff.mp hb, smul_left_cancel_iff] at h
    exact coe_ne_infty 0 h
  obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hne
  refine ⟨x, ?_, ?_⟩
  · show ((upperRightHom x)⁻¹ * b) • (∞ : OnePoint F) = ∞
    rw [mul_smul, mem_borel_iff.mp hb, inv_smul_eq_iff, upperRightHom_smul_infty]
  · show ((upperRightHom x)⁻¹ * b) • ((0 : F) : OnePoint F) = (0 : F)
    rw [mul_smul, ← hx, inv_smul_eq_iff, upperRightHom_smul_coe, zero_add]

theorem unipotent_inf_splitTorus : unipotent F ⊓ splitTorus F = ⊥ := by
  rw [eq_bot_iff]
  rintro g ⟨hS, hT⟩
  obtain ⟨x, rfl⟩ := mem_unipotent_iff.mp hS
  have h0 : upperRightHom x • ((0 : F) : OnePoint F) = (0 : F) := hT.2
  rw [upperRightHom_smul_coe, coe_eq_coe, zero_add] at h0
  rw [h0, AddChar.map_zero_eq_one]
  exact Subgroup.one_mem _

theorem unipotent_sup_splitTorus : unipotent F ⊔ splitTorus F = borel F := by
  refine le_antisymm (sup_le unipotent_le_borel splitTorus_le_borel) fun b hb => ?_
  obtain ⟨x, hx⟩ := exists_unipotent_mul_splitTorus hb
  have : b = upperRightHom x * ((upperRightHom x)⁻¹ * b) := by group
  rw [this]
  exact Subgroup.mul_mem _ (Subgroup.mem_sup_left (upperRightHom_mem_unipotent x))
    (Subgroup.mem_sup_right hx)

/-- `S` is normal in `B`. -/
theorem conj_mem_unipotent {b s : PSL(2, F)} (hb : b ∈ borel F) (hs : s ∈ unipotent F) :
    b * s * b⁻¹ ∈ unipotent F := by
  obtain ⟨A, rfl⟩ := QuotientGroup.mk_surjective b
  obtain ⟨x, rfl⟩ := mem_unipotent_iff.mp hs
  rw [mk_mul_upperRightHom_mul_inv A ((mk_mem_borel_iff A).mp hb)]
  exact upperRightHom_mem_unipotent _

theorem upperRightHom_injective' : Function.Injective (upperRightHom : AddChar F PSL(2, F)) :=
  upperRightHom_injective

theorem card_unipotent : Nat.card (unipotent F) = Fintype.card F := by
  have hinj : Function.Injective (upperRightHom (R := F)).toMonoidHom :=
    fun x y h => Multiplicative.toAdd.injective (upperRightHom_injective (R := F) h)
  rw [unipotent, ← Nat.card_congr (MonoidHom.ofInjective hinj).toEquiv,
    ← Nat.card_eq_fintype_card]
  exact Nat.card_congr Multiplicative.toAdd

/-- `N_G(S) = B`. -/
theorem normalizer_unipotent : Subgroup.normalizer (unipotent F : Set PSL(2, F)) = borel F := by
  apply le_antisymm
  · intro g hg
    have h1 : g⁻¹ * upperRightHom 1 * g⁻¹⁻¹ ∈ unipotent F :=
      (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) _).mp
        (upperRightHom_mem_unipotent 1)
    have h2 : (g⁻¹ * upperRightHom 1 * g⁻¹⁻¹) • (∞ : OnePoint F) = ∞ :=
      unipotent_le_borel h1
    rw [mul_smul, mul_smul, inv_inv, inv_smul_eq_iff] at h2
    have := eq_infty_of_upperRightHom_smul one_ne_zero h2
    exact this
  · intro b hb
    rw [Subgroup.mem_normalizer_iff]
    intro s
    refine ⟨fun hs => conj_mem_unipotent hb hs, fun hs => ?_⟩
    have := conj_mem_unipotent (Subgroup.inv_mem _ hb) hs
    simpa [mul_assoc] using this

/-- `B` is a maximal subgroup ([Hu, II.8.27]). -/
theorem isCoatom_borel : IsCoatom (borel F) := isCoatom_stabilizer _

/-! ### Orders -/

theorem sq_sub_one_eq (q : ℕ) : q ^ 2 - 1 = (q - 1) * (q + 1) := by
  rcases Nat.eq_zero_or_pos q with rfl | hq
  · simp
  · zify [Nat.one_le_pow 2 q hq, hq]
    ring

/-- `|B| · d = q (q - 1)`. -/
theorem card_borel :
    Nat.card (borel F) * Nat.gcd 2 (Fintype.card F - 1) = Fintype.card F * (Fintype.card F - 1) := by
  have h1 := card_stabilizer_mul (F := F) ∞
  have h2 := card_PSL (F := F)
  rw [sq_sub_one_eq, ← h1] at h2
  apply Nat.eq_of_mul_eq_mul_right (by omega : 0 < Fintype.card F + 1)
  rw [borel]
  linarith [h2]

/-- `|B| = q |T|`. -/
theorem card_borel_eq : Nat.card (borel F) = Fintype.card F * Nat.card (splitTorus F) := by
  rw [← card_unipotent, ← Nat.card_prod]
  symm
  refine Nat.card_eq_of_bijective
    (fun st => ⟨st.1.1 * st.2.1, Subgroup.mul_mem _ (unipotent_le_borel st.1.2)
      (splitTorus_le_borel st.2.2)⟩) ⟨?_, ?_⟩
  · rintro ⟨s, t⟩ ⟨s', t'⟩ h
    have h' : s.1 * t.1 = s'.1 * t'.1 := congrArg Subtype.val h
    have hmem : s'.1⁻¹ * s.1 ∈ unipotent F ⊓ splitTorus F := by
      refine ⟨Subgroup.mul_mem _ (Subgroup.inv_mem _ s'.2) s.2, ?_⟩
      have : s'.1⁻¹ * s.1 = t'.1 * t.1⁻¹ := by
        rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← h', mul_inv_cancel_right]
      rw [this]
      exact Subgroup.mul_mem _ t'.2 (Subgroup.inv_mem _ t.2)
    rw [unipotent_inf_splitTorus, Subgroup.mem_bot, inv_mul_eq_one] at hmem
    have hs : s = s' := Subtype.ext hmem.symm
    subst hs
    have ht : t = t' := Subtype.ext (mul_left_cancel h')
    rw [ht]
  · rintro ⟨b, hb⟩
    obtain ⟨x, hx⟩ := exists_unipotent_mul_splitTorus hb
    exact ⟨(⟨_, upperRightHom_mem_unipotent x⟩, ⟨_, hx⟩), Subtype.ext (by simp)⟩

/-- `|T| · d = q - 1` ([Hu, II.8.3]). -/
theorem card_splitTorus :
    Nat.card (splitTorus F) * Nat.gcd 2 (Fintype.card F - 1) = Fintype.card F - 1 := by
  have h := card_borel (F := F)
  rw [card_borel_eq, mul_assoc] at h
  exact Nat.eq_of_mul_eq_mul_left Fintype.card_pos h

theorem gcd_two_le (n : ℕ) : Nat.gcd 2 n ≤ 2 := Nat.le_of_dvd two_pos (Nat.gcd_dvd_left 2 n)

theorem gcd_two_pos (n : ℕ) : 0 < Nat.gcd 2 n := Nat.gcd_pos_of_pos_left n two_pos

theorem two_le_card_splitTorus (hq : 4 ≤ Fintype.card F) : 2 ≤ Nat.card (splitTorus F) := by
  have h := card_splitTorus (F := F)
  have := gcd_two_le (Fintype.card F - 1)
  by_contra hlt
  push_neg at hlt
  interval_cases hT : Nat.card (splitTorus F) <;> simp at h <;> omega

theorem exists_ne_one_mem_splitTorus (hq : 4 ≤ Fintype.card F) :
    ∃ t ∈ splitTorus F, t ≠ 1 := by
  by_contra h
  push_neg at h
  have : splitTorus F = ⊥ := (Subgroup.eq_bot_iff_forall _).mpr h
  have h2 := two_le_card_splitTorus hq
  rw [this, Subgroup.card_bot] at h2
  omega

/-- A nontrivial element of `T` fixes exactly `0` and `∞`. -/
theorem eq_zero_or_infty_of_mem_splitTorus {t : PSL(2, F)} (ht : t ∈ splitTorus F) (ht1 : t ≠ 1)
    {c : OnePoint F} (hc : t • c = c) : c = ((0 : F) : OnePoint F) ∨ c = ∞ := by
  by_contra h
  push_neg at h
  exact ht1 (eq_one_of_fix_three (coe_ne_infty 0) h.1.symm (fun h' => h.2 h'.symm) ht.2 ht.1 hc)

/-! ### The monomial subgroup `N = N_G(T)` -/

/-- `g` fixes or swaps `0` and `∞`. -/
def FixesOrSwaps (g : PSL(2, F)) : Prop :=
  (g • ((0 : F) : OnePoint F) = (0 : F) ∧ g • (∞ : OnePoint F) = ∞) ∨
    (g • ((0 : F) : OnePoint F) = ∞ ∧ g • (∞ : OnePoint F) = (0 : F))

theorem FixesOrSwaps.inv {g : PSL(2, F)} (h : FixesOrSwaps g) : FixesOrSwaps g⁻¹ := by
  rcases h with ⟨h0, hi⟩ | ⟨h0, hi⟩
  · left
    exact ⟨inv_smul_eq_iff.mpr h0.symm, inv_smul_eq_iff.mpr hi.symm⟩
  · right
    exact ⟨inv_smul_eq_iff.mpr hi.symm, inv_smul_eq_iff.mpr h0.symm⟩

theorem FixesOrSwaps.conj_mem {g t : PSL(2, F)} (h : FixesOrSwaps g) (ht : t ∈ splitTorus F) :
    g * t * g⁻¹ ∈ splitTorus F := by
  have hT0 : t • ((0 : F) : OnePoint F) = (0 : F) := ht.2
  have hTi : t • (∞ : OnePoint F) = ∞ := ht.1
  rcases h with ⟨h0, hi⟩ | ⟨h0, hi⟩
  · have h0' : g⁻¹ • ((0 : F) : OnePoint F) = (0 : F) := by rw [inv_smul_eq_iff, h0]
    have hi' : g⁻¹ • (∞ : OnePoint F) = ∞ := by rw [inv_smul_eq_iff, hi]
    refine ⟨?_, ?_⟩
    · show (g * t * g⁻¹) • (∞ : OnePoint F) = ∞
      rw [mul_smul, mul_smul, hi', hTi, hi]
    · show (g * t * g⁻¹) • ((0 : F) : OnePoint F) = (0 : F)
      rw [mul_smul, mul_smul, h0', hT0, h0]
  · have h0' : g⁻¹ • (∞ : OnePoint F) = (0 : F) := by rw [inv_smul_eq_iff, h0]
    have hi' : g⁻¹ • ((0 : F) : OnePoint F) = ∞ := by rw [inv_smul_eq_iff, hi]
    refine ⟨?_, ?_⟩
    · show (g * t * g⁻¹) • (∞ : OnePoint F) = ∞
      rw [mul_smul, mul_smul, h0', hT0, h0]
    · show (g * t * g⁻¹) • ((0 : F) : OnePoint F) = (0 : F)
      rw [mul_smul, mul_smul, hi', hTi, hi]

/-- `N = N_G(T)` is the setwise stabilizer of `{0, ∞}` (`q ≥ 4`). -/
theorem mem_monomial_iff (hq : 4 ≤ Fintype.card F) {g : PSL(2, F)} :
    g ∈ monomial F ↔ FixesOrSwaps g := by
  constructor
  · intro hg
    obtain ⟨t, ht, ht1⟩ := exists_ne_one_mem_splitTorus hq
    have hc : g⁻¹ * t * g⁻¹⁻¹ ∈ splitTorus F :=
      (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) t).mp ht
    rw [inv_inv] at hc
    have e0 : t • (g • ((0 : F) : OnePoint F)) = g • ((0 : F) : OnePoint F) := by
      have this : (g⁻¹ * t * g) • ((0 : F) : OnePoint F) = (0 : F) := hc.2
      rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
      exact this
    have ei : t • (g • (∞ : OnePoint F)) = g • (∞ : OnePoint F) := by
      have this : (g⁻¹ * t * g) • (∞ : OnePoint F) = ∞ := hc.1
      rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
      exact this
    have hne : g • ((0 : F) : OnePoint F) ≠ g • (∞ : OnePoint F) := by
      rw [Ne, smul_left_cancel_iff]
      exact coe_ne_infty 0
    rcases eq_zero_or_infty_of_mem_splitTorus ht ht1 e0 with h0 | h0 <;>
      rcases eq_zero_or_infty_of_mem_splitTorus ht ht1 ei with hi | hi
    · exact absurd (h0.trans hi.symm) hne
    · exact Or.inl ⟨h0, hi⟩
    · exact Or.inr ⟨h0, hi⟩
    · exact absurd (h0.trans hi.symm) hne
  · intro h
    rw [monomial, Subgroup.mem_normalizer_iff]
    intro t
    refine ⟨fun ht => h.conj_mem ht, fun ht => ?_⟩
    have := h.inv.conj_mem ht
    simpa [mul_assoc] using this

theorem weyl_fixesOrSwaps : FixesOrSwaps (weyl F) := Or.inr ⟨weyl_smul_zero, weyl_smul_infty⟩

theorem weyl_mem_monomial (hq : 4 ≤ Fintype.card F) : weyl F ∈ monomial F :=
  (mem_monomial_iff hq).mpr weyl_fixesOrSwaps

theorem weyl_notMem_splitTorus : weyl F ∉ splitTorus F := by
  intro h
  have this : weyl F • ((0 : F) : OnePoint F) = (0 : F) := h.2
  rw [weyl_smul_zero] at this
  exact coe_ne_infty 0 this.symm

/-- `N = T ∪ T w`. -/
theorem mem_monomial_iff' (hq : 4 ≤ Fintype.card F) {g : PSL(2, F)} :
    g ∈ monomial F ↔ g ∈ splitTorus F ∨ g * weyl F ∈ splitTorus F := by
  rw [mem_monomial_iff hq]
  constructor
  · rintro (⟨h0, hi⟩ | ⟨h0, hi⟩)
    · exact Or.inl ⟨hi, h0⟩
    · right
      refine ⟨?_, ?_⟩
      · show (g * weyl F) • (∞ : OnePoint F) = ∞
        rw [mul_smul, weyl_smul_infty, h0]
      · show (g * weyl F) • ((0 : F) : OnePoint F) = (0 : F)
        rw [mul_smul, weyl_smul_zero, hi]
  · rintro (h | h)
    · exact Or.inl ⟨h.2, h.1⟩
    · right
      have h0 : (g * weyl F) • ((0 : F) : OnePoint F) = (0 : F) := h.2
      have hi : (g * weyl F) • (∞ : OnePoint F) = ∞ := h.1
      rw [mul_smul, weyl_smul_zero] at h0
      rw [mul_smul, weyl_smul_infty] at hi
      exact ⟨hi, h0⟩

/-- `B ⊓ N = T`. -/
theorem borel_inf_monomial (hq : 4 ≤ Fintype.card F) : borel F ⊓ monomial F = splitTorus F := by
  refine le_antisymm ?_ (le_inf splitTorus_le_borel splitTorus_le_monomial)
  rintro g ⟨hB, hN⟩
  rcases (mem_monomial_iff hq).mp hN with ⟨h0, hi⟩ | ⟨h0, hi⟩
  · exact ⟨hi, h0⟩
  · exfalso
    rw [mem_borel_iff.mp hB] at hi
    exact coe_ne_infty 0 hi.symm

/-- `|N| = 2 |T|` (`q ≥ 4`). -/
theorem card_monomial (hq : 4 ≤ Fintype.card F) :
    Nat.card (monomial F) = 2 * Nat.card (splitTorus F) := by
  have hidx : ((splitTorus F).subgroupOf (monomial F)).index = 2 := by
    rw [Subgroup.index_eq_two_iff]
    refine ⟨⟨weyl F, weyl_mem_monomial hq⟩, fun b => ?_⟩
    rw [Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf, Subgroup.coe_mul]
    unfold Xor
    rcases (mem_monomial_iff' hq).mp b.2 with h | h
    · refine Or.inr ⟨h, fun h' => weyl_notMem_splitTorus (F := F) ?_⟩
      have := Subgroup.mul_mem _ (Subgroup.inv_mem _ h) h'
      rwa [inv_mul_cancel_left] at this
    · refine Or.inl ⟨h, fun h' => weyl_notMem_splitTorus (F := F) ?_⟩
      have := Subgroup.mul_mem _ (Subgroup.inv_mem _ h') h
      rwa [inv_mul_cancel_left] at this
  have h := Subgroup.card_mul_index ((splitTorus F).subgroupOf (monomial F))
  rw [hidx, Nat.card_congr (Subgroup.subgroupOfEquivOfLe splitTorus_le_monomial).toEquiv] at h
  rw [← h, mul_comm]

/-- `|N| · d = 2 (q - 1)`. -/
theorem card_monomial' (hq : 4 ≤ Fintype.card F) :
    Nat.card (monomial F) * Nat.gcd 2 (Fintype.card F - 1) = 2 * (Fintype.card F - 1) := by
  rw [card_monomial hq, mul_assoc, card_splitTorus]

end PSL2

end
