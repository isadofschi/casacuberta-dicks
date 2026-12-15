/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Jacobinski.Lattice
import TauCeti.RingTheory.IntegralOrder.Ideles.FractionalIdeal

/-!
# Jacobinski: reduction of rank-one cancellation to an idelic statement

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

Let `G` be a finite group, `Λ = ℤ[G] ⊆ B = ℚ[G]`. By `Lattice.lean` and `LocalFree.lean`, a
module `P` with `P × Λᵏ ≃ Λᵏ⁺¹` is `≅ I(α)` (`LatticeModule α`) for a finite idele `α` of the
opposite order `Λᵒᵖ ⊆ Bᵐᵒᵖ`, and `I(α) ≅ Λ` as soon as `α ∈ principal(Bᵐᵒᵖ)ˣ · U_f(Λᵒᵖ)`.

This file shows: the stable isomorphism `I(α) × Λᵏ ≃ Λᵏ⁺¹` extends to
`Bᵏ⁺¹`, and comparing completions gives `diag(α_v, 1, …, 1) = γ · u_v` with `γ ∈ GLₖ₊₁(Bᵐᵒᵖ)`
global and `u_v ∈ GLₖ₊₁(Λᵒᵖ_v)` for every finite place `v`. The remaining arithmetic input
(steps 4–5: reduced norms, `GLₙ = Eₙ · GL₁`, strong approximation) is isolated in the
hypothesis `CDCompact.Jacobinski.RankOneCancel`, which is proved in `Assembly.lean`.

## Main definitions

* `CDCompact.Jacobinski.RankOneCancel Λ hΛ`: for an order `Λ` in a `ℚ`-algebra `B`, every finite
  idele `α` with `diag(α_v, 1, …, 1) = γ u_v` (`γ` global, `u_v` locally integral and invertible)
  lies in `principal(Bˣ) · U_f(Λ)`.
* `CDCompact.Jacobinski.RankOneCancelGroupRing G`: the instance `Λ = ℤ[G]ᵒᵖ ⊆ ℚ[G]ᵐᵒᵖ`.

## Main results

* `CDCompact.Jacobinski.exists_local_factorization`: (generic) a global matrix pair `γ, γ'`
  (`γγ' = γ'γ = 1`) with the integrality pattern of a stable isomorphism `I(α) × Λᵏ ≃ Λᵏ⁺¹`
  gives the hypothesis of `RankOneCancel`.
* `CDCompact.Jacobinski.exists_principal_mul_of_linearEquiv`: (step 3) from
  `I(α) × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺¹` and `RankOneCancel`, `α = principal b * u`.
* `CDCompact.Jacobinski.free_of_rankOneCancel`: `RankOneCancel` ⇒ every `P` with
  `P × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺¹` is free of rank one.
* `CDCompact.Jacobinski.free_of_rankOneCancel_of_isStablyFree`: the same for finitely generated
  stably free `P` of `ℤ`-rank `|G|`.
* `CDCompact.Jacobinski.rankOneCancel_bot_rat`: sanity check, `RankOneCancel` holds for `ℤ ⊆ ℚ`
  (class number one), without using its hypothesis.
-/

open scoped MonoidAlgebra TensorProduct Pointwise RestrictedProduct
open IsDedekindDomain TauCeti.OrderIdeles TauCeti.IntegralOrder

noncomputable section

namespace CDCompact.Jacobinski

/-! ### The hypothesis -/

/-- **Rank-one cancellation for an order** `Λ ⊆ B`.

If a finite idele `α` of `Λ` satisfies, at every finite place `v`,
`diag(α_v, 1, …, 1) = γ · u_v` with one global `γ ∈ GLₖ₊₁(B)` and `u_v ∈ GLₖ₊₁(B_v)` having all
entries of `u_v` and `u_v⁻¹` in `Λ_v`, then `α = b · u` with `b ∈ Bˣ` principal and `u` a unit
idele.

**Meaning.** For `Λ` acting on the right of `I(α)` (and `B = ℚ[G]ᵐᵒᵖ` for left modules), the
hypothesis says exactly `I(α) ⊕ Λᵏ ≅ Λᵏ⁺¹` (this is what
`CDCompact.Jacobinski.exists_principal_mul_of_linearEquiv` extracts), and the conclusion says
`I(α) ≅ Λ`. So `RankOneCancel Λ` is "stably free locally free rank-one `Λ`-lattices are free".

**Not trivially false.** It holds when `B` satisfies the Eichler condition:
taking reduced norms, `GLₙ(Λ_v) = Eₙ · GL₁(Λ_v)` and `GLₙ(B) = Eₙ · GL₁(B)` (stable range
one) give `u'_v ∈ Λ_vˣ`, `a ∈ Bˣ` with `nr(u'_v⁻¹ α_v a⁻¹) = 1`; strong approximation for `SL₁`
then writes `β = u'⁻¹ α a⁻¹ = v b` with `v ∈ U_f(Λ)`, `b ∈ ker nr`, hence `α ∈ Bˣ U_f(Λ)`. It also
holds for `ℤ ⊆ ℚ` (`CDCompact.Jacobinski.rankOneCancel_bot_rat`).

**Not trivially true.** It fails for some group rings without the Eichler condition (Swan's
stably free non-free ideals of `ℤ[Q₃₂]`, whose rational group algebra has a totally definite
quaternion block). -/
def RankOneCancel {B : Type*} [Ring B] [Algebra ℚ B] (Λ : Subalgebra ℤ B)
    (hΛ : Submodule.span ℚ (Λ : Set B) = ⊤) : Prop :=
  ∀ (α : FiniteIdeles ℚ Λ) (k : ℕ) (γ : GL (Fin (k + 1)) B),
    (∀ v : HeightOneSpectrum ℤ,
      ∃ u : GL (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B),
        (∀ i j, (↑u : Matrix (Fin (k + 1)) (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) i j ∈
            Subalgebra.baseChange (v.adicCompletionIntegers ℚ) Λ) ∧
        (∀ i j, (↑(u⁻¹) : Matrix (Fin (k + 1)) (Fin (k + 1))
            (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) i j ∈
            Subalgebra.baseChange (v.adicCompletionIntegers ℚ) Λ) ∧
        Matrix.diagonal (Function.update (1 : Fin (k + 1) → v.adicCompletionIntegers ℚ ⊗[ℤ] B) 0
            ((α v : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ) : v.adicCompletionIntegers ℚ ⊗[ℤ] B)) =
          (γ : Matrix _ _ B).map (Algebra.TensorProduct.includeRight :
              B →ₐ[ℤ] v.adicCompletionIntegers ℚ ⊗[ℤ] B) *
            (u : Matrix (Fin (k + 1)) (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B))) →
    ∃ (b : Bˣ) (u : FiniteIdeles ℚ Λ), u ∈ unitIdeles ℚ Λ ∧ α = principal ℚ Λ hΛ b * u

/-! ### The local factorization (generic) -/

section Generic

variable {B : Type*} [Ring B] [Algebra ℚ B] {Λ : Subalgebra ℤ B}

/-- If `c · I(α) ⊆ Λ` then `c α_v ∈ Λ_v`: the completion of `I(α)` is `α_v Λ_v`
(`baseChange_lattice`) and contains `α_v`. -/
theorem one_tmul_mul_mem_baseChange (hΛ : Submodule.span ℚ (Λ : Set B) = ⊤)
    {α : FiniteIdeles ℚ Λ} {c : B} (hc : ∀ y ∈ lattice ℚ Λ α, c * y ∈ Λ)
    (v : HeightOneSpectrum ℤ) :
    ((1 : v.adicCompletionIntegers ℚ) ⊗ₜ[ℤ] c) *
        ((α v : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ) : v.adicCompletionIntegers ℚ ⊗[ℤ] B) ∈
      Λ.baseChange (v.adicCompletionIntegers ℚ) := by
  set O := v.adicCompletionIntegers ℚ
  have hα : ((α v : (O ⊗[ℤ] B)ˣ) : O ⊗[ℤ] B) ∈ (lattice ℚ Λ α).baseChange O := by
    rw [baseChange_lattice hΛ]
    convert Submodule.smul_mem_pointwise_smul (1 : O ⊗[ℤ] B) ((α v : (O ⊗[ℤ] B)ˣ) : O ⊗[ℤ] B)
      (Subalgebra.toSubmodule (Λ.baseChange O)) (Subalgebra.one_mem _) using 1
    simp
  have hle : (lattice ℚ Λ α).baseChange O ≤
      (Subalgebra.toSubmodule (Λ.baseChange O)).comap
        (LinearMap.mulLeft O ((1 : O) ⊗ₜ[ℤ] c)) := by
    rw [Submodule.baseChange_le_iff_le_comap]
    intro y hy
    simp only [Submodule.mem_comap, Submodule.restrictScalars_mem, TensorProduct.mk_apply,
      LinearMap.mulLeft_apply, Algebra.TensorProduct.tmul_mul_tmul, mul_one,
      Subalgebra.mem_toSubmodule]
    exact Subalgebra.tmul_mem_baseChange (hc y hy) 1
  exact hle hα

variable {k : ℕ}

/-- **The local factorization.** Let `γ, γ'` be mutually inverse matrices over `B` such that
column `0` of `γ'` maps `I(α)` into `Λ`, the other columns of `γ'` are in `Λ`, row `0` of `γ` is
in `I(α)`, and the other rows of `γ` are in `Λ`. Then at every place,
`diag(α_v, 1, …, 1) = γ u_v` with `u_v = γ' diag(α_v, 1, …)` and `u_v⁻¹ = diag(α_v⁻¹, 1, …) γ`
integral. -/
theorem exists_local_factorization (hΛ : Submodule.span ℚ (Λ : Set B) = ⊤)
    (α : FiniteIdeles ℚ Λ) (γ : GL (Fin (k + 1)) B)
    (h0 : ∀ a, ∀ y ∈ lattice ℚ Λ α, (↑γ⁻¹ : Matrix (Fin (k + 1)) (Fin (k + 1)) B) a 0 * y ∈ Λ)
    (hs : ∀ a (j : Fin k), (↑γ⁻¹ : Matrix (Fin (k + 1)) (Fin (k + 1)) B) a j.succ ∈ Λ)
    (h0' : ∀ b, (γ : Matrix (Fin (k + 1)) (Fin (k + 1)) B) 0 b ∈ lattice ℚ Λ α)
    (hs' : ∀ (j : Fin k) b, (γ : Matrix (Fin (k + 1)) (Fin (k + 1)) B) j.succ b ∈ Λ)
    (v : HeightOneSpectrum ℤ) :
    ∃ u : GL (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B),
        (∀ i j, (↑u : Matrix (Fin (k + 1)) (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) i j ∈
            Subalgebra.baseChange (v.adicCompletionIntegers ℚ) Λ) ∧
        (∀ i j, (↑(u⁻¹) : Matrix (Fin (k + 1)) (Fin (k + 1))
            (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) i j ∈
            Subalgebra.baseChange (v.adicCompletionIntegers ℚ) Λ) ∧
        Matrix.diagonal (Function.update (1 : Fin (k + 1) → v.adicCompletionIntegers ℚ ⊗[ℤ] B) 0
            ((α v : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ) : v.adicCompletionIntegers ℚ ⊗[ℤ] B)) =
          (γ : Matrix _ _ B).map (Algebra.TensorProduct.includeRight :
              B →ₐ[ℤ] v.adicCompletionIntegers ℚ ⊗[ℤ] B) *
            (u : Matrix (Fin (k + 1)) (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) := by
  set O := v.adicCompletionIntegers ℚ
  let ι : B →+* O ⊗[ℤ] B := (Algebra.TensorProduct.includeRight : B →ₐ[ℤ] O ⊗[ℤ] B).toRingHom
  set a : O ⊗[ℤ] B := ((α v : (O ⊗[ℤ] B)ˣ) : O ⊗[ℤ] B)
  set a' : O ⊗[ℤ] B := (((α v)⁻¹ : (O ⊗[ℤ] B)ˣ) : O ⊗[ℤ] B)
  set D := Matrix.diagonal (Function.update (1 : Fin (k + 1) → O ⊗[ℤ] B) 0 a)
  set D' := Matrix.diagonal (Function.update (1 : Fin (k + 1) → O ⊗[ℤ] B) 0 a')
  set g := (γ : Matrix (Fin (k + 1)) (Fin (k + 1)) B).map ι
  set g' := (↑γ⁻¹ : Matrix (Fin (k + 1)) (Fin (k + 1)) B).map ι
  have hDD' : D * D' = 1 := by
    rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1
    funext i
    rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨j, rfl⟩
    · simp [a, a']
    · simp
  have hD'D : D' * D = 1 := by
    rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1
    funext i
    rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨j, rfl⟩
    · simp [a, a']
    · simp
  have hgg' : g * g' = 1 := by
    rw [← Matrix.map_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one]
    exact Matrix.map_one _ (map_zero ι) (map_one ι)
  have hg'g : g' * g = 1 := by
    rw [← Matrix.map_mul, ← Units.val_mul, inv_mul_cancel, Units.val_one]
    exact Matrix.map_one _ (map_zero ι) (map_one ι)
  let u : GL (Fin (k + 1)) (O ⊗[ℤ] B) :=
    ⟨g' * D, D' * g, by
      rw [mul_assoc, ← mul_assoc D, hDD', one_mul, hg'g],
      by rw [mul_assoc, ← mul_assoc g, hgg', one_mul, hD'D]⟩
  refine ⟨u, fun i j ↦ ?_, fun i j ↦ ?_, ?_⟩
  · change (g' * D) i j ∈ _
    rw [Matrix.mul_diagonal]
    rcases Fin.eq_zero_or_eq_succ j with rfl | ⟨j, rfl⟩
    · rw [Function.update_self]
      exact one_tmul_mul_mem_baseChange hΛ (h0 i) v
    · rw [Function.update_of_ne (Fin.succ_ne_zero j), Pi.one_apply, mul_one]
      exact Subalgebra.tmul_mem_baseChange (hs i j) 1
  · change (D' * g) i j ∈ _
    rw [Matrix.diagonal_mul]
    rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
    · rw [Function.update_self]
      exact mem_lattice_iff.1 (h0' j) v
    · rw [Function.update_of_ne (Fin.succ_ne_zero i), Pi.one_apply, one_mul]
      exact Subalgebra.tmul_mem_baseChange (hs' i j) 1
  · change D = g * (g' * D)
    rw [← mul_assoc, hgg', one_mul]

end Generic

/-! ### Transpose-opposite of matrices -/

section OpT

variable {B : Type*} [Ring B] {n : Type*} [Fintype n] [DecidableEq n]

/-- `M ↦ (Mᵀ)ᵒᵖ`, an anti-isomorphism `Mₙ(B) → Mₙ(Bᵐᵒᵖ)`. -/
def opT (M : Matrix n n B) : Matrix n n Bᵐᵒᵖ := fun a b ↦ MulOpposite.op (M b a)

omit [DecidableEq n] in
theorem opT_mul (M N : Matrix n n B) : opT M * opT N = opT (N * M) := by
  ext a b
  simp only [opT, Matrix.mul_apply, ← MulOpposite.op_mul]
  exact (map_sum (MulOpposite.opAddEquiv : B ≃+ Bᵐᵒᵖ) _ _).symm

omit [Fintype n] in
theorem opT_one : opT (1 : Matrix n n B) = 1 := by
  ext a b
  simp only [opT, Matrix.one_apply, eq_comm (a := b)]
  split_ifs <;> simp

end OpT

/-! ### Step 3 for `ℤ[G]`: the stable isomorphism as a matrix -/

section GroupRing

variable {G : Type*} [Group G] [Fintype G]

local notation "B" => MonoidAlgebra ℚ G

variable (G) in
/-- **`RankOneCancel` for `ℤ[G]`**, in the side convention of `Lattice.lean`: the order `ℤ[G]ᵒᵖ` in
`ℚ[G]ᵐᵒᵖ`. -/
abbrev RankOneCancelGroupRing : Prop :=
  RankOneCancel (intGroupRing G).op span_intGroupRing_op

variable {α : FiniteIdeles ℚ (intGroupRing G).op} {k : ℕ}

/-- The coordinates in `ℚ[G]ᵏ⁺¹` of an element of `I(α) × ℤ[G]ᵏ`. -/
def vecOf (y : LatticeModule α × (Fin k → MonoidAlgebra ℤ G)) : Fin (k + 1) → B :=
  Matrix.vecCons (LatticeModule.val y.1) fun j ↦ toRat G (y.2 j)

omit [Fintype G] in
@[simp] theorem vecOf_zero' (y : LatticeModule α × (Fin k → MonoidAlgebra ℤ G)) :
    vecOf y 0 = LatticeModule.val y.1 := rfl

omit [Fintype G] in
@[simp] theorem vecOf_succ (y : LatticeModule α × (Fin k → MonoidAlgebra ℤ G)) (j : Fin k) :
    vecOf y j.succ = toRat G (y.2 j) := rfl

omit [Fintype G] in
/-- `vecOf` is additive. -/
def vecOfHom : LatticeModule α × (Fin k → MonoidAlgebra ℤ G) →+ (Fin (k + 1) → B) where
  toFun := vecOf
  map_zero' := by
    funext i
    refine Fin.cases ?_ (fun j ↦ ?_) i <;> simp
  map_add' x y := by
    funext i
    refine Fin.cases ?_ (fun j ↦ ?_) i <;> simp

omit [Fintype G] in
theorem vecOf_smul (t : MonoidAlgebra ℤ G) (y : LatticeModule α × (Fin k → MonoidAlgebra ℤ G))
    (i : Fin (k + 1)) : vecOf (t • y) i = toRat G t * vecOf y i := by
  refine Fin.cases ?_ (fun j ↦ ?_) i <;> simp

variable (φ : (LatticeModule α × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G]
  (Fin (k + 1) → MonoidAlgebra ℤ G))

/-- The matrix of `φ⁻¹` (rows `vecOf (φ⁻¹ eᵢ)`), acting on row vectors from the right. -/
def psiMat : Matrix (Fin (k + 1)) (Fin (k + 1)) B :=
  fun b ↦ vecOf (φ.symm (Pi.single b 1))

/-- The matrix of `φ`, given an integer `N ≠ 0` and `n₀ ∈ I(α)` with `n₀ = N`: row `0` is
`N⁻¹ φ(n₀, 0)`, row `j + 1` is `φ(0, eⱼ)`. -/
def phiMat (N : ℤ) (n₀ : LatticeModule α) : Matrix (Fin (k + 1)) (Fin (k + 1)) B :=
  Matrix.vecCons ((N : ℚ)⁻¹ • fun a ↦ toRat G (φ (n₀, 0) a))
    fun j a ↦ toRat G (φ (0, Pi.single j 1) a)

omit [Fintype G] in
/-- `φ⁻¹` is right multiplication by `psiMat`. -/
theorem vecOf_symm_apply (z : Fin (k + 1) → MonoidAlgebra ℤ G) (a : Fin (k + 1)) :
    vecOf (φ.symm z) a = ∑ b, toRat G (z b) * psiMat φ b a := by
  have hz : z = ∑ b, z b • Pi.single b (1 : MonoidAlgebra ℤ G) := by
    ext i
    simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hz]
  rw [map_sum]
  change vecOfHom (∑ b, φ.symm (z b • Pi.single b 1)) a = _
  rw [map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun b _ ↦ ?_
  rw [map_smul]
  exact vecOf_smul _ _ a

variable {φ}

/-- **The key point of step 3**: on `I(α) × 0`, `φ` is right multiplication by the row
`N⁻¹ φ(n₀, 0)`. (Clear denominators: `m x ∈ ℤ[G]` for some integer `m ≠ 0`, and
`m N x = (m x) n₀`.) -/
theorem toRat_apply_inl {N : ℤ} (hN : N ≠ 0) {n₀ : LatticeModule α}
    (hn₀ : LatticeModule.val n₀ = N • (1 : B)) (x : LatticeModule α) (a : Fin (k + 1)) :
    toRat G (φ (x, 0) a) = LatticeModule.val x * phiMat φ N n₀ 0 a := by
  have hspan : Submodule.span ℚ ((Subalgebra.toSubmodule (intGroupRing G) : Submodule ℤ B) :
      Set B) = ⊤ := (groupRing_isOrder ℤ ℚ G).span_eq_top
  obtain ⟨m, hm, hmx⟩ := Submodule.IsLattice.exists_ne_zero_smul_mem ℚ _ hspan
    (LatticeModule.val x)
  have : m • LatticeModule.val x ∈ Set.range (toRat G) := by
    rw [range_toRat]
    exact hmx
  obtain ⟨t, ht⟩ := this
  have hval : ∀ (c : ℤ) (y : LatticeModule α),
      LatticeModule.val (c • y) = c • LatticeModule.val y := fun c y ↦
    map_zsmul (LatticeModule.valAddHom (α := α)) c y
  have hxeq : (m * N) • x = t • n₀ := LatticeModule.ext (by
    rw [hval, LatticeModule.val_smul, ht, hn₀, smul_mul_assoc, mul_smul_comm, mul_one, mul_smul])
  set r := toRat G (φ (n₀, 0) a)
  have hL : (m * N) • toRat G (φ (x, 0) a) = (m • LatticeModule.val x) * r := by
    rw [← map_zsmul, ← Pi.smul_apply, ← map_zsmul, Prod.smul_mk, smul_zero, hxeq,
      show ((t • n₀, (0 : Fin k → MonoidAlgebra ℤ G))) = t • (n₀, 0) by simp, map_smul,
      Pi.smul_apply, smul_eq_mul, map_mul, ht]
  have hmN : ((m * N : ℤ) : ℚ) ≠ 0 := by exact_mod_cast mul_ne_zero hm hN
  apply smul_right_injective B hmN
  simp only [phiMat, Matrix.cons_val_zero, Pi.smul_apply]
  change ((m * N : ℤ) : ℚ) • toRat G (φ (x, 0) a) =
    ((m * N : ℤ) : ℚ) • (LatticeModule.val x * ((N : ℚ)⁻¹ • r))
  rw [Int.cast_smul_eq_zsmul ℚ, hL, mul_smul_comm, smul_smul, Int.cast_mul,
    mul_inv_cancel_right₀ (by exact_mod_cast hN : (N : ℚ) ≠ 0), Int.cast_smul_eq_zsmul ℚ,
    smul_mul_assoc]

/-- `φ` is right multiplication by `phiMat`. -/
theorem toRat_apply_eq_sum {N : ℤ} (hN : N ≠ 0) {n₀ : LatticeModule α}
    (hn₀ : LatticeModule.val n₀ = N • (1 : B))
    (y : LatticeModule α × (Fin k → MonoidAlgebra ℤ G)) (a : Fin (k + 1)) :
    toRat G (φ y a) = ∑ l, vecOf y l * phiMat φ N n₀ l a := by
  have hy : y = (y.1, 0) + ∑ j, y.2 j • ((0 : LatticeModule α), Pi.single j (1 : MonoidAlgebra ℤ G)) := by
    refine Prod.ext ?_ ?_
    · simp [Prod.fst_sum]
    · ext i
      simp [Prod.snd_sum, Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hy]
  rw [map_add, map_sum, Fin.sum_univ_succ]
  simp only [map_smul, Pi.add_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, map_add,
    map_sum, map_mul]
  rw [toRat_apply_inl hN hn₀]
  simp [phiMat]

theorem psiMat_mul_phiMat {N : ℤ} (hN : N ≠ 0) {n₀ : LatticeModule α}
    (hn₀ : LatticeModule.val n₀ = N • (1 : B)) : psiMat φ * phiMat φ N n₀ = 1 := by
  refine Matrix.ext fun b a ↦ ?_
  rw [Matrix.mul_apply]
  change ∑ l, vecOf (φ.symm (Pi.single b 1)) l * phiMat φ N n₀ l a = _
  rw [← toRat_apply_eq_sum hN hn₀, LinearEquiv.apply_symm_apply, Matrix.one_apply,
    Pi.single_apply]
  by_cases h : a = b
  · subst h; simp
  · simp [h, Ne.symm h]

omit [Fintype G] in
theorem phiMat_mul_psiMat {N : ℤ} {n₀ : LatticeModule α} (hN : N ≠ 0)
    (hn₀ : LatticeModule.val n₀ = N • (1 : B)) : phiMat φ N n₀ * psiMat φ = 1 := by
  refine Matrix.ext fun b a ↦ ?_
  rw [Matrix.mul_apply]
  refine Fin.cases ?_ (fun j ↦ ?_) b
  · simp only [phiMat, Matrix.cons_val_zero, Pi.smul_apply, smul_mul_assoc, ← Finset.smul_sum]
    rw [← vecOf_symm_apply, LinearEquiv.symm_apply_apply]
    refine Fin.cases ?_ (fun i ↦ ?_) a
    · rw [vecOf_zero', hn₀, ← Int.cast_smul_eq_zsmul ℚ, smul_smul,
        inv_mul_cancel₀ (by exact_mod_cast hN : (N : ℚ) ≠ 0), one_smul]
      simp
    · simp [(Fin.succ_ne_zero i).symm]
  · simp only [phiMat, Matrix.cons_val_succ]
    rw [← vecOf_symm_apply, LinearEquiv.symm_apply_apply]
    refine Fin.cases ?_ (fun i ↦ ?_) a
    · simp [Fin.succ_ne_zero j]
    · simp [Matrix.one_apply, Pi.single_apply, Fin.succ_inj, eq_comm]

-- The `ℤ`-algebra structure on `ℚ[G]ᵐᵒᵖ` used by `RankOneCancel` (`Ring.toIntAlgebra`) and the one
-- used by `Lattice.lean` (`MulOpposite.instAlgebra`) are defeq, but unifying the idele types costs ~2× the
-- default heartbeats.
set_option maxHeartbeats 400000 in
/-- **Step 3.** Under `RankOneCancel`, a stable isomorphism `I(α) × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺¹` forces
`α = principal b * u` with `u` a unit idele. The global matrix is `γ = opT(psiMat)` (the matrix of
`φ⁻¹`, read in `ℚ[G]ᵐᵒᵖ`), its inverse is `opT(phiMat)`, and `u_v = γ⁻¹ diag(α_v, 1, …, 1)`
(`exists_local_factorization`). -/
theorem exists_principal_mul_of_linearEquiv (h : RankOneCancelGroupRing G)
    (φ : (LatticeModule α × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G]
      (Fin (k + 1) → MonoidAlgebra ℤ G)) :
    ∃ (b : (Bᵐᵒᵖ)ˣ) (u : FiniteIdeles ℚ (intGroupRing G).op),
      u ∈ unitIdeles ℚ (intGroupRing G).op ∧
        α = principal ℚ (intGroupRing G).op span_intGroupRing_op b * u := by
  -- An integer `N ≠ 0` in `I(α)`.
  have hL : Submodule.span ℚ (leftLattice ℚ (intGroupRing G) α : Set B) = ⊤ :=
    (isFullLattice_leftLattice Int.not_isField (groupRing_isOrder ℤ ℚ G) α).span_eq_top
  obtain ⟨N, hN, hNmem⟩ := Submodule.IsLattice.exists_ne_zero_smul_mem ℚ _ hL (1 : B)
  set n₀ : LatticeModule α := LatticeModule.mk _ hNmem
  have hn₀ : LatticeModule.val n₀ = N • (1 : B) := rfl
  let γ : GL (Fin (k + 1)) Bᵐᵒᵖ :=
    ⟨opT (psiMat φ), opT (phiMat φ N n₀),
      by rw [opT_mul, phiMat_mul_psiMat hN hn₀, opT_one],
      by rw [opT_mul, psiMat_mul_phiMat hN hn₀, opT_one]⟩
  have h1 := exists_local_factorization span_intGroupRing_op α γ ?_ ?_ ?_ ?_
  · obtain ⟨b, u, hu, hα⟩ := h α k γ h1
    exact ⟨b, u, hu, hα⟩
  · -- column `0` of `γ⁻¹` maps `I(α)` into `Λ`
    intro a y hy
    change MulOpposite.op (phiMat φ N n₀ 0 a) * y ∈ (intGroupRing G).op
    rw [Subalgebra.mem_op, MulOpposite.unop_mul, MulOpposite.unop_op]
    have hy' : y.unop ∈ leftLattice ℚ (intGroupRing G) α := by
      rw [mem_leftLattice_iff, MulOpposite.op_unop]
      exact hy
    rw [← LatticeModule.val_mk (α := α) y.unop hy', ← toRat_apply_inl hN hn₀]
    exact toRat_mem _
  · -- the other columns of `γ⁻¹` are integral
    intro a j
    change MulOpposite.op (phiMat φ N n₀ j.succ a) ∈ (intGroupRing G).op
    rw [Subalgebra.mem_op, MulOpposite.unop_op]
    simp only [phiMat, Matrix.cons_val_succ]
    exact toRat_mem _
  · -- row `0` of `γ` lies in `I(α)`
    intro b
    change MulOpposite.op (vecOf (φ.symm (Pi.single b 1)) 0) ∈ lattice ℚ (intGroupRing G).op α
    rw [vecOf_zero', ← mem_leftLattice_iff]
    exact LatticeModule.val_mem _
  · -- the other rows of `γ` are integral
    intro j b
    change MulOpposite.op (vecOf (φ.symm (Pi.single b 1)) j.succ) ∈ (intGroupRing G).op
    rw [Subalgebra.mem_op, MulOpposite.unop_op, vecOf_succ]
    exact toRat_mem _

/-- **Rank-one cancellation from `RankOneCancel`.** If `P × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺¹`, then `P ≅ ℤ[G]`.
(`P ≅ I(α)`; then `α = principal b * u`.) -/
theorem free_of_rankOneCancel (h : RankOneCancelGroupRing G) {P : Type*} [AddCommGroup P]
    [Module (MonoidAlgebra ℤ G) P] (k : ℕ)
    (hP : Nonempty ((P × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G]
      (Fin (k + 1) → MonoidAlgebra ℤ G))) :
    Nonempty (P ≃ₗ[MonoidAlgebra ℤ G] MonoidAlgebra ℤ G) := by
  obtain ⟨α, ⟨e⟩⟩ := exists_linearEquiv_latticeModule_of_prod_linearEquiv k hP
  obtain ⟨b, u, hu, hα⟩ := exists_principal_mul_of_linearEquiv h
    (((e.symm.prodCongr (LinearEquiv.refl _ _))).trans hP.some)
  obtain ⟨f⟩ := LatticeModule.nonempty_linearEquiv_self b hu hα
  exact ⟨e.trans f⟩

/-- **Stably free form.** A finitely generated stably free `ℤ[G]`-module of `ℤ`-rank `|G|`
(i.e. of rank one) is free of rank one, given `RankOneCancel`. -/
theorem free_of_rankOneCancel_of_isStablyFree (h : RankOneCancelGroupRing G) (P : Type*)
    [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P] [Module.Finite (MonoidAlgebra ℤ G) P]
    [Module.IsStablyFree (MonoidAlgebra ℤ G) P] (hrank : Module.finrank ℤ P = Nat.card G) :
    Nonempty (P ≃ₗ[MonoidAlgebra ℤ G] MonoidAlgebra ℤ G) := by
  obtain ⟨k, r, hP⟩ := MonoidAlgebra.exists_prod_linearEquiv_of_isStablyFree (G := G) P
  obtain ⟨_, _⟩ := MonoidAlgebra.free_finite_int_of_prod_linearEquiv k r hP
  have hr : r = 1 := by
    have := (hP.some.restrictScalars ℤ).finrank_eq
    rw [Module.finrank_prod, MonoidAlgebra.finrank_int_pi, MonoidAlgebra.finrank_int_pi, hrank,
      add_mul] at this
    have hG : 0 < Nat.card G := Nat.card_pos
    nlinarith
  subst hr
  exact free_of_rankOneCancel h k hP

end GroupRing

/-! ### Sanity check: `ℤ ⊆ ℚ` -/

/-- **Sanity check: `RankOneCancel` holds for the order `ℤ ⊆ ℚ`** (the case `G = 1`, up to
`ℚ[1] ≅ ℚ`). Its hypothesis is not even needed: `ℤ` is a PID, so every idele lattice
`I(α)` (a fractional ideal, `lattice_bot_eq_toFractionalIdeal`) is `gℤ = I(g)` for some
`g ∈ ℚˣ`, and hence `α ∈ ℚˣ · U_f(ℤ)`. In particular `RankOneCancel` is not a false
statement in general. -/
theorem rankOneCancel_bot_rat :
    RankOneCancel (⊥ : Subalgebra ℤ ℚ) (isOrder_bot (R := ℤ) (F := ℚ)).span_eq_top := by
  intro α k γ _
  set hΛ := (isOrder_bot (R := ℤ) (F := ℚ)).span_eq_top
  have hP : (lattice ℚ (⊥ : Subalgebra ℤ ℚ) α).IsPrincipal := by
    rw [lattice_bot_eq_toFractionalIdeal]
    infer_instance
  obtain ⟨g, hg⟩ := hP.principal
  have hg0 : g ≠ 0 := by
    rintro rfl
    have := span_lattice hΛ α
    rw [hg, Submodule.span_singleton_eq_bot.2 rfl, Submodule.bot_coe, Submodule.span_zero_singleton]
      at this
    exact bot_ne_top this
  set b : ℚˣ := Units.mk0 g hg0
  refine ⟨b, (principal ℚ ⊥ hΛ b)⁻¹ * α, ?_, by rw [mul_inv_cancel_left]⟩
  rw [← lattice_eq_lattice_iff hΛ, hg]
  have h1 := lattice_principal_mul hΛ b 1
  rw [mul_one, lattice_one Int.not_isField, Algebra.toSubmodule_bot, Units.smul_def,
    Submodule.smul_one_eq_span] at h1
  rw [h1, Units.val_mk0]

end CDCompact.Jacobinski

end
