/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Completion
import CDCompact.Cited.Jacobinski.NoDivisionComponent
import CDCompact.Cited.Jacobinski.Blocks
import CDCompact.Cited.Jacobinski.ElementaryApprox
import CDCompact.Cited.Jacobinski.ElemCancelDef

/-!
# Jacobinski: assembly of `ElemCancel`

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

`CDCompact.Jacobinski.elemCancel_of_noDivisionComponent`: if `B ≅ Π M_{dᵢ}(Dᵢ)` with every block
of size `≥ 2` or commutative, then `ElemCancel Λ hΛ` holds for every `ℤ`-subalgebra `Λ` spanning
`B` (in particular for every order).

## Method

A product of block orders is never contained in `Λ` in general (it contains the central
idempotents), so we do not change orders. Instead we work with a congruence modulo a fixed `N`:

* `N ≠ 0` with `N εᵢ ∈ Λ` for the central idempotents `εᵢ = e⁻¹(Pi.single i 1)`.
* `Γᵢ := projᵢ(Λ)`, a `ℤ`-subalgebra of `M_{dᵢ}(Dᵢ)` spanning it.
* (Block lemma, `Assembly.exists_isCong`, from `ElementaryApprox.lean`.) For `dᵢ ≥ 2` there is
  `gᵢ ∈ E_{dᵢ}(Dᵢ)` with `(β⁻¹)ᵢ,v gᵢ⁻¹ ≡ 1 mod N Γᵢ,v` at **every** `v` (together with its
  inverse): at the finitely many bad places and at `v ∣ N` this is the approximation submonoid at
  level `N`; elsewhere `N` is a unit of `𝒪_v`. For commutative `1 × 1` blocks (and empty blocks)
  `(β⁻¹)ᵢ,v = 1` and `gᵢ = 1`.
* (Gluing, `Assembly.mem_baseChange_of_congVal`.) If every block of `y ∈ 𝒪_v ⊗ B` is
  `≡ 1 mod N Γᵢ,v`, then `y = 1 + Σᵢ (N εᵢ) ỹᵢ ∈ Λ_v`.
* With `b := e⁻¹(gᵢ)ᵢ`, `x := β⁻¹ · principal(b)⁻¹` is a unit idele of `Λ`, and
  `β = principal(b⁻¹) · x⁻¹`. (We approximate `β⁻¹` on the right because `ElemCancel` asks for
  `principal · unit` on the left.)
-/

open scoped TensorProduct RestrictedProduct
open IsDedekindDomain TauCeti TauCeti.OrderIdeles TauCeti.IntegralOrder

noncomputable section

namespace CDCompact.Jacobinski

namespace Assembly

open ElementaryApprox

/-! ## Congruences at places not dividing `N` -/

/-- If `N ∉ v`, then `N` is a unit of `𝒪_v`, so every element of an `𝒪_v`-subalgebra is
`≡ 1 mod N`. -/
theorem congVal_of_mem {v : HeightOneSpectrum ℤ} {L : Type*} [Ring L]
    [Algebra (v.adicCompletionIntegers ℚ) L] {M : Subalgebra (v.adicCompletionIntegers ℚ) L}
    {N : ℤ} (hN : N ∉ v.asIdeal) {z : L} (hz : z ∈ M) : CongVal M N z := by
  obtain ⟨u, hu⟩ := (v.isUnit_algebraMap_adicCompletionIntegers_iff (K := ℚ) N).2 hN
  refine ⟨(↑u⁻¹ : v.adicCompletionIntegers ℚ) • (z - 1), M.smul_mem (sub_mem hz (one_mem _)) _,
    ?_⟩
  have h1 : ((N : v.adicCompletionIntegers ℚ)) = ↑u := by rw [hu]; simp
  rw [← Int.cast_smul_eq_zsmul (v.adicCompletionIntegers ℚ), smul_smul, h1, Units.mul_inv,
    one_smul]

theorem finite_setOf_mem {N : ℤ} (hN : N ≠ 0) :
    {v : HeightOneSpectrum ℤ | N ∈ v.asIdeal}.Finite := by
  refine (Ideal.finite_factors (I := Ideal.span {N}) ?_).subset fun v hv ↦ ?_
  · rw [Ne, Ideal.zero_eq_bot, Ideal.span_singleton_eq_bot]; exact hN
  · exact Ideal.dvd_span_singleton.2 hv

/-! ## The block lemma (from `ElementaryApprox.lean`) -/

section Block

variable {B : Type*} [Ring B] [Algebra ℚ B] {n : Type*} [Fintype n] [DecidableEq n]

/-- The family equal to `b` on `S` and to `1` elsewhere is approximable when `b` is elementary
on `S`. -/
theorem mem_approx_of_finset [DecidableEq (HeightOneSpectrum ℤ)]
    {Γ' : Subalgebra ℤ (Matrix n n B)}
    (hΓ' : Submodule.span ℚ (Γ' : Set (Matrix n n B)) = ⊤) (b : LocUnits n B)
    (S : Finset (HeightOneSpectrum ℤ))
    (hE : ∀ v ∈ S, Units.map (locMatrix v).toMonoidHom (b v) ∈
      elementarySubgroup n (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) :
    (fun v ↦ if v ∈ S then b v else 1 : LocUnits n B) ∈ approxSubmonoid Γ' hΓ' := by
  induction S using Finset.induction_on with
  | empty =>
    have : (fun v ↦ if v ∈ (∅ : Finset _) then b v else 1 : LocUnits n B) = 1 :=
      funext fun v ↦ by simp
    rw [this]; exact one_mem _
  | insert v₀ S hv₀ ih =>
    have h1 := mulSingle_mem_of_mem_elementary hΓ' v₀ (hE v₀ (Finset.mem_insert_self _ _))
    have h2 := ih fun v hv ↦ hE v (Finset.mem_insert_of_mem hv)
    convert mul_mem h2 h1 using 1
    funext v
    rw [Pi.mul_apply]
    by_cases hv : v = v₀
    · subst hv
      rw [Pi.mulSingle_eq_same]
      simp only [Finset.mem_insert, true_or, if_true, hv₀, if_false, one_mul]
      ext : 1
      simp
    · rw [Pi.mulSingle_eq_of_ne hv, mul_one]
      simp [hv]

/-- **Block lemma.** Let `Γ'` be a `ℤ`-subalgebra spanning `M_n(B)`, `N ≠ 0`, and `b` a family of
local units, almost all in `Γ'_v`, all elementary. Then some `g ∈ E_n(B)` makes `b g⁻¹ ≡ 1 mod N Γ'_v`
(with its inverse) at **every** place. -/
theorem exists_isCong {Γ' : Subalgebra ℤ (Matrix n n B)}
    (hΓ' : Submodule.span ℚ (Γ' : Set (Matrix n n B)) = ⊤) {N : ℤ} (hN : N ≠ 0)
    (b : LocUnits n B)
    (hb : ∀ᶠ v in Filter.cofinite,
      b v ∈ (Γ'.baseChange (v.adicCompletionIntegers ℚ)).toSubmonoid.units)
    (hE : ∀ v, Units.map (locMatrix v).toMonoidHom (b v) ∈
      elementarySubgroup n (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) :
    ∃ g ∈ elementarySubgroup n B, IsCong Γ' N (b * (ElementaryApprox.diag g)⁻¹) := by
  classical
  set S := (Filter.eventually_cofinite.1 hb).toFinset ∪ (finite_setOf_mem hN).toFinset with hS
  obtain ⟨g, hgE, hg⟩ := mem_approx_of_finset hΓ' b S (fun v _ ↦ hE v) N hN
  refine ⟨g, hgE, fun v ↦ ?_⟩
  have hgv := hg v
  by_cases hv : v ∈ S
  · simpa only [Pi.mul_apply, if_pos hv] using hgv
  · simp only [Pi.mul_apply, if_neg hv, one_mul] at hgv
    rw [hS, Finset.mem_union, Set.Finite.mem_toFinset, Set.Finite.mem_toFinset, Set.mem_setOf_eq,
      Set.mem_setOf_eq, not_or, not_not] at hv
    obtain ⟨hbv, hNv⟩ := hv
    refine ⟨?_, ?_⟩
    · rw [Pi.mul_apply, Units.val_mul]
      exact congVal_mul (congVal_of_mem hNv hbv.1) hgv.1
    · rw [Pi.mul_apply, mul_inv_rev, Units.val_mul]
      exact congVal_mul hgv.2 (congVal_of_mem hNv hbv.2)

end Block

/-! ## Block orders and gluing -/

section Glue

variable {B : Type*} [Ring B] [Algebra ℚ B] {m : ℕ} {D : Fin m → Type*} [∀ i, Ring (D i)]
  [∀ i, Algebra ℚ (D i)] {d : Fin m → ℕ}
  (e : B ≃ₐ[ℚ] Π i, Matrix (Fin (d i)) (Fin (d i)) (D i)) (Λ : Subalgebra ℤ B)

/-- The `i`-th block projection `B → M_{dᵢ}(Dᵢ)`, over `ℤ`. -/
def proj (i : Fin m) : B →ₐ[ℤ] Matrix (Fin (d i)) (Fin (d i)) (D i) :=
  ((Pi.evalAlgHom ℚ (fun i ↦ Matrix (Fin (d i)) (Fin (d i)) (D i)) i).comp
    e.toAlgHom).restrictScalars ℤ

@[simp]
theorem proj_apply (i : Fin m) (x : B) : proj e i x = e x i :=
  rfl

/-- The block subalgebra `Γᵢ := projᵢ(Λ)`. -/
def blockOrder (i : Fin m) : Subalgebra ℤ (Matrix (Fin (d i)) (Fin (d i)) (D i)) :=
  Λ.map (proj e i)

theorem span_blockOrder (hΛ : Submodule.span ℚ (Λ : Set B) = ⊤) (i : Fin m) :
    Submodule.span ℚ (blockOrder e Λ i : Set (Matrix (Fin (d i)) (Fin (d i)) (D i))) = ⊤ := by
  let p : B →ₗ[ℚ] Matrix (Fin (d i)) (Fin (d i)) (D i) :=
    ((Pi.evalAlgHom ℚ (fun i ↦ Matrix (Fin (d i)) (Fin (d i)) (D i)) i).comp
      e.toAlgHom).toLinearMap
  have hp : (blockOrder e Λ i : Set (Matrix (Fin (d i)) (Fin (d i)) (D i))) = p '' Λ := by
    rw [blockOrder, Subalgebra.coe_map]; rfl
  rw [hp, Submodule.span_image, hΛ, Submodule.map_top, LinearMap.range_eq_top]
  intro y
  classical
  exact ⟨e.symm (Pi.single i y), by simp [p]⟩

variable (v : HeightOneSpectrum ℤ)

theorem blockProj_mem (i : Fin m) {x : v.adicCompletionIntegers ℚ ⊗[ℤ] B}
    (hx : x ∈ Λ.baseChange (v.adicCompletionIntegers ℚ)) :
    blockProj v e i x ∈ (blockOrder e Λ i).baseChange (v.adicCompletionIntegers ℚ) := by
  obtain ⟨t, rfl⟩ := hx
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul a l =>
    simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, Algebra.TensorProduct.map_tmul,
      AlgHom.id_apply, Subalgebra.coe_val]
    rw [blockProj_tmul]
    have h1 : e l i ∈ blockOrder e Λ i := Subalgebra.mem_map.2 ⟨l, l.2, proj_apply e i l⟩
    have h2 := Subalgebra.tmul_mem_baseChange h1 a
    exact h2
  | add x y hx hy => rw [map_add, map_add]; exact add_mem hx hy

theorem exists_blockProj_eq (i : Fin m) {w : v.adicCompletionIntegers ℚ ⊗[ℤ] _}
    (hw : w ∈ (blockOrder e Λ i).baseChange (v.adicCompletionIntegers ℚ)) :
    ∃ x ∈ Λ.baseChange (v.adicCompletionIntegers ℚ), blockProj v e i x = w := by
  obtain ⟨t, rfl⟩ := hw
  induction t using TensorProduct.induction_on with
  | zero => exact ⟨0, zero_mem _, by simp⟩
  | tmul a γ =>
    obtain ⟨l, hl, hγ⟩ := Subalgebra.mem_map.1 γ.2
    have h1 : a ⊗ₜ[ℤ] l ∈ Λ.baseChange (v.adicCompletionIntegers ℚ) :=
      Subalgebra.tmul_mem_baseChange hl a
    refine ⟨a ⊗ₜ l, h1, ?_⟩
    simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, Algebra.TensorProduct.map_tmul,
      AlgHom.id_apply, Subalgebra.coe_val]
    rw [blockProj_tmul, ← hγ, proj_apply]
  | add x y hx hy =>
    obtain ⟨x', hx', hx''⟩ := hx
    obtain ⟨y', hy', hy''⟩ := hy
    exact ⟨x' + y', add_mem hx' hy', by rw [map_add, map_add, hx'', hy'']⟩

theorem blockProj_injective {x y : v.adicCompletionIntegers ℚ ⊗[ℤ] B}
    (h : ∀ i, blockProj v e i x = blockProj v e i y) : x = y :=
  (locBlocks v e).injective (funext fun i ↦ by rw [locBlocks_apply, locBlocks_apply, h])

/-- **Gluing.** If `N εᵢ ∈ Λ` for all central idempotents and every block of `y` is
`≡ 1 mod N Γᵢ,v`, then `y ∈ Λ_v`. -/
theorem mem_baseChange_of_congVal {N : ℤ} (hN : ∀ i, N • e.symm (Pi.single i 1) ∈ Λ)
    {y : v.adicCompletionIntegers ℚ ⊗[ℤ] B}
    (hy : ∀ i, CongVal ((blockOrder e Λ i).baseChange (v.adicCompletionIntegers ℚ)) N
      (blockProj v e i y)) :
    y ∈ Λ.baseChange (v.adicCompletionIntegers ℚ) := by
  choose w hw hwy using hy
  choose x hx hxw using fun i ↦ exists_blockProj_eq e Λ v i (hw i)
  have key : y = 1 + ∑ i, (1 ⊗ₜ (N • e.symm (Pi.single i 1))) * x i := by
    apply blockProj_injective e v
    intro j
    rw [map_add, map_one, map_sum, Finset.sum_eq_single j]
    · rw [map_mul, blockProj_tmul, hxw, map_zsmul, AlgEquiv.apply_symm_apply, Pi.smul_apply,
        Pi.single_eq_same, TensorProduct.tmul_smul, ← Algebra.TensorProduct.one_def,
        smul_mul_assoc, one_mul, ← hwy j]
      abel
    · intro i _ hij
      rw [map_mul, blockProj_tmul, map_zsmul, AlgEquiv.apply_symm_apply, Pi.smul_apply,
        Pi.single_eq_of_ne' hij, smul_zero, TensorProduct.tmul_zero, zero_mul]
    · intro h; exact absurd (Finset.mem_univ j) h
  rw [key]
  exact add_mem (one_mem _) (Subalgebra.sum_mem _ fun i _ ↦
    mul_mem (Subalgebra.tmul_mem_baseChange (hN i) 1) (hx i))

end Glue

/-- The unit of `B` with block components `gᵢ`. -/
def unitOf {B : Type*} [Ring B] [Algebra ℚ B] {m : ℕ} {D : Fin m → Type*} [∀ i, Ring (D i)]
    [∀ i, Algebra ℚ (D i)] {d : Fin m → ℕ}
    (e : B ≃ₐ[ℚ] Π i, Matrix (Fin (d i)) (Fin (d i)) (D i)) :
    (Π i, GL (Fin (d i)) (D i)) →* Bˣ :=
  (Units.map e.symm.toRingEquiv.toMonoidHom).comp MulEquiv.piUnits.symm.toMonoidHom

theorem apply_unitOf {B : Type*} [Ring B] [Algebra ℚ B] {m : ℕ} {D : Fin m → Type*}
    [∀ i, Ring (D i)] [∀ i, Algebra ℚ (D i)] {d : Fin m → ℕ}
    (e : B ≃ₐ[ℚ] Π i, Matrix (Fin (d i)) (Fin (d i)) (D i)) (g : Π i, GL (Fin (d i)) (D i))
    (i : Fin m) : e (unitOf e g : B) i = (g i : Matrix (Fin (d i)) (Fin (d i)) (D i)) := by
  show e (e.symm _) i = _
  rw [AlgEquiv.apply_symm_apply]
  rfl

theorem apply_unitOf_inv {B : Type*} [Ring B] [Algebra ℚ B] {m : ℕ} {D : Fin m → Type*}
    [∀ i, Ring (D i)] [∀ i, Algebra ℚ (D i)] {d : Fin m → ℕ}
    (e : B ≃ₐ[ℚ] Π i, Matrix (Fin (d i)) (Fin (d i)) (D i)) (g : Π i, GL (Fin (d i)) (D i))
    (i : Fin m) :
    e (↑(unitOf e g)⁻¹ : B) i = (↑(g i)⁻¹ : Matrix (Fin (d i)) (Fin (d i)) (D i)) := by
  rw [← map_inv, apply_unitOf]
  rfl

section Principal

variable {B : Type*} [Ring B] [Algebra ℚ B] {m : ℕ} {D : Fin m → Type*} [∀ i, Ring (D i)]
  [∀ i, Algebra ℚ (D i)] {d : Fin m → ℕ}
  (e : B ≃ₐ[ℚ] Π i, Matrix (Fin (d i)) (Fin (d i)) (D i)) {Λ : Subalgebra ℤ B}
  (hΛ : Submodule.span ℚ (Λ : Set B) = ⊤) (v : HeightOneSpectrum ℤ) (i : Fin m)

theorem blockProj_mul_principal_inv (y : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ) (c : Bˣ) :
    blockProj v e i ((y * (principal ℚ Λ hΛ c v)⁻¹ : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ) :
      v.adicCompletionIntegers ℚ ⊗[ℤ] B) =
      blockProj v e i (y : v.adicCompletionIntegers ℚ ⊗[ℤ] B) * (1 ⊗ₜ e (↑c⁻¹ : B) i) := by
  rw [Units.val_mul, map_mul, ← RestrictedProduct.inv_apply, ← map_inv, coe_principal_apply,
    blockProj_tmul]

theorem blockProj_mul_principal_inv_inv (y : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ) (c : Bˣ) :
    blockProj v e i (↑(y * (principal ℚ Λ hΛ c v)⁻¹)⁻¹ : v.adicCompletionIntegers ℚ ⊗[ℤ] B) =
      (1 ⊗ₜ e (c : B) i) * blockProj v e i (↑y⁻¹ : v.adicCompletionIntegers ℚ ⊗[ℤ] B) := by
  rw [mul_inv_rev, inv_inv, Units.val_mul, map_mul, coe_principal_apply, blockProj_tmul]

end Principal

end Assembly


open Assembly ElementaryApprox

/-- If `B` has no noncommutative division block of size one, elementary cancellation
holds for every `ℤ`-subalgebra `Λ` spanning `B` (in particular every order). -/
theorem elemCancel_of_noDivisionComponent {B : Type*} [Ring B] [Algebra ℚ B]
    [FiniteDimensional ℚ B] (hB : NoDivisionComponent B) (Λ : Subalgebra ℤ B)
    (hΛo : IsOrder ℚ Λ) (hΛ : Submodule.span ℚ (Λ : Set B) = ⊤) : ElemCancel Λ hΛ := by
  classical
  obtain ⟨m, D, d, _, _, hfd, hblk, ⟨e⟩⟩ := hB
  intro β k hβ
  -- the hypothesis for `β⁻¹`
  have hβ' : ∀ v : HeightOneSpectrum ℤ,
      ∃ g ∈ elementarySubgroup (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B),
        (g : Matrix (Fin (k + 1)) (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) =
          Matrix.diagonal (Pi.mulSingle 0
            ((β⁻¹ v : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ) : v.adicCompletionIntegers ℚ ⊗[ℤ] B)) := by
    intro v
    obtain ⟨g, hg, hgβ⟩ := hβ v
    refine ⟨g⁻¹, inv_mem hg, Units.inv_eq_of_mul_eq_one_left ?_⟩
    rw [hgβ, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one, RestrictedProduct.inv_apply]
    congr 1
    funext j
    simp only [Pi.mulSingle_apply]
    split_ifs <;> simp
  -- the integer `N`
  obtain ⟨N, hN0, hN⟩ : ∃ N : ℤ, N ≠ 0 ∧ ∀ i, N • e.symm (Pi.single i 1) ∈ Λ := by
    choose c hc0 hc using fun i ↦ Submodule.IsLattice.exists_ne_zero_smul_mem ℚ
      (Subalgebra.toSubmodule Λ) hΛ (e.symm (Pi.single i 1))
    refine ⟨∏ i, c i, Finset.prod_ne_zero_iff.2 fun i _ ↦ hc0 i, fun i ↦ ?_⟩
    rw [← Finset.mul_prod_erase _ c (Finset.mem_univ i), mul_comm, mul_smul]
    exact zsmul_mem (show c i • e.symm (Pi.single i 1) ∈ Λ from hc i) _
  -- the blocks
  have hblock : ∀ i, ∃ g : GL (Fin (d i)) (D i), IsCong (blockOrder e Λ i) N
      ((fun v ↦ Units.map (blockProj v e i).toMonoidHom (β⁻¹ v)) *
        (ElementaryApprox.diag g)⁻¹) := by
    intro i
    by_cases hd : 2 ≤ d i
    · refine (exists_isCong (span_blockOrder e Λ hΛ i) hN0 _ ?_ ?_).imp fun g hg ↦ hg.2
      · filter_upwards [(β⁻¹).eventually] with v hv
        exact ⟨blockProj_mem e Λ v i hv.1, blockProj_mem e Λ v i hv.2⟩
      · intro v
        exact locMatrix_blockProj_mem_elementarySubgroup v e 0 _ (hβ' v) i hd
    · refine ⟨1, ?_⟩
      have h1 : (fun v ↦ Units.map (blockProj v e i).toMonoidHom (β⁻¹ v)) = 1 := by
        funext v
        rcases Nat.lt_or_ge (d i) 1 with h0 | h1
        · ext : 1
          apply (locMatrix v (B := D i) (n := Fin (d i))).injective
          ext a b
          exact absurd a.isLt (by omega)
        · exact blockProj_eq_one v e 0 _ (hβ' v) i (by omega) ((hblk i).resolve_left hd)
      rw [h1, map_one, inv_one, mul_one]
      exact isCong_one N
  choose g hg using hblock
  refine ⟨(unitOf e g)⁻¹, (β⁻¹ * (principal ℚ Λ hΛ (unitOf e g))⁻¹)⁻¹, inv_mem fun v ↦ ?_, ?_⟩
  · show β⁻¹ v * (principal ℚ Λ hΛ (unitOf e g) v)⁻¹ ∈ _
    refine ⟨mem_baseChange_of_congVal e Λ v hN fun i ↦ ?_,
      mem_baseChange_of_congVal e Λ v hN fun i ↦ ?_⟩
    · have h := (hg i v).1
      rw [Pi.mul_apply, Units.val_mul, Pi.inv_apply, ElementaryApprox.coe_diag_inv_apply] at h
      rw [Units.coeHom_apply, blockProj_mul_principal_inv, apply_unitOf_inv]
      exact h
    · have h := (hg i v).2
      rw [Pi.mul_apply, mul_inv_rev, Units.val_mul, ← Pi.inv_apply, inv_inv,
        ElementaryApprox.coe_diag_apply] at h
      rw [Units.coeHom_apply, blockProj_mul_principal_inv_inv, apply_unitOf]
      exact h
  · rw [map_inv]
    group

end CDCompact.Jacobinski
