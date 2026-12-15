/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Lifting
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.TriMap
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Action
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkOps
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.SimplicialCovering

/-!
# Combinatorial coverings realize to covering maps

Let `p : K' → K` be a combinatorial covering (`CellMap.IsCovering`) of combinatorial
2-complexes (any groups, any cardinality). We define the vertex map `tvMap hp.noCollapse : K'.TV → K.TV`
of the triangulations (`v x ↦ v (p x)`, `ep e i ↦ ep (p e) i`, ring and center vertices of a
2-cell `σ` go to those of `p σ`; this is consistent because `walk_fF` is an equality of walks),
show that it is a simplicial map `triMap hp : K'.tri → K.tri`, and that it is a simplicial
covering (`isSimplicialCovering_triMap`). Hence its realization `K'.RX → K.RX` is a covering
map (`isCoveringMap_triMap`).

The combinatorial input:
* **walk lifting** (`Lifting.walk_unique_back`, `Lifting.exists_lift`, in `CellMap/Lifting.lean`):
  walks lift uniquely from a given start, and two lifts of the same walk with the same end coincide;
* **position lemmas** (`eq_of_bpt_eq`, `exists_bpt_eq`): a 2-cell over `τ` is determined by
  the vertex at any boundary position, and any lift of a boundary point at a position is
  realized by a 2-cell over `τ`;
* the classification of the neighbours of a vertex of the triangulation (`Nbr`).
-/

open Finset CDCompact.Comb CDCompact.Comb.CombComplex

noncomputable section

namespace CDCompact.Bridge.CovTri

open TV TriMap

variable {G G' : Type} [Group G] [Group G'] {K' : CombComplex G'} {K : CombComplex G}
  {p : CellMap K' K} (hp : p.IsCovering)

/-! ### The simplicial map (vertex map `TriMap.tvMap`: `CellMap/TriMap.lean`) -/

/-- **The simplicial map `K'.tri → K.tri` induced by a covering.** -/
def triMap : SMap K'.tri K.tri where
  toFun := tvMap hp.noCollapse
  map_face' _ hs := image_mem_tri hp.noCollapse hs

@[simp] lemma triMap_apply (w : K'.TV) : triMap hp w = tvMap hp.noCollapse w := rfl


/-! ### Boundary positions (any complex) -/

section Positions

variable {H : Type} [Group H] (L : CombComplex H)

lemma length_stepPts (q : L.E × Bool) : (L.stepPts q).length = 3 := by
  unfold stepPts; split_ifs <;> rfl

lemma length_flatMap_stepPts : ∀ l : List (L.E × Bool),
    (l.flatMap L.stepPts).length = 3 * l.length
  | [] => rfl
  | q :: l => by
    rw [List.flatMap_cons, List.length_append, length_flatMap_stepPts l, List.length_cons,
      length_stepPts]
    ring

/-- The `r`-th of the three boundary points of the step `q`. -/
def spt (q : L.E × Bool) (r : ℕ) : L.TV := ((L.stepPts q)[r]?).getD (.v (L.src q.1))

lemma nr_eq (σ : L.F) (hw : L.walk σ ≠ []) : L.nr σ = 3 * (L.walk σ).length := by
  unfold nr; rw [if_neg (by simpa using hw)]

/-- The boundary point at position `k` is the `(k mod nr) mod 3`-th point of the step number
`(k mod nr) / 3`. -/
lemma bpt_split (σ : L.F) (hw : L.walk σ ≠ []) (k : ℕ) :
    ∃ l₁ q l₂, L.walk σ = l₁ ++ q :: l₂ ∧ l₁.length = k % L.nr σ / 3 ∧
      L.bpt σ k = spt L q (k % L.nr σ % 3) := by
  have hn := nr_eq L σ hw
  have hpos : 0 < (L.walk σ).length := List.length_pos_of_ne_nil hw
  set j := k % L.nr σ with hj
  have hjlt : j < L.nr σ := Nat.mod_lt _ (by omega)
  have hm : j / 3 < (L.walk σ).length := by omega
  have hsplit : L.walk σ =
      (L.walk σ).take (j / 3) ++ (L.walk σ)[j / 3] :: (L.walk σ).drop (j / 3 + 1) := by
    rw [← List.drop_eq_getElem_cons hm, List.take_append_drop]
  refine ⟨(L.walk σ).take (j / 3), (L.walk σ)[j / 3], (L.walk σ).drop (j / 3 + 1), hsplit,
    by rw [List.length_take]; omega, ?_⟩
  have hlb : (L.bnd σ).length = L.nr σ := by rw [length_bnd, hn]
  have hA : (((L.walk σ).take (j / 3)).flatMap L.stepPts).length = 3 * (j / 3) := by
    rw [length_flatMap_stepPts, List.length_take]; omega
  show (L.bnd σ).getD (k % (L.bnd σ).length) (.v (L.base σ)) = _
  rw [hlb, ← hj, List.getD_eq_getElem?_getD,
    show L.bnd σ = (L.walk σ).flatMap L.stepPts from rfl]
  conv_lhs => rw [hsplit]
  rw [List.flatMap_append, List.flatMap_cons, List.getElem?_append_right (by omega),
    List.getElem?_append_left (by rw [length_stepPts]; omega), hA,
    show j - 3 * (j / 3) = j % 3 by omega]
  unfold spt
  rw [List.getElem?_eq_getElem (by rw [length_stepPts]; omega)]
  rfl

lemma bpt_mod (σ : L.F) (hw : L.walk σ ≠ []) (k : ℕ) : L.bpt σ (k % L.nr σ) = L.bpt σ k := by
  have hlb : (L.bnd σ).length = L.nr σ := by rw [length_bnd, nr_eq L σ hw]
  simp only [bpt, hlb, Nat.mod_mod]

lemma bpt_congr (σ : L.F) (hw : L.walk σ ≠ []) {k₁ k₂ : ℕ} (h : k₁ % L.nr σ = k₂ % L.nr σ) :
    L.bpt σ k₁ = L.bpt σ k₂ := by
  rw [← bpt_mod L σ hw k₁, h, bpt_mod L σ hw]

lemma bpt_congr_succ (σ : L.F) (hw : L.walk σ ≠ []) {k₁ k₂ : ℕ}
    (h : k₁ % L.nr σ = k₂ % L.nr σ) : L.bpt σ (k₁ + 1) = L.bpt σ (k₂ + 1) :=
  bpt_congr L σ hw (by rw [Nat.add_mod, h, ← Nat.add_mod])

lemma spt_start {q₁ q₂ : L.E × Bool} (hb : q₁.2 = q₂.2) {r : ℕ} (hr : r < 3)
    (h : spt L q₁ r = spt L q₂ r) : stStart L.src L.tgt q₁ = stStart L.src L.tgt q₂ := by
  rcases q₁ with ⟨e₁, b⟩
  rcases q₂ with ⟨e₂, b'⟩
  simp only at hb
  subst hb
  interval_cases r <;> cases b <;> simp_all [spt, stepPts, stStart]

end Positions

/-! ### Position lemmas for coverings -/

lemma spt_map (q : K'.E × Bool) {r : ℕ} (hr : r < 3) :
    spt K (mapStep p.fE q) r = tvMap hp.noCollapse (spt K' q r) := by
  rcases q with ⟨e, b⟩
  interval_cases r <;> cases b <;> simp [spt, stepPts, mapStep, p.src_fE, p.tgt_fE]

lemma walkEnd_prefix {H : Type} [Group H] {L : CombComplex H} {σ : L.F} {l₁ l₂ : List _}
    {q : L.E × Bool} (hs : L.walk σ = l₁ ++ q :: l₂) :
    IsWalk L.src L.tgt (L.base σ) l₁ ∧
      stStart L.src L.tgt q = walkEnd L.src L.tgt (L.base σ) l₁ ∧
      IsWalk L.src L.tgt (stEnd L.src L.tgt q) l₂ ∧
      walkEnd L.src L.tgt (stEnd L.src L.tgt q) l₂ = L.base σ := by
  have hw := L.isWalk σ
  have hc := L.closed σ
  rw [hs, isWalk_append] at hw
  rw [hs, walkEnd_append] at hc
  obtain ⟨h1, h2, h3⟩ := hw
  refine ⟨h1, h2, h3, ?_⟩
  rw [← hc, ← h2]; rfl

/-- **Position uniqueness.** Two 2-cells over the same cell with the same boundary point at
some position coincide. -/
lemma eq_of_bpt_eq {σ₁ σ₂ : K'.F} (hF : fFt hp.noCollapse σ₁ = fFt hp.noCollapse σ₂) (hw : K'.walk σ₁ ≠ [])
    (k : ℕ) (h : K'.bpt σ₁ k = K'.bpt σ₂ k) : σ₁ = σ₂ := by
  have hlen : (K'.walk σ₁).length = (K'.walk σ₂).length := by
    rw [← length_walk_fFt hp.noCollapse, ← length_walk_fFt hp.noCollapse σ₂, hF]
  have hw₂ : K'.walk σ₂ ≠ [] := by
    intro h0; rw [h0] at hlen; exact hw (List.length_eq_zero_iff.1 hlen)
  have hnr : K'.nr σ₁ = K'.nr σ₂ := by rw [← nr_fFt hp.noCollapse, ← nr_fFt hp.noCollapse σ₂, hF]
  obtain ⟨l₁, q₁, r₁, hs₁, hl₁, hb₁⟩ := bpt_split K' σ₁ hw k
  obtain ⟨l₂, q₂, r₂, hs₂, hl₂, hb₂⟩ := bpt_split K' σ₂ hw₂ k
  have hmap : (K'.walk σ₁).map (mapStep p.fE) = (K'.walk σ₂).map (mapStep p.fE) := by
    rw [← walk_fFt hp.noCollapse σ₁, ← walk_fFt hp.noCollapse σ₂, hF]
  rw [hs₁, hs₂, List.map_append, List.map_append] at hmap
  obtain ⟨hl, hq⟩ := List.append_inj hmap (by simp [hl₁, hl₂, hnr])
  simp only [List.map_cons, List.cons.injEq] at hq
  have hb : q₁.2 = q₂.2 := by have := congrArg Prod.snd hq.1; simpa [mapStep] using this
  rw [← hnr] at hb₂
  have hst := spt_start K' hb (Nat.mod_lt _ (by norm_num)) (hb₁.symm.trans (h.trans hb₂))
  obtain ⟨i₁, s₁, -, -⟩ := walkEnd_prefix hs₁
  obtain ⟨i₂, s₂, -, -⟩ := walkEnd_prefix hs₂
  have hbase := (Lifting.walk_unique_back hp l₁ l₂ _ _ i₁ i₂ hl (s₁.symm.trans (hst.trans s₂))).1
  have hu := hp.liftFace (K'.base σ₁) (fFt hp.noCollapse σ₁) (base_fFt hp.noCollapse σ₁)
  exact hu.unique ⟨rfl, fF_eq hp.noCollapse σ₁⟩ ⟨hbase.symm, by rw [fF_eq hp.noCollapse σ₂, hF]⟩

include hp in
lemma exists_step_lift (q : K.E × Bool) {r : ℕ} (hr : r < 3) (a : K'.TV)
    (ha : tvMap hp.noCollapse a = spt K q r) :
    ∃ q' : K'.E × Bool, mapStep p.fE q' = q ∧ spt K' q' r = a := by
  rcases q with ⟨e, b⟩
  interval_cases r <;> cases b <;> cases a <;>
    simp [spt, stepPts] at ha
  all_goals first
    | (obtain ⟨rfl, rfl⟩ := ha
       exact ⟨(_, _), rfl, by simp [spt, stepPts]⟩)
    | skip
  · obtain ⟨e', ⟨hs, he⟩, -⟩ := hp.liftTgt _ e ha.symm
    exact ⟨(e', false), by simp [mapStep, he], by simp [spt, stepPts, hs]⟩
  · obtain ⟨e', ⟨hs, he⟩, -⟩ := hp.liftSrc _ e ha.symm
    exact ⟨(e', true), by simp [mapStep, he], by simp [spt, stepPts, hs]⟩

/-- **Position existence.** A lift of the boundary point at position `k` of `τ` is the boundary
point at position `k` of some 2-cell over `τ`. -/
lemma exists_bpt_eq (τ : K.F) (hw : K.walk τ ≠ []) (k : ℕ) (a : K'.TV)
    (ha : tvMap hp.noCollapse a = K.bpt τ k) : ∃ σ', fFt hp.noCollapse σ' = τ ∧ K'.bpt σ' k = a := by
  obtain ⟨l₁, q, l₂, hs, hl, hb⟩ := bpt_split K τ hw k
  have hr : k % K.nr τ % 3 < 3 := Nat.mod_lt _ (by norm_num)
  obtain ⟨q', hq', ha'⟩ := exists_step_lift hp q hr a (ha.trans hb)
  obtain ⟨-, hst, hW₂, hE₂⟩ := walkEnd_prefix hs
  have hend : p.fV (stEnd K'.src K'.tgt q') = stEnd K.src K.tgt q := by
    rw [← hq', stEnd_map p.fV p.fE p.src_fE p.tgt_fE]
  obtain ⟨l'', hl'', hm''⟩ := Lifting.exists_lift hp _ l₂ (by rw [hend]; exact hW₂)
  set y' := stStart K'.src K'.tgt q'
  have hl' : IsWalk K'.src K'.tgt y' (q' :: l'') := ⟨rfl, hl''⟩
  set z' := walkEnd K'.src K'.tgt y' (q' :: l'')
  have hz : K.base τ = p.fV z' := by
    change K.base τ = p.fV (walkEnd K'.src K'.tgt (stEnd K'.src K'.tgt q') l'')
    rw [← p.walkEnd_map, hm'', hend, hE₂]
  obtain ⟨σ', ⟨hbσ, hfσ⟩, -⟩ := hp.liftFace z' τ hz
  have hfF : fFt hp.noCollapse σ' = τ := by
    rw [fF_eq hp.noCollapse σ'] at hfσ; exact Option.some_inj.1 hfσ
  have hwσ : (K'.walk σ').map (mapStep p.fE) = l₁ ++ q :: l₂ := by
    rw [← walk_fFt hp.noCollapse, hfF, hs]
  obtain ⟨m₁, m₂, hsplit, hm₁, hm₂⟩ := List.map_eq_append_iff.1 hwσ
  have hW := K'.isWalk σ'
  have hC := K'.closed σ'
  rw [hsplit, isWalk_append] at hW
  rw [hsplit, walkEnd_append] at hC
  have hm₂' : m₂ = q' :: l'' :=
    (Lifting.walk_unique_back hp m₂ (q' :: l'') _ _ hW.2 hl' (by rw [hm₂]; simp [hq', hm''])
      (by rw [hC, hbσ])).2
  rw [hm₂'] at hsplit
  have hwσ' : K'.walk σ' ≠ [] := by rw [hsplit]; simp
  obtain ⟨n₁, q'', n₂, hs', hl₁', hb'⟩ := bpt_split K' σ' hwσ' k
  have hnr : K'.nr σ' = K.nr τ := by rw [← nr_fFt hp.noCollapse, hfF]
  rw [hsplit] at hs'
  obtain ⟨-, hq''⟩ := List.append_inj hs' (by
    rw [hl₁', hnr, ← hl, ← hm₁, List.length_map])
  simp only [List.cons.injEq] at hq''
  refine ⟨σ', hfF, ?_⟩
  rw [hb', ← hq''.1, hnr, ha']

/-! ### Neighbours in the triangulation (any complex) -/

section Nbr

variable {H : Type} [Group H] {L : CombComplex H}

/-- `a` and `b` are equal or span an edge of `L.tri`. -/
def Nbr (a b : L.TV) : Prop :=
  a = b ∨ L.IsSeg a b ∨
  (∃ σ k, (a = .ctr σ ∧ b = L.rv σ k) ∨ (a = L.rv σ k ∧ b = .ctr σ)) ∨
  (∃ σ k, (a = L.rv σ k ∧ b = L.rv σ (k + 1)) ∨ (a = L.rv σ (k + 1) ∧ b = L.rv σ k)) ∨
  (∃ σ k j, L.walk σ ≠ [] ∧ (j = k ∨ j = k + 1) ∧
    ((a = L.rv σ k ∧ b = L.bpt σ j) ∨ (a = L.bpt σ j ∧ b = L.rv σ k))) ∨
  (∃ σ k, L.walk σ = [] ∧
    ((a = L.rv σ k ∧ b = .v (L.base σ)) ∨ (a = .v (L.base σ) ∧ b = L.rv σ k)))

set_option hygiene false in
macro "nbr_tac" : tactic => `(tactic| first
  | exact Or.inl rfl
  | exact Or.inr (Or.inl (L.isSeg_bpt σ hw' k))
  | exact Or.inr (Or.inl (L.isSeg_bpt σ hw' k).symm)
  | exact Or.inr (Or.inr (Or.inl ⟨σ, _, Or.inl ⟨rfl, rfl⟩⟩))
  | exact Or.inr (Or.inr (Or.inl ⟨σ, _, Or.inr ⟨rfl, rfl⟩⟩))
  | exact Or.inr (Or.inr (Or.inr (Or.inl ⟨σ, k, Or.inl ⟨rfl, rfl⟩⟩)))
  | exact Or.inr (Or.inr (Or.inr (Or.inl ⟨σ, k, Or.inr ⟨rfl, rfl⟩⟩)))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨σ, k, k, hw', Or.inl rfl, Or.inl ⟨rfl, rfl⟩⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨σ, k, k, hw', Or.inl rfl, Or.inr ⟨rfl, rfl⟩⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl
      ⟨σ, k, k + 1, hw', Or.inr rfl, Or.inl ⟨rfl, rfl⟩⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl
      ⟨σ, k, k + 1, hw', Or.inr rfl, Or.inr ⟨rfl, rfl⟩⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl
      ⟨σ, k + 1, k + 1, hw', Or.inl rfl, Or.inl ⟨rfl, rfl⟩⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl
      ⟨σ, k + 1, k + 1, hw', Or.inl rfl, Or.inr ⟨rfl, rfl⟩⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨σ, k, hw', Or.inl ⟨rfl, rfl⟩⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨σ, k, hw', Or.inr ⟨rfl, rfl⟩⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨σ, k + 1, hw', Or.inl ⟨rfl, rfl⟩⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨σ, k + 1, hw', Or.inr ⟨rfl, rfl⟩⟩)))))

lemma nbr_of_mem_gen {t : Finset L.TV} (ht : t ∈ L.Gen) {a b : L.TV} (ha : a ∈ t)
    (hb : b ∈ t) : Nbr a b := by
  rcases ht with ⟨w, rfl⟩ | ⟨e, he⟩ | ⟨σ, k, -, hs⟩
  · rw [Finset.mem_singleton] at ha hb
    exact Or.inl (ha.trans hb.symm)
  · simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl | rfl <;>
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb <;>
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    first
      | exact Or.inl rfl
      | (refine Or.inr (Or.inl ⟨e, ?_⟩)
         first
           | (simp [edgeGen]; done)
           | (rw [Finset.pair_comm]; simp [edgeGen]; done))
  · unfold diskGen at hs
    split_ifs at hs with hw <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at hs
    · have hw' : L.walk σ = [] := List.length_eq_zero_iff.1 hw
      rcases hs with rfl | rfl <;>
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb <;>
      rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;> nbr_tac
    · have hw' : L.walk σ ≠ [] := fun h => hw (by rw [h]; rfl)
      rcases hs with rfl | rfl | rfl <;>
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb <;>
      rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;> nbr_tac

lemma isSeg_key {a b : L.TV} (h : L.IsSeg a b) : (key a).1 ≤ 1 ∧ (key b).1 ≤ 1 := by
  obtain ⟨e, he⟩ := h
  have ha : a ∈ ({a, b} : Finset L.TV) := by simp
  have hb : b ∈ ({a, b} : Finset L.TV) := by simp
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with he | he | he <;> rw [he] at ha hb <;>
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb <;>
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp [key]

lemma seg_cases {a b : L.TV} (h : L.IsSeg a b) :
    (∃ e, a = .v (L.src e) ∧ b = .ep e 0) ∨ (∃ e, a = .ep e 0 ∧ b = .v (L.src e)) ∨
    (∃ e, a = .ep e 0 ∧ b = .ep e 1) ∨ (∃ e, a = .ep e 1 ∧ b = .ep e 0) ∨
    (∃ e, a = .ep e 1 ∧ b = .v (L.tgt e)) ∨ (∃ e, a = .v (L.tgt e) ∧ b = .ep e 1) := by
  obtain ⟨e, he⟩ := h
  have hab : a ≠ b := fun hab => IsSeg.key_ne L ⟨e, he⟩ (congrArg key hab)
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he
  have key2 : ∀ x y : L.TV, x ≠ y → ({a, b} : Finset L.TV) = {x, y} →
      (a = x ∧ b = y) ∨ (a = y ∧ b = x) := by
    intro x y _ h
    have h' := congrArg (fun s : Finset L.TV => (s : Set L.TV)) h
    simp only [Finset.coe_insert, Finset.coe_singleton] at h'
    exact (Set.pair_eq_pair_iff).1 h'
  rcases he with he | he | he
  · rcases key2 _ _ (by simp) he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact Or.inl ⟨e, rfl, rfl⟩
    · exact Or.inr (Or.inl ⟨e, rfl, rfl⟩)
  · rcases key2 _ _ (by simp) he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact Or.inr (Or.inr (Or.inl ⟨e, rfl, rfl⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨e, rfl, rfl⟩)))
  · rcases key2 _ _ (by simp) he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨e, rfl, rfl⟩))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨e, rfl, rfl⟩))))

lemma key_rv_fst (σ : L.F) (k : ℕ) : (key (L.rv σ k)).1 = 2 := by rw [key_rv]

lemma nbr_key {a b : L.TV} (h : Nbr a b) (hk : key a = key b) : a = b := by
  rcases h with h | h | ⟨σ, k, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ | ⟨σ, k, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ |
    ⟨σ, k, j, hw, -, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ | ⟨σ, k, hw, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
  · exact h
  · exact absurd hk h.key_ne
  · have := congrArg Prod.fst hk; rw [key_rv_fst] at this; simp [key] at this
  · have := congrArg Prod.fst hk; rw [key_rv_fst] at this; simp [key] at this
  · exact absurd hk (L.rv_key_ne σ k)
  · exact absurd hk.symm (L.rv_key_ne σ k)
  · have := L.key_fst_bpt_le σ j; rw [← hk, key_rv_fst] at this; omega
  · have := L.key_fst_bpt_le σ j; rw [hk, key_rv_fst] at this; omega
  · have := congrArg Prod.fst hk; rw [key_rv_fst] at this; simp [key] at this
  · have := congrArg Prod.fst hk; rw [key_rv_fst] at this; simp [key] at this

lemma rv_inj {σ σ' : L.F} {k k' : ℕ} (h : L.rv σ k = L.rv σ' k') :
    σ = σ' ∧ k % L.nr σ = k' % L.nr σ := by
  simp only [rv, TV.ring.injEq] at h
  obtain ⟨rfl, h⟩ := h
  exact ⟨rfl, h⟩

lemma rv_eq_of_mod {σ : L.F} {k k' : ℕ} (h : k % L.nr σ = k' % L.nr σ) :
    L.rv σ k = L.rv σ k' := by
  simp only [rv, h]

lemma ctr_ne_rv (σ σ' : L.F) (k : ℕ) : (TV.ctr σ : L.TV) ≠ L.rv σ' k := by simp [rv]

lemma bpt_ne_rv (σ σ' : L.F) (j k : ℕ) : L.bpt σ j ≠ L.rv σ' k := fun h => by
  have := L.key_fst_bpt_le σ j; rw [h, key_rv_fst] at this; omega

lemma bpt_ne_ctr (σ σ' : L.F) (j : ℕ) : L.bpt σ j ≠ TV.ctr σ' := fun h => by
  have := L.key_fst_bpt_le σ j; rw [h] at this; simp [key] at this

lemma v_ne_rv (x : L.V) (σ : L.F) (k : ℕ) : (TV.v x : L.TV) ≠ L.rv σ k := by simp [rv]

lemma nbr_ctr {σ : L.F} {b : L.TV} (h : Nbr (.ctr σ) b) : b = .ctr σ ∨ ∃ k, b = L.rv σ k := by
  rcases h with h | h | ⟨σ', k, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩ | ⟨σ', k, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩ |
    ⟨σ', k, j, hw, -, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩ | ⟨σ', k, hw, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩
  · exact Or.inl h.symm
  · have := (isSeg_key h).1; simp [key] at this
  · simp only [TV.ctr.injEq] at h1; subst h1; exact Or.inr ⟨k, rfl⟩
  all_goals first
    | exact absurd h1 (ctr_ne_rv _ _ _)
    | exact absurd h1.symm (bpt_ne_ctr _ _ _)
    | simp at h1

lemma nbr_rv {σ : L.F} {k : ℕ} {b : L.TV} (h : Nbr (L.rv σ k) b) (hb : b ≠ L.rv σ k) :
    b = .ctr σ ∨ (∃ k', b = L.rv σ k') ∨
      (L.walk σ ≠ [] ∧ (b = L.bpt σ k ∨ b = L.bpt σ (k + 1))) ∨
      (L.walk σ = [] ∧ b = .v (L.base σ)) := by
  rcases h with h | h | ⟨σ', k', ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩ | ⟨σ', k', ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩ |
    ⟨σ', k', j, hw, hj, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩ | ⟨σ', k', hw, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩
  · exact absurd h.symm hb
  · have := (isSeg_key h).1; rw [key_rv_fst] at this; omega
  · exact absurd h1.symm (ctr_ne_rv _ _ _)
  · obtain ⟨rfl, -⟩ := rv_inj h1; exact Or.inl rfl
  · obtain ⟨rfl, -⟩ := rv_inj h1; exact Or.inr (Or.inl ⟨_, rfl⟩)
  · obtain ⟨rfl, -⟩ := rv_inj h1; exact Or.inr (Or.inl ⟨_, rfl⟩)
  · obtain ⟨rfl, hk⟩ := rv_inj h1
    refine Or.inr (Or.inr (Or.inl ⟨hw, ?_⟩))
    rcases hj with hj | hj <;> rw [hj]
    · first | exact Or.inl (bpt_congr L σ hw hk) | exact Or.inl (bpt_congr L σ hw hk.symm)
    · first | exact Or.inr (bpt_congr_succ L σ hw hk) | exact Or.inr (bpt_congr_succ L σ hw hk.symm)
  · exact absurd h1.symm (bpt_ne_rv _ _ _ _)
  · obtain ⟨rfl, -⟩ := rv_inj h1; exact Or.inr (Or.inr (Or.inr ⟨hw, rfl⟩))
  · exact absurd h1.symm (v_ne_rv _ _ _)

lemma nbr_low {a b : L.TV} (ha : (key a).1 ≤ 1) (h : Nbr a b) (hb : b ≠ a) :
    L.IsSeg a b ∨
      (∃ σ k j, L.walk σ ≠ [] ∧ (j = k ∨ j = k + 1) ∧ a = L.bpt σ j ∧ b = L.rv σ k) ∨
      (∃ σ k, L.walk σ = [] ∧ a = .v (L.base σ) ∧ b = L.rv σ k) := by
  rcases h with h | h | ⟨σ', k', ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ | ⟨σ', k', ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ |
    ⟨σ', k', j, hw, hj, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ | ⟨σ', k', hw, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
  · exact absurd h.symm hb
  · exact Or.inl h
  · simp [key] at ha
  all_goals first
    | (rw [key_rv_fst] at ha; omega)
    | exact Or.inr (Or.inl ⟨σ', k', j, hw, hj, rfl, rfl⟩)
    | exact Or.inr (Or.inr ⟨σ', k', hw, rfl, rfl⟩)

lemma mod_cases {n k₁ k₂ j₁ j₂ : ℕ} (hj₁ : j₁ = k₁ ∨ j₁ = k₁ + 1) (hj₂ : j₂ = k₂ ∨ j₂ = k₂ + 1)
    (hk : k₁ % n = k₂ % n) :
    j₁ % n = j₂ % n ∨ (j₁ % n = k₁ % n ∧ j₂ % n = (k₁ + 1) % n) ∨
      (j₁ % n = (k₁ + 1) % n ∧ j₂ % n = k₁ % n) := by
  have hk1 : (k₂ + 1) % n = (k₁ + 1) % n := by rw [Nat.add_mod, ← hk, ← Nat.add_mod]
  rcases hj₁ with rfl | rfl <;> rcases hj₂ with rfl | rfl
  · exact Or.inl hk
  · exact Or.inr (Or.inl ⟨rfl, hk1⟩)
  · exact Or.inr (Or.inr ⟨rfl, hk.symm⟩)
  · exact Or.inl hk1.symm

/-- Two boundary points adjacent to the same ring vertex (positions `k`, `k + 1` modulo
`nr σ`) and equal are at the same position. -/
lemma bpt_mod_eq {σ : L.F} (hw : L.walk σ ≠ []) {k₁ k₂ j₁ j₂ : ℕ} (hj₁ : j₁ = k₁ ∨ j₁ = k₁ + 1)
    (hj₂ : j₂ = k₂ ∨ j₂ = k₂ + 1) (hk : k₁ % L.nr σ = k₂ % L.nr σ)
    (h : key (L.bpt σ j₁) = key (L.bpt σ j₂)) : j₁ % L.nr σ = j₂ % L.nr σ := by
  have hne := (L.isSeg_bpt σ hw k₁).key_ne
  rcases mod_cases hj₁ hj₂ hk with h' | ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact h'
  · rw [← bpt_mod L σ hw j₁, ← bpt_mod L σ hw j₂, h1, h2, bpt_mod L σ hw,
      bpt_mod L σ hw] at h
    exact absurd h hne
  · rw [← bpt_mod L σ hw j₁, ← bpt_mod L σ hw j₂, h1, h2, bpt_mod L σ hw,
      bpt_mod L σ hw] at h
    exact absurd h.symm hne

/-- The vertices of a disk simplex. -/
lemma mem_diskGen {σ : L.F} {k : ℕ} {t : Finset L.TV} (ht : t ∈ L.diskGen σ k) {w : L.TV}
    (hw : w ∈ t) : w = .ctr σ ∨ (∃ j, w = L.rv σ j) ∨
      (L.walk σ ≠ [] ∧ (w = L.bpt σ k ∨ w = L.bpt σ (k + 1))) ∨
      (L.walk σ = [] ∧ w = .v (L.base σ)) := by
  unfold diskGen at ht
  split_ifs at ht with h0 <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
  · have h0' : L.walk σ = [] := List.length_eq_zero_iff.1 h0
    rcases ht with rfl | rfl <;> simp only [Finset.mem_insert, Finset.mem_singleton] at hw <;>
      rcases hw with rfl | rfl | rfl <;> simp [h0']
  · have h0' : L.walk σ ≠ [] := fun h => h0 (by rw [h]; rfl)
    rcases ht with rfl | rfl | rfl <;> simp only [Finset.mem_insert, Finset.mem_singleton] at hw <;>
      rcases hw with rfl | rfl | rfl <;> simp [h0']

/-- The vertices of an edge simplex. -/
lemma mem_edgeGen {e : L.E} {t : Finset L.TV} (ht : t ∈ L.edgeGen e) {w : L.TV} (hw : w ∈ t) :
    w = .v (L.src e) ∨ w = .v (L.tgt e) ∨ ∃ i, w = .ep e i := by
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl <;> simp only [Finset.mem_insert, Finset.mem_singleton] at hw <;>
    rcases hw with rfl | rfl <;> simp

end Nbr

lemma key_ctr_fst {H : Type} [Group H] {L : CombComplex H} (σ : L.F) :
    (key (TV.ctr σ : L.TV)).1 = 3 := rfl
lemma key_v_fst {H : Type} [Group H] {L : CombComplex H} (x : L.V) :
    (key (TV.v x : L.TV)).1 = 0 := rfl
lemma key_ep_fst {H : Type} [Group H] {L : CombComplex H} (e : L.E) (i : Fin 2) :
    (key (TV.ep e i : L.TV)).1 = 1 := rfl

/-! ### Unique lifts of edges of the triangulation -/

lemma key_eq_of_tvMap {a b : K'.TV} (h : tvMap hp.noCollapse a = tvMap hp.noCollapse b) : key a = key b := by
  rw [← key_tvMap hp.noCollapse a, h, key_tvMap]

include hp in
lemma eq_of_base_eq {σ₁ σ₂ : K'.F} (hF : fFt hp.noCollapse σ₁ = fFt hp.noCollapse σ₂)
    (hb : K'.base σ₁ = K'.base σ₂) : σ₁ = σ₂ := by
  have hu := hp.liftFace (K'.base σ₁) (fFt hp.noCollapse σ₁) (base_fFt hp.noCollapse σ₁)
  exact hu.unique ⟨rfl, fF_eq hp.noCollapse σ₁⟩ ⟨hb.symm, by rw [fF_eq hp.noCollapse σ₂, hF]⟩

lemma tvMap_rv_eq {σ₁ σ₂ : K'.F} {k₁ k₂ : ℕ}
    (h : tvMap hp.noCollapse (K'.rv σ₁ k₁) = tvMap hp.noCollapse (K'.rv σ₂ k₂)) :
    fFt hp.noCollapse σ₁ = fFt hp.noCollapse σ₂ ∧ k₁ % K'.nr σ₁ = k₂ % K'.nr σ₁ := by
  rw [← rv_map, ← rv_map] at h
  obtain ⟨h1, h2⟩ := rv_inj h
  exact ⟨h1, by rwa [nr_fFt] at h2⟩

include hp in
lemma src_unique {e₁ e₂ : K'.E} (h1 : K'.src e₁ = K'.src e₂) (h2 : p.fE e₁ = p.fE e₂) :
    e₁ = e₂ :=
  (hp.liftSrc (K'.src e₁) (p.fE e₁) (p.src_fE e₁)).unique ⟨rfl, rfl⟩ ⟨h1.symm, h2.symm⟩

include hp in
lemma tgt_unique {e₁ e₂ : K'.E} (h1 : K'.tgt e₁ = K'.tgt e₂) (h2 : p.fE e₁ = p.fE e₂) :
    e₁ = e₂ :=
  (hp.liftTgt (K'.tgt e₁) (p.fE e₁) (p.tgt_fE e₁)).unique ⟨rfl, rfl⟩ ⟨h1.symm, h2.symm⟩

lemma seg_unique {a a₁ a₂ : K'.TV} (h₁ : K'.IsSeg a a₁) (h₂ : K'.IsSeg a a₂)
    (hm : tvMap hp.noCollapse a₁ = tvMap hp.noCollapse a₂) : a₁ = a₂ := by
  rcases seg_cases h₁ with ⟨e₁, rfl, rfl⟩ | ⟨e₁, rfl, rfl⟩ | ⟨e₁, rfl, rfl⟩ | ⟨e₁, rfl, rfl⟩ |
    ⟨e₁, rfl, rfl⟩ | ⟨e₁, rfl, rfl⟩ <;>
  rcases seg_cases h₂ with ⟨e₂, h, rfl⟩ | ⟨e₂, h, rfl⟩ | ⟨e₂, h, rfl⟩ | ⟨e₂, h, rfl⟩ |
    ⟨e₂, h, rfl⟩ | ⟨e₂, h, rfl⟩ <;>
  (try simp (config := { decide := true }) only [tvMap_v, tvMap_ep, TV.v.injEq, TV.ep.injEq,
    reduceCtorEq, and_true, and_false] at h hm) <;>
  first
    | rw [src_unique hp h hm]
    | rw [tgt_unique hp h hm]
    | (subst h; rfl)

lemma link_unique_low {a a₁ a₂ : K'.TV} (ha : (key a).1 ≤ 1) (h₁ : Nbr a a₁) (h₂ : Nbr a a₂)
    (hm : tvMap hp.noCollapse a₁ = tvMap hp.noCollapse a₂) (e₁ : ¬a₁ = a) (e₂ : ¬a₂ = a) : a₁ = a₂ := by
  have hk3 := congrArg Prod.fst (key_eq_of_tvMap hp hm)
  rcases nbr_low ha h₁ e₁ with hs₁ | ⟨σ₁, k₁, j₁, hw₁, hj₁, ha₁, rfl⟩ | ⟨σ₁, k₁, hw₁, ha₁, rfl⟩ <;>
  rcases nbr_low ha h₂ e₂ with hs₂ | ⟨σ₂, k₂, j₂, hw₂, hj₂, ha₂, rfl⟩ | ⟨σ₂, k₂, hw₂, ha₂, rfl⟩
  · exact seg_unique hp hs₁ hs₂ hm
  · have := (isSeg_key hs₁).2; rw [hk3, key_rv_fst] at this; omega
  · have := (isSeg_key hs₁).2; rw [hk3, key_rv_fst] at this; omega
  · have := (isSeg_key hs₂).2; rw [← hk3, key_rv_fst] at this; omega
  · obtain ⟨hF, hk'⟩ := tvMap_rv_eq hp hm
    have hnr : K'.nr σ₁ = K'.nr σ₂ := by rw [← nr_fFt hp.noCollapse, hF, nr_fFt]
    have hbm : K.bpt (fFt hp.noCollapse σ₁) j₁ = K.bpt (fFt hp.noCollapse σ₁) j₂ := by
      rw [bpt_map, ← ha₁, hF, bpt_map, ← ha₂]
    have hτw : K.walk (fFt hp.noCollapse σ₁) ≠ [] := by
      rw [walk_fFt hp.noCollapse]; simpa using hw₁
    have hjj := bpt_mod_eq hτw hj₁ hj₂ (by rwa [nr_fFt]) (congrArg key hbm)
    rw [nr_fFt, hnr] at hjj
    have hb : K'.bpt σ₁ j₁ = K'.bpt σ₂ j₁ := by
      rw [← ha₁, ha₂, ← bpt_mod K' σ₂ hw₂ j₂, ← hjj, bpt_mod K' σ₂ hw₂]
    have := eq_of_bpt_eq hp hF hw₁ j₁ hb
    subst this
    exact rv_eq_of_mod hk'
  · obtain ⟨hF, -⟩ := tvMap_rv_eq hp hm
    have h1 := length_walk_fFt hp.noCollapse σ₁
    rw [hF, length_walk_fFt, hw₂] at h1
    exact absurd (List.length_eq_zero_iff.1 h1.symm) hw₁
  · have := (isSeg_key hs₂).2; rw [← hk3, key_rv_fst] at this; omega
  · obtain ⟨hF, -⟩ := tvMap_rv_eq hp hm
    have h1 := length_walk_fFt hp.noCollapse σ₁
    rw [hF, length_walk_fFt, hw₁] at h1
    exact absurd (List.length_eq_zero_iff.1 h1) hw₂
  · obtain ⟨hF, hk'⟩ := tvMap_rv_eq hp hm
    have hb : K'.base σ₁ = K'.base σ₂ := by
      have := ha₁.symm.trans ha₂; simpa using this
    have := eq_of_base_eq hp hF hb
    subst this
    exact rv_eq_of_mod hk'

/-- **Edges of the triangulation through a vertex lift uniquely.** -/
lemma link_unique {a a₁ a₂ : K'.TV} (h₁ : Nbr a a₁) (h₂ : Nbr a a₂)
    (hm : tvMap hp.noCollapse a₁ = tvMap hp.noCollapse a₂) : a₁ = a₂ := by
  have hk := key_eq_of_tvMap hp hm
  by_cases e₁ : a₁ = a
  · subst e₁; exact nbr_key h₂ hk
  by_cases e₂ : a₂ = a
  · subst e₂; exact (nbr_key h₁ hk.symm).symm
  cases a with
  | ctr σ =>
    rcases nbr_ctr h₁ with h | ⟨k₁, rfl⟩
    · exact absurd h e₁
    rcases nbr_ctr h₂ with h | ⟨k₂, rfl⟩
    · exact absurd h e₂
    exact rv_eq_of_mod (tvMap_rv_eq hp hm).2
  | ring σ i hi =>
    rw [ring_eq_rv] at h₁ h₂ e₁ e₂
    have b1 := K'.key_fst_bpt_le σ i
    have b2 := K'.key_fst_bpt_le σ (i + 1)
    have hk3 := congrArg Prod.fst hk
    rcases nbr_rv h₁ e₁ with rfl | ⟨k₁, rfl⟩ | ⟨hw, rfl | rfl⟩ | ⟨hw, rfl⟩ <;>
    rcases nbr_rv h₂ e₂ with rfl | ⟨k₂, rfl⟩ | ⟨hw', rfl | rfl⟩ | ⟨hw', rfl⟩
    all_goals first
      | rfl
      | exact rv_eq_of_mod (tvMap_rv_eq hp hm).2
      | exact absurd hk (K'.isSeg_bpt σ hw i).key_ne
      | exact absurd hk.symm (K'.isSeg_bpt σ hw i).key_ne
      | exact absurd hw' hw
      | exact absurd hw hw'
      | (exfalso; simp only [key_rv_fst, key_ctr_fst, key_v_fst] at hk3; omega)
  | v x => exact link_unique_low hp (by simp [key]) h₁ h₂ hm e₁ e₂
  | ep e i => exact link_unique_low hp (by simp [key]) h₁ h₂ hm e₁ e₂

/-! ### Lifts of generating simplices -/

lemma lift_disk (σ' : K'.F) {k : ℕ} (hk : k < K.nr (fFt hp.noCollapse σ')) {t : Finset K.TV}
    (hs : t ∈ K.diskGen (fFt hp.noCollapse σ') k) :
    ∃ t' ∈ K'.Gen, t' ∈ K'.diskGen σ' k ∧ t'.image (tvMap hp.noCollapse) = t := by
  rw [diskGen_map hp.noCollapse] at hs
  obtain ⟨t', ht', rfl⟩ := List.mem_map.1 hs
  exact ⟨t', Or.inr (Or.inr ⟨σ', k, by rwa [nr_fFt] at hk, ht'⟩), ht', rfl⟩

lemma walk_ne_nil_of_fFt {σ' : K'.F} (h : K.walk (fFt hp.noCollapse σ') ≠ []) : K'.walk σ' ≠ [] := by
  rw [walk_fFt hp.noCollapse] at h; simpa using h

lemma walk_eq_nil_of_fFt {σ' : K'.F} (h : K.walk (fFt hp.noCollapse σ') = []) : K'.walk σ' = [] := by
  rw [walk_fFt hp.noCollapse] at h; simpa using h

lemma lift_gen_low (a : K'.TV) (ha : (key a).1 ≤ 1) {τ : K.F} {k : ℕ} (hk : k < K.nr τ)
    {t : Finset K.TV} (hs : t ∈ K.diskGen τ k) (hat : tvMap hp.noCollapse a ∈ t) :
    ∃ t' ∈ K'.Gen, a ∈ t' ∧ t'.image (tvMap hp.noCollapse) = t := by
  have ha' : (key (tvMap hp.noCollapse a)).1 ≤ 1 := by rwa [key_tvMap]
  rcases mem_diskGen hs hat with h | ⟨j, h⟩ | ⟨hw, h⟩ | ⟨hw, h⟩
  · rw [h, key_ctr_fst] at ha'; omega
  · rw [h, key_rv_fst] at ha'; omega
  · obtain ⟨j₀, hj₀, h⟩ : ∃ j₀, (j₀ = k ∨ j₀ = k + 1) ∧ tvMap hp.noCollapse a = K.bpt τ j₀ := by
      rcases h with h | h
      · exact ⟨k, Or.inl rfl, h⟩
      · exact ⟨k + 1, Or.inr rfl, h⟩
    obtain ⟨σ', rfl, hb⟩ := exists_bpt_eq hp τ hw j₀ a h
    obtain ⟨t', ht', hdisk, rfl⟩ := lift_disk hp σ' hk hs
    refine ⟨t', ht', ?_, rfl⟩
    obtain ⟨w, hw', hwe⟩ := Finset.mem_image.1 hat
    have hwk := congrArg Prod.fst (key_eq_of_tvMap hp hwe)
    have hσw := walk_ne_nil_of_fFt hp hw
    suffices w = a by rw [← this]; exact hw'
    have hfin : ∀ j₁, (j₁ = k ∨ j₁ = k + 1) → w = K'.bpt σ' j₁ → w = a := by
      intro j₁ hj₁ hwj
      rw [hwj, ← hb] at hwe ⊢
      rw [← bpt_map, ← bpt_map] at hwe
      have hjj := bpt_mod_eq hw hj₁ hj₀ rfl (congrArg key hwe)
      rw [nr_fFt] at hjj
      rw [← bpt_mod K' σ' hσw j₁, hjj, bpt_mod K' σ' hσw]
    rcases mem_diskGen hdisk hw' with rfl | ⟨j, rfl⟩ | ⟨-, h1 | h1⟩ | ⟨hw0, -⟩
    · rw [key_ctr_fst] at hwk; omega
    · rw [key_rv_fst] at hwk; omega
    · exact hfin k (Or.inl rfl) h1
    · exact hfin (k + 1) (Or.inr rfl) h1
    · exact absurd hw0 hσw
  · cases a with
    | v x =>
      simp only [tvMap_v, TV.v.injEq] at h
      obtain ⟨σ', ⟨hbσ, hfσ⟩, -⟩ := hp.liftFace x τ h.symm
      have hF : fFt hp.noCollapse σ' = τ := by rw [fF_eq hp.noCollapse σ'] at hfσ; exact Option.some_inj.1 hfσ
      subst hF
      obtain ⟨t', ht', hdisk, rfl⟩ := lift_disk hp σ' hk hs
      refine ⟨t', ht', ?_, rfl⟩
      obtain ⟨w, hw', hwe⟩ := Finset.mem_image.1 hat
      have hwk := congrArg Prod.fst (key_eq_of_tvMap hp hwe)
      rcases mem_diskGen hdisk hw' with rfl | ⟨j, rfl⟩ | ⟨hw1, -⟩ | ⟨-, rfl⟩
      · rw [key_ctr_fst] at hwk; simp [key] at hwk
      · rw [key_rv_fst] at hwk; simp [key] at hwk
      · exact absurd (walk_eq_nil_of_fFt hp hw) hw1
      · rw [hbσ] at hw'; exact hw'
    | ep e i => simp at h
    | ring σ i hi => simp [key] at ha
    | ctr σ => simp [key] at ha

lemma lift_gen (a : K'.TV) {t : Finset K.TV} (ht : t ∈ K.Gen) (hat : tvMap hp.noCollapse a ∈ t) :
    ∃ t' ∈ K'.Gen, a ∈ t' ∧ t'.image (tvMap hp.noCollapse) = t := by
  rcases ht with ⟨w, rfl⟩ | ⟨e, he⟩ | ⟨τ, k, hk, hs⟩
  · refine ⟨{a}, Or.inl ⟨a, rfl⟩, Finset.mem_singleton_self a, ?_⟩
    rw [Finset.mem_singleton] at hat
    simp [hat]
  · cases a with
    | v x =>
      simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl <;>
        simp only [tvMap_v, Finset.mem_insert, Finset.mem_singleton, TV.v.injEq, reduceCtorEq,
          or_false, false_or] at hat
      · obtain ⟨e', ⟨hs, rfl⟩, -⟩ := hp.liftSrc x e hat.symm
        exact ⟨{.v (K'.src e'), .ep e' 0}, Or.inr (Or.inl ⟨e', by simp [edgeGen]⟩),
          by simp [hs], by simp [p.src_fE, Finset.image_insert]⟩
      · obtain ⟨e', ⟨hs, rfl⟩, -⟩ := hp.liftTgt x e hat.symm
        exact ⟨{.ep e' 1, .v (K'.tgt e')}, Or.inr (Or.inl ⟨e', by simp [edgeGen]⟩),
          by simp [hs], by simp [p.tgt_fE, Finset.image_insert]⟩
    | ep e'' i =>
      rcases mem_edgeGen he hat with h | h | ⟨j, h⟩
      · simp at h
      · simp at h
      simp only [tvMap_ep, TV.ep.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      rw [edgeGen_map hp.noCollapse] at he
      obtain ⟨t', ht', rfl⟩ := List.mem_map.1 he
      refine ⟨t', Or.inr (Or.inl ⟨e'', ht'⟩), ?_, rfl⟩
      obtain ⟨w, hw, hwe⟩ := Finset.mem_image.1 hat
      rcases mem_edgeGen ht' hw with rfl | rfl | ⟨j', rfl⟩
      · simp at hwe
      · simp at hwe
      · simp only [tvMap_ep, TV.ep.injEq, true_and] at hwe
        rw [← hwe]; exact hw
    | ring σ i hi =>
      rcases mem_edgeGen he hat with h | h | ⟨j, h⟩ <;> simp at h
    | ctr σ =>
      rcases mem_edgeGen he hat with h | h | ⟨j, h⟩ <;> simp at h
  · cases a with
    | ctr σ' =>
      rcases mem_diskGen hs hat with h | ⟨j, h⟩ | ⟨-, h | h⟩ | ⟨-, h⟩
      · simp only [tvMap_ctr, TV.ctr.injEq] at h
        subst h
        obtain ⟨t', ht', hdisk, rfl⟩ := lift_disk hp σ' hk hs
        refine ⟨t', ht', ?_, rfl⟩
        obtain ⟨w, hw, hwe⟩ := Finset.mem_image.1 hat
        have hwk := congrArg Prod.fst (key_eq_of_tvMap hp hwe)
        rcases mem_diskGen hdisk hw with rfl | ⟨j, rfl⟩ | ⟨-, rfl | rfl⟩ | ⟨-, rfl⟩
        · exact hw
        · rw [key_rv_fst, key_ctr_fst] at hwk; omega
        · have := K'.key_fst_bpt_le σ' k; rw [hwk, key_ctr_fst] at this; omega
        · have := K'.key_fst_bpt_le σ' (k + 1); rw [hwk, key_ctr_fst] at this; omega
        · simp [key] at hwk
      · exact absurd h (ctr_ne_rv _ _ _)
      · exact absurd h.symm (bpt_ne_ctr _ _ _)
      · exact absurd h.symm (bpt_ne_ctr _ _ _)
      · simp at h
    | ring σ' i hi =>
      have hai : tvMap hp.noCollapse (.ring σ' i hi) = K.rv (fFt hp.noCollapse σ') i := by rw [ring_eq_rv, ← rv_map]
      rw [hai] at hat
      rcases mem_diskGen hs hat with h | ⟨j, h⟩ | ⟨-, h | h⟩ | ⟨-, h⟩
      · exact absurd h.symm (ctr_ne_rv _ _ _)
      · obtain ⟨rfl, -⟩ := rv_inj h
        obtain ⟨t', ht', hdisk, rfl⟩ := lift_disk hp σ' hk hs
        refine ⟨t', ht', ?_, rfl⟩
        obtain ⟨w, hw, hwe⟩ := Finset.mem_image.1 hat
        rw [← hai] at hwe
        have hwk := congrArg Prod.fst (key_eq_of_tvMap hp hwe)
        rcases mem_diskGen hdisk hw with rfl | ⟨j', rfl⟩ | ⟨-, rfl | rfl⟩ | ⟨-, rfl⟩
        · simp [key] at hwk
        · rw [ring_eq_rv] at hwe ⊢
          rw [rv_eq_of_mod (tvMap_rv_eq hp hwe).2] at hw
          exact hw
        · have := K'.key_fst_bpt_le σ' k; rw [hwk] at this; simp [key] at this
        · have := K'.key_fst_bpt_le σ' (k + 1); rw [hwk] at this; simp [key] at this
        · simp [key] at hwk
      · exact absurd h.symm (bpt_ne_rv _ _ _ _)
      · exact absurd h.symm (bpt_ne_rv _ _ _ _)
      · exact absurd h.symm (v_ne_rv _ _ _)
    | v x => exact lift_gen_low hp _ (by simp [key]) hk hs hat
    | ep e i => exact lift_gen_low hp _ (by simp [key]) hk hs hat

/-! ### Assembly -/

lemma coe_triMap : ⇑(triMap hp) = tvMap hp.noCollapse := rfl

/-- **A combinatorial covering induces a simplicial covering of triangulations.** -/
theorem isSimplicialCovering_triMap : IsSimplicialCovering (triMap hp) where
  injOn σ hσ := by
    rw [coe_triMap]
    exact fun a ha b hb h => K'.key_injOn_face hσ ha hb (key_eq_of_tvMap hp h)
  lift a τ hτ hat := by
    rw [coe_triMap] at hat ⊢
    obtain ⟨-, t, ht, hτt⟩ := hτ
    obtain ⟨t', ht', hat', himg⟩ := lift_gen hp a ht (hτt hat)
    refine ⟨t'.filter (fun w => tvMap hp.noCollapse w ∈ τ),
      ⟨⟨a, Finset.mem_filter.2 ⟨hat', hat⟩⟩, t', ht', Finset.filter_subset _ _⟩,
      Finset.mem_filter.2 ⟨hat', hat⟩, ?_⟩
    ext c
    simp only [Finset.mem_image, Finset.mem_filter]
    constructor
    · rintro ⟨w, ⟨-, hw⟩, rfl⟩; exact hw
    · intro hc
      have : c ∈ t := hτt hc
      rw [← himg] at this
      obtain ⟨w, hw, rfl⟩ := Finset.mem_image.1 this
      exact ⟨w, ⟨hw, hc⟩, rfl⟩
  unique a σ₁ σ₂ h₁ h₂ ha₁ ha₂ himg := by
    rw [coe_triMap] at himg
    have sub : ∀ {σ₁ σ₂ : Finset K'.TV}, σ₁ ∈ K'.tri.faces → σ₂ ∈ K'.tri.faces → a ∈ σ₁ →
        a ∈ σ₂ → σ₁.image (tvMap hp.noCollapse) = σ₂.image (tvMap hp.noCollapse) → σ₁ ⊆ σ₂ := by
      intro σ₁ σ₂ h₁ h₂ ha₁ ha₂ himg b hb
      have : tvMap hp.noCollapse b ∈ σ₂.image (tvMap hp.noCollapse) := himg ▸ Finset.mem_image_of_mem _ hb
      obtain ⟨c, hc, hcb⟩ := Finset.mem_image.1 this
      obtain ⟨-, t₁, ht₁, hs₁⟩ := h₁
      obtain ⟨-, t₂, ht₂, hs₂⟩ := h₂
      have := link_unique hp (nbr_of_mem_gen ht₁ (hs₁ ha₁) (hs₁ hb))
        (nbr_of_mem_gen ht₂ (hs₂ ha₂) (hs₂ hc)) hcb.symm
      rw [this]; exact hc
    exact Finset.Subset.antisymm (sub h₁ h₂ ha₁ ha₂ himg) (sub h₂ h₁ ha₂ ha₁ himg.symm)

/-- **R5a.** The realization `K'.RX → K.RX` of a combinatorial covering `p : K' → K` is a
covering map. -/
theorem isCoveringMap_triMap : IsCoveringMap (triMap hp).realizationMap :=
  SimplicialCovering.isCoveringMap_realizationMap (isSimplicialCovering_triMap hp)

include hp in
/-- The same, stated on `K'.RX → K.RX`. -/
theorem isCoveringMap_RX : ∃ f : C(K'.RX, K.RX), IsCoveringMap f ∧
    ∀ x : K'.V, f (AbstractSimplicialComplex.vertex _ (.v x)) =
      AbstractSimplicialComplex.vertex _ (.v (p.fV x)) :=
  ⟨(triMap hp).realizationMap, isCoveringMap_triMap hp, fun x => by
    rw [PreAbstractSimplicialComplex.SimplicialMap.realizationMap_vertex]; rfl⟩

end CDCompact.Bridge.CovTri
