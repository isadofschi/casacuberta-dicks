/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.RingTheory.ReducedNorm.Charpoly
import TauCeti.Algebra.CentralSimple.FiniteGalois
import TauCeti.Algebra.CentralSimple.BaseChange
import TauCeti.Algebra.CentralSimple.Splitting
import TauCeti.Algebra.CentralSimple.TensorProduct
import Mathlib.Algebra.Central.Matrix
import Mathlib.LinearAlgebra.Charpoly.BaseChange
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

/-!
# The reduced characteristic polynomial and the reduced norm

Let `A` be a finite-dimensional central simple algebra over a field `K`, of degree `d`
(`dim_K A = d ^ 2`, `TauCeti.Algebra.deg`).

## Design

We use the **characteristic-polynomial definition**. Writing `χ_A(a) ∈ K[X]` for the
characteristic polynomial of left multiplication by `a` on `A` (`Algebra.lmulCharpoly`), the
*reduced characteristic polynomial* of `a` is the unique monic `f ∈ K[X]` with
`f ^ d = χ_A(a)` (`Algebra.IsReducedCharpoly`, `Algebra.reducedCharpoly`), and
`nr(a) = (-1) ^ d * f(0)` (`Algebra.reducedNorm`).

* *Uniqueness* is elementary (`Polynomial.eq_of_monic_of_pow_eq`: monic `d`-th roots in `K[X]` are
  unique), and it is the only thing needed for every **compatibility** statement: base change
  `K → L` (`Algebra.reducedNorm_baseChange`), algebra isomorphisms (`Algebra.reducedNorm_algEquiv`),
  `nr = det` on `M_n(K)` (`Algebra.reducedNorm_matrix`), `nr(diag(a₁,…,a_r)) = ∏ nr(aᵢ)` and
  unipotent elements (file `MatrixAlgebra`). Each one is: "the candidate polynomial is monic, and
  its `d`-th power is the left-regular characteristic polynomial", with no choice of splitting
  field and no Skolem–Noether.
* *Existence* is proved once (`Algebra.exists_isReducedCharpoly`) over a finite Galois splitting
  field (TauCeti `exists_finiteGalois_splittingField`): there `χ(a) = charpoly(e(1 ⊗ a)) ^ d`, and
  the root descends to `K` by uniqueness + Galois invariance.
* *Multiplicativity* uses one splitting `e : L ⊗ A ≃ M_d(L)` (any field `L`, e.g. an algebraic
  closure): `nr(a)` maps to `det(e(1 ⊗ a))` (`Algebra.algebraMap_reducedNorm`).

The alternative definition `nr := det ∘ (L ⊗ A ≃ M_d(L))` makes base change to a non-split field
`K_v` awkward (`K_v ⊗_K L` is not a field), and needs Skolem–Noether + Galois descent at every
use; with the characteristic-polynomial definition those are confined to the one existence proof.
For non-central-simple `A` the definitions still make sense (junk value `X ^ deg` when no root
exists); every theorem about `reducedNorm` assumes central simplicity.
-/

open Polynomial TensorProduct

namespace Algebra

section General

variable (K : Type*) [Field K] (A : Type*) [Ring A] [Algebra K A] [FiniteDimensional K A]

/-- The characteristic polynomial of left multiplication by `a` on `A` (left-regular
representation). -/
noncomputable def lmulCharpoly (a : A) : K[X] := (LinearMap.mulLeft K a).charpoly

/-- `f` is *a reduced characteristic polynomial* of `a`: it is monic and its `deg K A`-th power is
the left-regular characteristic polynomial of `a`. Unique when `deg K A ≠ 0`
(`Algebra.IsReducedCharpoly.unique`). -/
def IsReducedCharpoly (a : A) (f : K[X]) : Prop :=
  f.Monic ∧ f ^ TauCeti.Algebra.deg K A = lmulCharpoly K A a

open Classical in
/-- The reduced characteristic polynomial of `a` (junk value `X ^ deg` if none exists; for central
simple algebras it always exists, `Algebra.exists_isReducedCharpoly`). -/
noncomputable def reducedCharpoly (a : A) : K[X] :=
  if h : ∃ f, IsReducedCharpoly K A a f then h.choose else X ^ TauCeti.Algebra.deg K A

variable {K A}

theorem lmulCharpoly_monic (a : A) : (lmulCharpoly K A a).Monic :=
  LinearMap.charpoly_monic _

theorem IsReducedCharpoly.unique (hd : TauCeti.Algebra.deg K A ≠ 0) {a : A} {f g : K[X]}
    (hf : IsReducedCharpoly K A a f) (hg : IsReducedCharpoly K A a g) : f = g :=
  Polynomial.eq_of_monic_of_pow_eq hf.1 hg.1 hd (hf.2.trans hg.2.symm)

theorem isReducedCharpoly_reducedCharpoly_of_exists {a : A}
    (h : ∃ f, IsReducedCharpoly K A a f) : IsReducedCharpoly K A a (reducedCharpoly K A a) := by
  rw [reducedCharpoly, dite_eq_left h]
  exact h.choose_spec

theorem IsReducedCharpoly.reducedCharpoly_eq (hd : TauCeti.Algebra.deg K A ≠ 0) {a : A}
    {f : K[X]} (hf : IsReducedCharpoly K A a f) : reducedCharpoly K A a = f :=
  (isReducedCharpoly_reducedCharpoly_of_exists ⟨f, hf⟩).unique hd hf

/-! ### Transport of the left-regular characteristic polynomial -/

theorem lmulCharpoly_algEquiv {B : Type*} [Ring B] [Algebra K B] [FiniteDimensional K B]
    (e : A ≃ₐ[K] B) (a : A) : lmulCharpoly K B (e a) = lmulCharpoly K A a := by
  rw [lmulCharpoly, lmulCharpoly, ← LinearEquiv.charpoly_conj e.toLinearEquiv]
  congr 1
  refine LinearMap.ext fun x => ?_
  simp [LinearEquiv.conj_apply]

theorem isReducedCharpoly_algEquiv {B : Type*} [Ring B] [Algebra K B] [FiniteDimensional K B]
    (e : A ≃ₐ[K] B) {a : A} {f : K[X]} :
    IsReducedCharpoly K B (e a) f ↔ IsReducedCharpoly K A a f := by
  rw [IsReducedCharpoly, IsReducedCharpoly, lmulCharpoly_algEquiv,
    TauCeti.Algebra.deg_eq_of_algEquiv e]

theorem lmulCharpoly_baseChange (L : Type*) [Field L] [Algebra K L] (a : A) :
    lmulCharpoly L (L ⊗[K] A) (1 ⊗ₜ a) = (lmulCharpoly K A a).map (algebraMap K L) := by
  rw [lmulCharpoly, lmulCharpoly, ← LinearMap.charpoly_baseChange]
  congr 1
  refine LinearMap.ext fun x => ?_
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul l y => simp [LinearMap.baseChange_tmul]
  | add x y hx hy => rw [map_add, map_add, hx, hy]

theorem IsReducedCharpoly.baseChange (L : Type*) [Field L] [Algebra K L] {a : A} {f : K[X]}
    (hf : IsReducedCharpoly K A a f) :
    IsReducedCharpoly L (L ⊗[K] A) (1 ⊗ₜ a) (f.map (algebraMap K L)) := by
  refine ⟨hf.1.map _, ?_⟩
  rw [TauCeti.Algebra.deg_baseChange, ← Polynomial.map_pow, hf.2, lmulCharpoly_baseChange]

end General

/-! ### Matrix algebras over the base field -/

section MatrixField

variable {K : Type*} [Field K]

/-- Left multiplication by `M` on `M_n(K)` is `n` copies of `M` (acting on the columns). -/
theorem lmulCharpoly_matrix {n : ℕ} (M : Matrix (Fin n) (Fin n) K) :
    lmulCharpoly K (Matrix (Fin n) (Fin n) K) M = M.charpoly ^ n := by
  let e : Matrix (Fin n) (Fin n) K ≃ₗ[K] (Fin n → Fin n → K) :=
    { toFun := fun X j i => X i j
      invFun := fun Y => Matrix.of fun i j => Y j i
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have h : e.conj (LinearMap.mulLeft K M) =
      LinearMap.pi (fun j => M.mulVecLin.comp (LinearMap.proj j)) := by
    refine LinearMap.ext fun Y => funext fun j => funext fun i => ?_
    change (M * Matrix.of fun i j => Y j i) i j = _
    simp [Matrix.mul_apply, Matrix.mulVec, dotProduct]
  rw [lmulCharpoly, ← LinearEquiv.charpoly_conj e, h, LinearMap.charpoly_pi]
  simp

theorem isReducedCharpoly_matrix {n : ℕ} (M : Matrix (Fin n) (Fin n) K) :
    IsReducedCharpoly K (Matrix (Fin n) (Fin n) K) M M.charpoly := by
  refine ⟨M.charpoly_monic, ?_⟩
  rw [TauCeti.Algebra.deg_matrix, TauCeti.Algebra.deg_self, mul_one, lmulCharpoly_matrix]

end MatrixField

/-! ### Central simple algebras -/

section CentralSimple

variable (K : Type*) [Field K] (A : Type*) [Ring A] [Algebra K A] [FiniteDimensional K A]
  [Algebra.IsCentral K A] [IsSimpleRing A]

omit [FiniteDimensional K A] [Algebra.IsCentral K A] [IsSimpleRing A] in
/-- The degree of a central simple algebra (with `L` arbitrary) is the size of any splitting. -/
theorem deg_eq_of_splitting {L : Type*} [Field L] [Algebra K L] {n : ℕ}
    (e : L ⊗[K] A ≃ₐ[L] Matrix (Fin n) (Fin n) L) : TauCeti.Algebra.deg K A = n := by
  have h := TauCeti.Algebra.deg_eq_of_algEquiv e
  rwa [TauCeti.Algebra.deg_baseChange, TauCeti.Algebra.deg_matrix, TauCeti.Algebra.deg_self,
    mul_one] at h

/-- **Existence of the reduced characteristic polynomial** for a finite-dimensional central
simple algebra: over a finite Galois splitting field `L`, `χ(a) = charpoly(e(1 ⊗ a)) ^ d`, and
this monic root descends to `K` by Galois invariance. -/
theorem exists_isReducedCharpoly (a : A) : ∃ f, IsReducedCharpoly K A a f := by
  obtain ⟨L, hfin, hgal, hsplit⟩ := TauCeti.Algebra.exists_finiteGalois_splittingField K A
  obtain ⟨e⟩ := (TauCeti.Algebra.isSplittingField_iff_deg K A L).1 hsplit
  have hd : TauCeti.Algebra.deg K A ≠ 0 := TauCeti.Algebra.deg_ne_zero K A
  have key : (e (1 ⊗ₜ a)).charpoly ^ TauCeti.Algebra.deg K A =
      (lmulCharpoly K A a).map (algebraMap K L) := by
    rw [← lmulCharpoly_baseChange, ← lmulCharpoly_algEquiv e, lmulCharpoly_matrix]
  obtain ⟨f₀, hm, hmap⟩ := Polynomial.exists_monic_map_eq_of_pow_eq hd (Matrix.charpoly_monic _) key
  refine ⟨f₀, hm, Polynomial.map_injective (algebraMap K L) (algebraMap K L).injective ?_⟩
  rw [Polynomial.map_pow, hmap, key]

theorem isReducedCharpoly_reducedCharpoly (a : A) :
    IsReducedCharpoly K A a (reducedCharpoly K A a) :=
  isReducedCharpoly_reducedCharpoly_of_exists (exists_isReducedCharpoly K A a)

variable {K A} in
theorem reducedCharpoly_eq_iff {a : A} {f : K[X]} :
    reducedCharpoly K A a = f ↔ IsReducedCharpoly K A a f :=
  ⟨fun h => h ▸ isReducedCharpoly_reducedCharpoly K A a,
    fun h => h.reducedCharpoly_eq (TauCeti.Algebra.deg_ne_zero K A)⟩

/-- **The reduced characteristic polynomial through any splitting**: if
`e : L ⊗[K] A ≃ₐ[L] M_n(L)`, then `redCharpoly(a)` maps to the characteristic polynomial of
`e (1 ⊗ a)`. -/
theorem map_reducedCharpoly {L : Type*} [Field L] [Algebra K L] {n : ℕ}
    (e : L ⊗[K] A ≃ₐ[L] Matrix (Fin n) (Fin n) L) (a : A) :
    (reducedCharpoly K A a).map (algebraMap K L) = (e (1 ⊗ₜ a)).charpoly := by
  have hn := deg_eq_of_splitting K A e
  have h := ((isReducedCharpoly_reducedCharpoly K A a).baseChange L)
  rw [← isReducedCharpoly_algEquiv e] at h
  refine h.unique ?_ (isReducedCharpoly_matrix _)
  rw [TauCeti.Algebra.deg_matrix, TauCeti.Algebra.deg_self, mul_one, ← hn]
  exact TauCeti.Algebra.deg_ne_zero K A

/-- The reduced norm, as a plain function (see `Algebra.reducedNorm` for the monoid hom). -/
noncomputable def reducedNormAux (a : A) : K :=
  (-1) ^ TauCeti.Algebra.deg K A * (reducedCharpoly K A a).coeff 0

theorem algebraMap_reducedNormAux {L : Type*} [Field L] [Algebra K L] {n : ℕ}
    (e : L ⊗[K] A ≃ₐ[L] Matrix (Fin n) (Fin n) L) (a : A) :
    algebraMap K L (reducedNormAux K A a) = (e (1 ⊗ₜ a)).det := by
  rw [reducedNormAux, map_mul, map_pow, map_neg, map_one, ← Polynomial.coeff_map,
    map_reducedCharpoly K A e, Matrix.det_eq_sign_charpoly_coeff, Fintype.card_fin,
    deg_eq_of_splitting K A e]

/-- A fixed splitting over an algebraic closure, used to prove multiplicativity. -/
noncomputable def splittingAlgClosure :
    AlgebraicClosure K ⊗[K] A ≃ₐ[AlgebraicClosure K]
      Matrix (Fin (TauCeti.Algebra.deg K A)) (Fin (TauCeti.Algebra.deg K A))
        (AlgebraicClosure K) :=
  ((TauCeti.Algebra.isSplittingField_iff_deg K A _).1
    (TauCeti.Algebra.isSplittingField_of_isSepClosed K A (AlgebraicClosure K))).some

/-- **The reduced norm** `nr : A →* K` of a finite-dimensional central simple algebra. -/
noncomputable def reducedNorm : A →* K where
  toFun := reducedNormAux K A
  map_one' := by
    apply (algebraMap K (AlgebraicClosure K)).injective
    rw [algebraMap_reducedNormAux K A (splittingAlgClosure K A),
      ← Algebra.TensorProduct.one_def, map_one, Matrix.det_one, map_one]
  map_mul' a b := by
    apply (algebraMap K (AlgebraicClosure K)).injective
    rw [map_mul, algebraMap_reducedNormAux K A (splittingAlgClosure K A),
      algebraMap_reducedNormAux K A (splittingAlgClosure K A),
      algebraMap_reducedNormAux K A (splittingAlgClosure K A), ← Matrix.det_mul, ← map_mul,
      Algebra.TensorProduct.tmul_mul_tmul, one_mul]

variable {K A}

theorem reducedNorm_apply (a : A) :
    reducedNorm K A a = (-1) ^ TauCeti.Algebra.deg K A * (reducedCharpoly K A a).coeff 0 := rfl

/-- The reduced norm read off any reduced characteristic polynomial. -/
theorem IsReducedCharpoly.reducedNorm_eq {a : A} {f : K[X]} (hf : IsReducedCharpoly K A a f) :
    reducedNorm K A a = (-1) ^ TauCeti.Algebra.deg K A * f.coeff 0 := by
  rw [reducedNorm_apply, reducedCharpoly_eq_iff.2 hf]

/-- **`nr = det` through any splitting** `e : L ⊗[K] A ≃ₐ[L] M_n(L)` (any field extension `L`). -/
theorem algebraMap_reducedNorm {L : Type*} [Field L] [Algebra K L] {n : ℕ}
    (e : L ⊗[K] A ≃ₐ[L] Matrix (Fin n) (Fin n) L) (a : A) :
    algebraMap K L (reducedNorm K A a) = (e (1 ⊗ₜ a)).det :=
  algebraMap_reducedNormAux K A e a

/-- `nr(a) ^ d = det(left multiplication by a)` (the non-reduced norm). -/
theorem reducedNorm_pow_deg (a : A) :
    reducedNorm K A a ^ TauCeti.Algebra.deg K A = LinearMap.det (LinearMap.mulLeft K a) := by
  have h := isReducedCharpoly_reducedCharpoly K A a
  rw [LinearMap.det_eq_sign_charpoly_coeff, ← TauCeti.Algebra.deg_sq K A, reducedNorm_apply,
    ← lmulCharpoly, ← h.2, Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_zero_eq_eval_zero,
    Polynomial.eval_pow, mul_pow, ← pow_mul, sq]

/-- Scalars: `nr(c) = c ^ d`. -/
theorem reducedNorm_algebraMap (c : K) :
    reducedNorm K A (algebraMap K A c) = c ^ TauCeti.Algebra.deg K A := by
  apply (algebraMap K (AlgebraicClosure K)).injective
  rw [algebraMap_reducedNorm (splittingAlgClosure K A), map_pow]
  have : (1 : AlgebraicClosure K) ⊗ₜ[K] algebraMap K A c =
      algebraMap (AlgebraicClosure K) (AlgebraicClosure K ⊗[K] A)
        (algebraMap K (AlgebraicClosure K) c) := by
    rw [← IsScalarTower.algebraMap_apply, Algebra.TensorProduct.algebraMap_apply']
  rw [this, AlgEquiv.commutes, Matrix.algebraMap_eq_diagonal, Matrix.det_diagonal]
  simp

/-- **Units are detected by the reduced norm.** -/
theorem isUnit_iff_reducedNorm_ne_zero {a : A} : IsUnit a ↔ reducedNorm K A a ≠ 0 := by
  constructor
  · intro h
    exact (h.map (reducedNorm K A)).ne_zero
  · intro h
    have hdet : LinearMap.det (LinearMap.mulLeft K a) ≠ 0 := by
      rw [← reducedNorm_pow_deg]; exact pow_ne_zero _ h
    have hu : IsUnit (LinearMap.mulLeft K a) :=
      (LinearMap.isUnit_iff_isUnit_det _).2 (isUnit_iff_ne_zero.2 hdet)
    obtain ⟨b, hb⟩ := (Module.End.isUnit_iff _).1 hu |>.2 1
    have : IsArtinianRing A := IsArtinianRing.of_finite K A
    exact IsUnit.of_mul_eq_one b hb

theorem isUnit_reducedNorm_iff {a : A} : IsUnit (reducedNorm K A a) ↔ IsUnit a :=
  isUnit_iff_ne_zero.trans isUnit_iff_reducedNorm_ne_zero.symm

/-- Invariance under `K`-algebra isomorphisms. -/
theorem reducedNorm_algEquiv {B : Type*} [Ring B] [Algebra K B] [FiniteDimensional K B]
    [Algebra.IsCentral K B] [IsSimpleRing B] (e : A ≃ₐ[K] B) (a : A) :
    reducedNorm K B (e a) = reducedNorm K A a := by
  have h := (isReducedCharpoly_algEquiv e).2 (isReducedCharpoly_reducedCharpoly K A a)
  rw [h.reducedNorm_eq, reducedNorm_apply, TauCeti.Algebra.deg_eq_of_algEquiv e]

/-- **Base change**: for any field extension `L / K`, `nr_{L ⊗ A}(1 ⊗ a) = nr_A(a)`. This covers
completions `K → K_v` and finite extensions. -/
theorem reducedNorm_baseChange (L : Type*) [Field L] [Algebra K L] (a : A) :
    reducedNorm L (L ⊗[K] A) (1 ⊗ₜ a) = algebraMap K L (reducedNorm K A a) := by
  rw [((isReducedCharpoly_reducedCharpoly K A a).baseChange L).reducedNorm_eq,
    TauCeti.Algebra.deg_baseChange, reducedNorm_apply, Polynomial.coeff_map, map_mul, map_pow,
    map_neg, map_one]

theorem reducedCharpoly_baseChange (L : Type*) [Field L] [Algebra K L] (a : A) :
    reducedCharpoly L (L ⊗[K] A) (1 ⊗ₜ a) = (reducedCharpoly K A a).map (algebraMap K L) :=
  reducedCharpoly_eq_iff.2 ((isReducedCharpoly_reducedCharpoly K A a).baseChange L)

/-- The reduced norm on units. -/
noncomputable def reducedNormUnits : Aˣ →* Kˣ := Units.map (reducedNorm K A)

/-- `SL₁(A) = ker(nr : Aˣ → Kˣ)`. -/
noncomputable def SL1 : Subgroup Aˣ := (reducedNormUnits (K := K) (A := A)).ker

theorem mem_SL1 {u : Aˣ} : u ∈ SL1 (K := K) (A := A) ↔ reducedNorm K A (u : A) = 1 := by
  simp [SL1, reducedNormUnits, MonoidHom.mem_ker, Units.ext_iff]

end CentralSimple

/-! ### `nr = det` on `M_n(K)` -/

section MatrixDet

variable {K : Type*} [Field K]

/-- **`nr = det` on `M_n(K)`.** -/
theorem reducedNorm_matrix {n : ℕ} [NeZero n] (M : Matrix (Fin n) (Fin n) K) :
    reducedNorm K (Matrix (Fin n) (Fin n) K) M = M.det := by
  rw [(isReducedCharpoly_matrix M).reducedNorm_eq, TauCeti.Algebra.deg_matrix K K n,
    TauCeti.Algebra.deg_self, mul_one, Matrix.det_eq_sign_charpoly_coeff, Fintype.card_fin]

/-- For a split algebra `e : A ≃ₐ[K] M_n(K)`, `nr = det ∘ e`. -/
theorem reducedNorm_eq_det {A : Type*} [Ring A] [Algebra K A] [FiniteDimensional K A]
    [Algebra.IsCentral K A] [IsSimpleRing A] {n : ℕ} (e : A ≃ₐ[K] Matrix (Fin n) (Fin n) K)
    (a : A) : reducedNorm K A a = (e a).det := by
  have : NeZero n := ⟨fun hn => by
    subst hn
    exact one_ne_zero (e.injective (Subsingleton.elim (e 1) (e 0)))⟩
  rw [← reducedNorm_algEquiv e, reducedNorm_matrix]

end MatrixDet

end Algebra
