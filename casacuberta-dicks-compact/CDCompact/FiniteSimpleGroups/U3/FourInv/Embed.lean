/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.FourInv.Gram
import CDCompact.FiniteSimpleGroups.PGL2.Tau

/-!
# The subgroups `K_l ≅ PGL₂(F₀)` and the reflections `t_j ∈ K_l`

Setting: `hR : RealStr σ ι` (`ι : F → K` onto the fixed field of `σ`, `2 ≠ 0`) and a
configuration `C : Config σ`.

* `Config.t1 … t4`: the reflections `t_j = t_{r_j} ∈ SUid σ 3`;
* `Config.W1 … W4`: the Witt frames of `Gram.lean`; `K_l := range ψ_l ≤ SUid σ 3`
  (`Config.K1 … K4`), with `ψ̄_l : PGL₂(F) →* SUid σ 3` injective (`WFrame.psiP_injective`),
  `PGL₂(F) ≃* K_l` (`WFrame.rangeEquiv`) and `range ψ̄_l ∩ scalars = 1`
  (`WFrame.psiP_eq_one_of_scalar`);
* **`t_j ∈ K_l` for `j ≠ l`** (`t1_mem_K4`, …, twelve lemmas; Corollary 2.1);
* `t_j ≠ 1`, `t₁ ≠ t₂`, `t₃ ≠ t₄`, `t₁t₂ = t₂t₁`, `t₃t₄ = t₄t₃` (the Klein pairs of Lemma B);
* pairs inside `PGL₂(F)` with their invariant `τ = tr²/det` (`WFrame.exists_pair`:
  `τ(ψ̄⁻¹(t_v t_w)) = 4 herm(v,w)²/(herm(v,v) herm(w,w))`):
  `K4_pair13`, `K1_pair42` (`τ = 4`, the degenerate pairs; feed
  `pow_char_eq_one_of_tau_eq_four`) and `K4_pair23`, `K1_pair23` (`τ = 4ν`, the generator `g`
  of `LemmaB.index_le_two_of_gens`);
* `W4_y`, `W1_y`, …: `K₄` and `K₁` share the frame vectors `y, z` (Lemma 4.1), so the
  unipotents `ψ_l(unip b)` of `WFrame.psi_unip_*` all fix `y`.
-/

open Matrix CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary
open scoped MatrixGroups
open PGLTwo (tau tauPGL tauPGL_mk)

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.U3FourInv

variable {K F : Type*} [Field K] [Field F] {σ : K ≃+* K} {ι : F →+* K}

theorem herm_smul_self_ne {v : Fin 3 → K} (hv : herm σ v v ≠ 0) {l : K} (hl : l ≠ 0) :
    herm σ (l • v) (l • v) ≠ 0 := by
  rw [herm_smul_left, herm_smul_right]
  exact mul_ne_zero ((map_ne_zero σ).mpr hl) (mul_ne_zero hl hv)

namespace WFrame

variable (hR : RealStr σ ι) (W : WFrame σ)

/-- A product of two reflections in the range of `ψ`, with its invariant `τ` in `PGL₂(F)`. -/
theorem exists_pair (v w : Fin 3 → K) (hv : herm σ v v ≠ 0) (hw : herm σ w w ≠ 0)
    (hrv : Config.FrameReal σ W.y W.n W.z v) (hrw : Config.FrameReal σ W.y W.n W.z w) :
    ∃ g : PGL(2, F), W.psiP hR g = refl hR.invol v hv * refl hR.invol w hw ∧
      ι (tauPGL g) = 4 * herm σ v w ^ 2 / (herm σ v v * herm σ w w) := by
  obtain ⟨c, hc, hvc, hψc⟩ := W.exists_slGL_eq_refl hR v hv hrv.1 hrv.2.1 hrv.2.2
  obtain ⟨c', hc', hwc, hψc'⟩ := W.exists_slGL_eq_refl hR w hw hrw.1 hrw.2.1 hrw.2.2
  refine ⟨PGLTwo.mk (slGL c hc * slGL c' hc'), ?_, ?_⟩
  · rw [psiP_mk, map_mul, hψc, hψc']
  · have hN0 := W.hN0
    have ht := W.map_trace_slMat_mul hR c c'
    have hd := W.map_det_slMat hR c
    have hd' := W.map_det_slMat hR c'
    rw [hvc, hwc] at ht
    rw [hvc] at hd
    rw [hwc] at hd'
    rw [tauPGL_mk, tau, Units.val_mul, coe_slGL, coe_slGL, det_mul, map_div₀, map_pow, map_mul]
    have hT : ι (slMat c * slMat c').trace = 2 * herm σ v w / W.N := by
      rw [eq_div_iff hN0]; exact ht
    have hD : ι (slMat c).det = -herm σ v v / W.N := by rw [eq_div_iff hN0]; exact hd
    have hD' : ι (slMat c').det = -herm σ w w / W.N := by rw [eq_div_iff hN0]; exact hd'
    rw [hT, hD, hD']
    field_simp
    ring

end WFrame

namespace Config

variable (hR : RealStr σ ι) (C : Config σ)
include hR

/-! ### The four reflections -/

theorem aniso_r1 : herm σ C.r1 C.r1 ≠ 0 := by
  rw [C.herm_r1_r1 hR.invol hR.two_ne_zero]; exact one_ne_zero
theorem aniso_r2 : herm σ C.r2 C.r2 ≠ 0 := by
  rw [C.herm_r2_r2 hR.invol hR.two_ne_zero]; exact one_ne_zero
theorem aniso_r3 : herm σ C.r3 C.r3 ≠ 0 := by
  rw [C.herm_r3_r3 hR.invol hR.two_ne_zero]; exact one_ne_zero
theorem aniso_r4 : herm σ C.r4 C.r4 ≠ 0 := by
  rw [C.herm_r4_r4 hR.invol hR.two_ne_zero]
  exact mul_ne_zero (C.σε_ne_zero hR.invol) (C.ε_ne_zero hR.invol)

/-- `t₁ = t_{r₁}`. -/
def t1 : SUid σ 3 := refl hR.invol C.r1 (C.aniso_r1 hR)
/-- `t₂ = t_{r₂}`. -/
def t2 : SUid σ 3 := refl hR.invol C.r2 (C.aniso_r2 hR)
/-- `t₃ = t_{r₃}`. -/
def t3 : SUid σ 3 := refl hR.invol C.r3 (C.aniso_r3 hR)
/-- `t₄ = t_{r₄}`. -/
def t4 : SUid σ 3 := refl hR.invol C.r4 (C.aniso_r4 hR)

theorem t1_sq : C.t1 hR * C.t1 hR = 1 := refl_mul_self _ _ _
theorem t2_sq : C.t2 hR * C.t2 hR = 1 := refl_mul_self _ _ _
theorem t3_sq : C.t3 hR * C.t3 hR = 1 := refl_mul_self _ _ _
theorem t4_sq : C.t4 hR * C.t4 hR = 1 := refl_mul_self _ _ _

theorem t1_t2_comm : C.t1 hR * C.t2 hR = C.t2 hR * C.t1 hR :=
  refl_comm _ _ _ _ _ (C.herm_r1_r2 hR.invol hR.two_ne_zero)

theorem t3_t4_comm : C.t3 hR * C.t4 hR = C.t4 hR * C.t3 hR :=
  refl_comm _ _ _ _ _ (C.herm_r3_r4 hR.invol hR.two_ne_zero)

/-- A reflection `t_r` with `r ⊥ v ≠ 0` moves `v`, hence `t_r ≠ 1`; and `t_r ≠ t_{r'}` when
`r ⊥ r'`. -/
theorem refl_ne_of_perp {r r' : Fin 3 → K} (hr : herm σ r r ≠ 0) (hr' : herm σ r' r' ≠ 0)
    (h : herm σ r r' = 0) : refl hR.invol r hr ≠ refl hR.invol r' hr' := by
  intro he
  have h1 := refl_smul_self hR.invol r' hr'
  rw [← he, refl_smul_of_perp hR.invol r hr h] at h1
  have h2 : (2 : K) • r' = 0 := by rw [two_smul]; nth_rewrite 1 [← h1]; simp
  rcases smul_eq_zero.mp h2 with h3 | h3
  · exact hR.two_ne_zero h3
  · apply hr'; rw [h3, herm_zero_left]

theorem refl_ne_one_of_perp {r v : Fin 3 → K} (hr : herm σ r r ≠ 0) (hv : v ≠ 0)
    (h : herm σ r v = 0) : refl hR.invol r hr ≠ 1 := by
  intro he
  have h1 := refl_smul_of_perp hR.invol r hr h
  rw [he, one_smul] at h1
  have h2 : (2 : K) • v = 0 := by rw [two_smul]; nth_rewrite 1 [h1]; simp
  rcases smul_eq_zero.mp h2 with h3 | h3
  · exact hR.two_ne_zero h3
  · exact hv h3

theorem r1_ne_zero : C.r1 ≠ 0 := fun h => C.aniso_r1 hR (by rw [h, herm_zero_left])
theorem r2_ne_zero : C.r2 ≠ 0 := fun h => C.aniso_r2 hR (by rw [h, herm_zero_left])
theorem r3_ne_zero : C.r3 ≠ 0 := fun h => C.aniso_r3 hR (by rw [h, herm_zero_left])
theorem r4_ne_zero : C.r4 ≠ 0 := fun h => C.aniso_r4 hR (by rw [h, herm_zero_left])

theorem t1_ne_t2 : C.t1 hR ≠ C.t2 hR :=
  refl_ne_of_perp hR _ _ (C.herm_r1_r2 hR.invol hR.two_ne_zero)
theorem t3_ne_t4 : C.t3 hR ≠ C.t4 hR :=
  refl_ne_of_perp hR _ _ (C.herm_r3_r4 hR.invol hR.two_ne_zero)
theorem t1_ne_one : C.t1 hR ≠ 1 :=
  refl_ne_one_of_perp hR _ (C.r2_ne_zero hR) (C.herm_r1_r2 hR.invol hR.two_ne_zero)
theorem t2_ne_one : C.t2 hR ≠ 1 :=
  refl_ne_one_of_perp hR _ (C.r1_ne_zero hR)
    (herm_eq_zero_comm σ hR.invol (C.herm_r1_r2 hR.invol hR.two_ne_zero))
theorem t3_ne_one : C.t3 hR ≠ 1 :=
  refl_ne_one_of_perp hR _ (C.r4_ne_zero hR) (C.herm_r3_r4 hR.invol hR.two_ne_zero)
theorem t4_ne_one : C.t4 hR ≠ 1 :=
  refl_ne_one_of_perp hR _ (C.r3_ne_zero hR)
    (herm_eq_zero_comm σ hR.invol (C.herm_r3_r4 hR.invol hR.two_ne_zero))

/-! ### The frames and the subgroups `K_l` -/

/-- The frame of `K₄` (triple `{1,2,3}`). -/
def W4 : WFrame σ := C.frame4 hR.invol hR.two_ne_zero
/-- The frame of `K₁` (triple `{2,3,4}`). -/
def W1 : WFrame σ := C.frame1 hR.invol hR.two_ne_zero
/-- The frame of `K₃` (triple `{1,2,4}`). -/
def W3 : WFrame σ := C.frame3 hR.invol hR.two_ne_zero
/-- The frame of `K₂` (triple `{1,3,4}`). -/
def W2 : WFrame σ := C.frame2 hR.invol hR.two_ne_zero

/-- `K₄ = ψ₄(PGL₂(F))`. -/
def K4 : Subgroup (SUid σ 3) := ((C.W4 hR).psi hR).range
/-- `K₁ = ψ₁(PGL₂(F))`. -/
def K1 : Subgroup (SUid σ 3) := ((C.W1 hR).psi hR).range
/-- `K₃ = ψ₃(PGL₂(F))`. -/
def K3 : Subgroup (SUid σ 3) := ((C.W3 hR).psi hR).range
/-- `K₂ = ψ₂(PGL₂(F))`. -/
def K2 : Subgroup (SUid σ 3) := ((C.W2 hR).psi hR).range

theorem W4_y : (C.W4 hR).y = C.y := rfl
theorem W4_n : (C.W4 hR).n = C.n := rfl
theorem W4_z : (C.W4 hR).z = C.z := rfl
theorem W1_y : (C.W1 hR).y = C.y := rfl
theorem W1_n : (C.W1 hR).n = C.n' := rfl
theorem W1_z : (C.W1 hR).z = C.z := rfl

/-! ### `t_j ∈ K_l` for `j ≠ l` (Corollary 2.1) -/

theorem u_eq : C.u = (σ C.β)⁻¹ • C.r2 := rfl

theorem t2_eq_u : C.t2 hR = refl hR.invol C.u
    (herm_smul_self_ne (C.aniso_r2 hR) (inv_ne_zero C.σβ_ne_zero)) :=
  (refl_smul_left hR.invol _ _ (inv_ne_zero C.σβ_ne_zero) _).symm

theorem β_div_ε_ne : C.β / C.ε ≠ 0 := div_ne_zero C.β_ne_zero (C.ε_ne_zero hR.invol)

theorem t4_eq_r4' : C.t4 hR = refl hR.invol C.r4'
    (herm_smul_self_ne (C.aniso_r4 hR) (C.β_div_ε_ne hR)) :=
  (refl_smul_left hR.invol _ _ (C.β_div_ε_ne hR) _).symm

theorem t2_eq_n3 : C.t2 hR = refl hR.invol C.n3
    (herm_smul_self_ne (C.aniso_r2 hR) (C.ε_ne_zero hR.invol)) :=
  (refl_smul_left hR.invol _ _ (C.ε_ne_zero hR.invol) _).symm

theorem t1_mem_K4 : C.t1 hR ∈ C.K4 hR :=
  have h := C.real4_r1 hR.invol hR.two_ne_zero
  (C.W4 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2
theorem t2_mem_K4 : C.t2 hR ∈ C.K4 hR := by
  have h := C.real4_u hR.invol hR.two_ne_zero
  rw [t2_eq_u]; exact (C.W4 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2
theorem t3_mem_K4 : C.t3 hR ∈ C.K4 hR :=
  have h := C.real4_r3 hR.invol hR.two_ne_zero
  (C.W4 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2

theorem t2_mem_K1 : C.t2 hR ∈ C.K1 hR := by
  have h := C.real1_u hR.invol hR.two_ne_zero
  rw [t2_eq_u]; exact (C.W1 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2
theorem t3_mem_K1 : C.t3 hR ∈ C.K1 hR :=
  have h := C.real1_r3 hR.invol hR.two_ne_zero
  (C.W1 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2
theorem t4_mem_K1 : C.t4 hR ∈ C.K1 hR := by
  have h := C.real1_r4' hR.invol hR.two_ne_zero
  rw [t4_eq_r4']; exact (C.W1 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2

theorem t1_mem_K3 : C.t1 hR ∈ C.K3 hR :=
  have h := C.real3_r1 hR.invol hR.two_ne_zero
  (C.W3 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2
theorem t2_mem_K3 : C.t2 hR ∈ C.K3 hR := by
  have h := C.real3_n3 hR.invol hR.two_ne_zero
  rw [t2_eq_n3]; exact (C.W3 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2
theorem t4_mem_K3 : C.t4 hR ∈ C.K3 hR :=
  have h := C.real3_r4 hR.invol hR.two_ne_zero
  (C.W3 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2

theorem t1_mem_K2 : C.t1 hR ∈ C.K2 hR :=
  have h := C.real2_r1 hR.invol hR.two_ne_zero
  (C.W2 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2
theorem t3_mem_K2 : C.t3 hR ∈ C.K2 hR :=
  have h := C.real2_r3 hR.invol hR.two_ne_zero
  (C.W2 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2
theorem t4_mem_K2 : C.t4 hR ∈ C.K2 hR :=
  have h := C.real2_r4 hR.invol hR.two_ne_zero
  (C.W2 hR).refl_mem_range hR _ _ h.1 h.2.1 h.2.2

/-! ### Pairs in `PGL₂(F)` with their `τ` (inputs of Lemma B) -/

theorem K4_pair13 : ∃ g : PGL(2, F), (C.W4 hR).psiP hR g = C.t1 hR * C.t3 hR ∧
    ι (tauPGL g) = 4 := by
  have hσ := hR.invol
  have h2 := hR.two_ne_zero
  obtain ⟨g, hg, hτ⟩ := (C.W4 hR).exists_pair hR C.r1 C.r3 (C.aniso_r1 hR) (C.aniso_r3 hR)
    (C.real4_r1 hσ h2) (C.real4_r3 hσ h2)
  refine ⟨g, hg, ?_⟩
  rw [hτ, C.herm_r1_r3 hσ h2, C.herm_r1_r1 hσ h2, C.herm_r3_r3 hσ h2]
  ring

theorem K4_pair23 : ∃ g : PGL(2, F), (C.W4 hR).psiP hR g = C.t2 hR * C.t3 hR ∧
    ι (tauPGL g) = 4 * C.V := by
  have hσ := hR.invol
  have h2 := hR.two_ne_zero
  obtain ⟨g, hg, hτ⟩ := (C.W4 hR).exists_pair hR C.u C.r3
    (herm_smul_self_ne (C.aniso_r2 hR) (inv_ne_zero C.σβ_ne_zero)) (C.aniso_r3 hR)
    (C.real4_u hσ h2) (C.real4_r3 hσ h2)
  refine ⟨g, by rw [hg, t2_eq_u]; rfl, ?_⟩
  rw [hτ]
  have hV := C.V_ne_zero
  have e1 : herm σ C.u C.r3 = 1 := by gram
  have e2 : herm σ C.u C.u = C.V⁻¹ := by
    rw [C.V_eq, inv_inv]; gram
  rw [e1, e2, C.herm_r3_r3 hσ h2]
  field_simp

theorem K1_pair42 : ∃ g : PGL(2, F), (C.W1 hR).psiP hR g = C.t4 hR * C.t2 hR ∧
    ι (tauPGL g) = 4 := by
  have hσ := hR.invol
  have h2 := hR.two_ne_zero
  obtain ⟨g, hg, hτ⟩ := (C.W1 hR).exists_pair hR C.r4' C.u
    (herm_smul_self_ne (C.aniso_r4 hR) (C.β_div_ε_ne hR))
    (herm_smul_self_ne (C.aniso_r2 hR) (inv_ne_zero C.σβ_ne_zero))
    (C.real1_r4' hσ h2) (C.real1_u hσ h2)
  refine ⟨g, by rw [hg, t2_eq_u, t4_eq_r4'], ?_⟩
  rw [hτ]
  have e1 : herm σ C.r4' C.u = 1 := by unfold r4'; gram
  have e2 : herm σ C.u C.u = C.V⁻¹ := by
    rw [C.V_eq, inv_inv]; gram
  have e3 : herm σ C.r4' C.r4' = C.V := by unfold r4'; gram
  have hV := C.V_ne_zero
  rw [e1, e2, e3]
  field_simp

theorem K1_pair23 : ∃ g : PGL(2, F), (C.W1 hR).psiP hR g = C.t2 hR * C.t3 hR ∧
    ι (tauPGL g) = 4 * C.V := by
  have hσ := hR.invol
  have h2 := hR.two_ne_zero
  obtain ⟨g, hg, hτ⟩ := (C.W1 hR).exists_pair hR C.u C.r3
    (herm_smul_self_ne (C.aniso_r2 hR) (inv_ne_zero C.σβ_ne_zero)) (C.aniso_r3 hR)
    (C.real1_u hσ h2) (C.real1_r3 hσ h2)
  refine ⟨g, by rw [hg, t2_eq_u]; rfl, ?_⟩
  rw [hτ]
  have hV := C.V_ne_zero
  have e1 : herm σ C.u C.r3 = 1 := by gram
  have e2 : herm σ C.u C.u = C.V⁻¹ := by
    rw [C.V_eq, inv_inv]; gram
  rw [e1, e2, C.herm_r3_r3 hσ h2]
  field_simp

end Config

end CDCompact.U3FourInv
