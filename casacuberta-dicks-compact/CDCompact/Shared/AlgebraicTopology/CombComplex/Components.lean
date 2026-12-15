/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops
import CDCompact.Shared.AlgebraicTopology.Smith.IntegralFixed
import CDCompact.Shared.AlgebraicTopology.CombComplex.Graph
import CDCompact.Shared.AlgebraicTopology.Smith.RelExact

/-!
# Components of the fixed part of a combinatorial complex

The `G`-fixed edges form a graph on the vertices. Its connectivity `gconn` defines the components
of `K^G`. For a class `S`, the cell family `cf S` consists of the fixed vertices in `S`, the
fixed edges with source in `S`, and the fixed 2-cells with base vertex in `S`. Every fixed cell
lies in the component of its *anchor*: the cell itself, its source, or its base. Unlike the CW
case, no topology is needed. A fixed 2-cell's attaching walk uses fixed edges connected to its
base (`walk_conn`), so `cf S` is closed under `∂` (`famClosed_cf`).

`exactAt_cf`: if `K^G` has `H̃_q = 0` for `q ≥ 1`, each component is acyclic.
-/

open Finsupp Set CDCompact.Smith

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-- The `G`-fixed edges. -/
def Fe : Set K.E := {e | ∀ g : G, g • e = e}

/-- Connectivity through fixed edges. -/
def gconn : K.V → K.V → Prop := Graph.conn K.src K.tgt K.Fe

lemma fixed_src {e : K.E} (he : e ∈ K.Fe) (g : G) : g • K.src e = K.src e := by
  rw [← K.smul_src, he g]
lemma fixed_tgt {e : K.E} (he : e ∈ K.Fe) (g : G) : g • K.tgt e = K.tgt e := by
  rw [← K.smul_tgt, he g]

lemma walk_conn : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l →
    (∀ p ∈ l, p.1 ∈ K.Fe) → ∀ p ∈ l, K.gconn x (K.src p.1)
  | x, [], _, _ => fun p hp => absurd hp List.not_mem_nil
  | x, q :: l, hw, hF => by
    intro p hp
    have hq : q.1 ∈ K.Fe := hF q List.mem_cons_self
    obtain ⟨e, b⟩ := q
    have hstart := hw.1
    -- `x` is connected to both endpoints of `e`
    have hxs : K.gconn x (K.src e) := by
      cases b
      · simp only [stStart] at hstart
        rw [← hstart]; exact Graph.conn_symm (Graph.conn_edge hq)
      · simp only [stStart] at hstart
        rw [← hstart]; exact Graph.conn_refl _ _
    have hxe : K.gconn x (stEnd K.src K.tgt (e, b)) := by
      cases b
      · exact hxs
      · exact Graph.conn_trans hxs (Graph.conn_edge hq)
    rcases List.mem_cons.mp hp with rfl | hp'
    · exact hxs
    · exact Graph.conn_trans hxe
        (walk_conn _ l hw.2 (fun p hp => hF p (List.mem_cons_of_mem _ hp)) p hp')

/-- The anchor vertex of a cell of dimension `n`. -/
def anchor : ∀ n, K.S (n + 2) → K.V
  | 0 => id
  | 1 => K.src
  | 2 => K.base
  | _ + 3 => fun x => isEmptyElim (α := PEmpty) x

lemma anchor_fixed : ∀ n (s : K.S (n + 2)), s ∈ K.perm.FixOf ((⊤ : Subgroup G) : Set G) (n + 2) →
    ∀ g : G, g • K.anchor n s = K.anchor n s
  | 0, s, hs, g => hs g trivial
  | 1, s, hs, g => K.fixed_src (fun g => hs g trivial) g
  | 2, s, hs, g => by
    change g • K.base s = K.base s
    rw [← K.smul_base, show g • s = s from hs g trivial]
  | _ + 3, s, _, _ => isEmptyElim (α := PEmpty) s

/-- The cells of the component `S`. -/
def cf (S : Set K.V) : ∀ m, Set (K.S m)
  | 0 => univ
  | 1 => univ
  | n + 2 => {s | s ∈ K.perm.FixOf ((⊤ : Subgroup G) : Set G) (n + 2) ∧ K.anchor n s ∈ S}

/-- A class of `gconn`. -/
def IsClass (S : Set K.V) : Prop := ∀ v w, v ∈ S → K.gconn v w → w ∈ S

lemma famClosed_cf {S : Set K.V} (hS : K.IsClass S) : FamClosed K.d (K.cf S) := by
  intro n z hz
  refine Smith.map_mem_of_supported _ _ (fun s hs => ?_) z hz
  match n, s, hs with
  | 0, _, _ => rw [show K.cf S 0 = univ from rfl, supported_univ]; exact Submodule.mem_top
  | 1, _, _ => rw [show K.cf S 1 = univ from rfl, supported_univ]; exact Submodule.mem_top
  | 2, e, ⟨he, heS⟩ =>
    change CDCompact.Tree.bd K.src K.tgt (single e 1) ∈ _
    rw [CDCompact.Tree.bd_single, one_smul]
    have he' : e ∈ K.Fe := fun g => he g trivial
    refine sub_mem (single_mem_supported ℤ 1 ⟨fun g _ => K.fixed_tgt he' g, ?_⟩)
      (single_mem_supported ℤ 1 ⟨fun g _ => K.fixed_src he' g, heS⟩)
    exact hS _ _ heS (Graph.conn_edge he')
  | 3, σ, ⟨hσ, hσS⟩ =>
    rw [d_three_single, one_smul]
    have hF : ∀ p ∈ K.walk σ, p.1 ∈ K.Fe := fun p hp g => K.fixed_of_mem_walk (hσ g trivial) hp
    refine supported_mono ?_ (K.mem_supported_walkChain (K.walk σ))
    rintro e ⟨b, hb⟩
    exact ⟨fun g _ => hF (e, b) hb g, hS _ _ hσS (K.walk_conn _ _ (K.isWalk σ) hF (e, b) hb)⟩
  | _ + 4, _, _ => simp

/-- The class of a fixed vertex. -/
def cls (a : K.V) : Set K.V := {v | K.gconn a v}

lemma isClass_cls (a : K.V) : K.IsClass (K.cls a) := fun _ _ hv hvw => Graph.conn_trans hv hvw

lemma cls_eq_of_mem {a b : K.V} (h : b ∈ K.cls a) : K.cls a = K.cls b := by
  ext v
  exact ⟨fun hv => Graph.conn_trans (Graph.conn_symm h) hv, fun hv => Graph.conn_trans h hv⟩

lemma cf_subset_fix (S : Set K.V) : ∀ m, K.cf S m ⊆ K.perm.FixOf ((⊤ : Subgroup G) : Set G) m
  | 0 => fun s => isEmptyElim (α := PEmpty) s
  | 1 => fun _ _ _ _ => rfl
  | n + 2 => fun _ hs => hs.1

/-- **Components are acyclic.** -/
theorem exactAt_cf {a : K.V} (ha : ∀ g : G, g • a = a)
    (hZ : ∀ q, ExactAt K.d (fun n => supported ℤ ℤ (K.perm.FixOf ((⊤ : Subgroup G) : Set G) n))
      (q + 2)) (m : ℕ) :
    ExactAt K.d (fun n => supported ℤ ℤ (K.cf (K.cls a) n)) m := by
  classical
  intro z hz hdz
  match m, z, hz, hdz with
  | 0, z, _, _ =>
    refine ⟨single a (z PUnit.unit), single_mem_supported ℤ _ ⟨fun g _ => ha g, Graph.conn_refl _ _⟩, ?_⟩
    change K.d 1 _ = z
    rw [d_one_apply]
    ext; simp [CDCompact.Tree.aug]
  | 1, z, hz, hdz =>
    change K.d 1 z = 0 at hdz
    rw [d_one_apply, single_eq_zero] at hdz
    obtain ⟨c, hc, hbd⟩ := Graph.conn_of_paths (Vs := K.cf (K.cls a) 2) (Es := K.cf (K.cls a) 3)
      (src := K.src) (tgt := K.tgt) a (fun v hv => by
        obtain ⟨c, hc, hbd⟩ := Graph.exists_path_chain hv.2
        exact ⟨c, supported_mono (show {e | e ∈ K.Fe ∧ Graph.conn K.src K.tgt K.Fe a (K.src e)} ⊆
          K.cf (K.cls a) 3 from fun e he => ⟨fun g _ => he.1 g, he.2⟩) hc, hbd⟩) z hz hdz
    exact ⟨c, hc, hbd⟩
  | 2, z, hz, hdz =>
    obtain ⟨w, hw, hdw⟩ := hZ 0 z (supported_mono (K.cf_subset_fix _ 3) hz) hdz
    set S := K.cls a
    set wS := w.filter fun σ => K.base σ ∈ S
    have hwS : wS ∈ supported ℤ ℤ (K.cf S 4) := by
      rw [mem_supported]; intro σ hσ
      rw [Finset.mem_coe, Finsupp.mem_support_iff] at hσ
      have hσw : σ ∈ w.support := by
        rw [Finsupp.mem_support_iff]
        by_contra h; exact hσ (by rw [Finsupp.filter_apply]; split_ifs <;> simp [h])
      refine ⟨(mem_supported ℤ w).mp hw hσw, ?_⟩
      by_contra hb
      exact hσ (by rw [Finsupp.filter_apply]; exact if_neg (show K.base σ ∉ S from hb))
    refine ⟨wS, hwS, ?_⟩
    have hrest : ∀ e, K.src e ∈ S → K.d 3 (w - wS) e = 0 := by
      intro e he
      rw [← Finsupp.sum_single (w - wS), map_finsuppSum]
      simp only [Finsupp.sum, Finsupp.finsetSum_apply]
      refine Finset.sum_eq_zero fun σ hσ => ?_
      have hσw : σ ∈ w.support := by
        by_contra h
        rw [Finsupp.notMem_support_iff] at h
        apply Finsupp.mem_support_iff.mp hσ
        rw [Finsupp.sub_apply, h, Finsupp.filter_apply]; split_ifs <;> simp [h]
      have hσS : K.base σ ∉ S := by
        intro hb
        apply Finsupp.mem_support_iff.mp hσ
        rw [Finsupp.sub_apply, Finsupp.filter_apply, if_pos hb, sub_self]
      have hσfix : ∀ g : G, g • σ = σ := fun g => (mem_supported ℤ w).mp hw hσw g trivial
      rw [d_three_single]
      rw [Finsupp.smul_apply]
      have : walkChain (K.walk σ) e = 0 := by
        by_contra hne
        obtain ⟨b, hb⟩ : ∃ b, (e, b) ∈ K.walk σ :=
          (mem_supported ℤ _).mp (K.mem_supported_walkChain (K.walk σ))
            (Finsupp.mem_support_iff.mpr hne)
        have hF : ∀ p ∈ K.walk σ, p.1 ∈ K.Fe := fun p hp g => K.fixed_of_mem_walk (hσfix g) hp
        exact hσS (K.isClass_cls a _ _ he
          (Graph.conn_symm (K.walk_conn _ _ (K.isWalk σ) hF (e, b) hb)))
      rw [this, smul_zero]
    have hsplit : K.d 3 wS + K.d 3 (w - wS) = z := by rw [← map_add, add_sub_cancel, hdw]
    ext e
    by_cases he : K.src e ∈ S
    · rw [← hsplit, Finsupp.add_apply, hrest e he, add_zero]
    · have h1 : K.d 3 wS ∈ supported ℤ ℤ (K.cf S 3) := K.famClosed_cf (K.isClass_cls a) 3 wS hwS
      have h2 : e ∉ K.cf S 3 := fun h => he h.2
      rw [Finsupp.notMem_support_iff.mp (fun h => h2 ((mem_supported ℤ _).mp h1 h)),
        Finsupp.notMem_support_iff.mp (fun h => h2 ((mem_supported ℤ _).mp hz h))]
  | k + 3, z, hz, hdz =>
    obtain ⟨w, -, hdw⟩ := hZ (k + 1) z (supported_mono (K.cf_subset_fix _ _) hz) hdz
    have : IsEmpty (K.S (k + 1 + 2 + 2)) := inferInstanceAs (IsEmpty PEmpty)
    rw [show w = 0 from by ext s; exact isEmptyElim s, map_zero] at hdw
    exact ⟨0, zero_mem _, by rw [map_zero, hdw]⟩

end CDCompact.Comb.CombComplex
