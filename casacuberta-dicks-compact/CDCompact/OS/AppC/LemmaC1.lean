/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.GModule
import CDCompact.OS.AppC.PropC2SF
import CDCompact.OS.Chain.Defs

/-!
# [OS02, Lemma C.1]: free orbits give free `ℤ[G]`-modules

If `G` acts freely on `S`, then `ℤ[S]` (`(permRep G S).asModule`) is a free `ℤ[G]`-module, with
basis the orbit representatives (`free_permRep_of_free`).

`Φ : (T →₀ ℤ[G]) → ℤ[S]`, for the orbit space `T`, is the `ℤ[G]`-linear combination of the
representatives `orbRep t`. It is surjective because `s = orbCoord s • orbRep [s]`, and injective because
the `ℤ`-linear map `Ψ : single s n ↦ single [s] (n · orbCoord s)` is a left inverse. Freeness of the
action gives `orbCoord (g • orbRep t) = g`.
-/

open Finsupp MulAction

namespace CDCompact.Smith

variable {G : Type} [Group G] {S : Type} [MulAction G S]

/-- The orbit space. -/
abbrev Orb (G S : Type) [Group G] [MulAction G S] := orbitRel.Quotient G S

/-- A representative of each orbit. -/
noncomputable def orbRep (t : Orb G S) : S := t.out

lemma mk_orbRep (t : Orb G S) : (Quotient.mk _ (orbRep t) : Orb G S) = t := Quotient.out_eq t

lemma exists_orbCoord (s : S) : ∃ g : G, g • orbRep (Quotient.mk (orbitRel G S) s) = s := by
  have h : orbRep (Quotient.mk (orbitRel G S) s) ∈ orbit G s := Quotient.exact (mk_orbRep _)
  obtain ⟨g, hg⟩ := h
  exact ⟨g⁻¹, by rw [← hg, inv_smul_smul]⟩

/-- `orbCoord s` moves the representative of the orbit of `s` to `s`. -/
noncomputable def orbCoord (s : S) : G := (exists_orbCoord (G := G) s).choose

lemma orbCoord_smul (s : S) : (orbCoord s : G) • orbRep (Quotient.mk (orbitRel G S) s) = s :=
  (exists_orbCoord (G := G) s).choose_spec

lemma mk_smul_orbRep (g : G) (t : Orb G S) : (Quotient.mk (orbitRel G S) (g • orbRep t) : Orb G S) = t := by
  exact (Quotient.sound ⟨g, rfl⟩ :
    (Quotient.mk (orbitRel G S) (g • orbRep t) : Orb G S) = Quotient.mk _ (orbRep t)).trans (mk_orbRep t)

lemma orbCoord_smul_orbRep (hfree : ∀ (g : G) (s : S), g • s = s → g = 1) (g : G) (t : Orb G S) :
    (orbCoord (g • orbRep t) : G) = g := by
  have h := orbCoord_smul (G := G) (g • orbRep t)
  rw [mk_smul_orbRep] at h
  have : (g⁻¹ * orbCoord (g • orbRep t)) • orbRep t = orbRep t := by rw [mul_smul, h, inv_smul_smul]
  have := hfree _ _ this
  calc orbCoord (g • orbRep t) = g * (g⁻¹ * orbCoord (g • orbRep t)) := by group
    _ = g := by rw [this, mul_one]

/-- The `ℤ[G]`-action on a basis vector. -/
lemma single_smul_single (g : G) (n : ℤ) (s : S) :
    (MonoidAlgebra.single g n : MonoidAlgebra ℤ G) •
        (permRep G S).asModuleEquiv.symm (Finsupp.single s 1) =
      (permRep G S).asModuleEquiv.symm (Finsupp.single (g • s) n) := by
  apply (permRep G S).asModuleEquiv.injective
  rw [Representation.asModuleEquiv_map_smul, LinearEquiv.apply_symm_apply,
    LinearEquiv.apply_symm_apply, Representation.asAlgebraHom_single, LinearMap.smul_apply,
    permRep_apply, act_single, smul_single, smul_eq_mul, mul_one]

variable (G S) in
/-- `Φ`: the `ℤ[G]`-linear combination of the orbit representatives. -/
noncomputable def orbPhi : (Orb G S →₀ MonoidAlgebra ℤ G) →ₗ[MonoidAlgebra ℤ G]
    (permRep G S).asModule :=
  linearCombination (MonoidAlgebra ℤ G) fun t =>
    (permRep G S).asModuleEquiv.symm (Finsupp.single (orbRep t) 1)

variable (G S) in
/-- `Ψ`: the `ℤ`-linear left inverse of `Φ`. -/
noncomputable def orbPsi : (S →₀ ℤ) →ₗ[ℤ] (Orb G S →₀ MonoidAlgebra ℤ G) :=
  linearCombination ℤ fun s =>
    Finsupp.single (Quotient.mk (orbitRel G S) s) (MonoidAlgebra.single (orbCoord s) 1)

lemma orbPhi_single_single (t : Orb G S) (g : G) (n : ℤ) :
    orbPhi G S (Finsupp.single t (MonoidAlgebra.single g n)) =
      (permRep G S).asModuleEquiv.symm (Finsupp.single (g • orbRep t) n) := by
  rw [orbPhi, linearCombination_single, single_smul_single]

lemma orbPsi_orbPhi (hfree : ∀ (g : G) (s : S), g • s = s → g = 1)
    (x : Orb G S →₀ MonoidAlgebra ℤ G) :
    orbPsi G S ((permRep G S).asModuleEquiv (orbPhi G S x)) = x := by
  induction x using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]
  | single t r =>
    induction r using MonoidAlgebra.induction_linear with
    | zero => simp only [Finsupp.single_zero, map_zero]
    | add a b ha hb => rw [Finsupp.single_add, map_add, map_add, map_add, ha, hb]
    | single g n =>
      rw [orbPhi_single_single, LinearEquiv.apply_symm_apply, orbPsi,
        linearCombination_single, orbCoord_smul_orbRep hfree, mk_smul_orbRep, smul_single,
        MonoidAlgebra.smul_single, smul_eq_mul, mul_one]

lemma orbPhi_injective (hfree : ∀ (g : G) (s : S), g • s = s → g = 1) :
    Function.Injective (orbPhi G S) := fun x y h => by
  rw [← orbPsi_orbPhi hfree x, ← orbPsi_orbPhi hfree y, h]

lemma orbPhi_surjective : Function.Surjective (orbPhi G S) := by
  intro x
  obtain ⟨v, rfl⟩ := (permRep G S).asModuleEquiv.symm.surjective x
  induction v using Finsupp.induction_linear with
  | zero => exact ⟨0, by rw [map_zero, map_zero]⟩
  | add a b ha hb =>
    obtain ⟨p, hp⟩ := ha
    obtain ⟨q, hq⟩ := hb
    exact ⟨p + q, by rw [map_add, hp, hq, map_add]⟩
  | single s n =>
    refine ⟨Finsupp.single (Quotient.mk (orbitRel G S) s) (MonoidAlgebra.single (orbCoord s) n), ?_⟩
    rw [orbPhi_single_single, orbCoord_smul]

/-- **[OS02, Lemma C.1].** A free action gives a free `ℤ[G]`-module. -/
theorem free_permRep_of_free (hfree : ∀ (g : G) (s : S), g • s = s → g = 1) :
    Module.Free (MonoidAlgebra ℤ G) (permRep G S).asModule :=
  Module.Free.of_equiv (LinearEquiv.ofBijective (orbPhi G S)
    ⟨orbPhi_injective hfree, orbPhi_surjective⟩)

end CDCompact.Smith
