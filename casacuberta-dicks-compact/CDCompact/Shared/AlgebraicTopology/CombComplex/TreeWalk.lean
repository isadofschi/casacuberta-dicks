/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Forest

/-!
# Closed walks in a tree are trivial in the free groupoid

Let `Es` be a forest of edges of `K` (injective boundary on `Es`-chains) and `Vs` a finite vertex
set containing all endpoints of `Es`, `Es`-connected to a root `r`.

`tree_potential`: there are morphisms `P v : r ⟶ v` (`v ∈ Vs`) with `P (tgt e) = P (src e) ≫ e`
for every `e ∈ Es`. `S` grows one vertex at a time along a crossing edge. A second edge from the new
vertex into `S` would give a nonzero cycle chain (`no_second_edge`).

`walkHom_tree_closed`: every closed `Es`-walk from a vertex of `Vs` is trivial. It telescopes:
`P x ≫ walk = P (end)`.
-/

open CategoryTheory Finsupp Set

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G} {Es : Set K.E}

/-- The signed single chain of a step. -/
noncomputable def sc (p : K.E × Bool) : K.E →₀ ℤ := if p.2 then single p.1 1 else -single p.1 1

lemma bd_sc (p : K.E × Bool) : CDCompact.Tree.bd K.src K.tgt (sc p) =
    single (stEnd K.src K.tgt p) 1 - single (stStart K.src K.tgt p) 1 := by
  rcases p with ⟨e, b⟩; cases b <;> simp [sc, stStart, stEnd]

lemma sc_apply_self (p : K.E × Bool) : sc p p.1 = if p.2 then 1 else -1 := by
  rcases p with ⟨e, b⟩; cases b <;> simp [sc]

lemma sc_apply_ne (p : K.E × Bool) {e : K.E} (h : e ≠ p.1) : sc p e = 0 := by
  rcases p with ⟨e', b⟩; cases b <;> simp [sc, Ne.symm h]

lemma sc_mem (p : K.E × Bool) (h : p.1 ∈ Es) : sc p ∈ supported ℤ ℤ Es := by
  rcases p with ⟨e, b⟩
  cases b
  · exact neg_mem (single_mem_supported ℤ 1 h)
  · exact single_mem_supported ℤ 1 h

/-- Edges of `Es` with both endpoints in `S`. -/
def inside (Es : Set K.E) (S : Set K.V) : Set K.E := {e | e ∈ Es ∧ K.src e ∈ S ∧ K.tgt e ∈ S}

variable (hTf : IsForestSet Es)

include hTf in
lemma no_loop {e : K.E} (he : e ∈ Es) (h : K.src e = K.tgt e) : False := by
  have := hTf (single e 1) (single_mem_supported ℤ 1 he) (by simp [h])
  simpa using congrArg (fun f => f e) this

include hTf in
/-- **No second edge**: two distinct steps from `S` to `w ∉ S` contradict the forest property. -/
lemma no_second_edge {S : Set K.V} {r w : K.V} (hconn : ∀ s ∈ S, Graph.conn K.src K.tgt (inside Es S) r s)
    (hw : w ∉ S) {p₁ p₂ : K.E × Bool} (h₁ : p₁.1 ∈ Es) (h₂ : p₂.1 ∈ Es)
    (hs₁ : stStart K.src K.tgt p₁ ∈ S) (hs₂ : stStart K.src K.tgt p₂ ∈ S)
    (he₁ : stEnd K.src K.tgt p₁ = w) (he₂ : stEnd K.src K.tgt p₂ = w) (hne : p₁.1 ≠ p₂.1) :
    False := by
  have hc := Graph.conn_trans (Graph.conn_symm (hconn _ hs₁)) (hconn _ hs₂)
  obtain ⟨c, hcs, hcb⟩ := Graph.exists_path_chain hc
  have hcS : c ∈ supported ℤ ℤ (inside Es S) := Graph.supported_sep_le _ _ hcs
  let z := c + sc p₂ - sc p₁
  have hz : z = 0 := by
    refine hTf z (sub_mem (add_mem (supported_mono (fun e (he : e ∈ inside Es S) => he.1) hcS)
      (sc_mem p₂ h₂))
      (sc_mem p₁ h₁)) ?_
    simp only [z, map_sub, map_add, hcb, bd_sc, he₁, he₂]
    abel
  have hnot : p₁.1 ∉ inside Es S := by
    rintro ⟨-, hs, ht⟩
    rcases p₁ with ⟨e, b⟩
    cases b
    · exact hw (he₁ ▸ hs)
    · exact hw (he₁ ▸ ht)
  have h0 := congrArg (fun f => f p₁.1) hz
  simp only [z, Finsupp.add_apply, Finsupp.sub_apply, Finsupp.zero_apply,
    (mem_supported' ℤ c).mp hcS _ hnot, sc_apply_ne p₂ hne, sc_apply_self] at h0
  split_ifs at h0 <;> omega

/-- A potential on `S`. -/
def IsPotential (r : K.V) (S : Set K.V) (P : ∀ v ∈ S, vtx K r ⟶ vtx K v) : Prop :=
  ∀ e ∈ Es, ∀ (hs : K.src e ∈ S) (ht : K.tgt e ∈ S), P _ ht = P _ hs ≫ edgeHom K e

lemma inside_mono {S S' : Set K.V} (h : S ⊆ S') : inside Es S ⊆ inside Es S' :=
  fun _ he => ⟨he.1, h he.2.1, h he.2.2⟩

lemma conn_insert {S : Set K.V} {r : K.V} (hconn : ∀ s ∈ S, Graph.conn K.src K.tgt (inside Es S) r s)
    {a w : K.V} (ha : a ∈ S) (hw : Graph.conn K.src K.tgt (inside Es (insert w S)) a w) :
    ∀ s ∈ insert w S, Graph.conn K.src K.tgt (inside Es (insert w S)) r s := by
  intro s hs
  rcases hs with rfl | hs
  · exact Graph.conn_trans (Graph.conn_mono (inside_mono (subset_insert _ _)) (hconn a ha)) hw
  · exact Graph.conn_mono (inside_mono (subset_insert _ _)) (hconn s hs)

include hTf in
/-- Grow a potential along an edge leaving `S` forwards. -/
lemma potential_insert_fwd {S : Set K.V} {r : K.V}
    (hconn : ∀ s ∈ S, Graph.conn K.src K.tgt (inside Es S) r s)
    (P : ∀ v ∈ S, vtx K r ⟶ vtx K v) (hP : IsPotential (Es := Es) r S P) {e₀ : K.E} (he₀ : e₀ ∈ Es)
    (hs : K.src e₀ ∈ S) (ht : K.tgt e₀ ∉ S) :
    ∃ P' : ∀ v ∈ insert (K.tgt e₀) S, vtx K r ⟶ vtx K v,
      IsPotential (Es := Es) r (insert (K.tgt e₀) S) P' := by
  classical
  let P' : ∀ v ∈ insert (K.tgt e₀) S, vtx K r ⟶ vtx K v := fun v hv =>
    if h : v = K.tgt e₀ then P _ hs ≫ edgeHom K e₀ ≫ eqToHom (congrArg (vtx K) h.symm)
    else P v (hv.resolve_left h)
  have hne : K.src e₀ ≠ K.tgt e₀ := fun h => ht (h ▸ hs)
  have hP'w : ∀ hv, P' (K.tgt e₀) hv = P _ hs ≫ edgeHom K e₀ := fun hv => by
    simp only [P', dite_eq_left rfl, eqToHom_refl, Category.comp_id]
  have hP'S : ∀ v (hv : v ∈ insert (K.tgt e₀) S) (h : v ≠ K.tgt e₀),
      P' v hv = P v (hv.resolve_left h) := fun v hv h => by simp only [P', dite_eq_right h]
  have hconnS := hconn
  refine ⟨P', fun e he hse hte => ?_⟩
  by_cases hsw : K.src e = K.tgt e₀
  · by_cases htw : K.tgt e = K.tgt e₀
    · exact (no_loop hTf he (hsw.trans htw.symm)).elim
    · have htS : K.tgt e ∈ S := hte.resolve_left htw
      by_cases hee : e = e₀
      · subst hee; exact (hne hsw).elim
      · exact (no_second_edge hTf hconnS ht (p₁ := (e, false)) (p₂ := (e₀, true)) he he₀ htS hs
          hsw rfl hee).elim
  · have hsS : K.src e ∈ S := hse.resolve_left hsw
    by_cases htw : K.tgt e = K.tgt e₀
    · by_cases hee : e = e₀
      · subst hee
        rw [hP'S _ hse hsw]
        exact hP'w hte
      · exact (no_second_edge hTf hconnS ht (p₁ := (e, true)) (p₂ := (e₀, true)) he he₀ hsS hs
          htw rfl hee).elim
    · rw [hP'S _ hse hsw, hP'S _ hte htw]
      exact hP e he hsS (hte.resolve_left htw)

include hTf in
/-- Grow a potential along an edge entering `S`. -/
lemma potential_insert_bwd {S : Set K.V} {r : K.V}
    (hconn : ∀ s ∈ S, Graph.conn K.src K.tgt (inside Es S) r s)
    (P : ∀ v ∈ S, vtx K r ⟶ vtx K v) (hP : IsPotential (Es := Es) r S P) {e₀ : K.E} (he₀ : e₀ ∈ Es)
    (ht : K.tgt e₀ ∈ S) (hs : K.src e₀ ∉ S) :
    ∃ P' : ∀ v ∈ insert (K.src e₀) S, vtx K r ⟶ vtx K v,
      IsPotential (Es := Es) r (insert (K.src e₀) S) P' := by
  classical
  let P' : ∀ v ∈ insert (K.src e₀) S, vtx K r ⟶ vtx K v := fun v hv =>
    if h : v = K.src e₀ then
      P _ ht ≫ Groupoid.inv (edgeHom K e₀) ≫ eqToHom (congrArg (vtx K) h.symm)
    else P v (hv.resolve_left h)
  have hne : K.tgt e₀ ≠ K.src e₀ := fun h => hs (h ▸ ht)
  have hP'w : ∀ hv, P' (K.src e₀) hv = P _ ht ≫ Groupoid.inv (edgeHom K e₀) := fun hv => by
    simp only [P', dite_eq_left rfl, eqToHom_refl, Category.comp_id]
  have hP'S : ∀ v (hv : v ∈ insert (K.src e₀) S) (h : v ≠ K.src e₀),
      P' v hv = P v (hv.resolve_left h) := fun v hv h => by simp only [P', dite_eq_right h]
  refine ⟨P', fun e he hse hte => ?_⟩
  by_cases htw : K.tgt e = K.src e₀
  · by_cases hsw : K.src e = K.src e₀
    · exact (no_loop hTf he (hsw.trans htw.symm)).elim
    · have hsS : K.src e ∈ S := hse.resolve_left hsw
      by_cases hee : e = e₀
      · subst hee; exact (hne htw).elim
      · exact (no_second_edge hTf hconn hs (p₁ := (e, true)) (p₂ := (e₀, false)) he he₀ hsS ht
          htw rfl hee).elim
  · have htS : K.tgt e ∈ S := hte.resolve_left htw
    by_cases hsw : K.src e = K.src e₀
    · by_cases hee : e = e₀
      · subst hee
        rw [hP'S _ hte htw, hP'w hse, Category.assoc]
        simp [Groupoid.inv_eq_inv]
      · exact (no_second_edge hTf hconn hs (p₁ := (e, false)) (p₂ := (e₀, false)) he he₀ htS ht
          hsw rfl hee).elim
    · rw [hP'S _ hse hsw, hP'S _ hte htw]
      exact hP e he (hse.resolve_left hsw) htS

/-- A crossing edge out of `S`. -/
lemma exists_crossing {S : Set K.V} {a b : K.V} (h : Graph.conn K.src K.tgt Es a b) (ha : a ∈ S)
    (hb : b ∉ S) : ∃ e ∈ Es, (K.src e ∈ S ∧ K.tgt e ∉ S) ∨ (K.tgt e ∈ S ∧ K.src e ∉ S) := by
  by_contra hno
  push Not at hno
  have key : ∀ x y, Graph.conn K.src K.tgt Es x y → (x ∈ S ↔ y ∈ S) := by
    intro x y hxy
    induction hxy with
    | rel x y hxy =>
      obtain ⟨e, he, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ := hxy
      · exact ⟨(hno e he).1, (hno e he).2⟩
      · exact ⟨(hno e he).2, (hno e he).1⟩
    | refl => exact Iff.rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  exact hb ((key a b h).mp ha)

include hTf in
/-- **A finite tree has a potential in the free groupoid.** -/
theorem tree_potential {Vs : Set K.V} (hVs : Vs.Finite) {r : K.V} (hr : r ∈ Vs)
    (hcl : ∀ e ∈ Es, K.src e ∈ Vs ∧ K.tgt e ∈ Vs)
    (hconn : ∀ v ∈ Vs, Graph.conn K.src K.tgt Es r v) :
    ∃ P : ∀ v ∈ Vs, vtx K r ⟶ vtx K v, IsPotential (Es := Es) r Vs P := by
  suffices h : ∀ n (S : Set K.V), S ⊆ Vs → (Vs \ S).ncard = n → r ∈ S →
      (∀ s ∈ S, Graph.conn K.src K.tgt (inside Es S) r s) →
      (∃ P : ∀ v ∈ S, vtx K r ⟶ vtx K v, IsPotential (Es := Es) r S P) →
      ∃ P : ∀ v ∈ Vs, vtx K r ⟶ vtx K v, IsPotential (Es := Es) r Vs P by
    refine h _ {r} (singleton_subset_iff.mpr hr) rfl rfl ?_ ?_
    · intro s hs; rw [mem_singleton_iff.mp hs]; exact Graph.conn_refl _ _
    · refine ⟨fun v hv => eqToHom (congrArg (vtx K) (mem_singleton_iff.mp hv).symm),
        fun e he hs ht => (no_loop hTf he ((mem_singleton_iff.mp hs).trans
          (mem_singleton_iff.mp ht).symm)).elim⟩
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro S hSV hn hrS hcS ⟨P, hP⟩
  by_cases hSeq : S = Vs
  · subst hSeq; exact ⟨P, hP⟩
  obtain ⟨v, hvV, hvS⟩ : ∃ v ∈ Vs, v ∉ S := by
    by_contra h; push Not at h; exact hSeq (subset_antisymm hSV h)
  obtain ⟨e₀, he₀, hcross⟩ := exists_crossing (hconn v hvV) hrS hvS
  have hfin : (Vs \ S).Finite := hVs.sdiff
  rcases hcross with ⟨hs, ht⟩ | ⟨ht, hs⟩
  · obtain ⟨P', hP'⟩ := potential_insert_fwd hTf hcS P hP he₀ hs ht
    have hmem : K.tgt e₀ ∈ Vs \ S := ⟨(hcl e₀ he₀).2, ht⟩
    refine ih _ ?_ (insert (K.tgt e₀) S) (insert_subset (hcl e₀ he₀).2 hSV) rfl
      (mem_insert_of_mem _ hrS)
      (conn_insert hcS hs (Graph.conn_edge ⟨he₀, mem_insert_of_mem _ hs, mem_insert _ _⟩))
      ⟨P', hP'⟩
    rw [← hn, show Vs \ insert (K.tgt e₀) S = (Vs \ S) \ {K.tgt e₀} by ext; simp; tauto]
    exact ncard_sdiff_singleton_lt_of_mem hmem hfin
  · obtain ⟨P', hP'⟩ := potential_insert_bwd hTf hcS P hP he₀ ht hs
    have hmem : K.src e₀ ∈ Vs \ S := ⟨(hcl e₀ he₀).1, hs⟩
    refine ih _ ?_ (insert (K.src e₀) S) (insert_subset (hcl e₀ he₀).1 hSV) rfl
      (mem_insert_of_mem _ hrS)
      (conn_insert hcS ht (Graph.conn_symm
        (Graph.conn_edge ⟨he₀, mem_insert _ _, mem_insert_of_mem _ ht⟩)))
      ⟨P', hP'⟩
    rw [← hn, show Vs \ insert (K.src e₀) S = (Vs \ S) \ {K.src e₀} by ext; simp; tauto]
    exact ncard_sdiff_singleton_lt_of_mem hmem hfin

/-- Walks in a tree telescope against a potential. -/
lemma potential_walk {Vs : Set K.V} {r : K.V} (hcl : ∀ e ∈ Es, K.src e ∈ Vs ∧ K.tgt e ∈ Vs)
    (P : ∀ v ∈ Vs, vtx K r ⟶ vtx K v) (hP : IsPotential (Es := Es) r Vs P)
    (l : List (K.E × Bool)) : ∀ (x : K.V) (hx : x ∈ Vs) (h : IsWalk K.src K.tgt x l)
      (_ : ∀ p ∈ l, p.1 ∈ Es) (hend : walkEnd K.src K.tgt x l ∈ Vs),
      P x hx ≫ walkHom K x l h = P _ hend := by
  induction l with
  | nil => intro x hx h _ hend; exact Category.comp_id _
  | cons p l ih =>
    intro x hx h hl hend
    obtain ⟨h1, h2⟩ := h
    subst h1
    rcases p with ⟨e, b⟩
    have he : e ∈ Es := hl (e, b) List.mem_cons_self
    have hmid : stEnd K.src K.tgt (e, b) ∈ Vs := by
      cases b
      · exact (hcl e he).1
      · exact (hcl e he).2
    have ih' := ih _ hmid h2 (fun p hp => hl p (List.mem_cons_of_mem _ hp)) hend
    have hstep : P _ hx ≫ stepHom K (e, b) = P _ hmid := by
      cases b
      · show P (K.tgt e) hx ≫ Groupoid.inv (edgeHom K e) = P (K.src e) hmid
        rw [hP e he hmid hx]
        simp [Groupoid.inv_eq_inv]
      · exact (hP e he hx hmid).symm
    simp only [walkHom, eqToHom_refl, Category.id_comp]
    calc P _ hx ≫ stepHom K (e, b) ≫ walkHom K _ l h2
        = (P _ hx ≫ stepHom K (e, b)) ≫ walkHom K _ l h2 := (Category.assoc _ _ _).symm
      _ = P _ hmid ≫ walkHom K _ l h2 := by rw [hstep]
      _ = _ := ih'

include hTf in
/-- **Closed walks in a finite tree are trivial in the free groupoid.** -/
theorem walkHom_tree_closed {Vs : Set K.V} (hVs : Vs.Finite)
    (hcl : ∀ e ∈ Es, K.src e ∈ Vs ∧ K.tgt e ∈ Vs)
    (hconn : ∀ v ∈ Vs, ∀ w ∈ Vs, Graph.conn K.src K.tgt Es v w)
    {x : K.V} (hx : x ∈ Vs) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l)
    (hl : ∀ p ∈ l, p.1 ∈ Es) (hc : walkEnd K.src K.tgt x l = x) :
    walkHom K x l h ≫ eqToHom (congrArg (vtx K) hc) = 𝟙 _ := by
  obtain ⟨P, hP⟩ := tree_potential hTf hVs hx hcl (hconn x hx)
  have hxe : walkEnd K.src K.tgt x l ∈ Vs := by rw [hc]; exact hx
  have key := potential_walk hcl P hP l x hx h hl hxe
  have : walkHom K x l h = Groupoid.inv (P x hx) ≫ P _ hxe := by
    rw [← key]; simp [Groupoid.inv_eq_inv]
  rw [this]
  have hPc : ∀ (y : K.V) (hy : y ∈ Vs) (hxy : y = x),
      Groupoid.inv (P x hx) ≫ P y hy ≫ eqToHom (congrArg (vtx K) hxy) = 𝟙 _ := by
    rintro y hy rfl; simp [Groupoid.inv_eq_inv]
  rw [Category.assoc]
  exact hPc _ _ hc

end CDCompact.Comb.CombComplex
