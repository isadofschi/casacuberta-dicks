/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.LieCalculusProofs

/-!
# [SC25, §4]: differential calculus in Lie groups

`𝔾` is a real Lie group modelled on a finite-dimensional space `E`; differentials are read as maps
between model spaces (`dM`), and `L_g = (g * ·)`, `R_g = (· * g)`.

* `differentialMu` ([SC25, Lemma 4.1]): the differential of the multiplication;
* `productRule` ([SC25, Prop. 4.2]): differentials of products, conjugates, inverses and
  commutators of maps into `𝔾`;
* `descriptionAd` ([SC25, Cor. 4.3]): `Ad(g) = d_{g⁻¹} L_g ∘ d_1 R_{g⁻¹}`.

The calculus lemmas they assemble are in `Shared/Geometry/Lie/LieCalculusProofs.lean`.

## Source

[SC25, §4]: Lemma 4.1, Prop. 4.2, Cor. 4.3.
-/

open scoped Manifold ContDiff

namespace CDCompact

/-- **[SC25, Prop. 4.2], the product rule.** For maps `f g : M → 𝔾` differentiable at `p`:

* (i) `d_p(f·g) = d_{f(p)} R_{g(p)} ∘ d_p f + d_{g(p)} L_{f(p)} ∘ d_p g`;
* (ii) if `f(p) = g(p) = 1`, `d_p(f·g) = d_p f + d_p g`;
* (iii) if `g(p) = 1`, `d_p(f g f⁻¹) = d_{f(p)⁻¹} L_{f(p)} ∘ d_1 R_{f(p)⁻¹} ∘ d_p g`;
* (iv) if `f(p) = 1`, `d_p(f⁻¹) = -d_p f`;
* (v) if `f(p) = g(p) = 1`, `d_p [f, g] = 0`, with `[f, g] = f g f⁻¹ g⁻¹`. -/
theorem productRule :
    ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      (𝔾 : Type) [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
      (EM : Type) [NormedAddCommGroup EM] [NormedSpace ℝ EM]
      (HM : Type) [TopologicalSpace HM] (J : ModelWithCorners ℝ EM HM)
      (M : Type) [TopologicalSpace M] [ChartedSpace HM M] [IsManifold J 1 M]
      (f g : M → 𝔾) (p : M), MDifferentiableAt J I f p → MDifferentiableAt J I g p →
      -- (i)
      (dM J I (fun z => f z * g z) p =
          (dM I I (fun r : 𝔾 => r * g p) (f p)).comp (dM J I f p) +
          (dM I I (fun r : 𝔾 => f p * r) (g p)).comp (dM J I g p)) ∧
      -- (ii)
      (f p = 1 → g p = 1 → dM J I (fun z => f z * g z) p = dM J I f p + dM J I g p) ∧
      -- (iii)
      (g p = 1 →
        dM J I (fun z => f z * g z * (f z)⁻¹) p =
          ((dM I I (fun r : 𝔾 => f p * r) (f p)⁻¹).comp
            (dM I I (fun r : 𝔾 => r * (f p)⁻¹) 1)).comp (dM J I g p)) ∧
      -- (iv)
      (f p = 1 → dM J I (fun z => (f z)⁻¹) p = -dM J I f p) ∧
      -- (v)
      (f p = 1 → g p = 1 → dM J I (fun z => f z * g z * (f z)⁻¹ * (g z)⁻¹) p = 0) := by
  intro E _ _ _ H _ I 𝔾 _ _ _ _ EM _ _ HM _ J M _ _ _ f g p hf hg
  refine ⟨mfderiv_mul_gen hf hg, mfderiv_mul_one hf hg, mfderiv_conj_gen hf hg,
    mfderiv_inv_one hf, ?_⟩
  intro h1 h2
  have hF : MDifferentiableAt J I (fun z => f z * g z * (f z)⁻¹) p :=
    mdiffAt_mul' (mdiffAt_mul' hf hg) (mdiffAt_inv' hf)
  have e := mfderiv_mul_one hF (mdiffAt_inv' hg) (by simp [h1, h2]) (by simp [h2])
  rw [e, mfderiv_inv_one hg h2, mfderiv_conj_gen hf hg h2]
  have hid : ∀ x : 𝔾, dM I I (fun r : 𝔾 => r) x = ContinuousLinearMap.id ℝ E := fun x => mfderiv_id
  simp [h1, hid]

/-- **[SC25, Cor. 4.3]** `Ad(g) = d_{g⁻¹} L_g ∘ d_1 R_{g⁻¹}`, where `Ad(g)` is the differential at
`1` of the conjugation `h ↦ g h g⁻¹`. -/
theorem descriptionAd :
    ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      (𝔾 : Type) [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾] (g : 𝔾),
      dM I I (fun h : 𝔾 => g * h * g⁻¹) 1 =
        (dM I I (fun h : 𝔾 => g * h) g⁻¹).comp (dM I I (fun h : 𝔾 => h * g⁻¹) 1) := by
  intro E _ _ _ H _ I 𝔾 _ _ _ _ g
  exact dConj_LR g

/-- **[SC25, Lemma 4.1]** The differential of the multiplication `μ : 𝔾 × 𝔾 → 𝔾` at `(p, q)` is
`(x, y) ↦ d_p R_q (x) + d_q L_p (y)`. -/
theorem differentialMu :
    ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      (𝔾 : Type) [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
      (p q : 𝔾) (x y : E),
      dM (I.prod I) I (fun r : 𝔾 × 𝔾 => r.1 * r.2) (p, q) (x, y) =
        dM I I (fun r : 𝔾 => r * q) p x + dM I I (fun r : 𝔾 => p * r) q y := by
  intro E _ _ _ H _ I 𝔾 _ _ _ _ p q x y
  exact differentialMu_aux p q x y

end CDCompact
