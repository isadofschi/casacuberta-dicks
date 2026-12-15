/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Defs
import CDCompact.OS.S4.Thm41.CombHomDim
import CDCompact.Shared.LinearAlgebra.Finsupp.Supported

/-!
# The four-subgroup criterion: the chain-level core ([OS02, Prop. E.1])

Let `C` be an augmented permutation complex whose differential is injective on `2`-chains
(a `2`-dimensional acyclic complex), and `H₀, …, H₃ ≤ G`. Write `A_i = X^{H_i}`. Assume
* `H₁(A_i) = 0` for every `i`;
* `H̃₀(A_i ∩ A_j) = 0` for every `i, j`;
* every triple intersection `T_l = ⋂_{j ≠ l} A_j` has a vertex `v_l`.

Then the fourfold intersection has a vertex (`FourSubgroup.core`). This is the content of the
nerve argument of [OS02, Prop. E.1] (the nerve of the cover `{A_i}` would be `∂Δ³ ≅ S²`), done by
hand as a Mayer–Vietoris chase on a tetrahedron:

1. Join `v_k, v_l` by a `1`-chain `p_{kl}` in `A_i ∩ A_j` (`{i, j, k, l} = {0, 1, 2, 3}`).
2. The boundary of the face `i` of the tetrahedron, `c_i`, is a `1`-cycle in `A_i`; fill it by
   a `2`-chain `f_i` in `A_i`. Then `f₀ - f₁ + f₂ - f₃` is a `2`-cycle of `X`, hence `0`
   ([OS02, Lemma 1.6]: `d` is injective on `2`-chains). So `f₀` lives on `A₀ ∩ (A₁ ∪ A₂ ∪ A₃)`.
3. Split `f₀ = g + r` with `g` on `A₁` and `r` on `A₂ ∪ A₃`. Then `x = d g - p₂₃` is a `1`-chain
   in `A₀ ∩ A₁` with `d x = v₂ - v₃`, and also `x = (a 1-chain on A₂) + (a 1-chain on A₃)`.
   So `x` lives on `T₃ ∪ T₂` (the cells of `A₀ ∩ A₁` in `A₂`, resp. in `A₃`).
4. If the fourfold intersection has no vertex, `T₂` and `T₃` have disjoint vertex sets. Counting
   the coefficients of `d x` on the vertices of `A₂` gives `0` (the part of `x` on `A₂` is a
   chain of `T₃`, whose boundary has coefficient sum `0`; the rest of `x` lies on `T₂`), while
   on `v₂ - v₃` it gives `-1` (`v₃ ∈ T₃`, `v₂ ∈ T₂`).
-/

open Finsupp MulAction

namespace CDCompact.Smith.PermComplex.FourSubgroup

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ}

private lemma supp_sup_left {K L : Subgroup G} {n : ℕ} {x : C.S n →₀ ℤ}
    (hx : x ∈ supported ℤ ℤ (C.FixOf ((K ⊔ L : Subgroup G) : Set G) n)) :
    x ∈ supported ℤ ℤ (C.FixOf (K : Set G) n) :=
  supported_mono (fun _ hs => (mem_fixOf_sup.mp hs).1) hx

private lemma supp_sup_right {K L : Subgroup G} {n : ℕ} {x : C.S n →₀ ℤ}
    (hx : x ∈ supported ℤ ℤ (C.FixOf ((K ⊔ L : Subgroup G) : Set G) n)) :
    x ∈ supported ℤ ℤ (C.FixOf (L : Set G) n) :=
  supported_mono (fun _ hs => (mem_fixOf_sup.mp hs).2) hx

/-- **The four-subgroup criterion, chain-level core.** -/
theorem core (hA : C.IsAug) (hinj : Function.Injective (C.d 3)) (H : Fin 4 → Subgroup G)
    (h1 : ∀ i, ExactAt C.d (fun n => supported ℤ ℤ (C.FixOf (H i : Set G) n)) 2)
    (h2 : ∀ i j, ExactAt C.d
      (fun n => supported ℤ ℤ (C.FixOf ((H i ⊔ H j : Subgroup G) : Set G) n)) 1)
    (h3 : ∀ l, ∃ v : C.S 2, ∀ j, j ≠ l → H j ≤ stabilizer G v) :
    ∃ v : C.S 2, ∀ j, H j ≤ stabilizer G v := by
  classical
  by_contra hno
  push Not at hno
  obtain ⟨u, -⟩ := hA.point
  have haug : ∀ v : C.S 2, C.d 1 (single v 1) = single u 1 := fun v => hA.aug v u
  -- notation for the fixed cells
  set F : Fin 4 → ∀ n, Set (C.S n) := fun i n => C.FixOf (H i : Set G) n with hF
  have hall : ∀ s : C.S 2, s ∈ F 0 2 → s ∈ F 1 2 → s ∈ F 2 2 → s ∈ F 3 2 → False := by
    intro s h0 h1' h2' h3'
    obtain ⟨j, hj⟩ := hno s
    apply hj
    rw [← mem_fixOf_iff_le]
    fin_cases j
    exacts [h0, h1', h2', h3']
  choose v hv using h3
  have hvF : ∀ l j, j ≠ l → v l ∈ F j 2 := fun l j hj => mem_fixOf_iff_le.mpr (hv l j hj)
  -- step 1: the edges
  have edge : ∀ i j k l, k ≠ i → k ≠ j → l ≠ i → l ≠ j →
      ∃ p ∈ supported ℤ ℤ (C.FixOf ((H i ⊔ H j : Subgroup G) : Set G) 3),
        C.d 2 p = single (v l) 1 - single (v k) 1 := by
    intro i j k l hki hkj hli hlj
    have hz : (single (v l) 1 - single (v k) 1 : C.S 2 →₀ ℤ) ∈
        supported ℤ ℤ (C.FixOf ((H i ⊔ H j : Subgroup G) : Set G) 2) :=
      sub_mem (single_mem_supported ℤ 1
      (mem_fixOf_sup.mpr ⟨hvF l i hli.symm, hvF l j hlj.symm⟩))
        (single_mem_supported ℤ 1 (mem_fixOf_sup.mpr ⟨hvF k i hki.symm, hvF k j hkj.symm⟩))
    have hdz : C.d 1 (single (v l) 1 - single (v k) 1) = 0 := by
      rw [map_sub, haug, haug, sub_self]
    exact h2 i j _ hz hdz
  obtain ⟨p01, hp01, dp01⟩ := edge 2 3 0 1 (by decide) (by decide) (by decide) (by decide)
  obtain ⟨p02, hp02, dp02⟩ := edge 1 3 0 2 (by decide) (by decide) (by decide) (by decide)
  obtain ⟨p03, hp03, dp03⟩ := edge 1 2 0 3 (by decide) (by decide) (by decide) (by decide)
  obtain ⟨p12, hp12, dp12⟩ := edge 0 3 1 2 (by decide) (by decide) (by decide) (by decide)
  obtain ⟨p13, hp13, dp13⟩ := edge 0 2 1 3 (by decide) (by decide) (by decide) (by decide)
  obtain ⟨p23, hp23, dp23⟩ := edge 0 1 2 3 (by decide) (by decide) (by decide) (by decide)
  -- step 2: the faces
  obtain ⟨f0, hf0, df0⟩ := h1 0 (p12 + p23 - p13)
    (sub_mem (add_mem (supp_sup_left hp12) (supp_sup_left hp23)) (supp_sup_left hp13))
    (by rw [map_sub, map_add, dp12, dp23, dp13]; abel)
  obtain ⟨f1, hf1, df1⟩ := h1 1 (p02 + p23 - p03)
    (sub_mem (add_mem (supp_sup_left hp02) (supp_sup_right hp23)) (supp_sup_left hp03))
    (by rw [map_sub, map_add, dp02, dp23, dp03]; abel)
  obtain ⟨f2, hf2, df2⟩ := h1 2 (p01 + p13 - p03)
    (sub_mem (add_mem (supp_sup_left hp01) (supp_sup_right hp13)) (supp_sup_right hp03))
    (by rw [map_sub, map_add, dp01, dp13, dp03]; abel)
  obtain ⟨f3, hf3, df3⟩ := h1 3 (p01 + p12 - p02)
    (sub_mem (add_mem (supp_sup_right hp01) (supp_sup_right hp12)) (supp_sup_right hp02))
    (by rw [map_sub, map_add, dp01, dp12, dp02]; abel)
  have hf : f0 = f1 - f2 + f3 := hinj (by
    rw [map_add, map_sub, df0, df1, df2, df3]; abel)
  -- step 3: split `f₀`
  set g := f0.filter (· ∈ F 1 4) with hg
  set r := f0.filter (· ∉ F 1 4) with hr
  set r2 := r.filter (· ∈ F 2 4) with hr2
  set r3 := r.filter (· ∉ F 2 4) with hr3
  have hgr : f0 = g + r2 + r3 := by
    rw [add_assoc, hr2, hr3, filter_add_filter_not, hg, hr, filter_add_filter_not]
  have hg0 : g ∈ supported ℤ ℤ (F 0 4) := filter_mem_supported _ hf0
  have hg1 : g ∈ supported ℤ ℤ (F 1 4) := filter_mem_supported_setOf _ _
  have hr20 : r2 ∈ supported ℤ ℤ (F 0 4) := filter_mem_supported _ (filter_mem_supported _ hf0)
  have hr22 : r2 ∈ supported ℤ ℤ (F 2 4) := filter_mem_supported_setOf _ _
  have hr30 : r3 ∈ supported ℤ ℤ (F 0 4) := filter_mem_supported _ (filter_mem_supported _ hf0)
  have hr33 : r3 ∈ supported ℤ ℤ (F 3 4) := by
    rw [mem_supported']
    intro s hs
    have e := congrArg (fun y => y s) hf
    simp only [coe_add, coe_sub, Pi.add_apply, Pi.sub_apply] at e
    rw [hr3, filter_apply]
    by_cases h2s : s ∈ F 2 4
    · rw [if_neg (not_not.mpr h2s)]
    rw [if_pos h2s, hr, filter_apply]
    by_cases h1s : s ∈ F 1 4
    · rw [if_neg (not_not.mpr h1s)]
    rw [if_pos h1s, e, (mem_supported' ℤ _).1 hf1 _ h1s, (mem_supported' ℤ _).1 hf2 _ h2s,
      (mem_supported' ℤ _).1 hf3 _ hs]
    simp
  set x := C.d 3 g - p23 with hx
  have hx0 : x ∈ supported ℤ ℤ (F 0 3) := sub_mem (C.d_mem_fixOf _ hg0) (supp_sup_left hp23)
  have hx1 : x ∈ supported ℤ ℤ (F 1 3) := sub_mem (C.d_mem_fixOf _ hg1) (supp_sup_right hp23)
  have hdx : C.d 2 x = single (v 2) 1 - single (v 3) 1 := by
    rw [hx, map_sub, C.dd, dp23]; abel
  set a := -p13 - C.d 3 r2 with ha
  set b := p12 - C.d 3 r3 with hb
  have ha2 : a ∈ supported ℤ ℤ (F 2 3) :=
    sub_mem (neg_mem (supp_sup_right hp13)) (C.d_mem_fixOf _ hr22)
  have hb3 : b ∈ supported ℤ ℤ (F 3 3) :=
    sub_mem (supp_sup_right hp12) (C.d_mem_fixOf _ hr33)
  have hxab : x = a + b := by
    have e : C.d 3 f0 = C.d 3 g + C.d 3 r2 + C.d 3 r3 := by rw [hgr, map_add, map_add]
    rw [df0] at e
    rw [hx, ha, hb]
    have : C.d 3 g = p12 + p23 - p13 - C.d 3 r2 - C.d 3 r3 := by rw [e]; abel
    rw [this]; abel
  -- step 4: the coefficient count on the vertices of `A₂`
  set y := x.filter (· ∈ F 2 3) with hy
  set y' := x.filter (· ∉ F 2 3) with hy'
  have hy2 : y ∈ supported ℤ ℤ (F 2 3) := filter_mem_supported_setOf _ _
  have hy'0 : y' ∈ supported ℤ ℤ (F 0 3) := filter_mem_supported _ hx0
  have hy'1 : y' ∈ supported ℤ ℤ (F 1 3) := filter_mem_supported _ hx1
  have hy'3 : y' ∈ supported ℤ ℤ (F 3 3) := by
    rw [mem_supported']
    intro s hs
    rw [hy', filter_apply]
    by_cases h2s : s ∈ F 2 3
    · rw [if_neg (not_not.mpr h2s)]
    rw [if_pos h2s, hxab, coe_add, Pi.add_apply, (mem_supported' ℤ _).1 ha2 _ h2s,
      (mem_supported' ℤ _).1 hb3 _ hs, add_zero]
  have hxy : x = y + y' := (filter_add_filter_not _ _).symm
  let φ : (C.S 2 →₀ ℤ) → ℤ := fun w => C.d 1 (w.filter (· ∈ F 2 2)) u
  have hφ1 : φ (C.d 2 y) = 0 := by
    have : (C.d 2 y).filter (· ∈ F 2 2) = C.d 2 y := by
      rw [filter_eq_self_iff]
      intro s hs
      exact (mem_supported ℤ _).1 (C.d_mem_fixOf _ hy2) (mem_support_iff.2 hs)
    change C.d 1 _ u = 0
    rw [this, C.dd]; rfl
  have hφ2 : φ (C.d 2 y') = 0 := by
    have : (C.d 2 y').filter (· ∈ F 2 2) = 0 := by
      rw [filter_eq_zero_iff]
      intro s hs
      by_contra hne
      exact hall s ((mem_supported ℤ _).1 (C.d_mem_fixOf _ hy'0) (mem_support_iff.2 hne))
        ((mem_supported ℤ _).1 (C.d_mem_fixOf _ hy'1) (mem_support_iff.2 hne)) hs
        ((mem_supported ℤ _).1 (C.d_mem_fixOf _ hy'3) (mem_support_iff.2 hne))
    change C.d 1 _ u = 0
    rw [this, map_zero]; rfl
  have hv3 : v 3 ∈ F 2 2 := hvF 3 2 (by decide)
  have hv2 : v 2 ∉ F 2 2 := fun h =>
    hall (v 2) (hvF 2 0 (by decide)) (hvF 2 1 (by decide)) h (hvF 2 3 (by decide))
  have hφ3 : φ (single (v 2) 1 - single (v 3) 1) = -1 := by
    change C.d 1 _ u = -1
    rw [filter_sub, filter_single_of_neg _ hv2, filter_single_of_pos _ hv3, zero_sub, map_neg,
      haug]
    simp
  have : φ (C.d 2 x) = 0 := by
    have e : (C.d 2 x).filter (· ∈ F 2 2) =
        (C.d 2 y).filter (· ∈ F 2 2) + (C.d 2 y').filter (· ∈ F 2 2) := by
      rw [hxy, map_add, filter_add]
    change C.d 1 _ u = 0
    rw [e, map_add, coe_add, Pi.add_apply]
    exact (congrArg₂ (· + ·) hφ1 hφ2).trans (add_zero 0)
  rw [hdx, hφ3] at this
  exact absurd this (by decide)

end CDCompact.Smith.PermComplex.FourSubgroup
