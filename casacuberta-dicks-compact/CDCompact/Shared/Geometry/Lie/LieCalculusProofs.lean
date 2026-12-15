/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.LieCalculus
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions

/-!
# Differential calculus in Lie groups

For a real Lie group `𝔾` and maps `f g : M → 𝔾` differentiable at `p`: the differential of the
multiplication (`differentialMu_aux`), of pointwise products (`mfderiv_mul_gen`, and
`mfderiv_mul_one` when `f p = g p = 1`), of inverses (`mfderiv_inv_one`) and of conjugates
(`mfderiv_conj_gen`), and `Ad(a)` written through translations (`dConj_LR`, `dConj_RL`).
These assemble [SC25, Lemma 4.1, Prop. 4.2, Cor. 4.3] (`CD/Lie/LieCalculus.lean`).
-/

open scoped Manifold ContDiff

namespace CDCompact

section

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]

theorem mdiffAt_mul_pair (r : 𝔾 × 𝔾) :
    MDifferentiableAt (I.prod I) I (fun r : 𝔾 × 𝔾 => r.1 * r.2) r :=
  ((contMDiff_mul I ∞ (G := 𝔾)).mdifferentiable (by simp)) r

theorem mdiffAt_mulRight (q p : 𝔾) : MDifferentiableAt I I (fun r : 𝔾 => r * q) p :=
  ((contMDiff_mul_right (I := I) (n := ∞) (a := q)).mdifferentiable (by simp)) p

theorem mdiffAt_mulLeft (q p : 𝔾) : MDifferentiableAt I I (fun r : 𝔾 => q * r) p :=
  ((contMDiff_mul_left (I := I) (n := ∞) (a := q)).mdifferentiable (by simp)) p

theorem mdiffAt_inv (p : 𝔾) : MDifferentiableAt I I (fun r : 𝔾 => r⁻¹) p :=
  ((contMDiff_inv I ∞ (G := 𝔾)).mdifferentiable (by simp)) p

theorem differentialMu_aux (p q : 𝔾) (x y : E) :
    dM (I.prod I) I (fun r : 𝔾 × 𝔾 => r.1 * r.2) (p, q) (x, y) =
      dM I I (fun r : 𝔾 => r * q) p x + dM I I (fun r : 𝔾 => p * r) q y :=
  mfderiv_prod_eq_add_apply (f := fun r : 𝔾 × 𝔾 => r.1 * r.2) (p := (p, q)) (v := (x, y))
    (mdiffAt_mul_pair (p, q))

theorem dR_one (a : 𝔾) : dM I I (fun r : 𝔾 => r * 1) a = ContinuousLinearMap.id ℝ E := by
  have : (fun r : 𝔾 => r * 1) = id := funext fun r => mul_one r
  rw [this]; exact mfderiv_id

theorem dL_one (a : 𝔾) : dM I I (fun r : 𝔾 => 1 * r) a = ContinuousLinearMap.id ℝ E := by
  have : (fun r : 𝔾 => 1 * r) = id := funext fun r => one_mul r
  rw [this]; exact mfderiv_id

/-- `Ad(a)` as `d L_a ∘ d R_{a⁻¹}`. -/
theorem dConj_LR (a : 𝔾) :
    dM I I (fun h : 𝔾 => a * h * a⁻¹) 1 =
      (dM I I (fun h : 𝔾 => a * h) a⁻¹).comp (dM I I (fun h : 𝔾 => h * a⁻¹) 1) := by
  have h : (fun h : 𝔾 => a * h * a⁻¹) = (fun h : 𝔾 => a * h) ∘ (fun h : 𝔾 => h * a⁻¹) := by
    funext h; simp [mul_assoc]
  rw [h]
  refine (mfderiv_comp_of_eq (mdiffAt_mulLeft (I := I) a a⁻¹) (mdiffAt_mulRight (I := I) a⁻¹ 1) (one_mul a⁻¹)).trans ?_
  rw [one_mul]; rfl

/-- `Ad(a)` as `d R_{a⁻¹} ∘ d L_a`. -/
theorem dConj_RL (a : 𝔾) :
    dM I I (fun h : 𝔾 => a * h * a⁻¹) 1 =
      (dM I I (fun h : 𝔾 => h * a⁻¹) a).comp (dM I I (fun h : 𝔾 => a * h) 1) := by
  have h : (fun h : 𝔾 => a * h * a⁻¹) = (fun h : 𝔾 => h * a⁻¹) ∘ (fun h : 𝔾 => a * h) := rfl
  rw [h]
  refine (mfderiv_comp_of_eq (mdiffAt_mulRight (I := I) a⁻¹ a) (mdiffAt_mulLeft (I := I) a 1) (mul_one a)).trans ?_
  rw [mul_one]; rfl

section Maps

variable {EM : Type} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  {HM : Type} [TopologicalSpace HM] {J : ModelWithCorners ℝ EM HM}
  {M : Type} [TopologicalSpace M] [ChartedSpace HM M]
  {f g : M → 𝔾} {p : M}

theorem mdiffAt_mul' (hf : MDifferentiableAt J I f p) (hg : MDifferentiableAt J I g p) :
    MDifferentiableAt J I (fun z => f z * g z) p :=
  (mdiffAt_mul_pair (f p, g p)).comp p (hf.prodMk hg)

theorem mdiffAt_inv' (hf : MDifferentiableAt J I f p) :
    MDifferentiableAt J I (fun z => (f z)⁻¹) p :=
  (mdiffAt_inv (f p)).comp p hf

theorem mfderiv_mul_gen (hf : MDifferentiableAt J I f p) (hg : MDifferentiableAt J I g p) :
    dM J I (fun z => f z * g z) p =
      (dM I I (fun r : 𝔾 => r * g p) (f p)).comp (dM J I f p) +
      (dM I I (fun r : 𝔾 => f p * r) (g p)).comp (dM J I g p) := by
  have h : (fun z => f z * g z) = (fun r : 𝔾 × 𝔾 => r.1 * r.2) ∘ (fun z => (f z, g z)) := rfl
  rw [h]
  show mfderiv J I ((fun r : 𝔾 × 𝔾 => r.1 * r.2) ∘ (fun z => (f z, g z))) p = _
  rw [mfderiv_comp p (mdiffAt_mul_pair (I := I) (f p, g p)) (hf.prodMk hg)]
  rw [mfderiv_prodMk hf hg]
  refine ContinuousLinearMap.ext fun v => ?_
  have := differentialMu_aux (I := I) (f p) (g p) (dM J I f p v) (dM J I g p v)
  exact this

theorem mfderiv_mul_one (hf : MDifferentiableAt J I f p) (hg : MDifferentiableAt J I g p)
    (h1 : f p = 1) (h2 : g p = 1) :
    dM J I (fun z => f z * g z) p = dM J I f p + dM J I g p := by
  rw [mfderiv_mul_gen hf hg, h1, h2, dR_one, dL_one]
  rfl

theorem mfderiv_inv_one (hf : MDifferentiableAt J I f p) (h1 : f p = 1) :
    dM J I (fun z => (f z)⁻¹) p = -dM J I f p := by
  have h := mfderiv_mul_one hf (mdiffAt_inv' hf) h1 (by simp [h1])
  have h0 : (fun z => f z * (f z)⁻¹) = fun _ => (1 : 𝔾) := funext fun z => mul_inv_cancel _
  have hc : dM J I (fun _ : M => (1 : 𝔾)) p = 0 := mfderiv_const
  rw [h0, hc] at h
  have : dM J I f p + dM J I (fun z => (f z)⁻¹) p = 0 := h.symm
  exact eq_neg_of_add_eq_zero_right this

theorem mfderiv_conj_gen (hf : MDifferentiableAt J I f p) (hg : MDifferentiableAt J I g p)
    (h1 : g p = 1) :
    dM J I (fun z => f z * g z * (f z)⁻¹) p =
      ((dM I I (fun r : 𝔾 => f p * r) (f p)⁻¹).comp
          (dM I I (fun r : 𝔾 => r * (f p)⁻¹) 1)).comp (dM J I g p) := by
  have hfg := mdiffAt_mul' hf hg
  have hfi := mdiffAt_inv' hf
  have e1 := mfderiv_mul_gen hfg hfi
  have e2 := mfderiv_mul_gen hf hfi
  have e3 := mfderiv_mul_gen hf hg
  have h0 : (fun z => f z * (f z)⁻¹) = fun _ => (1 : 𝔾) := funext fun z => mul_inv_cancel _
  have hc : dM J I (fun _ : M => (1 : 𝔾)) p = 0 := mfderiv_const
  rw [h0, hc] at e2
  have hfgp : f p * g p = f p := by rw [h1, mul_one]
  simp only [hfgp] at e1
  rw [h1, dR_one] at e3
  have e4 := eq_neg_of_add_eq_zero_right e2.symm
  rw [e1, e3, ← dConj_LR, dConj_RL, e4]
  refine ContinuousLinearMap.ext fun v => ?_
  simp

end Maps

end

end CDCompact
