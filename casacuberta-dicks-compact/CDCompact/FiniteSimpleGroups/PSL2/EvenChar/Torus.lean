/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Odd3Char

/-!
# The nonsplit torus of `SL₂(F)`, `F` finite of characteristic `2`

Let `F` be a finite field of characteristic `2` with `q` elements and let `δ ∈ F` be such that
`X² + X + δ` has no root in `F`. Put `M = !![0, -δ; 1, 1]` (characteristic polynomial
`X² − X + δ`, irreducible). The `F`-algebra `F[M] = {a + cM}` is a field with `q²` elements and its
norm-one group is the **nonsplit torus**

  `T' = nsT δ = {a + cM : det = a² + ac + δc² = 1} = {!![a, -δc; c, a + c]} ≤ SL₂(F)`.

Facts proved here (everything by explicit `2 × 2` matrix computations):
* `nsT δ` is a commutative subgroup (`nsT_comm`) of order `q + 1` (`card_nsT`: one point with
  `c = 0`, and `a/c` runs bijectively over `F` on the points with `c ≠ 0`, since squaring is
  bijective in characteristic `2`);
* `w = unip 1` inverts `T'` by conjugation (`unip_one_conj_nsT`) and `w ∉ T'`;
* **TI property** (`nsT_conj_iff`): for `x ∈ T'`, `x ≠ 1`, `g x g⁻¹ ∈ T'` iff `g ∈ T' ∪ w T'`.
  (If `g (a + cM) g⁻¹ = a' + cM`, then `g M = (M + e) g` with `e = (a' − a)/c`; comparing the
  entries gives `e (1 + e) = 0`, and `e = 0` means `g` commutes with `M`, while `e = 1` means
  `w⁻¹ g` does; the commutant of `M` in `SL₂` is `T'`.)

These are the inputs of the induced-character formula `CFSG.PSL2Table.inducedFunction_apply_TI`.
-/

open Matrix CFSG.PSL2Table
open scoped MatrixGroups

namespace CDCompact.EvenChar

variable {F : Type} [Field F]

/-- The nonsplit torus `{!![a, -δc; c, a + c]} ∩ SL₂(F)` (the norm-one elements of `F[M]`,
`M = !![0, -δ; 1, 1]`). -/
def nsT (δ : F) : Subgroup SL(2, F) where
  carrier := {A | (A : Matrix (Fin 2) (Fin 2) F) 0 1 = -δ * (A : Matrix (Fin 2) (Fin 2) F) 1 0 ∧
    (A : Matrix (Fin 2) (Fin 2) F) 1 1 =
      (A : Matrix (Fin 2) (Fin 2) F) 0 0 + (A : Matrix (Fin 2) (Fin 2) F) 1 0}
  mul_mem' := by
    rintro A B ⟨h1, h2⟩ ⟨h3, h4⟩
    refine ⟨?_, ?_⟩
    · simp only [mul_apply_SL, h1, h2, h3, h4]; ring
    · simp only [mul_apply_SL, h1, h2, h3, h4]; ring
  one_mem' := by
    refine ⟨?_, ?_⟩ <;> simp
  inv_mem' := by
    rintro A ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · simp only [coe_inv_SL, of_apply, cons_val', cons_val_zero, cons_val_one,
        empty_val', cons_val_fin_one, h1]
      ring
    · simp only [coe_inv_SL, of_apply, cons_val', cons_val_zero, cons_val_one,
        empty_val', cons_val_fin_one, h2]
      ring

theorem mem_nsT_iff (δ : F) (A : SL(2, F)) :
    A ∈ nsT δ ↔ (A : Matrix (Fin 2) (Fin 2) F) 0 1 = -δ * (A : Matrix (Fin 2) (Fin 2) F) 1 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 1 1 =
        (A : Matrix (Fin 2) (Fin 2) F) 0 0 + (A : Matrix (Fin 2) (Fin 2) F) 1 0 :=
  Iff.rfl

/-- `nsT δ` is commutative. -/
theorem nsT_comm (δ : F) {A B : SL(2, F)} (hA : A ∈ nsT δ) (hB : B ∈ nsT δ) : A * B = B * A := by
  obtain ⟨h1, h2⟩ := hA
  obtain ⟨h3, h4⟩ := hB
  apply SL_ext <;> simp only [mul_apply_SL, h1, h2, h3, h4] <;> ring

section CharTwo

variable [CharP F 2]


theorem two_eq_zero' : (2 : F) = 0 := by
  have := CharP.cast_eq_zero F 2
  exact_mod_cast this

/-- Closes a polynomial identity that holds modulo `2`. -/
macro "char2_close" : tactic =>
  `(tactic| first
    | ring1
    | (rw [← sub_eq_zero]; ring_nf; simp [CharTwo.two_eq_zero]; done)
    | (ring_nf; simp [CharTwo.two_eq_zero]; done)
    | (rw [← sub_eq_zero]; ring_nf; simp [CharTwo.two_eq_zero]; ring1))

/-- Squaring is injective in characteristic `2`. -/
theorem eq_of_sq_eq_sq_char2 {x y : F} (h : x ^ 2 = y ^ 2) : x = y := by
  have : (x - y) ^ 2 = 0 := by linear_combination (norm := char2_close) h
  exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp this)

/-- `w = unip 1` is not in the torus. -/
theorem unip_one_not_mem_nsT (δ : F) : unip (1 : F) ∉ nsT δ := by
  rintro ⟨h1, -⟩
  simp at h1

/-- `w = unip 1` inverts `nsT δ` by conjugation. -/
theorem unip_one_conj_nsT (δ : F) {x : SL(2, F)} (hx : x ∈ nsT δ) :
    unip (1 : F) * x * (unip (1 : F))⁻¹ = x⁻¹ := by
  obtain ⟨h1, h3⟩ := hx
  rw [unip_neg]
  apply SL_ext <;> simp [mul_apply_SL, Matrix.adjugate_fin_two, h1, h3] <;> char2_close

/-- A torus element with `c = 0` is `1`. -/
theorem eq_one_of_mem_nsT {δ : F} {x : SL(2, F)} (hx : x ∈ nsT δ)
    (hc : (x : Matrix (Fin 2) (Fin 2) F) 1 0 = 0) : x = 1 := by
  obtain ⟨h1, h3⟩ := hx
  have hd := det_entries x
  rw [h1, h3, hc] at hd
  have ha : (x : Matrix (Fin 2) (Fin 2) F) 0 0 = 1 :=
    eq_of_sq_eq_sq_char2 (by linear_combination hd)
  apply SL_ext <;> simp [h1, h3, hc, ha]

/-- **TI property of the nonsplit torus.** If `x ∈ T'`, `x ≠ 1` and `g x g⁻¹ ∈ T'`, then
`g ∈ T'` or `w⁻¹ g ∈ T'` (`w = unip 1`). -/
theorem mem_nsT_or_of_conj (δ : F) {x g : SL(2, F)} (hx : x ∈ nsT δ) (hx1 : x ≠ 1)
    (hy : g * x * g⁻¹ ∈ nsT δ) : g ∈ nsT δ ∨ (unip (1 : F))⁻¹ * g ∈ nsT δ := by
  have hc : (x : Matrix (Fin 2) (Fin 2) F) 1 0 ≠ 0 := fun h => hx1 (eq_one_of_mem_nsT hx h)
  obtain ⟨y, hydef⟩ : ∃ y, y = g * x * g⁻¹ := ⟨_, rfl⟩
  have hgx : g * x = y * g := by rw [hydef]; group
  have htr : (y : Matrix (Fin 2) (Fin 2) F) 0 0 + (y : Matrix (Fin 2) (Fin 2) F) 1 1 =
      (x : Matrix (Fin 2) (Fin 2) F) 0 0 + (x : Matrix (Fin 2) (Fin 2) F) 1 1 := by
    rw [hydef]
    simp only [mul_apply_SL, coe_inv_SL, of_apply, cons_val', cons_val_zero, cons_val_one,
      empty_val', cons_val_fin_one]
    simp
    linear_combination ((x : Matrix (Fin 2) (Fin 2) F) 0 0 + (x : Matrix (Fin 2) (Fin 2) F) 1 1) *
      det_entries g
  rw [← hydef] at hy
  have e : ∀ i j, ((g * x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) i j =
      ((y * g : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) i j := fun i j => by rw [hgx]
  have E00 := e 0 0
  have E10 := e 1 0
  have E01 := e 0 1
  have E11 := e 1 1
  simp only [mul_apply_SL] at E00 E10 E01 E11
  have hdet := det_entries g
  obtain ⟨hx1', hx2'⟩ := hx
  obtain ⟨hy1, hy2⟩ := hy
  rw [mem_nsT_iff, mem_nsT_iff, unip_neg]
  simp only [mul_apply_SL, coe_unip, of_apply, cons_val', cons_val_zero, cons_val_one,
    empty_val', cons_val_fin_one]
  simp only [head_cons, one_mul, zero_mul, add_zero, zero_add, neg_mul]
  simp only [hx1', hx2', hy1, hy2] at E00 E10 E01 E11 htr
  generalize (g : Matrix (Fin 2) (Fin 2) F) 0 0 = p at *
  generalize (g : Matrix (Fin 2) (Fin 2) F) 0 1 = r at *
  generalize (g : Matrix (Fin 2) (Fin 2) F) 1 0 = s at *
  generalize (g : Matrix (Fin 2) (Fin 2) F) 1 1 = u at *
  generalize (x : Matrix (Fin 2) (Fin 2) F) 0 0 = a at *
  generalize (x : Matrix (Fin 2) (Fin 2) F) 1 0 = c at *
  generalize (y : Matrix (Fin 2) (Fin 2) F) 0 0 = a' at *
  generalize (y : Matrix (Fin 2) (Fin 2) F) 1 0 = c' at *
  have hcc : c' = c := by linear_combination (norm := char2_close) htr
  subst hcc
  obtain ⟨D, hD⟩ : ∃ D, a' - a = D := ⟨_, rfl⟩
  have F00 : c' * (r + δ * s) = D * p := by linear_combination E00 + p * hD
  have F10 : c' * (u - p - s) = D * s := by linear_combination E10 + s * hD
  have F01 : c' * (-p * δ + r + δ * u) = D * r := by linear_combination E01 + r * hD
  have F11 : c' * (-s * δ - r) = D * u := by linear_combination E11 + u * hD
  have hP : D * p * (c' + D) = 0 := by
    linear_combination (norm := char2_close) c' * F01 - (c' - D) * F00 - δ * c' * F10
  have hS : D * s * (c' + D) = 0 := by
    linear_combination (norm := char2_close) -c' * F11 - c' * F00 - D * F10
  have hN : c' * (p ^ 2 + p * s + δ * s ^ 2) = c' * 1 := by
    linear_combination (-p) * F10 + s * F00 + c' * hdet
  have hN' := mul_left_cancel₀ hc hN
  have hkey : D * (c' + D) = 0 := by
    linear_combination p * hP + (p + δ * s) * hS - D * (c' + D) * hN'
  rcases mul_eq_zero.mp hkey with h0 | h1
  · left
    rw [h0, zero_mul] at F00 F10
    have h00 := (mul_eq_zero.mp F00).resolve_left hc
    have h10 := (mul_eq_zero.mp F10).resolve_left hc
    constructor
    · linear_combination h00
    · linear_combination h10
  · right
    have hDc : D = -c' := by linear_combination h1
    rw [hDc] at F00 F10
    have h00 : r + δ * s = -p := mul_left_cancel₀ hc (by linear_combination F00)
    have h10 : u - p - s = -s := mul_left_cancel₀ hc (by linear_combination F10)
    constructor
    · linear_combination (norm := char2_close) h00 - h10
    · linear_combination (norm := char2_close) h10

/-- The TI condition in the form used by `CFSG.PSL2Table.inducedFunction_apply_TI`. -/
theorem nsT_conj_iff (δ : F) {x : SL(2, F)} (hx : x ∈ nsT δ) (hx1 : x ≠ 1) (g : SL(2, F)) :
    g * x * g⁻¹ ∈ nsT δ ↔ g ∈ nsT δ ∨ (unip (1 : F))⁻¹ * g ∈ nsT δ := by
  refine ⟨mem_nsT_or_of_conj δ hx hx1, ?_⟩
  rintro (hg | hg)
  · rw [nsT_comm δ hg hx, mul_inv_cancel_right]
    exact hx
  · have : g * x * g⁻¹ = unip (1 : F) * x * (unip (1 : F))⁻¹ := by
      have hc : ((unip (1 : F))⁻¹ * g) * x * ((unip (1 : F))⁻¹ * g)⁻¹ = x := by
        rw [nsT_comm δ hg hx, mul_inv_cancel_right]
      calc g * x * g⁻¹ = unip (1 : F) * (((unip (1 : F))⁻¹ * g) * x *
            ((unip (1 : F))⁻¹ * g)⁻¹) * (unip (1 : F))⁻¹ := by group
        _ = _ := by rw [hc]
    rw [this, unip_one_conj_nsT δ hx]
    exact (nsT δ).inv_mem hx

variable [Fintype F] [DecidableEq F]

/-- **`|T'| = q + 1`.** -/
theorem card_nsT (δ : F) (hδ : ∀ s : F, s ^ 2 + s + δ ≠ 0) :
    Nat.card (nsT δ) = Fintype.card F + 1 := by
  classical
  let N : F × F → F := fun p => p.1 ^ 2 + p.1 * p.2 + δ * p.2 ^ 2
  let e : nsT δ ≃ {p : F × F // N p = 1} :=
    { toFun := fun A => ⟨((A : SL(2, F)) 0 0, (A : SL(2, F)) 1 0), by
        obtain ⟨h1, h3⟩ := A.2
        have hd := det_entries (A : SL(2, F))
        rw [h1, h3] at hd
        show _ = _
        linear_combination hd⟩
      invFun := fun p => ⟨⟨!![p.1.1, -δ * p.1.2; p.1.2, p.1.1 + p.1.2], by
          rw [Matrix.det_fin_two_of]; linear_combination p.2⟩, by
        constructor <;> simp⟩
      left_inv := fun A => by
        obtain ⟨h1, h3⟩ := A.2
        apply Subtype.ext; apply SL_ext <;> simp [h1, h3]
      right_inv := fun p => by simp }
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_subtype]
  set S := Finset.univ.filter (fun p : F × F => N p = 1)
  rw [← Finset.card_filter_add_card_filter_not (s := S) (fun p : F × F => p.2 = 0)]
  have h0 : (S.filter (fun p : F × F => p.2 = 0)).card = 1 := by
    rw [Finset.card_eq_one]
    refine ⟨(1, 0), ?_⟩
    ext ⟨a, c⟩
    simp only [S, N, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton,
      Prod.mk.injEq]
    constructor
    · rintro ⟨h, rfl⟩
      refine ⟨eq_of_sq_eq_sq_char2 ?_, rfl⟩
      linear_combination h
    · rintro ⟨rfl, rfl⟩
      simp
  have h1 : (S.filter (fun p : F × F => ¬ p.2 = 0)).card = Fintype.card F := by
    rw [← Finset.card_univ]
    apply Finset.card_nbij (fun p : F × F => p.1 / p.2)
    · intro p _; simp
    · rintro ⟨a, c⟩ hp ⟨a', c'⟩ hp' heq
      simp only [S, N, Finset.mem_coe, Finset.mem_filter, Finset.mem_univ, true_and,
        Set.mem_ofPred_eq] at hp hp' heq
      obtain ⟨hp, hc⟩ := hp
      obtain ⟨hp', hc'⟩ := hp'
      set t := a / c with ht
      have ha : a = t * c := by rw [ht, div_mul_cancel₀ _ hc]
      have ha' : a' = t * c' := by rw [heq, div_mul_cancel₀ _ hc']
      rw [ha] at hp
      rw [ha'] at hp'
      have hcc : c ^ 2 = c' ^ 2 :=
        mul_right_cancel₀ (hδ t) (by linear_combination hp - hp')
      have := eq_of_sq_eq_sq_char2 hcc
      simp only [Prod.mk.injEq]
      exact ⟨by rw [ha, ha', this], this⟩
    · intro s _
      have hD := hδ s
      obtain ⟨c, hc⟩ := FiniteField.isSquare_of_char_two (ringChar.eq F 2)
        (s ^ 2 + s + δ)⁻¹
      have hc0 : c ≠ 0 := by
        rintro rfl
        simp at hc
        exact hD hc
      refine ⟨(s * c, c), ?_, ?_⟩
      · simp only [S, N, Finset.mem_coe, Finset.mem_filter, Finset.mem_univ, true_and]
        refine ⟨?_, hc0⟩
        have : (s ^ 2 + s + δ) * (c * c) = 1 := by rw [← hc, mul_inv_cancel₀ hD]
        linear_combination this
      · simp only
        field_simp
  rw [h0, h1]
  ring

end CharTwo

end CDCompact.EvenChar
