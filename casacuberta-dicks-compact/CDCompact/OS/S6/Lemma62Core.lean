/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Prop54
import CDCompact.OS.S3.Lemma31
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CDCompact.OS.S1.Defs
import CDCompact.OS.Defs
import CDCompact.OS.Chain.Defs
import CDCompact.Shared.GroupTheory.Solvable

/-!
# [OS02, Lemma 6.2]: the shared core (Prop. 5.4 pulled back along an automorphism)

`pb σ X = σ⁻¹ X`. Proposition 5.4 is applied to `(pb σ A, pb σ B, pb σ N)` where `A, B, N` are the
standard subgroups `G₀, B, N` and `pb σ A` is a maximal member of `F`. Everything about
`A, B, N` is transported along `σ`, so the proofs only use data about the standard subgroups.
-/

open Subgroup (card_conjugateBy conjugateBy isSolvable_conjugateBy mem_conjugateBy)
open CDCompact CDCompact.OS5 CDCompact.Smith

namespace CDCompact.RankOne

variable {G : Type} [Group G]

/-- Pull back along an automorphism: `σ⁻¹ X`. -/
abbrev pb (σ : G ≃* G) (X : Subgroup G) : Subgroup G := X.map σ.symm.toMonoidHom

lemma mem_pb {σ : G ≃* G} {X : Subgroup G} {x : G} : x ∈ pb σ X ↔ σ x ∈ X := by
  simp only [pb]
  rw [Subgroup.mem_map_equiv]
  rfl

lemma pb_inf (σ : G ≃* G) (X Y : Subgroup G) : pb σ (X ⊓ Y) = pb σ X ⊓ pb σ Y := by
  ext x; simp only [Subgroup.mem_inf, mem_pb]

lemma pb_sup (σ : G ≃* G) (X Y : Subgroup G) : pb σ (X ⊔ Y) = pb σ X ⊔ pb σ Y := by
  simp only [pb]; exact Subgroup.map_sup _ _ _

lemma pb_le_iff {σ : G ≃* G} {X Y : Subgroup G} : pb σ X ≤ pb σ Y ↔ X ≤ Y := by
  constructor
  · intro h x hx
    have h1 : σ.symm x ∈ pb σ X := mem_pb.2 (by simpa using hx)
    simpa [mem_pb] using h h1
  · intro h x hx
    exact mem_pb.2 (h (mem_pb.1 hx))

lemma pb_lt_iff {σ : G ≃* G} {X Y : Subgroup G} : pb σ X < pb σ Y ↔ X < Y := by
  simp only [lt_iff_le_not_ge, pb_le_iff]

lemma pb_inj {σ : G ≃* G} {X Y : Subgroup G} (h : pb σ X = pb σ Y) : X = Y :=
  le_antisymm (pb_le_iff.1 h.le) (pb_le_iff.1 h.ge)

lemma pb_map (σ : G ≃* G) (H : Subgroup G) : pb σ (H.map σ.toMonoidHom) = H := by
  ext x; simp [mem_pb, Subgroup.mem_map_equiv]

lemma map_pb (σ : G ≃* G) (H : Subgroup G) : (pb σ H).map σ.toMonoidHom = H := by
  ext x; simp [Subgroup.mem_map_equiv, mem_pb]

lemma card_pb (σ : G ≃* G) (X : Subgroup G) : Nat.card (pb σ X) = Nat.card X :=
  Subgroup.card_map_of_injective σ.symm.injective

lemma index_pb (σ : G ≃* G) (X : Subgroup G) : (pb σ X).index = X.index :=
  Subgroup.index_map_equiv X σ.symm

lemma cj_pb (σ : G ≃* G) (g : G) (X : Subgroup G) :
    conjugateBy g (pb σ X) = pb σ (conjugateBy (σ g) X) := by
  ext x
  simp only [mem_conjugateBy, mem_pb, map_mul, map_inv]
lemma isSolvable_pb (σ : G ≃* G) {X : Subgroup G} (h : Group.IsSolvable X) :
    Group.IsSolvable (pb σ X) :=
  Subgroup.isSolvable_map σ.symm.toMonoidHom h
/-- A separating family contains every solvable subgroup. -/
lemma solvable_mem {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {X : Subgroup G}
    (hX : Group.IsSolvable X) : X ∈ F := by
  obtain ⟨H0, hH0⟩ := hF.nonempty
  have hbot : (⊥ : Subgroup G) ∈ F := hF.le_mem H0 hH0 ⊥ bot_le
  refine hF.ext_mem ⊥ hbot X bot_le (by infer_instance) ?_
  have := hX
  exact Group.isSolvable_of_surjective (f := QuotientGroup.mk' ((⊥ : Subgroup G).subgroupOf X))
    (QuotientGroup.mk'_surjective _)

variable [Finite G]

/-- **Prop. 5.4 data, pulled back.** -/
theorem data54_pull {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (σ : G ≃* G)
    (A B N : Subgroup G)
    (hmax : OSChain.IsMaxIn F (pb σ A)) (hBs : Group.IsSolvable B) (hNs : Group.IsSolvable N)
    (hAn : ¬ Group.IsSolvable A)
    (hlt1 : A ⊓ B ⊓ N < A ⊓ B) (hlt2 : A ⊓ B < A)
    (hd : ∀ g, conjugateBy g A = A → conjugateBy g (A ⊓ B) = A ⊓ B → conjugateBy g (A ⊓ B ⊓ N) = A ⊓ B ⊓ N →
      g ∈ A ⊓ B ⊓ N)
    (hcard : Nat.card (A ⊓ N : Subgroup G) ≠ Nat.card (A ⊓ B : Subgroup G))
    (hmid : ∀ H : Subgroup G, A ⊓ B ⊓ N < H → H < A ⊓ B →
      ¬ ChainCritical F (pb σ H) ∧
        ∀ L ∈ Ls (pb σ A) (pb σ B) (pb σ N), ∀ g, pb σ H ≠ conjugateBy g L)
    (hmid2 : ∀ H : Subgroup G, A ⊓ B < H → H < A → False) :
    Data54 F (pb σ A) (pb σ B) (pb σ N) where
  hF := hF
  hmax := hmax
  hK₂ := solvable_mem hF (isSolvable_pb σ hBs)
  hK₃ := solvable_mem hF (isSolvable_pb σ hNs)
  hnc₂ := fun g h => by
    rw [cj_pb] at h
    have := pb_inj h
    exact hAn (by rw [← this]; exact isSolvable_conjugateBy _ hBs)
  hnc₃ := fun g h => by
    rw [cj_pb] at h
    have := pb_inj h
    exact hAn (by rw [← this]; exact isSolvable_conjugateBy _ hNs)
  hlt₁ := by rw [← pb_inf, ← pb_inf, pb_lt_iff]; exact hlt1
  hlt₂ := by rw [← pb_inf, pb_lt_iff]; exact hlt2
  hc := by
    intro H hH
    have hHe : H = pb σ (H.map σ.toMonoidHom) := (pb_map σ H).symm
    generalize H.map σ.toMonoidHom = H' at hHe
    subst hHe
    constructor
    · rintro ⟨h1, h2⟩
      rw [← pb_inf, ← pb_inf, pb_lt_iff] at h1
      rw [← pb_inf, pb_lt_iff] at h2
      obtain ⟨hnc, hcl⟩ := hmid H' h1 h2
      rcases hH with ⟨-, hHc⟩ | ⟨L, hL, g, hg⟩
      · exact hnc hHc
      · exact hcl L hL g hg.symm
    · rintro ⟨h1, h2⟩
      rw [← pb_inf, pb_lt_iff] at h1
      rw [pb_lt_iff] at h2
      exact hmid2 H' h1 h2
  hd := by
    intro g h1 h2 h3
    simp only [← pb_inf, cj_pb] at h1 h2 h3 ⊢
    exact mem_pb.2 (hd (σ g) (pb_inj h1) (pb_inj h2) (pb_inj h3))
  he := by
    rintro ⟨g, h1, h2, h3⟩
    simp only [← pb_inf, cj_pb] at h2
    exact hcard (by
      have := pb_inj h2
      rw [← this, card_conjugateBy])

end CDCompact.RankOne
