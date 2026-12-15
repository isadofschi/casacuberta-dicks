/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import CDCompact.Shared.GroupTheory.SubgroupConj
import CDCompact.Shared.GroupTheory.MaxSolvable
import CDCompact.Shared.GroupTheory.Solvable
import Mathlib.GroupTheory.Commutator.Basic

/-!
# Transporting subgroups along isomorphisms and homomorphisms

Statements in the spelling `H.map e.toMonoidHom` for `e : G ≃* G'` (the spelling produced by
`MulEquiv.mapSubgroup`), so that they rewrite directly; the general statements for injective
homomorphisms are in Mathlib (`Subgroup.map_le_map_iff_of_injective`,
`Subgroup.card_map_of_injective`, `Subgroup.map_equiv_normalizer_eq`, ...).

* `Subgroup.apply_mem_map_equiv_iff`, `Subgroup.map_equiv_zpowers`, `Subgroup.exists_eq_map_equiv`;
* `Subgroup.isMaxSolvable_map_equiv_iff`, `Subgroup.normal_subgroupOf_map_equiv`,
  `Subgroup.isCyclic_map_equiv`: `e` preserves maximal solvability, relative normality, cyclicity;
* `Subgroup.map_map_mulAut`, `Subgroup.map_mulAut_one`, `Subgroup.map_mulAut_inv_of_map_eq`: the
  action of `MulAut G` on subgroups;
* `Subgroup.subgroupOf_map_equivMapOfInjective`: `H ⊓ K`, seen in `K`, transported to `f(K)`;
* `Subgroup.map_conjugateBy`, `conjugateBy_map_equiv`, `comap_conjugateBy`,
  `comap_equiv_conjugateBy`: images and preimages of conjugate subgroups;
  `exists_map_equiv_eq_conjugateBy_iff`: an isomorphism preserves
  and reflects conjugacy of subgroups;
* `MulEquiv.exists_monoidHom_ne_one_iff`, `MulEquiv.commutator_top_eq_top`: having a nontrivial
  homomorphism to a fixed group, and being perfect, are invariant under isomorphism.
-/

namespace Subgroup

variable {G G' : Type*} [Group G] [Group G']

theorem apply_mem_map_equiv_iff (e : G ≃* G') {x : G} {H : Subgroup G} :
    e x ∈ H.map e.toMonoidHom ↔ x ∈ H := by
  rw [mem_map_equiv]; simp

theorem map_equiv_zpowers (e : G ≃* G') (c : G) :
    (zpowers c).map e.toMonoidHom = zpowers (e c) :=
  MonoidHom.map_zpowers e.toMonoidHom c

/-- Every subgroup of `G'` is the image of a subgroup of `G`. -/
theorem exists_eq_map_equiv (e : G ≃* G') (L' : Subgroup G') :
    ∃ L : Subgroup G, L' = L.map e.toMonoidHom := by
  obtain ⟨L, hL⟩ := e.mapSubgroup.surjective L'
  exact ⟨L, hL.symm⟩

theorem isMaxSolvable_map_equiv_iff (e : G ≃* G') (H : Subgroup G) :
    IsMaxSolvable (H.map e.toMonoidHom) ↔ IsMaxSolvable H := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨(isSolvable_map_iff_of_injective e.injective H).1 h1, fun S hHS hS => ?_⟩
    have := h2 (S.map e.toMonoidHom) (map_mono hHS)
      ((isSolvable_map_iff_of_injective e.injective S).2 hS)
    exact (map_injective e.injective).eq_iff.1 this
  · rintro ⟨h1, h2⟩
    refine ⟨(isSolvable_map_iff_of_injective e.injective H).2 h1, fun S hHS hS => ?_⟩
    obtain ⟨S0, rfl⟩ := exists_eq_map_equiv e S
    rw [map_le_map_iff_of_injective e.injective] at hHS
    rw [h2 S0 hHS ((isSolvable_map_iff_of_injective e.injective S0).1 hS)]

/-! ### The action of `MulAut G` on subgroups -/

theorem map_map_mulAut (σ τ : MulAut G) (H : Subgroup G) :
    (H.map τ.toMonoidHom).map σ.toMonoidHom = H.map (σ * τ).toMonoidHom := by
  rw [map_map]
  rfl

theorem map_mulAut_one (H : Subgroup G) : H.map (1 : MulAut G).toMonoidHom = H := by
  ext x
  simp

theorem map_mulAut_inv_of_map_eq {σ : MulAut G} {H H' : Subgroup G}
    (h : H.map σ.toMonoidHom = H') : H'.map σ⁻¹.toMonoidHom = H := by
  rw [← h, map_map_mulAut, inv_mul_cancel, map_mulAut_one]

/-- An isomorphism preserves normality of `A` in `B`. -/
theorem normal_subgroupOf_map_equiv (e : G ≃* G') {A B : Subgroup G}
    (h : (A.subgroupOf B).Normal) :
    ((A.map e.toMonoidHom).subgroupOf (B.map e.toMonoidHom)).Normal := by
  constructor
  rintro ⟨_, ⟨a, ha, rfl⟩⟩ haA ⟨_, ⟨b, hb, rfl⟩⟩
  rw [Subgroup.mem_subgroupOf] at haA ⊢
  obtain ⟨a', ha', hea⟩ := haA
  have ha'a : a' = a := e.injective hea
  subst ha'a
  have := h.conj_mem ⟨a', ha⟩ (by rwa [Subgroup.mem_subgroupOf]) ⟨b, hb⟩
  rw [Subgroup.mem_subgroupOf] at this
  exact ⟨_, this, by simp; rfl⟩

/-- An isomorphism preserves cyclicity of subgroups. -/
theorem isCyclic_map_equiv (e : G ≃* G') {A : Subgroup G} (h : IsCyclic A) :
    IsCyclic (A.map e.toMonoidHom) :=
  isCyclic_of_surjective (A.equivMapOfInjective e.toMonoidHom e.injective).toMonoidHom
    (A.equivMapOfInjective e.toMonoidHom e.injective).surjective

/-- `(H.subgroupOf K)` transported along `K ≃* K.map f`. -/
theorem subgroupOf_map_equivMapOfInjective (f : G' →* G) (hf : Function.Injective f)
    (H K : Subgroup G') :
    (H.subgroupOf K).map (K.equivMapOfInjective f hf).toMonoidHom =
      (H.map f).subgroupOf (K.map f) := by
  ext ⟨x, hx⟩
  obtain ⟨y, hyK, rfl⟩ := hx
  simp only [mem_map, mem_subgroupOf, MulEquiv.coe_toMonoidHom]
  constructor
  · rintro ⟨z, hz, hzx⟩
    have : (z : G') = y := by
      have := congrArg Subtype.val hzx
      exact hf (by simpa [coe_equivMapOfInjective_apply] using this)
    exact ⟨y, this ▸ hz, rfl⟩
  · rintro ⟨z, hz, hzy⟩
    refine ⟨⟨y, hyK⟩, ?_, ?_⟩
    · show y ∈ H
      rw [← hf hzy]
      exact hz
    · rfl

/-- The image of a conjugate subgroup is the conjugate of the image. -/
theorem map_conjugateBy (f : G →* G') (g : G) (H : Subgroup G) :
    (conjugateBy g H).map f = conjugateBy (f g) (H.map f) := by
  unfold conjugateBy
  rw [map_map, map_map]
  congr 1
  ext x
  simp

/-- `e(gHg⁻¹) = e(g) e(H) e(g)⁻¹`, in the `MulEquiv` spelling. -/
theorem conjugateBy_map_equiv (e : G ≃* G') (g : G) (H : Subgroup G) :
    conjugateBy (e g) (H.map e.toMonoidHom) = (conjugateBy g H).map e.toMonoidHom := by
  unfold conjugateBy
  rw [map_map, map_map]
  congr 1
  ext y
  simp

/-- The preimage of a conjugate subgroup under a homomorphism, for a lift `a'` of `a`. -/
theorem comap_conjugateBy (π : G →* G') {a : G'} {a' : G} (ha : π a' = a)
    (H : Subgroup G') :
    (conjugateBy a H).comap π = conjugateBy a' (H.comap π) := by
  ext x
  simp only [mem_comap, mem_conjugateBy, map_mul, map_inv, ha]

/-- The preimage of a conjugate subgroup under an isomorphism. -/
theorem comap_equiv_conjugateBy (e : G ≃* G') (K : Subgroup G') (g : G') :
    (conjugateBy g K).comap e.toMonoidHom = conjugateBy (e.symm g) (K.comap e.toMonoidHom) :=
  comap_conjugateBy e.toMonoidHom (by simp) K

/-- `e(L)` and `e(K)` are conjugate in `G'` iff `L` and `K` are conjugate in `G`. -/
theorem exists_map_equiv_eq_conjugateBy_iff (e : G ≃* G') (L K : Subgroup G) :
    (∃ g' : G', L.map e.toMonoidHom = conjugateBy g' (K.map e.toMonoidHom)) ↔
      ∃ g : G, L = conjugateBy g K := by
  constructor
  · rintro ⟨g', hg⟩
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, (map_injective e.injective).eq_iff] at hg
    exact ⟨g, hg⟩
  · rintro ⟨g, hg⟩
    exact ⟨e g, by rw [conjugateBy_map_equiv, hg]⟩

end Subgroup

namespace MulEquiv

/-- Isomorphic groups have nontrivial homomorphisms to `H` simultaneously. -/
theorem exists_monoidHom_ne_one_iff {A B H : Type*} [Group A] [Group B] [Group H] (e : A ≃* B) :
    (∃ ρ : A →* H, ρ ≠ 1) ↔ (∃ ρ : B →* H, ρ ≠ 1) := by
  constructor
  · rintro ⟨ρ, hρ⟩
    refine ⟨ρ.comp e.symm.toMonoidHom, fun h => hρ ?_⟩
    ext a
    have := DFunLike.congr_fun h (e a)
    simpa using this
  · rintro ⟨ρ, hρ⟩
    refine ⟨ρ.comp e.toMonoidHom, fun h => hρ ?_⟩
    ext b
    have := DFunLike.congr_fun h (e.symm b)
    simpa using this

/-- Perfectness is invariant under isomorphism. -/
theorem commutator_top_eq_top {A B : Type*} [Group A] [Group B] (e : A ≃* B)
    (h : ⁅(⊤ : Subgroup A), (⊤ : Subgroup A)⁆ = ⊤) :
    ⁅(⊤ : Subgroup B), (⊤ : Subgroup B)⁆ = ⊤ := by
  have hs : Function.Surjective (e : A →* B) := e.surjective
  rw [← Subgroup.map_top_of_surjective _ hs, ← Subgroup.map_commutator, h]

end MulEquiv
