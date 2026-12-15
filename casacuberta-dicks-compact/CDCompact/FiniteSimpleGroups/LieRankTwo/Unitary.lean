/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.PreData
import CDCompact.Shared.LinearAlgebra.Matrix.GeneralLinearGroup.ThreeBlock
import CFSG.ClassicalGroups.Unitary.Generation
import CFSG.LieType.Universal.Unitary.Comparison

/-!
# Parabolic pre-data for `SU_n(K)`, `n ≥ 4`

`K` is a field with a unitary involution `σ` (`IsUnitaryInvolution σ`: `σ² = 1`, `σ ≠ 1`, trace
and norm surjective, e.g. `x ↦ x^q` on `𝔽_{q²}`), and `SUid σ n ≤ GL_n(K)` is the special unitary
group of the identity Hermitian form `herm σ x y = ∑ σ(xᵢ) yᵢ` (AxiomMath/CFSG).

## Eichler transformations
For `e` isotropic and `y ⊥ e`, `IsEichler g e y c` says that `g` acts as
`x ↦ x + ⟨e,x⟩(y + c e) - ⟨y,x⟩ e`; for `y = 0` this is the unitary transvection `tv(e, c)`.
They compose as `E(e,y,c) E(e,y',c') = E(e, y + y', c + c' - ⟨y,y'⟩)` and conjugate as
`h E(e,y,c) h⁻¹ = E(he, hy, c)`. (Existence: AxiomMath `eichler`.)

## Coordinates
The identity form has no coordinate isotropic subspaces, so we change basis: Axiom's
`exists_wittMatrix_of` gives `P ∈ GL_n(K)` with `P* P = antidiag`, i.e. columns `bᵢ` with
`⟨bᵢ, bⱼ⟩ = [j = rev i]`. In these coordinates `φ(g) = P⁻¹ g P` has entries
`φ(g)ᵢⱼ = ⟨b_{rev i}, g bⱼ⟩`. With `e₀ = b₀`, `f₀ = b_{n-1}`, `e₁ = b₁`, `f₁ = b_{n-2}`:
* container 0 = stabilizer of the isotropic plane `⟨e₀, e₁⟩`: level function `lvl 2`
  (`0` on `{0,1}`, `2` on `{n-2,n-1}`, `1` elsewhere);
* container 1 = stabilizer of the isotropic line `⟨e₀⟩`: `lvl 1`.
`U, V, L` are the pullbacks along `φ` of `threeBlockUnipotent c`, `threeBlockUnipotent (rev ∘ c)`,
`threeBlockLevi c` (nilpotent of class `≤ 2`, normalized by `L`: `ThreeBlock.lean`).
The four groups are the full intersections
`H₀ = L₀ ⊓ U₁`, `H₁ = L₀ ⊓ V₁`, `H₂ = L₁ ⊓ U₀`, `H₃ = L₁ ⊓ V₀`;
then each triple lies in one of `U₁L₁, V₁L₁, V₀L₀, U₀L₀` automatically.

## Generation (`⨆ H = ⊤`)
`M = ⨆ H` contains the root elements `x(t) = E(f₁, t e₀, 0)` (`H₀`), `E(e₁, f₀, 0)` (`H₁`),
`tv(e₁,·)`, `E(e₁, w, ·)` for `w ⊥ e₀,f₀,e₁,f₁` (`H₂`) and `tv(f₁,·)` (`H₃`). From these:
* `w₀ = x(1) E(e₁,f₀,0) x(1) ∈ M` maps `e₁ ↦ e₀`, `f₁ ↦ f₀` and fixes `⟨e₀,f₀,e₁,f₁⟩^⊥`;
  conjugating, `tv(e₀,·), tv(f₀,·) ∈ M` and `E(e₀, w, ·) ∈ M`;
* `x(t)` is also `E(e₀, -σ(t) f₁, 0)`, and its conjugate by the Weyl element
  `tv(e₁,τ) tv(f₁,-τ⁻¹) tv(e₁,τ)` is `E(e₀, s e₁, 0)`; by the composition law every
  `E(e₀, y, c)` (`y ⊥ e₀, f₀`) lies in `M` (the radical of the stabilizer of `⟨e₀⟩`);
* these act transitively on the isotropic `v` with `⟨e₀, v⟩ = 1` (`E(e₀,y,c) f₀ = f₀ + y + c e₀`),
  so `tv(v, ·) ∈ M` for every isotropic `v ∉ e₀^⊥`; for `v ∈ e₀^⊥` conjugate first by a
  transvection `tv(d, ·)` with `d ∉ e₀^⊥ ∪ v^⊥` (Axiom `exists_cno`);
* hence `M` contains all unitary transvections, which generate `SU_n` (Axiom `T_eq_top`).
-/

open Matrix Matrix.GeneralLinearGroup CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary

namespace CDCompact.LieRankTwo

variable {K : Type} [Field K] {σ : K ≃+* K} {n : ℕ}

/-! ### Eichler transformations -/

/-- `g` acts as the Eichler transformation `x ↦ x + ⟨e,x⟩ (y + c e) - ⟨y,x⟩ e`. -/
def IsEichler (g : SUid σ n) (e y : Fin n → K) (c : K) : Prop :=
  ∀ x, g • x = x + herm σ e x • (y + c • e) - herm σ y x • e

theorem IsEichler.mul (hσ : ∀ c, σ (σ c) = c) {g h : SUid σ n} {e y y' : Fin n → K} {c c' : K}
    (he : herm σ e e = 0) (hey : herm σ e y = 0) (hey' : herm σ e y' = 0)
    (hg : IsEichler g e y c) (hh : IsEichler h e y' c') :
    IsEichler (g * h) e (y + y') (c + c' - herm σ y y') := by
  have hye : herm σ y e = 0 := herm_eq_zero_comm σ hσ hey
  intro x
  rw [mul_smul, hh x, hg]
  simp only [herm_add_right, herm_sub_right, herm_smul_right, herm_add_left, he, hey', hye,
    mul_zero, add_zero, sub_zero]
  module

theorem IsEichler.conj {g : SUid σ n} {e y : Fin n → K} {c : K} (hg : IsEichler g e y c)
    (h : SUid σ n) : IsEichler (h * g * h⁻¹) (h • e) (h • y) c := by
  intro x
  have k1 : ∀ v, herm σ v (h⁻¹ • x) = herm σ (h • v) x := fun v => by
    rw [← herm_smul_smul σ h v (h⁻¹ • x), smul_inv_smul]
  rw [mul_smul, mul_smul, hg, k1, k1, smul_sub, smul_add, smul_inv_smul, smul_comm h _ (y + _),
    smul_add, smul_comm h c e, smul_comm h _ e]

theorem IsEichler.ext {g g' : SUid σ n} {e y : Fin n → K} {c : K} (hg : IsEichler g e y c)
    (hg' : IsEichler g' e y c) : g = g' :=
  ext_smul σ fun x => by rw [hg, hg']

theorem IsEichler.congr {g : SUid σ n} {e y e' y' : Fin n → K} {c c' : K} (hg : IsEichler g e y c)
    (h : ∀ x, herm σ e x • (y + c • e) - herm σ y x • e =
      herm σ e' x • (y' + c' • e') - herm σ y' x • e') : IsEichler g e' y' c' := by
  intro x
  rw [hg, add_sub_assoc, add_sub_assoc, h]

theorem exists_isEichler (hσ : ∀ c, σ (σ c) = c) {e y : Fin n → K} (he : herm σ e e = 0)
    (hey : herm σ e y = 0) {c : K} (hc : c + σ c = -herm σ y y) :
    ∃ g : SUid σ n, IsEichler g e y c :=
  ⟨eichler hσ he hey hc, eichler_smul hσ he hey hc⟩

theorem IsEichler.eq_one {g : SUid σ n} {e : Fin n → K} (hg : IsEichler g e 0 0) : g = 1 :=
  ext_smul σ fun x => by rw [hg, one_smul]; simp

/-- `E(e,y,c)⁻¹ = E(e,-y,σ c)`. -/
theorem IsEichler.inv (hσ : ∀ c, σ (σ c) = c) {g : SUid σ n} {e y : Fin n → K} {c : K}
    (he : herm σ e e = 0) (hey : herm σ e y = 0) (hc : c + σ c = -herm σ y y)
    (hg : IsEichler g e y c) : IsEichler g⁻¹ e (-y) (σ c) := by
  obtain ⟨h, hh⟩ := exists_isEichler hσ he (y := -y) (by rw [herm_neg_right, hey, neg_zero])
    (c := σ c) (by rw [hσ, herm_neg_left, herm_neg_right, neg_neg]; linear_combination hc)
  have hm := hg.mul hσ he hey (by rw [herm_neg_right, hey, neg_zero]) hh
  have h1 : g * h = 1 := by
    apply IsEichler.eq_one (e := e)
    refine hm.congr fun x => ?_
    rw [add_neg_cancel, herm_neg_right]
    have : c + σ c - -herm σ y y = 0 := by rw [hc]; ring
    rw [this]
  rw [eq_inv_of_mul_eq_one_right h1] at hh
  exact hh

/-! ### A hyperbolic quadruple and generation -/

variable (σ n) in
/-- Two orthogonal hyperbolic pairs `(e₀, f₀)`, `(e₁, f₁)`. -/
structure HypQuad where
  e0 : Fin n → K
  f0 : Fin n → K
  e1 : Fin n → K
  f1 : Fin n → K
  e0e0 : herm σ e0 e0 = 0
  f0f0 : herm σ f0 f0 = 0
  e1e1 : herm σ e1 e1 = 0
  f1f1 : herm σ f1 f1 = 0
  e0f0 : herm σ e0 f0 = 1
  e1f1 : herm σ e1 f1 = 1
  e0e1 : herm σ e0 e1 = 0
  e0f1 : herm σ e0 f1 = 0
  f0e1 : herm σ f0 e1 = 0
  f0f1 : herm σ f0 f1 = 0

namespace HypQuad

variable (Q : HypQuad σ n) (hσ : IsUnitaryInvolution σ)
include hσ

theorem f0e0 : herm σ Q.f0 Q.e0 = 1 := by rw [herm_conj σ hσ.invol, Q.e0f0, map_one]
theorem f1e1 : herm σ Q.f1 Q.e1 = 1 := by rw [herm_conj σ hσ.invol, Q.e1f1, map_one]
theorem e1e0 : herm σ Q.e1 Q.e0 = 0 := herm_eq_zero_comm σ hσ.invol Q.e0e1
theorem f1e0 : herm σ Q.f1 Q.e0 = 0 := herm_eq_zero_comm σ hσ.invol Q.e0f1
theorem e1f0 : herm σ Q.e1 Q.f0 = 0 := herm_eq_zero_comm σ hσ.invol Q.f0e1
theorem f1f0 : herm σ Q.f1 Q.f0 = 0 := herm_eq_zero_comm σ hσ.invol Q.f0f1

end HypQuad

/-- `w` is orthogonal to `e₀, f₀, e₁, f₁`. -/
def HypQuad.Perp (Q : HypQuad σ n) (w : Fin n → K) : Prop :=
  herm σ Q.e0 w = 0 ∧ herm σ Q.f0 w = 0 ∧ herm σ Q.e1 w = 0 ∧ herm σ Q.f1 w = 0

/-- All transvections `tv(a, c)` lie in `M`. -/
def TvIn (M : Subgroup (SUid σ n)) (a : Fin n → K) : Prop :=
  ∀ c, c + σ c = 0 → ∃ g ∈ M, IsEichler g a 0 c

theorem TvIn.conj {M : Subgroup (SUid σ n)} {a : Fin n → K} (ha : TvIn M a) {h : SUid σ n}
    (hh : h ∈ M) : TvIn M (h • a) := by
  intro c hc
  obtain ⟨g, hgM, hg⟩ := ha c hc
  refine ⟨h * g * h⁻¹, M.mul_mem (M.mul_mem hh hgM) (M.inv_mem hh), ?_⟩
  have := hg.conj h
  rwa [smul_zero] at this

theorem TvIn.smul (hσ : IsUnitaryInvolution σ) {M : Subgroup (SUid σ n)} {a : Fin n → K}
    (ha : TvIn M a) (l : K) : TvIn M (l • a) := by
  intro c hc
  obtain ⟨g, hgM, hg⟩ := ha (σ l * c * l) (by
    rw [map_mul, map_mul, hσ.invol]; linear_combination (σ l * l) * hc)
  refine ⟨g, hgM, hg.congr fun x => ?_⟩
  simp only [herm_zero_left, herm_smul_left]
  module

/-- The radical elements `E(e₀, y, c)` that lie in `M`. -/
def GoodE0 (Q : HypQuad σ n) (M : Subgroup (SUid σ n)) (y : Fin n → K) : Prop :=
  ∀ c, c + σ c = -herm σ y y → ∃ g ∈ M, IsEichler g Q.e0 y c

/-- The root elements of `M` used for generation (see the module docstring). -/
structure GenHyp (Q : HypQuad σ n) (M : Subgroup (SUid σ n)) : Prop where
  x : ∀ t : K, ∃ g ∈ M, IsEichler g Q.f1 (t • Q.e0) 0
  y : ∃ g ∈ M, IsEichler g Q.e1 Q.f0 0
  tv_e1 : TvIn M Q.e1
  tv_f1 : TvIn M Q.f1
  w : ∀ w, Q.Perp w → ∀ c, c + σ c = -herm σ w w → ∃ g ∈ M, IsEichler g Q.e1 w c

set_option hygiene false in
/-- Expand `herm` and evaluate it on the quadruple. -/
local macro "quad_simp" : tactic => `(tactic| simp only [herm_add_right, herm_sub_right,
  herm_smul_right, herm_add_left, herm_sub_left, herm_smul_left, herm_neg_left, herm_neg_right,
  herm_zero_left, herm_zero_right, Q.e0e0, Q.f0f0, Q.e1e1, Q.f1f1, Q.e0f0, Q.e1f1, Q.e0e1,
  Q.e0f1, Q.f0e1, Q.f0f1, Q.f0e0 hσ, Q.f1e1 hσ, Q.e1e0 hσ, Q.f1e0 hσ, Q.e1f0 hσ, Q.f1f0 hσ,
  map_one, map_zero, map_neg, mul_zero, zero_mul, mul_one, one_mul, add_zero, zero_add, sub_zero,
  zero_smul, one_smul, smul_zero, neg_zero])

section Generation

variable (hσ : IsUnitaryInvolution σ) {Q : HypQuad σ n} {M : Subgroup (SUid σ n)}
include hσ

theorem HypQuad.Perp.symm {w : Fin n → K} (hw : Q.Perp w) :
    herm σ w Q.e0 = 0 ∧ herm σ w Q.f0 = 0 ∧ herm σ w Q.e1 = 0 ∧ herm σ w Q.f1 = 0 :=
  ⟨herm_eq_zero_comm σ hσ.invol hw.1, herm_eq_zero_comm σ hσ.invol hw.2.1,
    herm_eq_zero_comm σ hσ.invol hw.2.2.1, herm_eq_zero_comm σ hσ.invol hw.2.2.2⟩

/-- The Weyl element `w₀ = x(1) E(e₁,f₀,0) x(1)`: `e₁ ↦ e₀`, `f₁ ↦ f₀`, fixing `⟨e₀,f₀,e₁,f₁⟩^⊥`. -/
theorem GenHyp.exists_w0 (H : GenHyp Q M) : ∃ w ∈ M, w • Q.e1 = Q.e0 ∧ w • Q.f1 = Q.f0 ∧
    ∀ v, Q.Perp v → w • v = v := by
  obtain ⟨gx, hxM, hx⟩ := H.x 1
  obtain ⟨gy, hyM, hy⟩ := H.y
  have hx' : ∀ v, gx • v = v + herm σ Q.f1 v • Q.e0 - herm σ Q.e0 v • Q.f1 := fun v => by
    rw [hx v]; simp only [one_smul, zero_smul, add_zero]
  have hy' : ∀ v, gy • v = v + herm σ Q.e1 v • Q.f0 - herm σ Q.f0 v • Q.e1 := fun v => by
    rw [hy v]; simp only [zero_smul, add_zero]
  have s1 : gx • Q.e1 = Q.e1 + Q.e0 := by rw [hx']; quad_simp
  have s2 : gy • (Q.e1 + Q.e0) = Q.e0 := by rw [hy']; quad_simp; abel
  have s3 : gx • Q.e0 = Q.e0 := by rw [hx']; quad_simp
  have t1 : gx • Q.f1 = Q.f1 := by rw [hx']; quad_simp
  have t2 : gy • Q.f1 = Q.f1 + Q.f0 := by rw [hy']; quad_simp
  have t3 : gx • (Q.f1 + Q.f0) = Q.f0 := by rw [hx']; quad_simp; abel
  refine ⟨gx * gy * gx, M.mul_mem (M.mul_mem hxM hyM) hxM, ?_, ?_, fun v hv => ?_⟩
  · rw [mul_smul, mul_smul, s1, s2, s3]
  · rw [mul_smul, mul_smul, t1, t2, t3]
  · obtain ⟨h1, h2, h3, h4⟩ := hv
    have u1 : gx • v = v := by rw [hx', h1, h4]; simp
    have u2 : gy • v = v := by rw [hy', h2, h3]; simp
    rw [mul_smul, mul_smul, u1, u2, u1]

theorem GenHyp.tv_e0 (H : GenHyp Q M) : TvIn M Q.e0 := by
  obtain ⟨w, hwM, hw1, -, -⟩ := H.exists_w0 hσ
  rw [← hw1]
  exact H.tv_e1.conj hwM

theorem GenHyp.tv_f0 (H : GenHyp Q M) : TvIn M Q.f0 := by
  obtain ⟨w, hwM, -, hw2, -⟩ := H.exists_w0 hσ
  rw [← hw2]
  exact H.tv_f1.conj hwM

theorem GenHyp.good_of_one (H : GenHyp Q M) {y : Fin n → K} (hy0 : herm σ Q.e0 y = 0) {c₀ : K}
    (hc₀ : c₀ + σ c₀ = -herm σ y y) {g : SUid σ n} (hgM : g ∈ M) (hg : IsEichler g Q.e0 y c₀) :
    GoodE0 Q M y := by
  intro c hc
  obtain ⟨t, htM, ht⟩ := H.tv_e0 hσ (c - c₀) (by rw [map_sub]; linear_combination hc - hc₀)
  refine ⟨g * t, M.mul_mem hgM htM, ?_⟩
  have := hg.mul hσ.invol Q.e0e0 hy0 (herm_zero_right σ _) ht
  rw [add_zero, herm_zero_right, sub_zero, add_sub_cancel] at this
  exact this

theorem GenHyp.good_add (H : GenHyp Q M) {y y' : Fin n → K} (hy0 : herm σ Q.e0 y = 0)
    (hy0' : herm σ Q.e0 y' = 0) (hy : GoodE0 Q M y) (hy' : GoodE0 Q M y') :
    GoodE0 Q M (y + y') := by
  obtain ⟨c, hc⟩ := hσ.trace_surj (-herm σ y y) (by rw [map_neg, herm_self_fixed σ hσ.invol])
  obtain ⟨c', hc'⟩ := hσ.trace_surj (-herm σ y' y') (by rw [map_neg, herm_self_fixed σ hσ.invol])
  obtain ⟨g, hgM, hg⟩ := hy c hc
  obtain ⟨g', hgM', hg'⟩ := hy' c' hc'
  refine H.good_of_one hσ (by rw [herm_add_right, hy0, hy0', add_zero]) ?_ (M.mul_mem hgM hgM')
    (hg.mul hσ.invol Q.e0e0 hy0 hy0' hg')
  have e := herm_conj σ hσ.invol y y'
  rw [map_sub, map_add, herm_add_left, herm_add_right, herm_add_right, ← e]
  linear_combination hc + hc'

omit hσ in
theorem GenHyp.good_perp (H : GenHyp Q M) (H' : ∃ w ∈ M, w • Q.e1 = Q.e0 ∧ w • Q.f1 = Q.f0 ∧
    ∀ v, Q.Perp v → w • v = v) {v : Fin n → K} (hv : Q.Perp v) : GoodE0 Q M v := by
  obtain ⟨w, hwM, hw1, -, hw3⟩ := H'
  intro c hc
  obtain ⟨g, hgM, hg⟩ := H.w v hv c hc
  refine ⟨w * g * w⁻¹, M.mul_mem (M.mul_mem hwM hgM) (M.inv_mem hwM), ?_⟩
  have := hg.conj w
  rwa [hw1, hw3 v hv] at this

theorem GenHyp.good_f1 (H : GenHyp Q M) (s : K) : GoodE0 Q M (s • Q.f1) := by
  obtain ⟨g, hgM, hg⟩ := H.x (-σ s)
  refine H.good_of_one hσ (by quad_simp) (c₀ := 0) (by quad_simp) hgM (hg.congr fun x => ?_)
  quad_simp
  rw [hσ.invol]
  module

theorem GenHyp.good_e1 (H : GenHyp Q M) (s : K) : GoodE0 Q M (s • Q.e1) := by
  obtain ⟨τ, hτ0, hτ⟩ := hσ.exists_traceZero
  have hστ : σ τ = -τ := by linear_combination hτ
  obtain ⟨g1, hg1M, hg1⟩ := H.tv_e1 τ hτ
  obtain ⟨g2, hg2M, hg2⟩ := H.tv_f1 (-τ⁻¹) (by
    rw [map_neg, map_inv₀, hστ, inv_neg, neg_neg, neg_add_cancel])
  have a1 : g1 • Q.f1 = Q.f1 + τ • Q.e1 := by rw [hg1]; quad_simp
  have a2 : g2 • (Q.f1 + τ • Q.e1) = τ • Q.e1 := by
    rw [hg2]; quad_simp
    rw [smul_smul, mul_neg, mul_inv_cancel₀ hτ0]
    module
  have a3 : g1 • (τ • Q.e1) = τ • Q.e1 := by rw [hg1]; quad_simp
  have b1 : g1 • Q.e0 = Q.e0 := by rw [hg1]; quad_simp
  have b2 : g2 • Q.e0 = Q.e0 := by rw [hg2]; quad_simp
  set w1 := g1 * g2 * g1
  have hw1M : w1 ∈ M := M.mul_mem (M.mul_mem hg1M hg2M) hg1M
  have hw1f : w1 • Q.f1 = τ • Q.e1 := by rw [mul_smul, mul_smul, a1, a2, a3]
  have hw1e : w1 • Q.e0 = Q.e0 := by rw [mul_smul, mul_smul, b1, b2, b1]
  have key : ∀ t : K, GoodE0 Q M (-(σ t * τ) • Q.e1) := by
    intro t
    obtain ⟨gx, hxM, hx⟩ := H.x t
    have hc := hx.conj w1
    rw [hw1f, smul_comm w1 t Q.e0, hw1e] at hc
    refine H.good_of_one hσ (by quad_simp) (c₀ := 0) (by quad_simp)
      (M.mul_mem (M.mul_mem hw1M hxM) (M.inv_mem hw1M)) (hc.congr fun x => ?_)
    quad_simp
    rw [map_mul, hσ.invol]
    module
  have e : -(σ (σ (-(s * τ⁻¹))) * τ) = s := by
    rw [hσ.invol, neg_mul, neg_neg, mul_assoc, inv_mul_cancel₀ hτ0, mul_one]
  have := key (σ (-(s * τ⁻¹)))
  rwa [e] at this

/-- Every radical element `E(e₀, y, c)`, `y ⊥ e₀, f₀`, lies in `M`. -/
theorem GenHyp.good (H : GenHyp Q M) {y : Fin n → K} (hy0 : herm σ Q.e0 y = 0)
    (hy1 : herm σ Q.f0 y = 0) : GoodE0 Q M y := by
  set w := y - herm σ Q.f1 y • Q.e1 - herm σ Q.e1 y • Q.f1 with hw
  have hperp : Q.Perp w := by
    refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [hw] <;> quad_simp <;> simp [hy0, hy1]
  have hy : y = herm σ Q.f1 y • Q.e1 + herm σ Q.e1 y • Q.f1 + w := by rw [hw]; abel
  rw [hy]
  refine H.good_add hσ (by quad_simp) hperp.1 (H.good_add hσ (by quad_simp) (by quad_simp)
    (H.good_e1 hσ _) (H.good_f1 hσ _)) (H.good_perp (H.exists_w0 hσ) hperp)

/-- Transvections at isotropic vectors outside `e₀^⊥` lie in `M`. -/
theorem GenHyp.tvIn_of_ne (H : GenHyp Q M) {v : Fin n → K} (hv : herm σ v v = 0)
    (hv0 : herm σ Q.e0 v ≠ 0) : TvIn M v := by
  set μ := herm σ Q.e0 v
  set v' := μ⁻¹ • v with hv'
  have h1 : herm σ Q.e0 v' = 1 := by rw [hv', herm_smul_right, inv_mul_cancel₀ hv0]
  have h1' : herm σ v' Q.e0 = 1 := by rw [herm_conj σ hσ.invol, h1, map_one]
  have hv'v' : herm σ v' v' = 0 := by rw [hv', herm_smul_left, herm_smul_right, hv]; simp
  set c := herm σ Q.f0 v' with hcdef
  have hc' : herm σ v' Q.f0 = σ c := herm_conj σ hσ.invol _ _
  set y := v' - Q.f0 - c • Q.e0 with hy
  have hy0 : herm σ Q.e0 y = 0 := by rw [hy]; quad_simp; rw [h1]; ring
  have hy1 : herm σ Q.f0 y = 0 := by rw [hy]; quad_simp; rw [← hcdef]; ring
  have hyc : c + σ c = -herm σ y y := by
    rw [hy]; quad_simp
    rw [h1, h1', hc', hv'v', ← hcdef]
    ring
  obtain ⟨g, hgM, hg⟩ := H.good hσ hy0 hy1 c hyc
  have hgf : g • Q.f0 = v' := by
    rw [hg, Q.e0f0, herm_eq_zero_comm σ hσ.invol hy1, hy]
    simp only [one_smul, zero_smul, sub_zero]
    abel
  have := ((H.tv_f0 hσ).conj hgM).smul hσ μ
  rwa [hgf, hv', smul_smul, mul_inv_cancel₀ hv0, one_smul] at this

/-- Transvections at all isotropic vectors lie in `M`. -/
theorem GenHyp.tvIn (H : GenHyp Q M) {a : Fin n → K} (ha0 : a ≠ 0) (ha : herm σ a a = 0) :
    TvIn M a := by
  by_cases h : herm σ Q.e0 a = 0
  · have he0 : Q.e0 ≠ 0 := by
      intro h0
      have := Q.e0f0
      rw [h0, herm_zero_left] at this
      exact zero_ne_one this
    obtain ⟨d, hd, hed, had⟩ := exists_cno hσ he0 Q.e0e0 ha0
    obtain ⟨τ, hτ0, hτ⟩ := hσ.exists_traceZero
    obtain ⟨g, hgM, hg⟩ := H.tvIn_of_ne hσ hd hed τ hτ
    have hda : herm σ d a ≠ 0 := by
      rw [herm_conj σ hσ.invol]; exact (map_ne_zero σ).mpr had
    have hga : g • a = a + (herm σ d a * τ) • d := by
      rw [hg]; simp only [zero_add, herm_zero_left, zero_smul, sub_zero, smul_smul]
    have hga' : herm σ (g • a) (g • a) = 0 := by rw [herm_smul_smul, ha]
    have hne : herm σ Q.e0 (g • a) ≠ 0 := by
      rw [hga, herm_add_right, h, zero_add, herm_smul_right]
      exact mul_ne_zero (mul_ne_zero hda hτ0) hed
    have := (H.tvIn_of_ne hσ hga' hne).conj (M.inv_mem hgM)
    rwa [inv_smul_smul] at this
  · exact H.tvIn_of_ne hσ ha h

/-- **Generation**: `M = SU_n(K)` (`n ≥ 4`). -/
theorem GenHyp.eq_top (H : GenHyp Q M) (hn : 4 ≤ n) : M = ⊤ := by
  rw [eq_top_iff, ← T_eq_top hσ (by omega) (fun h => by omega), T, Subgroup.closure_le]
  rintro g ⟨a, c, ha, hc, hg⟩
  by_cases ha0 : a = 0
  · have : g = 1 := ext_smul σ fun v => by rw [hg, ha0]; simp
    rw [this]
    exact M.one_mem
  · obtain ⟨h, hhM, hh⟩ := H.tvIn hσ ha0 ha c hc
    have : g = h := ext_smul σ fun v => by
      rw [hg, hh]; simp only [zero_add, herm_zero_left, zero_smul, sub_zero, smul_smul, mul_comm]
    rw [this]
    exact hhM

end Generation

/-! ### Coordinates: a Witt basis -/

section Coordinates

variable (P : GL (Fin n) K)

/-- The `j`-th column `b_j` of `P`. -/
def colVec (j : Fin n) : Fin n → K := fun k => (P : Matrix (Fin n) (Fin n) K) k j

/-- `φ(g) = P⁻¹ g P`. -/
noncomputable def conjHom : SUid σ n →* GL (Fin n) K :=
  (MulAut.conj P⁻¹).toMonoidHom.comp (SUid σ n).subtype

theorem conjHom_injective : Function.Injective (conjHom (σ := σ) P) :=
  (MulAut.conj P⁻¹).injective.comp Subtype.val_injective

variable {P} (hP : conjTr σ (P : Matrix (Fin n) (Fin n) K) * (P : Matrix (Fin n) (Fin n) K) =
    antidiag n)
include hP

theorem herm_colVec (i j : Fin n) :
    herm σ (colVec P i) (colVec P j) = if j = Fin.rev i then 1 else 0 := by
  have := congrFun (congrFun hP i) j
  rw [Matrix.mul_apply] at this
  simpa [conjTr, antidiag, herm_def, colVec] using this

theorem herm_colVec_rev (i j : Fin n) :
    herm σ (colVec P (Fin.rev i)) (colVec P j) = if i = j then 1 else 0 := by
  rw [herm_colVec hP, Fin.rev_rev]
  exact if_congr eq_comm rfl rfl

/-- `φ(g)ᵢⱼ = ⟨b_{rev i}, g bⱼ⟩`. -/
theorem conjHom_apply (g : SUid σ n) (i j : Fin n) :
    ((conjHom P g : GL (Fin n) K) : Matrix (Fin n) (Fin n) K) i j =
      herm σ (colVec P (Fin.rev i)) (g • colVec P j) := by
  have hinv : ((P⁻¹ : GL (Fin n) K) : Matrix (Fin n) (Fin n) K) =
      antidiag n * conjTr σ (P : Matrix (Fin n) (Fin n) K) := by
    calc ((P⁻¹ : GL (Fin n) K) : Matrix (Fin n) (Fin n) K)
        = (antidiag n * conjTr σ (P : Matrix (Fin n) (Fin n) K) * (P : Matrix (Fin n) (Fin n) K)) *
            ((P⁻¹ : GL (Fin n) K) : Matrix (Fin n) (Fin n) K) := by
          rw [Matrix.mul_assoc (antidiag n), hP, antidiag_mul_self, Matrix.one_mul]
      _ = _ := by
          rw [Matrix.mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.mul_one]
  simp only [conjHom, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv,
    Subgroup.coe_subtype, Units.val_mul, hinv]
  rw [Matrix.mul_assoc, Matrix.mul_assoc, Matrix.mul_apply,
    Finset.sum_eq_single (Fin.rev i) (fun k _ hk => by simp [antidiag, hk]) (by simp)]
  simp only [antidiag, of_apply, ↓reduceIte, one_mul, Matrix.mul_apply, conjTr, transpose_apply,
    map_apply, herm_def, colVec, CFSG.ClassicalGroups.Unitary.smul_def, mulVec, dotProduct]

/-- Entry formula for an Eichler element `E(b_a, y, c)` in the Witt coordinates. -/
theorem conjHom_apply_of_isEichler {g : SUid σ n} {a : Fin n} {y : Fin n → K} {cc : K}
    (hg : IsEichler g (colVec P a) y cc) (i j : Fin n) :
    ((conjHom P g : GL (Fin n) K) : Matrix (Fin n) (Fin n) K) i j =
      (if i = j then 1 else 0) + (if j = Fin.rev a then 1 else 0) *
        (herm σ (colVec P (Fin.rev i)) y + cc * (if i = a then 1 else 0)) -
        herm σ y (colVec P j) * (if i = a then 1 else 0) := by
  rw [conjHom_apply hP, hg, herm_sub_right, herm_add_right, herm_smul_right, herm_smul_right,
    herm_add_right, herm_smul_right, herm_colVec_rev hP, herm_colVec_rev hP, herm_colVec hP]

theorem isEichler_mem_U {g : SUid σ n} {a : Fin n} {y : Fin n → K} {cc : K}
    (hg : IsEichler g (colVec P a) y cc) {c : Fin n → Fin 3}
    (h1 : cc ≠ 0 → c a < c (Fin.rev a))
    (h2 : ∀ i, herm σ (colVec P (Fin.rev i)) y ≠ 0 → c i < c (Fin.rev a))
    (h3 : ∀ j, herm σ y (colVec P j) ≠ 0 → c a < c j) :
    g ∈ (threeBlockUnipotent c).comap (conjHom P) := by
  rw [Subgroup.mem_comap, mem_threeBlockUnipotent]
  intro i j hij
  rw [Matrix.sub_apply, conjHom_apply_of_isEichler hP hg, Matrix.one_apply]
  have hle : c j ≤ c i := by rw [Fin.le_def]; omega
  have A : j = Fin.rev a → herm σ (colVec P (Fin.rev i)) y = 0 := fun hj => by
    by_contra hne
    exact absurd (h2 i hne) (by rw [← hj]; exact not_lt.mpr hle)
  have e1 : (if j = Fin.rev a then (1 : K) else 0) *
      (herm σ (colVec P (Fin.rev i)) y + cc * (if i = a then 1 else 0)) = 0 := by
    split_ifs with hj hia
    · subst hia
      by_cases hcc : cc = 0
      · rw [A hj, hcc]; ring
      · exact absurd (h1 hcc) (by rw [← hj]; exact not_lt.mpr hle)
    · rw [A hj]; ring
    · ring
    · ring
  have e2 : herm σ y (colVec P j) * (if i = a then 1 else 0) = 0 := by
    split_ifs with hia
    · subst hia
      by_contra hne
      exact absurd (h3 j (left_ne_zero_of_mul hne)) (not_lt.mpr hle)
    · ring
  linear_combination e1 - e2

theorem isEichler_isBlockDiag {g : SUid σ n} {a : Fin n} {y : Fin n → K} {cc : K}
    (hg : IsEichler g (colVec P a) y cc) {c : Fin n → Fin 3}
    (h1 : cc ≠ 0 → c a = c (Fin.rev a))
    (h2 : ∀ i, herm σ (colVec P (Fin.rev i)) y ≠ 0 → c i = c (Fin.rev a))
    (h3 : ∀ j, herm σ y (colVec P j) ≠ 0 → c j = c a) :
    IsBlockDiag c ((conjHom P g : GL (Fin n) K) : Matrix (Fin n) (Fin n) K) := by
  intro i j hij
  rw [conjHom_apply_of_isEichler hP hg]
  have hij' : i ≠ j := fun h => hij (by rw [h])
  have A : j = Fin.rev a → herm σ (colVec P (Fin.rev i)) y = 0 := fun hj => by
    by_contra hne
    exact hij (by rw [h2 i hne, hj])
  have e1 : (if j = Fin.rev a then (1 : K) else 0) *
      (herm σ (colVec P (Fin.rev i)) y + cc * (if i = a then 1 else 0)) = 0 := by
    split_ifs with hj hia
    · subst hia
      by_cases hcc : cc = 0
      · rw [A hj, hcc]; ring
      · exact absurd (by rw [h1 hcc, hj]) hij
    · rw [A hj]; ring
    · ring
    · ring
  have e2 : herm σ y (colVec P j) * (if i = a then 1 else 0) = 0 := by
    split_ifs with hia
    · subst hia
      by_contra hne
      exact hij (h3 j (left_ne_zero_of_mul hne)).symm
    · ring
  rw [ite_eq_right hij']
  linear_combination e1 - e2

theorem isEichler_mem_L (hσ : IsUnitaryInvolution σ) {g : SUid σ n} {a : Fin n} {y : Fin n → K}
    {cc : K} (hg : IsEichler g (colVec P a) y cc) (ha : herm σ (colVec P a) (colVec P a) = 0)
    (hay : herm σ (colVec P a) y = 0) (hcc : cc + σ cc = -herm σ y y) {c : Fin n → Fin 3}
    (h1 : cc ≠ 0 → c a = c (Fin.rev a))
    (h2 : ∀ i, herm σ (colVec P (Fin.rev i)) y ≠ 0 → c i = c (Fin.rev a))
    (h3 : ∀ j, herm σ y (colVec P j) ≠ 0 → c j = c a) :
    g ∈ (threeBlockLevi c).comap (conjHom P) := by
  rw [Subgroup.mem_comap, mem_threeBlockLevi, ← map_inv]
  refine ⟨isEichler_isBlockDiag hP hg h1 h2 h3,
    isEichler_isBlockDiag hP (hg.inv hσ.invol ha hay hcc) (fun h => h1 fun h0 => h (by
      rw [h0, map_zero])) (fun i h => h2 i fun h0 => h (by rw [herm_neg_right, h0, neg_zero]))
      (fun j h => h3 j fun h0 => h (by rw [herm_neg_left, h0, neg_zero]))⟩

end Coordinates

/-! ### The pre-data -/

/-- Level function of the stabilizer of `⟨b₀, …, b_{k-1}⟩`: `0` below `k`, `2` from `n - k` on,
`1` in between. -/
def lvl (n k : ℕ) (i : Fin n) : Fin 3 :=
  if i.val < k then 0 else if n - k ≤ i.val then 2 else 1

theorem lvl_of_lt {k : ℕ} {i : Fin n} (h : i.val < k) : lvl n k i = 0 := by
  rw [lvl, ite_eq_left h]

theorem lvl_of_ge {k : ℕ} {i : Fin n} (h1 : k ≤ i.val) (h2 : n - k ≤ i.val) : lvl n k i = 2 := by
  rw [lvl, ite_eq_right (by omega), ite_eq_left h2]

theorem lvl_of_mid {k : ℕ} {i : Fin n} (h1 : k ≤ i.val) (h2 : i.val < n - k) : lvl n k i = 1 := by
  rw [lvl, ite_eq_right (by omega), ite_eq_right (by omega)]

section Data

variable (hn : 4 ≤ n)

/-- The index `0`. -/
def j0 : Fin n := ⟨0, by omega⟩
/-- The index `1`. -/
def j1 : Fin n := ⟨1, by omega⟩

include hn in
theorem val_j0 : (j0 hn).val = 0 := rfl
include hn in
theorem val_j1 : (j1 hn).val = 1 := rfl
theorem val_rev_j0 : (Fin.rev (j0 hn)).val = n - 1 := by simp [Fin.val_rev, j0]
theorem val_rev_j1 : (Fin.rev (j1 hn)).val = n - 2 := by simp [Fin.val_rev, j1]

theorem lvl1_j0 {h4 : 4 ≤ n} : lvl n 1 (j0 h4) = 0 := lvl_of_lt (by rw [val_j0]; omega)
theorem lvl2_j0 {h4 : 4 ≤ n} : lvl n 2 (j0 h4) = 0 := lvl_of_lt (by rw [val_j0]; omega)
theorem lvl2_j1 {h4 : 4 ≤ n} : lvl n 2 (j1 h4) = 0 := lvl_of_lt (by rw [val_j1]; omega)
theorem lvl1_j1 {h4 : 4 ≤ n} : lvl n 1 (j1 h4) = 1 :=
  lvl_of_mid (by rw [val_j1]) (by rw [val_j1]; omega)
theorem lvl1_rev_j0 {h4 : 4 ≤ n} : lvl n 1 (Fin.rev (j0 h4)) = 2 :=
  lvl_of_ge (by rw [val_rev_j0]; omega) (by rw [val_rev_j0])
theorem lvl2_rev_j0 {h4 : 4 ≤ n} : lvl n 2 (Fin.rev (j0 h4)) = 2 :=
  lvl_of_ge (by rw [val_rev_j0]; omega) (by rw [val_rev_j0]; omega)
theorem lvl2_rev_j1 {h4 : 4 ≤ n} : lvl n 2 (Fin.rev (j1 h4)) = 2 :=
  lvl_of_ge (by rw [val_rev_j1]; omega) (by rw [val_rev_j1])
theorem lvl1_rev_j1 {h4 : 4 ≤ n} : lvl n 1 (Fin.rev (j1 h4)) = 1 :=
  lvl_of_mid (by rw [val_rev_j1]; omega) (by rw [val_rev_j1]; omega)

variable {P : GL (Fin n) K}
  (hP : conjTr σ (P : Matrix (Fin n) (Fin n) K) * (P : Matrix (Fin n) (Fin n) K) = antidiag n)
include hP

/-- Decide `herm σ (b i) (b j)` on the four special indices. -/
theorem herm_colVec_eq (i j : Fin n) (h : j.val + i.val ≠ n - 1) :
    herm σ (colVec P i) (colVec P j) = 0 := by
  rw [herm_colVec hP, ite_eq_right]
  intro e
  apply h
  rw [e, Fin.val_rev]
  omega

theorem herm_colVec_eq_one (i : Fin n) : herm σ (colVec P i) (colVec P (Fin.rev i)) = 1 := by
  rw [herm_colVec hP, ite_eq_left rfl]

/-- The hyperbolic quadruple `e₀ = b₀`, `f₀ = b_{n-1}`, `e₁ = b₁`, `f₁ = b_{n-2}`. -/
def wittQuad : HypQuad σ n where
  e0 := colVec P (j0 hn)
  f0 := colVec P (Fin.rev (j0 hn))
  e1 := colVec P (j1 hn)
  f1 := colVec P (Fin.rev (j1 hn))
  e0e0 := herm_colVec_eq hP _ _ (by rw [val_j0]; omega)
  f0f0 := herm_colVec_eq hP _ _ (by rw [val_rev_j0]; omega)
  e1e1 := herm_colVec_eq hP _ _ (by rw [val_j1]; omega)
  f1f1 := herm_colVec_eq hP _ _ (by rw [val_rev_j1]; omega)
  e0f0 := herm_colVec_eq_one hP _
  e1f1 := herm_colVec_eq_one hP _
  e0e1 := herm_colVec_eq hP _ _ (by rw [val_j0, val_j1]; omega)
  e0f1 := herm_colVec_eq hP _ _ (by rw [val_j0, val_rev_j1]; omega)
  f0e1 := herm_colVec_eq hP _ _ (by rw [val_rev_j0, val_j1]; omega)
  f0f1 := herm_colVec_eq hP _ _ (by rw [val_rev_j0, val_rev_j1]; omega)

/-- A vector orthogonal to the quadruple has no coordinates at `0, 1, n-2, n-1`. -/
theorem perp_coord {w : Fin n → K} (hw : (wittQuad hn hP).Perp w) (j : Fin n)
    (h : herm σ (colVec P j) w ≠ 0) : 2 ≤ j.val ∧ j.val < n - 2 := by
  obtain ⟨h1, h2, h3, h4⟩ := hw
  by_contra hj
  have : j = j0 hn ∨ j = j1 hn ∨ j = Fin.rev (j1 hn) ∨ j = Fin.rev (j0 hn) := by
    simp only [Fin.ext_iff, val_j0, val_j1, val_rev_j0, val_rev_j1]
    omega
  rcases this with rfl | rfl | rfl | rfl
  · exact h h1
  · exact h h3
  · exact h h4
  · exact h h2

theorem perp_coord_rev {w : Fin n → K} (hw : (wittQuad hn hP).Perp w) (i : Fin n)
    (h : herm σ (colVec P (Fin.rev i)) w ≠ 0) : 2 ≤ i.val ∧ i.val < n - 2 := by
  have := perp_coord hn hP hw _ h
  rw [Fin.val_rev] at this
  omega

theorem perp_coord' (hσ : IsUnitaryInvolution σ) {w : Fin n → K}
    (hw : (wittQuad hn hP).Perp w) (j : Fin n)
    (h : herm σ w (colVec P j) ≠ 0) : 2 ≤ j.val ∧ j.val < n - 2 :=
  perp_coord hn hP hw j fun h0 => h (herm_eq_zero_comm σ hσ.invol h0)

variable (K P) in
/-- The two containers: `0 ↦` stabilizer of `⟨b₀, b₁⟩`, `1 ↦` stabilizer of `⟨b₀⟩`. -/
def suLevel (n : ℕ) : Fin 2 → Fin n → Fin 3 := ![lvl n 2, lvl n 1]

variable (P) in
/-- The radical `U_c`. -/
noncomputable def suU (c : Fin n → Fin 3) : Subgroup (SUid σ n) := (threeBlockUnipotent c).comap (conjHom P)

variable (P) in
/-- The Levi subgroup `L_c`. -/
noncomputable def suL (c : Fin n → Fin 3) : Subgroup (SUid σ n) := (threeBlockLevi c).comap (conjHom P)

variable (P) in
/-- `H₀ = L₀ ⊓ U₁`, `H₁ = L₀ ⊓ V₁`, `H₂ = L₁ ⊓ U₀`, `H₃ = L₁ ⊓ V₀`. -/
noncomputable def suH : Fin 4 → Subgroup (SUid σ n) :=
  ![suL P (lvl n 2) ⊓ suU P (lvl n 1), suL P (lvl n 2) ⊓ suU P (Fin.rev ∘ lvl n 1),
    suL P (lvl n 1) ⊓ suU P (lvl n 2), suL P (lvl n 1) ⊓ suU P (Fin.rev ∘ lvl n 2)]

/-- Evaluate a level at one of the indices `0, 1, n-2, n-1`. -/
local macro "lvl_eval" : tactic => `(tactic| (simp only [Function.comp_apply, Fin.rev_rev,
  lvl1_j0, lvl2_j0, lvl2_j1, lvl1_j1, lvl1_rev_j0, lvl2_rev_j0, lvl2_rev_j1, lvl1_rev_j1] <;>
  decide))

theorem eq_of_herm_rev_smul_ne {t : K} {k i : Fin n}
    (h : herm σ (colVec P (Fin.rev i)) (t • colVec P k) ≠ 0) : i = k := by
  by_contra hik
  rw [herm_smul_right, herm_colVec_rev hP, ite_eq_right hik, mul_zero] at h
  exact h rfl

theorem eq_of_herm_smul_ne {t : K} {k j : Fin n}
    (h : herm σ (t • colVec P k) (colVec P j) ≠ 0) : j = Fin.rev k := by
  by_contra hjk
  rw [herm_smul_left, herm_colVec hP, ite_eq_right hjk, mul_zero] at h
  exact h rfl

theorem eq_of_herm_rev_ne {k i : Fin n}
    (h : herm σ (colVec P (Fin.rev i)) (colVec P k) ≠ 0) : i = k := by
  by_contra hik
  rw [herm_colVec_rev hP, ite_eq_right hik] at h
  exact h rfl

theorem eq_of_herm_ne {k j : Fin n} (h : herm σ (colVec P k) (colVec P j) ≠ 0) :
    j = Fin.rev k := by
  by_contra hjk
  rw [herm_colVec hP, ite_eq_right hjk] at h
  exact h rfl

variable (hσ : IsUnitaryInvolution σ)
include hσ

/-- `M = ⨆ H` contains the generating root elements. -/
theorem genHyp_suH : GenHyp (wittQuad hn hP) (⨆ k, suH P k) := by
  have mem : ∀ (k : Fin 4) {g : SUid σ n}, g ∈ suH P k → g ∈ ⨆ k, suH P k :=
    fun k _ h => Subgroup.mem_iSup_of_mem k h
  have q00 : herm σ (colVec P (j0 hn)) (colVec P (j0 hn)) = 0 := (wittQuad hn hP).e0e0
  have q11 : herm σ (colVec P (j1 hn)) (colVec P (j1 hn)) = 0 := (wittQuad hn hP).e1e1
  have q11' : herm σ (colVec P (Fin.rev (j1 hn))) (colVec P (Fin.rev (j1 hn))) = 0 :=
    (wittQuad hn hP).f1f1
  have q00' : herm σ (colVec P (Fin.rev (j0 hn))) (colVec P (Fin.rev (j0 hn))) = 0 :=
    (wittQuad hn hP).f0f0
  have q1'0 : herm σ (colVec P (Fin.rev (j1 hn))) (colVec P (j0 hn)) = 0 :=
    (wittQuad hn hP).f1e0 hσ
  have q10' : herm σ (colVec P (j1 hn)) (colVec P (Fin.rev (j0 hn))) = 0 :=
    (wittQuad hn hP).e1f0 hσ
  refine ⟨fun t => ?_, ?_, fun c hc => ?_, fun c hc => ?_, fun w hw c hc => ?_⟩
  · -- `x(t) = E(f₁, t e₀, 0) ∈ L₀ ⊓ U₁`
    have hay : herm σ (colVec P (Fin.rev (j1 hn))) (t • colVec P (j0 hn)) = 0 := by
      rw [herm_smul_right, q1'0, mul_zero]
    have hcc : (0 : K) + σ 0 = -herm σ (t • colVec P (j0 hn)) (t • colVec P (j0 hn)) := by
      rw [herm_smul_left, herm_smul_right, q00]; simp
    obtain ⟨g, hg⟩ := exists_isEichler hσ.invol q11' hay hcc
    refine ⟨g, mem 0 ⟨isEichler_mem_L hP hσ hg q11' hay hcc (fun h => absurd rfl h)
      (fun i hi => ?_) (fun j hj => ?_), isEichler_mem_U hP hg (fun h => absurd rfl h)
      (fun i hi => ?_) (fun j hj => ?_)⟩, hg⟩
    all_goals first
      | (obtain rfl := eq_of_herm_rev_smul_ne hP hi; lvl_eval)
      | (obtain rfl := eq_of_herm_smul_ne hP hj; lvl_eval)
  · -- `E(e₁, f₀, 0) ∈ L₀ ⊓ V₁`
    have hcc : (0 : K) + σ 0 = -herm σ (colVec P (Fin.rev (j0 hn))) (colVec P (Fin.rev (j0 hn))) :=
      by rw [q00']; simp
    obtain ⟨g, hg⟩ := exists_isEichler hσ.invol q11 q10' hcc
    refine ⟨g, mem 1 ⟨isEichler_mem_L hP hσ hg q11 q10' hcc (fun h => absurd rfl h)
      (fun i hi => ?_) (fun j hj => ?_), isEichler_mem_U hP hg (fun h => absurd rfl h)
      (fun i hi => ?_) (fun j hj => ?_)⟩, hg⟩
    all_goals first
      | (obtain rfl := eq_of_herm_rev_ne hP hi; lvl_eval)
      | (obtain rfl := eq_of_herm_ne hP hj; lvl_eval)
  · -- `tv(e₁, c) ∈ L₁ ⊓ U₀`
    have hcc : c + σ c = -herm σ (0 : Fin n → K) 0 := by rw [herm_zero_left, neg_zero]; exact hc
    obtain ⟨g, hg⟩ := exists_isEichler hσ.invol q11 (herm_zero_right σ _) hcc
    refine ⟨g, mem 2 ⟨isEichler_mem_L hP hσ hg q11 (herm_zero_right σ _) hcc (fun _ => ?_)
      (fun i hi => absurd (herm_zero_right σ _) hi) (fun j hj => absurd (herm_zero_left σ _) hj),
      isEichler_mem_U hP hg (fun _ => ?_) (fun i hi => absurd (herm_zero_right σ _) hi)
      (fun j hj => absurd (herm_zero_left σ _) hj)⟩, hg⟩
    all_goals lvl_eval
  · -- `tv(f₁, c) ∈ L₁ ⊓ V₀`
    have hcc : c + σ c = -herm σ (0 : Fin n → K) 0 := by rw [herm_zero_left, neg_zero]; exact hc
    obtain ⟨g, hg⟩ := exists_isEichler hσ.invol q11' (herm_zero_right σ _) hcc
    refine ⟨g, mem 3 ⟨isEichler_mem_L hP hσ hg q11' (herm_zero_right σ _) hcc (fun _ => ?_)
      (fun i hi => absurd (herm_zero_right σ _) hi) (fun j hj => absurd (herm_zero_left σ _) hj),
      isEichler_mem_U hP hg (fun _ => ?_) (fun i hi => absurd (herm_zero_right σ _) hi)
      (fun j hj => absurd (herm_zero_left σ _) hj)⟩, hg⟩
    all_goals lvl_eval
  · -- `E(e₁, w, c) ∈ L₁ ⊓ U₀` for `w ⊥ e₀, f₀, e₁, f₁`
    have hay : herm σ (colVec P (j1 hn)) w = 0 := hw.2.2.1
    obtain ⟨g, hg⟩ := exists_isEichler hσ.invol q11 hay hc
    refine ⟨g, mem 2 ⟨isEichler_mem_L hP hσ hg q11 hay hc (fun _ => ?_)
      (fun i hi => ?_) (fun j hj => ?_), isEichler_mem_U hP hg (fun _ => ?_)
      (fun i hi => ?_) (fun j hj => ?_)⟩, hg⟩
    · lvl_eval
    · obtain ⟨h1, h2⟩ := perp_coord_rev hn hP hw i hi
      rw [lvl_of_mid (k := 1) (i := i) (by omega) (by omega)]; lvl_eval
    · obtain ⟨h1, h2⟩ := perp_coord' hn hP hσ hw j hj
      rw [lvl_of_mid (k := 1) (i := j) (by omega) (by omega)]; lvl_eval
    · lvl_eval
    · obtain ⟨h1, h2⟩ := perp_coord_rev hn hP hw i hi
      rw [lvl_of_mid (k := 2) (i := i) (by omega) (by omega)]; lvl_eval
    · obtain ⟨h1, h2⟩ := perp_coord' hn hP hσ hw j hj
      rw [lvl_of_mid (k := 2) (i := j) (by omega) (by omega)]; lvl_eval

include hn in
/-- The four groups generate `SU_n(K)`. -/
theorem iSup_suH : (⨆ k, suH (σ := σ) P k) = ⊤ :=
  (genHyp_suH hn hP hσ).eq_top hσ hn

variable (P) in
/-- **Parabolic pre-data for `SU_n(K)`**, `n ≥ 4`, `σ` a unitary involution. -/
noncomputable def unitaryPreData : RankTwoPreData (SUid σ n) where
  U i := suU P (suLevel n i)
  V i := suU P (Fin.rev ∘ suLevel n i)
  L i := suL P (suLevel n i)
  nilpotent_U i := isNilpotent_comap_threeBlockUnipotent _ (conjHom_injective P) _
  nilpotent_V i := isNilpotent_comap_threeBlockUnipotent _ (conjHom_injective P) _
  L_le_normalizer_U i := comap_threeBlockLevi_le_normalizer _ _
  L_le_normalizer_V i := comap_threeBlockLevi_le_normalizer_rev _ _
  sup_U_V_L i := by
    rw [eq_top_iff, ← iSup_suH hn hP hσ]
    refine iSup_le fun k => ?_
    fin_cases i <;> fin_cases k
    · exact inf_le_left.trans le_sup_right
    · exact inf_le_left.trans le_sup_right
    · exact inf_le_right.trans (le_sup_left.trans le_sup_left)
    · exact inf_le_right.trans (le_sup_right.trans le_sup_left)
    · exact inf_le_right.trans (le_sup_left.trans le_sup_left)
    · exact inf_le_right.trans (le_sup_right.trans le_sup_left)
    · exact inf_le_left.trans le_sup_right
    · exact inf_le_left.trans le_sup_right
  H := suH P
  triple_le k := by
    fin_cases k
    · -- omit `H₀`: `H₁ ≤ V₁`, `H₂, H₃ ≤ L₁`
      refine ⟨1, Or.inr (iSup₂_le fun j hj => ?_)⟩
      fin_cases j
      · exact absurd rfl hj
      · exact inf_le_right.trans le_sup_left
      · exact inf_le_left.trans le_sup_right
      · exact inf_le_left.trans le_sup_right
    · -- omit `H₁`: `H₀ ≤ U₁`, `H₂, H₃ ≤ L₁`
      refine ⟨1, Or.inl (iSup₂_le fun j hj => ?_)⟩
      fin_cases j
      · exact inf_le_right.trans le_sup_left
      · exact absurd rfl hj
      · exact inf_le_left.trans le_sup_right
      · exact inf_le_left.trans le_sup_right
    · -- omit `H₂`: `H₀, H₁ ≤ L₀`, `H₃ ≤ V₀`
      refine ⟨0, Or.inr (iSup₂_le fun j hj => ?_)⟩
      fin_cases j
      · exact inf_le_left.trans le_sup_right
      · exact inf_le_left.trans le_sup_right
      · exact absurd rfl hj
      · exact inf_le_right.trans le_sup_left
    · -- omit `H₃`: `H₀, H₁ ≤ L₀`, `H₂ ≤ U₀`
      refine ⟨0, Or.inl (iSup₂_le fun j hj => ?_)⟩
      fin_cases j
      · exact inf_le_left.trans le_sup_right
      · exact inf_le_left.trans le_sup_right
      · exact inf_le_right.trans le_sup_left
      · exact absurd rfl hj
  iSup_H := iSup_suH hn hP hσ

/-- A transvection `tv(e₀, τ)`, `τ ≠ 0`, lies in both radicals and is not central. -/
theorem exists_mem_unitaryPreData_U_not_mem_center :
    ∃ g : SUid σ n, (∀ i, g ∈ (unitaryPreData hn P hP hσ).U i) ∧
      g ∉ Subgroup.center (SUid σ n) := by
  set Q := wittQuad hn hP
  obtain ⟨τ, hτ0, hτ⟩ := hσ.exists_traceZero
  have hcc : τ + σ τ = -herm σ (0 : Fin n → K) 0 := by rw [herm_zero_left, neg_zero]; exact hτ
  obtain ⟨g, hg⟩ := exists_isEichler hσ.invol Q.e0e0 (herm_zero_right σ _) hcc
  have hg' : IsEichler g (colVec P (j0 hn)) 0 τ := hg
  refine ⟨g, fun i => ?_, fun hc => ?_⟩
  · fin_cases i
    · exact isEichler_mem_U (c := lvl n _) hP hg' (fun _ => by lvl_eval)
        (fun i hi => absurd (herm_zero_right σ _) hi) (fun j hj => absurd (herm_zero_left σ _) hj)
    · exact isEichler_mem_U (c := lvl n _) hP hg' (fun _ => by lvl_eval)
        (fun i hi => absurd (herm_zero_right σ _) hi) (fun j hj => absurd (herm_zero_left σ _) hj)
  · have hcy : (0 : K) + σ 0 = -herm σ Q.f0 Q.f0 := by rw [Q.f0f0]; simp
    obtain ⟨h, hh⟩ := exists_isEichler hσ.invol Q.e1e1 (Q.e1f0 hσ) hcy
    have hconj := hg.conj h
    have e : h * g * h⁻¹ = g := by
      rw [Subgroup.mem_center_iff.mp hc h, mul_assoc, mul_inv_cancel, mul_one]
    rw [e] at hconj
    have he0 : h • Q.e0 = Q.e0 - Q.e1 := by
      rw [hh]; quad_simp
    rw [he0, smul_zero] at hconj
    have k := congrArg (herm σ Q.f1) ((hconj Q.f0).symm.trans (hg Q.f0))
    revert k
    quad_simp
    intro k
    exact hτ0 (by linear_combination -k)

end Data

end CDCompact.LieRankTwo
