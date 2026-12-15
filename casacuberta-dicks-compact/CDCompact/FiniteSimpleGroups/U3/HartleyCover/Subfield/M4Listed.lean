/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Defs
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Subfield.SN2

/-!
# M4Listed: a subgroup GU-conjugate into scalar multiples of `M₃(fixF 2f)` is listed

`listed_of_conj_scalarSub`: let `f ∣ k`, `k/f` odd, `f < k`, `A ∈ GU₃`, and assume every `x ∈ H̃`
satisfies `c • A⁻¹ x A ∈ M₃(fixF 2f)` for some `c ≠ 0`. Then `Listed H`, via the `M4E j` clause with
`j = f · (t / p)`, `t = k/f`, `p = minFac t` (an odd prime, so `IsU3SubIndex k j` and `f ∣ j`):
* `σ = conjGU (A⁻¹)` maps `H` into `M4E j` (SN2);
* if `gcd(p, d) = 1`, write `q + 1 = (q₀ + 1) r` with `gcd(3, r) = 1` (`coprime_ratio`) and
  `det A = ν³ λ₀` with `ν ∈ μ_{q+1}`, `λ₀ ∈ μ_{q₀+1} ⊆ F₀^×` (Bezout `3u + rv = 1`); then
  `A' = A · diag(ν⁻¹, ν⁻¹λ₀⁻¹, ν⁻¹) ∈ SU₃`, conjugation by the diagonal factor preserves
  `F₀^× · M₃(F₀)`, and `H ≤ conjugateBy (proj A') (M4E j)`.
-/

open Subgroup (conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

/-- `diag(a, b, c)` as an element of `GL₃`. -/
def diag3 (a b c : Kˣ) : GL (Fin 3) K where
  val := diagonal ![(a : K), b, c]
  inv := diagonal ![((a⁻¹ : Kˣ) : K), ((b⁻¹ : Kˣ) : K), ((c⁻¹ : Kˣ) : K)]
  val_inv := by
    rw [diagonal_mul_diagonal, ← diagonal_one]
    congr 1; ext i; fin_cases i <;> simp
  inv_val := by
    rw [diagonal_mul_diagonal, ← diagonal_one]
    congr 1; ext i; fin_cases i <;> simp

omit [Finite K] [CharP K 2] in
theorem diag3_val (a b c : Kˣ) :
    ((diag3 a b c : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = diagonal ![(a : K), b, c] := rfl

omit [Finite K] [CharP K 2] in
theorem diag3_inv_val (a b c : Kˣ) :
    (((diag3 a b c)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) =
      diagonal ![((a⁻¹ : Kˣ) : K), ((b⁻¹ : Kˣ) : K), ((c⁻¹ : Kˣ) : K)] := rfl

omit [Finite K] [CharP K 2] in
theorem det_diag3 (a b c : Kˣ) :
    ((diag3 a b c : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K).det = a * b * c := by
  rw [diag3_val, det_diagonal, Fin.prod_univ_three]; simp

variable (hF : Nat.card K = (2 ^ k) ^ 2)

/-- `diag(t, s, t) ∈ GU₃` for `t, s ∈ μ_{q+1}`. -/
theorem diag3_mem_GUJ {t s : Kˣ} (ht : (t : K) ^ (2 ^ k + 1) = 1) (hs : (s : K) ^ (2 ^ k + 1) = 1) :
    diag3 t s t ∈ GUJ K k := by
  rw [mem_GUJ, diag3_val]
  have hc : conjTr σ (diagonal ![(t : K), s, t]) = diagonal ![σ t, σ s, σ t] := by
    rw [conjTr, diagonal_map (map_zero σ), diagonal_transpose]
    congr 1; ext i; fin_cases i <;> rfl
  rw [hc, σ_eq_inv ht, σ_eq_inv hs]
  ext i j
  rw [mul_diagonal, diagonal_mul]
  fin_cases i <;> fin_cases j <;> simp [antidiag, t.ne_zero, s.ne_zero]

/-- The determinant of a `GU₃` element lies in `μ_{q+1}`. -/
theorem det_pow_of_mem_GUJ {A : GL (Fin 3) K} (hA : A ∈ GUJ K k) :
    ((A : Matrix (Fin 3) (Fin 3) K).det) ^ (2 ^ k + 1) = 1 := by
  rw [mem_GUJ] at hA
  have h := congrArg Matrix.det hA
  have hm : ((A : Matrix (Fin 3) (Fin 3) K).map σ).det = σ (A : Matrix (Fin 3) (Fin 3) K).det := by
    simpa using (RingHom.map_det (σ : K →+* K) (A : Matrix (Fin 3) (Fin 3) K)).symm
  rw [det_mul, det_mul, conjTr, det_transpose, hm] at h
  have hJ : (antidiag 3 : Matrix (Fin 3) (Fin 3) K).det ≠ 0 := by
    simp [antidiag, Matrix.det_fin_three]
  have h1 : σ (A : Matrix (Fin 3) (Fin 3) K).det * (A : Matrix (Fin 3) (Fin 3) K).det = 1 := by
    have : (σ (A : Matrix (Fin 3) (Fin 3) K).det * (A : Matrix (Fin 3) (Fin 3) K).det - 1) *
        (antidiag 3 : Matrix (Fin 3) (Fin 3) K).det = 0 := by
      linear_combination h
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right hJ)
  rw [pow_succ, ← σ_pow]; exact h1

/-- **M4Listed.** A subgroup whose preimage is `GU`-conjugate into `F₀^× · M₃(fixF 2f)` (`f ∣ k`,
`k/f` odd, `f < k`) is listed, via the `M4E` clause. -/
theorem listed_of_conj_scalarSub (hk : 2 ≤ k) (H : Subgroup (PSUJ K 2 k)) {f : ℕ} (hf : f ∣ k)
    (hodd : Odd (k / f)) (hlt : f < k) (A : GUJ K k)
    (hH : ∀ x : SUJ K 2 k, proj K 2 k x ∈ H → ∃ c : K, c ≠ 0 ∧
      MatIn (fixF K (2 * f)) (c • (((A : GL (Fin 3) K)⁻¹ * (x : GL (Fin 3) K) * A :
        GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K))) :
    Listed hF hk H := by
  -- the index `j`
  set t := k / f with htdef
  have hkt : k = f * t := (Nat.mul_div_cancel' hf).symm
  have hf0 : 0 < f := by
    rcases Nat.eq_zero_or_pos f with h0 | h0
    · rw [h0, Nat.div_zero] at htdef; rw [htdef] at hodd; exact absurd hodd (by decide)
    · exact h0
  have ht1 : t ≠ 1 := fun h1 => by rw [h1, mul_one] at hkt; omega
  set p := t.minFac
  have hp : p.Prime := Nat.minFac_prime ht1
  have hpt : p ∣ t := Nat.minFac_dvd t
  have hp2 : p ≠ 2 := by
    intro h2
    rw [h2] at hpt
    exact (Nat.not_even_iff_odd.2 hodd) (even_iff_two_dvd.2 hpt)
  set j := f * (t / p)
  have hjp : j * p = k := by rw [mul_assoc, Nat.div_mul_cancel hpt, hkt]
  have hj0 : 0 < j := by
    rcases Nat.eq_zero_or_pos j with h0 | h0
    · rw [h0, zero_mul] at hjp; omega
    · exact h0
  have hkj : k / j = p := by rw [← hjp, Nat.mul_div_cancel_left _ hj0]
  have hsub : IsU3SubIndex k j := ⟨⟨p, hjp.symm⟩, hkj ▸ hp, hkj ▸ hp2⟩
  have hfj : fixF K (2 * f) ≤ fixF K (2 * j) :=
    fixF_mono (Nat.mul_dvd_mul_left 2 (Dvd.intro _ rfl))
  -- `σ = conjGU (A⁻¹)`
  have hconj : ∀ x : SUJ K 2 k, proj K 2 k x ∈ H →
      proj K 2 k (conjSUJ k A⁻¹ x) ∈ M4E K k hF j := by
    intro x hx
    obtain ⟨c, hc, hcx⟩ := hH x hx
    refine proj_mem_M4E_of_scalar hF hsub _ hc fun a b => hfj ?_
    have : mx (conjSUJ k A⁻¹ x) =
        (((A : GL (Fin 3) K)⁻¹ * (x : GL (Fin 3) K) * A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) := by
      rw [mx, conjSUJ_val, Subgroup.coe_inv, inv_inv]
    rw [this]; exact hcx a b
  refine Or.inr (Or.inr (Or.inr (Or.inr ⟨j, hsub, conjGU k A⁻¹, ?_, ?_⟩)))
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨x, rfl⟩ := proj_surjective y
    show conjGU k A⁻¹ (proj K 2 k x) ∈ _
    rw [conjGU_proj]
    exact hconj x hy
  · -- the class clause
    intro hgcd
    have h3 : ¬ (k / j = 3 ∧ u3d (2 ^ k) = 3) := by
      rintro ⟨h1, h2⟩
      rw [h1, h2] at hgcd; exact absurd hgcd (by decide)
    obtain ⟨r, hr, hcop⟩ := coprime_ratio hsub h3
    obtain ⟨u, v, huv⟩ := Nat.isCoprime_iff_coprime.2 hcop
    set δ₀ : Kˣ := Matrix.GeneralLinearGroup.det (A : GL (Fin 3) K)
    have hδ : (δ₀ : K) ^ (2 ^ k + 1) = 1 := det_pow_of_mem_GUJ A.2
    have hδu : δ₀ ^ (2 ^ k + 1) = 1 := Units.ext (by rw [Units.val_pow_eq_pow_val, hδ, Units.val_one])
    set ν : Kˣ := δ₀ ^ u
    set l₀ : Kˣ := δ₀ ^ (v * (r : ℤ))
    have hsplit : δ₀ = ν ^ 3 * l₀ := by
      rw [← _root_.zpow_natCast, ← _root_.zpow_mul, ← _root_.zpow_add]
      conv_lhs => rw [← _root_.zpow_one δ₀]
      congr 1; linear_combination -huv
    have hν : (ν : K) ^ (2 ^ k + 1) = 1 := by
      rw [← Units.val_pow_eq_pow_val, ← _root_.zpow_natCast, ← _root_.zpow_mul, mul_comm, _root_.zpow_mul, _root_.zpow_natCast,
        hδu, _root_.one_zpow, Units.val_one]
    have hl₀m : (l₀ : K) ^ (2 ^ j + 1) = 1 := by
      rw [← Units.val_pow_eq_pow_val, ← _root_.zpow_natCast, ← _root_.zpow_mul,
        show v * (r : ℤ) * ((2 ^ j + 1 : ℕ) : ℤ) = ((2 ^ k + 1 : ℕ) : ℤ) * v by rw [hr]; push_cast; ring,
        _root_.zpow_mul, _root_.zpow_natCast, hδu, _root_.one_zpow, Units.val_one]
    have hl₀ : (l₀ : K) ^ (2 ^ k + 1) = 1 := by
      rw [hr, pow_mul, hl₀m, one_pow]
    have hl₀F : (l₀ : K) ∈ fixF K (2 * j) := mem_fixF_of_pow hl₀m
    set D := diag3 ν⁻¹ (ν⁻¹ * l₀⁻¹) ν⁻¹
    have hDGU : D ∈ GUJ K k := diag3_mem_GUJ (by rw [Units.val_inv_eq_inv_val, inv_pow, hν, inv_one])
      (by rw [Units.val_mul, mul_pow, Units.val_inv_eq_inv_val, Units.val_inv_eq_inv_val, inv_pow,
        inv_pow, hν, hl₀, inv_one, one_mul])
    set A' : GL (Fin 3) K := (A : GL (Fin 3) K) * D
    have hA'GU : A' ∈ GUJ K k := (GUJ K k).mul_mem A.2 hDGU
    have hA'det : (A' : Matrix (Fin 3) (Fin 3) K).det = 1 := by
      rw [Units.val_mul, det_mul, det_diag3]
      have : ((A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K).det = (δ₀ : K) := rfl
      rw [this, hsplit]
      push_cast
      field_simp
    have hA'SU : A' ∈ SUJ K 2 k := ⟨hA'det, hA'GU⟩
    let g : PSUJ K 2 k := proj K 2 k ⟨A', hA'SU⟩
    refine ⟨g, ?_⟩
    intro y hy
    obtain ⟨x, rfl⟩ := proj_surjective y
    obtain ⟨c, hc, hcx⟩ := hH x hy
    let x' : SUJ K 2 k := ⟨A'⁻¹ * x * A', (SUJ K 2 k).mul_mem ((SUJ K 2 k).mul_mem
      ((SUJ K 2 k).inv_mem hA'SU) x.2) hA'SU⟩
    have hx' : proj K 2 k x' ∈ M4E K k hF j := by
      refine proj_mem_M4E_of_scalar hF hsub x' hc ?_
      -- `D⁻¹ M D` rescales the entries by ratios in `{1, λ₀^{±1}}`
      have hm : mx x' = (((D⁻¹ : GL (Fin 3) K)) : Matrix (Fin 3) (Fin 3) K) *
          (((A : GL (Fin 3) K)⁻¹ * (x : GL (Fin 3) K) * A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *
          (D : Matrix (Fin 3) (Fin 3) K) := by
        show (((A' ⁻¹ * x * A' : GL (Fin 3) K)) : Matrix (Fin 3) (Fin 3) K) = _
        simp only [A', _root_.mul_inv_rev, Units.val_mul, Matrix.mul_assoc]
      intro a b
      rw [Matrix.smul_apply, smul_eq_mul, hm, diag3_inv_val, diag3_val, mul_diagonal, diagonal_mul]
      set M := (((A : GL (Fin 3) K)⁻¹ * (x : GL (Fin 3) K) * A : GL (Fin 3) K) :
        Matrix (Fin 3) (Fin 3) K)
      have hcM : c * M a b ∈ fixF K (2 * j) := hfj (by
        have := hcx a b; rwa [Matrix.smul_apply, smul_eq_mul] at this)
      have hl0 : (l₀ : K) ≠ 0 := l₀.ne_zero
      have hν0 : (ν : K) ≠ 0 := ν.ne_zero
      fin_cases a <;> fin_cases b <;> simp <;> field_simp <;>
        first
        | exact hcM
        | (rw [show c * (l₀ : K) * M _ _ = (l₀ : K) * (c * M _ _) by ring];
           exact mul_mem hl₀F hcM)
        | (rw [div_eq_mul_inv, show c * M _ _ * (l₀ : K)⁻¹ = (l₀ : K)⁻¹ * (c * M _ _) by ring];
           exact mul_mem (inv_mem hl₀F) hcM)
    refine ⟨proj K 2 k x', hx', ?_⟩
    show g * proj K 2 k x' * g⁻¹ = proj K 2 k x
    rw [← map_inv, ← map_mul, ← map_mul]
    congr 1
    apply Subtype.ext
    simp only [x', Subgroup.coe_mul, Subgroup.coe_inv]
    group

end CDCompact.HartleyCover
