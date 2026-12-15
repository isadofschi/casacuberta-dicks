/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Jacobinski.LocMatrix
import CDCompact.Shared.RingTheory.StableRange.Semisimple
import CDCompact.Shared.LinearAlgebra.Matrix.GeneralLinearGroup.Elementary
import CDCompact.Shared.RingTheory.TensorProduct
import TauCeti.RingTheory.DedekindDomain.AdicValuation.TensorFractionField

/-!
# Jacobinski: blockwise injective stability

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

Let `B` be a f.d. `ℚ`-algebra with `e : B ≃ₐ[ℚ] Π i, M_{dᵢ}(Dᵢ)`, and `𝒪_v` the completion of `ℤ`
at `v`. If `β ∈ (𝒪_v ⊗[ℤ] B)ˣ` has `diag(β, 1, …, 1) ∈ E_k(𝒪_v ⊗ B)`, then its block components
`βᵢ` are elementary in `E_{dᵢ}(𝒪_v ⊗ Dᵢ)` when `dᵢ ≥ 2` (Vaserstein's injective stability, stable
range one since `𝒪_v ⊗ Dᵢ` is Artinian), and are `1` when `dᵢ = 1` and `Dᵢ` is commutative
(determinant).

## Main definitions

* `adicIntTensorEquiv v D : 𝒪_v ⊗[ℤ] D ≃+* ℚ_v ⊗[ℚ] D`.
* `blockProj v e i : 𝒪_v ⊗[ℤ] B →+* 𝒪_v ⊗[ℤ] M_{dᵢ}(Dᵢ)`, `a ⊗ b ↦ a ⊗ (e b)ᵢ`.
* `locBlocks v e : 𝒪_v ⊗[ℤ] B ≃+* Π i, M_{dᵢ}(𝒪_v ⊗[ℤ] Dᵢ)`; `locBlocks_apply` relates it to
  `locMatrix v ∘ blockProj v e i`.

## Main results

* `isArtinianRing_adicIntTensor`, `hasStableRangeLE_one_adicIntTensor`.
* `locMatrix_blockProj_mem_elementarySubgroup` (`dᵢ ≥ 2`), `blockProj_eq_one` and
  `locMatrix_blockProj_eq_one` (`dᵢ = 1`, `Dᵢ` commutative), from the abstract block lemmas
  `TauCeti.map_mem_elementarySubgroup_of_diagonal` and `TauCeti.map_eq_one_of_diagonal`
  (`Shared/LinearAlgebra/Matrix/GeneralLinearGroup/Elementary.lean`).
-/

open scoped TensorProduct
open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum

noncomputable section

namespace CDCompact.Jacobinski

section Artinian

variable (v : HeightOneSpectrum ℤ) (D : Type*) [Ring D] [Algebra ℚ D]

/-- `𝒪_v ⊗[ℤ] D ≃ ℚ_v ⊗[ℚ] D` for a `ℚ`-algebra `D`. -/
def adicIntTensorEquiv :
    v.adicCompletionIntegers ℚ ⊗[ℤ] D ≃+* v.adicCompletion ℚ ⊗[ℚ] D :=
  let e1 : v.adicCompletionIntegers ℚ ⊗[ℤ] D ≃ₐ[ℤ] D ⊗[ℤ] v.adicCompletionIntegers ℚ :=
    Algebra.TensorProduct.comm ℤ _ _
  let L := TensorProduct.AlgebraTensorModule.cancelBaseChange ℤ ℚ ℚ D
    (v.adicCompletionIntegers ℚ)
  let g : D ⊗[ℤ] v.adicCompletionIntegers ℚ →ₐ[ℤ] D ⊗[ℚ] (ℚ ⊗[ℤ] v.adicCompletionIntegers ℚ) :=
    Algebra.TensorProduct.algHomOfLinearMapTensorProduct (L.symm.toLinearMap.restrictScalars ℤ)
      (fun a₁ a₂ b₁ b₂ ↦ show (a₁ * a₂) ⊗ₜ[ℚ] ((1 : ℚ) ⊗ₜ[ℤ] (b₁ * b₂)) =
          (a₁ ⊗ₜ[ℚ] ((1 : ℚ) ⊗ₜ[ℤ] b₁)) * (a₂ ⊗ₜ[ℚ] ((1 : ℚ) ⊗ₜ[ℤ] b₂)) by
        simp [Algebra.TensorProduct.tmul_mul_tmul])
      rfl
  let e3 : D ⊗[ℤ] v.adicCompletionIntegers ℚ ≃+* D ⊗[ℚ] (ℚ ⊗[ℤ] v.adicCompletionIntegers ℚ) :=
    { L.symm.toEquiv with
      map_mul' := fun x y ↦ g.map_mul x y
      map_add' := fun x y ↦ L.symm.map_add x y }
  let f : ℚ ⊗[ℤ] v.adicCompletionIntegers ℚ ≃ₐ[ℚ] v.adicCompletion ℚ :=
    ((Algebra.TensorProduct.comm ℤ ℚ (v.adicCompletionIntegers ℚ)).toRingEquiv.trans
      (adicCompletionIntegersTensorEquiv ℚ v).toRingEquiv).toRatAlgEquiv
  let e4 : D ⊗[ℚ] (ℚ ⊗[ℤ] v.adicCompletionIntegers ℚ) ≃ₐ[ℚ] D ⊗[ℚ] v.adicCompletion ℚ :=
    Algebra.TensorProduct.congr AlgEquiv.refl f
  let e5 : D ⊗[ℚ] v.adicCompletion ℚ ≃ₐ[ℚ] v.adicCompletion ℚ ⊗[ℚ] D :=
    Algebra.TensorProduct.comm ℚ _ _
  e1.toRingEquiv.trans (e3.trans (e4.toRingEquiv.trans e5.toRingEquiv))

/-- `𝒪_v ⊗[ℤ] D` is Artinian for a finite-dimensional `ℚ`-algebra `D`. -/
instance isArtinianRing_adicIntTensor [FiniteDimensional ℚ D] :
    IsArtinianRing (v.adicCompletionIntegers ℚ ⊗[ℤ] D) := by
  have : IsArtinianRing (v.adicCompletion ℚ ⊗[ℚ] D) :=
    IsArtinianRing.of_finite (v.adicCompletion ℚ) _
  exact (adicIntTensorEquiv v D).symm.isArtinianRing

theorem hasStableRangeLE_one_adicIntTensor [FiniteDimensional ℚ D] :
    TauCeti.HasStableRangeLE (v.adicCompletionIntegers ℚ ⊗[ℤ] D) 1 :=
  TauCeti.hasStableRangeLE_one_of_isArtinianRing _

end Artinian
section Blocks

open Matrix TauCeti

/-- The unique entry of a `1 × 1` matrix, as a ring map. -/
def entryRingHom {n S : Type*} [Fintype n] [DecidableEq n] [Ring S] (a : n)
    (h : ∀ x : n, x = a) : Matrix n n S →+* S where
  toFun M := M a a
  map_one' := by simp
  map_mul' M N := by
    simp only [Matrix.mul_apply]
    exact Fintype.sum_eq_single a fun j hj ↦ absurd (h j) hj
  map_zero' := by simp
  map_add' M N := by simp

variable (v : HeightOneSpectrum ℤ) {B : Type*} [Ring B] [Algebra ℚ B]
  {ι : Type*} {D : ι → Type*} [∀ i, Ring (D i)] [∀ i, Algebra ℚ (D i)] {d : ι → ℕ}
  (e : B ≃ₐ[ℚ] Π i, Matrix (Fin (d i)) (Fin (d i)) (D i))

/-- The `i`-th block of `𝒪_v ⊗ B`, for a Wedderburn decomposition `e : B ≃ Π M_{dᵢ}(Dᵢ)`:
`𝒪_v ⊗ B → 𝒪_v ⊗ M_{dᵢ}(Dᵢ)`, `a ⊗ b ↦ a ⊗ (e b)ᵢ`. -/
def blockProj (i : ι) :
    v.adicCompletionIntegers ℚ ⊗[ℤ] B →+*
      v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix (Fin (d i)) (Fin (d i)) (D i) :=
  (Algebra.TensorProduct.map (AlgHom.id ℤ (v.adicCompletionIntegers ℚ))
    (((Pi.evalAlgHom ℚ (fun i ↦ Matrix (Fin (d i)) (Fin (d i)) (D i)) i).comp
      e.toAlgHom).restrictScalars ℤ)).toRingHom

@[simp]
theorem blockProj_tmul (i : ι) (a : v.adicCompletionIntegers ℚ) (b : B) :
    blockProj v e i (a ⊗ₜ b) = a ⊗ₜ (e b i) :=
  rfl

/-- `𝒪_v ⊗[ℤ] (Π i, M_{dᵢ}(Dᵢ)) ≃ Π i, M_{dᵢ}(𝒪_v ⊗[ℤ] Dᵢ)`, transported along `e`. -/
def locBlocks [Fintype ι] [DecidableEq ι] :
    v.adicCompletionIntegers ℚ ⊗[ℤ] B ≃+*
      Π i, Matrix (Fin (d i)) (Fin (d i)) (v.adicCompletionIntegers ℚ ⊗[ℤ] D i) :=
  (Algebra.TensorProduct.congr (AlgEquiv.refl (R := ℤ) (A₁ := v.adicCompletionIntegers ℚ))
      (e.restrictScalars ℤ)).toRingEquiv.trans
    ((Algebra.TensorProduct.piRight ℤ ℤ (v.adicCompletionIntegers ℚ)
      (fun i ↦ Matrix (Fin (d i)) (Fin (d i)) (D i))).toRingEquiv.trans
      (RingEquiv.piCongrRight fun _ ↦ locMatrix v))

theorem locBlocks_apply [Fintype ι] [DecidableEq ι]
    (x : v.adicCompletionIntegers ℚ ⊗[ℤ] B) (i : ι) :
    locBlocks v e x i = locMatrix v (blockProj v e i x) := by
  induction x using TensorProduct.inductionOn with
  | tmul a b => simp [locBlocks]
  | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]

/-- **Blocks of size `≥ 2`.** If `diag(β, 1, …, 1) ∈ E_k(𝒪_v ⊗ B)` (`β` at `k₀`), then for
every block with `dᵢ ≥ 2` the block component `βᵢ ∈ (𝒪_v ⊗ M_{dᵢ}(Dᵢ))ˣ`, read as a matrix over
`𝒪_v ⊗ Dᵢ` by `locMatrix`, is elementary. -/
theorem locMatrix_blockProj_mem_elementarySubgroup [∀ i, FiniteDimensional ℚ (D i)]
    {k : Type*} [Fintype k] [DecidableEq k] (k₀ : k)
    (β : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ)
    (hβ : ∃ g ∈ elementarySubgroup k (v.adicCompletionIntegers ℚ ⊗[ℤ] B),
      (g : Matrix k k _) = diagonal (Pi.mulSingle k₀ (β : v.adicCompletionIntegers ℚ ⊗[ℤ] B)))
    (i : ι) (hd : 2 ≤ d i) :
    Units.map (locMatrix v (B := D i) (n := Fin (d i))).toMonoidHom
      (Units.map (blockProj v e i).toMonoidHom β) ∈
      elementarySubgroup (Fin (d i)) (v.adicCompletionIntegers ℚ ⊗[ℤ] D i) := by
  obtain ⟨g, hgE, hg⟩ := hβ
  have := map_mem_elementarySubgroup_of_diagonal
    ((locMatrix v).toRingHom.comp (blockProj v e i))
    (hasStableRangeLE_one_adicIntTensor v (D i)) (by simpa using hd) k₀ β g hg hgE
  exact this

/-- **Commutative blocks of size `1`.** If `diag(β, 1, …, 1) ∈ E_k(𝒪_v ⊗ B)`, then for every
block with `dᵢ = 1` and `Dᵢ` commutative, the block component of `β` is `1`. -/
theorem blockProj_eq_one {k : Type*} [Fintype k] [DecidableEq k] (k₀ : k)
    (β : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ)
    (hβ : ∃ g ∈ elementarySubgroup k (v.adicCompletionIntegers ℚ ⊗[ℤ] B),
      (g : Matrix k k _) = diagonal (Pi.mulSingle k₀ (β : v.adicCompletionIntegers ℚ ⊗[ℤ] B)))
    (i : ι) (hd : d i = 1) (hcomm : ∀ x y : D i, x * y = y * x) :
    Units.map (blockProj v e i).toMonoidHom β = 1 := by
  obtain ⟨g, hgE, hg⟩ := hβ
  let : CommRing (v.adicCompletionIntegers ℚ ⊗[ℤ] D i) :=
    { (inferInstance : Ring (v.adicCompletionIntegers ℚ ⊗[ℤ] D i)) with
      mul_comm := Algebra.TensorProduct.mul_comm_of_mul_comm hcomm }
  have hfin : ∀ x : Fin (d i), x = ⟨0, by omega⟩ := fun x ↦ Fin.ext (by omega)
  let φ : v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix (Fin (d i)) (Fin (d i)) (D i) →+*
      v.adicCompletionIntegers ℚ ⊗[ℤ] D i :=
    (entryRingHom ⟨0, by omega⟩ hfin).comp (locMatrix v).toRingHom
  have h := map_eq_one_of_diagonal (φ.comp (blockProj v e i)) k₀ β g hg hgE
  ext
  have h' := congrArg Units.val h
  simp only [Units.coe_map, Units.val_one] at h' ⊢
  have hφ : Function.Injective φ := by
    intro x y hxy
    apply (locMatrix v).injective
    ext p q
    rw [hfin p, hfin q]
    exact hxy
  apply hφ
  simpa using h'

/-- The `locMatrix` form of `blockProj_eq_one`. -/
theorem locMatrix_blockProj_eq_one {k : Type*} [Fintype k] [DecidableEq k] (k₀ : k)
    (β : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ)
    (hβ : ∃ g ∈ elementarySubgroup k (v.adicCompletionIntegers ℚ ⊗[ℤ] B),
      (g : Matrix k k _) = diagonal (Pi.mulSingle k₀ (β : v.adicCompletionIntegers ℚ ⊗[ℤ] B)))
    (i : ι) (hd : d i = 1) (hcomm : ∀ x y : D i, x * y = y * x) :
    Units.map (locMatrix v (B := D i) (n := Fin (d i))).toMonoidHom
      (Units.map (blockProj v e i).toMonoidHom β) = 1 := by
  rw [blockProj_eq_one v e k₀ β hβ i hd hcomm, map_one]

end Blocks

end CDCompact.Jacobinski
