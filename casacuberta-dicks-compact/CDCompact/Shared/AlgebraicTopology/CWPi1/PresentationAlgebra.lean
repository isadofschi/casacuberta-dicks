/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic

/-!
# Bookkeeping for presentations of the form `(G ∗ F(S)) ⧸ ⟨⟨w⟩⟩`

A presentation of a group `P` relative to `G` is recorded as a surjective homomorphism
`Φ : G ∗ FreeGroup S →* P` whose kernel is the normal closure of the range of `w : R → G ∗ F(S)`.
This file proves the two update steps used when cells are attached one at a time:

* `MonoidHom.surjective_edgeExt`, `MonoidHom.ker_edgeExt`: adding a free generator. If `Φ`
  presents `P`, then `Φ.edgeExt : G ∗ F(Option S) →* P ∗ F(Unit)`, which sends `none` to the new
  generator, presents `P ∗ F(Unit)` with the relators `w` pushed along `S ↪ Option S`.
* `MonoidHom.ker_comp_of_ker_eq_normalClosure`: adding a relator. If `π : P →* Q` is surjective
  with kernel the normal closure of `Φ r`, then `π ∘ Φ` presents `Q` with the relators
  `Option.elim' r w`.
-/

open Monoid Function

namespace MonoidHom

variable {G P : Type*} [Group G] [Group P] {S R : Type*}

/-- The inclusion `G ∗ F(S) →* G ∗ F(Option S)`. -/
def coprodOptionInclusion (G : Type*) [Group G] (S : Type*) :
    Coprod G (FreeGroup S) →* Coprod G (FreeGroup (Option S)) :=
  Coprod.map (MonoidHom.id G) (FreeGroup.map some)

/-- Extending `Φ : G ∗ F(S) →* P` by a free generator: `G ∗ F(Option S) →* P ∗ F(Unit)`,
sending `none` to the generator of `F(Unit)`. -/
def edgeExt (Φ : Coprod G (FreeGroup S) →* P) :
    Coprod G (FreeGroup (Option S)) →* Coprod P (FreeGroup Unit) :=
  Coprod.lift (Coprod.inl.comp (Φ.comp Coprod.inl))
    (FreeGroup.lift fun o ↦ Option.elim o (Coprod.inr (FreeGroup.of ()))
      fun s ↦ Coprod.inl (Φ (Coprod.inr (FreeGroup.of s))))

theorem edgeExt_comp_coprodOptionInclusion (Φ : Coprod G (FreeGroup S) →* P) :
    (Φ.edgeExt).comp (coprodOptionInclusion G S) = Coprod.inl.comp Φ := by
  apply Coprod.hom_ext
  · ext g
    simp [edgeExt, coprodOptionInclusion]
  · apply FreeGroup.ext_hom
    intro s
    simp [edgeExt, coprodOptionInclusion]

theorem edgeExt_inl (Φ : Coprod G (FreeGroup S) →* P) (g : G) :
    Φ.edgeExt (Coprod.inl g) = Coprod.inl (Φ (Coprod.inl g)) := by
  simp [edgeExt]

theorem edgeExt_inr_none (Φ : Coprod G (FreeGroup S) →* P) :
    Φ.edgeExt (Coprod.inr (FreeGroup.of none)) = Coprod.inr (FreeGroup.of ()) := by
  simp [edgeExt]

theorem surjective_edgeExt (Φ : Coprod G (FreeGroup S) →* P) (hΦ : Surjective Φ) :
    Surjective Φ.edgeExt := by
  rw [← MonoidHom.range_eq_top]
  refine eq_top_iff.2 fun x (_ : x ∈ (⊤ : Subgroup _)) ↦ ?_
  clear ‹x ∈ (⊤ : Subgroup _)›
  induction x using Coprod.induction_on with
  | inl p =>
    obtain ⟨h, rfl⟩ := hΦ p
    exact ⟨coprodOptionInclusion G S h,
      DFunLike.congr_fun (edgeExt_comp_coprodOptionInclusion Φ) h⟩
  | inr n =>
    induction n using FreeGroup.induction_on with
    | one => simpa using one_mem Φ.edgeExt.range
    | of u => exact ⟨Coprod.inr (FreeGroup.of none), by simpa using edgeExt_inr_none Φ⟩
    | inv_of u hu =>
      rw [map_inv]
      exact inv_mem hu
    | mul a b ha hb =>
      rw [map_mul]
      exact mul_mem ha hb
  | mul x y hx hy => exact mul_mem hx hy

theorem ker_edgeExt (Φ : Coprod G (FreeGroup S) →* P) (hΦ : Surjective Φ)
    (w : R → Coprod G (FreeGroup S)) (hker : Φ.ker = Subgroup.normalClosure (Set.range w)) :
    (Φ.edgeExt).ker = Subgroup.normalClosure (Set.range (coprodOptionInclusion G S ∘ w)) := by
  set N' := Subgroup.normalClosure (Set.range (coprodOptionInclusion G S ∘ w))
  have hι := edgeExt_comp_coprodOptionInclusion Φ
  refine le_antisymm ?_ (Subgroup.normalClosure_le_normal ?_)
  · -- A left inverse modulo `N'`.
    have hle : Φ.ker ≤ N'.comap (coprodOptionInclusion G S) := by
      rw [hker]
      refine Subgroup.normalClosure_le_normal ?_
      rintro _ ⟨r, rfl⟩
      exact Subgroup.subset_normalClosure ⟨r, rfl⟩
    let β : P →* Coprod G (FreeGroup (Option S)) ⧸ N' :=
      (QuotientGroup.map Φ.ker N' (coprodOptionInclusion G S) hle).comp
        (QuotientGroup.quotientKerEquivOfSurjective Φ hΦ).symm.toMonoidHom
    have hβ (x : Coprod G (FreeGroup S)) :
        β (Φ x) = QuotientGroup.mk (coprodOptionInclusion G S x) := by
      have : (QuotientGroup.quotientKerEquivOfSurjective Φ hΦ).symm (Φ x) = QuotientGroup.mk x :=
        (MulEquiv.symm_apply_eq _).2 rfl
      simp only [β, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, this, QuotientGroup.map_mk]
    let bwd : Coprod P (FreeGroup Unit) →* Coprod G (FreeGroup (Option S)) ⧸ N' :=
      Coprod.lift β (FreeGroup.lift fun _ ↦ QuotientGroup.mk (Coprod.inr (FreeGroup.of none)))
    have hbwd : bwd.comp Φ.edgeExt = QuotientGroup.mk' N' := by
      apply Coprod.hom_ext
      · ext g
        simp only [MonoidHom.comp_apply, edgeExt_inl, bwd, Coprod.lift_apply_inl, hβ,
          QuotientGroup.mk'_apply]
        rfl
      · apply FreeGroup.ext_hom
        rintro (_ | s)
        · simp [bwd, edgeExt]
        · simp only [MonoidHom.comp_apply, edgeExt, Coprod.lift_apply_inr, FreeGroup.lift_apply_of,
            Option.elim_some, bwd, Coprod.lift_apply_inl, hβ, QuotientGroup.mk'_apply]
          rfl
    intro x hx
    have := DFunLike.congr_fun hbwd x
    rw [MonoidHom.comp_apply, (MonoidHom.mem_ker).1 hx, map_one, QuotientGroup.mk'_apply,
      eq_comm, QuotientGroup.eq_one_iff] at this
    exact this
  · rintro _ ⟨r, rfl⟩
    have hr : w r ∈ Φ.ker := hker ▸ Subgroup.subset_normalClosure ⟨r, rfl⟩
    rw [SetLike.mem_coe, MonoidHom.mem_ker, Function.comp_apply,
      ← MonoidHom.comp_apply, hι, MonoidHom.comp_apply, (MonoidHom.mem_ker).1 hr, map_one]

/-- **Adding a relator.** -/
theorem ker_comp_of_ker_eq_normalClosure {H Q : Type*} [Group H] [Group Q] (Φ : H →* P)
    (hΦ : Surjective Φ) (w : R → H) (hker : Φ.ker = Subgroup.normalClosure (Set.range w))
    (r : H) (π : P →* Q) (hπ : π.ker = Subgroup.normalClosure {Φ r}) :
    (π.comp Φ).ker = Subgroup.normalClosure (Set.range (fun o : Option R ↦ Option.elim o r w)) := by
  rw [← MonoidHom.comap_ker, hπ, ← Set.image_singleton, ← Subgroup.map_normalClosure _ _ hΦ,
    Subgroup.comap_map_eq, hker, ← Subgroup.normalClosure_union]
  congr 1
  ext x
  constructor
  · rintro (rfl | ⟨r', rfl⟩)
    · exact ⟨none, rfl⟩
    · exact ⟨some r', rfl⟩
  · rintro ⟨(_ | r'), rfl⟩
    · exact .inl rfl
    · exact .inr ⟨r', rfl⟩

end MonoidHom
