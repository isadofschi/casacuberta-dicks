/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Monomial

/-!
# The stabilizer of an orthonormal frame (`M3`), characteristic `2`

Fix `ω ∈ K` with `ω + σω = 1` (`omg`; an element of `𝔽₄` when possible, i.e. when `k` is odd). The
vectors `x = (1, 0, ω)`, `e₁`, `y = (1, 0, ω+1)` form an orthonormal frame for the antidiagonal form.
With `P = !![ω+1, 0, 1; 0, 1, 0; ω, 0, 1]` (so `P⁻¹ = frameR = [x | e₁ | y]`) we have `P̄ᵀ P = J`, and
the vendored `conjEquiv P : SUJ ≃* SUid` (`x ↦ P x P⁻¹`) identifies this model with the identity-form
model, in which the frame is the standard basis. Then:

* `m3t = Φ⁻¹(mon)` (`card_m3t = 6 (q+1)²`), `d3t = Φ⁻¹(dmon)` (`card_d3t = (q+1)²`);
* `framePerm : m3t →* Perm (Fin 3)`, surjective, kernel `d3t`;
* `Z ≤ d3t ≤ m3t`; `card_m3t_inf_stabMid = 2 (q+1)²` (the frame stabilizer meets the stabilizer of
  `⟨e₁⟩` in `T₃ : ⟨τ⟩`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

variable (hF : Nat.card K = (2 ^ k) ^ 2)

open Classical in
/-- An element of trace `1`; a primitive cube root of unity when that has trace `1`. -/
def omg : K :=
  if h : ∃ w : K, w ^ 2 + w + 1 = 0 ∧ w + σ w = 1 then h.choose
  else (exists_add_unitaryInvolution_eq hF (map_one σ)).choose

theorem omg_trace : omg hF + σ (omg hF) = 1 := by
  unfold omg
  split_ifs with h
  · exact h.choose_spec.2
  · exact (exists_add_unitaryInvolution_eq hF (map_one σ)).choose_spec

theorem omg_cube (h : ∃ w : K, w ^ 2 + w + 1 = 0 ∧ w + σ w = 1) : omg hF ^ 2 + omg hF + 1 = 0 := by
  unfold omg
  rw [dif_pos h]
  exact h.choose_spec.1

/-- `P = !![ω+1, 0, 1; 0, 1, 0; ω, 0, 1]`. -/
def frameP : GL (Fin 3) K :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![omg hF + 1, 0, 1; 0, 1, 0; omg hF, 0, 1] (by
    rw [Matrix.det_fin_three]; simp)

/-- `P⁻¹ = !![1, 0, 1; 0, 1, 0; ω, 0, ω+1]` (columns: the frame `x, e₁, y`). -/
def frameR : Matrix (Fin 3) (Fin 3) K := !![1, 0, 1; 0, 1, 0; omg hF, 0, omg hF + 1]

theorem frameP_mul_R : (frameP hF : Matrix (Fin 3) (Fin 3) K) * frameR hF = 1 := by
  have h2 : (2 : K) = 0 := two_eq_zero'
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [frameP, frameR, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply] <;>
    first | linear_combination h2 | linear_combination (omg hF) * h2 |
      linear_combination (omg hF + 1) * h2

theorem frameP_inv :
    (((frameP hF)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = frameR hF := by
  have h := frameP_mul_R hF
  calc (((frameP hF)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) =
        (((frameP hF)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *
        ((frameP hF : Matrix (Fin 3) (Fin 3) K) * frameR hF) := by rw [h, Matrix.mul_one]
    _ = _ := by rw [← Matrix.mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one,
        Matrix.one_mul]

theorem frameP_gram : conjTr σ (frameP hF : Matrix (Fin 3) (Fin 3) K) *
    (frameP hF : Matrix (Fin 3) (Fin 3) K) = antidiag 3 := by
  have h2 : (2 : K) = 0 := two_eq_zero'
  have ht := omg_trace hF
  have ht' : iterateFrobenius K 2 k (omg hF) = 1 - omg hF := by
    have : σ (omg hF) = 1 - omg hF := by linear_combination ht
    exact this
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [frameP, conjTr, Matrix.mul_apply, Fin.sum_univ_three, antidiag_three_apply, ht'] <;>
    first | linear_combination h2 | linear_combination (omg hF) * h2 |
      linear_combination (1 - omg hF) * h2 |
      linear_combination (omg hF + 1 - omg hF ^ 2) * h2

/-- `Φ : SUJ ≃* SUI`, `x ↦ P x P⁻¹` (vendored `conjEquiv`). -/
def frameΦ : SUJ K 2 k ≃* SUI K k := conjEquiv (frameP hF) (frameP_gram hF)

theorem um_frameΦ (x : SUJ K 2 k) :
    um (frameΦ hF x) = (frameP hF : Matrix (Fin 3) (Fin 3) K) * mx x * frameR hF := by
  rw [← frameP_inv hF]
  rfl

theorem um_frameΦ_col1 (x : SUJ K 2 k) (i : Fin 3) :
    um (frameΦ hF x) i 1 = ∑ m, (frameP hF : Matrix (Fin 3) (Fin 3) K) i m * mx x m 1 := by
  rw [um_frameΦ, Matrix.mul_apply, Fin.sum_univ_three]
  simp [frameR, Matrix.mul_apply]

/-- `Φ x` fixes the line `⟨e₁⟩` iff `x` does. -/
theorem frameΦ_fix1_iff (x : SUJ K 2 k) :
    (um (frameΦ hF x) 0 1 = 0 ∧ um (frameΦ hF x) 2 1 = 0) ↔ x ∈ stabMid K 2 k := by
  rw [um_frameΦ_col1, um_frameΦ_col1, mem_stabMid]
  simp only [Fin.sum_univ_three, frameP, Matrix.GeneralLinearGroup.val_mkOfDetNeZero]
  simp
  constructor
  · rintro ⟨h0, h2⟩
    have e : mx x 0 1 = 0 := by linear_combination h0 - h2
    refine ⟨e, ?_⟩
    rw [e] at h2
    simpa using h2
  · rintro ⟨h0, h2⟩
    rw [h0, h2]
    simp

variable (K k) in
/-- `M3~`: the stabilizer of the orthonormal frame `{⟨x⟩, ⟨e₁⟩, ⟨y⟩}`. -/
def m3t : Subgroup (SUJ K 2 k) := (mon K k).map (frameΦ hF).symm.toMonoidHom

variable (K k) in
/-- `T₃~`: the diagonal torus of the frame. -/
def d3t : Subgroup (SUJ K 2 k) := (dmon K k).map (frameΦ hF).symm.toMonoidHom

theorem d3t_le_m3t : d3t K k hF ≤ m3t K k hF := Subgroup.map_mono dmon_le_mon

theorem mem_m3t {x : SUJ K 2 k} : x ∈ m3t K k hF ↔ frameΦ hF x ∈ mon K k := by
  rw [m3t, Subgroup.mem_map_equiv, MulEquiv.symm_symm]

theorem mem_d3t {x : SUJ K 2 k} : x ∈ d3t K k hF ↔ frameΦ hF x ∈ dmon K k := by
  rw [d3t, Subgroup.mem_map_equiv, MulEquiv.symm_symm]

theorem card_m3t : Nat.card (m3t K k hF) = 6 * (2 ^ k + 1) ^ 2 := by
  rw [m3t, Subgroup.card_map_of_injective (frameΦ hF).symm.injective, card_mon hF]

theorem card_d3t : Nat.card (d3t K k hF) = (2 ^ k + 1) ^ 2 := by
  rw [d3t, Subgroup.card_map_of_injective (frameΦ hF).symm.injective, card_dmon hF]

theorem center_le_d3t (hq : 2 ^ k ≠ 2) : Subgroup.center (SUJ K 2 k) ≤ d3t K k hF := by
  intro z hz
  obtain ⟨c, hc⟩ := (mem_center_iff hF hq).1 hz
  rw [mem_d3t]
  intro i j hij
  have : (frameΦ hF z : GL (Fin 3) K) = Matrix.GeneralLinearGroup.scalar (Fin 3) c := by
    show frameP hF * (z : GL (Fin 3) K) * (frameP hF)⁻¹ = _
    rw [hc, mul_assoc, ← scalar_commute c (frameP hF)⁻¹, ← mul_assoc, mul_inv_cancel, one_mul]
  simp only [um, this, Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply,
    Matrix.diagonal_apply_ne _ hij]

/-- `m3t ≃* mon`. -/
def m3tEquiv : m3t K k hF ≃* mon K k :=
  ((mon K k).equivMapOfInjective (frameΦ hF).symm.toMonoidHom (frameΦ hF).symm.injective).symm

theorem m3tEquiv_apply (x : m3t K k hF) : (m3tEquiv hF x : SUI K k) = frameΦ hF x := by
  have hx : frameΦ hF x ∈ mon K k := (mem_m3t hF).1 x.2
  have : m3tEquiv hF x = ⟨frameΦ hF x, hx⟩ :=
    (MulEquiv.symm_apply_eq _).2 (Subtype.ext (by
      show (x : SUJ K 2 k) = (frameΦ hF).symm (frameΦ hF x)
      simp))
  rw [this]

/-- The permutation of the frame. -/
def framePerm : m3t K k hF →* Equiv.Perm (Fin 3) := monPerm.comp (m3tEquiv hF).toMonoidHom

theorem framePerm_surjective : Function.Surjective (framePerm hF) :=
  monPerm_surjective.comp (m3tEquiv hF).surjective

theorem framePerm_ker : (framePerm hF).ker = (d3t K k hF).subgroupOf (m3t K k hF) := by
  ext x
  rw [MonoidHom.mem_ker, framePerm, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom,
    ← MonoidHom.mem_ker, ← dmon_subgroupOf_eq_ker, Subgroup.mem_subgroupOf, m3tEquiv_apply,
    Subgroup.mem_subgroupOf, mem_d3t]

theorem framePerm_apply_one_iff (x : m3t K k hF) :
    framePerm hF x 1 = 1 ↔ (x : SUJ K 2 k) ∈ stabMid K 2 k := by
  rw [← frameΦ_fix1_iff hF, ← m3tEquiv_apply, framePerm, MonoidHom.comp_apply,
    MulEquiv.coe_toMonoidHom, monPerm_apply]
  set A := m3tEquiv hF x
  constructor
  · intro h
    exact ⟨colIdx_spec A 1 0 (by rw [h]; decide), colIdx_spec A 1 2 (by rw [h]; decide)⟩
  · rintro ⟨h0, h2⟩
    have := colIdx_ne_zero A 1
    by_contra hne
    revert this hne h0 h2
    generalize colIdx A 1 = j
    intro hne h0 h2 hj
    fin_cases j <;> simp_all

theorem card_m3t_inf_stabMid :
    Nat.card ↥(m3t K k hF ⊓ stabMid K 2 k) = 2 * (2 ^ k + 1) ^ 2 := by
  set H := (MulAction.stabilizer (Equiv.Perm (Fin 3)) (1 : Fin 3)).comap (framePerm hF)
  have hidx : H.index = 3 := by
    rw [Subgroup.index_comap_of_surjective _ (framePerm_surjective hF),
      MulAction.index_stabilizer_of_transitive, Nat.card_fin]
  have hc := H.card_mul_index
  rw [hidx, card_m3t] at hc
  have hH : Nat.card H = 2 * (2 ^ k + 1) ^ 2 := by omega
  rw [← hH]
  symm
  refine Nat.card_congr
    { toFun := fun x => ⟨x.1.1, x.1.2, (framePerm_apply_one_iff hF x.1).1 x.2⟩
      invFun := fun y => ⟨⟨y.1, y.2.1⟩, (framePerm_apply_one_iff hF ⟨y.1, y.2.1⟩).2 y.2.2⟩
      left_inv := fun x => rfl
      right_inv := fun y => rfl }

end CDCompact.U3EvenConcrete
