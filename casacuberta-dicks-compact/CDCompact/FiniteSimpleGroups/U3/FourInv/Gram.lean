/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.FourInv.Params

/-!
# The Gram table and the four Witt frames

Hermitian form in Axiom's convention: `herm σ x y = Σ σ(xᵢ) yᵢ` (semilinear in the first
argument).

Vectors (`C : Config σ`, `ε = 1 - 1/σβ`): `r₁ = e₁`, `r₂ = e₂`, `r₃ = (1, β, βφ)`,
`r₄ = (1, ε, φ)`.

* `herm_r*_r*`: the Gram table (Lemma 1.2): `r₁ ⊥ r₂`, `r₃ ⊥ r₄`, `⟨r₁,r₃⟩`, `⟨r₂,r₄⟩`
  degenerate (`herm(r₁,r₃) = 1 = h₁₁h₃₃`, `N(herm(r₂,r₄)) = h₂₂h₄₄`), `herm(r₄,r₄) = N(ε)`.
* Frames (`WFrame σ`):
  - `frame4` (`K₄`, triple `{1,2,3}`): `y = u + (s-1) r₃`, `n = (ν-1) r₁ - ν u + r₃`,
    `z = (u - (s+1) r₃)/(-2s²)` with `u = r₂/σβ` (Lemma 4.1); `N = ν(ν-1)`;
  - `frame1` (`K₁`, triple `{2,3,4}`): the same `y, z` and
    `n' = (β/ε) r₄ + (ν/(1-ν)) (r₃ - u)` (Lemma 4.1(4)); `N = ν²/(ν-1)`;
    `n' = κ n` with `κ = 1/ε + ν/(1-ν)` (`n'_eq`), `σκ ≠ κ` (`sig_kappa_ne`);
  - `frame3` (`K₃`, triple `{1,2,4}`): `(1,0,φ)`, `ε r₂`, `(1,0,-φ)/2`; `N = N(ε)`;
  - `frame2` (`K₂`, triple `{1,3,4}`): `r₁ - r₃`, `r₃`, `r₄ - (N(ε)/2)(r₁ - r₃)`; `N = 1`.
* `real_*`: for each frame and each `j ≠ l`, the frame coordinates of (a multiple of) `r_j`
  are fixed by `σ` — the input of `WFrame.refl_mem_range`.

All identities are checked by `gram`: expand in coordinates, substitute `σβ = ν/β`,
`σφ = -1/φ`, `ν = 1/(1-s²)`, `field_simp`, `ring`.
-/

open Matrix CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.U3FourInv

namespace Config

variable {K : Type*} [Field K] {σ : K ≃+* K} (C : Config σ)

/-- `ε = 1 - 1/σβ`. -/
def ε : K := 1 - (σ C.β)⁻¹

def r1 (_ : Config σ) : Fin 3 → K := ![1, 0, 0]
def r2 (_ : Config σ) : Fin 3 → K := ![0, 1, 0]
def r3 : Fin 3 → K := ![1, C.β, C.β * C.φ]
def r4 : Fin 3 → K := ![1, C.ε, C.φ]

/-- `u = r₂/σβ`. -/
def u : Fin 3 → K := (σ C.β)⁻¹ • C.r2
/-- The common isotropic vector `y = u + (s-1) r₃` of `W₄` and `W'`. -/
def y : Fin 3 → K := C.u + (C.S - 1) • C.r3
/-- `z = (u - (s+1) r₃)/(-2s²)`. -/
def z : Fin 3 → K := (-(2 * C.S ^ 2))⁻¹ • (C.u - (C.S + 1) • C.r3)
/-- `n = (ν-1) r₁ - ν u + r₃ = (ν, 0, βφ)`. -/
def n : Fin 3 → K := (C.V - 1) • C.r1 - C.V • C.u + C.r3
/-- `n' = (β/ε) r₄ + (ν/(1-ν)) (r₃ - u)`. -/
def n' : Fin 3 → K := (C.β / C.ε) • C.r4 + (C.V / (1 - C.V)) • (C.r3 - C.u)
/-- `κ = 1/ε + ν/(1-ν)`, `n' = κ n`. -/
def κ : K := 1 / C.ε + C.V / (1 - C.V)

def y3 : Fin 3 → K := ![1, 0, C.φ]
def n3 : Fin 3 → K := C.ε • C.r2
def z3 : Fin 3 → K := (2 : K)⁻¹ • ![1, 0, -C.φ]

def y2 : Fin 3 → K := C.r1 - C.r3
def z2 : Fin 3 → K := C.r4 - (σ C.ε * C.ε / 2) • C.y2

/-! ### Basic facts -/

theorem V_eq : C.V = (1 - C.S ^ 2)⁻¹ := eq_inv_of_mul_eq_one_left C.hVS

theorem one_sub_ne : 1 - C.S ^ 2 ≠ 0 := fun h => C.hS2 (sub_eq_zero.mp h).symm

theorem V_ne_zero : C.V ≠ 0 := by rw [V_eq]; exact inv_ne_zero C.one_sub_ne

theorem V_sub_one_ne : C.V - 1 ≠ 0 := by
  intro h
  have h1 := C.hVS
  rw [sub_eq_zero.mp h, one_mul] at h1
  apply C.hS0
  have : C.S ^ 2 = 0 := by linear_combination -h1
  exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp this

theorem β_ne_zero : C.β ≠ 0 := by
  intro h; apply C.V_ne_zero; rw [← C.hβ, h, mul_zero]

theorem σβ_ne_zero : σ C.β ≠ 0 := (map_ne_zero σ).mpr C.β_ne_zero

theorem φ_ne_zero : C.φ ≠ 0 := by
  intro h
  have := C.hφ
  rw [h, mul_zero] at this
  exact one_ne_zero (neg_eq_zero.mp this.symm)

theorem σβ_eq : σ C.β = C.V / C.β := by
  rw [eq_div_iff C.β_ne_zero]; exact C.hβ

theorem σφ_eq : σ C.φ = -1 / C.φ := by
  rw [eq_div_iff C.φ_ne_zero]; exact C.hφ

variable (hσ : ∀ c, σ (σ c) = c)
include hσ

theorem σε_eq : σ C.ε = 1 - C.β⁻¹ := by
  rw [ε, map_sub, map_one, map_inv₀, hσ]

theorem ε_ne_zero : C.ε ≠ 0 := by
  intro h
  rw [ε, sub_eq_zero, eq_comm, inv_eq_one] at h
  apply C.hβr
  rw [h]
  have := congrArg σ h
  rw [hσ, map_one] at this
  exact this.symm

theorem σε_ne : σ C.ε ≠ C.ε := by
  rw [C.σε_eq hσ, ε, Ne, sub_right_inj, _root_.inv_inj]
  exact fun h => C.hβr h.symm

theorem σε_ne_zero : σ C.ε ≠ 0 := (map_ne_zero σ).mpr (C.ε_ne_zero hσ)

/-- `ε = 1 - β(1-s²)` (substituted form). -/
theorem ε_eq : C.ε = 1 - C.β * (1 - C.S ^ 2) := by
  rw [ε, C.σβ_eq, inv_div, V_eq, div_inv_eq_mul]

theorem ε_ne_zero' : 1 - C.β * (1 - C.S ^ 2) ≠ 0 := by
  rw [← C.ε_eq hσ]; exact C.ε_ne_zero hσ

theorem β_sub_one_ne : C.β - 1 ≠ 0 := by
  intro h
  apply C.hβr
  rw [sub_eq_zero.mp h, map_one]

theorem one_sub_ε : 1 - C.ε = (σ C.β)⁻¹ := by rw [ε]; ring

theorem one_sub_ε_ne : 1 - C.ε ≠ 0 := by
  rw [C.one_sub_ε hσ]; exact inv_ne_zero C.σβ_ne_zero

/-- `β = (1 - ε)/(1 - s²)`: the substitution used by `gram` (atoms `s, ε, φ`). -/
theorem β_eq' : C.β = (1 - C.ε) / (1 - C.S ^ 2) := by
  rw [eq_div_iff C.one_sub_ne, C.ε_eq hσ]; ring

/-- `σε = 1 - (1 - s²)/(1 - ε)`. -/
theorem σε_eq' : σ C.ε = (C.S ^ 2 - C.ε) / (1 - C.ε) := by
  have h1 := C.one_sub_ε_ne hσ
  rw [C.σε_eq hσ, C.β_eq' hσ, inv_div]
  field_simp
  ring

theorem one_sub_σε_eq : 1 - (C.S ^ 2 - C.ε) / (1 - C.ε) = (1 - C.S ^ 2) / (1 - C.ε) := by
  have h1 := C.one_sub_ε_ne hσ
  field_simp
  ring

theorem S2_sub_ε_ne : C.S ^ 2 - C.ε ≠ 0 := by
  intro h
  apply C.σε_ne_zero hσ
  rw [C.σε_eq' hσ, h, zero_div]

omit hσ in
theorem one_sub_inv_eq : 1 - (1 - C.S ^ 2)⁻¹ = -C.S ^ 2 / (1 - C.S ^ 2) := by
  have := C.one_sub_ne
  field_simp
  ring

omit hσ in
theorem inv_sub_one_eq : (1 - C.S ^ 2)⁻¹ - 1 = C.S ^ 2 / (1 - C.S ^ 2) := by
  have := C.one_sub_ne
  field_simp
  ring

end Config

/-- The `gram` tactic: expand `herm` in coordinates, substitute `σβ = ν/β`, `σφ = -1/φ`,
`ν = 1/(1-s²)`, clear denominators, `ring`. -/
syntax "gram" : tactic

set_option hygiene false in
macro_rules
  | `(tactic| gram) => `(tactic| (
      have _hp := C.φ_ne_zero
      have _hs := C.hS0
      have _h1 := C.one_sub_ne
      have _he := C.ε_ne_zero hσ
      have _he1 := C.one_sub_ε_ne hσ
      have _he2 := C.S2_sub_ε_ne hσ
      have _he3 : C.ε - C.S ^ 2 ≠ 0 := fun h => _he2 (by linear_combination -h)
      have _he4 : -C.ε + C.S ^ 2 ≠ 0 := fun h => _he2 (by linear_combination h)
      have _h2 := h2
      simp [herm_def, Fin.sum_univ_three, Config.r1, Config.r2, Config.r3, Config.r4, Config.u,
        Config.y, Config.z, Config.n, Config.n', Config.y3, Config.n3, Config.z3, Config.y2,
        Config.z2, Config.κ, C.β_eq' hσ, C.σε_eq' hσ, C.σφ_eq, C.V_eq, C.hS, hσ,
        C.one_sub_inv_eq, C.inv_sub_one_eq, C.one_sub_σε_eq hσ,
        map_ofNat] <;>
      field_simp <;>
      ring))

namespace Config

variable {K : Type*} [Field K] {σ : K ≃+* K} (C : Config σ) (hσ : ∀ c, σ (σ c) = c)
  (h2 : (2 : K) ≠ 0)
include hσ h2

/-! ### The Gram table (Lemma 1.2, Axiom convention) -/

theorem herm_r1_r1 : herm σ C.r1 C.r1 = 1 := by gram
theorem herm_r1_r2 : herm σ C.r1 C.r2 = 0 := by gram
theorem herm_r1_r3 : herm σ C.r1 C.r3 = 1 := by gram
theorem herm_r1_r4 : herm σ C.r1 C.r4 = 1 := by gram
theorem herm_r2_r2 : herm σ C.r2 C.r2 = 1 := by gram
theorem herm_r2_r3 : herm σ C.r2 C.r3 = C.β := by gram
theorem herm_r2_r4 : herm σ C.r2 C.r4 = C.ε := by simp [herm_def, Fin.sum_univ_three, r2, r4]
theorem herm_r3_r3 : herm σ C.r3 C.r3 = 1 := by gram
theorem herm_r3_r4 : herm σ C.r3 C.r4 = 0 := by gram
theorem herm_r4_r4 : herm σ C.r4 C.r4 = σ C.ε * C.ε := by
  simp [herm_def, Fin.sum_univ_three, r4, C.σφ_eq]
  field_simp [C.φ_ne_zero]
  ring

/-- `κ₂₃ = N(herm(r₂,r₃))/(h₂₂h₃₃) = ν`. -/
theorem kappa23 : σ (herm σ C.r2 C.r3) * herm σ C.r2 C.r3 = C.V := by
  rw [C.herm_r2_r3 hσ h2]; exact C.hβ

/-! ### Frame 4 (`K₄`) -/

theorem hyy : herm σ C.y C.y = 0 := by gram
theorem hzz : herm σ C.z C.z = 0 := by gram
theorem hyz : herm σ C.y C.z = 1 := by gram
theorem hyn : herm σ C.y C.n = 0 := by gram
theorem hzn : herm σ C.z C.n = 0 := by gram
theorem hnn : herm σ C.n C.n = C.V * (C.V - 1) := by gram

theorem n_eq : C.n = ![C.V, 0, C.β * C.φ] := by
  ext i; fin_cases i <;> gram

/-- The Witt frame of `K₄` (`W₄ = ⟨r₁, r₂/σβ, r₃⟩_{F₀}`). -/
def frame4 : WFrame σ where
  y := C.y
  n := C.n
  z := C.z
  N := herm σ C.n C.n
  hN := herm_self_fixed σ hσ _
  hN0 := by rw [C.hnn hσ h2]; exact mul_ne_zero C.V_ne_zero C.V_sub_one_ne
  hyy := C.hyy hσ h2
  hzz := C.hzz hσ h2
  hyz := C.hyz hσ h2
  hyn := C.hyn hσ h2
  hzn := C.hzn hσ h2
  hnn := rfl


/-! ### Frame 1 (`K₁`): `(y, n', z)` -/

theorem hyn' : herm σ C.y C.n' = 0 := by gram
theorem hzn' : herm σ C.z C.n' = 0 := by gram
theorem hn'n' : herm σ C.n' C.n' = C.V ^ 2 / (C.V - 1) := by gram

/-- `n' = κ n`. -/
theorem n'_eq : C.n' = C.κ • C.n := by
  ext i; fin_cases i <;> gram

/-- `κ ∉ F₀`. -/
theorem sig_kappa_ne : σ C.κ ≠ C.κ := by
  intro h
  apply C.σε_ne hσ
  have he := C.ε_ne_zero hσ
  have hse := C.σε_ne_zero hσ
  simp only [κ, map_add, map_div₀, map_one, map_sub, C.hV] at h
  have h' : 1 / σ C.ε = 1 / C.ε := add_right_cancel h
  rw [one_div, one_div, _root_.inv_inj] at h'
  exact h'

/-- The Witt frame of `K₁` (`W' = β W₁`). -/
def frame1 : WFrame σ where
  y := C.y
  n := C.n'
  z := C.z
  N := herm σ C.n' C.n'
  hN := herm_self_fixed σ hσ _
  hN0 := by
    rw [C.hn'n' hσ h2]
    exact div_ne_zero (pow_ne_zero _ C.V_ne_zero) C.V_sub_one_ne
  hyy := C.hyy hσ h2
  hzz := C.hzz hσ h2
  hyz := C.hyz hσ h2
  hyn := C.hyn' hσ h2
  hzn := C.hzn' hσ h2
  hnn := rfl

/-! ### Frame 3 (`K₃`): `((1,0,φ), ε r₂, (1,0,-φ)/2)` -/

theorem hy3y3 : herm σ C.y3 C.y3 = 0 := by gram
theorem hz3z3 : herm σ C.z3 C.z3 = 0 := by gram
theorem hy3z3 : herm σ C.y3 C.z3 = 1 := by gram
theorem hy3n3 : herm σ C.y3 C.n3 = 0 := by gram
theorem hz3n3 : herm σ C.z3 C.n3 = 0 := by gram

/-- The Witt frame of `K₃`. -/
def frame3 : WFrame σ where
  y := C.y3
  n := C.n3
  z := C.z3
  N := herm σ C.n3 C.n3
  hN := herm_self_fixed σ hσ _
  hN0 := by
    rw [n3, herm_smul_left, herm_smul_right, C.herm_r2_r2 hσ h2, mul_one]
    exact mul_ne_zero (C.σε_ne_zero hσ) (C.ε_ne_zero hσ)
  hyy := C.hy3y3 hσ h2
  hzz := C.hz3z3 hσ h2
  hyz := C.hy3z3 hσ h2
  hyn := C.hy3n3 hσ h2
  hzn := C.hz3n3 hσ h2
  hnn := rfl

/-! ### Frame 2 (`K₂`): `(r₁ - r₃, r₃, r₄ - (N(ε)/2)(r₁ - r₃))` -/

theorem hy2y2 : herm σ C.y2 C.y2 = 0 := by gram
theorem hz2z2 : herm σ C.z2 C.z2 = 0 := by gram
theorem hy2z2 : herm σ C.y2 C.z2 = 1 := by gram
theorem hy2r3 : herm σ C.y2 C.r3 = 0 := by gram
theorem hz2r3 : herm σ C.z2 C.r3 = 0 := by gram

/-- The Witt frame of `K₂`. -/
def frame2 : WFrame σ where
  y := C.y2
  n := C.r3
  z := C.z2
  N := herm σ C.r3 C.r3
  hN := herm_self_fixed σ hσ _
  hN0 := by rw [C.herm_r3_r3 hσ h2]; exact one_ne_zero
  hyy := C.hy2y2 hσ h2
  hzz := C.hz2z2 hσ h2
  hyz := C.hy2z2 hσ h2
  hyn := C.hy2r3 hσ h2
  hzn := C.hz2r3 hσ h2
  hnn := rfl

/-! ### Frame coordinates fixed by `σ` -/

omit hσ h2 in
variable (σ) in
/-- The three frame coordinates `herm(y,v), herm(n,v), herm(z,v)` are fixed by `σ`. -/
def FrameReal (y n z v : Fin 3 → K) : Prop :=
  σ (herm σ y v) = herm σ y v ∧ σ (herm σ n v) = herm σ n v ∧ σ (herm σ z v) = herm σ z v

/-- The vector `(β/ε) r₄ ∈ W'`. -/
def r4' : Fin 3 → K := (C.β / C.ε) • C.r4

set_option hygiene false in
macro "frame_real" : tactic => `(tactic| (refine ⟨?_, ?_, ?_⟩ <;>
  (rw [← herm_conj σ hσ]) <;> gram))

-- `K₄ ∋ t₁, t₂, t₃`
theorem real4_r1 : FrameReal σ C.y C.n C.z C.r1 := by frame_real
theorem real4_u : FrameReal σ C.y C.n C.z C.u := by frame_real
theorem real4_r3 : FrameReal σ C.y C.n C.z C.r3 := by frame_real
-- `K₁ ∋ t₂, t₃, t₄`
theorem real1_u : FrameReal σ C.y C.n' C.z C.u := by frame_real
theorem real1_r3 : FrameReal σ C.y C.n' C.z C.r3 := by frame_real
theorem real1_r4' : FrameReal σ C.y C.n' C.z C.r4' := by unfold r4'; frame_real
-- `K₃ ∋ t₁, t₂, t₄`
theorem real3_r1 : FrameReal σ C.y3 C.n3 C.z3 C.r1 := by frame_real
theorem real3_n3 : FrameReal σ C.y3 C.n3 C.z3 C.n3 := by frame_real
theorem real3_r4 : FrameReal σ C.y3 C.n3 C.z3 C.r4 := by frame_real
-- `K₂ ∋ t₁, t₃, t₄`
theorem real2_r1 : FrameReal σ C.y2 C.r3 C.z2 C.r1 := by frame_real
theorem real2_r3 : FrameReal σ C.y2 C.r3 C.z2 C.r3 := by frame_real
theorem real2_r4 : FrameReal σ C.y2 C.r3 C.z2 C.r4 := by frame_real

end Config

end CDCompact.U3FourInv
