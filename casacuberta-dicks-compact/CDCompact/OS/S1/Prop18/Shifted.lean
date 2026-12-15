/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Graph
import CDCompact.OS.S0.NerveLemma01Generic

/-!
# Graphs as shifted based complexes; the nerve lemma for coverings by subtrees

A graph `(V, E, src, tgt)` gives a shifted augmented based complex `gS`, with degrees
`∅, pt, V, E, ∅, …`. Subgraphs `(Vs, Es)` give cell families `gC`. A subtree is exact in every
degree (`SubTree.exactAt`).

`inj_union_of_nerve` is the use of the nerve lemma in [OS02, Prop. 1.8] (`d = 1`). Take a covering
of `(⋃ Vf α, ⋃ Ef α)` by subtrees, antitone in a poset `ι`, with a largest index for each cell. If
`H₁(Δ(ι)) = 0`, then the union has `H₁ = 0`: `∂` is injective on its edges.
-/

open Finsupp CDCompact.Tree CDCompact.Smith Set

namespace CDCompact.Graph

variable {V E : Type} (src tgt : E → V)

/-- Shifted cells of a graph. -/
abbrev gS (V E : Type) : ℕ → Type
  | 0 => PEmpty
  | 1 => PUnit
  | 2 => V
  | 3 => E
  | _ + 4 => PEmpty

/-- The augmented incidence differential, shifted. -/
noncomputable abbrev gd : ∀ m, (gS V E (m + 1) →₀ ℤ) →ₗ[ℤ] (gS V E m →₀ ℤ)
  | 0 => 0
  | 1 => linearCombination ℤ (fun _ => single PUnit.unit 1)
  | 2 => bd src tgt
  | _ + 3 => 0

lemma gd_one_apply (z : V →₀ ℤ) : gd (V := V) src tgt 1 z = single PUnit.unit (aug z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, hx, hy, map_add, single_add]
  | single v n => simp [aug]

lemma gd_gd : ∀ n (x : gS V E (n + 2) →₀ ℤ), gd src tgt n (gd src tgt (n + 1) x) = 0
  | 0, _ => rfl
  | 1, x => by
    change gd src tgt 1 (bd src tgt x) = 0
    rw [gd_one_apply, aug_bd, single_zero]
  | 2, _ => by change bd src tgt 0 = 0; rw [map_zero]
  | _ + 3, _ => by simp

/-- The cells of a subgraph. -/
def gC (Vs : Set V) (Es : Set E) : ∀ m, Set (gS V E m)
  | 0 => univ
  | 1 => univ
  | 2 => Vs
  | 3 => Es
  | _ + 4 => univ

lemma eq_zero_of_isEmpty {α : Type*} [IsEmpty α] (z : α →₀ ℤ) : z = 0 := by
  ext a; exact isEmptyElim a

variable {src tgt}

/-- A subtree is exact in every degree. -/
theorem SubTree.exactAt {Vs : Set V} {Es : Set E} (ht : SubTree src tgt Vs Es) (m : ℕ) :
    ExactAt (gd src tgt) (fun n => supported ℤ ℤ (gC Vs Es n)) m := by
  intro z hz hdz
  match m, z, hz, hdz with
  | 0, z, _, _ =>
    obtain ⟨v, hv⟩ := ht.nonempty
    refine ⟨single v (z PUnit.unit), single_mem_supported ℤ _ hv, ?_⟩
    change gd src tgt 1 (single v (z PUnit.unit)) = z
    rw [gd_one_apply, aug_single]
    ext; simp
  | 1, z, hz, hdz =>
    change gd src tgt 1 z = 0 at hdz
    rw [gd_one_apply, single_eq_zero] at hdz
    obtain ⟨c, hc, hbd⟩ := ht.conn z hz hdz
    exact ⟨c, hc, hbd⟩
  | 2, z, hz, hdz =>
    refine ⟨0, zero_mem _, ?_⟩
    change (0 : (gS V E 4 →₀ ℤ) →ₗ[ℤ] (E →₀ ℤ)) 0 = z
    rw [LinearMap.zero_apply]
    exact (ht.inj z hz hdz).symm
  | k + 3, z, _, _ =>
    refine ⟨0, zero_mem _, ?_⟩
    rw [map_zero]
    exact (eq_zero_of_isEmpty (α := PEmpty) z).symm

/-- Exactness in degree `2` is injectivity of `∂` on edges. -/
lemma inj_of_exactAt_two {Es : Set E} {Vs : Set V}
    (h : ExactAt (gd src tgt) (fun n => supported ℤ ℤ (gC Vs Es n)) 2) :
    ∀ c ∈ supported ℤ ℤ Es, bd src tgt c = 0 → c = 0 := by
  intro c hc hc0
  obtain ⟨w, -, hw⟩ := h c hc hc0
  rw [← hw]; rfl

/-- **The nerve lemma for coverings by subtrees.** -/
theorem inj_union_of_nerve {ι : Type} [PartialOrder ι] [Nonempty ι] (Vf : ι → Set V)
    (Ef : ι → Set E) (hantiV : ∀ {α β : ι}, α ≤ β → Vf β ⊆ Vf α)
    (hantiE : ∀ {α β : ι}, α ≤ β → Ef β ⊆ Ef α) (hcl : ∀ α, Closed src tgt (Vf α) (Ef α))
    (hmaxV : ∀ α, ∀ v ∈ Vf α, ∃ γ, v ∈ Vf γ ∧ ∀ β, v ∈ Vf β → β ≤ γ)
    (hmaxE : ∀ α, ∀ e ∈ Ef α, ∃ γ, e ∈ Ef γ ∧ ∀ β, e ∈ Ef β → β ≤ γ)
    (htree : ∀ α, SubTree src tgt (Vf α) (Ef α))
    (hΔ : ExactAt (C := fun n => Nerve.oS ι n →₀ ℤ) (Nerve.od ι) (fun _ => ⊤) 2) :
    ∀ c ∈ supported ℤ ℤ (⋃ α, Ef α), bd src tgt c = 0 → c = 0 := by
  let Ec : ι → ∀ m, Set (gS V E m) := fun α => gC (Vf α) (Ef α)
  have hE : Nerve.GNerveCover (gd src tgt) Ec :=
    { anti := fun {α β} h m => by
        match m with
        | 0 => exact subset_univ _
        | 1 => exact subset_univ _
        | 2 => exact hantiV h
        | 3 => exact hantiE h
        | _ + 4 => exact subset_univ _
      one := fun _ => rfl
      closed := fun α m σ hσ => by
        match m, σ, hσ with
        | 0, _, _ => exact (mem_supported ℤ _).mpr fun s _ => isEmptyElim (α := PEmpty) s
        | 1, _, _ =>
          rw [show Ec α 1 = univ from rfl, supported_univ]; exact Submodule.mem_top
        | 2, e, he =>
          change bd src tgt (single e 1) ∈ supported ℤ ℤ (Vf α)
          rw [bd_single, one_smul]
          exact sub_mem (single_mem_supported ℤ 1 (hcl α e he).2)
            (single_mem_supported ℤ 1 (hcl α e he).1)
        | k + 3, _, _ =>
          change (0 : (gS V E (k + 4) →₀ ℤ) →ₗ[ℤ] _) _ ∈ _
          rw [LinearMap.zero_apply]; exact zero_mem _
      max := fun n s hs => by
        obtain ⟨_, ⟨α, rfl⟩, hα⟩ := hs
        match n, s, hα with
        | 0, v, hv => exact hmaxV α v hv
        | 1, e, he => exact hmaxE α e he
        | _ + 2, s, _ => exact isEmptyElim (α := PEmpty) s
      acyc := fun α m => (htree α).exactAt m }
  have h := Nerve.exactAt_gnerve_rev (inferInstanceAs (IsEmpty PEmpty)) (gd_gd src tgt) hE 2 hΔ
  intro c hc hc0
  obtain ⟨w, -, hw⟩ := h c (by
    change c ∈ supported ℤ ℤ (⋃ α, Ec α 3)
    exact hc) hc0
  rw [← hw]; rfl

end CDCompact.Graph
