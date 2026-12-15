/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.Analysis.Matrix.HermitianFunctionalCalculus
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Commute
import Mathlib.RepresentationTheory.Character
import TauCeti.RepresentationTheory.CharacterTable.Determined

/-!
# Unitary matrix representations of finite groups

In matrix form:
* `unitarizableRep` ([Etingof, Thm. 4.6.2]): every complex matrix representation of a finite group
  is conjugate to a unitary one;
* `unitaryEquivalence` ([Dornhoff, Lemma 33.1]): unitary
  representations conjugate in `GL(n, ℂ)` are conjugate in `U(n)`;
* `Representation.ofUnitaryGroup`: the representation on `αⁿ` of a homomorphism to the unitary
  group;
* `Matrix.UnitaryGroup.exists_conj_of_trace_eq`: unitary representations of a finite group with
  the same character are conjugate (by character theory, TauCeti
  `Representation.nonempty_equiv_of_character_eq`);
* `Representation.exists_unitaryGroup_trace_eq_character`: every finite-dimensional complex
  representation of a finite group has a unitary matrix form, with trace its character.

## References

* [Etingof] P. Etingof, O. Golberg, S. Hensel, T. Liu, A. Schwendner, D. Vaintrob, E. Yudovina,
  *Introduction to representation theory*, Student Mathematical Library 59, American Mathematical
  Society, 2011.
-/

open Matrix
open scoped ComplexOrder

namespace CDCompact

private lemma sqrt_exists {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) (hH : H.PosDef) :
    ∃ S : Matrix (Fin n) (Fin n) ℂ, IsUnit S ∧ star S = S ∧ S * S = H ∧
      ∀ B, Commute H B → Commute S B := by
  have hH' : H.IsHermitian := hH.isHermitian
  have hsa : IsSelfAdjoint H := hH'
  refine ⟨cfc Real.sqrt H, ?_, ?_, ?_, ?_⟩
  · have h : (cfc Real.sqrt H * cfc Real.sqrt H) = H := by
      rw [← cfc_mul _ _ H]
      have : cfc (fun x : ℝ => Real.sqrt x * Real.sqrt x) H = cfc (fun x : ℝ => x) H := by
        apply cfc_congr
        intro x hx
        rw [hH'.spectrum_real_eq_range_eigenvalues] at hx
        obtain ⟨i, rfl⟩ := hx
        exact Real.mul_self_sqrt (hH.posSemidef.eigenvalues_nonneg i)
      rw [this, cfc_id' ℝ H]
    have hu : IsUnit (cfc Real.sqrt H * cfc Real.sqrt H) := by rw [h]; exact hH.isUnit
    rw [Matrix.isUnit_iff_isUnit_det] at hu ⊢
    rw [Matrix.det_mul] at hu
    exact isUnit_of_mul_isUnit_left hu
  · exact (cfc_predicate Real.sqrt H : IsSelfAdjoint (cfc Real.sqrt H))
  · rw [← cfc_mul _ _ H]
    have : cfc (fun x : ℝ => Real.sqrt x * Real.sqrt x) H = cfc (fun x : ℝ => x) H := by
      apply cfc_congr
      intro x hx
      rw [hH'.spectrum_real_eq_range_eigenvalues] at hx
      obtain ⟨i, rfl⟩ := hx
      exact Real.mul_self_sqrt (hH.posSemidef.eigenvalues_nonneg i)
    rw [this, cfc_id' ℝ H]
  · intro B hB
    exact hB.cfc_real Real.sqrt

private lemma unitary_of_sqrt {n : ℕ} (P S : Matrix (Fin n) (Fin n) ℂ) (hS : IsUnit S)
    (hSs : star S = S) (hSS : S * S = star P * P) :
    star (P * S⁻¹) * (P * S⁻¹) = 1 := by
  have hdet : IsUnit S.det := (Matrix.isUnit_iff_isUnit_det S).mp hS
  have hinv : S⁻¹ * S = 1 := Matrix.nonsing_inv_mul S hdet
  have hinv' : S * S⁻¹ = 1 := Matrix.mul_nonsing_inv S hdet
  have hstar : star S⁻¹ = S⁻¹ := by
    rw [Matrix.star_eq_conjTranspose, Matrix.conjTranspose_nonsing_inv,
      ← Matrix.star_eq_conjTranspose, hSs]
  rw [star_mul, hstar]
  calc S⁻¹ * star P * (P * S⁻¹) = S⁻¹ * (star P * P) * S⁻¹ := by simp [Matrix.mul_assoc]
    _ = S⁻¹ * (S * S) * S⁻¹ := by rw [hSS]
    _ = 1 := by
      calc S⁻¹ * (S * S) * S⁻¹ = (S⁻¹ * S) * (S * S⁻¹) := by simp [Matrix.mul_assoc]
        _ = 1 := by rw [hinv, hinv', Matrix.mul_one]

/-- **Unitary equivalence** ([Dornhoff, Lemma 33.1]): two unitary
representations of a finite group that are conjugate in `GL(n, ℂ)` are conjugate in `U(n)`. -/
theorem unitaryEquivalence :
    ∀ (G : Type) [Group G] [Finite G] (n : ℕ) (ρ σ : G →* U n),
      (∃ P : GL (Fin n) ℂ, ∀ g : G,
        (P : Matrix (Fin n) (Fin n) ℂ) * (ρ g : Matrix (Fin n) (Fin n) ℂ) =
          (σ g : Matrix (Fin n) (Fin n) ℂ) * (P : Matrix (Fin n) (Fin n) ℂ)) →
      ∃ Q : U n, ∀ g : G, Q * ρ g = σ g * Q := by
  intro G _ _ n ρ σ ⟨P, hP⟩
  set Pm : Matrix (Fin n) (Fin n) ℂ := (P : Matrix (Fin n) (Fin n) ℂ) with hPm
  have hunit : IsUnit Pm := P.isUnit
  -- H = Pᴴ P is positive definite
  have hpd : (star Pm * Pm).PosDef := by
    rw [Matrix.star_eq_conjTranspose]
    apply Matrix.PosDef.conjTranspose_mul_self
    exact Matrix.mulVec_injective_iff_isUnit.mpr hunit
  obtain ⟨S, hS, hSs, hSS, hcomm⟩ := sqrt_exists _ hpd
  have hdet : IsUnit S.det := (Matrix.isUnit_iff_isUnit_det S).mp hS
  -- Pᴴ σ g = ρ g Pᴴ
  have h1 : ∀ g, star Pm * (σ g : Matrix (Fin n) (Fin n) ℂ) = (ρ g : Matrix (Fin n) (Fin n) ℂ) * star Pm := by
    intro g
    have e := congrArg star (hP g⁻¹)
    simp only [star_mul] at e
    have hρ : star (ρ g⁻¹ : Matrix (Fin n) (Fin n) ℂ) = ρ g := by
      have : (ρ g⁻¹ : U n) = (ρ g)⁻¹ := map_inv ρ g
      rw [this, ← Unitary.star_eq_inv, Unitary.coe_star, star_star]
    have hσ : star (σ g⁻¹ : Matrix (Fin n) (Fin n) ℂ) = σ g := by
      have : (σ g⁻¹ : U n) = (σ g)⁻¹ := map_inv σ g
      rw [this, ← Unitary.star_eq_inv, Unitary.coe_star, star_star]
    rw [hρ, hσ] at e
    exact e.symm
  have hH : ∀ g, Commute (star Pm * Pm) (ρ g : Matrix (Fin n) (Fin n) ℂ) := by
    intro g
    show star Pm * Pm * ρ g = ρ g * (star Pm * Pm)
    rw [Matrix.mul_assoc, hP g, ← Matrix.mul_assoc, h1 g, Matrix.mul_assoc]
  have hSc := fun g => hcomm _ (hH g)
  have hdet' := hdet
  have hinv : S⁻¹ * S = 1 := Matrix.nonsing_inv_mul S hdet
  have hinv' : S * S⁻¹ = 1 := Matrix.mul_nonsing_inv S hdet
  have hq := unitary_of_sqrt Pm S hS hSs hSS
  have hSinvc : ∀ g, S⁻¹ * (ρ g : Matrix (Fin n) (Fin n) ℂ) = (ρ g : Matrix (Fin n) (Fin n) ℂ) * S⁻¹ := by
    intro g
    have e : S * (ρ g : Matrix (Fin n) (Fin n) ℂ) = (ρ g : Matrix (Fin n) (Fin n) ℂ) * S := hSc g
    calc S⁻¹ * (ρ g : Matrix (Fin n) (Fin n) ℂ)
        = S⁻¹ * (ρ g) * (S * S⁻¹) := by rw [hinv', Matrix.mul_one]
      _ = S⁻¹ * (ρ g * S) * S⁻¹ := by simp [Matrix.mul_assoc]
      _ = S⁻¹ * (S * ρ g) * S⁻¹ := by rw [e]
      _ = (S⁻¹ * S) * ρ g * S⁻¹ := by simp [Matrix.mul_assoc]
      _ = ρ g * S⁻¹ := by rw [hinv, Matrix.one_mul]
  refine ⟨⟨Pm * S⁻¹, ?_⟩, ?_⟩
  · rw [Matrix.mem_unitaryGroup_iff']; exact hq
  · intro g
    apply Subtype.ext
    show Pm * S⁻¹ * (ρ g : Matrix (Fin n) (Fin n) ℂ) = (σ g : Matrix (Fin n) (Fin n) ℂ) * (Pm * S⁻¹)
    rw [Matrix.mul_assoc, hSinvc g, ← Matrix.mul_assoc, hP g, Matrix.mul_assoc]

private lemma core_conj {n : ℕ} (S Rg H : Matrix (Fin n) (Fin n) ℂ) (hS : IsUnit S)
    (hSs : star S = S) (hSS : S * S = H) (hinv : star Rg * H * Rg = H) :
    star (S * Rg * S⁻¹) * (S * Rg * S⁻¹) = 1 := by
  have hdet : IsUnit S.det := (Matrix.isUnit_iff_isUnit_det S).mp hS
  have hi : S⁻¹ * S = 1 := Matrix.nonsing_inv_mul S hdet
  have hi' : S * S⁻¹ = 1 := Matrix.mul_nonsing_inv S hdet
  have hstar : star S⁻¹ = S⁻¹ := by
    rw [Matrix.star_eq_conjTranspose, Matrix.conjTranspose_nonsing_inv,
      ← Matrix.star_eq_conjTranspose, hSs]
  rw [star_mul, star_mul, hstar, hSs]
  have k0 : S⁻¹ * (S * S) * S⁻¹ = 1 := by
    have : S⁻¹ * (S * S) * S⁻¹ = (S⁻¹ * S) * (S * S⁻¹) := by simp only [Matrix.mul_assoc]
    rw [this, hi, hi', Matrix.mul_one]
  have k1 : S⁻¹ * (star Rg * (S * S) * Rg) * S⁻¹ = 1 := by
    rw [hSS, hinv, ← hSS]; exact k0
  have k2 : S⁻¹ * (star Rg * S) * (S * Rg * S⁻¹) = S⁻¹ * (star Rg * (S * S) * Rg) * S⁻¹ := by
    simp only [Matrix.mul_assoc]
  rw [k2]; exact k1

private lemma avg_inv {G : Type} [Group G] [Fintype G] {n : ℕ}
    (R : G →* Matrix (Fin n) (Fin n) ℂ) (h : G) :
    star (R h) * (∑ g, star (R g) * R g) * R h = ∑ g, star (R g) * R g := by
  have e : ∀ g, star (R h) * (star (R g) * R g) * R h = star (R (g * h)) * R (g * h) := by
    intro g
    rw [map_mul, star_mul]; simp only [Matrix.mul_assoc]
  rw [Finset.mul_sum, Finset.sum_mul]
  simp_rw [e]
  exact Fintype.sum_equiv (Equiv.mulRight h) _ _ (fun g => rfl)

/-- **Unitarity** ([Etingof, Thm. 4.6.2]): every complex matrix representation of a
finite group is conjugate to a unitary one. -/
theorem unitarizableRep :
    ∀ (G : Type) [Group G] [Finite G] (n : ℕ) (ρ : G →* GL (Fin n) ℂ),
      ∃ P : GL (Fin n) ℂ, ∀ g : G,
        ((P * ρ g * P⁻¹ : GL (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ) ∈
          Matrix.unitaryGroup (Fin n) ℂ := by
  intro G _ _ n ρ
  classical
  have : Fintype G := Fintype.ofFinite G
  let R : G →* Matrix (Fin n) (Fin n) ℂ := (Units.coeHom _).comp ρ
  have hRu : ∀ g, IsUnit (R g) := fun g => (ρ g).isUnit
  have hpd : (∑ g, star (R g) * R g).PosDef := by
    apply Matrix.posDef_sum (Finset.univ_nonempty)
    intro g _
    rw [Matrix.star_eq_conjTranspose]
    apply Matrix.PosDef.conjTranspose_mul_self
    exact Matrix.mulVec_injective_iff_isUnit.mpr (hRu g)
  have hinv := avg_inv R
  obtain ⟨S, hS, hSs, hSS, -⟩ := sqrt_exists _ hpd
  refine ⟨hS.unit, fun g => ?_⟩
  have hv : ((hS.unit * ρ g * hS.unit⁻¹ : GL (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ)
      = S * R g * S⁻¹ := by
    simp [R, Matrix.coe_units_inv, IsUnit.unit_spec]
  rw [hv, Matrix.mem_unitaryGroup_iff']
  exact core_conj S (R g) _ hS hSs hSS (hinv g)

end CDCompact

/-! ### Unitary matrix representations and characters -/

namespace Representation

variable {G : Type*} [Group G] {n α : Type*} [Fintype n] [DecidableEq n] [CommRing α]
  [StarRing α]

/-- The representation of `G` on `n → α` given by a homomorphism to the unitary group. -/
noncomputable def ofUnitaryGroup (f : G →* Matrix.unitaryGroup n α) : Representation α G (n → α)
    where
  toFun g := Matrix.toLin' (f g : Matrix n n α)
  map_one' := by simp; rfl
  map_mul' g h := by simp [Matrix.toLin'_mul]; rfl

end Representation

namespace Matrix.UnitaryGroup

variable {G : Type*} [Group G] [Finite G] {n α : Type*} [Fintype n] [DecidableEq n] [Field α]
  [CharZero α] [StarRing α]

/-- Two unitary representations of a finite group with the same character are conjugate in
`GL(n, α)` (characteristic zero). -/
theorem exists_conj_of_trace_eq (f f' : G →* unitaryGroup n α)
    (h : ∀ g, trace (f g : Matrix n n α) = trace (f' g : Matrix n n α)) :
    ∃ P Q : Matrix n n α, P * Q = 1 ∧
      ∀ g, P * (f g : Matrix n n α) = (f' g : Matrix n n α) * P := by
  have hchar : (Representation.ofUnitaryGroup f).character =
      (Representation.ofUnitaryGroup f').character := by
    funext g
    simp [Representation.character, Representation.ofUnitaryGroup, h g]
  obtain ⟨e⟩ := Representation.nonempty_equiv_of_character_eq _ _ hchar
  refine ⟨LinearMap.toMatrix' e.toLinearEquiv.toLinearMap,
    LinearMap.toMatrix' e.toLinearEquiv.symm.toLinearMap, ?_, fun g => ?_⟩
  · rw [← LinearMap.toMatrix'_comp]
    have : e.toLinearEquiv.toLinearMap ∘ₗ e.toLinearEquiv.symm.toLinearMap = LinearMap.id := by
      exact LinearMap.ext fun v => e.toLinearEquiv.apply_symm_apply v
    rw [this, LinearMap.toMatrix'_id]
  · rw [← LinearMap.toMatrix'_toLin' (f g : Matrix n n α),
      ← LinearMap.toMatrix'_toLin' (f' g : Matrix n n α),
      ← LinearMap.toMatrix'_comp, ← LinearMap.toMatrix'_comp]
    congr 1
    exact e.isIntertwining' g

end Matrix.UnitaryGroup

namespace Representation

variable {G : Type} [Group G] {V : Type} [AddCommGroup V] [Module ℂ V]

/-- A complex representation, written in a basis, as a homomorphism to `GL`. -/
private noncomputable def toMatrixGL {n : ℕ} (b : Module.Basis (Fin n) ℂ V)
    (ρ : Representation ℂ G V) : G →* GL (Fin n) ℂ :=
  MonoidHom.toHomUnits ((LinearMap.toMatrixAlgEquiv b).toMonoidHom.comp ρ)

private theorem trace_toMatrixGL [FiniteDimensional ℂ V] {n : ℕ} (b : Module.Basis (Fin n) ℂ V)
    (ρ : Representation ℂ G V) (g : G) :
    Matrix.trace ((toMatrixGL b ρ g : GL (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ) =
      ρ.character g := by
  simp only [toMatrixGL, Representation.character, LinearMap.trace_eq_matrix_trace ℂ b,
    MonoidHom.coe_toHomUnits, MonoidHom.coe_comp, Function.comp_apply]
  rfl

/-- **Unitary form with prescribed trace.** A complex representation of dimension `n` of a finite
group is the trace-preserving image of a homomorphism `G →* U(n)`. -/
theorem exists_unitaryGroup_trace_eq_character [Finite G] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ G V) {n : ℕ} (hn : Module.finrank ℂ V = n) :
    ∃ σ : G →* Matrix.unitaryGroup (Fin n) ℂ, ∀ g,
      Matrix.trace (σ g : Matrix (Fin n) (Fin n) ℂ) = ρ.character g := by
  let b : Module.Basis (Fin n) ℂ V := Module.finBasisOfFinrankEq ℂ V hn
  obtain ⟨P, hP⟩ := CDCompact.unitarizableRep G n (toMatrixGL b ρ)
  refine ⟨{ toFun := fun g => ⟨((P * toMatrixGL b ρ g * P⁻¹ : GL (Fin n) ℂ) :
              Matrix (Fin n) (Fin n) ℂ), hP g⟩
            map_one' := ?_, map_mul' := ?_ }, ?_⟩
  · ext1; simp
  · intro g h; ext1; simp [Matrix.mul_assoc]
  · intro g
    show Matrix.trace (((P * toMatrixGL b ρ g * P⁻¹ : GL (Fin n) ℂ)) :
      Matrix (Fin n) (Fin n) ℂ) = _
    rw [Units.val_mul, Units.val_mul, Matrix.trace_mul_cycle, ← Units.val_mul,
      inv_mul_cancel, Units.val_one, Matrix.one_mul, trace_toMatrixGL]

end Representation
