/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.FourInv.Adjoint

/-!
# Adjoint embeddings `PGL₂(F₀) ↪ SU₃` from a Witt frame

Setting (`RealStr σ ι`): `σ` an involution of the field `K`, `ι : F → K` a ring map onto the
fixed field of `σ`, and `2 ≠ 0`. A *Witt frame* (`WFrame σ`) is `(y, n, z)` in `K³` with
`y, z` isotropic, `herm(y,z) = 1`, `n ⊥ y, z` and `herm(n,n) = N` fixed by `σ`, `N ≠ 0`.
Identify `sl₂(F)` with the `F`-span of the frame by `E ↦ y`, `H ↦ n`, `F ↦ (N/2) z`
(`WFrame.mat`; then `herm` restricts to `(N/2) tr(XY)`), and let
`ψ(A) = mat · ad(A) · mat⁻¹`.

* `WFrame.psi : GL₂(F) →* SUid σ 3` (`mem_psiGL`: unitary of determinant one);
* `WFrame.psiP : PGL₂(F) →* SUid σ 3`, **injective** (`psiP_injective`), and its range meets
  the scalars only in `1` (`psiP_eq_one_of_scalar`);
* `psi_smul_mat`: `ψ(A) (mat x) = mat (ad(A) x)`; `psi_smul_y/n/z`: the action on the frame;
  `psi_unip_*`: the unipotents `[[1,b],[0,1]]`;
* **reflections**: `psi_slGL`: for `c ∈ F³` with `c₁² + c₀c₂ ≠ 0`,
  `ψ([[c₁, c₀],[c₂, -c₁]]) = t_{mat (ι c)}`; `refl_mem_range`: `t_v ∈ range ψ` for every
  anisotropic `v` whose frame coordinates `herm(y,v), herm(n,v), herm(z,v)` are fixed by `σ`
  (i.e. `v` lies in the `F`-span of the frame), and `refl_mem_range_of_smul` for `F^×`-multiples.
-/

open Matrix CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.U3FourInv

variable {K F : Type*} [Field K] [Field F]

/-- `ι` identifies `F` with the fixed field of the involution `σ` of `K`; `2 ≠ 0`. -/
structure RealStr (σ : K ≃+* K) (ι : F →+* K) : Prop where
  invol : ∀ c, σ (σ c) = c
  fix : ∀ a, σ (ι a) = ι a
  exists_eq : ∀ x, σ x = x → ∃ a, ι a = x
  two_ne_zero : (2 : K) ≠ 0

/-- A Witt frame `(y, n, z)`: `y, z` isotropic, `herm(y,z) = 1`, `n ⊥ y, z`,
`herm(n,n) = N ≠ 0` fixed by `σ`. -/
structure WFrame (σ : K ≃+* K) where
  y : Fin 3 → K
  n : Fin 3 → K
  z : Fin 3 → K
  N : K
  hN : σ N = N
  hN0 : N ≠ 0
  hyy : herm σ y y = 0
  hzz : herm σ z z = 0
  hyz : herm σ y z = 1
  hyn : herm σ y n = 0
  hzn : herm σ z n = 0
  hnn : herm σ n n = N

theorem det_ne_zero_GL (A : GL (Fin 2) F) : (A : Matrix (Fin 2) (Fin 2) F).det ≠ 0 :=
  ((Matrix.isUnit_iff_isUnit_det _).mp A.isUnit).ne_zero

namespace WFrame

variable {σ : K ≃+* K} {ι : F →+* K} (hR : RealStr σ ι) (W : WFrame σ)

/-- The frame matrix, columns `y, n, (N/2) z`. -/
def mat : Matrix (Fin 3) (Fin 3) K := Matrix.of fun i j => ![W.y, W.n, (W.N / 2) • W.z] j i

theorem mat_mulVec (x : Fin 3 → K) :
    W.mat *ᵥ x = x 0 • W.y + x 1 • W.n + x 2 • ((W.N / 2) • W.z) := by
  ext i
  simp [mat, mulVec, dotProduct, Fin.sum_univ_three]
  ring

include hR

theorem hzy : herm σ W.z W.y = 1 := by rw [herm_conj σ hR.invol W.y W.z, W.hyz, map_one]
theorem hny : herm σ W.n W.y = 0 := by rw [herm_conj σ hR.invol W.y W.n, W.hyn, map_zero]
theorem hnz : herm σ W.n W.z = 0 := by rw [herm_conj σ hR.invol W.z W.n, W.hzn, map_zero]

theorem sigma_half : σ (W.N / 2) = W.N / 2 := by
  rw [map_div₀, W.hN, map_ofNat]

theorem herm_y_mat (x : Fin 3 → K) : herm σ W.y (W.mat *ᵥ x) = W.N / 2 * x 2 := by
  rw [mat_mulVec]
  simp only [herm_add_right, herm_smul_right, W.hyy, W.hyn, W.hyz]
  ring

theorem herm_n_mat (x : Fin 3 → K) : herm σ W.n (W.mat *ᵥ x) = W.N * x 1 := by
  rw [mat_mulVec]
  simp only [herm_add_right, herm_smul_right, W.hny hR, W.hnn, W.hnz hR]
  ring

theorem herm_z_mat (x : Fin 3 → K) : herm σ W.z (W.mat *ᵥ x) = x 0 := by
  rw [mat_mulVec]
  simp only [herm_add_right, herm_smul_right, W.hzy hR, W.hzn, W.hzz]
  ring

theorem herm_mat_mat (x x' : Fin 3 → K) :
    herm σ (W.mat *ᵥ x) (W.mat *ᵥ x') =
      W.N / 2 * (σ (x 0) * x' 2 + σ (x 2) * x' 0) + W.N * (σ (x 1) * x' 1) := by
  conv_lhs => rw [W.mat_mulVec x]
  simp only [herm_add_left, herm_smul_left, W.herm_y_mat hR, W.herm_n_mat hR, W.herm_z_mat hR,
    W.sigma_half hR]
  ring

theorem det_mat_ne_zero : W.mat.det ≠ 0 := by
  intro h
  obtain ⟨v, hv0, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h
  apply hv0
  have h2 : (2 : K) ≠ 0 := hR.two_ne_zero
  have e0 := W.herm_z_mat hR v
  have e1 := W.herm_n_mat hR v
  have e2 := W.herm_y_mat hR v
  rw [hv, herm_zero_right] at e0 e1 e2
  ext i
  fin_cases i
  · exact e0.symm
  · exact (mul_eq_zero.mp e1.symm).resolve_left W.hN0
  · exact (mul_eq_zero.mp e2.symm).resolve_left (div_ne_zero W.hN0 h2)

/-- The frame matrix as an element of `GL₃(K)`. -/
def matGL : GL (Fin 3) K := GeneralLinearGroup.mkOfDetNeZero W.mat (W.det_mat_ne_zero hR)

theorem coe_matGL_inv_mul :
    ((W.matGL hR)⁻¹ : GL (Fin 3) K) * (W.mat : Matrix (Fin 3) (Fin 3) K) = 1 := by
  rw [show W.mat = ((W.matGL hR : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) from rfl,
    ← Units.val_mul, inv_mul_cancel, Units.val_one]

theorem mat_mulVec_inv (v : Fin 3 → K) :
    W.mat *ᵥ (((W.matGL hR)⁻¹ : GL (Fin 3) K) *ᵥ v) = v := by
  rw [Matrix.mulVec_mulVec, show W.mat = ((W.matGL hR : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)
    from rfl, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.one_mulVec]

/-- Every vector is `mat x` with `x = (herm(z,v), herm(n,v)/N, 2 herm(y,v)/N)`. -/
theorem eq_mat_mulVec (v : Fin 3 → K) :
    v = W.mat *ᵥ ![herm σ W.z v, herm σ W.n v / W.N, 2 * herm σ W.y v / W.N] := by
  have h2 : (2 : K) ≠ 0 := hR.two_ne_zero
  have hN0 := W.hN0
  conv_lhs => rw [← W.mat_mulVec_inv hR v]
  congr 1
  set x := (((W.matGL hR)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *ᵥ v
  have hv : v = W.mat *ᵥ x := (W.mat_mulVec_inv hR v).symm
  rw [hv, W.herm_z_mat hR, W.herm_n_mat hR, W.herm_y_mat hR]
  ext i
  fin_cases i <;> simp <;> field_simp

/-! ### The embedding -/

/-- `ψ = mat · ad(·) · mat⁻¹ : GL₂(F) →* GL₃(K)`. -/
def psiGL : GL (Fin 2) F →* GL (Fin 3) K :=
  (MulAut.conj (W.matGL hR)).toMonoidHom.comp ((GeneralLinearGroup.map ι).comp ad)

theorem coe_psiGL (A : GL (Fin 2) F) :
    ((W.psiGL hR A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) =
      W.mat * (adMat (A : Matrix (Fin 2) (Fin 2) F)).map ι *
        (((W.matGL hR)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) := rfl

theorem psiGL_mulVec_mat (A : GL (Fin 2) F) (x : Fin 3 → K) :
    ((W.psiGL hR A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *ᵥ (W.mat *ᵥ x) =
      W.mat *ᵥ ((adMat (A : Matrix (Fin 2) (Fin 2) F)).map ι *ᵥ x) := by
  have h1 : (((W.matGL hR)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *ᵥ (W.mat *ᵥ x) = x := by
    rw [Matrix.mulVec_mulVec, coe_matGL_inv_mul, Matrix.one_mulVec]
  rw [coe_psiGL, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, h1]


theorem mem_psiGL (A : GL (Fin 2) F) : W.psiGL hR A ∈ SUid σ 3 := by
  rw [mem_SUid_iff σ]
  have hA := det_ne_zero_GL A
  have h2 : (2 : K) ≠ 0 := hR.two_ne_zero
  refine ⟨?_, fun x x' => ?_⟩
  · have hD : ((adMat (A : Matrix (Fin 2) (Fin 2) F)).map ι).det = 1 := by
      rw [← RingHom.mapMatrix_apply, ← RingHom.map_det, det_adMat hA, map_one]
    rw [coe_psiGL, det_mul, det_mul, hD, mul_one,
      ← det_mul, show W.mat = ((W.matGL hR : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) from rfl,
      ← Units.val_mul, mul_inv_cancel, Units.val_one, det_one]
  · rw [← W.mat_mulVec_inv hR x, ← W.mat_mulVec_inv hR x', psiGL_mulVec_mat, psiGL_mulVec_mat,
      W.herm_mat_mat hR, W.herm_mat_mat hR]
    set u := (((W.matGL hR)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *ᵥ x
    set u' := (((W.matGL hR)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *ᵥ x'
    have hd : ι ((A : Matrix (Fin 2) (Fin 2) F) 0 0) * ι ((A : Matrix (Fin 2) (Fin 2) F) 1 1) -
        ι ((A : Matrix (Fin 2) (Fin 2) F) 0 1) * ι ((A : Matrix (Fin 2) (Fin 2) F) 1 0) ≠ 0 := by
      rw [← map_mul, ← map_mul, ← map_sub, ← Matrix.det_fin_two]
      exact (map_ne_zero ι).mpr hA
    simp [mulVec, dotProduct, Fin.sum_univ_three, adMat, adPoly, Matrix.det_fin_two, hR.fix,
      map_ofNat]
    field_simp
    ring
/-- **The adjoint embedding** `ψ : GL₂(F) →* SUid σ 3` of the frame. -/
def psi : GL (Fin 2) F →* SUid σ 3 := (W.psiGL hR).codRestrict (SUid σ 3) (W.mem_psiGL hR)

theorem coe_psi (A : GL (Fin 2) F) :
    ((W.psi hR A : SUid σ 3) : GL (Fin 3) K) = W.psiGL hR A := rfl

theorem psi_smul_mat (A : GL (Fin 2) F) (x : Fin 3 → K) :
    W.psi hR A • (W.mat *ᵥ x) = W.mat *ᵥ ((adMat (A : Matrix (Fin 2) (Fin 2) F)).map ι *ᵥ x) :=
  W.psiGL_mulVec_mat hR A x


/-! ### The action on the frame vectors -/

theorem y_eq : W.y = W.mat *ᵥ ![1, 0, 0] := by rw [mat_mulVec]; simp

theorem n_eq : W.n = W.mat *ᵥ ![0, 1, 0] := by rw [mat_mulVec]; simp

theorem z_eq : W.z = W.mat *ᵥ ![0, 0, 2 / W.N] := by
  have h2 : (2 : K) ≠ 0 := hR.two_ne_zero
  have hN0 := W.hN0
  rw [mat_mulVec]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons, zero_smul, zero_add, smul_smul]
  rw [show 2 / W.N * (W.N / 2) = 1 by field_simp, one_smul]

theorem psi_smul_y (A : GL (Fin 2) F) :
    W.psi hR A • W.y = ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 0 0) • W.y +
      ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 1 0) • W.n +
        ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 2 0) • ((W.N / 2) • W.z) := by
  conv_lhs => rw [W.y_eq hR]
  rw [psi_smul_mat, mat_mulVec]
  simp [mulVec, dotProduct, Fin.sum_univ_three]

theorem psi_smul_n (A : GL (Fin 2) F) :
    W.psi hR A • W.n = ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 0 1) • W.y +
      ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 1 1) • W.n +
        ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 2 1) • ((W.N / 2) • W.z) := by
  conv_lhs => rw [W.n_eq hR]
  rw [psi_smul_mat, mat_mulVec]
  simp [mulVec, dotProduct, Fin.sum_univ_three]

theorem psi_smul_z (A : GL (Fin 2) F) :
    W.psi hR A • W.z = (2 / W.N * ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 0 2)) • W.y +
      (2 / W.N * ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 1 2)) • W.n +
        ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 2 2) • W.z := by
  have h2 : (2 : K) ≠ 0 := hR.two_ne_zero
  have hN0 := W.hN0
  conv_lhs => rw [W.z_eq hR]
  rw [psi_smul_mat, mat_mulVec]
  ext i
  simp [mulVec, dotProduct, Fin.sum_univ_three]
  field_simp

/-- `ψ(unip b)` fixes `y`. -/
theorem psi_unip_y (b : F) : W.psi hR (unip b) • W.y = W.y := by
  rw [psi_smul_y, adMat_unip]
  simp

/-- `ψ(unip b) n = n - 2b y`. -/
theorem psi_unip_n (b : F) : W.psi hR (unip b) • W.n = W.n - (2 * ι b) • W.y := by
  rw [psi_smul_n, adMat_unip]
  simp [map_ofNat]
  module

/-- `ψ(unip b) z = z + (2b/N) n - (2b²/N) y`. -/
theorem psi_unip_z (b : F) :
    W.psi hR (unip b) • W.z = W.z + (2 * ι b / W.N) • W.n - (2 * ι b ^ 2 / W.N) • W.y := by
  rw [psi_smul_z, adMat_unip]
  simp
  module

/-- `ψ(lunip c) y = y - c n - (c² N/2) z`. -/
theorem psi_lunip_y (c : F) :
    W.psi hR (lunip c) • W.y = W.y - ι c • W.n - (ι c ^ 2 * W.N / 2) • W.z := by
  rw [psi_smul_y, adMat_lunip]
  simp [smul_smul]
  module

/-! ### Passing to `PGL₂` -/

theorem mat_eq_coe : W.mat = ((W.matGL hR : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) := rfl

theorem psi_scalar (u : Fˣ) : W.psi hR (GeneralLinearGroup.scalar (Fin 2) u) = 1 := by
  apply Subtype.ext
  apply Units.ext
  rw [coe_psi, coe_psiGL, GeneralLinearGroup.coe_scalar, adMat_scalar u.ne_zero,
    Matrix.map_one _ (map_zero ι) (map_one ι), Matrix.mul_one, W.mat_eq_coe hR,
    ← Units.val_mul, mul_inv_cancel]
  rfl

/-- **The adjoint embedding** `ψ̄ : PGL₂(F) →* SUid σ 3`. -/
def psiP : PGL(2, F) →* SUid σ 3 :=
  ProjGenLinGroup.lift (W.psi hR) (MonoidHom.ext fun u => W.psi_scalar hR u)

theorem psiP_mk (A : GL (Fin 2) F) : W.psiP hR (ProjGenLinGroup.mk A) = W.psi hR A := rfl

theorem range_psiP : (W.psiP hR).range = (W.psi hR).range := by
  ext g
  constructor
  · rintro ⟨x, rfl⟩
    induction x using Matrix.ProjGenLinGroup.induction_on with
    | mk A => exact ⟨A, rfl⟩
  · rintro ⟨A, rfl⟩
    exact ⟨ProjGenLinGroup.mk A, rfl⟩

theorem map_adMat_eq (A : GL (Fin 2) F) :
    (adMat (A : Matrix (Fin 2) (Fin 2) F)).map ι =
      (((W.matGL hR)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *
        ((W.psiGL hR A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) * W.mat := by
  rw [coe_psiGL]
  simp only [Matrix.mul_assoc]
  rw [coe_matGL_inv_mul, Matrix.mul_one, ← Matrix.mul_assoc, coe_matGL_inv_mul, Matrix.one_mul]

theorem map_one_eq : (1 : Matrix (Fin 3) (Fin 3) F).map ι = 1 :=
  Matrix.map_one _ (map_zero ι) (map_one ι)

/-- `ψ̄` is injective: `ψ(A) = 1` forces `A` scalar. -/
theorem psiP_injective : Function.Injective (W.psiP hR) := by
  rw [injective_iff_map_eq_one]
  intro g hg
  induction g using Matrix.ProjGenLinGroup.induction_on with
  | mk A =>
  rw [psiP_mk] at hg
  have hm : ((W.psiGL hR A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = 1 := by
    have := congrArg (fun g : SUid σ 3 => ((g : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)) hg
    exact this
  have hD : (adMat (A : Matrix (Fin 2) (Fin 2) F)).map ι = (1 : Matrix (Fin 3) (Fin 3) F).map ι := by
    rw [W.map_adMat_eq hR, hm, Matrix.mul_one, coe_matGL_inv_mul, map_one_eq hR]
  have hA1 := Matrix.map_injective ι.injective hD
  obtain ⟨h01, h10, h00⟩ := eq_scalar_of_adMat_eq_one (det_ne_zero_GL A) hA1
  have ha : (A : Matrix (Fin 2) (Fin 2) F) 0 0 ≠ 0 := by
    intro h0
    apply det_ne_zero_GL A
    rw [Matrix.det_fin_two, h0, h01]
    ring
  rw [ProjGenLinGroup.mk_eq_one, GeneralLinearGroup.center_eq_range_scalar]
  refine ⟨Units.mk0 _ ha, ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [h01, h10, h00]

/-- The range of `ψ̄` meets the scalar matrices only in `1`. -/
theorem psiP_eq_one_of_scalar (g : PGL(2, F)) (c : Kˣ)
    (h : ((W.psiP hR g : SUid σ 3) : GL (Fin 3) K) = GeneralLinearGroup.scalar (Fin 3) c) :
    W.psiP hR g = 1 := by
  induction g using Matrix.ProjGenLinGroup.induction_on with
  | mk A =>
  rw [psiP_mk] at h ⊢
  have hm : ((W.psiGL hR A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = (c : K) • 1 := by
    rw [← coe_psi, h, GeneralLinearGroup.coe_scalar, Matrix.smul_one_eq_diagonal]
    rfl
  have hD : (adMat (A : Matrix (Fin 2) (Fin 2) F)).map ι = (c : K) • 1 := by
    rw [W.map_adMat_eq hR, hm, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul,
      coe_matGL_inv_mul]
  have hc : (c : K) = ι (adMat (A : Matrix (Fin 2) (Fin 2) F) 1 1) := by
    have := congrFun (congrFun hD 1) 1
    simp at this
    exact this.symm
  have hF : adMat (A : Matrix (Fin 2) (Fin 2) F) =
      adMat (A : Matrix (Fin 2) (Fin 2) F) 1 1 • (1 : Matrix (Fin 3) (Fin 3) F) := by
    apply Matrix.map_injective ι.injective
    dsimp only
    rw [hD, hc]
    ext i j
    by_cases hij : i = j <;> simp [hij]
  have h1 := eq_one_of_adMat_eq_smul (det_ne_zero_GL A) hF
  apply Subtype.ext
  apply Units.ext
  rw [coe_psi, coe_psiGL, h1, map_one_eq hR, Matrix.mul_one, W.mat_eq_coe hR,
    ← Units.val_mul, mul_inv_cancel]
  rfl

/-- `PGL₂(F) ≃* range ψ`. -/
def rangeEquiv : PGL(2, F) ≃* (W.psi hR).range :=
  (MonoidHom.ofInjective (W.psiP_injective hR)).trans (MulEquiv.subgroupCongr (W.range_psiP hR))

/-! ### Reflections in the range -/

theorem herm_vec (c : Fin 3 → F) :
    herm σ (W.mat *ᵥ fun i => ι (c i)) (W.mat *ᵥ fun i => ι (c i)) =
      W.N * ι (c 1 ^ 2 + c 0 * c 2) := by
  have h2 : (2 : K) ≠ 0 := hR.two_ne_zero
  rw [W.herm_mat_mat hR]
  simp [hR.fix]
  field_simp
  ring

theorem herm_vec_ne_zero (c : Fin 3 → F) (hc : c 1 ^ 2 + c 0 * c 2 ≠ 0) :
    herm σ (W.mat *ᵥ fun i => ι (c i)) (W.mat *ᵥ fun i => ι (c i)) ≠ 0 := by
  rw [W.herm_vec hR]
  exact mul_ne_zero W.hN0 ((map_ne_zero ι).mpr hc)

/-- **`ψ` of a trace-zero matrix is a reflection**: `ψ([[c₁, c₀],[c₂, -c₁]]) = t_{mat(ι c)}`. -/
theorem psi_slGL (c : Fin 3 → F) (hc : c 1 ^ 2 + c 0 * c 2 ≠ 0) :
    W.psi hR (slGL c hc) = refl hR.invol _ (W.herm_vec_ne_zero hR c hc) := by
  have h2 : (2 : K) ≠ 0 := hR.two_ne_zero
  have hN0 := W.hN0
  have hd : ι (c 1) ^ 2 + ι (c 0) * ι (c 2) ≠ 0 := by
    rw [← map_pow, ← map_mul, ← map_add]; exact (map_ne_zero ι).mpr hc
  have hd' : -ι (c 1) ^ 2 - ι (c 0) * ι (c 2) ≠ 0 := by
    intro h0; apply hd; linear_combination -h0
  apply ext_smul
  intro v
  obtain ⟨x, rfl⟩ : ∃ x, v = W.mat *ᵥ x := ⟨_, (W.mat_mulVec_inv hR v).symm⟩
  rw [psi_smul_mat, refl_smul, W.herm_vec hR, W.herm_mat_mat hR]
  rw [show -(W.mat *ᵥ x) + (2 / (W.N * ι (c 1 ^ 2 + c 0 * c 2)) *
      (W.N / 2 * (σ (ι (c 0)) * x 2 + σ (ι (c 2)) * x 0) + W.N * (σ (ι (c 1)) * x 1))) •
        (W.mat *ᵥ fun i => ι (c i)) =
      W.mat *ᵥ (-x + (2 / (W.N * ι (c 1 ^ 2 + c 0 * c 2)) *
      (W.N / 2 * (σ (ι (c 0)) * x 2 + σ (ι (c 2)) * x 0) + W.N * (σ (ι (c 1)) * x 1))) •
        fun i => ι (c i)) by
    rw [Matrix.mulVec_add, Matrix.mulVec_neg, Matrix.mulVec_smul]]
  congr 1
  ext i
  fin_cases i <;>
    simp [mulVec, dotProduct, Fin.sum_univ_three, adMat, adPoly, slMat, Matrix.det_fin_two,
      hR.fix, map_ofNat] <;>
    field_simp <;> ring

theorem refl_congr {v w : Fin 3 → K} (h : v = w) (hv : herm σ v v ≠ 0) (hw : herm σ w w ≠ 0) :
    refl hR.invol v hv = refl hR.invol w hw := by
  subst h; rfl

/-- **Reflection criterion, explicit form**: for anisotropic `v` with `σ`-fixed frame
coordinates there is `c ∈ F³` with `v = mat (ι c)` and `ψ(slGL c) = t_v`. -/
theorem exists_slGL_eq_refl (v : Fin 3 → K) (hv : herm σ v v ≠ 0)
    (hy : σ (herm σ W.y v) = herm σ W.y v) (hn : σ (herm σ W.n v) = herm σ W.n v)
    (hz : σ (herm σ W.z v) = herm σ W.z v) :
    ∃ (c : Fin 3 → F) (hc : c 1 ^ 2 + c 0 * c 2 ≠ 0),
      (W.mat *ᵥ fun i => ι (c i)) = v ∧ W.psi hR (slGL c hc) = refl hR.invol v hv := by
  obtain ⟨a, ha⟩ := hR.exists_eq _ hz
  obtain ⟨b, hb⟩ := hR.exists_eq _ hn
  obtain ⟨d, hd⟩ := hR.exists_eq _ hy
  obtain ⟨M, hM⟩ := hR.exists_eq _ W.hN
  have hM0 : M ≠ 0 := by rintro rfl; exact W.hN0 (by rw [← hM, map_zero])
  set c : Fin 3 → F := ![a, b / M, 2 * d / M] with hc_def
  have hvc : v = W.mat *ᵥ fun i => ι (c i) := by
    conv_lhs => rw [W.eq_mat_mulVec hR v]
    congr 1
    ext i
    fin_cases i <;> simp [c, ← ha, ← hb, ← hd, ← hM, map_ofNat]
  have hc : c 1 ^ 2 + c 0 * c 2 ≠ 0 := by
    intro h0
    apply hv
    rw [hvc, W.herm_vec hR, h0, map_zero, mul_zero]
  refine ⟨c, hc, hvc.symm, ?_⟩
  rw [psi_slGL]
  exact refl_congr hR hvc.symm _ _

/-- **Reflection criterion**: `t_v ∈ range ψ` for anisotropic `v` whose frame coordinates
`herm(y,v), herm(n,v), herm(z,v)` are fixed by `σ`. -/
theorem refl_mem_range (v : Fin 3 → K) (hv : herm σ v v ≠ 0)
    (hy : σ (herm σ W.y v) = herm σ W.y v) (hn : σ (herm σ W.n v) = herm σ W.n v)
    (hz : σ (herm σ W.z v) = herm σ W.z v) : refl hR.invol v hv ∈ (W.psi hR).range := by
  obtain ⟨c, hc, -, h⟩ := W.exists_slGL_eq_refl hR v hv hy hn hz
  exact ⟨slGL c hc, h⟩

/-- The trace form: `N · tr(X_c X_{c'}) = 2 herm(mat c, mat c')`. -/
theorem map_trace_slMat_mul (c c' : Fin 3 → F) :
    ι ((slMat c * slMat c').trace) * W.N =
      2 * herm σ (W.mat *ᵥ fun i => ι (c i)) (W.mat *ᵥ fun i => ι (c' i)) := by
  rw [W.herm_mat_mat hR]
  have h2 : (2 : K) ≠ 0 := hR.two_ne_zero
  simp [slMat, Matrix.trace_fin_two, hR.fix]
  field_simp
  ring

/-- `N · det X_c = -herm(mat c, mat c)`. -/
theorem map_det_slMat (c : Fin 3 → F) :
    ι (slMat c).det * W.N = -herm σ (W.mat *ᵥ fun i => ι (c i)) (W.mat *ᵥ fun i => ι (c i)) := by
  rw [W.herm_vec hR, det_slMat]
  simp only [map_neg, map_add, map_mul, map_pow]
  ring

/-- The reflection criterion for an `F^×`-multiple: `t_v = t_{l v}`. -/
theorem refl_mem_range_of_smul (v : Fin 3 → K) (hv : herm σ v v ≠ 0) {l : K} (hl : l ≠ 0)
    (hlv : herm σ (l • v) (l • v) ≠ 0)
    (hy : σ (herm σ W.y (l • v)) = herm σ W.y (l • v))
    (hn : σ (herm σ W.n (l • v)) = herm σ W.n (l • v))
    (hz : σ (herm σ W.z (l • v)) = herm σ W.z (l • v)) :
    refl hR.invol v hv ∈ (W.psi hR).range := by
  rw [← refl_smul_left hR.invol v hv hl hlv]
  exact W.refl_mem_range hR _ hlv hy hn hz

end WFrame

end CDCompact.U3FourInv
