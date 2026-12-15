/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic
import TauCeti.AlgebraicTopology.SimplicialComplex.Maps

/-!
# An equivariant triangulation of a combinatorial `G`-2-complex

For `K : CombComplex G` we build an abstract simplicial complex `K.tri` on the vertex type
`K.TV`, with a `G`-action by simplicial automorphisms:
* every vertex `v x` of `K`;
* two points `ep e 0`, `ep e 1` on each edge `e`, which is subdivided as
  `src e — ep e 0 — ep e 1 — tgt e` (three segments, so loops and multiple edges stay simplicial);
* a ring `ring σ k` (`k < nr σ`) and a center `ctr σ` in each 2-cell `σ`.

The boundary of `σ` is the cyclic list `bnd σ` of length `3 · len (walk σ)`, read off the walk.
The disk of `σ` consists of the triangles `{c, r_k, r_{k+1}}`, `{r_k, r_{k+1}, b_{k+1}}` and
`{r_k, b_k, b_{k+1}}`. The ring separates the repetitions of the boundary walk. For an empty walk
the ring has `3` vertices and the collar triangles are `{r_k, r_{k+1}, base σ}` (a sphere).

The **key** `key : K.TV → ℕ × ℕ` (level, index) is `G`-invariant and injective on every
generating simplex. The linear order on `K.TV` compares keys first, so every `g` is strictly
increasing on every simplex.
-/

open Finset

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-! ### Ring sizes and boundary lists -/

/-- The number of ring vertices of `σ`. -/
def nr (σ : K.F) : ℕ := if (K.walk σ).length = 0 then 3 else 3 * (K.walk σ).length

lemma three_le_nr (σ : K.F) : 3 ≤ K.nr σ := by
  unfold nr; split_ifs with h <;> omega

lemma walk_length_smul (g : G) (σ : K.F) : (K.walk (g • σ)).length = (K.walk σ).length := by
  rw [K.smul_walk, List.length_map]

lemma nr_smul (g : G) (σ : K.F) : K.nr (g • σ) = K.nr σ := by
  simp only [nr, walk_length_smul]

/-- The vertices of the triangulation. -/
inductive TV
  | v : K.V → TV
  | ep : K.E → Fin 2 → TV
  | ring (σ : K.F) (k : ℕ) (hk : k < K.nr σ) : TV
  | ctr : K.F → TV

namespace TV

variable {K}

/-- The `G`-action on vertices. -/
def smul (g : G) : K.TV → K.TV
  | v x => v (g • x)
  | ep e i => ep (g • e) i
  | ring σ k hk => ring (g • σ) k (by rwa [K.nr_smul])
  | ctr σ => ctr (g • σ)

instance : MulAction G K.TV where
  smul := smul
  one_smul w := by change smul 1 w = w; cases w <;> simp [smul]
  mul_smul g h w := by
    change smul (g * h) w = smul g (smul h w); cases w <;> simp [smul, mul_smul]

@[simp] lemma smul_v (g : G) (x : K.V) : g • (v x : K.TV) = v (g • x) := rfl
@[simp] lemma smul_ep (g : G) (e : K.E) (i : Fin 2) : g • (ep e i : K.TV) = ep (g • e) i := rfl
@[simp] lemma smul_ring (g : G) (σ : K.F) (k : ℕ) (hk : k < K.nr σ) :
    g • (ring σ k hk : K.TV) = ring (g • σ) k (by rwa [K.nr_smul]) := rfl
@[simp] lemma smul_ctr (g : G) (σ : K.F) : g • (ctr σ : K.TV) = ctr (g • σ) := rfl

/-- The key (level, index). -/
def key : K.TV → ℕ × ℕ
  | v _ => (0, 0)
  | ep _ i => (1, i)
  | ring _ k _ => (2, k)
  | ctr _ => (3, 0)

@[simp] lemma key_smul (g : G) (w : K.TV) : key (g • w) = key w := by cases w <;> rfl

end TV

open TV

/-- The three boundary points contributed by a signed edge. -/
def stepPts (p : K.E × Bool) : List K.TV :=
  if p.2 then [v (K.src p.1), ep p.1 0, ep p.1 1] else [v (K.tgt p.1), ep p.1 1, ep p.1 0]

/-- The boundary list of a 2-cell, of length `3 · len (walk σ)`. -/
def bnd (σ : K.F) : List K.TV := (K.walk σ).flatMap K.stepPts

lemma stepPts_smul (g : G) (p : K.E × Bool) :
    K.stepPts (g • p.1, p.2) = (K.stepPts p).map (g • ·) := by
  rcases p with ⟨e, b⟩
  cases b <;> simp [stepPts, K.smul_src, K.smul_tgt]

lemma bnd_smul (g : G) (σ : K.F) : K.bnd (g • σ) = (K.bnd σ).map (g • ·) := by
  simp only [bnd, K.smul_walk, List.flatMap_map, List.map_flatMap]
  exact congrArg (fun f => List.flatMap f (K.walk σ)) (funext fun p => K.stepPts_smul g p)

lemma length_bnd (σ : K.F) : (K.bnd σ).length = 3 * (K.walk σ).length := by
  simp only [bnd, List.length_flatMap]
  induction K.walk σ with
  | nil => simp
  | cons p l ih =>
    simp only [List.map_cons, List.sum_cons, ih, List.length_cons]
    have : (K.stepPts p).length = 3 := by unfold stepPts; split_ifs <;> rfl
    rw [this]; ring

lemma length_bnd_of_ne (σ : K.F) (h : (K.walk σ).length ≠ 0) : (K.bnd σ).length = K.nr σ := by
  simp [length_bnd, nr, h]

/-- The `k`-th boundary point (cyclically); the base vertex when the walk is empty. -/
def bpt (σ : K.F) (k : ℕ) : K.TV :=
  (K.bnd σ).getD (k % (K.bnd σ).length) (v (K.base σ))

lemma bpt_smul (g : G) (σ : K.F) (k : ℕ) : K.bpt (g • σ) k = g • K.bpt σ k := by
  simp only [bpt, bnd_smul, List.length_map, List.getD_eq_getElem?_getD, List.getElem?_map,
    K.smul_base]
  cases (K.bnd σ)[k % (K.bnd σ).length]? <;> simp

/-- The ring vertex `r_k` of `σ` (indices mod `nr σ`). -/
def rv (σ : K.F) (k : ℕ) : K.TV := ring σ (k % K.nr σ) (Nat.mod_lt _ (by have := K.three_le_nr σ; omega))

lemma rv_smul (g : G) (σ : K.F) (k : ℕ) : K.rv (g • σ) k = g • K.rv σ k := by
  simp only [rv, smul_ring, K.nr_smul]

/-! ### The vertex order -/

namespace TV

variable {K}

/-- The order embedding: key first, then an arbitrary injective label. -/
noncomputable def ord (w : K.TV) : Lex (Lex (ℕ × ℕ) × Cardinal.{0}) :=
  toLex (toLex (key w), embeddingToCardinal w)

lemma ord_injective : Function.Injective (ord (K := K)) := fun a b h => by
  simp only [ord, toLex_inj, Prod.mk.injEq] at h
  exact embeddingToCardinal.injective h.2

/-- Vertices are ordered by key first. -/
noncomputable instance : LinearOrder K.TV := LinearOrder.lift' ord ord_injective

lemma lt_iff_key {a b : K.TV} (h : key a ≠ key b) : a < b ↔ toLex (key a) < toLex (key b) := by
  change ord a < ord b ↔ _
  simp only [ord, Prod.Lex.toLex_lt_toLex, toLex_inj, h, false_and, or_false]

/-- Group elements preserve the order of vertices with distinct keys. -/
lemma smul_lt_smul {a b : K.TV} (h : key a ≠ key b) (g : G) (hab : a < b) : g • a < g • b := by
  have h' : key (g • a) ≠ key (g • b) := by simpa using h
  rw [lt_iff_key h']; rw [lt_iff_key h] at hab; simpa using hab

end TV

/-! ### Generating simplices -/


/-- The generating simplices of `σ`'s disk, for `k < nr σ`. -/
def diskGen (σ : K.F) (k : ℕ) : List (Finset K.TV) :=
  if (K.walk σ).length = 0 then
    [{ctr σ, K.rv σ k, K.rv σ (k + 1)}, {K.rv σ k, K.rv σ (k + 1), v (K.base σ)}]
  else
    [{ctr σ, K.rv σ k, K.rv σ (k + 1)}, {K.rv σ k, K.rv σ (k + 1), K.bpt σ (k + 1)},
      {K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)}]

/-- The three segments of an edge. -/
def edgeGen (e : K.E) : List (Finset K.TV) :=
  [{v (K.src e), ep e 0}, {ep e 0, ep e 1}, {ep e 1, v (K.tgt e)}]

/-- The generating simplices. -/
def Gen : Set (Finset K.TV) :=
  {s | (∃ w, s = {w}) ∨ (∃ e, s ∈ K.edgeGen e) ∨ ∃ σ, ∃ k < K.nr σ, s ∈ K.diskGen σ k}

/-- **The triangulation**: nonempty subsets of generating simplices. -/
def tri : AbstractSimplicialComplex K.TV where
  faces := {s | s.Nonempty ∧ ∃ t ∈ K.Gen, s ⊆ t}
  isRelLowerSet_faces := fun {s} hs => ⟨hs.1, fun t hts ht => ⟨ht, by
    obtain ⟨u, hu, hsu⟩ := hs.2; exact ⟨u, hu, hts.trans hsu⟩⟩⟩
  singleton_mem w := ⟨singleton_nonempty w, {w}, Or.inl ⟨w, rfl⟩, subset_rfl⟩

lemma mem_tri {s : Finset K.TV} : s ∈ K.tri.faces ↔ s.Nonempty ∧ ∃ t ∈ K.Gen, s ⊆ t := Iff.rfl

/-! ### Invariance -/

open scoped Pointwise

lemma diskGen_smul (g : G) (σ : K.F) (k : ℕ) :
    K.diskGen (g • σ) k = (K.diskGen σ k).map (g • ·) := by
  simp only [diskGen, walk_length_smul, rv_smul, bpt_smul, K.smul_base]
  split_ifs <;> simp [Finset.smul_finset_insert, Finset.smul_finset_singleton]

lemma edgeGen_smul (g : G) (e : K.E) : K.edgeGen (g • e) = (K.edgeGen e).map (g • ·) := by
  simp [edgeGen, K.smul_src, K.smul_tgt, Finset.smul_finset_insert,
    Finset.smul_finset_singleton]

lemma smul_mem_Gen (g : G) {s : Finset K.TV} (hs : s ∈ K.Gen) : g • s ∈ K.Gen := by
  rcases hs with ⟨w, rfl⟩ | ⟨e, he⟩ | ⟨σ, k, hk, hs⟩
  · exact Or.inl ⟨g • w, by simp⟩
  · exact Or.inr (Or.inl ⟨g • e, by rw [edgeGen_smul]; exact List.mem_map_of_mem he⟩)
  · refine Or.inr (Or.inr ⟨g • σ, k, by rwa [K.nr_smul], ?_⟩)
    rw [diskGen_smul]; exact List.mem_map_of_mem hs

lemma smul_mem_tri (g : G) {s : Finset K.TV} (hs : s ∈ K.tri.faces) : g • s ∈ K.tri.faces := by
  obtain ⟨hne, t, ht, hst⟩ := hs
  exact ⟨hne.smul_finset, g • t, K.smul_mem_Gen g ht, Finset.smul_finset_subset_smul_finset hst⟩

/-! ### Consecutive boundary points span edge segments -/

/-- `a`, `b` span one of the three segments of an edge. -/
def IsSeg (a b : K.TV) : Prop := ∃ e, ({a, b} : Finset K.TV) ∈ K.edgeGen e

lemma IsSeg.symm {a b : K.TV} (h : K.IsSeg a b) : K.IsSeg b a := by
  obtain ⟨e, he⟩ := h; exact ⟨e, by rwa [Finset.pair_comm]⟩

lemma isSeg_src (e : K.E) : K.IsSeg (v (K.src e)) (ep e 0) := ⟨e, by simp [edgeGen]⟩
lemma isSeg_mid (e : K.E) : K.IsSeg (ep e 0) (ep e 1) := ⟨e, by simp [edgeGen]⟩
lemma isSeg_tgt (e : K.E) : K.IsSeg (ep e 1) (v (K.tgt e)) := ⟨e, by simp [edgeGen]⟩

lemma isSeg_stepPts (p : K.E × Bool) :
    (K.stepPts p).IsChain K.IsSeg ∧ (K.stepPts p).head? = some (v (stStart K.src K.tgt p)) ∧
      ∀ a ∈ (K.stepPts p).getLast?, K.IsSeg a (v (stEnd K.src K.tgt p)) := by
  rcases p with ⟨e, b⟩
  cases b
  · refine ⟨?_, rfl, ?_⟩
    · simp only [stepPts, Bool.false_eq_true, ↓reduceIte, List.isChain_cons_cons,
        List.isChain_singleton, and_true]
      exact ⟨(K.isSeg_tgt e).symm, (K.isSeg_mid e).symm⟩
    · simp only [stepPts, Bool.false_eq_true, ↓reduceIte, List.getLast?_cons_cons,
        List.getLast?_singleton, Option.mem_def, Option.some.injEq, forall_eq', stEnd]
      exact (K.isSeg_src e).symm
  · refine ⟨?_, rfl, ?_⟩
    · simp only [stepPts, ↓reduceIte, List.isChain_cons_cons, List.isChain_singleton, and_true]
      exact ⟨K.isSeg_src e, K.isSeg_mid e⟩
    · simp only [stepPts, ↓reduceIte, List.getLast?_cons_cons, List.getLast?_singleton,
        Option.mem_def, Option.some.injEq, forall_eq', stEnd]
      exact K.isSeg_tgt e

lemma isSeg_flatMap : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l → l ≠ [] →
    (l.flatMap K.stepPts).IsChain K.IsSeg ∧ (l.flatMap K.stepPts).head? = some (v x) ∧
      ∀ a ∈ (l.flatMap K.stepPts).getLast?, K.IsSeg a (v (walkEnd K.src K.tgt x l))
  | x, [], _, h => (h rfl).elim
  | x, [p], hw, _ => by
    obtain ⟨h1, h2, h3⟩ := K.isSeg_stepPts p
    simpa [walkEnd, ← hw.1] using ⟨h1, h2, h3⟩
  | x, p :: q :: l, hw, _ => by
    obtain ⟨h1, h2, h3⟩ := K.isSeg_stepPts p
    obtain ⟨i1, i2, i3⟩ := isSeg_flatMap _ (q :: l) hw.2 (List.cons_ne_nil _ _)
    have hne : K.stepPts p ≠ [] := by unfold stepPts; split_ifs <;> simp
    rw [List.flatMap_cons]
    refine ⟨List.isChain_append.mpr ⟨h1, i1, fun a ha b hb => ?_⟩, ?_, ?_⟩
    · rw [i2, Option.mem_some_iff] at hb; subst hb; exact h3 a ha
    · rw [List.head?_append_of_ne_nil _ hne, h2, hw.1]
    · have hne' : (q :: l).flatMap K.stepPts ≠ [] := by
        intro h0; rw [h0] at i2; simp at i2
      rw [List.getLast?_append_of_ne_nil _ hne']
      simpa [walkEnd] using i3

/-- The closed boundary list `bnd σ ++ [base σ]` is a chain of segments. -/
lemma isChain_bnd (σ : K.F) (h : K.walk σ ≠ []) :
    (K.bnd σ ++ [v (K.base σ)]).IsChain K.IsSeg ∧ (K.bnd σ).head? = some (v (K.base σ)) := by
  obtain ⟨h1, h2, h3⟩ := K.isSeg_flatMap _ _ (K.isWalk σ) h
  rw [K.closed σ] at h3
  exact ⟨List.isChain_append.mpr ⟨h1, List.isChain_singleton _, fun a ha b hb => by
    simp only [List.head?_cons, Option.mem_some_iff] at hb; subst hb; exact h3 a ha⟩, h2⟩

/-- **Consecutive boundary points span a segment.** -/
lemma isSeg_bpt (σ : K.F) (h : K.walk σ ≠ []) (k : ℕ) : K.IsSeg (K.bpt σ k) (K.bpt σ (k + 1)) := by
  obtain ⟨hc, hh⟩ := K.isChain_bnd σ h
  have hn : 0 < (K.bnd σ).length := by
    rw [length_bnd]; have := List.length_pos_of_ne_nil h; omega
  set n := (K.bnd σ).length with hn_def
  have hi : k % n < n := Nat.mod_lt _ hn
  have hc' := List.isChain_iff_getElem.mp hc (k % n) (by simp; omega)
  have hk1 : (k + 1) % n = (k % n + 1) % n := (Nat.mod_add_mod k n 1).symm
  simp only [bpt, List.getD_eq_getElem?_getD]
  rw [List.getElem?_eq_getElem hi, Option.getD_some]
  rw [List.getElem_append_left hi] at hc'
  by_cases hlast : k % n + 1 < n
  · rw [hk1, Nat.mod_eq_of_lt hlast, List.getElem?_eq_getElem hlast, Option.getD_some]
    rwa [List.getElem_append_left hlast] at hc'
  · have h1 : k % n + 1 = n := by omega
    rw [hk1, h1, Nat.mod_self, List.getElem?_eq_getElem hn, Option.getD_some]
    have hb : (K.bnd σ)[0] = v (K.base σ) := by
      rw [List.head?_eq_getElem?, List.getElem?_eq_getElem hn] at hh; exact Option.some.inj hh
    rw [hb]
    have hc2 : K.IsSeg (K.bnd σ)[k % n] ((K.bnd σ ++ [v (K.base σ)])[(K.bnd σ).length]'(by simp)) := by
      simpa only [h1] using hc'
    rwa [List.getElem_concat_length] at hc2

/-! ### Keys are injective on simplices; `G` is increasing on simplices -/

lemma IsSeg.key_ne {a b : K.TV} (h : K.IsSeg a b) : key a ≠ key b := by
  obtain ⟨e, he⟩ := h
  have ha : a ∈ ({a, b} : Finset K.TV) := by simp
  have hb : b ∈ ({a, b} : Finset K.TV) := by simp
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with he | he | he <;> rw [he] at ha hb <;>
  · intro hk
    have hab : a ≠ b := by
      rintro rfl
      have := congrArg Finset.card he
      simp at this
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp_all [key]

lemma key_fst_le_of_mem_bnd {σ : K.F} {w : K.TV} (hw : w ∈ K.bnd σ) : (key w).1 ≤ 1 := by
  simp only [bnd, List.mem_flatMap] at hw
  obtain ⟨p, -, hp⟩ := hw
  unfold stepPts at hp
  split_ifs at hp <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at hp <;>
    rcases hp with rfl | rfl | rfl <;> simp [key]

lemma key_fst_bpt_le (σ : K.F) (k : ℕ) : (key (K.bpt σ k)).1 ≤ 1 := by
  simp only [bpt, List.getD_eq_getElem?_getD]
  cases h : (K.bnd σ)[k % (K.bnd σ).length]? with
  | none => simp [key]
  | some w => exact K.key_fst_le_of_mem_bnd (List.mem_of_getElem? h)

lemma key_rv (σ : K.F) (k : ℕ) : key (K.rv σ k) = (2, k % K.nr σ) := rfl

lemma rv_key_ne (σ : K.F) (k : ℕ) : key (K.rv σ k) ≠ key (K.rv σ (k + 1)) := by
  have h3 := K.three_le_nr σ
  rw [key_rv, key_rv, Ne, Prod.mk.injEq, not_and]
  intro _ h
  have : (k + 1) % K.nr σ = (k % K.nr σ + 1) % K.nr σ := (Nat.mod_add_mod k _ 1).symm
  have hlt := Nat.mod_lt k (show 0 < K.nr σ by omega)
  by_cases hl : k % K.nr σ + 1 < K.nr σ
  · rw [this, Nat.mod_eq_of_lt hl] at h; omega
  · rw [this, show k % K.nr σ + 1 = K.nr σ by omega, Nat.mod_self] at h; omega

lemma injOn_triple {α β : Type*} [DecidableEq α] (f : α → β) {a b c : α} (hab : f a ≠ f b)
    (hac : f a ≠ f c) (hbc : f b ≠ f c) : Set.InjOn f (({a, b, c} : Finset α) : Set α) := by
  intro x hx y hy hxy
  simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
    Set.mem_singleton_iff] at hx hy
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> first
    | rfl | exact absurd hxy ‹_› | exact absurd hxy.symm ‹_›

lemma injOn_pair {α β : Type*} [DecidableEq α] (f : α → β) {a b : α} (hab : f a ≠ f b) :
    Set.InjOn f (({a, b} : Finset α) : Set α) := by
  intro x hx y hy hxy
  simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
    Set.mem_singleton_iff] at hx hy
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> first
    | rfl | exact absurd hxy hab | exact absurd hxy.symm hab

/-- **The key is injective on every generating simplex.** -/
lemma key_injOn_gen {t : Finset K.TV} (ht : t ∈ K.Gen) : Set.InjOn key (t : Set K.TV) := by
  rcases ht with ⟨w, rfl⟩ | ⟨e, he⟩ | ⟨σ, k, -, hs⟩
  · simp
  · simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl | rfl
    · exact injOn_pair _ (K.isSeg_src e).key_ne
    · exact injOn_pair _ (K.isSeg_mid e).key_ne
    · exact injOn_pair _ (K.isSeg_tgt e).key_ne
  · have hr := K.rv_key_ne σ k
    have hc : ∀ j, key (ctr σ : K.TV) ≠ key (K.rv σ j) := fun j => by rw [key_rv]; simp [key]
    have hb : ∀ j j', key (K.rv σ j) ≠ key (K.bpt σ j') := fun j j' h => by
      have := K.key_fst_bpt_le σ j'; rw [← h, key_rv] at this; omega
    have hv : ∀ j, key (K.rv σ j) ≠ key (v (K.base σ) : K.TV) := fun j => by rw [key_rv]; simp [key]
    unfold diskGen at hs
    split_ifs at hs with hw <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at hs
    · rcases hs with rfl | rfl
      · exact injOn_triple _ (hc _) (hc _) hr
      · exact injOn_triple _ hr (hv _) (hv _)
    · have hs' := K.isSeg_bpt σ (by simpa using hw) k
      rcases hs with rfl | rfl | rfl
      · exact injOn_triple _ (hc _) (hc _) hr
      · exact injOn_triple _ hr (hb _ _) (hb _ _)
      · exact injOn_triple _ (hb _ _) (hb _ _) hs'.key_ne

lemma key_injOn_face {s : Finset K.TV} (hs : s ∈ K.tri.faces) : Set.InjOn key (s : Set K.TV) := by
  obtain ⟨-, t, ht, hst⟩ := hs
  exact (K.key_injOn_gen ht).mono (by exact_mod_cast hst)

/-- **Every `g` is strictly increasing on every simplex.** -/
lemma strictMonoOn_smul (g : G) {s : Finset K.TV} (hs : s ∈ K.tri.faces) :
    StrictMonoOn (g • · : K.TV → K.TV) (s : Set K.TV) := fun _ ha _ hb hab =>
  TV.smul_lt_smul (fun h => hab.ne (K.key_injOn_face hs ha hb h)) g hab

/-- Translation by `g` as a simplicial automorphism of `K.tri`. -/
def smulMap (g : G) :
    PreAbstractSimplicialComplex.SimplicialMap K.tri.toPreAbstractSimplicialComplex
      K.tri.toPreAbstractSimplicialComplex where
  toFun := (g • ·)
  map_face' _ hs := by rw [Finset.image_smul]; exact K.smul_mem_tri g hs

end CDCompact.Comb.CombComplex
