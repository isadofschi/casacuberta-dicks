/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Geo.Sylow
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Gen

/-!
# (H1) steps 1–2: placing `Φ(Q̄₀)`, `Φ(Q̄₀⁻)`, `Φ(T̄₀)`

`Φ : SU₃(q₀) →* PSU₃(q)` with kernel `Z₀`. After an inner conjugation (`exists_placed`):
`Φ(Q₀) ≤ Q̄`, `J̄ Φ(J Q₀ J) J̄ ≤ Q̄` (i.e. `Φ(Q₀⁻) ≤ Q̄⁻`) and `Φ(T₀) ≤ T̄` (`Placed`).
* Sylow (G0.3) puts `Φ(Q₀)` in `Q̄`.
* `Φ(Q₀⁻) ≤ Q̄^g`. If `g ∈ B̄` then `Φ(t₀(1) t₀⁻(1)) ∈ Q̄` has order 3, impossible; so by Bruhat
  `g = u w b` and conjugating by `u⁻¹ ∈ Q̄` gives `Φ(Q₀⁻) ≤ Q̄^w`.
* `T₀` normalizes `Q₀` and `Q₀⁻`, so (G0.4 twice) `Φ(T₀) ≤ B̄ ∩ B̄^w = T̄`.
-/

open Subgroup (mem_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)
variable {K₀ : Type} [Field K₀] [Finite K₀] [CharP K₀ 2] {f : ℕ}
variable (hF₀ : Nat.card K₀ = (2 ^ f) ^ 2) (hf : 2 ≤ f)

/-! ### Generic lemmas -/

omit [Finite K] [CharP K 2] in
theorem eq_one_of_cube {G : Type*} [Group G] {S : Subgroup G} (hS : IsPGroup 2 S) {y : G}
    (hy : y ∈ S) (h3 : y ^ 3 = 1) : y = 1 := by
  obtain ⟨n, hn⟩ := hS ⟨y, hy⟩
  have h2 : y ^ 2 ^ n = 1 := by
    have := congrArg Subtype.val hn; simpa using this
  have hd : orderOf y ∣ Nat.gcd (2 ^ n) 3 :=
    Nat.dvd_gcd (orderOf_dvd_of_pow_eq_one h2) (orderOf_dvd_of_pow_eq_one h3)
  rw [Nat.Coprime.gcd_eq_one (Nat.Coprime.pow_left n (by norm_num)), Nat.dvd_one] at hd
  exact orderOf_eq_one_iff.1 hd

include hF in
theorem mem_borel_of_proj_mem_M1E (hq : 2 ^ k ≠ 2) {y : SUJ K 2 k}
    (h : proj K 2 k y ∈ M1E K k) : y ∈ borel K 2 k := by
  obtain ⟨b, hb, he⟩ := h
  have hz : b⁻¹ * y ∈ Subgroup.center (SUJ K 2 k) := by
    rw [← ker_proj, MonoidHom.mem_ker, map_mul, map_inv, he, inv_mul_cancel]
  rw [show y = b * (b⁻¹ * y) by group]
  exact Subgroup.mul_mem _ hb (center_le_borel hF hq hz)

theorem conj_borel_mem_Qbar {b : SUJ K 2 k} (hb : b ∈ borel K 2 k) {y : PSUJ K 2 k}
    (hy : y ∈ Qbar K k) : proj K 2 k b * y * (proj K 2 k b)⁻¹ ∈ Qbar K k := by
  obtain ⟨u, hu, rfl⟩ := hy
  refine ⟨b * u * b⁻¹, ?_, by simp [map_mul, map_inv]⟩
  have := (unip_normal_borel (K := K) (p := 2) (f := k)).conj_mem ⟨u, unip_le_borel hu⟩
    (by rwa [Subgroup.mem_subgroupOf]) ⟨b, hb⟩
  rwa [Subgroup.mem_subgroupOf] at this

theorem wJ_conj_mem_torus {t : SUJ K 2 k} (ht : t ∈ torus K 2 k) :
    wJ K k * t * wJ K k ∈ torus K 2 k := by
  intro i j hij
  rw [mx_wJ_conj]
  exact ht _ _ (fun h => hij (Fin.rev_injective h))

include hF in
theorem not_mem_center_of_entry (hq : 2 ^ k ≠ 2) {x : SUJ K 2 k} {i j : Fin 3} (hij : i ≠ j)
    (h : mx x i j ≠ 0) : x ∉ Subgroup.center (SUJ K 2 k) := by
  intro hx
  obtain ⟨c, hc⟩ := (mem_center_iff hF hq).1 hx
  apply h
  show ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) i j = 0
  rw [hc]
  simp [Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply, Matrix.diagonal_apply, hij]

/-! ### The elements `t₀(1)` and `x₀ = t₀(1) t₀⁻(1)` of order 3 -/

theorem t1_cond : (1 : K₀) + unitaryInvolution K₀ 2 f 1 + unitaryInvolution K₀ 2 f 0 * 0 = 0 := by
  rw [map_one, mul_zero, add_zero]; exact CharTwo.add_self_eq_zero 1

/-- `t(1)`. -/
def tOne : SUJ K₀ 2 f := uElt hF₀ t1_cond

/-- `x₀ = t(1) · J t(1) J`, of order 3. -/
def xThree : SUJ K₀ 2 f := tOne hF₀ * (wJ K₀ f * tOne hF₀ * wJ K₀ f)

theorem tOne_mem_unip : tOne hF₀ ∈ unip K₀ 2 f := uElt_mem_unip hF₀ _

theorem xThree_cube : xThree hF₀ ^ 3 = 1 := by
  apply mx_injective
  rw [pow_succ, pow_succ, pow_one, mx_mul, mx_mul, mx_one]
  simp only [xThree, tOne, mx_mul, mx_uElt, mx_wJ]
  ext i j
  simp only [Matrix.mul_apply, Fin.sum_univ_three]
  fin_cases i <;> fin_cases j <;>
    simp [uMat, wMat, one_add_one_eq_two, CharTwo.two_eq_zero]

include hf in
theorem tOne_not_mem_center : tOne hF₀ ∉ Subgroup.center (SUJ K₀ 2 f) :=
  not_mem_center_of_entry hF₀ (two_pow_ne_two hf) (i := 0) (j := 2) (by decide)
    (by simp [tOne, uMat])

include hf in
theorem xThree_not_mem_center : xThree hF₀ ∉ Subgroup.center (SUJ K₀ 2 f) := by
  refine not_mem_center_of_entry hF₀ (two_pow_ne_two hf) (i := 0) (j := 2) (by decide) ?_
  simp only [xThree, tOne, mx_mul, mx_uElt, mx_wJ, Matrix.mul_apply, Fin.sum_univ_three]
  simp [uMat, wMat]

/-! ### `Placed` -/

variable (K₀ f) in
/-- The normal form of steps 1–2. -/
structure Placed (Φ : SUJ K₀ 2 f →* PSUJ K 2 k) : Prop where
  hker : Φ.ker = Subgroup.center (SUJ K₀ 2 f)
  hunip : ∀ u ∈ unip K₀ 2 f, Φ u ∈ Qbar K k
  hunipm : ∀ u ∈ unip K₀ 2 f,
    proj K 2 k (wJ K k) * Φ (wJ K₀ f * u * wJ K₀ f) * proj K 2 k (wJ K k) ∈ Qbar K k
  htorus : ∀ t ∈ torus K₀ 2 f, Φ t ∈ (torus K 2 k).map (proj K 2 k)

omit [Finite K] [CharP K 2] [Finite K₀] [CharP K₀ 2] in
theorem conjComp_apply {G H : Type*} [Group G] [Group H] (g : H) (Φ : G →* H) (x : G) :
    ((MulAut.conj g).toMonoidHom.comp Φ) x = g * Φ x * g⁻¹ := rfl

omit [Finite K] [CharP K 2] [Finite K₀] [CharP K₀ 2] in
theorem ker_conjComp {G H : Type*} [Group G] [Group H] (g : H) (Φ : G →* H) :
    ((MulAut.conj g).toMonoidHom.comp Φ).ker = Φ.ker := by
  ext x
  simp only [MonoidHom.mem_ker, conjComp_apply]
  constructor
  · intro h
    have : Φ x = g⁻¹ * (g * Φ x * g⁻¹) * g := by group
    rw [this, h]; group
  · intro h; rw [h]; group

include hF₀ in
theorem card_unip_pow : Nat.card (unip K₀ 2 f) = 2 ^ (f * 3) := by
  rw [card_unip hF₀, pow_mul]

include hF hk hF₀ hf in
/-- **Steps 1–2.** -/
theorem exists_placed (Φ : SUJ K₀ 2 f →* PSUJ K 2 k)
    (hker : Φ.ker = Subgroup.center (SUJ K₀ 2 f)) :
    ∃ g : PSUJ K 2 k, Placed K₀ f ((MulAut.conj g).toMonoidHom.comp Φ) := by
  have hq := two_pow_ne_two hk
  set W := proj K 2 k (wJ K k) with hWdef
  set W₀ := wJ K₀ f
  have hW₀i : W₀⁻¹ = W₀ := wJ_inv
  have hW₀W₀ : W₀ * W₀ = 1 := wJ_mul_self
  have hU0 : IsPGroup 2 (unip K₀ 2 f) := IsPGroup.of_card (card_unip_pow hF₀)
  have hQ2 := isPGroup_Qbar hF hk
  -- step 1
  obtain ⟨g₁, hg₁⟩ := exists_le_conjS_Qbar hF hk (hU0.map Φ)
  set Φ₁ := (MulAut.conj g₁⁻¹).toMonoidHom.comp Φ
  have hker₁ : Φ₁.ker = Subgroup.center (SUJ K₀ 2 f) := by rw [ker_conjComp, hker]
  have h₁ : ∀ u ∈ unip K₀ 2 f, Φ₁ u ∈ Qbar K k := by
    intro u hu
    have := mem_conjugateBy.1 (hg₁ (Subgroup.mem_map_of_mem Φ hu))
    rw [conjComp_apply, inv_inv]; exact this
  -- step 2
  obtain ⟨g₂, hg₂⟩ := exists_le_conjS_Qbar hF hk
    (hU0.map (Φ₁.comp (MulAut.conj W₀).toMonoidHom))
  obtain ⟨x₂, rfl⟩ := proj_surjective g₂
  have hm : ∀ u ∈ unip K₀ 2 f,
      (proj K 2 k x₂)⁻¹ * Φ₁ (W₀ * u * W₀) * proj K 2 k x₂ ∈ Qbar K k := by
    intro u hu
    have := mem_conjugateBy.1 (hg₂ (Subgroup.mem_map_of_mem _ hu))
    have e : (Φ₁.comp (MulAut.conj W₀).toMonoidHom) u = Φ₁ (W₀ * u * W₀) := by
      rw [MonoidHom.comp_apply]; congr 1; show W₀ * u * W₀⁻¹ = _; rw [hW₀i]
    rw [e] at this; exact this
  by_cases hx₂ : x₂ ∈ borel K 2 k
  · exfalso
    have hA : Φ₁ (W₀ * tOne hF₀ * W₀) ∈ Qbar K k := by
      have := conj_borel_mem_Qbar hx₂ (hm _ (tOne_mem_unip hF₀))
      rwa [show proj K 2 k x₂ * ((proj K 2 k x₂)⁻¹ * Φ₁ (W₀ * tOne hF₀ * W₀) * proj K 2 k x₂) *
        (proj K 2 k x₂)⁻¹ = Φ₁ (W₀ * tOne hF₀ * W₀) by group] at this
    have hx : Φ₁ (xThree hF₀) ∈ Qbar K k := by
      rw [xThree, map_mul]
      exact Subgroup.mul_mem _ (h₁ _ (tOne_mem_unip hF₀)) hA
    have h1 : Φ₁ (xThree hF₀) = 1 :=
      eq_one_of_cube hQ2 hx (by rw [← map_pow, xThree_cube, map_one])
    exact xThree_not_mem_center hF₀ hf (hker₁ ▸ (MonoidHom.mem_ker.2 h1))
  obtain ⟨u, hu, b, hb, rfl⟩ := bruhat hF hx₂
  refine ⟨(proj K 2 k u)⁻¹ * g₁⁻¹, ?_⟩
  set P := (MulAut.conj ((proj K 2 k u)⁻¹ * g₁⁻¹)).toMonoidHom.comp Φ
  have hP : ∀ x, P x = (proj K 2 k u)⁻¹ * Φ₁ x * proj K 2 k u := by
    intro x; simp only [P, Φ₁, conjComp_apply]; group
  have hPker : P.ker = Subgroup.center (SUJ K₀ 2 f) := by rw [ker_conjComp, hker]
  have huQ : proj K 2 k u ∈ Qbar K k := Subgroup.mem_map_of_mem _ hu
  have hPQ : ∀ v ∈ unip K₀ 2 f, P v ∈ Qbar K k := by
    intro v hv
    rw [hP]
    exact Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.inv_mem _ huQ) (h₁ v hv)) huQ
  have hPQm : ∀ v ∈ unip K₀ 2 f, W * P (W₀ * v * W₀) * W ∈ Qbar K k := by
    intro v hv
    have := conj_borel_mem_Qbar hb (hm v hv)
    have hWW : W * W = 1 := by rw [← map_mul, wJ_mul_self, map_one]
    have hWi : W⁻¹ = W := inv_eq_of_mul_eq_one_right hWW
    rw [map_mul, map_mul, ← hWdef] at this
    have e : proj K 2 k b * ((proj K 2 k u * W * proj K 2 k b)⁻¹ * Φ₁ (W₀ * v * W₀) *
        (proj K 2 k u * W * proj K 2 k b)) * (proj K 2 k b)⁻¹ =
        W⁻¹ * ((proj K 2 k u)⁻¹ * Φ₁ (W₀ * v * W₀) * proj K 2 k u) * W := by group
    rw [e, hWi] at this
    rw [hP]; exact this
  refine ⟨hPker, hPQ, hPQm, ?_⟩
  -- the torus
  intro t ht
  have htB : t ∈ borel K₀ 2 f := torus_le_borel ht
  have hconjU : ∀ s ∈ borel K₀ 2 f, ∀ v ∈ unip K₀ 2 f, s * v * s⁻¹ ∈ unip K₀ 2 f := by
    intro s hs v hv
    have := (unip_normal_borel (K := K₀) (p := 2) (f := f)).conj_mem ⟨v, unip_le_borel hv⟩
      (by rwa [Subgroup.mem_subgroupOf]) ⟨s, hs⟩
    rwa [Subgroup.mem_subgroupOf] at this
  have hT1 : tOne hF₀ ∉ P.ker := hPker ▸ tOne_not_mem_center hF₀ hf
  -- `P t ∈ M1E`
  have hM1 : P t ∈ M1E K k := by
    set S := (unip K₀ 2 f).map P
    have hS : S ≤ Qbar K k := by rintro _ ⟨v, hv, rfl⟩; exact hPQ v hv
    have hS1 : S ≠ ⊥ := by
      intro h
      apply hT1
      have : P (tOne hF₀) ∈ S := Subgroup.mem_map_of_mem _ (tOne_mem_unip hF₀)
      rw [h, Subgroup.mem_bot] at this
      exact this
    apply normalizer_le_M1E hF hk hS hS1
    apply Subgroup.mem_normalizer_of_forall_conj_mem
    rintro _ ⟨v, hv, rfl⟩
    refine ⟨t * v * t⁻¹, hconjU t htB v hv, ?_⟩
    simp [map_mul, map_inv]
  -- `W (P t) W ∈ M1E`
  have hM2 : W * P t * W ∈ M1E K k := by
    set S := (unip K₀ 2 f).map ((MulAut.conj W).toMonoidHom.comp
      (P.comp (MulAut.conj W₀).toMonoidHom))
    have hWW : W * W = 1 := by rw [← map_mul, wJ_mul_self, map_one]
    have hWi : W⁻¹ = W := inv_eq_of_mul_eq_one_right hWW
    have hSe : ∀ v, ((MulAut.conj W).toMonoidHom.comp (P.comp (MulAut.conj W₀).toMonoidHom)) v =
        W * P (W₀ * v * W₀) * W := by
      intro v; simp [hWi, hW₀i]
    have hS : S ≤ Qbar K k := by
      rintro _ ⟨v, hv, rfl⟩; rw [hSe]; exact hPQm v hv
    have hS1 : S ≠ ⊥ := by
      intro h
      have : W * P (W₀ * tOne hF₀ * W₀) * W ∈ S := by
        rw [← hSe]; exact Subgroup.mem_map_of_mem _ (tOne_mem_unip hF₀)
      rw [h, Subgroup.mem_bot] at this
      have h' : P (W₀ * tOne hF₀ * W₀) = 1 := by
        have e : P (W₀ * tOne hF₀ * W₀) = W * (W * P (W₀ * tOne hF₀ * W₀) * W) * W := by
          rw [show W * (W * P (W₀ * tOne hF₀ * W₀) * W) * W = (W * W) * P (W₀ * tOne hF₀ * W₀) * (W * W) by group, hWW, one_mul, mul_one]
        rw [e, this, mul_one, hWW]
      apply hT1
      rw [MonoidHom.mem_ker]
      have e2 : tOne hF₀ = W₀ * (W₀ * tOne hF₀ * W₀) * W₀ := by
        rw [show W₀ * (W₀ * tOne hF₀ * W₀) * W₀ = (W₀ * W₀) * tOne hF₀ * (W₀ * W₀) by group, hW₀W₀, one_mul, mul_one]
      rw [e2, map_mul, map_mul, h', mul_one, ← map_mul, wJ_mul_self, map_one]
    apply normalizer_le_M1E hF hk hS hS1
    apply Subgroup.mem_normalizer_of_forall_conj_mem
    rintro _ ⟨v, hv, rfl⟩
    have hs : W₀ * t * W₀ ∈ borel K₀ 2 f := torus_le_borel (wJ_conj_mem_torus ht)
    refine ⟨(W₀ * t * W₀) * v * (W₀ * t * W₀)⁻¹, hconjU _ hs v hv, ?_⟩
    rw [hSe, hSe]
    have e : W₀ * ((W₀ * t * W₀) * v * (W₀ * t * W₀)⁻¹) * W₀ = t * (W₀ * v * W₀) * t⁻¹ := by
      rw [show (W₀ * t * W₀)⁻¹ = W₀⁻¹ * t⁻¹ * W₀⁻¹ by group, hW₀i]
      rw [show W₀ * (W₀ * t * W₀ * v * (W₀ * t⁻¹ * W₀)) * W₀ =
        (W₀ * W₀) * t * (W₀ * v * W₀) * t⁻¹ * (W₀ * W₀) by group, hW₀W₀, one_mul, mul_one]
    rw [e, map_mul, map_mul, map_inv, show (W * P t * W)⁻¹ = W⁻¹ * (P t)⁻¹ * W⁻¹ by group, hWi]
    rw [show W * P t * W * (W * P (W₀ * v * W₀) * W) * (W * (P t)⁻¹ * W) =
      W * P t * (W * W) * P (W₀ * v * W₀) * (W * W) * (P t)⁻¹ * W by group, hWW]
    group
  obtain ⟨y, hy⟩ := proj_surjective (P t)
  have hyB : y ∈ borel K 2 k := mem_borel_of_proj_mem_M1E hF hq (hy ▸ hM1)
  have hyW : wJ K k * y * wJ K k ∈ borel K 2 k :=
    mem_borel_of_proj_mem_M1E hF hq (by rw [map_mul, map_mul, hy]; exact hM2)
  have hyT : y ∈ torus K 2 k := by
    refine borel_inf_conj_wJ_le_torus ⟨hyB, mem_conjugateBy.2 ?_⟩
    rwa [wJ_inv]
  exact ⟨y, hyT, hy⟩

end CDCompact.HartleyCover
