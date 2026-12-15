/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Singer

/-!
# (N-a) in the `𝔽_{q⁶}` model: normalizers of Singer subgroups

`L / K` of degree `3`, with the hermitian form `B(x, y) = Tr(x^{q³} y)` and Witt coordinates
(`SingerForm.lean`). `sgRho : μ_{q²−q+1}(L) →* SUJ` is `l ↦ m_l`, `sgC` is the twisted Frobenius
`φ ∘ m_b`.

Main result `normalizer_le_sgM5`: for every `E ≠ 1` inside `sgRho.range / Z`, `N_G(E)` lies in
`(sgRho.range ⊔ ⟨sgC⟩) / Z` (order `3(q² − q + 1)/d`).

Proof: an element `Y ∈ SUJ` with `Y m_l Y⁻¹ = m_{l'}` (`l ∉ K`, so `K[l] = L`) gives, via
`T = ` its `K`-linear map of `L`, a `K`-algebra map `ψ` with `T(z y) = ψ(z) T(y)`
(`exists_algHom_of_conj`); `ψ` is a Frobenius power `z ↦ z^{q^{2n}}` (`algHom_eq_pow`), so
`T ∘ (φ m_b)^{3-n}` is `L`-linear, i.e. a multiplication `m_c`; isometry and `det = 1` force
`c^{q³+1} = 1 = N(c)`, hence `c ∈ μ_{q²−q+1}` (`mem_range_of_commute`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open CFSG.LocalAnalysis.ComponentInitial CFSG.ClassicalGroups.UnitaryFlag

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable {L : Type} [Field L] [Finite L] [CharP L 2] [Algebra K L] (hL : Module.finrank K L = 3)
variable (h : UnitaryFieldData 2 k K)

/-! ### Matrices back to linear maps of `L` -/

include hL in
/-- The `K`-linear map of `L` whose matrix in Witt coordinates is `M`. -/
def sgT (M : Matrix (Fin 3) (Fin 3) K) : L →ₗ[K] L :=
  (singerCoord hL h).symm.toLinearMap ∘ₗ Matrix.toLin' M ∘ₗ (singerCoord hL h).toLinearMap

theorem singerMat_sgT (M : Matrix (Fin 3) (Fin 3) K) : singerMat hL h (sgT hL h M) = M := by
  have e : (singerCoord hL h).toLinearMap ∘ₗ sgT hL h M ∘ₗ (singerCoord hL h).symm.toLinearMap =
      Matrix.toLin' M := by
    ext v; simp [sgT]
  rw [singerMat, e, LinearMap.toMatrix'_toLin']

theorem singerMat_injective : Function.Injective (singerMat (L := L) hL h) := by
  intro T U hTU
  apply LinearMap.ext; intro x
  have := congrArg (fun M => M *ᵥ singerCoord hL h x) hTU
  simp only [singerMat_mulVec, LinearEquiv.symm_apply_apply] at this
  exact (singerCoord hL h).injective this

theorem sgT_singerMat (T : L →ₗ[K] L) : sgT hL h (singerMat hL h T) = T :=
  singerMat_injective hL h (singerMat_sgT hL h _)

theorem sgT_mul (M N : Matrix (Fin 3) (Fin 3) K) :
    sgT (L := L) hL h (M * N) = sgT hL h M ∘ₗ sgT hL h N :=
  singerMat_injective hL h (by rw [singerMat_comp, singerMat_sgT, singerMat_sgT, singerMat_sgT])

theorem sgT_one : sgT (L := L) hL h 1 = 1 := by
  apply singerMat_injective hL h
  have := singerMat_smul_one hL h (1 : K)
  rw [one_smul, map_one] at this
  rw [singerMat_sgT, this]

theorem sgT_inv_apply (Y : SUJ K 2 k) (x : L) :
    sgT hL h (mx Y⁻¹) (sgT hL h (mx Y) x) = x := by
  rw [← LinearMap.comp_apply, ← sgT_mul, ← mx_mul, inv_mul_cancel, mx_one, sgT_one]
  rfl

theorem sgT_injective (Y : SUJ K 2 k) : Function.Injective (sgT hL h (mx Y)) := fun a b hab => by
  rw [← sgT_inv_apply hL h Y a, hab, sgT_inv_apply]

theorem coord_sgT (M : Matrix (Fin 3) (Fin 3) K) (x : L) :
    singerCoord hL h (sgT hL h M x) = M *ᵥ singerCoord hL h x := by
  have := singerMat_mulVec hL h (sgT hL h M) (singerCoord hL h x)
  rw [singerMat_sgT, LinearEquiv.symm_apply_apply] at this
  exact this.symm

/-! ### The Singer cycle `sgRho.range` and the twisted Frobenius `sgC` -/

/-- `μ_{q²−q+1}(L) → SUJ`, `l ↦ m_l`. -/
def sgRho : rootsOfUnity (nS k) L →* SUJ K 2 k := (singerHom hL h).comp (muS hL h)

theorem mx_sgRho (l : rootsOfUnity (nS k) L) :
    mx (sgRho hL h l) = singerMat hL h (mulU (K := K) (l : Lˣ) : Module.End K L) := rfl

/-- The twisted Frobenius `φ ∘ m_b ∈ SU(L, B)`. -/
def sgV : singerSU K L h := ⟨_, (exists_twisted_frob hL h).choose_spec.2.1⟩

/-- The twisted Frobenius in `SUJ`. -/
def sgC : SUJ K 2 k := singerHom hL h (sgV hL h)

theorem sgV_apply (z y : L) :
    ((sgV hL h).1 : Module.End K L) (z * y) = z ^ pq k 2 * ((sgV hL h).1 : Module.End K L) y := by
  have hF := h.card_eq_sq
  simp only [sgV, Units.val_mul, Module.End.mul_apply, mulU_apply, frobU_apply, frobL_apply hF]
  rw [mul_pow, mul_pow, mul_pow]; ring

theorem sgV_pow_apply (m : ℕ) (z y : L) :
    (((sgV hL h).1 : Module.End K L) ^ m) (z * y) =
      z ^ pq k 2 ^ m * (((sgV hL h).1 : Module.End K L) ^ m) y := by
  induction m generalizing y with
  | zero => simp only [pow_zero, Module.End.one_apply, pow_one]
  | succ m ih =>
    rw [pow_succ', Module.End.mul_apply, Module.End.mul_apply, ih, sgV_apply, ← pow_mul,
      pow_succ]

theorem sgT_mx_sgC_pow (m : ℕ) :
    sgT hL h (mx (sgC hL h ^ m)) = ((sgV hL h).1 : Module.End K L) ^ m := by
  rw [sgC, ← map_pow, mx_singerHom, sgT_singerMat]
  simp [Units.val_pow_eq_pow_val]

/-! ### Elements commuting with all multiplications are in the Singer cycle -/

include hL in
theorem mem_range_of_commute (Y : SUJ K 2 k)
    (hY : ∀ z y : L, sgT hL h (mx Y) (z * y) = z * sgT hL h (mx Y) y) :
    Y ∈ (sgRho hL h).range := by
  have hF := h.card_eq_sq
  set c := sgT hL h (mx Y) 1 with hc
  have hT : ∀ y, sgT hL h (mx Y) y = y * c := fun y => by simpa using hY y 1
  have hc0 : c ≠ 0 := fun h0 => one_ne_zero (sgT_injective hL h Y (by rw [← hc, h0, map_zero]))
  have hTl : sgT hL h (mx Y) = Algebra.lmul K L c := by
    ext y; rw [hT]; simp [mul_comm]
  -- the norm
  have hnorm : Algebra.norm K c = 1 := by
    rw [Algebra.norm_apply, ← hTl, ← singerMat_det hL h, singerMat_sgT]
    exact Y.2.1
  have hN : c ^ (pq k 4 + pq k 2 + 1) = 1 := by
    rw [← algebraMap_norm hF hL, hnorm, map_one]
  -- isometry
  have hbar : (mx Y).map h.bar = (mx Y).map (unitaryInvolution K 2 k) := by
    ext a b
    simp [UnitaryFieldData.bar_apply, unitaryInvolution_apply, iterateFrobenius_def]
  have hiso := (gramForm_isometry_iff h (antidiag 3) (mx Y)).2 (by rw [hbar]; exact Y.2.2)
  have hform : ∀ x y, singerForm h (x * c) (y * c) = singerForm h x y := fun x y => by
    rw [← hT, ← hT, ← singerCoord_form hL h, ← singerCoord_form hL h, coord_sgT, coord_sgT, hiso]
  have htr : ∀ y, Algebra.trace K L ((c ^ (pq k 3 + 1) - 1) * y) = 0 := fun y => by
    have := hform 1 y
    rw [singerForm_apply, singerForm_apply, one_mul, one_pow, one_mul] at this
    rw [sub_mul, map_sub, one_mul, ← this, sub_eq_zero]
    congr 1; ring
  have hU : c ^ (pq k 3 + 1) = 1 := by
    set e := c ^ (pq k 3 + 1) - 1
    have he : e ^ pq k 3 = 0 := singerForm_separatingLeft hL h _ fun y => by
      rw [singerForm_apply, pow_pq_pow, show 3 + 3 = 6 from rfl, pow_pq_six hF hL]
      exact htr y
    exact sub_eq_zero.mp (pow_eq_zero_iff (by positivity) |>.mp he)
  have hS : c ^ nS k = 1 := by
    rw [pq_split, pow_add, pow_mul', hU, one_pow, one_mul] at hN
    exact hN
  let u : Lˣ := Units.mk0 c hc0
  have hu : u ∈ rootsOfUnity (nS k) L := by
    rw [mem_rootsOfUnity]; ext; simp [u, hS]
  refine ⟨⟨u, hu⟩, mx_injective ?_⟩
  rw [mx_sgRho]
  have e : (mulU (K := K) u : Module.End K L) = sgT hL h (mx Y) := by
    ext y; rw [mulU_apply, hT]; simp [u, mul_comm]
  rw [e, singerMat_sgT]

/-! ### `K[l] = L` and the Galois group -/

include hL in
theorem adjoin_eq_top_of_not_mem {l : L} (hl : ∀ r : K, algebraMap K L r ≠ l) :
    Algebra.adjoin K {l} = ⊤ := by
  have hmul := Module.finrank_mul_finrank K (IntermediateField.adjoin K {l}) L
  have hdvd : Module.finrank K (IntermediateField.adjoin K {l}) ∣ 3 :=
    ⟨_, by rw [hmul, hL]⟩
  rcases (Nat.dvd_prime Nat.prime_three).1 hdvd with h1 | h3
  · exfalso
    have hb := IntermediateField.finrank_eq_one_iff.1 h1
    have hlF : l ∈ IntermediateField.adjoin K {l} := IntermediateField.mem_adjoin_simple_self K l
    rw [hb, IntermediateField.mem_bot] at hlF
    obtain ⟨r, hr⟩ := hlF
    exact hl r hr
  · have htop : IntermediateField.adjoin K {l} = ⊤ :=
      IntermediateField.eq_of_le_of_finrank_eq le_top
        (by rw [h3, IntermediateField.finrank_top', hL])
    rw [← IntermediateField.adjoin_toSubalgebra, htop, IntermediateField.top_toSubalgebra]

include hL in
/-- A `K`-linear bijection conjugating `m_l` (`l ∉ K`) to `m_{l'}` is `ψ`-semilinear for a
`K`-algebra map `ψ`. -/
theorem exists_algHom_of_conj (T : L →ₗ[K] L) (hinj : Function.Injective T) {l l' : L}
    (hl : ∀ r : K, algebraMap K L r ≠ l) (hTl : ∀ y, T (l * y) = l' * T y) :
    ∃ ψ : L →ₐ[K] L, ∀ z y, T (z * y) = ψ z * T y := by
  have ha : T 1 ≠ 0 := fun h0 => one_ne_zero (hinj (by rw [h0, map_zero]))
  let R : Subalgebra K L :=
    { carrier := {z | ∀ y, T (z * y) = T z * (T 1)⁻¹ * T y}
      mul_mem' := fun {z w} hz hw y => by
        show T (z * w * y) = T (z * w) * (T 1)⁻¹ * T y
        rw [mul_assoc, hz, hw, hz w]; ring
      one_mem' := fun y => by
        show T (1 * y) = T 1 * (T 1)⁻¹ * T y
        rw [one_mul, mul_inv_cancel₀ ha, one_mul]
      add_mem' := fun {z w} hz hw y => by
        show T ((z + w) * y) = T (z + w) * (T 1)⁻¹ * T y
        rw [add_mul, map_add, map_add, hz, hw]; ring
      zero_mem' := fun y => by
        show T (0 * y) = T 0 * (T 1)⁻¹ * T y
        simp
      algebraMap_mem' := fun r y => by
        show T (algebraMap K L r * y) = T (algebraMap K L r) * (T 1)⁻¹ * T y
        rw [← Algebra.smul_def, Algebra.algebraMap_eq_smul_one, map_smul, map_smul,
          smul_mul_assoc, smul_mul_assoc, mul_inv_cancel₀ ha, one_mul] }
  have hlR : l ∈ R := fun y => by
    rw [hTl, show T l = l' * T 1 by simpa using hTl 1, mul_inv_cancel_right₀ ha]
  have hR : R = ⊤ := top_unique (by
    rw [← adjoin_eq_top_of_not_mem hL hl]
    exact Algebra.adjoin_le (Set.singleton_subset_iff.2 hlR))
  have hall : ∀ z y, T (z * y) = T z * (T 1)⁻¹ * T y := fun z => by
    have : z ∈ R := by rw [hR]; exact Algebra.mem_top
    exact this
  refine ⟨{ toFun := fun z => T z * (T 1)⁻¹
            map_one' := mul_inv_cancel₀ ha
            map_mul' := fun z w => by
              show T (z * w) * (T 1)⁻¹ = T z * (T 1)⁻¹ * (T w * (T 1)⁻¹)
              rw [hall z w]; ring
            map_zero' := by simp
            map_add' := fun z w => by
              show T (z + w) * (T 1)⁻¹ = T z * (T 1)⁻¹ + T w * (T 1)⁻¹
              rw [map_add, add_mul]
            commutes' := fun r => by
              show T (algebraMap K L r) * (T 1)⁻¹ = algebraMap K L r
              rw [Algebra.algebraMap_eq_smul_one, map_smul, smul_mul_assoc,
                mul_inv_cancel₀ ha] }, fun z y => hall z y⟩

include hL in
/-- Every `K`-algebra endomorphism of `L` is `z ↦ z^{q^{2n}}`, `n < 3`. -/
theorem algHom_eq_pow (hF : Nat.card K = (2 ^ k) ^ 2) (ψ : L →ₐ[K] L) :
    ∃ n : ℕ, n < 3 ∧ ∀ z, ψ z = z ^ pq k 2 ^ n := by
  letI := Fintype.ofFinite K
  obtain ⟨⟨n, hn⟩, hψ⟩ := (FiniteField.bijective_frobeniusAlgHom_pow K L).2 ψ
  refine ⟨n, hL ▸ hn, fun z => ?_⟩
  rw [← hψ]
  simp only [AlgHom.coe_pow, FiniteField.coe_frobeniusAlgHom, pow_iterate]
  rw [← Nat.card_eq_fintype_card, hF]

/-! ### The key lemma -/

include hL in
theorem mem_sup_of_conj (Y x : SUJ K 2 k) (hx : x ∈ (sgRho hL h).range)
    (hxZ : x ∉ Subgroup.center (SUJ K 2 k)) (hYx : Y * x * Y⁻¹ ∈ (sgRho hL h).range) :
    Y ∈ (sgRho hL h).range ⊔ Subgroup.zpowers (sgC hL h) := by
  have hF := h.card_eq_sq
  obtain ⟨l, rfl⟩ := hx
  obtain ⟨l', hl'⟩ := hYx
  have hlK : ∀ r : K, algebraMap K L r ≠ ((l : Lˣ) : L) := by
    intro r hr
    apply hxZ
    apply scalar_mem_center (r := r)
    apply mx_singerHom_scalar hL h
    ext y
    show ((l : Lˣ) : L) * y = r • y
    rw [← hr, Algebra.smul_def]
  -- `T m_l = m_{l'} T`
  have hmat : mx Y * mx (sgRho hL h l) = mx (sgRho hL h l') * mx Y := by
    rw [hl', ← mx_mul, ← mx_mul, inv_mul_cancel_right]
  have hlin := congrArg (sgT hL h) hmat
  rw [sgT_mul, sgT_mul, mx_sgRho, mx_sgRho, sgT_singerMat, sgT_singerMat] at hlin
  have hTl : ∀ y, sgT hL h (mx Y) (((l : Lˣ) : L) * y) =
      ((l' : Lˣ) : L) * sgT hL h (mx Y) y := fun y => by
    have := LinearMap.congr_fun hlin y
    simpa [mulU_apply] using this
  obtain ⟨ψ, hψ⟩ := exists_algHom_of_conj hL _ (sgT_injective hL h Y) hlK hTl
  obtain ⟨n, hn, hψn⟩ := algHom_eq_pow hL hF ψ
  have hcomm : ∀ z y : L, sgT hL h (mx (Y * sgC hL h ^ (3 - n))) (z * y) =
      z * sgT hL h (mx (Y * sgC hL h ^ (3 - n))) y := fun z y => by
    rw [mx_mul, sgT_mul, sgT_mx_sgC_pow, LinearMap.comp_apply, LinearMap.comp_apply,
      sgV_pow_apply, hψ, hψn, ← pow_mul, ← pow_add, Nat.sub_add_cancel hn.le]
    congr 1
    rw [show pq k 2 ^ 3 = pq k 6 by simp only [pq, ← pow_mul]; ring_nf, pow_pq_six hF hL]
  have h1 := mem_range_of_commute hL h _ hcomm
  have e : Y = Y * sgC hL h ^ (3 - n) * (sgC hL h ^ (3 - n))⁻¹ := by group
  rw [e]
  exact Subgroup.mul_mem _ (Subgroup.mem_sup_left h1)
    (Subgroup.mem_sup_right (Subgroup.inv_mem _ (Subgroup.pow_mem _ (Subgroup.mem_zpowers _) _)))

/-! ### The Singer data for `sgRho`, `sgC` (as in `exists_singer_L`) -/

include hL in
theorem sgRho_injective : Function.Injective (sgRho hL h) :=
  (singerHom_injective hL h).comp (fun a b hab => Subtype.ext (mulU_injective
    (congrArg Subtype.val hab)))

include hL in
theorem card_sgRho : Nat.card (sgRho hL h).range = nS k := by
  rw [← Nat.card_congr (MonoidHom.ofInjective (sgRho_injective hL h)).toEquiv]
  exact card_rootsOfUnity_L h.card_eq_sq hL ⟨pq k 1 + 1, nS_mul_succ.symm⟩

include hL in
theorem center_le_sgRho (hk : 2 ≤ k) : Subgroup.center (SUJ K 2 k) ≤ (sgRho hL h).range := by
  have hF := h.card_eq_sq
  have hq : 2 ^ k ≠ 2 := by
    intro h2; have : 2 ^ 2 ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk; omega
  intro z hz
  obtain ⟨r, hr⟩ := (mem_center_iff hF hq).1 hz
  have hsc := (scalar_mem_SUJ_iff r).1 (hr ▸ z.2)
  have h2 : 2 ≤ pq k 1 := by
    rw [pq, pow_one]; exact le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) hk)
  have e : nS k = (pq k 1 + 1) * (pq k 1 - 2) + 3 := by
    have h1 := pq_le (k := k)
    zify [h1, h2]; push_cast; ring
  have h3 : r ^ (pq k 1 + 1) = 1 := by rw [pq, pow_one]; exact hsc.2
  have hr' : r ^ nS k = 1 := by rw [e, pow_add, pow_mul, h3, hsc.1, one_pow, one_mul]
  set l : Lˣ := Units.map (algebraMap K L).toMonoidHom r
  have hl : l ∈ rootsOfUnity (nS k) L := by
    rw [mem_rootsOfUnity]
    show (Units.map (algebraMap K L).toMonoidHom r) ^ nS k = 1
    rw [← map_pow, hr', map_one]
  refine ⟨⟨l, hl⟩, mx_injective ?_⟩
  rw [sgRho, MonoidHom.comp_apply, mx_singerHom_scalar hL h _ (r := (r : K))]
  · simp [mx, hr, Matrix.scalar_apply]
  · apply LinearMap.ext; intro x
    show (algebraMap K L (r : K)) * x = (r : K) • x
    exact (Algebra.smul_def (r : K) x).symm

include hL in
theorem sgC_conj : ∀ s ∈ (sgRho hL h).range, sgC hL h * s * (sgC hL h)⁻¹ = s ^ pq k 2 := by
  have hF := h.card_eq_sq
  rintro _ ⟨l, rfl⟩
  have key := twisted_conj_mulU (K := K) (exists_twisted_frob hL h).choose l.1
  have hl' : Units.map (frobL (K := K) (L := L)).toRingEquiv.toRingHom.toMonoidHom l.1 =
      l.1 ^ pq k 2 := Units.ext (by
    simp only [Units.coe_map, MonoidHom.coe_coe, Units.val_pow_eq_pow_val]
    exact frobL_apply hF _)
  rw [hl'] at key
  have key' : sgV hL h * muS hL h l * (sgV hL h)⁻¹ = (muS hL h l) ^ pq k 2 := by
    apply Subtype.ext
    simp only [Subgroup.coe_mul, Subgroup.coe_inv, SubgroupClass.coe_pow]
    exact key.trans (map_pow _ _ _)
  show singerHom hL h (sgV hL h) * singerHom hL h (muS hL h l) * (singerHom hL h (sgV hL h))⁻¹ =
    (singerHom hL h (muS hL h l)) ^ pq k 2
  rw [← MonoidHom.map_inv, ← MonoidHom.map_mul, ← MonoidHom.map_mul, key', MonoidHom.map_pow]

include hL in
theorem sgC_cube : sgC hL h ^ 3 ∈ Subgroup.center (SUJ K 2 k) := by
  have hF := h.card_eq_sq
  apply scalar_mem_center (r := Algebra.norm K ((exists_twisted_frob hL h).choose : L))
  rw [sgC, ← MonoidHom.map_pow, mx_singerHom]
  show singerMat hL h (((frobU * mulU (exists_twisted_frob hL h).choose) ^ 3 :
    (Module.End K L)ˣ) : Module.End K L) = _
  rw [twisted_cube hF hL, singerMat_smul_one]

include hL in
theorem sgC_not_mem : sgC hL h ∉ (sgRho hL h).range := by
  rintro ⟨l, hl⟩
  have h1 : sgV hL h = muS hL h l := singerHom_injective hL h hl.symm
  have h2 := congrArg (fun T : singerSU K L h => ((T.1 : Module.End K L))) h1
  simp only [muS, MonoidHom.coe_mk, OneHom.coe_mk] at h2
  apply frobL_ne_one (K := K) hL
  ext x
  have hx := LinearMap.congr_fun h2 x
  have h1' := LinearMap.congr_fun h2 1
  simp only [sgV, Units.val_mul, Module.End.mul_apply, mulU_apply, frobU_apply, mul_one] at hx h1'
  rw [map_mul, h1'] at hx
  rw [AlgEquiv.one_apply]
  have hb0 : ((l : Lˣ) : L) ≠ 0 := Units.ne_zero _
  exact mul_left_cancel₀ hb0 hx

/-! ### In `PSUJ` -/

variable (K) in
/-- The explicit Singer cycle `M5C` of `PSUJ`. -/
def sgM5C : Subgroup (PSUJ K 2 k) := (sgRho hL h).range.map (proj K 2 k)

variable (K) in
/-- The explicit Singer normalizer `M5` of `PSUJ`. -/
def sgM5 : Subgroup (PSUJ K 2 k) :=
  ((sgRho hL h).range ⊔ Subgroup.zpowers (sgC hL h)).map (proj K 2 k)

theorem card_sgM5C (hk : 2 ≤ k) :
    Nat.card (sgM5C K hL h) * u3d (2 ^ k) = (2 ^ k) ^ 2 - 2 ^ k + 1 := by
  rw [sgM5C, card_map_proj' h.card_eq_sq hk (center_le_sgRho hL h hk), card_sgRho, nS_eq]

theorem card_sgM5 (hk : 2 ≤ k) :
    Nat.card (sgM5 K hL h) * u3d (2 ^ k) = 3 * ((2 ^ k) ^ 2 - 2 ^ k + 1) := by
  have hZ := center_le_sgRho hL h hk
  rw [sgM5, card_map_proj' h.card_eq_sq hk (hZ.trans le_sup_left),
    Subgroup.card_sup_zpowers_of_pow_three_mem (fun s hs => by rw [sgC_conj hL h s hs]; exact pow_mem hs _)
      (hZ (sgC_cube hL h)) (sgC_not_mem hL h), card_sgRho, nS_eq]

/-- **(N-a) in the model**: `N_G(E) ≤ M5` for every `E ≠ 1` inside the Singer cycle `M5C`. -/
theorem normalizer_le_sgM5 (hk : 2 ≤ k) {E : Subgroup (PSUJ K 2 k)} (hE : E ≠ ⊥)
    (hEle : E ≤ sgM5C K hL h) : Subgroup.normalizer (E : Set (PSUJ K 2 k)) ≤ sgM5 K hL h := by
  intro n hn
  obtain ⟨Y, rfl⟩ := QuotientGroup.mk'_surjective _ n
  obtain ⟨e, he⟩ := (Subgroup.ne_bot_iff_exists_ne_one).1 hE
  obtain ⟨x, hx, hxe⟩ := hEle e.2
  have hxZ : x ∉ Subgroup.center (SUJ K 2 k) := fun hz => he (Subtype.ext (by
    rw [← hxe]; exact (QuotientGroup.eq_one_iff x).2 hz))
  have hconj := (Subgroup.mem_normalizer_iff.1 hn e).1 e.2
  rw [← hxe] at hconj
  obtain ⟨s, hs, hse⟩ := hEle hconj
  have hYx : Y * x * Y⁻¹ ∈ (sgRho hL h).range := by
    have hq : proj K 2 k s = proj K 2 k (Y * x * Y⁻¹) := by rw [hse]; simp [map_mul, map_inv]
    have := (QuotientGroup.eq (s := Subgroup.center (SUJ K 2 k))).1 hq
    have h2 := center_le_sgRho hL h hk this
    have := Subgroup.mul_mem _ hs h2
    simpa using this
  exact ⟨Y, mem_sup_of_conj hL h Y x hx hxZ hYx, rfl⟩

end CDCompact.HartleyCover
