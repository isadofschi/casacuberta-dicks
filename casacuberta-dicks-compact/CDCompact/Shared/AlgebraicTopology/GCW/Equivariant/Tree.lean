/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.LeafCollapse
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Interval
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.TreeComb
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.Shared.AlgebraicTopology.GCW.Tree.CWFixed
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic

/-!
# Finite trees are contractible

**Theorem** (`CDCompact.Equivariant.treeContractible`). A finite,
acyclic CW complex of dimension `≤ 1` is contractible.

Proof.
1. *Geometric trees* (`contractibleSpace_realization`). Let `src tgt : E → V` be a finite
   chain-level tree (`Tree.IsTree`), `p : V → X` injective vertex points and `γ : E → C(I, X)`
   injective edge paths with endpoints `{p (src e), p (tgt e)}`, whose interiors avoid the
   vertices and the other edges. Then `range p ∪ ⋃ e, range (γ e)` is contractible. Induction on
   the number of edges: remove a leaf `ℓ` and its edge `e` (`Tree.IsTree.removeLeaf`); the edge
   is a free arc meeting the rest only at its other endpoint, so `contractibleSpace_union_arc`
   applies.
2. *The CW bridge.* For a CW complex `C` of dimension `≤ 1` take `p v = map 0 v ![]` and
   `γ = edgePath`. The endpoint maps are read off the boundary columns
   (`boundaryColumn_and_ends`: the column of `e` is `δa - δb` with `{a, b}` the `0`-cells at the
   ends of `e`), and acyclicity makes them a tree via the augmented cellular complex
   (`Smith.exact_cd_iff`).
-/

open Set Topology Topology.RelCWComplex TauCeti Finsupp unitInterval

namespace CDCompact.Equivariant

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-! ### Geometric trees -/

/-- The geometric realization of a graph given by vertex points and edge paths. -/
def realization {V E : Type} (p : V → X) (γ : E → C(I, X)) : Set X :=
  range p ∪ ⋃ e, range (γ e)

lemma contractibleSpace_of_subsingleton (Y : Type*) [TopologicalSpace Y] [Nonempty Y]
    [Subsingleton Y] : ContractibleSpace Y := by
  rw [contractible_iff_id_nullhomotopic]
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨y, ?_⟩
  have : ContinuousMap.id Y = ContinuousMap.const Y y := by
    ext z; exact Subsingleton.elim _ _
  rw [this]

/-- **Geometric finite trees are contractible.** -/
theorem contractibleSpace_realization (n : ℕ) :
    ∀ {V E : Type} [Finite V] [Finite E] (src tgt : E → V) (p : V → X) (γ : E → C(I, X)),
      Nat.card E = n → Tree.IsTree src tgt →
      (∀ e, ({γ e 0, γ e 1} : Set X) = {p (src e), p (tgt e)}) →
      Function.Injective p → (∀ e, Function.Injective (γ e)) →
      (∀ e t v, γ e t = p v → t = 0 ∨ t = 1) →
      (∀ e e' t s, e ≠ e' → γ e t = γ e' s → (t = 0 ∨ t = 1) ∨ (s = 0 ∨ s = 1)) →
      ContractibleSpace (realization p γ) := by
  induction n with
  | zero =>
    intro V E _ _ src tgt p γ hn ht _ _ _ _ _
    have hE : IsEmpty E := Finite.card_eq_zero_iff.mp hn
    obtain ⟨hsub, ⟨v₀⟩⟩ := ht.single_vertex hE
    have hmem : ∀ x ∈ realization p γ, x = p v₀ := by
      rintro x (⟨v, rfl⟩ | hx)
      · rw [Subsingleton.elim v v₀]
      · obtain ⟨e, -⟩ := mem_iUnion.mp hx
        exact isEmptyElim e
    have : Nonempty (realization p γ) := ⟨⟨p v₀, Or.inl (mem_range_self _)⟩⟩
    have : Subsingleton (realization p γ) :=
      ⟨fun a b => Subtype.ext ((hmem a a.2).trans (hmem b b.2).symm)⟩
    exact contractibleSpace_of_subsingleton _
  | succ n ih =>
    intro V E _ _ src tgt p γ hn ht hends hp hγ hvert hedge
    have hE : Nonempty E := (Nat.card_pos_iff.mp (by omega)).1
    obtain ⟨ℓ, e, he, hle⟩ := ht.exists_leaf hE
    -- endpoints of an edge are vertex points
    have hendv : ∀ e' (t : I), (t = 0 ∨ t = 1) →
        γ e' t = p (src e') ∨ γ e' t = p (tgt e') := by
      intro e' t ht01
      have : γ e' t ∈ ({γ e' 0, γ e' 1} : Set X) := by
        rcases ht01 with rfl | rfl <;> simp
      rw [hends e'] at this
      simpa using this
    -- the other endpoint `w`
    obtain ⟨w, hwℓ, hpair⟩ : ∃ w, w ≠ ℓ ∧
        ({p (src e), p (tgt e)} : Set X) = {p ℓ, p w} := by
      rcases he with h | h
      · exact ⟨tgt e, fun h' => ht.src_ne_tgt e (h.trans h'.symm), by rw [h]⟩
      · exact ⟨src e, fun h' => ht.src_ne_tgt e (h'.trans h.symm), by rw [h, pair_comm]⟩
    have hends' : ({γ e 0, γ e 1} : Set X) = {p ℓ, p w} := (hends e).trans hpair
    have hend01 : ∀ t : I, (t = 0 ∨ t = 1) → γ e t = p ℓ ∨ γ e t = p w := by
      intro t ht01
      have : γ e t ∈ ({γ e 0, γ e 1} : Set X) := by
        rcases ht01 with rfl | rfl <;> simp
      rw [hends'] at this
      simpa using this
    -- the smaller tree
    let src' := Tree.leafSrc src tgt hle
    let tgt' := Tree.leafTgt src tgt hle
    let p' : {v : V // v ≠ ℓ} → X := fun v => p v.1
    let γ' : {e' : E // e' ≠ e} → C(I, X) := fun e' => γ e'.1
    have hn' : Nat.card {e' : E // e' ≠ e} = n := by
      have := Tree.card_leaf_edges e; omega
    have := ih (V := {v : V // v ≠ ℓ}) (E := {e' : E // e' ≠ e}) src' tgt' p' γ' hn'
      (ht.removeLeaf hle he) (fun e' => hends e'.1) (hp.comp Subtype.val_injective)
      (fun e' => hγ e'.1) (fun e' t v h => hvert e'.1 t v.1 h)
      (fun e₁ e₂ t s h12 h => hedge e₁.1 e₂.1 t s (fun h' => h12 (Subtype.ext h')) h)
    set Y' := realization p' γ'
    -- the edge `e` meets `Y'` only at `p w`
    have hmeet : ∀ t, γ e t ∈ Y' → γ e t = p w := by
      intro t hY
      -- first: `t` is an endpoint
      have ht01 : t = 0 ∨ t = 1 := by
        rcases hY with ⟨v, hv⟩ | hY
        · exact hvert e t v.1 hv.symm
        · obtain ⟨e', s, hs⟩ := mem_iUnion.mp hY
          rcases hedge e e'.1 t s (fun h => e'.2 h.symm) hs.symm with h | h
          · exact h
          · rcases hendv e'.1 s h with h' | h'
            · exact hvert e t _ (hs.symm.trans h')
            · exact hvert e t _ (hs.symm.trans h')
      rcases hend01 t ht01 with h | h
      · exfalso
        rcases hY with ⟨v, hv⟩ | hY
        · exact v.2 (hp (hv.trans h))
        · obtain ⟨e', s, hs⟩ := mem_iUnion.mp hY
          have hs' : γ e'.1 s = p ℓ := hs.trans h
          have hs01 := hvert e'.1 s ℓ hs'
          apply e'.2
          apply hle
          rcases hendv e'.1 s hs01 with h' | h'
          · exact Or.inl (hp (h'.symm.trans hs'))
          · exact Or.inr (hp (h'.symm.trans hs'))
      · exact h
    have hY'closed : IsClosed Y' := by
      refine (Set.finite_range p').isClosed.union ?_
      exact (isCompact_iUnion fun e' => isCompact_range (γ' e').continuous).isClosed
    have hwY' : p w ∈ Y' := Or.inl ⟨⟨w, hwℓ⟩, rfl⟩
    have hℓ : p ℓ ∈ range (γ e) := by
      have : p ℓ ∈ ({γ e 0, γ e 1} : Set X) := by rw [hends']; simp
      rcases this with h | h
      · exact ⟨0, h.symm⟩
      · exact ⟨1, h.symm⟩
    have hset : realization p γ = Y' ∪ range (γ e) := by
      ext x
      constructor
      · rintro (⟨v, rfl⟩ | hx)
        · by_cases hv : v = ℓ
          · subst hv; exact Or.inr hℓ
          · exact Or.inl (Or.inl ⟨⟨v, hv⟩, rfl⟩)
        · obtain ⟨e', hx⟩ := mem_iUnion.mp hx
          by_cases he' : e' = e
          · subst he'; exact Or.inr hx
          · exact Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨e', he'⟩, hx⟩))
      · rintro ((⟨v, rfl⟩ | hx) | hx)
        · exact Or.inl ⟨v.1, rfl⟩
        · obtain ⟨e', hx⟩ := mem_iUnion.mp hx
          exact Or.inr (mem_iUnion.mpr ⟨e'.1, hx⟩)
        · exact Or.inr (mem_iUnion.mpr ⟨e, hx⟩)
    rw [hset]
    by_cases h1 : γ e 1 = p w
    · exact contractibleSpace_union_arc (γ e) (hγ e) hY'closed (h1 ▸ hwY')
        (fun t ht => (hmeet t ht).trans h1.symm)
    · -- reverse the edge
      have h0 : γ e 0 = p w := by
        rcases hend01 1 (Or.inr rfl) with h | h
        · rcases hend01 0 (Or.inl rfl) with h' | h'
          · exact absurd (hγ e (h'.trans h.symm)) (by simp)
          · exact h'
        · exact absurd h h1
      let δ : C(I, X) := (γ e).comp ⟨σ, continuous_symm⟩
      have hδ : range δ = range (γ e) := by
        ext x
        constructor
        · rintro ⟨t, rfl⟩; exact ⟨σ t, rfl⟩
        · rintro ⟨t, rfl⟩; exact ⟨σ t, by simp [δ]⟩
      have hδ1 : δ 1 = p w := by simp [δ, h0]
      rw [← hδ]
      exact contractibleSpace_union_arc δ ((hγ e).comp symm_bijective.injective) hY'closed
        (hδ1 ▸ hwY') (fun t ht => (hmeet (σ t) ht).trans hδ1.symm)

/-! ### The CW bridge -/

section CW

variable {C : Set X} [CWComplex C]

/-- The point of a `0`-cell. -/
noncomputable def vpt (v : cell C 0) : X := map 0 v ![]

omit [T2Space X] in
lemma vpt_mem_openCell (v : cell C 0) : vpt v ∈ openCell 0 v := by
  rw [openCell_zero_eq_singleton]; rfl

omit [T2Space X] in
lemma vpt_injective : Function.Injective (vpt (C := C)) := fun v v' h =>
  RelCWComplex.eq_of_mem_openCell (vpt_mem_openCell v) (h ▸ vpt_mem_openCell v')

omit [T2Space X] in
lemma eq_vpt_of_mem_openCell {v : cell C 0} {x : X} (h : x ∈ openCell 0 v) : x = vpt v := by
  rw [openCell_zero_eq_singleton] at h; exact h

/-- **Boundary columns and endpoints.** The boundary column of a `1`-cell `e` is `δa - δb`,
where `a, b` are the `0`-cells at the two ends of `e`. -/
lemma boundaryColumn_and_ends (e : cell C 1) :
    ∃ a b : cell C 0, cellularBoundaryColumn C ℤ 0 e = single a 1 - single b 1 ∧
      ({ept0 e, ept1 e} : Set X) = {vpt a, vpt b} := by
  classical
  obtain ⟨a, ha⟩ := Smith.exists_vertex_of_mem_skeletonLT_one (cellAttachingMap e sphereMinus).2
  obtain ⟨b, hb⟩ := Smith.exists_vertex_of_mem_skeletonLT_one (cellAttachingMap e spherePlus).2
  refine ⟨a, b, ?_, ?_⟩
  · ext i
    rw [cellularBoundaryColumn_apply, cellularIncidence_zero]
    have hA : ((cellAttachingMap e sphereMinus : skeletonObj C 1) : X) ∈ openCell 0 i ↔
        a = i := ⟨fun h => RelCWComplex.eq_of_mem_openCell ha h, fun h => h ▸ ha⟩
    have hB : ((cellAttachingMap e spherePlus : skeletonObj C 1) : X) ∈ openCell 0 i ↔
        b = i := ⟨fun h => RelCWComplex.eq_of_mem_openCell hb h, fun h => h ▸ hb⟩
    simp only [hA, hB, Finsupp.sub_apply, single_apply]
  · rw [← cellFrontier_one_eq_pair, ← range_cellAttachingMap]
    ext x
    constructor
    · rintro ⟨z, rfl⟩
      rcases eq_sphereMinus_or_eq_spherePlus z with rfl | rfl
      · exact Or.inl (eq_vpt_of_mem_openCell ha)
      · exact Or.inr (eq_vpt_of_mem_openCell hb)
    · rintro (rfl | rfl)
      · exact ⟨_, (eq_vpt_of_mem_openCell ha)⟩
      · exact ⟨_, (eq_vpt_of_mem_openCell hb)⟩

lemma affine_mem_ball {t : I} (h0 : t ≠ 0) (h1 : t ≠ 1) :
    affine t ∈ Metric.ball (0 : Fin 1 → ℝ) 1 := by
  have h0' : (0 : ℝ) < t := lt_of_le_of_ne t.2.1 (fun h => h0 (Subtype.ext h.symm))
  have h1' : (t : ℝ) < 1 := lt_of_le_of_ne t.2.2 (fun h => h1 (Subtype.ext h))
  rw [mem_ball_zero_iff, pi_norm_lt_iff one_pos]
  intro i
  simp only [affine, Real.norm_eq_abs]
  exact abs_lt.mpr ⟨by linarith, by linarith⟩

lemma edgePath_mem_openCell {e : cell C 1} {t : I} (h0 : t ≠ 0) (h1 : t ≠ 1) :
    edgePath e t ∈ openCell 1 e := ⟨affine t, affine_mem_ball h0 h1, rfl⟩

end CW

/-- **Trees are contractible.** A finite acyclic CW complex of dimension `≤ 1` is
contractible. -/
theorem treeContractible :
    ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C],
      (∀ n, Finite (cell C n)) → DimLE C 1 → IsAcyclic C → ContractibleSpace C := by
  intro X _ _ C _ hfin hdim hC
  classical
  have := hfin 0
  have := hfin 1
  choose tgt src hcol hset using fun e : cell C 1 => boundaryColumn_and_ends (C := C) e
  -- exactness of the augmented cellular complex
  have hex : ∀ m, Smith.ExactAt (C := fun m => Smith.cS C m →₀ ℤ) (Smith.cd C ℤ) (fun _ => ⊤) m :=
    (Smith.exact_cd_iff ℤ).mpr hC
  have hinj : Function.Injective (Smith.cd C ℤ 2) := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro z hz
    obtain ⟨w, -, hw⟩ := hex 2 z Submodule.mem_top hz
    have hw0 : w = 0 := Finsupp.ext fun x => (hdim 2 (by norm_num)).elim (x : cell C 2)
    rw [← hw, hw0, map_zero]
  have hbd : ∀ c, Tree.bd src tgt c = Smith.cd C ℤ 2 c := by
    intro c
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy]
    | single e n =>
      rw [Tree.bd_single]
      change _ = Smith.cd C ℤ 2 (single (e : Smith.cS C 3) n)
      rw [Smith.cd_succ_succ_single, hcol]
  have ht : Tree.IsTree src tgt := by
    refine ⟨Smith.nonempty_iff_cell_zero.mp hC.1,
      fun a b h => hinj (by rwa [hbd, hbd] at h), ?_⟩
    intro z hz
    have hd1 : Smith.cd C ℤ 1 z = 0 := by
      have : ∀ y : cell C 0 →₀ ℤ, Smith.cd C ℤ 1 y = Tree.aug y • single PUnit.unit 1 := by
        intro y
        induction y using Finsupp.induction_linear with
        | zero => simp
        | add x y hx hy => rw [map_add, hx, hy, map_add, add_smul]
        | single v n => rw [Smith.cd_one_single, Tree.aug_single, smul_single_one]
      rw [this, hz, zero_smul]
    obtain ⟨w, -, hw⟩ := hex 1 z Submodule.mem_top hd1
    exact ⟨w, by rw [hbd]; exact hw⟩
  have hends : ∀ e, ({edgePath e 0, edgePath e 1} : Set X) = {vpt (src e), vpt (tgt e)} := by
    intro e
    rw [edgePath_zero, edgePath_one, hset e, pair_comm]
  have hne : ∀ e : cell C 1, ept0 e ≠ ept1 e := by
    intro e h
    have h2 := hset e
    rw [h, pair_eq_singleton] at h2
    have ha : vpt (tgt e) ∈ ({ept1 e} : Set X) := by rw [h2]; simp
    have hb : vpt (src e) ∈ ({ept1 e} : Set X) := by rw [h2]; simp
    exact ht.src_ne_tgt e (vpt_injective (hb.trans ha.symm))
  have hvert : ∀ (e : cell C 1) (t : I) (v : cell C 0), edgePath e t = vpt v → t = 0 ∨ t = 1 := by
    intro e t v h
    by_contra hc
    push Not at hc
    have hne' : (⟨1, e⟩ : Σ n, cell C n) ≠ ⟨0, v⟩ := by simp
    exact Set.disjoint_left.mp (disjoint_openCell_of_ne hne') (edgePath_mem_openCell hc.1 hc.2)
      (h ▸ vpt_mem_openCell v)
  have hedge : ∀ (e e' : cell C 1) (t s : I), e ≠ e' → edgePath e t = edgePath e' s →
      (t = 0 ∨ t = 1) ∨ (s = 0 ∨ s = 1) := by
    intro e e' t s hee' h
    by_contra hc
    push Not at hc
    have hne' : (⟨1, e⟩ : Σ n, cell C n) ≠ ⟨1, e'⟩ := fun h' =>
      hee' (eq_of_heq (Sigma.mk.inj h').2)
    exact Set.disjoint_left.mp (disjoint_openCell_of_ne hne')
      (edgePath_mem_openCell hc.1.1 hc.1.2) (h ▸ edgePath_mem_openCell hc.2.1 hc.2.2)
  have hcov : C = realization (vpt (C := C)) (fun e : cell C 1 => edgePath e) := by
    apply Set.Subset.antisymm
    · intro x hx
      rw [← CWComplex.union (C := C)] at hx
      simp only [mem_iUnion] at hx
      obtain ⟨n, j, hj⟩ := hx
      match n, j, hj with
      | 0, j, hj =>
        rw [closedCell_zero_eq_singleton] at hj
        exact Or.inl ⟨j, hj.symm⟩
      | 1, j, hj =>
        rw [← range_edgePath] at hj
        exact Or.inr (mem_iUnion.mpr ⟨j, hj⟩)
      | n + 2, j, _ => exact ((hdim (n + 2) (by omega)).elim j)
    · rintro x (⟨v, rfl⟩ | hx)
      · exact closedCell_subset_complex 0 v (by rw [closedCell_zero_eq_singleton]; rfl)
      · obtain ⟨e, t, rfl⟩ := mem_iUnion.mp hx
        exact edgePath_mem_complex e t
  have := contractibleSpace_realization (Nat.card (cell C 1)) src tgt vpt
    (fun e : cell C 1 => edgePath e) rfl ht hends vpt_injective
    (fun e => edgePath_injective e (hne e)) hvert hedge
  rw [hcov]
  exact this

end CDCompact.Equivariant
