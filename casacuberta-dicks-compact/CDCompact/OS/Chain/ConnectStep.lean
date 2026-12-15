/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.StepD2
import CDCompact.Shared.GroupTheory.GroupAction.Quotient

/-!
# The connecting step before the `d = 2` step

`attachConnect K H v₀` attaches one orbit `G/H` of edges from `v₀` to each `H`-fixed vertex `u`.
* `d3_edges`: attaching edges does not change boundaries of `2`-cells.
* `exactAt3_edges`: no `2`-cycles are created.
* `paths_connect`: the new edge `(H·1, u)` is an `H`-fixed path from `v₀` to `u`, so the `H`-fixed
  graph of `attachConnect K H v₀` is connected from `v₀`.
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

namespace CDCompact.OSChain

variable {G : Type} [Group G]

section Edges

variable (K : CombComplex G) (H : Subgroup G) (ι : Type) (a b : ι → K.V)
  (ha : ∀ i, ∀ h ∈ H, h • a i = a i) (hb : ∀ i, ∀ h ∈ H, h • b i = b i)

/-- Attaching edges does not change boundaries of `2`-cells. -/
lemma d3_edges (v : K.F →₀ ℤ) :
    (attachEdges K H ι a b ha hb).perm.d 3 v = mapDomain Sum.inl (K.perm.d 3 v) := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, hx, hy, map_add, mapDomain_add]
  | single σ n =>
    show (attachEdges K H ι a b ha hb).d 3 (single σ n) = mapDomain Sum.inl (K.d 3 (single σ n))
    rw [CombComplex.d_three_single, CombComplex.d_three_single, mapDomain_smul]
    congr 1
    exact walkChain_map' _ _

/-- Attaching edges creates no `2`-cycles. -/
lemma exactAt3_edges
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3) :
    ExactAt (attachEdges K H ι a b ha hb).perm.d
      (fun n => supported ℤ ℤ ((attachEdges K H ι a b ha hb).perm.FixOf (H : Set G) n)) 3 := by
  intro z hz hdz
  have hdz' : K.perm.d 3 z = 0 := by
    have := hdz
    rw [show (attachEdges K H ι a b ha hb).perm.d 3 z = mapDomain Sum.inl (K.perm.d 3 z) from
      d3_edges K H ι a b ha hb z] at this
    exact mapDomain_injective Sum.inl_injective (by rw [this, mapDomain_zero])
  obtain ⟨w, _, hw⟩ := h3 z hz hdz'
  have hw0 : w = 0 := by ext s; exact PEmpty.elim s
  exact ⟨0, zero_mem _, by rw [map_zero, ← hw, hw0, map_zero]⟩

end Edges

/-- The `H`-fixed vertices. -/
def FixVert (K : CombComplex G) (H : Subgroup G) : Type := {u : K.V // ∀ h ∈ H, h • u = u}

variable (K : CombComplex G) (H : Subgroup G) (v₀ : K.V) (hv : ∀ h ∈ H, h • v₀ = v₀)

/-- **Connecting edges**: one orbit `G/H` from `v₀` to each `H`-fixed vertex. -/
noncomputable abbrev attachConnect : CombComplex G :=
  attachEdges K H (FixVert K H) (fun _ => v₀) (fun u => u.1) (fun _ => hv) (fun u => u.2)

/-- The new edge from `v₀` to `u` at the trivial coset. -/
def connEdge (u : FixVert K H) : (attachConnect K H v₀ hv).E :=
  Sum.inr ((QuotientGroup.mk 1 : G ⧸ H), u)

lemma connEdge_fixed (u : FixVert K H) : ∀ h ∈ H, h • connEdge K H v₀ hv u = connEdge K H v₀ hv u := by
  intro h hh
  show (Sum.inr (h • (QuotientGroup.mk 1 : G ⧸ H), u) : K.E ⊕ CosetCell H (FixVert K H)) = _
  congr 2
  show ((h * 1 : G) : G ⧸ H) = ((1 : G) : G ⧸ H)
  rw [mul_one]
  exact QuotientGroup.eq.mpr (by simpa using H.inv_mem hh)

lemma src_connEdge (u : FixVert K H) : (attachConnect K H v₀ hv).src (connEdge K H v₀ hv u) = v₀ :=
  hv _ (QuotientGroup.out_mk_one_mem H)

lemma tgt_connEdge (u : FixVert K H) :
    (attachConnect K H v₀ hv).tgt (connEdge K H v₀ hv u) = u.1 :=
  u.2 _ (QuotientGroup.out_mk_one_mem H)

open Classical in
/-- The path from `v₀` to an `H`-fixed vertex: the new edge. -/
noncomputable def connPath (v : K.V) : List ((attachConnect K H v₀ hv).E × Bool) :=
  if h : ∀ k ∈ H, k • v = v then [(connEdge K H v₀ hv ⟨v, h⟩, true)] else []

/-- **Paths from `v₀` in the connected complex.** -/
lemma paths_connect : ∀ v, (∀ h ∈ H, h • v = v) →
    IsWalk (attachConnect K H v₀ hv).src (attachConnect K H v₀ hv).tgt v₀ (connPath K H v₀ hv v) ∧
      walkEnd (attachConnect K H v₀ hv).src (attachConnect K H v₀ hv).tgt v₀
        (connPath K H v₀ hv v) = v ∧
      ∀ p ∈ connPath K H v₀ hv v, ∀ h ∈ H, h • p.1 = p.1 := by
  intro v hvv
  rw [connPath, dif_pos hvv]
  refine ⟨⟨src_connEdge K H v₀ hv _, trivial⟩, tgt_connEdge K H v₀ hv ⟨v, hvv⟩, ?_⟩
  intro p hp h hh
  rw [List.mem_singleton] at hp
  subst hp
  exact connEdge_fixed K H v₀ hv _ h hh

end CDCompact.OSChain
