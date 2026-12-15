/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Hurewicz

/-!
# The fundamental group of an acyclic combinatorial 2-complex is perfect

Hurewicz in degree 1, combinatorially. Fix paths `P v : v₀ ⟶ v` (`hom_of_acyclic`). Let
`Λ : ℤ[E] → Additive (π₁ᵃᵇ)` send an edge `e` to the class of the tethered loop
`P(src e) ≫ e ≫ P(tgt e)⁻¹`. By induction on morphisms of the free groupoid,
`Λ (cch f) = [P a ≫ f ≫ (P b)⁻¹]` (`lam_cch`). Acyclicity makes the chain of a loop a boundary,
`Λ` kills boundaries (the relators die in `π₁`), so every loop dies in `π₁ᵃᵇ`.
-/

open CategoryTheory Finsupp Set IsGGraph

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G} {v₀ : K.V}

/-- Loops at `v₀` to the abelianization of `π₁`. -/
noncomputable def psi (v₀ : K.V) : graphPi1 K v₀ →* Group.Abelianization (pi1 K v₀) :=
  (Group.Abelianization.of).comp (QuotientGroup.mk' (rels K v₀))

/-- Abelianized class of a loop given as a morphism. -/
noncomputable def gcl (v₀ : K.V) (f : vtx K v₀ ⟶ vtx K v₀) : Group.Abelianization (pi1 K v₀) :=
  psi v₀ (toEnd f)

lemma gcl_comp (f g : vtx K v₀ ⟶ vtx K v₀) : gcl v₀ (f ≫ g) = gcl v₀ f * gcl v₀ g := by
  have : toEnd (f ≫ g) = toEnd g * toEnd f := rfl
  unfold gcl
  rw [this, map_mul, mul_comm]

lemma gcl_id : gcl v₀ (𝟙 (vtx K v₀)) = 1 := by
  have : toEnd (𝟙 (vtx K v₀)) = 1 := rfl
  unfold gcl
  rw [this, map_one]

lemma gcl_inv (f : vtx K v₀ ⟶ vtx K v₀) : gcl v₀ (Groupoid.inv f) = (gcl v₀ f)⁻¹ := by
  have h := gcl_comp f (Groupoid.inv f)
  rw [Groupoid.comp_inv, gcl_id] at h
  exact (eq_inv_of_mul_eq_one_right h.symm)

variable (P : ∀ v : K.V, vtx K v₀ ⟶ vtx K v)

/-- The abelianized tethered loops, extended linearly. -/
noncomputable def lam : (K.E →₀ ℤ) →ₗ[ℤ] Additive (Group.Abelianization (pi1 K v₀)) :=
  linearCombination ℤ (fun e => Additive.ofMul
    (gcl v₀ (P (K.src e) ≫ edgeHom K e ≫ Groupoid.inv (P (K.tgt e)))))

lemma lam_cch {a b : K.V} (f : vtx K a ⟶ vtx K b) :
    lam P (cch f) = Additive.ofMul (gcl v₀ (P a ≫ f ≫ Groupoid.inv (P b))) := by
  induction f using Quiver.FreeGroupoid.induction_on with
  | nil x =>
    rw [cch_id, map_zero, Category.id_comp, Groupoid.comp_inv, gcl_id]; rfl
  | pos p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rename_i a
    rw [cch_comp, map_add, ih]
    change _ + lam P (cch (edgeHom K e)) = _
    rw [cch_edge, lam, linearCombination_single, one_smul]
    have : P a ≫ (p ≫ edgeHom K e) ≫ Groupoid.inv (P (K.tgt e)) =
        (P a ≫ p ≫ Groupoid.inv (P (K.src e))) ≫
          (P (K.src e) ≫ edgeHom K e ≫ Groupoid.inv (P (K.tgt e))) := by
      simp
    rw [this, gcl_comp]; rfl
  | neg p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rename_i a
    rw [cch_comp, map_add, ih]
    change _ + lam P (cch (Groupoid.inv (edgeHom K e))) = _
    rw [cch_inv, cch_edge, map_neg, lam, linearCombination_single, one_smul]
    have : P a ≫ (p ≫ Groupoid.inv (edgeHom K e)) ≫ Groupoid.inv (P (K.src e)) =
        (P a ≫ p ≫ Groupoid.inv (P (K.tgt e))) ≫
          Groupoid.inv (P (K.src e) ≫ edgeHom K e ≫ Groupoid.inv (P (K.tgt e))) := by
      simp
    rw [this, gcl_comp, gcl_inv]; rfl

lemma lam_bdry (σ : K.F) : lam P (K.d 3 (single σ 1)) = 0 := by
  rw [← cch_loop, lam_cch]
  have hmem : (P (K.base σ) ≫ loop K σ ≫ Groupoid.inv (P (K.base σ)) : graphPi1 K v₀) ∈
      rels K v₀ :=
    Subgroup.subset_normalClosure ⟨σ, P (K.base σ), rfl⟩
  have : gcl v₀ (P (K.base σ) ≫ loop K σ ≫ Groupoid.inv (P (K.base σ))) = 1 := by
    have h1 : (QuotientGroup.mk (toEnd (P (K.base σ) ≫ loop K σ ≫
        Groupoid.inv (P (K.base σ)))) : pi1 K v₀) = 1 := by
      rw [QuotientGroup.eq_one_iff]; exact hmem
    show Group.Abelianization.of (QuotientGroup.mk (toEnd _) : pi1 K v₀) = 1
    rw [h1, map_one]
  rw [this]; rfl

lemma lam_zero_of_mem_bdry {z : K.E →₀ ℤ} (hz : z ∈ K.bdry) : lam P z = 0 := by
  obtain ⟨w, rfl⟩ := hz
  induction w using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, map_add, ha, hb, add_zero]
  | single σ n =>
    rw [show (single σ n : K.F →₀ ℤ) = n • single σ (1 : ℤ) by rw [smul_single, smul_eq_mul, mul_one],
      map_zsmul, map_zsmul, lam_bdry, smul_zero]

/-- **The fundamental group of an acyclic complex is perfect.** -/
theorem perfect_of_acyclic (hK : K.Acyclic) (v₀ : K.V) : commutator (pi1 K v₀) = ⊤ := by
  let P : ∀ v : K.V, vtx K v₀ ⟶ vtx K v := fun v => (hom_of_acyclic hK v₀ v).some
  -- every loop dies in the abelianization
  have key : ∀ ℓ : vtx K v₀ ⟶ vtx K v₀, gcl v₀ ℓ = 1 := by
    intro ℓ
    have hc : K.d 2 (cch ℓ) = 0 := by
      change CDCompact.Tree.bd K.src K.tgt (cch ℓ) = 0
      rw [bd_cch, sub_self]
    obtain ⟨w, -, hw⟩ := hK 2 (cch ℓ) Submodule.mem_top hc
    have h0 := lam_zero_of_mem_bdry P (z := cch ℓ) ⟨w, hw⟩
    rw [lam_cch] at h0
    have h1 : gcl v₀ (P v₀ ≫ ℓ ≫ Groupoid.inv (P v₀)) = 1 := h0
    rw [gcl_comp, gcl_comp, gcl_inv, mul_comm (gcl v₀ ℓ), ← mul_assoc, mul_inv_cancel,
      one_mul] at h1
    exact h1
  rw [eq_top_iff]
  intro q _
  obtain ⟨ℓ, rfl⟩ := QuotientGroup.mk_surjective q
  have := key (toHom ℓ)
  unfold gcl psi at this
  simp only [MonoidHom.comp_apply, QuotientGroup.mk'_apply] at this
  rw [← MonoidHom.mem_ker, Group.Abelianization.ker_of] at this
  exact this

/-- Equivalent form with the commutator bracket. -/
theorem perfect_of_acyclic' (hK : K.Acyclic) (v₀ : K.V) :
    ⁅(⊤ : Subgroup (pi1 K v₀)), (⊤ : Subgroup (pi1 K v₀))⁆ = ⊤ := by
  have := perfect_of_acyclic hK v₀
  rwa [commutator_def] at this

end CDCompact.Comb.CombComplex
