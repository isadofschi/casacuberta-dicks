/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.AlgebraicTopology.FundamentalGroupoid.Basic
import TauCeti.Topology.Homotopy.Path

/-!
# Algebra of paths up to homotopy rel endpoints

Cancellation identities for path-homotopy classes (`Path.Homotopic.Quotient`), reversal of a
concatenation, and some identities between concatenations of paths up to homotopy rel endpoints,
used to compare the boundaries of homotopy squares:

* `Path.Homotopic.Quotient.trans_symm_trans`, `Path.Homotopic.Quotient.symm_trans_trans`:
  `p · (p⁻¹ · q) = q` and `p⁻¹ · (p · q) = q`;
* `Path.Homotopic.Quotient.trans_symm_rev`: `(p · q)⁻¹ = q⁻¹ · p⁻¹`;
* `Path.Homotopic.symm_trans_trans_of_square`: if `U · K₁ ≃ K₀ · u` and `H ≃ K₀`, then
  `U⁻¹ · H · u ≃ K₁` (and the mirror image `trans_symm_trans_symm_of_square`);
* `Path.apply_trans_eq`, `Path.apply_symm_eq`: a function carrying `p` to `p'` and `q` to `q'`
  pointwise carries `p · q` to `p' · q'` and `p⁻¹` to `p'⁻¹` pointwise.
-/

open unitInterval

namespace Path

variable {Y : Type*} [TopologicalSpace Y]

namespace Homotopic.Quotient

theorem trans_symm_trans {x y z : Y} (p : Path.Homotopic.Quotient x y)
    (q : Path.Homotopic.Quotient x z) : p.trans (p.symm.trans q) = q := by
  rw [← trans_assoc, trans_symm, refl_trans]

theorem symm_trans_trans {x y z : Y} (p : Path.Homotopic.Quotient x y)
    (q : Path.Homotopic.Quotient y z) : p.symm.trans (p.trans q) = q := by
  rw [← trans_assoc, symm_trans, refl_trans]

/-- Reversing a concatenation of path-homotopy classes. -/
theorem trans_symm_rev {x y z : Y} (p : Path.Homotopic.Quotient x y)
    (q : Path.Homotopic.Quotient y z) : (p.trans q).symm = q.symm.trans p.symm := by
  induction p using Path.Homotopic.Quotient.ind with | mk p =>
  induction q using Path.Homotopic.Quotient.ind with | mk q =>
  rw [← mk_trans, ← mk_symm, ← mk_symm, ← mk_symm, ← mk_trans, Path.trans_symm]

end Homotopic.Quotient

namespace Homotopic

open Path.Homotopic.Quotient

/-- Conjugating a concatenation `H · e · K⁻¹ · v⁻¹` by `u` on the left and `v` on the right
cancels: `u · (u⁻¹ · H · e · K⁻¹ · v⁻¹) · v ≃ H · e · K⁻¹`. -/
theorem trans_symm_trans_trans_cancel {α β a b γ δ : Y} (u : Path α β) (H : Path α a)
    (e : Path a b) (K : Path γ b) (v : Path δ γ) :
    (u.trans ((u.symm.trans (H.trans (e.trans (K.symm.trans v.symm)))).trans v)).Homotopic
      ((H.trans e).trans K.symm) := by
  rw [← Path.Homotopic.Quotient.eq]
  simp only [mk_trans, mk_symm, Path.Homotopic.Quotient.trans_assoc,
    Path.Homotopic.Quotient.trans_symm_trans, Path.Homotopic.Quotient.symm_trans,
    Path.Homotopic.Quotient.trans_refl]

/-- A homotopy square `U · K₁ ≃ K₀ · u`, together with `H ≃ K₀`, gives `U⁻¹ · H · u ≃ K₁`. -/
theorem symm_trans_trans_of_square {p0 p1 q0 q1 : Y} (U : Path p0 p1) (K1 : Path p1 q1)
    (K0 : Path p0 q0) (u : Path q0 q1) (H : Path p0 q0) (hsq : (U.trans K1).Homotopic (K0.trans u))
    (hH : H.Homotopic K0) : (U.symm.trans (H.trans u)).Homotopic K1 := by
  rw [← Path.Homotopic.Quotient.eq] at hsq hH ⊢
  rw [mk_trans, mk_trans, mk_symm, hH, ← mk_trans K0 u, ← hsq, mk_trans,
    Path.Homotopic.Quotient.symm_trans_trans]

/-- A homotopy square `V · K₁ ≃ K₀ · v`, together with `H ≃ K₁`, gives `v · H⁻¹ · V⁻¹ ≃ K₀⁻¹`. -/
theorem trans_symm_trans_symm_of_square {p0 p1 q0 q1 : Y} (V : Path p0 p1) (K1 : Path p1 q1)
    (K0 : Path p0 q0) (v : Path q0 q1) (H : Path p1 q1) (hsq : (V.trans K1).Homotopic (K0.trans v))
    (hH : H.Homotopic K1) : (v.trans (H.symm.trans V.symm)).Homotopic K0.symm := by
  rw [← Path.Homotopic.Quotient.eq] at hsq hH ⊢
  simp only [mk_trans, mk_symm] at hsq ⊢
  rw [hH]
  have hk : Path.Homotopic.Quotient.mk K1 =
      (Path.Homotopic.Quotient.mk V).symm.trans
        ((Path.Homotopic.Quotient.mk K0).trans (Path.Homotopic.Quotient.mk v)) := by
    rw [← hsq, Path.Homotopic.Quotient.symm_trans_trans]
  rw [hk]
  simp only [Path.Homotopic.Quotient.trans_symm_rev, Path.Homotopic.Quotient.symm_symm,
    Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.trans_symm_trans,
    Path.Homotopic.Quotient.trans_symm, Path.Homotopic.Quotient.trans_refl]

/-- `symm_trans_trans_of_square` pushed forward along a continuous map. -/
theorem symm_trans_trans_of_square_map {Y' : Type*} [TopologicalSpace Y'] (F : C(Y, Y'))
    {p0 p1 q0 q1 : Y} (U : Path p0 p1) (K1 : Path p1 q1) (K0 : Path p0 q0) (u : Path q0 q1)
    (H : Path p0 q0) (hsq : (U.trans K1).Homotopic (K0.trans u)) (hH : H.Homotopic K0) :
    ((U.map F.continuous).symm.trans ((H.map F.continuous).trans (u.map F.continuous))).Homotopic
      (K1.map F.continuous) :=
  symm_trans_trans_of_square _ _ _ _ _
    (by have := hsq.map F; rwa [Path.map_trans, Path.map_trans] at this) (hH.map F)

/-- `trans_symm_trans_symm_of_square` pushed forward along a continuous map. -/
theorem trans_symm_trans_symm_of_square_map {Y' : Type*} [TopologicalSpace Y'] (F : C(Y, Y'))
    {p0 p1 q0 q1 : Y} (V : Path p0 p1) (K1 : Path p1 q1) (K0 : Path p0 q0) (v : Path q0 q1)
    (H : Path p1 q1) (hsq : (V.trans K1).Homotopic (K0.trans v)) (hH : H.Homotopic K1) :
    ((v.map F.continuous).trans ((H.map F.continuous).symm.trans
      (V.map F.continuous).symm)).Homotopic (K0.map F.continuous).symm :=
  trans_symm_trans_symm_of_square _ _ _ _ _
    (by have := hsq.map F; rwa [Path.map_trans, Path.map_trans] at this) (hH.map F)

/-- If `U⁻¹ · H · u ≃ K` and `v · H'⁻¹ · V⁻¹ ≃ K'⁻¹`, then
`U⁻¹ · H · (u · e · v) · H'⁻¹ · V⁻¹ ≃ K · e · K'⁻¹`. -/
theorem symm_trans_trans_trans_symm_of_homotopic {x0 x1 a a' b' b y0 y1 : Y} (U : Path x0 x1)
    (H : Path x0 a) (u : Path a a') (e : Path a' b') (v : Path b' b) (H' : Path y0 b)
    (V : Path y1 y0) (K : Path x1 a') (K' : Path y1 b') (h1 : (U.symm.trans (H.trans u)).Homotopic K)
    (h2 : (v.trans (H'.symm.trans V.symm)).Homotopic K'.symm) :
    (U.symm.trans (H.trans ((u.trans (e.trans v)).trans (H'.symm.trans V.symm)))).Homotopic
      ((K.trans e).trans K'.symm) := by
  rw [← Path.Homotopic.Quotient.eq] at h1 h2 ⊢
  simp only [mk_trans, mk_symm] at h1 h2 ⊢
  rw [← h1, ← h2]
  simp only [Path.Homotopic.Quotient.trans_assoc]

end Homotopic

theorem apply_trans_eq {Y' : Type*} (F : Y → Y') {x y z : Y} {p : Path x y} {q : Path y z}
    {x' y' z' : Y'} [TopologicalSpace Y'] {p' : Path x' y'} {q' : Path y' z'}
    (hp : ∀ s, F (p s) = p' s) (hq : ∀ s, F (q s) = q' s) (s : I) :
    F ((p.trans q) s) = (p'.trans q') s := by
  rw [Path.trans_apply, Path.trans_apply]
  split_ifs
  · exact hp _
  · exact hq _

theorem apply_symm_eq {Y' : Type*} [TopologicalSpace Y'] (F : Y → Y') {x y : Y} {p : Path x y}
    {x' y' : Y'} {p' : Path x' y'} (hp : ∀ s, F (p s) = p' s) (s : I) :
    F (p.symm s) = p'.symm s := by
  rw [Path.symm_apply, Path.symm_apply]
  exact hp _

end Path
