/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic
import CDCompact.Shared.GroupTheory.GroupAction.Orbit

/-!
# Pulling back a combinatorial `G`-complex along a group homomorphism

For `π : G' →* G` and a combinatorial `G`-2-complex `K`, `K.comap π` is the same complex with
`G'` acting through `π`. Acyclicity, `π₁`, the number of orbits (for surjective `π`) and fixed
vertices (for surjective `π`) are unchanged.
-/

namespace CDCompact.Comb.CombComplex

variable {G G' : Type} [Group G] [Group G']

/-- The complex `K` with the action of `G'` through `π : G' →* G`. -/
def comap (K : CombComplex G) (π : G' →* G) : CombComplex G' where
  V := K.V
  E := K.E
  F := K.F
  actV := MulAction.compHom K.V π
  actE := MulAction.compHom K.E π
  actF := MulAction.compHom K.F π
  src := K.src
  tgt := K.tgt
  smul_src g e := K.smul_src (π g) e
  smul_tgt g e := K.smul_tgt (π g) e
  base := K.base
  walk := K.walk
  isWalk := K.isWalk
  closed := K.closed
  smul_base g σ := K.smul_base (π g) σ
  smul_walk g σ := K.smul_walk (π g) σ

variable (K : CombComplex G) (π : G' →* G)

@[simp] theorem comap_V : (K.comap π).V = K.V := rfl
@[simp] theorem comap_E : (K.comap π).E = K.E := rfl
@[simp] theorem comap_F : (K.comap π).F = K.F := rfl

theorem comap_smul_V (g : G') (x : K.V) :
    (g • (show (K.comap π).V from x) : (K.comap π).V) = π g • x := rfl
theorem comap_smul_E (g : G') (x : K.E) :
    (g • (show (K.comap π).E from x) : (K.comap π).E) = π g • x := rfl
theorem comap_smul_F (g : G') (x : K.F) :
    (g • (show (K.comap π).F from x) : (K.comap π).F) = π g • x := rfl

/-- Exactness of the chain complex does not see the group. -/
theorem acyclic_comap : (K.comap π).Acyclic ↔ K.Acyclic := Iff.rfl

/-- The walk morphisms agree. -/
theorem walkHom_comap : ∀ (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l),
    (K.comap π).walkHom x l h = K.walkHom x l h
  | x, [], h => rfl
  | x, p :: l, h => by
    have ih : (K.comap π).walkHom (stEnd (K.comap π).src (K.comap π).tgt p) l h.2 =
        K.walkHom (stEnd K.src K.tgt p) l h.2 :=
      walkHom_comap (stEnd K.src K.tgt p) l h.2
    have hs : (K.comap π).stepHom p = K.stepHom p := by
      rcases p with ⟨e, b⟩
      cases b <;> rfl
    simp only [CombComplex.walkHom]
    rw [ih, hs]
    rfl

theorem loop_comap (σ : K.F) : (K.comap π).loop σ = K.loop σ :=
  congrArg (fun m => CategoryTheory.CategoryStruct.comp m
    (CategoryTheory.eqToHom (congrArg K.vtx (K.closed σ))))
    (walkHom_comap K π (K.base σ) (K.walk σ) (K.isWalk σ))

theorem relSet_comap (v : K.V) : (K.comap π).relSet v = K.relSet v := by
  ext r
  constructor
  · rintro ⟨σ, p, h⟩
    exact ⟨σ, p, h.trans (congrArg (fun m => CategoryTheory.CategoryStruct.comp p
      (CategoryTheory.CategoryStruct.comp m (CategoryTheory.Groupoid.inv p)))
      (loop_comap K π σ))⟩
  · rintro ⟨σ, p, h⟩
    exact ⟨σ, p, h.trans (congrArg (fun m => CategoryTheory.CategoryStruct.comp p
      (CategoryTheory.CategoryStruct.comp m (CategoryTheory.Groupoid.inv p)))
      (loop_comap K π σ).symm)⟩

/-- The fundamental group is unchanged. -/
theorem pi1_comap (v : K.V) : (K.comap π).pi1 v = K.pi1 v := by
  unfold CombComplex.pi1
  congr 1
  exact congrArg Subgroup.normalClosure (relSet_comap K π v)

theorem stabilizer_comap_V (x : K.V) :
    MulAction.stabilizer G' (show (K.comap π).V from x) =
      (MulAction.stabilizer G x).comap π := by
  ext g; exact Iff.rfl

theorem stabilizer_comap_E (x : K.E) :
    MulAction.stabilizer G' (show (K.comap π).E from x) =
      (MulAction.stabilizer G x).comap π := by
  ext g; exact Iff.rfl

theorem stabilizer_comap_F (x : K.F) :
    MulAction.stabilizer G' (show (K.comap π).F from x) =
      (MulAction.stabilizer G x).comap π := by
  ext g; exact Iff.rfl

theorem hasFixedVertex_comap (hπ : Function.Surjective π) :
    (K.comap π).HasFixedVertex ↔ K.HasFixedVertex := by
  constructor
  · rintro ⟨v, hv⟩
    refine ⟨v, fun g => ?_⟩
    obtain ⟨g', rfl⟩ := hπ g
    exact hv g'
  · rintro ⟨v, hv⟩
    exact ⟨v, fun g => hv (π g)⟩

instance finite_comap_V [Finite K.V] : Finite (K.comap π).V := ‹Finite K.V›
instance finite_comap_E [Finite K.E] : Finite (K.comap π).E := ‹Finite K.E›
instance finite_comap_F [Finite K.F] : Finite (K.comap π).F := ‹Finite K.F›

theorem card_orbits_comap_V (hπ : Function.Surjective π) :
    Nat.card (MulAction.orbitRel.Quotient G' (K.comap π).V) =
      Nat.card (MulAction.orbitRel.Quotient G K.V) :=
    MulAction.card_orbits_compHom (X := K.V) π hπ

theorem card_orbits_comap_E (hπ : Function.Surjective π) :
    Nat.card (MulAction.orbitRel.Quotient G' (K.comap π).E) =
      Nat.card (MulAction.orbitRel.Quotient G K.E) :=
    MulAction.card_orbits_compHom (X := K.E) π hπ

theorem card_orbits_comap_F (hπ : Function.Surjective π) :
    Nat.card (MulAction.orbitRel.Quotient G' (K.comap π).F) =
      Nat.card (MulAction.orbitRel.Quotient G K.F) :=
    MulAction.card_orbits_compHom (X := K.F) π hπ

end CDCompact.Comb.CombComplex
