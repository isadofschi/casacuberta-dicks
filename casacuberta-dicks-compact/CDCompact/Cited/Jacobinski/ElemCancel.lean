/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Elementary
import CDCompact.Shared.RingTheory.StableRange.Matrix
import CDCompact.Shared.RingTheory.TensorProduct
import CDCompact.Cited.Jacobinski.Reduction
import CDCompact.Cited.Jacobinski.ElemCancelDef

/-!
# Jacobinski: the K₁ reduction

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

`CDCompact.Jacobinski.ElemCancel Λ hΛ` is the elementary-cancellation statement: every finite idele `β` whose local
components `diag(β_v, 1, …, 1)` are all elementary is `principal(b) · u` with `u` a unit idele.

`CDCompact.Jacobinski.rankOneCancel_of_elemCancel` reduces `RankOneCancel` to it. Given
`diag(α_v) = γ · u_v`:

* `γ = diag(a) · e` over `B` (stable range one, `B` Artinian);
* `u_v = e_v · diag(u'_v)` over `Λ_v` (stable range one, `Λ_v` module-finite over the local ring
  `𝒪_v`), mapped to `B_v`;
* `diag(a⁻¹ α_v u'_v⁻¹) = e · e_v` is elementary, `u' = (u'_v)_v` is a unit idele, and
  `α = a · β · u'` with `β := a⁻¹ α u'⁻¹`.
-/

open scoped TensorProduct RestrictedProduct
open IsDedekindDomain TauCeti TauCeti.OrderIdeles TauCeti.IntegralOrder Matrix

noncomputable section

namespace CDCompact.Jacobinski

namespace ElemCancel

variable {R : Type*} [Ring R] (n : ℕ)

/-- `x ↦ diag(x, 1, …, 1)` as a group homomorphism `Rˣ → GLₙ₊₁(R)`. -/
def dGL : Rˣ →* GL (Fin (n + 1)) R :=
  Units.map ((diagonalRingHom (Fin (n + 1)) R).toMonoidHom.comp
    (MonoidHom.mulSingle (fun _ : Fin (n + 1) ↦ R) 0))

variable {n}

@[simp]
theorem coe_dGL (x : Rˣ) :
    ((dGL n x : GL (Fin (n + 1)) R) : Matrix (Fin (n + 1)) (Fin (n + 1)) R) =
      diagonal (Pi.mulSingle 0 (x : R)) :=
  rfl

theorem map_dGL {S : Type*} [Ring S] (f : R →+* S) (x : Rˣ) :
    Units.map (f.mapMatrix (m := Fin (n + 1))).toMonoidHom (dGL n x) =
      dGL n (Units.map f.toMonoidHom x) := by
  ext i j
  simp only [Units.coe_map, RingHom.toMonoidHom_eq_coe, MonoidHom.coe_ofClass,
    RingHom.mapMatrix_apply,
    coe_dGL, map_apply, diagonal_apply, Pi.mulSingle_apply]
  split_ifs <;> simp

end ElemCancel

open ElemCancel

namespace ElemCancel

/-! ### The local factorization, for an abstract local coefficient ring

Everything about `Λ_v` is proved over an abstract base `R` and local ring `O` (in place of `ℤ`,
`𝒪_v`): `𝒪_v` carries its own `Algebra ℤ` instance (not `Ring.toIntAlgebra`), and over an
abstract `O` mixing the two makes unification time out. -/

variable {R : Type*} [CommRing R] {B : Type*} [Ring B] [Algebra R B] (O : Type*) [CommRing O]
  [Algebra R O] (Λ : Subalgebra R B)

/-- The inclusion `Λ_O → O ⊗[R] B` as a ring homomorphism. -/
abbrev valO : Λ.baseChange O →+* O ⊗[R] B :=
  (Λ.baseChange O).val.toRingHom

variable {O Λ} {k : ℕ}

/-- A matrix over `O ⊗ B` with all entries in `Λ_O`, as a matrix over `Λ_O`. -/
def liftMat (M : Matrix (Fin (k + 1)) (Fin (k + 1)) (O ⊗[R] B))
    (hM : ∀ i j, M i j ∈ Λ.baseChange O) : Matrix (Fin (k + 1)) (Fin (k + 1)) (Λ.baseChange O) :=
  Matrix.of fun i j ↦ ⟨M i j, hM i j⟩

theorem mapMatrix_liftMat (M : Matrix (Fin (k + 1)) (Fin (k + 1)) (O ⊗[R] B)) (hM) :
    (valO O Λ).mapMatrix (liftMat M hM) = M := by
  ext i j
  rfl

theorem mapMatrix_valO_injective :
    Function.Injective ((valO O Λ).mapMatrix (m := Fin (k + 1))) := fun _ _ h ↦
  Matrix.ext fun i j ↦ Subtype.ext (congrFun (congrFun h i) j)

/-- A matrix over `O ⊗ B` with all entries (and those of its inverse) in `Λ_O`, as an element
of `GL(Λ_O)`. -/
def liftGL (u : GL (Fin (k + 1)) (O ⊗[R] B))
    (h₁ : ∀ i j, (u : Matrix (Fin (k + 1)) (Fin (k + 1)) (O ⊗[R] B)) i j ∈ Λ.baseChange O)
    (h₂ : ∀ i j, (↑(u⁻¹) : Matrix (Fin (k + 1)) (Fin (k + 1)) (O ⊗[R] B)) i j ∈ Λ.baseChange O) :
    GL (Fin (k + 1)) (Λ.baseChange O) where
  val := liftMat _ h₁
  inv := liftMat _ h₂
  val_inv := mapMatrix_valO_injective (by
    rw [map_mul, map_one, mapMatrix_liftMat, mapMatrix_liftMat]; exact u.mul_inv)
  inv_val := mapMatrix_valO_injective (by
    rw [map_mul, map_one, mapMatrix_liftMat, mapMatrix_liftMat]; exact u.inv_mul)

theorem map_liftGL (u : GL (Fin (k + 1)) (O ⊗[R] B)) (h₁ h₂) :
    Units.map ((valO O Λ).mapMatrix (m := Fin (k + 1))).toMonoidHom (liftGL u h₁ h₂) = u := by
  ext i j
  rfl

/-- **Local factorization.** If `O` is local and `Λ` is finite over `R`, every `u ∈ GLₖ₊₁(O ⊗ B)`
with `u, u⁻¹` having entries in `Λ_O` is `e · diag(x, 1, …, 1)` with `e` elementary (over
`Λ_O`, hence over `O ⊗ B`) and `x` a unit of `Λ_O`. -/
theorem exists_local_factor [IsLocalRing O] [Module.Finite R Λ] (u : GL (Fin (k + 1)) (O ⊗[R] B))
    (h₁ : ∀ i j, (u : Matrix (Fin (k + 1)) (Fin (k + 1)) (O ⊗[R] B)) i j ∈ Λ.baseChange O)
    (h₂ : ∀ i j, (↑(u⁻¹) : Matrix (Fin (k + 1)) (Fin (k + 1)) (O ⊗[R] B)) i j ∈ Λ.baseChange O) :
    ∃ x : (O ⊗[R] B)ˣ, x ∈ (Λ.baseChange O).toSubmonoid.units ∧
      ∃ e ∈ elementarySubgroup (Fin (k + 1)) (O ⊗[R] B), u = e * dGL k x := by
  have := Subalgebra.moduleFinite_baseChange O Λ
  have hΛO : HasStableRangeLE (Λ.baseChange O) 1 :=
    hasStableRangeLE_one_of_moduleFinite_isLocalRing O _
  obtain ⟨ev, hev, w, hw⟩ := exists_eq_mul_diagonal_mulSingle hΛO (0 : Fin (k + 1))
    (liftGL u h₁ h₂)
  have hw' : liftGL u h₁ h₂ = ev * dGL k w := Units.ext (by simpa using hw)
  refine ⟨Units.map (valO O Λ).toMonoidHom w, ⟨w.1.2, w⁻¹.1.2⟩,
    Units.map ((valO O Λ).mapMatrix (m := Fin (k + 1))).toMonoidHom ev,
    (valO O Λ).map_elementarySubgroup_le ⟨ev, hev, rfl⟩, ?_⟩
  rw [← map_dGL (valO O Λ) w, ← map_mul, ← hw', map_liftGL]

/-- `b ↦ 1 ⊗ b` maps elementary matrices to elementary matrices. -/
theorem map_includeRight_mem {g : GL (Fin (k + 1)) B}
    (hg : g ∈ elementarySubgroup (Fin (k + 1)) B) :
    Units.map ((Algebra.TensorProduct.includeRight : B →ₐ[R] O ⊗[R] B).toRingHom.mapMatrix
      (m := Fin (k + 1))).toMonoidHom g ∈ elementarySubgroup (Fin (k + 1)) (O ⊗[R] B) :=
  RingHom.map_elementarySubgroup_le _ ⟨g, hg, rfl⟩

end ElemCancel

variable {B : Type*} [Ring B] [Algebra ℚ B] {Λ : Subalgebra ℤ B}

/-- The local step of the K₁ reduction: if `diag(α_v) = γ · e_v · diag(u'_v)` with
`γ = diag(a) · e` and `e, e_v` elementary, then `diag((a⁻¹ α u'⁻¹)_v)` is elementary. -/
theorem exists_elementary_eq_diagonal_local (hΛ : Submodule.span ℚ (Λ : Set B) = ⊤) {k : ℕ}
    (α u' : FiniteIdeles ℚ Λ) (v : HeightOneSpectrum ℤ) (a : Bˣ) {e : GL (Fin (k + 1)) B}
    (he : e ∈ elementarySubgroup (Fin (k + 1)) B) {γ : GL (Fin (k + 1)) B}
    (hγ : γ = dGL k a * e) {ev : GL (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B)}
    (hev : ev ∈ elementarySubgroup (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B))
    (hαv : dGL k (α v) = Units.map ((Algebra.TensorProduct.includeRight :
      B →ₐ[ℤ] v.adicCompletionIntegers ℚ ⊗[ℤ] B).toRingHom.mapMatrix
        (m := Fin (k + 1))).toMonoidHom γ * (ev * dGL k (u' v))) :
    ∃ g ∈ elementarySubgroup (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B),
      (g : Matrix (Fin (k + 1)) (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) =
        Matrix.diagonal (Pi.mulSingle 0 ((principal ℚ Λ hΛ a⁻¹ * α * u'⁻¹) v :
          v.adicCompletionIntegers ℚ ⊗[ℤ] B)) := by
  rw [hγ, map_mul, map_dGL] at hαv
  have hprin : principal ℚ Λ hΛ a⁻¹ v = (Units.map (Algebra.TensorProduct.includeRight :
      B →ₐ[ℤ] v.adicCompletionIntegers ℚ ⊗[ℤ] B).toRingHom.toMonoidHom a)⁻¹ :=
    Units.ext (by rw [coe_principal_apply]; simp)
  have : Units.map ((Algebra.TensorProduct.includeRight :
        B →ₐ[ℤ] v.adicCompletionIntegers ℚ ⊗[ℤ] B).toRingHom.mapMatrix
          (m := Fin (k + 1))).toMonoidHom e * ev =
      dGL k ((principal ℚ Λ hΛ a⁻¹ * α * u'⁻¹) v) := by
    rw [RestrictedProduct.mul_apply, RestrictedProduct.mul_apply, RestrictedProduct.inv_apply,
      hprin, map_mul, map_mul, map_inv, map_inv, hαv]
    simp only [mul_assoc, inv_mul_cancel_left, mul_inv_cancel, mul_one]
  refine ⟨_, mul_mem (map_includeRight_mem (R := ℤ) he) hev, ?_⟩
  rw [this, coe_dGL]

/-- **The K₁ reduction.** For an order `Λ` in a finite-dimensional `ℚ`-algebra `B`,
elementary cancellation implies rank-one cancellation. -/
theorem rankOneCancel_of_elemCancel [FiniteDimensional ℚ B] (hΛo : IsOrder ℚ Λ)
    (hΛ : Submodule.span ℚ (Λ : Set B) = ⊤) (h : ElemCancel Λ hΛ) : RankOneCancel Λ hΛ := by
  intro α k γ hloc
  -- the global factorization `γ = diag(a) · e`
  have : IsArtinianRing B := IsArtinianRing.of_finite ℚ B
  have hB : HasStableRangeLE B 1 := hasStableRangeLE_one_of_isArtinianRing B
  obtain ⟨a, e, he, hγ⟩ := exists_eq_diagonal_mulSingle_mul hB (0 : Fin (k + 1)) γ
  have hγ' : γ = dGL k a * e := Units.ext (by simpa using hγ)
  -- the local factorizations `u_v = e_v · diag(x_v)` over `Λ_v`
  have : Module.Finite ℤ Λ := (isOrder_iff.1 hΛo).1
  have hloc' : ∀ v : HeightOneSpectrum ℤ,
      ∃ x : (v.adicCompletionIntegers ℚ ⊗[ℤ] B)ˣ,
        x ∈ (Λ.baseChange (v.adicCompletionIntegers ℚ)).toSubmonoid.units ∧
        ∃ ev ∈ elementarySubgroup (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B),
          dGL k (α v) = Units.map ((Algebra.TensorProduct.includeRight :
            B →ₐ[ℤ] v.adicCompletionIntegers ℚ ⊗[ℤ] B).toRingHom.mapMatrix
              (m := Fin (k + 1))).toMonoidHom γ * (ev * dGL k x) := by
    intro v
    obtain ⟨u, h₁, h₂, hu⟩ := hloc v
    obtain ⟨x, hx, ev, hev, rfl⟩ := exists_local_factor u h₁ h₂
    exact ⟨x, hx, ev, hev, Units.ext hu⟩
  choose x hx ev hev hαv using hloc'
  -- the unit idele `u' = (x_v)_v`
  let u' : FiniteIdeles ℚ Λ := .mk x (.of_forall hx)
  have hu' : u' ∈ unitIdeles ℚ Λ := hx
  -- `β := a⁻¹ α u'⁻¹` is locally elementary
  obtain ⟨c, w₀, hw₀, hβ⟩ := h (principal ℚ Λ hΛ a⁻¹ * α * u'⁻¹) k fun v ↦
    exists_elementary_eq_diagonal_local hΛ α u' v a he hγ' (hev v) (hαv v)
  -- reassemble `α = principal(a c) · (w₀ u')`
  refine ⟨a * c, w₀ * u', mul_mem hw₀ hu', ?_⟩
  have hα : α = principal ℚ Λ hΛ a * (principal ℚ Λ hΛ a⁻¹ * α * u'⁻¹) * u' := by
    rw [map_inv]; group
  rw [hα, hβ, map_mul]
  group

end CDCompact.Jacobinski
