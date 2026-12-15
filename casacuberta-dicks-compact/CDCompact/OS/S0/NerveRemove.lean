/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.OrderComplex.VertexCarrier

/-!
# Removing elements from a poset ([OS02, Lemma 0.4], homology form)

`qisoAt_remove`: let `a ∈ S`, and suppose `Δ(S_{>a})` is acyclic. Then the inclusion
`Δ(S ∖ {a}) ⊆ Δ(S)` is a homology equivalence. The retraction `r : Δ(S) → Δ(S ∖ {a})` is
carried by `σ ↦ Δ(T σ)`, where:
* if `a ∉ σ`, then `T σ` is the set of vertices of `σ`;
* if `a ∈ σ`, then `T σ = {x ∈ σ | x < a} ∪ S_{>a}`, which is a cone on `σ₀` when `σ₀ < a`, and
  is `S_{>a}` otherwise.

Two more carriers give the homotopies `r ∘ i ≃ id` and `i ∘ r ≃ id`.

`qisoAt_of_upper` iterates this, removing minimal elements first: if `Δ(S_{>a})` is acyclic for
every `a ∈ S ∖ S'`, then `Δ(S') ⊆ Δ(S)` is a homology equivalence.
-/

open Finsupp Set CDCompact.Smith

namespace CDCompact.Nerve

variable {α : Type} [PartialOrder α]

open Classical in
/-- The carrier set of the retraction. -/
noncomputable def tset (S : Set α) (a : α) {n : ℕ} (σ : Chain α n) : Set α :=
  if a ∈ verts σ then {x | x ∈ verts σ ∧ x < a} ∪ {x | x ∈ S ∧ a < x} else verts σ

lemma tset_mono (S : Set α) (a : α) {n : ℕ} (σ : Chain α (n + 1)) (hσS : ∀ k, σ.1 k ∈ S)
    (i : Fin (n + 2)) : tset S a (σ.face i) ⊆ tset S a σ := by
  classical
  have hsub := verts_face_subset σ i
  unfold tset
  by_cases hτ : a ∈ verts (σ.face i)
  · rw [if_pos hτ, if_pos (hsub hτ)]
    exact union_subset_union (fun x hx => ⟨hsub hx.1, hx.2⟩) subset_rfl
  · rw [if_neg hτ]
    by_cases hσ : a ∈ verts σ
    · rw [if_pos hσ]
      intro x hx
      rcases comparable_of_mem_verts σ (hsub hx) hσ with h | h | h
      · exact Or.inl ⟨hsub hx, h⟩
      · exact absurd (h ▸ hx) hτ
      · obtain ⟨k, rfl⟩ := hsub hx
        exact Or.inr ⟨hσS k, h⟩
    · rw [if_neg hσ]; exact hsub

lemma tset_subset (S : Set α) (a : α) {n : ℕ} (σ : Chain α n) (hσS : ∀ k, σ.1 k ∈ S) :
    tset S a σ ⊆ S \ {a} := by
  classical
  unfold tset
  split_ifs with h
  · rintro x (⟨⟨k, rfl⟩, hx⟩ | ⟨hxS, hx⟩)
    · exact ⟨hσS k, hx.ne⟩
    · exact ⟨hxS, hx.ne'⟩
  · rintro _ ⟨k, rfl⟩
    exact ⟨hσS k, fun he => h ⟨k, he⟩⟩

lemma least_tset (S : Set α) (a : α) {n : ℕ} (σ : Chain α n) {x : α} (hx : x ∈ tset S a σ ∪ verts σ) :
    σ.1 0 ≤ x := by
  classical
  unfold tset at hx
  split_ifs at hx with h
  · rcases hx with (⟨hv, -⟩ | ⟨-, hax⟩) | hv
    · exact le_of_mem_verts σ hv
    · exact (le_of_mem_verts σ h).trans hax.le
    · exact le_of_mem_verts σ hv
  · rcases hx with hv | hv <;> exact le_of_mem_verts σ hv

/-! ### Removing one element -/

section One

variable (S : Set α) (a : α)
  (hup : ∀ m, ExactAt (od α) (fun n => supported ℤ ℤ (inP {x | x ∈ S ∧ a < x} n)) m)

lemma exact_tset (n : ℕ) (σ : Chain α n) (m : ℕ) :
    ExactAt (od α) (fun j => supported ℤ ℤ (inP (tset S a σ ∪ verts σ) j)) m :=
  exactAt_cone (a := σ.1 0) (Or.inr ⟨0, rfl⟩) (fun x hx => least_tset S a σ hx) m

include hup in
lemma exact_tset' (n : ℕ) (σ : Chain α n) (m : ℕ) :
    ExactAt (od α) (fun j => supported ℤ ℤ (inP (tset S a σ) j)) m := by
  classical
  by_cases h : a ∈ verts σ
  · by_cases h0 : σ.1 0 < a
    · refine exactAt_cone (a := σ.1 0) ?_ (fun x hx => least_tset S a σ (Or.inl hx)) m
      unfold tset; rw [if_pos h]; exact Or.inl ⟨⟨0, rfl⟩, h0⟩
    · have he : tset S a σ = {x | x ∈ S ∧ a < x} := by
        unfold tset; rw [if_pos h]
        refine union_eq_right.mpr fun x hx => absurd ((le_of_mem_verts σ hx.1).trans_lt hx.2) ?_
        intro h'
        exact h0 (lt_of_le_of_ne (le_of_mem_verts σ h) fun he => by
          rw [he] at h'; exact lt_irrefl _ h')
      rw [he]; exact hup m
  · have he : tset S a σ = verts σ := by unfold tset; rw [if_neg h]
    rw [he]
    exact exactAt_cone (a := σ.1 0) (show σ.1 0 ∈ verts σ from ⟨0, rfl⟩) (fun x hx => le_of_mem_verts σ hx) m

include hup in
/-- **Removing one element** ([OS02, Lemma 0.4], one step, homology form). -/
theorem qisoAt_remove (m : ℕ) :
    QIsoAt (od α) (od α) (fun n => supported ℤ ℤ (inP (S \ {a}) n))
      (fun n => supported ℤ ℤ (inP S n)) (fun _ => LinearMap.id) m := by
  classical
  have hT0 : IsEmpty (oS α 0) := inferInstanceAs (IsEmpty PEmpty)
  let Kr := mkCarrier S (fun _ σ => tset S a σ) (fun n σ _ m => exact_tset' S a hup n σ m)
    (fun n σ hσ i => tset_mono S a σ hσ i)
  obtain ⟨r, hr1⟩ := Kr.exists_carriedMap hT0 LinearMap.id
    (fun σ _ => by change _ ∈ ptCarrier (oS α) 1; simp [ptCarrier])
  have hall : ∀ n (x : oS α n →₀ ℤ), x ∈ supported ℤ ℤ (inP (Set.univ : Set α) n) → True :=
    fun _ _ _ => trivial
  -- `r` lands in `Δ(S ∖ {a})`
  have hrS : ∀ n, ∀ x ∈ supported ℤ ℤ (inP S n), r.f n x ∈ supported ℤ ℤ (inP (S \ {a}) n) := by
    intro n x hx
    refine map_mem_of_supported (r.f n) _ (fun σ hσ => ?_) x hx
    match n, σ, hσ with
    | 0, σ, _ => exact isEmptyElim (α := PEmpty) σ
    | 1, _, _ => change _ ∈ supported ℤ ℤ univ; rw [supported_univ]; exact Submodule.mem_top
    | k + 2, σ, hσ =>
      have := r.carries (k + 2) σ hσ
      exact supported_mono (inP_mono (tset_subset S a σ hσ) (k + 2)) this
  -- homotopy on `Δ(S ∖ {a})`
  let K1 := mkCarrier (S \ {a}) (fun _ σ => verts σ)
    (fun n σ _ m => exactAt_cone (a := σ.1 0) (show σ.1 0 ∈ verts σ from ⟨0, rfl⟩) (fun x hx => le_of_mem_verts σ hx) m)
    (fun n σ _ i => verts_face_subset σ i)
  have htv : ∀ {n} (σ : Chain α n), (∀ k, σ.1 k ∈ S \ {a}) → tset S a σ = verts σ := by
    intro n σ hσ
    unfold tset
    rw [if_neg]
    rintro ⟨k, hk⟩; exact (hσ k).2 hk
  let idMap1 : K1.CarriedMap :=
    { f := fun _ => LinearMap.id
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, _ => change _ ∈ ptCarrier (oS α) 1; simp [ptCarrier]
        | n + 2, σ => exact single_mem_supported ℤ 1 fun k => (⟨k, rfl⟩ : σ.1 k ∈ verts σ)
      chain := fun n x _ => rfl }
  let rMap1 : K1.CarriedMap :=
    { f := r.f
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, σ => exact r.carries 1 σ trivial
        | n + 2, σ =>
          have := r.carries (n + 2) σ (fun k => (hσ k).1)
          change _ ∈ supported ℤ ℤ (inP (tset S a σ) (n + 2)) at this
          rw [htv σ hσ] at this
          exact this
      chain := fun n x hx => r.chain n x (supported_mono (inP_mono sdiff_subset (n + 1)) hx) }
  obtain ⟨hA, hAc, hAid⟩ := Carrier.exists_homotopy idMap1 rMap1 (fun x _ => by
    change x = r.f 1 x; rw [hr1]; rfl)
  -- homotopy on `Δ(S)`
  let K2 := mkCarrier S (fun _ σ => tset S a σ ∪ verts σ) (fun n σ _ m => exact_tset S a n σ m)
    (fun n σ hσ i => union_subset_union (tset_mono S a σ hσ i) (verts_face_subset σ i))
  let idMap2 : K2.CarriedMap :=
    { f := fun _ => LinearMap.id
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, _ => change _ ∈ ptCarrier (oS α) 1; simp [ptCarrier]
        | n + 2, σ =>
          exact single_mem_supported ℤ 1 fun k => (Or.inr ⟨k, rfl⟩ : σ.1 k ∈ tset S a σ ∪ verts σ)
      chain := fun n x _ => rfl }
  let rMap2 : K2.CarriedMap :=
    { f := r.f
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, σ => exact r.carries 1 σ hσ
        | n + 2, σ =>
          exact supported_mono (inP_mono subset_union_left (n + 2)) (r.carries (n + 2) σ hσ)
      chain := fun n x hx => r.chain n x hx }
  obtain ⟨hB, hBc, hBid⟩ := Carrier.exists_homotopy idMap2 rMap2 (fun x _ => by
    change x = r.f 1 x; rw [hr1]; rfl)
  refine qisoAt_of_homotopy m (fun _ => LinearMap.id) r.f hA hB
    (fun z hz => hrS _ z hz) (fun w hw => hrS _ w hw)
    (fun z hz => r.chain m z hz) (fun w hw => r.chain (m + 1) w hw) ?_ ?_
    (fun x hx => hAid m x hx) (fun z hz => hBid m z hz)
  · exact carr_to _ (S \ {a}) (S \ {a}) (fun n σ hσ => fun y hy => by
      obtain ⟨j, rfl⟩ := hy; exact hσ j) hA (fun n σ hσ => hAc n σ hσ) m
  · exact carr_to _ S S (fun n σ hσ => union_subset (fun y hy => (tset_subset S a σ hσ hy).1)
      (fun y hy => by obtain ⟨j, rfl⟩ := hy; exact hσ j)) hB (fun n σ hσ => hBc n σ hσ) m

end One

end CDCompact.Nerve

namespace CDCompact.Nerve

variable {α : Type} [PartialOrder α]

/-- **[OS02, Lemma 0.4], homology form.** Let `S' ⊆ S` with `S ∖ S'` finite. If `Δ(S_{>a})` is
acyclic for every `a ∈ S ∖ S'`, then `Δ(S') ⊆ Δ(S)` is a homology equivalence. -/
theorem qisoAt_of_upper : ∀ (k : ℕ) (S' S : Set α), S' ⊆ S → (S \ S').Finite →
    (S \ S').ncard = k →
    (∀ a ∈ S \ S', ∀ m, ExactAt (od α) (fun n => supported ℤ ℤ (inP {x | x ∈ S ∧ a < x} n)) m) →
    ∀ m, QIsoAt (od α) (od α) (fun n => supported ℤ ℤ (inP S' n))
      (fun n => supported ℤ ℤ (inP S n)) (fun _ => LinearMap.id) m := by
  intro k
  induction k with
  | zero =>
    intro S' S hsub hfin hk _ m
    have : S = S' := by
      have := (Set.ncard_eq_zero hfin).mp hk
      exact Subset.antisymm (Set.diff_eq_empty.mp this) hsub
    subst this
    exact qisoAt_refl m
  | succ k ih =>
    intro S' S hsub hfin hk hup m
    have hne : (S \ S').Nonempty := by
      rw [Set.nonempty_iff_ne_empty]; intro h; rw [h, Set.ncard_empty] at hk; omega
    obtain ⟨a, ha⟩ := hfin.exists_minimal hne
    have haS : a ∈ S \ S' := ha.1
    set S₁ := S \ {a}
    have hsub₁ : S' ⊆ S₁ := fun x hx => ⟨hsub hx, fun he => haS.2 (he ▸ hx)⟩
    have hdiff : S₁ \ S' = (S \ S') \ {a} := by
      ext x; simp only [S₁, mem_diff, mem_singleton_iff]; tauto
    have hfin₁ : (S₁ \ S').Finite := hdiff ▸ hfin.diff
    have hk₁ : (S₁ \ S').ncard = k := by
      rw [hdiff, Set.ncard_sdiff_singleton_of_mem haS, hk]; rfl
    have hup₁ : ∀ b ∈ S₁ \ S', ∀ m,
        ExactAt (od α) (fun n => supported ℤ ℤ (inP {x | x ∈ S₁ ∧ b < x} n)) m := by
      intro b hb m
      have hbS : b ∈ S \ S' := ⟨hb.1.1, hb.2⟩
      have heq : {x | x ∈ S₁ ∧ b < x} = {x | x ∈ S ∧ b < x} := by
        ext x
        constructor
        · rintro ⟨hx, hbx⟩; exact ⟨hx.1, hbx⟩
        · rintro ⟨hx, hbx⟩
          refine ⟨⟨hx, fun he => ?_⟩, hbx⟩
          subst he
          exact hb.1.2 (le_antisymm (ha.2 hbS hbx.le) hbx.le).symm
      rw [heq]; exact hup b hbS m
    have h1 := ih S' S₁ hsub₁ hfin₁ hk₁ hup₁ m
    have h2 := qisoAt_remove S a (hup a haS) m
    exact qisoAt_trans_id (supported_mono (inP_mono hsub₁ (m + 1)))
      (supported_mono (inP_mono sdiff_subset (m + 2))) h1 h2

end CDCompact.Nerve
