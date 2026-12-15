/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Quot

/-!
# `G`-forest collapses

Let `T` be a `G`-invariant set of edges of `K` that is a **forest**: the boundary map is injective
on chains supported on `T`. `K.forestCollapse T` identifies the vertices of each component of `T`
and deletes the edges of `T`. Walks lose their `T`-edges. It is the `QuotData` with
`q : V → V/≈_T`, `D = T` and `DF = ∅`.

* `acyclic_forestCollapse`: acyclicity is preserved. In `ker π`:
  - a vertex chain with zero sum on each component is the boundary of a `T`-chain (use paths to
    chosen representatives);
  - a `T`-supported edge cycle vanishes because `T` is a forest.
* `pi1_forestCollapse_surjective`: `π₁(K) → π₁(K/T)` is onto.
* `not_hasFixedVertex_forestCollapse`: no new fixed vertices for finite `K`. A fixed vertex of
  `K/T` is a `G`-invariant component tree of `T`, and a group acting on a finite tree fixes a vertex
  (`Graph.SubTree.exists_fixed`).
* `IsForestOrbit`, `IsReduced`: an edge orbit is a forest; no edge orbit is (reduced
  `1`-skeleton).
-/

open CategoryTheory Finsupp Set

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G) (T : Set K.E)

/-- The orbit `G · e` is a forest: its boundary map is injective. -/
def IsForestOrbit (e : K.E) : Prop :=
  ∀ c ∈ supported ℤ ℤ (MulAction.orbit G e), CDCompact.Tree.bd K.src K.tgt c = 0 → c = 0

/-- The `1`-skeleton of `K` is **reduced**: no edge orbit is a forest. -/
def IsReduced : Prop := ∀ e : K.E, ¬ K.IsForestOrbit e

/-- Connectivity through `T`. -/
def tsetoid : Setoid K.V :=
  ⟨Graph.conn K.src K.tgt T, ⟨Graph.conn_refl _, Graph.conn_symm, Graph.conn_trans⟩⟩

variable {K T}
variable (hT : ∀ (g : G) e, e ∈ T → g • e ∈ T)

include hT in
lemma conn_smul (g : G) {a b : K.V} (h : Graph.conn K.src K.tgt T a b) :
    Graph.conn K.src K.tgt T (g • a) (g • b) := by
  induction h with
  | rel x y hxy =>
    obtain ⟨e, he, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ := hxy
    · rw [← K.smul_src, ← K.smul_tgt]; exact Graph.conn_edge (hT g e he)
    · rw [← K.smul_src, ← K.smul_tgt]; exact Graph.conn_symm (Graph.conn_edge (hT g e he))
  | refl x => exact Graph.conn_refl _ _
  | symm x y _ ih => exact Graph.conn_symm ih
  | trans x y z _ _ ih1 ih2 => exact Graph.conn_trans ih1 ih2

/-- The action on components. -/
@[instance_reducible] def tAct : MulAction G (Quotient (K.tsetoid T)) where
  smul g := Quotient.map' (fun v => g • v) (fun _ _ h => conn_smul hT g h)
  one_smul x := by
    induction x using Quotient.inductionOn
    exact congrArg (Quotient.mk _) (one_smul G _)
  mul_smul g h x := by
    induction x using Quotient.inductionOn
    exact congrArg (Quotient.mk _) (mul_smul g h _)

/-- The forest collapse as a quotient. -/
noncomputable def forestData : K.QuotData where
  W := Quotient (K.tsetoid T)
  act := tAct hT
  q := Quotient.mk _
  smul_q _ _ := rfl
  D := T
  DF := ∅
  smul_D := hT
  smul_DF := by simp
  q_eq e he := Quotient.sound (Graph.conn_edge he)
  walk_DF := by simp

/-- **The `G`-forest collapse `K/T`.** -/
noncomputable abbrev forestCollapse : CombComplex G := (forestData hT).quot

/-- `T` is a forest. -/
def IsForestSet (T : Set K.E) : Prop :=
  ∀ c ∈ supported ℤ ℤ T, CDCompact.Tree.bd K.src K.tgt c = 0 → c = 0

/-- An edge of a forest set is not a loop. -/
lemma src_ne_tgt_of_forest {T : Set K.E} (hT : IsForestSet (K := K) T)
    {e : K.E} (he : e ∈ T) : K.src e ≠ K.tgt e := by
  intro heq
  have h0 := hT (single e 1) (single_mem_supported ℤ 1 he)
    (by rw [CDCompact.Tree.bd_single, heq, sub_self, smul_zero])
  exact one_ne_zero (Finsupp.single_eq_zero.mp h0)

lemma proj3_eq_zero_of_mem (y : K.E →₀ ℤ) (hy : y ∈ supported ℤ ℤ T) :
    (forestData hT).proj 3 y = 0 := by
  have := map_mem_of_supported ((forestData hT).proj 3) (N := ⊥)
    (fun e he => by
      rw [(forestData hT).proj3_single_of_not e (not_not.mpr he)]; exact zero_mem _) y hy
  rwa [Submodule.mem_bot] at this

/-- **Forest collapses preserve acyclicity.** -/
theorem acyclic_forestCollapse (hK : K.Acyclic) (hTf : IsForestSet T) :
    (forestCollapse hT).Acyclic := by
  classical
  set Q := forestData hT
  refine Q.acyclic_quot hK Quotient.mk_surjective ?_
  intro m z hz
  match m with
  | 0 => exact ⟨0, map_zero _, by simp⟩
  | 1 =>
    rw [Q.proj1_eq] at hz
    exact ⟨0, map_zero _, by rw [map_zero, hz]⟩
  | 2 =>
    set c := K.d 2 z
    have hc0 : mapDomain Q.q c = 0 := by rw [← Q.proj2_eq]; exact hz
    have hconn : ∀ v : K.V, Graph.conn K.src K.tgt T (Quotient.out (Q.q v)) v :=
      fun v => Quotient.exact (Quotient.out_eq (Q.q v))
    choose pc hpcs hpcb using fun v => Graph.exists_path_chain (hconn v)
    let L : (K.V →₀ ℤ) →ₗ[ℤ] (K.E →₀ ℤ) := linearCombination ℤ pc
    have hLbd : ∀ x, CDCompact.Tree.bd K.src K.tgt (L x) =
        x - mapDomain (fun v => Quotient.out (Q.q v)) x := by
      intro x
      induction x using Finsupp.induction_linear with
      | zero => simp
      | add a b ha hb => rw [map_add, map_add, ha, hb, mapDomain_add]; abel
      | single v n =>
        simp only [L, linearCombination_single, map_zsmul, hpcb, mapDomain_single, smul_sub,
          smul_single, smul_eq_mul, mul_one]
    have hmap : mapDomain (fun v => Quotient.out (Q.q v)) c = 0 := by
      have hc0' : mapDomain (fun v => (Quotient.mk (K.tsetoid T) v)) c = 0 := hc0
      rw [show (fun v => Quotient.out (Q.q v)) = (fun w : Quotient (K.tsetoid T) => w.out) ∘
        (fun v => Quotient.mk (K.tsetoid T) v) from rfl, mapDomain_comp, hc0', mapDomain_zero]
    have hLT : ∀ x, L x ∈ supported ℤ ℤ T := fun x =>
      map_mem_of_supported L (S := univ) (fun v _ => by
        simp only [L, linearCombination_single, one_smul]
        exact Graph.supported_sep_le T _ (hpcs v)) x (by simp)
    refine ⟨L c, proj3_eq_zero_of_mem hT _ (hLT c), ?_⟩
    change CDCompact.Tree.bd K.src K.tgt (L c) = c
    rw [hLbd, hmap, sub_zero]
  | 3 =>
    set c := K.d 3 z
    have hcT : c ∈ supported ℤ ℤ T := by
      rw [mem_supported']
      intro e he
      rw [← Q.proj3_apply c ⟨e, he⟩, hz, Finsupp.zero_apply]
    have hc : c = 0 := hTf c hcT (K.dd 2 z)
    exact ⟨0, map_zero _, by rw [map_zero, hc]⟩
  | _ + 4 => exact ⟨0, map_zero _, by simp⟩

/-- **Forest collapses are onto on `π₁`.** -/
theorem pi1_forestCollapse_surjective (hK : K.Acyclic) (v₀ : K.V) :
    Function.Surjective ((forestData hT).gmap.pi1Hom ((forestData hT).respectsRels v₀)) :=
  (forestData hT).pi1_surjective hK v₀ Quotient.mk_surjective
    (fun _ _ h => Quotient.exact h)

/-- **Forest collapses of finite complexes create no fixed vertices.** -/
theorem not_hasFixedVertex_forestCollapse [Finite K.V] [Finite K.E] (hTf : IsForestSet T)
    (h0 : ¬ K.HasFixedVertex) : ¬ (forestCollapse hT).HasFixedVertex := by
  rintro ⟨w, hw⟩
  obtain ⟨a, rfl⟩ := Quotient.mk_surjective w
  have hga : ∀ g : G, Graph.conn K.src K.tgt T a (g • a) := fun g =>
    Graph.conn_symm (Quotient.exact (hw g))
  have hcomp := Graph.subTree_component (src := K.src) (tgt := K.tgt) (Vy := univ) (Ey := T)
    hTf (mem_univ a)
  have hcl := Graph.closed_component (src := K.src) (tgt := K.tgt) (Vy := univ) (Ey := T)
    (fun _ _ => ⟨trivial, trivial⟩) a
  obtain ⟨v, -, hfix⟩ := hcomp.exists_fixed hcl G K.smul_src K.smul_tgt
    (fun g v hv => ⟨trivial, Graph.conn_trans (hga g) (conn_smul hT g hv.2)⟩)
    (fun g e he => ⟨hT g e he.1, by
      rw [K.smul_src]; exact Graph.conn_trans (hga g) (conn_smul hT g he.2)⟩)
  exact h0 ⟨v, hfix⟩

end CDCompact.Comb.CombComplex
