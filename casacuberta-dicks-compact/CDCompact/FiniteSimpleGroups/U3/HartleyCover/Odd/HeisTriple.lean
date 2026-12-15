/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Diag

/-!
# (N-c) setup: cyclic orthonormal triples

For `z ∈ SUJ` and a unit vector `w` with `w ⟂ z w, z² w` and `z³ w = s w`, the vectors
`w, z w, z² w` form an orthonormal frame (`trip_orth`); in the basis `B = [w | z w | z² w]` the matrix
of `z` is the cyclic shift `cyc s` (`mul_colMat_trip`), and `det z = 1` forces `s = 1`
(`corner_eq_one`). The non-diagonal element of `Ẽ ≤ g m3t g⁻¹` gives such a triple from the frame
`g R e₀` (`exists_trip`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

/-! ### Coordinates in an orthonormal basis -/

/-- The cyclic shift `e₀ ↦ e₁ ↦ e₂ ↦ s e₀`. -/
def cyc (s : K) : Matrix (Fin 3) (Fin 3) K := !![0, 0, s; 1, 0, 0; 0, 1, 0]

omit [Finite K] [CharP K 2] in
theorem det_cyc (s : K) : (cyc s).det = s := by
  rw [det_fin_three]; simp [cyc]

/-- The form in arbitrary coordinates. -/
theorem formJ_mulVec_mat (M : Matrix (Fin 3) (Fin 3) K) (v w : Fin 3 → K) :
    formJ K 2 k (M *ᵥ v) (M *ᵥ w) =
      (fun i => σ (v i)) ⬝ᵥ ((conjTr σ M * antidiag 3 * M) *ᵥ w) := by
  have h1 : (fun i => σ ((M *ᵥ v) i)) = M.map σ *ᵥ fun i => σ (v i) := by
    funext i
    simp [mulVec, dotProduct, map_sum]
  show (fun i => σ ((M *ᵥ v) i)) ⬝ᵥ (antidiag 3 *ᵥ (M *ᵥ w)) = _
  rw [h1, ← vecMul_transpose, ← dotProduct_mulVec, mulVec_mulVec, mulVec_mulVec]
  rfl

/-- The form in orthonormal coordinates. -/
theorem formJ_gram {B : Matrix (Fin 3) (Fin 3) K} (hB : conjTr σ B * antidiag 3 * B = 1)
    (a b : Fin 3 → K) :
    formJ K 2 k (B *ᵥ a) (B *ᵥ b) = σ (a 0) * b 0 + σ (a 1) * b 1 + σ (a 2) * b 2 := by
  rw [formJ_mulVec_mat, hB, one_mulVec]
  simp [dotProduct, Fin.sum_univ_three]

theorem formJ_smul_right (c : K) (v w : Fin 3 → K) :
    formJ K 2 k v (c • w) = c * formJ K 2 k v w := by
  have := formJ_smul (k := k) (1 : K) c v w
  rwa [one_smul, map_one, one_mul] at this

theorem formJ_smul_left (c : K) (v w : Fin 3 → K) :
    formJ K 2 k (c • v) w = σ c * formJ K 2 k v w := by
  have := formJ_smul (k := k) c (1 : K) v w
  rwa [one_smul, mul_one] at this

theorem det_ne_zero_of_gram {B : Matrix (Fin 3) (Fin 3) K}
    (hB : conjTr σ B * antidiag 3 * B = 1) : B.det ≠ 0 := by
  intro h
  have := congrArg Matrix.det hB
  rw [det_mul, h, mul_zero, det_one] at this
  exact zero_ne_one this

theorem gram_inv_mul {B : Matrix (Fin 3) (Fin 3) K} (hB : conjTr σ B * antidiag 3 * B = 1) :
    (conjTr σ B * antidiag 3) * B = 1 := hB

theorem mul_gram_inv {B : Matrix (Fin 3) (Fin 3) K} (hB : conjTr σ B * antidiag 3 * B = 1) :
    B * (conjTr σ B * antidiag 3) = 1 := mul_eq_one_comm.mp hB

omit [Finite K] [CharP K 2] in
theorem mul_colMat_apply (Z : Matrix (Fin 3) (Fin 3) K) (u : Fin 3 → Fin 3 → K) (i j : Fin 3) :
    (Z * colMat u) i j = (Z *ᵥ u j) i := by
  simp [colMat, Matrix.mul_apply, mulVec, dotProduct]

/-! ### Cyclic triples -/

/-- The triple `w, Z w, Z² w`. -/
def trip (Z : Matrix (Fin 3) (Fin 3) K) (w : Fin 3 → K) : Fin 3 → Fin 3 → K :=
  ![w, Z *ᵥ w, Z *ᵥ (Z *ᵥ w)]

omit [Finite K] [CharP K 2] in
theorem mul_colMat_trip (Z : Matrix (Fin 3) (Fin 3) K) (w : Fin 3 → K) {s : K}
    (h3 : Z *ᵥ (Z *ᵥ (Z *ᵥ w)) = s • w) :
    Z * colMat (trip Z w) = colMat (trip Z w) * cyc s := by
  ext i j
  rw [mul_colMat_apply]
  fin_cases j
  · simp [trip, colMat, cyc, Matrix.mul_apply, Fin.sum_univ_three]
  · simp [trip, colMat, cyc, Matrix.mul_apply, Fin.sum_univ_three]
  · have := congrFun h3 i
    show (Z *ᵥ (Z *ᵥ (Z *ᵥ w))) i = _
    rw [this]
    simp [trip, colMat, cyc, Matrix.mul_apply, Fin.sum_univ_three, mul_comm]

theorem trip_orth (z : SUJ K 2 k) {w : Fin 3 → K} {s : K}
    (h3 : mx z *ᵥ (mx z *ᵥ (mx z *ᵥ w)) = s • w)
    (h00 : formJ K 2 k w w = 1) (h01 : formJ K 2 k w (mx z *ᵥ w) = 0)
    (h02 : formJ K 2 k w (mx z *ᵥ (mx z *ᵥ w)) = 0) :
    ∀ i j, formJ K 2 k (trip (mx z) w i) (trip (mx z) w j) = if i = j then 1 else 0 := by
  have inv := formJ_mulVec z
  set Z := mx z
  have h11 : formJ K 2 k (Z *ᵥ w) (Z *ᵥ w) = 1 := by rw [inv, h00]
  have h12 : formJ K 2 k (Z *ᵥ w) (Z *ᵥ (Z *ᵥ w)) = 0 := by rw [inv, h01]
  have h22 : formJ K 2 k (Z *ᵥ (Z *ᵥ w)) (Z *ᵥ (Z *ᵥ w)) = 1 := by rw [inv, h11]
  have h20 : formJ K 2 k (Z *ᵥ (Z *ᵥ w)) w = 0 := by
    rw [← inv, h3, formJ_smul_left, h01, mul_zero]
  have h21 : formJ K 2 k (Z *ᵥ (Z *ᵥ w)) (Z *ᵥ w) = 0 := by
    rw [← inv, h3, formJ_smul_left, h02, mul_zero]
  have h10 : formJ K 2 k (Z *ᵥ w) w = 0 := by rw [← inv, h21]
  intro i j
  fin_cases i <;> fin_cases j <;> simp [trip, -Matrix.mulVec_mulVec, *]

theorem gram_trip (z : SUJ K 2 k) {w : Fin 3 → K} {s : K}
    (h3 : mx z *ᵥ (mx z *ᵥ (mx z *ᵥ w)) = s • w)
    (h00 : formJ K 2 k w w = 1) (h01 : formJ K 2 k w (mx z *ᵥ w) = 0)
    (h02 : formJ K 2 k w (mx z *ᵥ (mx z *ᵥ w)) = 0) :
    conjTr σ (colMat (trip (mx z) w)) * antidiag 3 * colMat (trip (mx z) w) = 1 :=
  gram_colMat (trip_orth z h3 h00 h01 h02)

theorem corner_eq_one (z : SUJ K 2 k) {w : Fin 3 → K} {s : K}
    (h3 : mx z *ᵥ (mx z *ᵥ (mx z *ᵥ w)) = s • w)
    (h00 : formJ K 2 k w w = 1) (h01 : formJ K 2 k w (mx z *ᵥ w) = 0)
    (h02 : formJ K 2 k w (mx z *ᵥ (mx z *ᵥ w)) = 0) : s = 1 := by
  have hB := det_ne_zero_of_gram (gram_trip z h3 h00 h01 h02)
  have e := congrArg Matrix.det (mul_colMat_trip (mx z) w h3)
  rw [det_mul, det_mul, det_cyc, det_mx, one_mul] at e
  exact (mul_left_cancel₀ hB (by rw [← e, mul_one])).symm

/-! ### Eigenvectors and commutators -/

/-- Eigenvectors of an isometry with `σ α · β ≠ 1` are orthogonal. -/
theorem formJ_eq_zero_of_eig (z : SUJ K 2 k) {a b : Fin 3 → K} {α β : K}
    (ha : mx z *ᵥ a = α • a) (hb : mx z *ᵥ b = β • b) (h : σ α * β ≠ 1) :
    formJ K 2 k a b = 0 := by
  have := formJ_mulVec z a b
  rw [ha, hb, formJ_smul] at this
  have e : (σ α * β - 1) * formJ K 2 k a b = 0 := by linear_combination this
  exact (mul_eq_zero.mp e).resolve_left (sub_ne_zero.mpr h)

theorem mx_pow (x : SUJ K 2 k) (n : ℕ) : mx (x ^ n) = mx x ^ n := by
  induction n with
  | zero => rw [pow_zero, pow_zero, mx_one]
  | succ n ih => rw [pow_succ, mx_mul, ih, pow_succ]

theorem mx_inv_mul (x : SUJ K 2 k) : mx x⁻¹ * mx x = 1 := by
  rw [← mx_mul, inv_mul_cancel, mx_one]

theorem mx_mul_inv (x : SUJ K 2 k) : mx x * mx x⁻¹ = 1 := by
  rw [← mx_mul, mul_inv_cancel, mx_one]

variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hF hk in
/-- A central element is a scalar `c` with `c³ = 1 = c^{q+1}`. -/
theorem scalar_of_mem_center {x : SUJ K 2 k} (hx : x ∈ Subgroup.center (SUJ K 2 k)) :
    ∃ c : K, c ^ 3 = 1 ∧ c ^ (2 ^ k + 1) = 1 ∧ mx x = Matrix.scalar (Fin 3) c := by
  obtain ⟨c, hc⟩ := (mem_center_iff hF (two_pow_ne_two hk)).mp hx
  have hm : Matrix.GeneralLinearGroup.scalar (Fin 3) c ∈ SUJ K 2 k := by rw [← hc]; exact x.2
  obtain ⟨h3, hq⟩ := (scalar_mem_SUJ_iff c).mp hm
  refine ⟨c, ?_, ?_, ?_⟩
  · rw [← Units.val_pow_eq_pow_val, h3, Units.val_one]
  · rw [← Units.val_pow_eq_pow_val, hq, Units.val_one]
  · show ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = _
    rw [hc, Matrix.GeneralLinearGroup.coe_scalar]

include hF hk in
/-- Two elements of `Ẽ` (`E` abelian) commute up to a scalar `c`, `c³ = 1 = c^{q+1}`. -/
theorem comm_scalar {E : Subgroup (PSUJ K 2 k)} (hEA : IsElemAbelian 3 E) {x y : SUJ K 2 k}
    (hx : proj K 2 k x ∈ E) (hy : proj K 2 k y ∈ E) :
    ∃ c : K, c ^ 3 = 1 ∧ c ^ (2 ^ k + 1) = 1 ∧ mx x * mx y = c • (mx y * mx x) := by
  have hz : x * y * x⁻¹ * y⁻¹ ∈ Subgroup.center (SUJ K 2 k) := by
    rw [← ker_proj, MonoidHom.mem_ker, map_mul, map_mul, map_mul, map_inv, map_inv,
      hEA.comm _ hx _ hy]
    group
  obtain ⟨c, h3, hq, hc⟩ := scalar_of_mem_center hF hk hz
  refine ⟨c, h3, hq, ?_⟩
  have e : x * y = (x * y * x⁻¹ * y⁻¹) * (y * x) := by group
  rw [← mx_mul, e, mx_mul, hc, mx_mul, Matrix.scalar_apply, smul_eq_diagonal_mul]

include hF hk in
/-- Cubes of elements of `Ẽ` are scalars. -/
theorem cube_scalar {E : Subgroup (PSUJ K 2 k)} (hEA : IsElemAbelian 3 E) {x : SUJ K 2 k}
    (hx : proj K 2 k x ∈ E) (w : Fin 3 → K) :
    ∃ c : K, mx x *ᵥ (mx x *ᵥ (mx x *ᵥ w)) = c • w := by
  have hz : x ^ 3 ∈ Subgroup.center (SUJ K 2 k) := by
    rw [← ker_proj, MonoidHom.mem_ker, map_pow]
    exact hEA.pow _ hx
  obtain ⟨c, -, -, hc⟩ := scalar_of_mem_center hF hk hz
  refine ⟨c, ?_⟩
  rw [mulVec_mulVec, mulVec_mulVec, ← mx_mul, ← mx_mul, show x * x * x = x ^ 3 by rw [pow_three, mul_assoc], hc,
    Matrix.scalar_apply]
  funext i; simp [mulVec_diagonal]

/-! ### The frame `g R eᵢ` -/

/-- `g R eᵢ`. -/
abbrev fr (g : SUJ K 2 k) (i : Fin 3) : Fin 3 → K := mx g *ᵥ (frameR hF *ᵥ Pi.single i 1)

theorem formJ_fr (g : SUJ K 2 k) (i j : Fin 3) :
    formJ K 2 k (fr hF g i) (fr hF g j) = if i = j then 1 else 0 := by
  rw [formJ_mulVec, formJ_frameR hF]

theorem mulVec_fr_of_m3t {g z : SUJ K 2 k} (hz : g⁻¹ * z * g ∈ m3t K k hF) (i : Fin 3) :
    ∃ c : K, mx z *ᵥ fr hF g i = c • fr hF g (framePerm hF ⟨_, hz⟩ i) := by
  set x₁ := g⁻¹ * z * g
  set A := m3tEquiv hF ⟨x₁, hz⟩
  have hA : (A : SUI K k) = frameΦ hF x₁ := m3tEquiv_apply hF _
  set j := framePerm hF ⟨x₁, hz⟩ i
  have hj : j = colIdx A i := rfl
  refine ⟨um (frameΦ hF x₁) j i, ?_⟩
  have e : mx z * mx g = mx g * mx x₁ := by
    rw [← mx_mul, ← mx_mul]; congr 1; simp only [x₁]; group
  have e2 : mx x₁ * frameR hF = frameR hF * um (frameΦ hF x₁) := by
    rw [um_frameΦ, ← Matrix.mul_assoc, ← Matrix.mul_assoc, frameR_mul_P hF, Matrix.one_mul]
  have hcol : um (frameΦ hF x₁) *ᵥ Pi.single i 1 = um (frameΦ hF x₁) j i • Pi.single j 1 := by
    funext l
    rw [mulVec_single_one, Pi.smul_apply, smul_eq_mul]
    by_cases hl : l = j
    · subst hl; simp
    · have := colIdx_spec A i l (by rw [← hj]; exact hl)
      rw [show A.1 = frameΦ hF x₁ from hA] at this
      simp [hl, this]
  calc mx z *ᵥ fr hF g i = (mx z * mx g * frameR hF) *ᵥ Pi.single i 1 := by
        simp only [fr, mulVec_mulVec, Matrix.mul_assoc]
    _ = (mx g * frameR hF * um (frameΦ hF x₁)) *ᵥ Pi.single i 1 := by
        rw [e, Matrix.mul_assoc, e2, ← Matrix.mul_assoc]
    _ = mx g *ᵥ (frameR hF *ᵥ (um (frameΦ hF x₁) *ᵥ Pi.single i 1)) := by
        simp only [mulVec_mulVec, Matrix.mul_assoc]
    _ = _ := by rw [hcol, mulVec_smul, mulVec_smul]

theorem perm3_cycle : ∀ π : Equiv.Perm (Fin 3), π ^ 3 = 1 → π ≠ 1 → π 0 ≠ 0 ∧ π (π 0) ≠ 0 := by
  decide

include hk in
/-- **The cyclic triple of (N-c).** A non-diagonal `x₀ ∈ Ẽ ≤ g m3t g⁻¹` and `w = g R e₀` give an
orthonormal triple `w, x₀ w, x₀² w` with `x₀³ w = w`. -/
theorem exists_trip {E : Subgroup (PSUJ K 2 k)} (hEA : IsElemAbelian 3 E) {g x₀ : SUJ K 2 k}
    (hx₀ : proj K 2 k x₀ ∈ E) (hm : ∀ x, proj K 2 k x ∈ E → g⁻¹ * x * g ∈ m3t K k hF)
    (hnd : g⁻¹ * x₀ * g ∉ d3t K k hF) :
    formJ K 2 k (fr hF g 0) (fr hF g 0) = 1 ∧ formJ K 2 k (fr hF g 0) (mx x₀ *ᵥ fr hF g 0) = 0 ∧
      formJ K 2 k (fr hF g 0) (mx x₀ *ᵥ (mx x₀ *ᵥ fr hF g 0)) = 0 ∧
      mx x₀ *ᵥ (mx x₀ *ᵥ (mx x₀ *ᵥ fr hF g 0)) = fr hF g 0 := by
  have ht0 : g⁻¹ * x₀ * g ∈ m3t K k hF := hm x₀ hx₀
  obtain ⟨π, hπ⟩ : ∃ π, framePerm hF ⟨_, ht0⟩ = π := ⟨_, rfl⟩
  have hπ1 : π ≠ 1 := by
    rw [← hπ]
    intro h
    apply hnd
    have : (⟨_, ht0⟩ : m3t K k hF) ∈ (framePerm hF).ker := h
    rw [framePerm_ker, Subgroup.mem_subgroupOf] at this
    exact this
  have hπ3 : π ^ 3 = 1 := by
    rw [← hπ, ← map_pow]
    have hc : x₀ ^ 3 ∈ Subgroup.center (SUJ K 2 k) := by
      rw [← ker_proj, MonoidHom.mem_ker, map_pow]
      exact hEA.pow _ hx₀
    have ht : (((⟨_, ht0⟩ : m3t K k hF) ^ 3 : m3t K k hF) : SUJ K 2 k) = x₀ ^ 3 := by
      rw [Subgroup.coe_pow]
      show (g⁻¹ * x₀ * g) ^ 3 = x₀ ^ 3
      have e : (g⁻¹ * x₀ * g) ^ 3 = g⁻¹ * x₀ ^ 3 * g := by
        simp only [pow_succ, pow_zero, one_mul]; group
      rw [e, mul_assoc, ← (Subgroup.mem_center_iff.mp hc g), ← mul_assoc, inv_mul_cancel,
        one_mul]
    have : (⟨_, ht0⟩ : m3t K k hF) ^ 3 ∈ (framePerm hF).ker := by
      rw [framePerm_ker, Subgroup.mem_subgroupOf, ht]
      exact center_le_d3t hF (two_pow_ne_two hk) hc
    exact this
  obtain ⟨hp0, hpp0⟩ := perm3_cycle π hπ3 hπ1
  obtain ⟨c1, hc1⟩ := mulVec_fr_of_m3t hF ht0 0
  obtain ⟨c2, hc2⟩ := mulVec_fr_of_m3t hF ht0 (π 0)
  rw [hπ] at hc1 hc2
  obtain ⟨s, hs⟩ := cube_scalar hF hk hEA hx₀ (fr hF g 0)
  have h00 := formJ_fr hF g 0 0
  have h01 : formJ K 2 k (fr hF g 0) (mx x₀ *ᵥ fr hF g 0) = 0 := by
    rw [hc1, formJ_smul_right, formJ_fr, if_neg (Ne.symm hp0), mul_zero]
  have h02 : formJ K 2 k (fr hF g 0) (mx x₀ *ᵥ (mx x₀ *ᵥ fr hF g 0)) = 0 := by
    rw [hc1, mulVec_smul, hc2, smul_smul, formJ_smul_right, formJ_fr, if_neg (Ne.symm hpp0),
      mul_zero]
  simp only [if_true] at h00
  have hs1 := corner_eq_one x₀ hs h00 h01 h02
  rw [hs1, one_smul] at hs
  exact ⟨h00, h01, h02, hs⟩

end CDCompact.HartleyCover
