/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.Basic

/-!
# The facts about `²G₂(q)` taken from AxiomMath/CFSG

`ReeAx G m` collects, for a group `G` and `q = 3^(2m+1)`, the facts proved in the vendored
AxiomMath/CFSG files (`FiniteSimpleGroups/Ree/Std/Carrier.lean` proves `ReeAx (ReeGroup m hv) m`):

* the order `|G| = q³(q³+1)(q−1)` and the Borel subgroup `B = N(U)`, `|U| = q³`, `|B| = q³(q−1)`,
  `B` solvable, `U` TI (from the doubly transitive action on `G/B`, Axiom
  `small_Ree_Borel_coset_Sylow_action`), and a commutative complement-sized `T ≤ B`, `|T| = q − 1`
  (the torus `N(U) ∩ N(U^n)`);
* one class of involutions and `C(x₀) = ⟨x₀⟩ × L`, `L ≅ L₂(q)` (Axiom `smallReeJTHyp`,
  `small_Ree_prime_field_involution_fusion`; Ward's theorem);
* an elementary abelian subgroup of order `8` (Axiom `smallRee_E8_sylow`).

The lemma `ReeAx.of_equiv` transports the facts along `≃*`.
-/

open Subgroup (conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep
open scoped MatrixGroups

namespace CDCompact.ReeStdProof

/-- `q = 3^(2m+1)`. -/
abbrev rq (m : ℕ) : ℕ := 3 ^ (2 * m + 1)

/-- The facts about `²G₂(q)` imported from AxiomMath/CFSG (see the module docstring). -/
structure ReeAx (G : Type) [Group G] (m : ℕ) : Prop where
  one_le : 1 ≤ m
  card_G : Nat.card G = (rq m) ^ 3 * ((rq m) ^ 3 + 1) * (rq m - 1)
  borel : ∃ U T : Subgroup G, Nat.card U = (rq m) ^ 3 ∧
    Nat.card (Subgroup.normalizer (U : Set G)) = (rq m) ^ 3 * (rq m - 1) ∧ Group.IsSolvable (Subgroup.normalizer (U : Set G)) ∧
    (∀ g : G, U ⊓ conjugateBy g U ≠ ⊥ → g ∈ Subgroup.normalizer (U : Set G)) ∧
    T ≤ Subgroup.normalizer (U : Set G) ∧ Nat.card T = rq m - 1 ∧ (∀ x ∈ T, ∀ y ∈ T, x * y = y * x)
  invol : ∃ (x₀ : G) (L : Subgroup G), orderOf x₀ = 2 ∧
    (∀ y : G, orderOf y = 2 → ∃ g : G, g * y * g⁻¹ = x₀) ∧
    L ≤ Subgroup.centralizer {x₀} ∧ x₀ ∉ L ∧
    Subgroup.centralizer {x₀} = Subgroup.zpowers x₀ ⊔ L ∧
    Nonempty (L ≃* PSL(2, GaloisField 3 (2 * m + 1)))
  elem8 : ∃ E : Subgroup G, Nat.card E = 8 ∧ ∀ e ∈ E, e ^ 2 = 1

section Transport

variable {G G' : Type} [Group G] [Group G']

lemma conjS_mapE (e : G ≃* G') (g : G') (A : Subgroup G') :
    conjugateBy (e.symm g) (mapE e.symm A) = mapE e.symm (conjugateBy g A) := by
  ext x
  simp only [Subgroup.mem_map, MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  constructor
  · rintro ⟨_, ⟨a, ha, rfl⟩, rfl⟩
    exact ⟨g * a * g⁻¹, ⟨a, ha, rfl⟩, by simp⟩
  · rintro ⟨_, ⟨a, ha, rfl⟩, rfl⟩
    exact ⟨e.symm a, ⟨a, ha, rfl⟩, by simp⟩

lemma mapE_symm_zpowers (e : G ≃* G') (x : G') :
    mapE e.symm (Subgroup.zpowers x) = Subgroup.zpowers (e.symm x) := by
  rw [mapE, MonoidHom.map_zpowers]; rfl

lemma centralizer_singleton_mapE (e : G ≃* G') (x : G') :
    Subgroup.centralizer ({e.symm x} : Set G) =
      mapE e.symm (Subgroup.centralizer ({x} : Set G')) := by
  ext y
  rw [mem_mapE, MulEquiv.symm_symm, Subgroup.mem_centralizer_singleton_iff,
    Subgroup.mem_centralizer_singleton_iff]
  constructor
  · intro h; have := congrArg e h; simp only [map_mul, MulEquiv.apply_symm_apply] at this; exact this
  · intro h; apply e.injective; simp only [map_mul, MulEquiv.apply_symm_apply]; exact h

/-- Transport of `ReeAx` along `G ≃* G'`. -/
theorem ReeAx.of_equiv {m : ℕ} (e : G ≃* G') (h : ReeAx G' m) : ReeAx G m := by
  obtain ⟨h1, hG, ⟨U, T, hU, hB, hBs, hTI, hT, hTc, hTcomm⟩,
    ⟨x₀, L, hx₀, hconj, hLc, hx₀L, hC, ⟨φ⟩⟩, ⟨E, hE, hE2⟩⟩ := h
  refine ⟨h1, by rw [Nat.card_congr e.toEquiv, hG], ?_, ?_, ?_⟩
  · refine ⟨mapE e.symm U, mapE e.symm T, by rw [card_mapE, hU], ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [nrm_mapE, card_mapE, hB]
    · rw [nrm_mapE]; exact isSolvable_mapE.mpr hBs
    · intro g hg
      have : U ⊓ conjugateBy (e g) U ≠ ⊥ := by
        intro hb; apply hg
        have := congrArg (mapE e.symm) hb
        rw [mapE_inf, ← conjS_mapE, MulEquiv.symm_apply_apply, mapE_bot] at this
        exact this
      have := hTI (e g) this
      rw [nrm_mapE, mem_mapE, MulEquiv.symm_symm]
      exact this
    · rw [nrm_mapE]; exact mapE_le_mapE.mpr hT
    · rw [card_mapE, hTc]
    · intro x hx y hy
      rw [mem_mapE, MulEquiv.symm_symm] at hx hy
      apply e.injective
      rw [map_mul, map_mul, hTcomm _ hx _ hy]
  · refine ⟨e.symm x₀, mapE e.symm L, by rw [MulEquiv.orderOf_eq, hx₀], ?_, ?_, ?_, ?_, ?_⟩
    · intro y hy
      obtain ⟨g, hg⟩ := hconj (e y) (by rw [MulEquiv.orderOf_eq, hy])
      exact ⟨e.symm g, by rw [← hg]; simp⟩
    · rw [centralizer_singleton_mapE]; exact mapE_le_mapE.mpr hLc
    · rw [apply_mem_mapE]; exact hx₀L
    · rw [centralizer_singleton_mapE, hC, mapE_sup, mapE_symm_zpowers]
    · exact ⟨(mapEIso (e := e.symm) L).trans φ⟩
  · refine ⟨mapE e.symm E, by rw [card_mapE, hE], ?_⟩
    intro x hx
    rw [mem_mapE, MulEquiv.symm_symm] at hx
    apply e.injective
    rw [map_pow, hE2 _ hx, map_one]

end Transport

end CDCompact.ReeStdProof
