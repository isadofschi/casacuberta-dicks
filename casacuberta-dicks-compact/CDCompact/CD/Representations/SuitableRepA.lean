/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.Algebra.Star.UnitaryStarAlgAut
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.Reindex
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# [SC25, Prop. 7.10] (ii)–(v): the notion of a suitable representation

* `CDCompact.matComm S`: the complex matrices commuting with every element of `S`.
* `CDCompact.SuitableSets V E0 E1 A C`: conditions (ii)–(v) of [SC25, Prop. 7.10] in terms of
  the matrix sets `V = ρ(G_{v₁})`, `E0 = ρ(G_{η₀})`, `E1 = ρ(G_{η₁})`; invariant under every
  ⋆-algebra isomorphism of matrix algebras (`SuitableSets.map`), e.g. conjugation by a unitary
  matrix and reindexing.
* `CDCompact.SuitableRep ρ Gv1 Ge0 Ge1 A C`: the same for a unitary representation `ρ` and
  subgroups `Gv1 ⊇ Ge0, Ge1`; `suitableRep_iff` relates the two.
* Invariance: `SuitableRep.conj` (conjugating `ρ`, `A`, `C` by a unitary `Q`) and
  `SuitableRep.conj_subgroups` (conjugating the subgroups by `a ∈ G` and `A`, `C` by `ρ a`).

## Source

[SC25, Prop. 7.10] (ii)–(v): the conditions.
-/

open Matrix

namespace CDCompact

section Sets

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

/-- The complex matrices commuting with every element of `S`. -/
def matComm (S : Set (Matrix ι ι ℂ)) : Submodule ℂ (Matrix ι ι ℂ) where
  carrier := {X | ∀ g ∈ S, Commute X g}
  add_mem' ha hb g hg := (ha g hg).add_left (hb g hg)
  zero_mem' g _ := Commute.zero_left g
  smul_mem' c X hX g hg := (hX g hg).smul_left c

lemma mem_matComm {S : Set (Matrix ι ι ℂ)} {X : Matrix ι ι ℂ} :
    X ∈ matComm S ↔ ∀ g ∈ S, Commute X g := Iff.rfl

/-- Conditions (ii)–(v) of [SC25, Prop. 7.10] for matrix sets `V = ρ(G_{v₁})`,
`E0 = ρ(G_{η₀})`, `E1 = ρ(G_{η₁})` and matrices `A`, `C` (unitary in the applications). -/
structure SuitableSets (V E0 E1 : Set (Matrix ι ι ℂ)) (A C : Matrix ι ι ℂ) : Prop where
  /-- (ii) -/
  dim_lt : Module.finrank ℂ (matComm V) < Module.finrank ℂ (matComm E0)
  /-- (iii) -/
  conj_mem : ∀ X ∈ unitaryGroup ι ℂ, X ∈ matComm E0 → star A * X * A ∈ matComm E1
  /-- (iv) -/
  C_comm : C ∈ matComm E1
  /-- (v) -/
  AC_comm : ∀ X ∈ unitaryGroup ι ℂ, X ∈ matComm V → Commute (A * C) X

/-- `SuitableSets` only depends on the three commutants. -/
theorem SuitableSets.congr {V E0 E1 V' E0' E1' : Set (Matrix ι ι ℂ)} {A C : Matrix ι ι ℂ}
    (h : SuitableSets V E0 E1 A C) (hV : matComm V = matComm V')
    (h0 : matComm E0 = matComm E0') (h1 : matComm E1 = matComm E1') :
    SuitableSets V' E0' E1' A C := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← hV, ← h0]; exact h.dim_lt
  · intro X hX hc
    rw [← h1]; rw [← h0] at hc; exact h.conj_mem X hX hc
  · rw [← h1]; exact h.C_comm
  · intro X hX hc
    rw [← hV] at hc; exact h.AC_comm X hX hc

/-- A ⋆-algebra isomorphism maps commutants to commutants. -/
theorem matComm_map (f : Matrix ι ι ℂ ≃⋆ₐ[ℂ] Matrix κ κ ℂ) (S : Set (Matrix ι ι ℂ)) :
    (matComm S).map (f.toAlgEquiv.toLinearEquiv : Matrix ι ι ℂ →ₗ[ℂ] Matrix κ κ ℂ) =
      matComm (f '' S) := by
  ext Y
  simp only [Submodule.mem_map, LinearEquiv.coe_coe, AlgEquiv.toLinearEquiv_apply,
    StarAlgEquiv.coe_toAlgEquiv, mem_matComm, Set.mem_image, forall_exists_index, and_imp,
    forall_apply_eq_imp_iff₂]
  constructor
  · rintro ⟨X, hX, rfl⟩ g hg
    exact (hX g hg).map f
  · intro hY
    refine ⟨f.symm Y, fun g hg => ?_, f.apply_symm_apply Y⟩
    simpa using (hY g hg).map f.symm

theorem finrank_matComm_map (f : Matrix ι ι ℂ ≃⋆ₐ[ℂ] Matrix κ κ ℂ) (S : Set (Matrix ι ι ℂ)) :
    Module.finrank ℂ (matComm (f '' S)) = Module.finrank ℂ (matComm S) := by
  rw [← matComm_map, LinearEquiv.finrank_map_eq]

/-- **Invariance of (ii)–(v) under ⋆-algebra isomorphisms.** -/
theorem SuitableSets.map (f : Matrix ι ι ℂ ≃⋆ₐ[ℂ] Matrix κ κ ℂ) {V E0 E1 : Set (Matrix ι ι ℂ)}
    {A C : Matrix ι ι ℂ} (h : SuitableSets V E0 E1 A C) :
    SuitableSets (f '' V) (f '' E0) (f '' E1) (f A) (f C) where
  dim_lt := by
    rw [finrank_matComm_map, finrank_matComm_map]
    exact h.dim_lt
  conj_mem X hX hc := by
    have hX0 : f.symm X ∈ unitaryGroup ι ℂ := Unitary.map_mem f.symm hX
    have hc0 : f.symm X ∈ matComm E0 := fun g hg => by
      simpa using (hc (f g) ⟨g, hg, rfl⟩).map f.symm
    rintro _ ⟨g, hg, rfl⟩
    simpa [map_mul, map_star] using (h.conj_mem _ hX0 hc0 g hg).map f
  C_comm := by
    rintro _ ⟨g, hg, rfl⟩
    exact (h.C_comm g hg).map f
  AC_comm X hX hc := by
    have hX0 : f.symm X ∈ unitaryGroup ι ℂ := Unitary.map_mem f.symm hX
    have hc0 : f.symm X ∈ matComm V := fun g hg => by
      simpa using (hc (f g) ⟨g, hg, rfl⟩).map f.symm
    simpa [map_mul] using (h.AC_comm _ hX0 hc0).map f

end Sets

section Rep

variable {G : Type} [Group G] {m : ℕ}

/-- The image `ρ(H)` as a set of matrices. -/
def repImg (ρ : G →* U m) (H : Subgroup G) : Set (Matrix (Fin m) (Fin m) ℂ) :=
  (fun g => (ρ g : Matrix (Fin m) (Fin m) ℂ)) '' (H : Set G)

/-- The complex commutant of `ρ(H)`; its dimension is `dim Cent_{U(m)}(ρ(H))`. -/
abbrev repComm (ρ : G →* U m) (H : Subgroup G) : Submodule ℂ (Matrix (Fin m) (Fin m) ℂ) :=
  matComm (repImg ρ H)

/-- **[SC25, Prop. 7.10] (ii)–(v)** for a unitary representation `ρ`, relative to subgroups
`Gv1 ⊇ Ge0, Ge1`, with `A, C ∈ U(m)`. -/
structure SuitableRep (ρ : G →* U m) (Gv1 Ge0 Ge1 : Subgroup G) (A C : U m) : Prop where
  /-- (ii) `dim Cent(ρ(G_{v₁})) < dim Cent(ρ(G_{η₀}))` -/
  dim_lt : Module.finrank ℂ (repComm ρ Gv1) < Module.finrank ℂ (repComm ρ Ge0)
  /-- (iii) `A⁻¹ Cent(ρ(G_{η₀})) A ⊆ Cent(ρ(G_{η₁}))` -/
  conj_mem : ∀ X : U m, (∀ g ∈ Ge0, Commute X (ρ g)) → ∀ h ∈ Ge1, Commute (A⁻¹ * X * A) (ρ h)
  /-- (iv) `C ∈ Cent(ρ(G_{η₁}))` -/
  C_comm : ∀ h ∈ Ge1, Commute C (ρ h)
  /-- (v) `AC` commutes with `Cent(ρ(G_{v₁}))` -/
  AC_comm : ∀ X : U m, (∀ g ∈ Gv1, Commute X (ρ g)) → Commute (A * C) X

private lemma coe_conj_U (A X : U m) :
    ((A⁻¹ * X * A : U m) : Matrix (Fin m) (Fin m) ℂ) =
      star (A : Matrix (Fin m) (Fin m) ℂ) * (X : Matrix (Fin m) (Fin m) ℂ) * A := by
  rw [← Unitary.star_eq_inv]
  rfl

theorem suitableRep_iff (ρ : G →* U m) (Gv1 Ge0 Ge1 : Subgroup G) (A C : U m) :
    SuitableRep ρ Gv1 Ge0 Ge1 A C ↔
      SuitableSets (repImg ρ Gv1) (repImg ρ Ge0) (repImg ρ Ge1) (A : Matrix (Fin m) (Fin m) ℂ)
        (C : Matrix (Fin m) (Fin m) ℂ) := by
  constructor
  · intro h
    refine ⟨h.dim_lt, ?_, ?_, ?_⟩
    · intro X hX hc
      rw [mem_matComm] at hc ⊢
      rintro _ ⟨g, hg, rfl⟩
      have := h.conj_mem ⟨X, hX⟩
        (fun g' hg' => Submonoid.commute_coe_coe.1 (hc _ ⟨g', hg', rfl⟩)) g hg
      rw [← Submonoid.commute_coe_coe, coe_conj_U] at this
      exact this
    · rw [mem_matComm]
      rintro _ ⟨g, hg, rfl⟩
      exact Submonoid.commute_coe_coe.2 (h.C_comm g hg)
    · intro X hX hc
      rw [mem_matComm] at hc
      exact Submonoid.commute_coe_coe.2
        (h.AC_comm ⟨X, hX⟩ (fun g' hg' => Submonoid.commute_coe_coe.1 (hc _ ⟨g', hg', rfl⟩)))
  · intro h
    refine ⟨h.dim_lt, ?_, ?_, ?_⟩
    · intro X hc g hg
      have h1 : (X : Matrix (Fin m) (Fin m) ℂ) ∈ matComm (repImg ρ Ge0) := by
        rw [mem_matComm]
        rintro _ ⟨g', hg', rfl⟩
        exact Submonoid.commute_coe_coe.2 (hc g' hg')
      have h2 := h.conj_mem X X.2 h1
      rw [mem_matComm] at h2
      rw [← Submonoid.commute_coe_coe, coe_conj_U]
      exact h2 _ ⟨g, hg, rfl⟩
    · intro g hg
      have h2 := h.C_comm
      rw [mem_matComm] at h2
      exact Submonoid.commute_coe_coe.1 (h2 _ ⟨g, hg, rfl⟩)
    · intro X hc
      have h1 : (X : Matrix (Fin m) (Fin m) ℂ) ∈ matComm (repImg ρ Gv1) := by
        rw [mem_matComm]
        rintro _ ⟨g', hg', rfl⟩
        exact Submonoid.commute_coe_coe.2 (hc g' hg')
      exact Submonoid.commute_coe_coe.1 (h.AC_comm X X.2 h1)

/-- Transport of `SuitableRep` along conjugation by a unitary matrix `Q`, at the level of
matrix sets. -/
theorem repImg_conj (Q : U m) {ρ ρ' : G →* U m} (hρ : ∀ g, ρ' g = Q * ρ g * Q⁻¹)
    (H : Subgroup G) :
    repImg ρ' H = (Unitary.conjStarAlgAut ℂ _ Q) '' repImg ρ H := by
  rw [repImg, repImg, Set.image_image]
  refine Set.image_congr fun g _ => ?_
  rw [hρ g, Unitary.conjStarAlgAut_apply]
  rfl

/-- **Conjugation invariance**: if `ρ' = Q ρ Q⁻¹` with `Q` unitary, then `ρ` is suitable with
`A, C` iff `ρ'` is suitable with `Q A Q⁻¹`, `Q C Q⁻¹` (one direction; the other follows by
applying it to `Q⁻¹`). -/
theorem SuitableRep.conj (Q : U m) {ρ ρ' : G →* U m} (hρ : ∀ g, ρ' g = Q * ρ g * Q⁻¹)
    {Gv1 Ge0 Ge1 : Subgroup G} {A C : U m} (h : SuitableRep ρ Gv1 Ge0 Ge1 A C) :
    SuitableRep ρ' Gv1 Ge0 Ge1 (Q * A * Q⁻¹) (Q * C * Q⁻¹) := by
  rw [suitableRep_iff] at h ⊢
  rw [repImg_conj Q hρ, repImg_conj Q hρ, repImg_conj Q hρ]
  exact h.map (Unitary.conjStarAlgAut ℂ _ Q)

theorem suitableRep_conj_iff (Q : U m) {ρ ρ' : G →* U m} (hρ : ∀ g, ρ' g = Q * ρ g * Q⁻¹)
    {Gv1 Ge0 Ge1 : Subgroup G} {A C : U m} :
    SuitableRep ρ' Gv1 Ge0 Ge1 (Q * A * Q⁻¹) (Q * C * Q⁻¹) ↔ SuitableRep ρ Gv1 Ge0 Ge1 A C := by
  refine ⟨fun h => ?_, SuitableRep.conj Q hρ⟩
  have hρ' : ∀ g, ρ g = Q⁻¹ * ρ' g * Q⁻¹⁻¹ := fun g => by rw [hρ g]; group
  have := h.conj Q⁻¹ hρ'
  simpa [mul_assoc] using this

/-- **Invariance under conjugating the subgroups**: replacing `(Gv1, Ge0, Ge1)` by
`(a Gv1 a⁻¹, a Ge0 a⁻¹, a Ge1 a⁻¹)` and `A, C` by `ρ(a) A ρ(a)⁻¹`, `ρ(a) C ρ(a)⁻¹`. -/
theorem SuitableRep.conj_subgroups (ρ : G →* U m) (a : G) {Gv1 Ge0 Ge1 : Subgroup G} {A C : U m}
    (h : SuitableRep ρ Gv1 Ge0 Ge1 A C) :
    SuitableRep ρ (Gv1.map (MulAut.conj a).toMonoidHom) (Ge0.map (MulAut.conj a).toMonoidHom)
      (Ge1.map (MulAut.conj a).toMonoidHom) (ρ a * A * (ρ a)⁻¹) (ρ a * C * (ρ a)⁻¹) := by
  have himg : ∀ H : Subgroup G, repImg ρ (H.map (MulAut.conj a).toMonoidHom) =
      (Unitary.conjStarAlgAut ℂ _ (ρ a)) '' repImg ρ H := by
    intro H
    rw [repImg, repImg, Subgroup.coe_map, Set.image_image, Set.image_image]
    refine Set.image_congr fun g _ => ?_
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, map_mul, map_inv,
      Unitary.conjStarAlgAut_apply]
    rfl
  rw [suitableRep_iff] at h ⊢
  rw [himg, himg, himg]
  exact h.map (Unitary.conjStarAlgAut ℂ _ (ρ a))

/-- Commuting with `ρ(closure S)` is commuting with `ρ(S)`. -/
theorem matComm_repImg_closure (ρ : G →* U m) (S : Set G) :
    matComm (repImg ρ (Subgroup.closure S)) =
      matComm ((fun g => (ρ g : Matrix (Fin m) (Fin m) ℂ)) '' S) := by
  ext X
  simp only [mem_matComm]
  constructor
  · rintro h _ ⟨s, hs, rfl⟩
    exact h _ ⟨s, Subgroup.subset_closure hs, rfl⟩
  · intro h
    let H : Subgroup G :=
      { carrier := {g | Commute X (ρ g : Matrix (Fin m) (Fin m) ℂ)}
        mul_mem' := fun {g g'} hg hg' => by
          change Commute X ((ρ (g * g') : U m) : Matrix (Fin m) (Fin m) ℂ)
          rw [map_mul]
          exact hg.mul_right hg'
        one_mem' := by
          change Commute X ((ρ 1 : U m) : Matrix (Fin m) (Fin m) ℂ)
          rw [map_one]
          exact Commute.one_right X
        inv_mem' := fun {g} hg => by
          change Commute X ((ρ g⁻¹ : U m) : Matrix (Fin m) (Fin m) ℂ)
          rw [map_inv]
          set u : Matrix (Fin m) (Fin m) ℂ := (ρ g : Matrix (Fin m) (Fin m) ℂ)
          have h1 : star u * u = 1 := Unitary.star_mul_self_of_mem (ρ g).2
          have h2 : u * star u = 1 := Unitary.mul_star_self_of_mem (ρ g).2
          have hc : X * u = u * X := hg
          change X * star u = star u * X
          calc X * star u = star u * u * X * star u := by rw [h1, Matrix.one_mul]
            _ = star u * (X * u) * star u := by rw [hc]; simp only [Matrix.mul_assoc]
            _ = star u * X * (u * star u) := by simp only [Matrix.mul_assoc]
            _ = star u * X := by rw [h2, Matrix.mul_one] }
    have hle : Subgroup.closure S ≤ H := (Subgroup.closure_le H).2 fun s hs => h _ ⟨s, hs, rfl⟩
    rintro _ ⟨g, hg, rfl⟩
    exact hle hg

end Rep

end CDCompact
