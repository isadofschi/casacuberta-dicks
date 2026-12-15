/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.GCW.Tree.FixedPoint

/-!
# Subgraphs and subtrees of a graph, on chains

A graph is given by vertices `V`, edges `E` and endpoint maps `src tgt : E → V`. A *subgraph* is
a pair `(Vs, Es)` with `Es` closed (`Closed`: endpoints of edges in `Es` lie in `Vs`). It is a
*subtree* (`SubTree`) when, on chains supported in it:
* it is nonempty;
* `∂` is injective (`H₁ = 0`);
* every chain of augmentation `0` is a boundary (`H̃₀ = 0`).

Chain-level graph facts (used for the finite `G`-tree in the case `d = 1` of [OS02, Prop. 1.8]):
* `conn Es`: connectivity by edges in `Es`. `exists_path_chain` gives a path as a chain, and
  `conn_of_bd` reads connectivity back off a chain (via the indicator functional `chi`).
* `subTree_of_join`: a forest whose non-root components are each joined to the root component
  by exactly one new edge is a tree.
* `SubTree.exists_fixed`: a group acting on a finite subtree fixes a vertex
  (`Tree.IsTree.exists_fixed`).
-/

open Finsupp CDCompact.Tree Set

namespace CDCompact.Graph

universe u

variable {V E : Type u} (src tgt : E → V)

/-- Endpoints of edges in `Es` lie in `Vs`. -/
def Closed (Vs : Set V) (Es : Set E) : Prop := ∀ e ∈ Es, src e ∈ Vs ∧ tgt e ∈ Vs

/-- A subtree, on chains. -/
structure SubTree (Vs : Set V) (Es : Set E) : Prop where
  nonempty : Vs.Nonempty
  inj : ∀ c ∈ supported ℤ ℤ Es, bd src tgt c = 0 → c = 0
  conn : ∀ z ∈ supported ℤ ℤ Vs, aug z = 0 → ∃ c ∈ supported ℤ ℤ Es, bd src tgt c = z

/-- Adjacency through an edge of `Es`. -/
def adj (Es : Set E) (a b : V) : Prop :=
  ∃ e ∈ Es, (src e = a ∧ tgt e = b) ∨ (src e = b ∧ tgt e = a)

/-- Connectivity through edges of `Es`. -/
def conn (Es : Set E) : V → V → Prop := Relation.EqvGen (adj src tgt Es)

variable {src tgt}

lemma conn_refl (Es : Set E) (a : V) : conn src tgt Es a a := Relation.EqvGen.refl a
lemma conn_symm {Es : Set E} {a b : V} (h : conn src tgt Es a b) : conn src tgt Es b a :=
  Relation.EqvGen.symm _ _ h
lemma conn_trans {Es : Set E} {a b c : V} (h : conn src tgt Es a b) (h' : conn src tgt Es b c) :
    conn src tgt Es a c := Relation.EqvGen.trans _ _ _ h h'
lemma conn_edge {Es : Set E} {e : E} (he : e ∈ Es) : conn src tgt Es (src e) (tgt e) :=
  Relation.EqvGen.rel _ _ ⟨e, he, Or.inl ⟨rfl, rfl⟩⟩

lemma conn_mono {Es Fs : Set E} (h : Es ⊆ Fs) {a b : V} (hab : conn src tgt Es a b) :
    conn src tgt Fs a b := by
  induction hab with
  | rel x y hxy =>
    obtain ⟨e, he, hxy⟩ := hxy
    exact Relation.EqvGen.rel _ _ ⟨e, h he, hxy⟩
  | refl => exact conn_refl _ _
  | symm _ _ _ ih => exact conn_symm ih
  | trans _ _ _ _ _ ih1 ih2 => exact conn_trans ih1 ih2

/-- **A path as a chain**, supported on the edges of the component. -/
lemma exists_path_chain {Es : Set E} {a b : V} (h : conn src tgt Es a b) :
    ∃ c ∈ supported ℤ ℤ {e | e ∈ Es ∧ conn src tgt Es a (src e)},
      bd src tgt c = single b 1 - single a 1 := by
  induction h with
  | rel x y hxy =>
    obtain ⟨e, he, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ := hxy
    · exact ⟨single e 1, single_mem_supported ℤ 1 ⟨he, conn_refl _ _⟩, by simp⟩
    · refine ⟨-single e 1, neg_mem (single_mem_supported ℤ 1 ⟨he, ?_⟩), by simp⟩
      exact Relation.EqvGen.rel _ _ ⟨e, he, Or.inr ⟨rfl, rfl⟩⟩
  | refl x => exact ⟨0, zero_mem _, by simp⟩
  | symm x y hxy ih =>
    obtain ⟨c, hc, hbd⟩ := ih
    have hsub : {e | e ∈ Es ∧ conn src tgt Es x (src e)} ⊆ {e | e ∈ Es ∧ conn src tgt Es y (src e)} :=
      fun e he => ⟨he.1, conn_trans (conn_symm hxy) he.2⟩
    refine ⟨-c, neg_mem (supported_mono hsub hc), ?_⟩
    rw [map_neg, hbd, neg_sub]
  | trans x y z hxy hyz ih1 ih2 =>
    obtain ⟨c₁, hc₁, hbd₁⟩ := ih1
    obtain ⟨c₂, hc₂, hbd₂⟩ := ih2
    have hsub : {e | e ∈ Es ∧ conn src tgt Es y (src e)} ⊆ {e | e ∈ Es ∧ conn src tgt Es x (src e)} :=
      fun e he => ⟨he.1, conn_trans hxy he.2⟩
    refine ⟨c₁ + c₂, add_mem hc₁ (supported_mono hsub hc₂), ?_⟩
    rw [map_add, hbd₁, hbd₂]; abel

lemma supported_sep_le (S : Set E) (p : E → Prop) :
    supported ℤ ℤ {e | e ∈ S ∧ p e} ≤ supported ℤ ℤ S :=
  supported_mono fun _ h => h.1

/-! ### The indicator functional of a vertex set -/

open Classical in
/-- `z ↦ ∑_{v ∈ C} z v`. -/
noncomputable def chi (C : Set V) : (V →₀ ℤ) →ₗ[ℤ] ℤ :=
  linearCombination ℤ (fun v => if v ∈ C then 1 else 0)

lemma chi_single (C : Set V) (v : V) (n : ℤ) [Decidable (v ∈ C)] :
    chi C (single v n) = if v ∈ C then n else 0 := by
  classical
  simp only [chi, linearCombination_single, smul_eq_mul]
  split_ifs <;> simp

lemma chi_bd_single (C : Set V) (e : E) [Decidable (src e ∈ C)] [Decidable (tgt e ∈ C)] :
    chi C (bd src tgt (single e 1)) =
      (if tgt e ∈ C then 1 else 0) - (if src e ∈ C then 1 else 0) := by
  rw [bd_single, one_smul, map_sub, chi_single, chi_single]

/-- A linear map on chains supported on `S` vanishes if it vanishes on each `single e 1`. -/
lemma eq_zero_of_supported {M : Type*} [AddCommGroup M] [Module ℤ M] (f : (E →₀ ℤ) →ₗ[ℤ] M)
    {S : Set E} (hS : ∀ e ∈ S, f (single e 1) = 0) {c : E →₀ ℤ} (hc : c ∈ supported ℤ ℤ S) :
    f c = 0 := by
  rw [← Finsupp.sum_single c, map_finsuppSum]
  refine Finset.sum_eq_zero fun e he => ?_
  change f (single e (c e)) = 0
  rw [← smul_single_one, f.map_smul, hS e ((mem_supported ℤ c).mp hc he), smul_zero]

lemma chi_bd_eq_zero (C : Set V) {S : Set E} (hS : ∀ e ∈ S, (src e ∈ C ↔ tgt e ∈ C))
    {c : E →₀ ℤ} (hc : c ∈ supported ℤ ℤ S) : chi C (bd src tgt c) = 0 := by
  classical
  refine eq_zero_of_supported ((chi C) ∘ₗ bd src tgt) (fun e he => ?_) hc
  change chi C (bd src tgt (single e 1)) = 0
  rw [chi_bd_single]
  by_cases h : src e ∈ C
  · simp [h, (hS e he).mp h]
  · simp [h, mt (hS e he).mpr h]

/-- **Connectivity read off a chain.** -/
lemma conn_of_bd {Es : Set E} {a b : V} {c : E →₀ ℤ} (hc : c ∈ supported ℤ ℤ Es)
    (hbd : bd src tgt c = single b 1 - single a 1) : conn src tgt Es a b := by
  classical
  have h := chi_bd_eq_zero {v | conn src tgt Es a v}
    (fun e he => ⟨fun h => conn_trans h (conn_edge he),
      fun h => conn_trans h (conn_symm (conn_edge he))⟩) hc
  rw [hbd, map_sub, chi_single, chi_single] at h
  by_contra hab
  simp [hab, conn_refl] at h

/-! ### Chains on subsets -/

lemma single_sub_single_mem {Vs : Set V} {z : V →₀ ℤ} (_hz : z ∈ supported ℤ ℤ Vs) (hz0 : aug z = 0)
    (b : V) : z = z.sum (fun v n => n • (single v 1 - single b 1)) := by
  have h1 : z.sum (fun v n => n • (single v 1 - single b 1)) =
      z.sum (fun v n => single v n) - z.sum (fun v n => n • single b (1 : ℤ)) := by
    rw [← Finsupp.sum_sub]
    exact Finsupp.sum_congr fun v _ => by rw [smul_sub, smul_single_one]
  have h2 : z.sum (fun v n => n • single b (1 : ℤ)) = aug z • single b 1 := by
    have : aug z = z.sum (fun _ n => n) := by
      simp [aug, linearCombination_apply]
    rw [this, Finsupp.sum, Finsupp.sum, Finset.sum_smul]
  rw [h1, h2, hz0, zero_smul, sub_zero, Finsupp.sum_single]

/-- If every vertex of `Vs` is joined to `b` by a chain on `Es`, every chain of augmentation `0`
on `Vs` bounds on `Es`. -/
lemma conn_of_paths {Vs : Set V} {Es : Set E} (b : V)
    (hp : ∀ v ∈ Vs, ∃ c ∈ supported ℤ ℤ Es, bd src tgt c = single v 1 - single b 1) :
    ∀ z ∈ supported ℤ ℤ Vs, aug z = 0 → ∃ c ∈ supported ℤ ℤ Es, bd src tgt c = z := by
  intro z hz hz0
  choose! p hp hpb using hp
  refine ⟨z.sum (fun v n => n • p v), Submodule.finsuppSum_mem _ _ _ _
    fun v hv => Submodule.smul_mem _ _
      (hp v ((mem_supported ℤ z).mp hz (Finsupp.mem_support_iff.mpr hv))), ?_⟩
  conv_rhs => rw [single_sub_single_mem hz hz0 b]
  rw [map_finsuppSum]
  refine Finsupp.sum_congr fun v hv => ?_
  rw [map_zsmul, hpb v ((mem_supported ℤ z).mp hz hv)]

/-! ### Joining a forest -/

/-- **Joining the components of a forest.** Let `(Vy, Ey)` have `∂` injective, and let `F` be
new edges such that:
* each `f ∈ F` goes from a vertex of `Vy` outside the root class `C₀` of `b` to a vertex of `C₀`;
* distinct new edges start in distinct components;
* every vertex of `Vy` outside `C₀` is connected to the source of some new edge.

Then `(Vy, Ey ∪ F)` is a subtree. -/
theorem subTree_of_join {Vy : Set V} {Ey F : Set E} {b : V}
    (hb : b ∈ Vy) (hinj : ∀ c ∈ supported ℤ ℤ Ey, bd src tgt c = 0 → c = 0)
    (hFs : ∀ f ∈ F, src f ∈ Vy ∧ ¬ conn src tgt Ey b (src f))
    (hFt : ∀ f ∈ F, tgt f ∈ Vy ∧ conn src tgt Ey b (tgt f))
    (hFinj : ∀ f ∈ F, ∀ f' ∈ F, conn src tgt Ey (src f) (src f') → f = f')
    (hFsurj : ∀ v ∈ Vy, ¬ conn src tgt Ey b v → ∃ f ∈ F, conn src tgt Ey (src f) v) :
    SubTree src tgt Vy (Ey ∪ F) where
  nonempty := ⟨b, hb⟩
  inj := by
    classical
    intro c hc hc0
    -- each new-edge coefficient vanishes
    have hF0 : ∀ f ∈ F, c f = 0 := by
      intro f hf
      let C : Set V := {v | conn src tgt Ey (src f) v}
      have hsplit : ∀ e ∈ Ey ∪ F, chi C (bd src tgt (single e 1)) = if e = f then -1 else 0 := by
        intro e he
        rw [chi_bd_single]
        rcases he with he | he
        · have hef : e ≠ f := by
            intro hef
            subst hef
            exact (hFs e hf).2 (conn_trans (hFt e hf).2 (conn_symm (conn_edge he)))
          by_cases h : src e ∈ C
          · simp [hef, h, show tgt e ∈ C from conn_trans h (conn_edge he)]
          · simp [hef, h, show tgt e ∉ C from fun h' => h (conn_trans h' (conn_symm (conn_edge he)))]
        · have ht : tgt e ∉ C := fun h' =>
            (hFs f hf).2 (conn_trans (hFt e he).2 (conn_symm h'))
          by_cases hef : e = f
          · subst hef; simp [ht, C, conn_refl]
          · have hs : src e ∉ C := fun h' => hef (hFinj f hf e he h').symm
            simp [hef, ht, hs]
      have : chi C (bd src tgt c) = - c f := by
        have hlin : ∀ c' ∈ supported ℤ ℤ (Ey ∪ F),
            chi C (bd src tgt c') + c' f = 0 := by
          intro c' hc'
          refine eq_zero_of_supported ((chi C) ∘ₗ bd src tgt + Finsupp.lapply f)
            (fun e he => ?_) hc'
          simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lapply_apply]
          rw [hsplit e he]
          by_cases hef : e = f
          · subst hef; simp
          · simp [hef, Ne.symm hef]
        linarith [hlin c hc]
      rw [hc0, map_zero] at this
      linarith
    have hcEy : c ∈ supported ℤ ℤ Ey := by
      rw [mem_supported] at hc ⊢
      intro e he
      rcases hc he with h | h
      · exact h
      · exact absurd (hF0 e h) (Finsupp.mem_support_iff.mp he)
    exact hinj c hcEy hc0
  conn := by
    refine conn_of_paths b fun v hv => ?_
    have hsub : ∀ {S : Set E} {a : V}, supported ℤ ℤ {e | e ∈ S ∧ Graph.conn src tgt S a (src e)} ≤
        supported ℤ ℤ S := fun {S a} => supported_sep_le S _
    have hEy : supported ℤ ℤ Ey ≤ supported ℤ ℤ (Ey ∪ F) := supported_mono subset_union_left
    by_cases hbv : conn src tgt Ey b v
    · obtain ⟨c, hc, hbd⟩ := exists_path_chain hbv
      exact ⟨c, hEy (hsub hc), hbd⟩
    · obtain ⟨f, hf, hfv⟩ := hFsurj v hv hbv
      obtain ⟨c₁, hc₁, hbd₁⟩ := exists_path_chain hfv
      obtain ⟨c₂, hc₂, hbd₂⟩ := exists_path_chain (hFt f hf).2
      refine ⟨c₁ - single f 1 + c₂, add_mem (sub_mem (hEy (hsub hc₁))
        (single_mem_supported ℤ 1 (Or.inr hf))) (hEy (hsub hc₂)), ?_⟩
      rw [map_add, map_sub, hbd₁, hbd₂, bd_single, one_smul]
      abel

/-! ### Transport along graph maps -/

section Transport

variable {V' E' : Type u} {src' tgt' : E' → V'}

lemma bd_mapDomain (fV : V → V') (fE : E → E') (hs : ∀ e, src' (fE e) = fV (src e))
    (ht : ∀ e, tgt' (fE e) = fV (tgt e)) (c : E →₀ ℤ) :
    bd src' tgt' (mapDomain fE c) = mapDomain fV (bd src tgt c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add]
  | single e n =>
    rw [mapDomain_single, bd_single, bd_single, mapDomain_smul,
      show ∀ a b : V →₀ ℤ, mapDomain fV (a - b) = mapDomain fV a - mapDomain fV b from
        fun a b => map_sub (mapDomain.addMonoidHom fV) a b,
      mapDomain_single, mapDomain_single, hs, ht]

lemma aug_mapDomain' (fV : V → V') (z : V →₀ ℤ) : aug (mapDomain fV z) = aug z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add]
  | single v n => simp [mapDomain_single]

/-- Connectivity transported along a graph map. -/
lemma conn_map {Es : Set E} {Es' : Set E'} (fV : V → V')
    (hE : ∀ e ∈ Es, ∃ e' ∈ Es', src' e' = fV (src e) ∧ tgt' e' = fV (tgt e)) {a b : V}
    (h : conn src tgt Es a b) : conn src' tgt' Es' (fV a) (fV b) := by
  induction h with
  | rel x y hxy =>
    obtain ⟨e, he, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ := hxy
    · obtain ⟨e', he', hs, ht⟩ := hE e he
      rw [← hs, ← ht]; exact conn_edge he'
    · obtain ⟨e', he', hs, ht⟩ := hE e he
      rw [← hs, ← ht]; exact conn_symm (conn_edge he')
  | refl x => exact conn_refl _ _
  | symm x y _ ih => exact conn_symm ih
  | trans x y z _ _ ih1 ih2 => exact conn_trans ih1 ih2

end Transport

lemma mapDomain_mem_supported {α β : Type*} (f : α → β) {s : Set α} {t : Set β}
    (h : ∀ a ∈ s, f a ∈ t) {c : α →₀ ℤ} (hc : c ∈ supported ℤ ℤ s) :
    mapDomain f c ∈ supported ℤ ℤ t := by
  classical
  rw [mem_supported] at hc ⊢
  intro x hx
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp (mapDomain_support hx)
  exact h a (hc ha)

lemma val_mem_supported {α : Type*} {s : Set α} (c : s →₀ ℤ) :
    mapDomain Subtype.val c ∈ supported ℤ ℤ s :=
  mapDomain_mem_supported Subtype.val (s := univ) (fun a _ => a.2)
    (by rw [supported_univ]; exact Submodule.mem_top)

lemma exists_val_eq {α : Type*} {s : Set α} {c : α →₀ ℤ} (hc : c ∈ supported ℤ ℤ s) :
    ∃ c' : s →₀ ℤ, mapDomain Subtype.val c' = c := by
  rw [show s = Subtype.val '' (univ : Set s) by simp, ← lmapDomain_supported] at hc
  obtain ⟨c', -, rfl⟩ := hc
  exact ⟨c', rfl⟩

/-- **Subtrees are invariant under graph automorphisms** (in preimage form). -/
theorem SubTree.preimage {Vs : Set V} {Es : Set E} (ht : SubTree src tgt Vs Es) (σV : V ≃ V)
    (σE : E ≃ E) (hs : ∀ e, src (σE e) = σV (src e)) (htg : ∀ e, tgt (σE e) = σV (tgt e)) :
    SubTree src tgt (σV ⁻¹' Vs) (σE ⁻¹' Es) where
  nonempty := by
    obtain ⟨v, hv⟩ := ht.nonempty
    exact ⟨σV.symm v, by simpa using hv⟩
  inj := by
    classical
    intro c hc hc0
    have hmem : mapDomain σE c ∈ supported ℤ ℤ Es := mapDomain_mem_supported σE (fun _ h => h) hc
    have := ht.inj _ hmem (by rw [bd_mapDomain σV σE hs htg, hc0, mapDomain_zero])
    exact mapDomain_injective σE.injective (this.trans mapDomain_zero.symm)
  conn := by
    classical
    intro z hz hz0
    have hmem : mapDomain σV z ∈ supported ℤ ℤ Vs := mapDomain_mem_supported σV (fun _ h => h) hz
    obtain ⟨c, hc, hbd⟩ := ht.conn _ hmem (by rw [aug_mapDomain', hz0])
    refine ⟨mapDomain σE.symm c, ?_, ?_⟩
    · exact mapDomain_mem_supported σE.symm (fun e he => by simpa using he) hc
    · apply mapDomain_injective σV.injective
      rw [← bd_mapDomain σV σE hs htg, ← mapDomain_comp, show σE ∘ σE.symm = id from
        funext σE.apply_symm_apply, mapDomain_id, hbd]

/-- The components of a forest are subtrees. -/
theorem subTree_component {Vy : Set V} {Ey : Set E}
    (hinj : ∀ c ∈ supported ℤ ℤ Ey, bd src tgt c = 0 → c = 0) {a : V} (ha : a ∈ Vy) :
    SubTree src tgt {v | v ∈ Vy ∧ conn src tgt Ey a v} {e | e ∈ Ey ∧ conn src tgt Ey a (src e)} where
  nonempty := ⟨a, ha, conn_refl _ _⟩
  inj := fun c hc => hinj c (supported_sep_le _ _ hc)
  conn := conn_of_paths a fun v hv => by
    obtain ⟨c, hc, hbd⟩ := exists_path_chain hv.2
    exact ⟨c, hc, hbd⟩

lemma closed_component {Vy : Set V} {Ey : Set E} (hcl : Closed src tgt Vy Ey) (a : V) :
    Closed src tgt {v | v ∈ Vy ∧ conn src tgt Ey a v} {e | e ∈ Ey ∧ conn src tgt Ey a (src e)} :=
  fun e he => ⟨⟨(hcl e he.1).1, he.2⟩, ⟨(hcl e he.1).2, conn_trans he.2 (conn_edge he.1)⟩⟩

/-! ### Fixed points -/

/-- A subtree is a tree on the subtypes. -/
theorem SubTree.isTree {Vs : Set V} {Es : Set E} (ht : SubTree src tgt Vs Es)
    (hcl : Closed src tgt Vs Es) :
    IsTree (fun e : Es => (⟨src e, (hcl e e.2).1⟩ : Vs)) (fun e => ⟨tgt e, (hcl e e.2).2⟩) := by
  have hb : ∀ c : Es →₀ ℤ, mapDomain Subtype.val
      (bd (fun e : Es => (⟨src e, (hcl e e.2).1⟩ : Vs)) (fun e => ⟨tgt e, (hcl e e.2).2⟩) c) =
      bd src tgt (mapDomain Subtype.val c) :=
    fun c => (bd_mapDomain (src := fun e : Es => (⟨src e, (hcl e e.2).1⟩ : Vs))
      (tgt := fun e : Es => (⟨tgt e, (hcl e e.2).2⟩ : Vs)) (src' := src) (tgt' := tgt)
      Subtype.val Subtype.val (fun _ => rfl) (fun _ => rfl) c).symm
  have hsupE : ∀ c : Es →₀ ℤ, mapDomain Subtype.val c ∈ supported ℤ ℤ Es := val_mem_supported
  refine ⟨?_, ?_, ?_⟩
  · obtain ⟨v, hv⟩ := ht.nonempty
    exact ⟨⟨v, hv⟩⟩
  · intro c₁ c₂ h
    rw [← sub_eq_zero] at h ⊢
    rw [← map_sub] at h
    have := ht.inj _ (hsupE (c₁ - c₂)) (by rw [← hb, h, mapDomain_zero])
    exact mapDomain_injective Subtype.val_injective (this.trans mapDomain_zero.symm)
  · intro z hz
    have hzV : mapDomain Subtype.val z ∈ supported ℤ ℤ Vs := val_mem_supported z
    obtain ⟨c, hc, hbd⟩ := ht.conn _ hzV (by rw [aug_mapDomain', hz])
    obtain ⟨c', rfl⟩ := exists_val_eq hc
    refine ⟨c', mapDomain_injective Subtype.val_injective ?_⟩
    rw [hb]; exact hbd

/-- **A group acting on a finite subtree fixes a vertex.** -/
theorem SubTree.exists_fixed [Finite V] [Finite E] {Vs : Set V} {Es : Set E}
    (ht : SubTree src tgt Vs Es) (hcl : Closed src tgt Vs Es) (P : Type*) [Group P]
    [MulAction P V] [MulAction P E] (hs : ∀ (g : P) e, src (g • e) = g • src e)
    (htg : ∀ (g : P) e, tgt (g • e) = g • tgt e) (hV : ∀ (g : P), ∀ v ∈ Vs, g • v ∈ Vs)
    (hE : ∀ (g : P), ∀ e ∈ Es, g • e ∈ Es) : ∃ v ∈ Vs, ∀ g : P, g • v = v := by
  let := subAction (G := P) (· ∈ Vs) hV
  let := subAction (G := P) (· ∈ Es) hE
  obtain ⟨⟨v, hv⟩, hfix⟩ := IsTree.exists_fixed _ (ht.isTree hcl) rfl P
    (fun g e => Subtype.ext (hs g e.1)) (fun g e => Subtype.ext (htg g e.1))
  exact ⟨v, hv, fun g => congrArg Subtype.val (hfix g)⟩

/-! ### Cuts and adjacency chains -/

/-- **Cut lemma.** If `a ∈ S`, `b ∉ S` are connected through `Es`, some edge of `Es` has
exactly one endpoint in `S`. -/
theorem cut_of_conn {Es : Set E} (S : Set V) {a b : V} (h : conn src tgt Es a b)
    (ha : a ∈ S) (hb : b ∉ S) : ∃ e ∈ Es, Xor (src e ∈ S) (tgt e ∈ S) := by
  by_contra hno
  have key : ∀ x y, conn src tgt Es x y → (x ∈ S ↔ y ∈ S) := by
    intro x y hxy
    induction hxy with
    | rel x y hxy =>
      obtain ⟨e, he, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ := hxy
      · by_contra hne; exact hno ⟨e, he, (xor_iff_not_iff _ _).mpr hne⟩
      · by_contra hne; exact hno ⟨e, he, (xor_iff_not_iff _ _).mpr fun h => hne h.symm⟩
    | refl => exact Iff.rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  exact hb ((key a b h).mp ha)

lemma adj_symm {Es : Set E} {a b : V} (h : adj src tgt Es a b) : adj src tgt Es b a := by
  obtain ⟨e, he, h⟩ := h
  exact ⟨e, he, h.symm⟩

/-- Connectivity as a chain of adjacencies. -/
lemma reflTransGen_of_conn {Es : Set E} {a b : V} (h : conn src tgt Es a b) :
    Relation.ReflTransGen (adj src tgt Es) a b := by
  induction h with
  | rel x y hxy => exact Relation.ReflTransGen.single hxy
  | refl => exact Relation.ReflTransGen.refl
  | symm _ _ _ ih =>
    clear * - ih
    induction ih with
    | refl => exact Relation.ReflTransGen.refl
    | tail _ hbc ih2 => exact Relation.ReflTransGen.head (adj_symm hbc) ih2
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2


end CDCompact.Graph
