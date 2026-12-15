/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.RingTheory.IntegralOrder.Ideles.ChangeOrder
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Gluing
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Elementary
import CDCompact.Cited.Jacobinski.LocMatrix

/-!
# Jacobinski: strong approximation for `E_n`

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

Let `B` be a ℚ-algebra, `Γ' ≤ Γ` two ℤ-orders in `M_n(B)`, and `β` a finite idele of `Γ` whose
components are all elementary (after `locMatrix`). We find `g ∈ E_n(B)` with `β g⁻¹` a unit idele
of `Γ'` (`CDCompact.Jacobinski.exists_elementary_approx`).

## Method (no topology)

Work in the plain product `P = Π_v (𝒪_v ⊗ M_n(B))ˣ`. For `D ∈ ℤ` let `K_D` be the "congruence
set": `x_v - 1` and `x_v⁻¹ - 1` lie in `D • Γ'_v` for every `v`. Then

* `K_D` is closed under products, `K_1` consists of unit ideles of `Γ'`;
* conjugation by a global `g` with `d g, d g⁻¹ ∈ Γ'` maps `K_{d²D}` into `K_D`.

So the set `H` of `x ∈ P` such that for every `D ≠ 0` some `g ∈ E_n(B)` has `x g⁻¹ ∈ K_D` is a
submonoid (`CDCompact.Jacobinski.ElementaryApprox.approxSubmonoid`). It contains every
single-place transvection, by TauCeti's additive strong approximation
`TauCeti.exists_sub_tmul_mem_baseChange_and_forall_ne`; hence every single-place elementary
matrix. Finally `β = u · ∏_{v ∈ S} ι_v(β_v)` with `u` a unit idele, by induction on the finite
bad set `S`, and `D = 1` concludes. This replaces word padding by the submonoid argument.
-/

open scoped TensorProduct RestrictedProduct
open IsDedekindDomain TauCeti TauCeti.OrderIdeles TauCeti.IntegralOrder Matrix

noncomputable section

namespace CDCompact.Jacobinski

namespace ElementaryApprox

/-! ## Congruence conditions in a ring -/

section CongVal

variable {T L : Type*} [CommRing T] [Ring L] [Algebra T L]

/-- `z ≡ 1 mod D • M`. -/
def CongVal (M : Subalgebra T L) (D : ℤ) (z : L) : Prop :=
  ∃ y ∈ M, z - 1 = D • y

variable {M : Subalgebra T L}

theorem congVal_one (D : ℤ) : CongVal M D 1 :=
  ⟨0, zero_mem _, by simp⟩

theorem congVal_mul {D : ℤ} {a b : L} (ha : CongVal M D a) (hb : CongVal M D b) :
    CongVal M D (a * b) := by
  obtain ⟨y, hy, hay⟩ := ha
  obtain ⟨y', hy', hby⟩ := hb
  refine ⟨y + y' + y * (D • y'), add_mem (add_mem hy hy') (mul_mem hy (zsmul_mem hy' D)), ?_⟩
  rw [show a = 1 + D • y by rw [← hay]; abel, show b = 1 + D • y' by rw [← hby]; abel]
  rw [smul_add, smul_add, ← smul_mul_assoc]
  noncomm_ring
  simp only [smul_add]

theorem congVal_conj {D d : ℤ} {k G G' : L} (hk : CongVal M (d * d * D) k) (hG : d • G ∈ M)
    (hG' : d • G' ∈ M) (hGG : G * G' = 1) : CongVal M D (G * k * G') := by
  obtain ⟨y, hy, hky⟩ := hk
  refine ⟨(d • G) * y * (d • G'), mul_mem (mul_mem hG hy) hG', ?_⟩
  have hk' : k = 1 + (d * d * D) • y := by rw [← hky]; abel
  rw [hk', mul_add, add_mul, mul_one, hGG, add_sub_cancel_left]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  congr 1
  ring

theorem mem_of_congVal_one {z : L} (h : CongVal M 1 z) : z ∈ M := by
  obtain ⟨y, hy, hzy⟩ := h
  rw [show z = 1 + y by rw [← one_smul ℤ y, ← hzy]; abel]
  exact add_mem (one_mem _) hy

theorem congVal_of_eq_add {D : ℤ} {z y : L} (hy : y ∈ M) (h : z = 1 + D • y) : CongVal M D z :=
  ⟨y, hy, by rw [h]; abel⟩

end CongVal

/-! ## The congruence sets `K_D` and the approximation submonoid -/

variable {B : Type*} [Ring B] [Algebra ℚ B] {n : Type*} [Fintype n] [DecidableEq n]

/-- The plain product of the local unit groups `(𝒪_v ⊗ M_n(B))ˣ`. -/
abbrev LocUnits (n B : Type*) [Ring B] [Fintype n] [DecidableEq n] : Type _ :=
  ∀ v : HeightOneSpectrum ℤ, (v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B)ˣ

/-- The diagonal embedding `GL_n(B) → Π_v (𝒪_v ⊗ M_n(B))ˣ`. -/
def diag : GL n B →* LocUnits n B :=
  MonoidHom.pi fun v ↦ Units.map (Algebra.TensorProduct.includeRight :
    Matrix n n B →ₐ[ℤ] v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B).toMonoidHom

omit [Algebra ℚ B] in
@[simp]
theorem coe_diag_apply (g : GL n B) (v : HeightOneSpectrum ℤ) :
    ((diag g v : (v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B)ˣ) :
      v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B) = 1 ⊗ₜ (g : Matrix n n B) :=
  rfl

omit [Algebra ℚ B] in
@[simp]
theorem coe_diag_inv_apply (g : GL n B) (v : HeightOneSpectrum ℤ) :
    ((↑(diag g v)⁻¹ : (v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B)ˣ) :
      v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B) = 1 ⊗ₜ (↑g⁻¹ : Matrix n n B) := by
  rw [← Pi.inv_apply, ← map_inv]; rfl
variable (Γ' : Subalgebra ℤ (Matrix n n B))

/-- `x ∈ K_D`: every component is `≡ 1 mod D • Γ'_v`, together with its inverse. -/
def IsCong (D : ℤ) (x : LocUnits n B) : Prop :=
  ∀ v, CongVal (Γ'.baseChange (v.adicCompletionIntegers ℚ)) D (x v : _) ∧
    CongVal (Γ'.baseChange (v.adicCompletionIntegers ℚ)) D (↑(x v)⁻¹ : _)

variable {Γ'}

omit [Algebra ℚ B] in
theorem isCong_one (D : ℤ) : IsCong Γ' D 1 := fun _ ↦ ⟨congVal_one D, by simpa using congVal_one D⟩

omit [Algebra ℚ B] in
theorem isCong_mul {D : ℤ} {x y : LocUnits n B} (hx : IsCong Γ' D x) (hy : IsCong Γ' D y) :
    IsCong Γ' D (x * y) := fun v ↦
  ⟨by simpa using congVal_mul (hx v).1 (hy v).1, by simpa using congVal_mul (hy v).2 (hx v).2⟩

omit [Algebra ℚ B] in
theorem isCong_conj {D d : ℤ} {g : GL n B} (hg : d • (g : Matrix n n B) ∈ Γ')
    (hg' : d • (↑g⁻¹ : Matrix n n B) ∈ Γ') {k : LocUnits n B} (hk : IsCong Γ' (d * d * D) k) :
    IsCong Γ' D (diag g * k * diag g⁻¹) := by
  intro v
  have h1 : d • (1 ⊗ₜ (g : Matrix n n B) : v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B) ∈
      Γ'.baseChange (v.adicCompletionIntegers ℚ) := by
    rw [← TensorProduct.tmul_smul]; exact Subalgebra.tmul_mem_baseChange hg 1
  have h2 : d • (1 ⊗ₜ (↑g⁻¹ : Matrix n n B) : v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B) ∈
      Γ'.baseChange (v.adicCompletionIntegers ℚ) := by
    rw [← TensorProduct.tmul_smul]; exact Subalgebra.tmul_mem_baseChange hg' 1
  have h12 : (1 ⊗ₜ (g : Matrix n n B) : v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B) *
      1 ⊗ₜ (↑g⁻¹ : Matrix n n B) = 1 := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, Units.mul_inv]; rfl
  constructor
  · simpa [mul_assoc] using congVal_conj (hk v).1 h1 h2 h12
  · simpa [mul_assoc] using congVal_conj (hk v).2 h1 h2 h12

variable (Γ') in
/-- The **approximation submonoid** `H`: those `x` that are approximated by `E_n(B)` modulo every
`K_D`. -/
def approxSubmonoid (hΓ' : Submodule.span ℚ (Γ' : Set (Matrix n n B)) = ⊤) :
    Submonoid (LocUnits n B) where
  carrier := {x | ∀ D : ℤ, D ≠ 0 → ∃ g ∈ elementarySubgroup n B, IsCong Γ' D (x * (diag g)⁻¹)}
  one_mem' D _ := ⟨1, one_mem _, by simpa using isCong_one D⟩
  mul_mem' {x y} hx hy D hD := by
    obtain ⟨g, hgE, hxg⟩ := hx D hD
    obtain ⟨d₁, hd₁, hgd⟩ := Submodule.IsLattice.exists_ne_zero_smul_mem ℚ
      (Subalgebra.toSubmodule Γ') hΓ' (g : Matrix n n B)
    obtain ⟨d₂, hd₂, hgd'⟩ := Submodule.IsLattice.exists_ne_zero_smul_mem ℚ
      (Subalgebra.toSubmodule Γ') hΓ' (↑g⁻¹ : Matrix n n B)
    have hg : (d₁ * d₂) • (g : Matrix n n B) ∈ Γ' := by
      rw [mul_comm, mul_smul]; exact zsmul_mem (show d₁ • (g : Matrix n n B) ∈ Γ' from hgd) _
    have hg' : (d₁ * d₂) • (↑g⁻¹ : Matrix n n B) ∈ Γ' := by
      rw [mul_smul]; exact zsmul_mem (show d₂ • (↑g⁻¹ : Matrix n n B) ∈ Γ' from hgd') _
    obtain ⟨h, hhE, hyh⟩ := hy ((d₁ * d₂) * (d₁ * d₂) * D)
      (mul_ne_zero (mul_ne_zero (mul_ne_zero hd₁ hd₂) (mul_ne_zero hd₁ hd₂)) hD)
    refine ⟨g * h, mul_mem hgE hhE, ?_⟩
    have := isCong_mul hxg (isCong_conj hg hg' hyh)
    convert this using 1
    simp only [map_mul, map_inv, _root_.mul_inv_rev]
    group

/-! ## Single-place transvections -/

/-- `locMatrix` turns `x ⊗ single i j b` into `single i j (x ⊗ b)`. -/
theorem locMatrix_baseChange_single (v : HeightOneSpectrum ℤ) (i j : n)
    (z : v.adicCompletionIntegers ℚ ⊗[ℤ] B) :
    locMatrix v ((singleLinearMap ℤ i j : B →ₗ[ℤ] Matrix n n B).baseChange
      (v.adicCompletionIntegers ℚ) z) = single i j z := by
  induction z using TensorProduct.inductionOn with
  | tmul s b =>
    ext k l
    rw [LinearMap.baseChange_tmul, locMatrix_tmul_apply]
    simp only [singleLinearMap_apply, single_apply]
    split_ifs <;> simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, single_add]

theorem locMatrix_symm_one_tmul (v : HeightOneSpectrum ℤ) (M : Matrix n n B) :
    (locMatrix v).symm (M.map (Algebra.TensorProduct.includeRight :
      B →ₐ[ℤ] v.adicCompletionIntegers ℚ ⊗[ℤ] B)) = 1 ⊗ₜ M := by
  rw [RingEquiv.symm_apply_eq, locMatrix_one_tmul]

/-- A global transvection, seen at `v`, is the local transvection of `1 ⊗ c`. -/
theorem diag_transvectionUnit {i j : n} (hij : i ≠ j) (c : B) (v : HeightOneSpectrum ℤ) :
    diag (transvectionUnit hij c) v =
      Units.map (locMatrix v).symm.toMonoidHom (transvectionUnit hij (1 ⊗ₜ c)) := by
  ext : 1
  rw [coe_diag_apply, Units.coe_map]
  change _ = (locMatrix v).symm _
  rw [eq_comm, RingEquiv.symm_apply_eq]
  ext k l
  rw [locMatrix_tmul_apply]
  simp only [coe_transvectionUnit_eq_one_add_single]
  rw [Matrix.add_apply, Matrix.add_apply, Matrix.one_apply, Matrix.one_apply, single_apply,
    single_apply]
  split_ifs <;> simp [TensorProduct.tmul_add, Algebra.TensorProduct.one_def]

theorem congVal_locMatrix_symm_transvection {v : HeightOneSpectrum ℤ} {i j : n} (hij : i ≠ j)
    {N : Submodule ℤ B} (hN : N ≤ (Subalgebra.toSubmodule Γ').comap (singleLinearMap ℤ i j))
    {D : ℤ} {δ y : v.adicCompletionIntegers ℚ ⊗[ℤ] B}
    (hy : y ∈ N.baseChange (v.adicCompletionIntegers ℚ)) (hδ : δ = D • y) :
    CongVal (Γ'.baseChange (v.adicCompletionIntegers ℚ)) D
      ((locMatrix v).symm (transvectionUnit hij δ : Matrix n n _)) := by
  set φ : B →ₗ[ℤ] Matrix n n B := singleLinearMap ℤ i j
  refine congVal_of_eq_add (y := φ.baseChange _ y) ?_ ?_
  · have hle : N.baseChange (v.adicCompletionIntegers ℚ) ≤
        ((Subalgebra.toSubmodule Γ').baseChange (v.adicCompletionIntegers ℚ)).comap
          (φ.baseChange (v.adicCompletionIntegers ℚ)) := by
      rw [Submodule.baseChange_le_iff_le_comap]
      intro b hb
      simp only [Submodule.mem_comap, Submodule.restrictScalars_mem, TensorProduct.mk_apply,
        LinearMap.baseChange_tmul]
      exact Submodule.tmul_mem_baseChange_of_mem _ (hN hb)
    exact hle hy
  · rw [coe_transvectionUnit_eq_one_add_single, map_add, map_one, hδ, ← smul_single, map_zsmul,
      ← locMatrix_baseChange_single, RingEquiv.symm_apply_apply]

theorem congPair_transvection {v : HeightOneSpectrum ℤ} {i j : n} (hij : i ≠ j)
    {N : Submodule ℤ B} (hN : N ≤ (Subalgebra.toSubmodule Γ').comap (singleLinearMap ℤ i j))
    {D : ℤ} {δ y : v.adicCompletionIntegers ℚ ⊗[ℤ] B}
    (hy : y ∈ N.baseChange (v.adicCompletionIntegers ℚ)) (hδ : δ = D • y) :
    CongVal (Γ'.baseChange (v.adicCompletionIntegers ℚ)) D
        ((Units.map (locMatrix v).symm.toMonoidHom (transvectionUnit hij δ) :
          (v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B)ˣ) : _) ∧
      CongVal (Γ'.baseChange (v.adicCompletionIntegers ℚ)) D
        (((Units.map (locMatrix v).symm.toMonoidHom (transvectionUnit hij δ))⁻¹ :
          (v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B)ˣ) : _) := by
  refine ⟨congVal_locMatrix_symm_transvection hij hN hy hδ, ?_⟩
  rw [← map_inv, transvectionUnit_inv]
  exact congVal_locMatrix_symm_transvection hij hN (neg_mem hy) (by rw [hδ, smul_neg])

/-- **A single-place transvection is approximable**: additive strong approximation
(`TauCeti.exists_sub_tmul_mem_baseChange_and_forall_ne`) applied to the lattice
`{b | single i j b ∈ Γ'}`, rescaled by `D`. -/
theorem mulSingle_transvection_mem [DecidableEq (HeightOneSpectrum ℤ)]
    (hΓ' : Submodule.span ℚ (Γ' : Set (Matrix n n B)) = ⊤) (v₀ : HeightOneSpectrum ℤ)
    {i j : n} (hij : i ≠ j) (a : v₀.adicCompletionIntegers ℚ ⊗[ℤ] B) :
    Pi.mulSingle v₀ (Units.map (locMatrix v₀).symm.toMonoidHom (transvectionUnit hij a)) ∈
      approxSubmonoid Γ' hΓ' := by
  intro D hD
  set N : Submodule ℤ B := (Subalgebra.toSubmodule Γ').comap (singleLinearMap ℤ i j)
  have hN : Submodule.span ℚ (N : Set B) = ⊤ := by
    rw [eq_top_iff]
    intro b _
    obtain ⟨r, hr, hrb⟩ := Submodule.IsLattice.exists_ne_zero_smul_mem ℚ
      (Subalgebra.toSubmodule Γ') hΓ' (single i j b)
    have hmem : r • b ∈ N := by
      show single i j (r • b) ∈ Subalgebra.toSubmodule Γ'
      rwa [← smul_single]
    have hb : b = (r : ℚ)⁻¹ • (r • b) := by
      rw [← Int.cast_smul_eq_zsmul ℚ, smul_smul, inv_mul_cancel₀ (by exact_mod_cast hr), one_smul]
    rw [hb]
    exact Submodule.smul_mem _ _ (Submodule.subset_span hmem)
  set y : v₀.adicCompletionIntegers ℚ ⊗[ℤ] B := (1 ⊗ₜ ((D : ℚ)⁻¹ • (1 : B))) * a
  have hay : a = D • y := by
    rw [← smul_mul_assoc, ← TensorProduct.tmul_smul, ← Int.cast_smul_eq_zsmul ℚ, smul_smul,
      mul_inv_cancel₀ (by exact_mod_cast hD), one_smul, ← Algebra.TensorProduct.one_def, one_mul]
  obtain ⟨x, hxv, hxw⟩ := TauCeti.exists_sub_tmul_mem_baseChange_and_forall_ne (K := ℚ) hN v₀ y
  refine ⟨transvectionUnit hij (D • x), transvectionUnit_mem_elementarySubgroup hij _, ?_⟩
  intro v
  have hdiag : ((diag (transvectionUnit hij (D • x)))⁻¹ : LocUnits n B) v =
      Units.map (locMatrix v).symm.toMonoidHom (transvectionUnit hij (-(1 ⊗ₜ (D • x)))) := by
    rw [← map_inv, transvectionUnit_inv, diag_transvectionUnit, TensorProduct.tmul_neg]
  by_cases hv : v = v₀
  · subst hv
    rw [Pi.mul_apply, Pi.mulSingle_eq_same, hdiag, ← map_mul, ← transvectionUnit_add]
    refine congPair_transvection hij le_rfl hxv ?_
    rw [smul_sub, ← hay, TensorProduct.tmul_smul, sub_eq_add_neg]
  · rw [Pi.mul_apply, Pi.mulSingle_eq_of_ne hv, one_mul, hdiag]
    refine congPair_transvection hij le_rfl (neg_mem (hxw v hv)) ?_
    rw [TensorProduct.tmul_smul, smul_neg]

/-- Single-place elementary matrices are approximable. -/
theorem mulSingle_mem_of_mem_elementary [DecidableEq (HeightOneSpectrum ℤ)]
    (hΓ' : Submodule.span ℚ (Γ' : Set (Matrix n n B)) = ⊤) (v₀ : HeightOneSpectrum ℤ)
    {x : GL n (v₀.adicCompletionIntegers ℚ ⊗[ℤ] B)}
    (hx : x ∈ elementarySubgroup n (v₀.adicCompletionIntegers ℚ ⊗[ℤ] B)) :
    Pi.mulSingle v₀ (Units.map (locMatrix v₀).symm.toMonoidHom x) ∈ approxSubmonoid Γ' hΓ' := by
  rw [elementarySubgroup_def] at hx
  induction hx using Subgroup.closure_induction'' with
  | mem x hx =>
    obtain ⟨i, j, hij, a, rfl⟩ := hx
    exact mulSingle_transvection_mem hΓ' v₀ hij a
  | inv_mem x hx =>
    obtain ⟨i, j, hij, a, rfl⟩ := hx
    rw [transvectionUnit_inv]
    exact mulSingle_transvection_mem hΓ' v₀ hij _
  | one => rw [map_one, Pi.mulSingle_one]; exact one_mem _
  | mul x y _ _ hx hy => rw [map_mul, Pi.mulSingle_mul]; exact mul_mem hx hy

/-- **Induction on the bad set.** A family that is a unit of `Γ'_v` off `S` and elementary on `S`
is a unit family times an element of the approximation submonoid. -/
theorem exists_unit_mul_mem_approx [DecidableEq (HeightOneSpectrum ℤ)]
    (hΓ' : Submodule.span ℚ (Γ' : Set (Matrix n n B)) = ⊤) (S : Finset (HeightOneSpectrum ℤ)) :
    ∀ b : LocUnits n B,
      (∀ v ∉ S, b v ∈ (Γ'.baseChange (v.adicCompletionIntegers ℚ)).toSubmonoid.units) →
      (∀ v ∈ S, Units.map (locMatrix v).toMonoidHom (b v) ∈
        elementarySubgroup n (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) →
      ∃ u : LocUnits n B,
        (∀ v, u v ∈ (Γ'.baseChange (v.adicCompletionIntegers ℚ)).toSubmonoid.units) ∧
        ∃ h ∈ approxSubmonoid Γ' hΓ', b = u * h := by
  induction S using Finset.induction_on with
  | empty =>
    intro b hb _
    exact ⟨b, fun v ↦ hb v (Finset.notMem_empty v), 1, one_mem _, (mul_one b).symm⟩
  | insert v₀ S hv₀ ih =>
    intro b hb hE
    set b' : LocUnits n B := b * Pi.mulSingle v₀ (b v₀)⁻¹ with hb'_def
    have hb'v : ∀ v, v ≠ v₀ → b' v = b v := fun v hv ↦ by
      simp [b', Pi.mulSingle_eq_of_ne hv]
    have hb'0 : b' v₀ = 1 := by simp [b']
    obtain ⟨u, hu, h, hh, hbu⟩ := ih b'
      (fun v hv ↦ by
        by_cases h : v = v₀
        · subst h; rw [hb'0]; exact one_mem _
        · rw [hb'v v h]; exact hb v (by simp [h, hv]))
      (fun v hv ↦ by
        rw [hb'v v (fun h ↦ hv₀ (h ▸ hv))]; exact hE v (Finset.mem_insert_of_mem hv))
    refine ⟨u, hu, h * Pi.mulSingle v₀ (b v₀), mul_mem hh ?_, ?_⟩
    · have := mulSingle_mem_of_mem_elementary hΓ' v₀ (hE v₀ (Finset.mem_insert_self _ _))
      convert this using 2
      ext : 1
      simp
    · rw [← mul_assoc, ← hbu, hb'_def, mul_assoc, ← Pi.mulSingle_mul, inv_mul_cancel,
        Pi.mulSingle_one, mul_one]

end ElementaryApprox

open ElementaryApprox

/-- **Strong approximation for `E_n`.** Let `Γ' ≤ Γ` be ℤ-orders in `M_n(B)` and `β` a
finite idele of `Γ` all of whose components are elementary. Then some `g ∈ E_n(B)` makes
`β g⁻¹` a unit idele of `Γ'`. No size or finiteness hypothesis on `n`, `B` is needed, and
`Γ' ≤ Γ` is not used either. -/
theorem exists_elementary_approx {B : Type*} [Ring B] [Algebra ℚ B] {n : Type*} [Fintype n]
    [DecidableEq n] (Γ Γ' : Subalgebra ℤ (Matrix n n B)) (hΓ : IsOrder ℚ Γ) (hΓ' : IsOrder ℚ Γ')
    (hspan : Submodule.span ℚ (Γ : Set (Matrix n n B)) = ⊤) (β : FiniteIdeles ℚ Γ)
    (hβ : ∀ v, Units.map (locMatrix v).toMonoidHom (β v) ∈
      elementarySubgroup n (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) :
    ∃ g : GL n B, g ∈ elementarySubgroup n B ∧
      changeOrder hΓ hΓ' (β * (principal ℚ Γ hspan g)⁻¹) ∈ unitIdeles ℚ Γ' := by
  classical
  have hev : ∀ᶠ v in Filter.cofinite,
      β v ∈ (Γ'.baseChange (v.adicCompletionIntegers ℚ)).toSubmonoid.units := by
    filter_upwards [β.2, eventually_baseChange_eq hΓ hΓ'] with v h₁ h₂
    rw [← h₂]; exact h₁
  set S := (Filter.eventually_cofinite.1 hev).toFinset
  obtain ⟨u, hu, h, hh, hbu⟩ := exists_unit_mul_mem_approx hΓ'.span_eq_top S (fun v ↦ β v)
    (fun v hv ↦ by simpa [S] using hv) (fun v _ ↦ hβ v)
  obtain ⟨g, hgE, hg⟩ := hh 1 one_ne_zero
  refine ⟨g, hgE, mem_unitIdeles.2 fun v ↦ ?_⟩
  have key : changeOrder hΓ hΓ' (β * (principal ℚ Γ hspan g)⁻¹) v = u v * (h * (diag g)⁻¹) v := by
    rw [changeOrder_apply, RestrictedProduct.mul_apply, RestrictedProduct.inv_apply,
      show β v = (u * h) v from congrFun hbu v, Pi.mul_apply, Pi.mul_apply, Pi.inv_apply,
      mul_assoc]
    rfl
  rw [key]
  exact mul_mem (hu v) ⟨mem_of_congVal_one (hg v).1, mem_of_congVal_one (hg v).2⟩

end CDCompact.Jacobinski
