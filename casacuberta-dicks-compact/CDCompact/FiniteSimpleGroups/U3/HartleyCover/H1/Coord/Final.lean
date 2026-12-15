/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Coord.Epsilon
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Coord.Reduce
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Subfield.M4Listed

/-!
# (H1) steps 8–9: `coordRecognition`, `subfieldRecognition`

* `ιSU ι hσι : SU₃(K₀) →* SU₃(K)`, entrywise `ι` (a ring hom with `σ ∘ ι = ι ∘ σ₀`); its range is
  `subSU f` when `img ι ⊆ fixF(2f)` (`range_ιSU`, by cardinality).
* `coordRecognition_placed`: for placed `Φ`, with `α = c·ι`, `e = c σ(c)`, `N(μ) = e` and
  `A = diag(μ, μ/c, σ(μ)⁻¹) ∈ GU`, `Φ = proj ∘ conj_A ∘ ιSU` on `Q₀`, `J₀` and `Z₀`, hence everywhere
  (`genQJ_sup_center`).
* `coordRecognition hF hk`: the image of a placed `Φ` is a `GU`-conjugate of `subSU f`;
* `subfieldRecognition hF hk`: steps 1–2 (`exists_placed`) and `coordRecognition`.
-/

open Subgroup (conjugateBy conjugateBy_mul conjugateBy_one)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)
variable {K₀ : Type} [Field K₀] [Finite K₀] [CharP K₀ 2] {f : ℕ}
variable (hF₀ : Nat.card K₀ = (2 ^ f) ^ 2)
variable (hk : 2 ≤ k)

local notation "σ" => unitaryInvolution K 2 k
local notation "σ₀" => unitaryInvolution K₀ 2 f

/-! ### The entrywise homomorphism -/

section IotaSU

variable (ι : K₀ →+* K)
  (hσι : ∀ x : K₀, unitaryInvolution K 2 k (ι x) = ι (unitaryInvolution K₀ 2 f x))

/-- `SU₃(K₀) → SU₃(K)`, entrywise `ι`. -/
def ιSU : SUJ K₀ 2 f →* SUJ K 2 k where
  toFun A := ⟨Matrix.GeneralLinearGroup.map ι A, by
    refine mem_SUJ_of _ ?_ fun a b => ?_
    · show ((mx A).map ι).det = 1
      rw [← RingHom.mapMatrix_apply, ← RingHom.map_det, det_mx A, map_one]
    · have h := congrArg ι (unitary_entry A a b)
      simp only [map_add, map_mul, ← hσι] at h
      show σ (ι (mx A 0 a)) * ι (mx A 2 b) + σ (ι (mx A 1 a)) * ι (mx A 1 b) +
        σ (ι (mx A 2 a)) * ι (mx A 0 b) = _
      rw [h]
      split_ifs <;> simp⟩
  map_one' := Subtype.ext (map_one _)
  map_mul' A B := Subtype.ext (map_mul _ _ _)

theorem mx_ιSU (A : SUJ K₀ 2 f) (a b : Fin 3) : mx (ιSU ι hσι A) a b = ι (mx A a b) := rfl

theorem ιSU_injective : Function.Injective (ιSU ι hσι) := by
  intro A B h
  apply mx_injective
  ext a b
  have := congrArg (fun x => mx x a b) h
  simp only [mx_ιSU] at this
  exact ι.injective this

include hF hF₀ in
theorem range_ιSU {hfk : f ∣ k} {ho : Odd (k / f)} (hf1 : 1 ≤ f)
    (hfix : ∀ x, ι x ∈ fixF K (2 * f)) : (ιSU ι hσι).range = subSU K hF hfk ho := by
  apply Subgroup.eq_of_le_of_card_ge
  · rintro _ ⟨A, rfl⟩
    rw [mem_subSU]; intro a b; exact hfix _
  · rw [card_subSU hF hfk ho hf1, MonoidHom.range_eq_map,
      Subgroup.card_map_of_injective (ιSU_injective ι hσι), Subgroup.card_top, card_SUJ hF₀]

end IotaSU

/-! ### Diagonal `GU` elements -/

include hF in
theorem diag3_mem_GUJ' {a b c : Kˣ} (h0 : σ a * c = 1) (h1 : σ b * b = 1) :
    diag3 a b c ∈ GUJ K k := by
  have h2 : σ c * a = 1 := by
    have := congrArg σ h0
    rwa [map_mul, σσ _ hF, map_one, mul_comm] at this
  rw [mem_GUJ, diag3_val]
  have hc : conjTr σ (diagonal ![(a : K), b, c]) = diagonal ![σ a, σ b, σ c] := by
    rw [conjTr, diagonal_map (map_zero σ), diagonal_transpose]
    congr 1; ext i; fin_cases i <;> rfl
  rw [hc]
  ext i j
  rw [mul_diagonal, diagonal_mul]
  fin_cases i <;> fin_cases j <;> simp [antidiag] <;> first | exact h0 | exact h1 | exact h2

theorem mx_conjSUJ_diag3 {a b c : Kˣ} (hA : diag3 a b c ∈ GUJ K k) (y : SUJ K 2 k) (i j : Fin 3) :
    mx (conjSUJ k ⟨diag3 a b c, hA⟩ y) i j =
      ![(a : K), b, c] i * mx y i j * ![((a⁻¹ : Kˣ) : K), ((b⁻¹ : Kˣ) : K), ((c⁻¹ : Kˣ) : K)] j := by
  show ((diag3 a b c * (y : GL (Fin 3) K) * (diag3 a b c)⁻¹ : GL (Fin 3) K) :
    Matrix (Fin 3) (Fin 3) K) i j = _
  rw [Units.val_mul, Units.val_mul, diag3_val, diag3_inv_val, Matrix.mul_diagonal,
    Matrix.diagonal_mul]

/-! ### The main theorem -/

include hF hF₀ hk in
/-- **Steps 3–9**: the image of a placed `Φ` is a `GU`-conjugate of `subSU f`. -/
theorem coordRecognition_placed (hf : 2 ≤ f) {Φ : SUJ K₀ 2 f →* PSUJ K 2 k}
    (hP : Placed K₀ f Φ) :
    ∃ (hfk : f ∣ k) (ho : Odd (k / f)) (A : GUJ K k),
      Φ.range = ((subSU K hF hfk ho).map (conjSUJ k A).toMonoidHom).map (proj K 2 k) := by
  classical
  have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
  obtain ⟨ι, hι⟩ := exists_ringHom_of_torus hF₀ hf (α hF₀ hP) (α_add hF hF₀ hk hP)
    (α_one_ne hF hF₀ hk hf hP) (α_torus hF hF₀ hk hP)
  have hc : α hF₀ hP 1 ≠ 0 := α_one_ne hF hF₀ hk hf hP
  set c := α hF₀ hP 1 with hcdef
  -- `ψ(b) = ρ(t₀(b))₀₂`
  let tB : K₀ → SUJ K₀ 2 f := fun b =>
    if h : b + σ₀ b + σ₀ 0 * 0 = 0 then uElt hF₀ h else 1
  have hψ : ∀ a, cB hP (tB (a * σ₀ a)) = c * ι a * σ (c * ι a) := by
    intro a
    have hcond : a * σ₀ a + σ₀ (a * σ₀ a) + σ₀ 0 * 0 = 0 := by
      rw [map_mul, σσ a hF₀, mul_zero, add_zero, mul_comm (σ₀ a)]
      exact CharTwo.add_self_eq_zero _
    have e : tB (a * σ₀ a) = uA hF₀ a * uA hF₀ a := by
      simp only [tB, dif_pos hcond]
      apply mx_injective
      rw [mx_uElt, ← pow_two, mx_sq_of_mem_unip hF₀ (uA_mem hF₀ a), uA_01]
    rw [e, cB_sq hF hF₀ hk hP (uA_mem hF₀ a), uA_01, hι a]
  obtain ⟨hfk, ho, hfix, hσι⟩ := parity hF hF₀ hf ι hc (fun b => cB hP (tB b)) hψ
  -- normalizing element
  set e := eN hF₀ hP with hedef
  have hec : e = c * σ c := rfl
  have he : e ≠ 0 := eN_ne hF hF₀ hk hf hP
  have hσe : σ e = e := by rw [hec, map_mul, σσ _ hF, mul_comm]
  obtain ⟨μ, hμ⟩ := exists_mul_σ_eq hF (by omega) hσe
  have hμ0 : μ ≠ 0 := by rintro rfl; rw [zero_mul] at hμ; exact he hμ.symm
  have hσμ0 : σ μ ≠ 0 := (map_ne_zero _).2 hμ0
  have hσc0 : σ c ≠ 0 := (map_ne_zero _).2 hc
  have hσμ0' : iterateFrobenius K 2 k μ ≠ 0 := hσμ0
  set d0 : Kˣ := Units.mk0 μ hμ0
  set d1 : Kˣ := Units.mk0 (μ / c) (div_ne_zero hμ0 hc)
  set d2 : Kˣ := Units.mk0 (σ μ)⁻¹ (inv_ne_zero hσμ0)
  have hA : diag3 d0 d1 d2 ∈ GUJ K k := by
    refine diag3_mem_GUJ' hF ?_ ?_
    · simp only [d0, d2, Units.val_mk0]; field_simp
    · simp only [d1, Units.val_mk0, map_div₀]
      field_simp
      linear_combination hμ.trans hec
  set A : GUJ K k := ⟨diag3 d0 d1 d2, hA⟩
  set Ψ : SUJ K₀ 2 f →* PSUJ K 2 k :=
    (proj K 2 k).comp ((conjSUJ k A).toMonoidHom.comp (ιSU ι hσι))
  have hΨ : ∀ x, Ψ x = proj K 2 k (conjSUJ k A (ιSU ι hσι x)) := fun _ => rfl
  have hμ' : μ * σ μ = c * σ c := hμ.trans hec
  -- agreement on `Q₀`
  have hU : ∀ u ∈ unip K₀ 2 f, Φ u = Ψ u := by
    intro u hu
    rw [← (lift_spec hP hu).2, hΨ]
    congr 1
    apply mx_injective
    ext i j
    rw [mx_conjSUJ_diag3, mx_ιSU, mx_eq_uMat hF (lift_spec hP hu).1]
    change (uMat k (cA hP u) (cB hP u)) i j = _
    rw [cA_eq_α hF hF₀ hk hP hu, hι, cB_eq hF hF₀ hk hf hP ι hι hσι hu, mx_eq_uMat hF₀ hu,
      show eN hF₀ hP = μ * σ μ from hμ.symm]
    have hd0 : ((d0 : Kˣ) : K) = μ := rfl
    have hd0i : ((d0⁻¹ : Kˣ) : K) = μ⁻¹ := by rw [Units.val_inv_eq_inv_val, hd0]
    have hd1 : ((d1 : Kˣ) : K) = μ / c := rfl
    have hd1i : ((d1⁻¹ : Kˣ) : K) = c / μ := by rw [Units.val_inv_eq_inv_val, hd1, inv_div]
    have hd2 : ((d2 : Kˣ) : K) = (σ μ)⁻¹ := rfl
    have hd2i : ((d2⁻¹ : Kˣ) : K) = σ μ := by rw [Units.val_inv_eq_inv_val, hd2, inv_inv]
    fin_cases i <;> fin_cases j <;>
      simp only [uMat, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
        Matrix.empty_val', Matrix.cons_val_fin_one, map_zero, map_one, mul_zero, zero_mul,
        hd0, hd0i, hd1, hd1i, hd2, hd2i, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Matrix.vecHead, Matrix.vecTail, Function.comp_apply, Fin.succ_zero_eq_one, Fin.succ_one_eq_two,
        map_mul, hσι] <;>
      first
      | rfl
      | (field_simp <;> ring1)
      | (field_simp; linear_combination (-ι (σ₀ (mx u 0 1))) * hμ')
  -- agreement on `J₀`
  have hW : Φ (wJ K₀ f) = Ψ (wJ K₀ f) := by
    obtain ⟨Y, hY, hYm⟩ := exists_W hF hF₀ hk hf hP
    rw [hY, hΨ]
    congr 1
    apply mx_injective
    ext i j
    rw [hYm, mx_conjSUJ_diag3, mx_ιSU, mx_wJ]
    fin_cases i <;> fin_cases j <;> simp [wMat, d0, d2, hμ0, hσμ0, ← hedef] <;>
      first
      | rfl
      | (rw [← hμ]; rfl)
      | (rw [← hμ, _root_.mul_inv_rev]; rfl)
  -- agreement on `Z₀`
  have hZ : ∀ z ∈ Subgroup.center (SUJ K₀ 2 f), Φ z = Ψ z := by
    intro z hz
    have h1 : Φ z = 1 := by rw [← MonoidHom.mem_ker, hP.hker]; exact hz
    rw [h1, hΨ, eq_comm, ← MonoidHom.mem_ker, ker_proj]
    obtain ⟨c', hc'⟩ := (mem_center_iff hF₀ (two_pow_ne_two hf)).1 hz
    have hzm : ∀ i j, mx z i j = if i = j then (c' : K₀) else 0 := by
      intro i j
      show ((z : GL (Fin 3) K₀) : Matrix (Fin 3) (Fin 3) K₀) i j = _
      rw [hc']
      simp [Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply, Matrix.diagonal_apply]
    refine (mem_center_iff hF (two_pow_ne_two hk)).2 ⟨Units.map ι c', ?_⟩
    apply Units.ext
    ext i j
    show mx (conjSUJ k A (ιSU ι hσι z)) i j = _
    rw [mx_conjSUJ_diag3, mx_ιSU, hzm]
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply, Matrix.diagonal_apply,
        d0, d1, d2, hμ0, hσμ0, hc] <;> field_simp [hσμ0']
  have hΦΨ : Φ = Ψ := by
    ext x
    have hx : x ∈ genQJ K₀ f ⊔ Subgroup.center (SUJ K₀ 2 f) := by
      rw [genQJ_sup_center hF₀ hf]; exact Subgroup.mem_top x
    have hle : genQJ K₀ f ⊔ Subgroup.center (SUJ K₀ 2 f) ≤ MonoidHom.eqLocus Φ Ψ := by
      refine sup_le (Subgroup.closure_le _ |>.2 ?_) (fun z hz => hZ z hz)
      rintro y (hy | hy)
      · exact hU y hy
      · rw [Set.mem_singleton_iff.1 hy]; exact hW
    exact hle hx
  refine ⟨hfk, ho, A, ?_⟩
  rw [hΦΨ, MonoidHom.range_comp, MonoidHom.range_comp,
    range_ιSU hF hF₀ ι hσι (by omega) hfix]

include hk in
/-- **Coordinate recognition**: the image of a placed
`Φ : SU₃(2^f) →* PSU₃(2^k)` (`Placed`: kernel `Z₀`, `Φ(Q₀) ≤ Q̄`, `Φ(Q₀⁻) ≤ Q̄⁻`, `Φ(T₀) ≤ T̄`) is a
`GU`-conjugate of the subfield subgroup. -/
theorem coordRecognition :
    ∀ (f : ℕ), 2 ≤ f → ∀ Φ : SUJ (KE f) 2 f →* PSUJ K 2 k, Placed (KE f) f Φ →
      ∃ (hf : f ∣ k) (ho : Odd (k / f)) (A : GUJ K k),
        Φ.range = ((subSU K hF hf ho).map (conjSUJ k A).toMonoidHom).map (proj K 2 k) :=
  fun f hf _ hP => coordRecognition_placed hF (card_KE (k := f) (by omega)) hk hf hP

include hk in
/-- **Subfield recognition** (output of (H1) steps 1–9): a subgroup `N ≅ PSU₃(2^f)`,
`f ≥ 2`, of `PSUJ K 2 k` has `f ∣ k`, `k/f` odd, and is the image of a `GU₃`-conjugate of the
subfield subgroup `subSU f = SU₃(2^f)`. Steps 1–2 (`exists_placed`) reduce it to
`coordRecognition`. -/
theorem subfieldRecognition :
    ∀ (N : Subgroup (PSUJ K 2 k)) (f : ℕ), 2 ≤ f → Nonempty (N ≃* PSUJ (KE f) 2 f) →
      ∃ (hf : f ∣ k) (ho : Odd (k / f)) (A : GUJ K k),
        N = ((subSU K hF hf ho).map (conjSUJ k A).toMonoidHom).map (proj K 2 k) := by
  intro N f hf ⟨e⟩
  set Φ : SUJ (KE f) 2 f →* PSUJ K 2 k :=
    N.subtype.comp (e.symm.toMonoidHom.comp (proj (KE f) 2 f))
  have hker : Φ.ker = Subgroup.center (SUJ (KE f) 2 f) := by
    ext x
    simp only [Φ, MonoidHom.mem_ker, MonoidHom.comp_apply, Subgroup.coe_subtype,
      MulEquiv.coe_toMonoidHom, OneMemClass.coe_eq_one, MulEquiv.map_eq_one_iff]
    rw [← MonoidHom.mem_ker, ker_proj]
  have hrange : Φ.range = N := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩; exact (e.symm _).2
    · intro hy
      obtain ⟨x, hx⟩ := proj_surjective (K := KE f) (k := f) (e ⟨y, hy⟩)
      refine ⟨x, ?_⟩
      show ((e.symm (proj (KE f) 2 f x) : N) : PSUJ K 2 k) = y
      rw [hx, MulEquiv.symm_apply_apply]
  obtain ⟨g, hg⟩ := exists_placed hF hk (card_KE (k := f) (by omega)) hf Φ hker
  obtain ⟨hfk, ho, A, hA⟩ := coordRecognition hF hk f hf _ hg
  obtain ⟨x, rfl⟩ := proj_surjective (K := K) (k := k) g
  refine ⟨hfk, ho, ⟨x⁻¹, SUJ_le_GUJ (x⁻¹).2⟩ * A, ?_⟩
  have hr : ((MulAut.conj (proj K 2 k x)).toMonoidHom.comp Φ).range =
      conjugateBy (proj K 2 k x) N := by
    rw [MonoidHom.range_comp, hrange]
  rw [hr] at hA
  have := congrArg (conjugateBy (proj K 2 k x⁻¹)) hA
  rw [conjS_image, map_inv, ← conjugateBy_mul, inv_mul_cancel, conjugateBy_one] at this
  exact this

end CDCompact.HartleyCover
