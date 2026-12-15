/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.LieCalculusProofs
import CDCompact.CD.Moduli.Defs

/-!
# Proof of [SC25, Thm. 5.7], letters form

`BrownData.wordDifferential`: `d_𝟙 W = ∑ᵢ Ad(ρ₀ φ(l₁ ⋯ l_{i-1})) ∘ d_𝟙 Rᵢ`, by induction on the word,
with `V_l = W_l · ρ₀(φ w)⁻¹`, `V_{l ++ [x]} = V_l · (c R_x c⁻¹)`.

## Source

[SC25, Thm. 5.7] (letters form).
-/

open scoped Manifold ContDiff
open CDCompact CDCompact.ClosedSubgroup

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G) [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

/-- `V_l(τ) = ρ_τ(l₁⋯l_n) · ρ₀(φ(l₁⋯l_n))⁻¹`. -/
def Vword (l : List D.Letter) (τ : D.Moduli ρ₀) : 𝔾 :=
  D.repr ρ₀ τ (D.evalLetters l) * (ρ₀ (D.φ (D.evalLetters l)))⁻¹

/-- The `i`-th summand of the formula, as a function of `ℕ`. -/
def Tterm (l : List D.Letter) (i : ℕ) :
    (∀ e : D.E, EdgeModel I ρ₀ e) →L[ℝ] E :=
  if h : i < l.length then
    (dM I I (fun h : 𝔾 => ρ₀ (D.φ (D.evalLetters (l.take i))) * h *
        (ρ₀ (D.φ (D.evalLetters (l.take i))))⁻¹) 1).comp
      (dM (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ =>
        D.repr ρ₀ τ (l[i].eval) * (ρ₀ (D.φ (l[i].eval)))⁻¹) 1)
  else 0

theorem contMDiff_Vword (l : List D.Letter) :
    ContMDiff (moduliModel D I ρ₀) I ∞ (D.Vword ρ₀ l) :=
  (contMDiff_repr_apply _).mul contMDiff_const

theorem Vword_one (l : List D.Letter) : D.Vword ρ₀ l 1 = 1 := by
  simp [Vword, repr_one]

theorem evalLetters_append (l : List D.Letter) (x : D.Letter) :
    D.evalLetters (l ++ [x]) = D.evalLetters l * x.eval := by
  simp [evalLetters]

theorem Vword_snoc (l : List D.Letter) (x : D.Letter) (τ : D.Moduli ρ₀) :
    D.Vword ρ₀ (l ++ [x]) τ = D.Vword ρ₀ l τ *
      (ρ₀ (D.φ (D.evalLetters l)) *
        (D.repr ρ₀ τ x.eval * (ρ₀ (D.φ x.eval))⁻¹) * (ρ₀ (D.φ (D.evalLetters l)))⁻¹) := by
  simp only [Vword, evalLetters_append, map_mul]
  group

theorem dVword (l : List D.Letter) :
    dM (moduliModel D I ρ₀) I (D.Vword ρ₀ l) 1 =
      ∑ i ∈ Finset.range l.length, D.Tterm I ρ₀ l i := by
  induction l using List.reverseRecOn with
  | nil =>
    have : D.Vword ρ₀ [] = fun _ => (1 : 𝔾) := funext fun τ => by simp [Vword, evalLetters]
    rw [this]
    rw [List.length_nil, Finset.range_zero, Finset.sum_empty]
    exact mfderiv_const
  | append_singleton l x ih =>
    set c := ρ₀ (D.φ (D.evalLetters l)) with hc
    set R : D.Moduli ρ₀ → 𝔾 := fun τ => D.repr ρ₀ τ x.eval * (ρ₀ (D.φ x.eval))⁻¹ with hRdef
    have hRs : ContMDiff (moduliModel D I ρ₀) I ∞ R := (contMDiff_repr_apply _).mul contMDiff_const
    have hRd : MDifferentiableAt (moduliModel D I ρ₀) I R 1 := (hRs.mdifferentiable (by simp)) 1
    have hR1 : R 1 = 1 := by simp [hRdef, repr_one]
    have hVl : MDifferentiableAt (moduliModel D I ρ₀) I (D.Vword ρ₀ l) 1 :=
      ((contMDiff_Vword D I ρ₀ l).mdifferentiable (by simp)) 1
    have hconj : ∀ q : 𝔾, MDifferentiableAt I I (fun h : 𝔾 => c * h * c⁻¹) q :=
      fun q => (mdiffAt_mulRight (I := I) c⁻¹ _).comp q (mdiffAt_mulLeft (I := I) c q)
    have hg : MDifferentiableAt (moduliModel D I ρ₀) I (fun τ => c * R τ * c⁻¹) 1 :=
      (hconj (R 1)).comp 1 hRd
    have hV : D.Vword ρ₀ (l ++ [x]) = fun τ => D.Vword ρ₀ l τ * (c * R τ * c⁻¹) :=
      funext fun τ => Vword_snoc D ρ₀ l x τ
    have hgd : dM (moduliModel D I ρ₀) I (fun τ => c * R τ * c⁻¹) 1 =
        (dM I I (fun h : 𝔾 => c * h * c⁻¹) 1).comp (dM (moduliModel D I ρ₀) I R 1) := by
      have := mfderiv_comp (1 : D.Moduli ρ₀) (hconj (R 1)) hRd
      rw [hR1] at this
      exact this
    rw [hV, mfderiv_mul_one hVl hg (Vword_one D ρ₀ l) (by simp [hR1]), hgd, ih]
    simp only [List.length_append, List.length_cons, List.length_nil, zero_add]
    rw [Finset.sum_range_succ]
    congr 1
    · refine Finset.sum_congr rfl fun i hi => ?_
      have hi' : i < l.length := Finset.mem_range.1 hi
      simp [Tterm, hi', List.take_append_of_le_length hi'.le, List.getElem_append_left hi', not_lt.2 hi'.le]
    · have hl : l.length < (l ++ [x]).length := by simp
      rw [Tterm, dif_pos hl]
      have e1 : List.take l.length (l ++ [x]) = l := List.take_left' rfl
      have e2 : (l ++ [x])[l.length] = x := by simp
      simp only [e1, e2]
      rfl

/-- **[SC25, Thm. 5.7], general form (letters).** Let `w = l₁ ⋯ lₙ` be a word in the letters
`x_e^{±1}`, `ι_v(a)` with `φ(w) = 1`, and `W(τ) = ρ_τ(w)`. Then

`d_𝟙 W = ∑ᵢ Ad(ρ₀ φ(l₁ ⋯ l_{i-1})) ∘ d_𝟙 (τ ↦ ρ_τ(lᵢ) · ρ₀(φ(lᵢ))⁻¹)`.

Proof route: `W = ∏ᵢ cᵢ Rᵢ cᵢ⁻¹ · ρ₀(φ(w))` with `cᵢ = ρ₀ φ(l₁⋯l_{i-1})` and
`Rᵢ(τ) = ρ_τ(lᵢ) ρ₀(φ lᵢ)⁻¹`, `Rᵢ(𝟙) = 1` (`repr_one`); `productRule` (ii), (iii) and induction. -/
theorem wordDifferential :
    ∀ l : List D.Letter, D.φ (D.evalLetters l) = 1 →
      dM (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ => D.repr ρ₀ τ (D.evalLetters l)) 1 =
        ∑ i : Fin l.length,
          (dM I I (fun h : 𝔾 => ρ₀ (D.φ (D.evalLetters (l.take i))) * h *
              (ρ₀ (D.φ (D.evalLetters (l.take i))))⁻¹) 1).comp
            (dM (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ =>
              D.repr ρ₀ τ (l[i].eval) * (ρ₀ (D.φ (l[i].eval)))⁻¹) 1) := by
  intro l hl
  have h : (fun τ : D.Moduli ρ₀ => D.repr ρ₀ τ (D.evalLetters l)) = D.Vword ρ₀ l := by
    funext τ; simp [Vword, hl]
  rw [h, dVword]
  rw [← Fin.sum_univ_eq_sum_range (fun i => D.Tterm I ρ₀ l i) l.length]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Tterm, i.2]

end

end BrownData
