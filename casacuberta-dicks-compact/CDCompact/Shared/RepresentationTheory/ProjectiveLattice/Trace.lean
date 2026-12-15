/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.Module.Projective
import Mathlib.LinearAlgebra.Trace
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.RepresentationTheory.Basic
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.RingTheory.Flat.TorsionFree
import Mathlib.RingTheory.LocalRing.Module
import TauCeti.Algebra.MonoidAlgebra.ProjectiveTrace
import TauCeti.RepresentationTheory.OfModule

/-!
# Characters of projective `ℤ[G]`-lattices

Let `G` be a finite group and `P` a finitely generated projective `ℤ[G]`-module. Every element
`g ≠ 1` of `G` acts on `P` with trace zero (Swan, *Induced representations and projective modules*,
Lemma 8.1 / Theorem 8.1).

The proof reduces to TauCeti's local statement `TauCeti.trace_ofModule'_eq_zero_of_dvd_orderOf`
over `ℤ_p`, for a prime `p` dividing the order of `g`. Write `P` as the image of an idempotent
`ℤ[G]`-endomorphism `e` of `ℤ[G]ⁿ`. The trace of `g` on `P` is the trace of `g ∘ e` on `ℤ[G]ⁿ`.
The same matrix defines an idempotent `e'` of `ℤ_p[G]ⁿ` whose image `X` is a finitely generated
projective `ℤ_p[G]`-module, and the trace of `g` on `X` is the image in `ℤ_p` of the trace of `g`
on `P` (the two endomorphisms have the same matrix in the standard bases). The former vanishes and
`ℤ → ℤ_p` is injective.

## Main results

* `Representation.trace_ofModule'_eq_trace_comp_of_retract`: the trace of `g` on a retract `M` of
  `N` is the trace of `g` composed with the idempotent on `N`.
* `Representation.trace_ofModule'_int_eq_zero_of_ne_one`: `g ≠ 1` acts on a finitely generated
  projective `ℤ[G]`-module with trace zero.
-/

open scoped MonoidAlgebra

namespace Representation

section Retract

variable {k G : Type*} [CommRing k] [Monoid G]
  {M N : Type*} [AddCommGroup M] [Module k M] [Module k[G] M] [IsScalarTower k k[G] M]
  [AddCommGroup N] [Module k N] [Module k[G] N] [IsScalarTower k k[G] N]
  [Module.Free k M] [Module.Finite k M] [Module.Free k N] [Module.Finite k N]

/-- **Traces on a retract.** If `M` is a `k[G]`-linear retract of `N`, via `s : M → N` and
`π : N → M` with `π ∘ s = id`, then `g` acts on `M` with the trace of `g ∘ (s ∘ π)` on `N`. -/
theorem trace_ofModule'_eq_trace_comp_of_retract (s : M →ₗ[k[G]] N) (π : N →ₗ[k[G]] M)
    (h : ∀ x, π (s x) = x) (g : G) :
    LinearMap.trace k M (ofModule' (k := k) M g) =
      LinearMap.trace k N (ofModule' (k := k) N g ∘ₗ (s ∘ₗ π).restrictScalars k) := by
  have hcomm : ofModule' (k := k) N g ∘ₗ s.restrictScalars k =
      s.restrictScalars k ∘ₗ ofModule' (k := k) M g := by
    ext x
    simp [TauCeti.Representation.ofModule'_apply]
  have hπs : π.restrictScalars k ∘ₗ s.restrictScalars k = LinearMap.id :=
    LinearMap.ext fun x ↦ h x
  rw [LinearMap.restrictScalars_comp, ← LinearMap.comp_assoc, hcomm,
    ← LinearMap.trace_comp_comm', ← LinearMap.comp_assoc, hπs, LinearMap.id_comp]

end Retract

section Matrix

variable {G : Type*} [Monoid G] {A : Type*} [CommRing A] {n : ℕ}

/-- Coefficientwise extension of scalars `ℤ[G]ⁿ → A[G]ⁿ`. -/
private noncomputable def mapR (A : Type*) [CommRing A] (x : Fin n → MonoidAlgebra ℤ G) :
    Fin n → MonoidAlgebra A G :=
  fun i ↦ MonoidAlgebra.mapRingHom G (Int.castRingHom A) (x i)

private theorem mapR_smul (r : MonoidAlgebra ℤ G) (x : Fin n → MonoidAlgebra ℤ G) :
    mapR A (r • x) = MonoidAlgebra.mapRingHom G (Int.castRingHom A) r • mapR A x := by
  funext i
  simp [mapR, map_mul]

private theorem mapR_sum {ι : Type*} (s : Finset ι) (x : ι → Fin n → MonoidAlgebra ℤ G) :
    mapR A (∑ i ∈ s, x i) = ∑ i ∈ s, mapR A (x i) := by
  funext j
  simp [mapR, Finset.sum_apply, map_sum]

private theorem mapR_single (i : Fin n) (y : MonoidAlgebra ℤ G) :
    mapR A (Pi.single i y) = Pi.single i (MonoidAlgebra.mapRingHom G (Int.castRingHom A) y) := by
  funext j
  by_cases h : j = i
  · subst h; simp [mapR]
  · simp [mapR, h]

/-- Endomorphisms of `ℤ[G]ⁿ` and `A[G]ⁿ` that correspond under `mapR` have corresponding traces. -/
private theorem trace_eq_algebraMap_trace [Fintype G] [DecidableEq G]
    (f : (Fin n → MonoidAlgebra ℤ G) →ₗ[ℤ] (Fin n → MonoidAlgebra ℤ G))
    (fA : (Fin n → MonoidAlgebra A G) →ₗ[A] (Fin n → MonoidAlgebra A G))
    (hf : ∀ x, fA (mapR A x) = mapR A (f x)) :
    LinearMap.trace A _ fA = algebraMap ℤ A (LinearMap.trace ℤ _ f) := by
  let b := Pi.basis fun _ : Fin n ↦ MonoidAlgebra.basis G ℤ
  let bA := Pi.basis fun _ : Fin n ↦ MonoidAlgebra.basis G A
  rw [LinearMap.trace_eq_matrix_trace A bA, LinearMap.trace_eq_matrix_trace ℤ b, Matrix.trace,
    Matrix.trace, map_sum]
  refine Finset.sum_congr rfl fun ⟨i, h⟩ _ ↦ ?_
  have hb : bA ⟨i, h⟩ = mapR A (b ⟨i, h⟩) := by
    simp [b, bA, mapR_single]
  simp only [Matrix.diag_apply, LinearMap.toMatrix_apply, hb, hf]
  simp [b, bA, mapR]

end Matrix

section Main

variable {G : Type*} [Group G] [Finite G]
  {P : Type*} [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]
  [Module.Finite (MonoidAlgebra ℤ G) P] [Module.Projective (MonoidAlgebra ℤ G) P]

/-- A finitely generated projective `ℤ[G]`-module is a free `ℤ`-module of finite rank. -/
theorem free_int_of_projective (G P : Type*) [Group G] [Finite G] [AddCommGroup P]
    [Module (MonoidAlgebra ℤ G) P] [Module.Finite (MonoidAlgebra ℤ G) P]
    [Module.Projective (MonoidAlgebra ℤ G) P] : Module.Free ℤ P ∧ Module.Finite ℤ P := by
  have : Module.Finite ℤ P := .trans (MonoidAlgebra ℤ G) P
  have : Module.Projective ℤ P := .trans ℤ (MonoidAlgebra ℤ G) P
  exact ⟨inferInstance, inferInstance⟩

/-- **Characters of projective `ℤ[G]`-lattices vanish off the identity.** For a finite group `G`,
every `g ≠ 1` acts with trace zero on a finitely generated projective `ℤ[G]`-module. -/
theorem trace_ofModule'_int_eq_zero_of_ne_one {g : G} (hg : g ≠ 1) :
    LinearMap.trace ℤ P (ofModule' (k := ℤ) (G := G) P g) = 0 := by
  classical
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨_, _⟩ := free_int_of_projective G P
  -- A prime `p` dividing the order of `g`.
  have hord : orderOf g ≠ 1 := fun h ↦ hg (orderOf_eq_one_iff.mp h)
  set p := (orderOf g).minFac
  have : Fact p.Prime := ⟨Nat.minFac_prime hord⟩
  have hpg : p ∣ orderOf g := Nat.minFac_dvd _
  -- `P` is a retract of `ℤ[G]ⁿ`.
  obtain ⟨n, π, hπ⟩ := Module.Finite.exists_fin' (MonoidAlgebra ℤ G) P
  obtain ⟨s, hs⟩ := Module.projective_lifting_property π LinearMap.id hπ
  have hπs : ∀ x, π (s x) = x := fun x ↦ LinearMap.congr_fun hs x
  let e := s ∘ₗ π
  have he : ∀ x, e (e x) = e x := fun x ↦ by simp [e, hπs]
  rw [trace_ofModule'_eq_trace_comp_of_retract s π hπs g]
  -- The same matrix over `ℤ_p`.
  let A := ℤ_[p]
  let φ := MonoidAlgebra.mapRingHom G (Int.castRingHom A)
  let E : Fin n → Fin n → MonoidAlgebra ℤ G := fun i ↦ e (Pi.single i 1)
  let eA : (Fin n → MonoidAlgebra A G) →ₗ[MonoidAlgebra A G] (Fin n → MonoidAlgebra A G) :=
    ∑ i, LinearMap.toSpanSingleton _ _ (mapR A (E i)) ∘ₗ LinearMap.proj i
  have heA_apply : ∀ x, eA x = ∑ i, x i • mapR A (E i) := fun x ↦ by
    simp [eA, LinearMap.sum_apply]
  have he_apply : ∀ x, e x = ∑ i, x i • E i := fun x ↦ by
    conv_lhs => rw [show x = ∑ i, x i • Pi.single i (1 : MonoidAlgebra ℤ G) by
      ext j; simp [Finset.sum_apply, Pi.single_apply]]
    simp [map_sum, E]
  have heA : ∀ x, eA (mapR A x) = mapR A (e x) := fun x ↦ by
    rw [heA_apply, he_apply, mapR_sum]
    simp [mapR_smul, mapR]
  have heA_idem : ∀ x, eA (eA x) = eA x := by
    have h : eA ∘ₗ eA = eA := by
      refine LinearMap.pi_ext' fun i ↦ LinearMap.ext_ring ?_
      have h1 : (Pi.single i 1 : Fin n → MonoidAlgebra A G) = mapR A (Pi.single i 1) := by
        rw [mapR_single, map_one]
      simp only [LinearMap.comp_apply, LinearMap.coe_single]
      rw [h1, heA, heA, he]
    exact fun x ↦ LinearMap.congr_fun h x
  -- The image `X` of `eA` is a finitely generated projective `ℤ_p[G]`-module.
  let X := LinearMap.range eA
  let r : (Fin n → MonoidAlgebra A G) →ₗ[MonoidAlgebra A G] X := eA.rangeRestrict
  have hr : ∀ x : X, r (X.subtype x) = x := by
    rintro ⟨_, y, rfl⟩
    exact Subtype.ext (heA_idem y)
  have : Module.Projective (MonoidAlgebra A G) X :=
    Module.Projective.of_split X.subtype r (LinearMap.ext hr)
  have : Module.Finite (MonoidAlgebra A G) X := Module.Finite.range eA
  have : Module.Finite A X := .trans (MonoidAlgebra A G) X
  have : Module.Projective A X := .trans A (MonoidAlgebra A G) X
  have : Module.Free A X := Module.free_of_flat_of_isLocalRing
  have h0 := TauCeti.trace_ofModule'_eq_zero_of_dvd_orderOf (A := A) X PadicInt.p_nonunit hpg
  rw [trace_ofModule'_eq_trace_comp_of_retract X.subtype r hr g] at h0
  have hX : X.subtype ∘ₗ r = eA := LinearMap.ext fun _ ↦ rfl
  have key := trace_eq_algebraMap_trace (A := A)
    (ofModule' (k := ℤ) (G := G) (Fin n → MonoidAlgebra ℤ G) g ∘ₗ e.restrictScalars ℤ)
    (ofModule' (k := A) (G := G) (Fin n → MonoidAlgebra A G) g ∘ₗ eA.restrictScalars A)
    fun x ↦ by
      simp only [LinearMap.comp_apply, LinearMap.restrictScalars_apply,
        TauCeti.Representation.ofModule'_apply, heA]
      rw [mapR_smul, MonoidAlgebra.mapRingHom_single, map_one]
  rw [hX, key] at h0
  exact (algebraMap ℤ A).injective_int (h0.trans (map_zero _).symm)

end Main

end Representation
