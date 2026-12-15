/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Comb.Subcomplex
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.Basic

/-!
# A finite connected `G`-subcomplex

The first step of the proof of the main theorem [SC26]. For a finite group `G` acting on a connected
complex `X`, choose a vertex `v₀` and edge walks `w g` from `v₀` to `g • v₀`. The subcomplex `Y`
has the translates of the edges of all `w g` (no 2-cells), the vertices `g • v₀` and the
endpoints of those edges (`exists_finiteSubcomplex`): the union of the `G`-translates of edge
paths through all the vertices `g v₀`.

* `conn_walk`: walks inside a subcomplex give morphisms in the free groupoid of the subcomplex.
* Edge-walk reachability (`CDCompact.Comb.reach_of_connected`) comes from `CDCompact`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Tower

open CasacubertaDicks.Comb CDCompact.Comb

section

variable {G : Type} [Group G]

/-- Connected to `a` inside the subcomplex `S`. -/
abbrev Conn {K : CombComplex G} (S : GSub K) (a : S.V) (x : K.V) : Prop :=
  ∃ hx : x ∈ S.V, Nonempty (vtx S.toComb a ⟶ vtx S.toComb ⟨x, hx⟩)

lemma conn_step {K : CombComplex G} (S : GSub K) (a : S.V) (p : K.E × Bool) (hp : p.1 ∈ S.E) :
    Conn S a (stStart K.src K.tgt p) → Conn S a (stEnd K.src K.tgt p) := by
  rcases p with ⟨e, b⟩
  cases b
  · rintro ⟨hx, ⟨φ⟩⟩
    exact ⟨S.src_mem e hp, ⟨φ ≫ Groupoid.inv (edgeHom S.toComb ⟨e, hp⟩)⟩⟩
  · rintro ⟨hx, ⟨φ⟩⟩
    exact ⟨S.tgt_mem e hp, ⟨φ ≫ edgeHom S.toComb ⟨e, hp⟩⟩⟩

/-- Walks inside `S` starting at a vertex connected to `a`: all stations are connected to `a`. -/
lemma conn_walk {K : CombComplex G} (S : GSub K) (a : S.V) :
    ∀ (l : List (K.E × Bool)) (x : K.V), Conn S a x → IsWalk K.src K.tgt x l →
      (∀ p ∈ l, p.1 ∈ S.E) →
      (∀ p ∈ l, Conn S a (stStart K.src K.tgt p) ∧ Conn S a (stEnd K.src K.tgt p)) ∧
        Conn S a (walkEnd K.src K.tgt x l) := by
  intro l
  induction l with
  | nil => intro x hx _ _; exact ⟨fun p hp => absurd hp (by simp), hx⟩
  | cons p l ih =>
    intro x hx hw he
    have hp := he p List.mem_cons_self
    have h1 : stStart K.src K.tgt p = x := hw.1
    have hs : Conn S a (stStart K.src K.tgt p) := by rw [h1]; exact hx
    have hs' := conn_step S a p hp hs
    obtain ⟨ih1, ih2⟩ := ih (stEnd K.src K.tgt p) hs' hw.2
      (fun q hq => he q (List.mem_cons_of_mem _ hq))
    refine ⟨?_, ih2⟩
    intro q hq
    rcases List.mem_cons.1 hq with rfl | hq
    · exact ⟨hs, hs'⟩
    · exact ih1 q hq

end

/-- **A finite connected `G`-subcomplex.** A connected complex with an action of a finite group
has a finite connected `G`-invariant subcomplex: the orbit of a vertex `v₀` together with the
translates of edge walks from `v₀` to its translates. -/
theorem exists_finiteSubcomplex (G : Type) [Group G] [Finite G] (X : CombComplex G)
    (hX : Connected X) :
    ∃ (Y : CombComplex G) (i : CellMap Y X), i.Equivariant ∧ i.IsEmbedding ∧ IsFinite Y ∧
      Connected Y := by
  obtain ⟨⟨v₀⟩, _⟩ := id hX
  have hw : ∀ g : G, ∃ l, IsWalk X.src X.tgt v₀ l ∧ walkEnd X.src X.tgt v₀ l = g • v₀ :=
    fun g => reach_of_connected hX v₀ (g • v₀)
  choose w hw1 hw2 using hw
  let Eset : Set X.E := {e | ∃ (g h : G) (e0 : X.E) (b : Bool), (e0, b) ∈ w h ∧ g • e0 = e}
  let Vset : Set X.V := Set.range (fun g : G => g • v₀) ∪ X.src '' Eset ∪ X.tgt '' Eset
  have hEfin : Eset.Finite := by
    have : Eset ⊆ ⋃ g : G, ⋃ h : G, (fun e => g • e) '' (Prod.fst '' {p | p ∈ w h}) := by
      rintro e ⟨g, h, e0, b, hb, rfl⟩
      simp only [Set.mem_iUnion]
      exact ⟨g, h, e0, ⟨(e0, b), hb, rfl⟩, rfl⟩
    refine Set.Finite.subset ?_ this
    exact Set.finite_iUnion fun g => Set.finite_iUnion fun h =>
      ((w h).finite_toSet.image _).image _
  have hVfin : Vset.Finite :=
    ((Set.finite_range _).union (hEfin.image _)).union (hEfin.image _)
  have hv0 : v₀ ∈ Vset := Or.inl (Or.inl ⟨1, one_smul G v₀⟩)
  let S : GSub X :=
    { V := Vset
      E := Eset
      F := ∅
      src_mem := fun e he => Or.inl (Or.inr ⟨e, he, rfl⟩)
      tgt_mem := fun e he => Or.inr ⟨e, he, rfl⟩
      base_mem := fun σ hσ => hσ.elim
      walk_mem := fun σ hσ => hσ.elim
      smul_V := by
        intro g v hv
        rcases hv with (⟨g', rfl⟩ | ⟨e, he, rfl⟩) | ⟨e, he, rfl⟩
        · exact Or.inl (Or.inl ⟨g * g', mul_smul g g' v₀⟩)
        · obtain ⟨g1, h, e0, b, hb, rfl⟩ := he
          exact Or.inl (Or.inr ⟨(g * g1) • e0, ⟨g * g1, h, e0, b, hb, rfl⟩, by
            rw [X.smul_src, mul_smul, X.smul_src]⟩)
        · obtain ⟨g1, h, e0, b, hb, rfl⟩ := he
          exact Or.inr ⟨(g * g1) • e0, ⟨g * g1, h, e0, b, hb, rfl⟩, by
            rw [X.smul_tgt, mul_smul, X.smul_tgt]⟩
      smul_E := by
        rintro g e ⟨g1, h, e0, b, hb, rfl⟩
        exact ⟨g * g1, h, e0, b, hb, mul_smul g g1 e0⟩
      smul_F := fun g σ hσ => hσ.elim }
  have hEmem : ∀ (l : List (X.E × Bool)) (h : G), l = w h → ∀ p ∈ l, p.1 ∈ S.E := by
    intro l h hl p hp
    exact ⟨1, h, p.1, p.2, hl ▸ hp, one_smul G _⟩
  refine ⟨S.toComb, S.incl, S.incl_equivariant, S.incl_isEmbedding,
    S.toComb_isFinite hVfin hEfin Set.finite_empty, ⟨⟨⟨v₀, hv0⟩⟩, ?_⟩⟩
  let a : S.V := ⟨v₀, hv0⟩
  have hbase : Conn S a v₀ := ⟨hv0, ⟨𝟙 _⟩⟩
  have hg : ∀ g : G, Conn S a (g • v₀) := by
    intro g
    have := (conn_walk S a (w g) v₀ hbase (hw1 g) (hEmem _ g rfl)).2
    rwa [hw2 g] at this
  have hall : ∀ v : S.V, Nonempty (vtx S.toComb a ⟶ vtx S.toComb v) := by
    rintro ⟨v, hv⟩
    -- stations of translated walks
    have key : ∀ (e : X.E), e ∈ Eset → Conn S a (X.src e) ∧ Conn S a (X.tgt e) := by
      rintro e ⟨g, h, e0, b, hb, rfl⟩
      have hW := conn_walk S a ((w h).map (mapStep (fun e => g • e))) (g • v₀) (hg g)
        ((isWalk_map (fun v => g • v) (fun e => g • e) (X.smul_src g) (X.smul_tgt g)
          (MulAction.injective g) v₀ (w h)).mpr (hw1 h))
        (by
          intro p hp
          obtain ⟨p', hp', rfl⟩ := List.mem_map.1 hp
          exact ⟨g, h, p'.1, p'.2, hp', rfl⟩)
      have hq := hW.1 (mapStep (fun e => g • e) (e0, b)) (List.mem_map_of_mem hb)
      cases b
      · exact ⟨hq.2, hq.1⟩
      · exact hq
    rcases hv with (⟨g, rfl⟩ | ⟨e, he, rfl⟩) | ⟨e, he, rfl⟩
    · obtain ⟨hx, ⟨φ⟩⟩ := hg g; exact ⟨φ⟩
    · obtain ⟨hx, ⟨φ⟩⟩ := (key e he).1; exact ⟨φ⟩
    · obtain ⟨hx, ⟨φ⟩⟩ := (key e he).2; exact ⟨φ⟩
  intro v u
  obtain ⟨f⟩ := hall v
  obtain ⟨f'⟩ := hall u
  exact ⟨Groupoid.inv f ≫ f'⟩

end CasacubertaDicks.Tower
