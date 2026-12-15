/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Chains
import CDCompact.Shared.AlgebraicTopology.Smith.CellularFixed

/-!
# The realization of a combinatorial complex: fixed cells and acyclicity

For a combinatorial `G`-2-complex `K`, the realization `|K.tri|` of its equivariant triangulation
is a `2`-dimensional admissible `G`-CW complex with equivariant characteristic maps (finite when
`K` is), and its fixed parts compare to those of `K`:
* fixed cells are the simplices over the fixed sub-collection (`cell_fixed_iff`), so fixed parts
  compare to those of `K` through `N` (`fixExact_iff_TT`, `exactOn_TT_iff_KK`, `fixExact_iff_KK`);
* the stabilizer of a simplex is the stabilizer of a cell of `K` (`exists_carrier`).

The comparison of fixed parts uses no finiteness, so for **every** (possibly infinite) `K`:
`isAcyclic_fixedSet_iff` (the `H`-fixed set of `|K.tri|` is acyclic iff `K.perm` is `H`-fixed
exact) and `isAcyclic_RC_iff` (`|K.tri|` is acyclic iff `K` is), packaged as
`exists_realization`.

`OS/Chain/CombRealization.lean` deduces `OSChain.combRealizationGen` (any cardinality) and
`OSChain.combRealization` (finite).
-/

open Set Finsupp TauCeti Topology.RelCWComplex CDCompact.Comb.Realization CDCompact.Smith

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G}

open TV

/-! ### Fixed cells -/

lemma W_fixColl_iff (H : Set G) (w : K.TV) :
    (K.fixColl H).W w ↔ ∀ h ∈ H, h • w = w := by
  rcases w with x | ⟨e, i⟩ | ⟨σ, j, hj⟩ | σ <;>
    simp [Coll.W, fixColl]

lemma over_fixColl_iff (H : Set G) (s : Finset K.TV) :
    (K.fixColl H).Over s ↔ ∀ w ∈ s, ∀ h ∈ H, h • w = w :=
  forall₂_congr fun w _ => W_fixColl_iff H w

lemma cell_fixed_iff (g : G) {n : ℕ} (c : cell K.RC n) :
    cellSmul (isAdmissible (K := K)) g c = c ↔
      ∀ w ∈ (c : AbstractSimplicialComplex.RealizationCell K.tri n).1.1, g • w = w := by
  classical
  rw [cellSmul_eq_cellMap]
  constructor
  · intro h
    have hv := congrArg
      (fun d : AbstractSimplicialComplex.RealizationCell K.tri n => d.1.1) h
    simp only [cellMap_val] at hv
    exact eq_of_image_eq g c.1.2 hv
  · intro h
    apply AbstractSimplicialComplex.RealizationCell.ext
    change (cellMap g c).1.1 = _
    rw [cellMap_val]
    conv_rhs => rw [← Finset.image_id (s := (c : AbstractSimplicialComplex.RealizationCell K.tri n).1.1)]
    exact Finset.image_congr fun w hw => h w hw

abbrev cellC := cellPermComplex (isAdmissible (K := K)) ℤ charEquivariant

lemma fN_image (H : Set G) : ∀ n, fN n '' ((cellC (K := K)).FixOf H n) = TT (K.fixColl H) n
  | 0 => by ext c; exact c.elim
  | 1 => by
    ext c
    simp only [TT, Set.mem_univ, iff_true]
    exact ⟨c, fun _ _ => rfl, rfl⟩
  | 2 => by
    ext c
    simp only [Set.mem_image, TT, Set.mem_ofPred_eq, over_fixColl_iff]
    constructor
    · rintro ⟨c', hc', rfl⟩ w hw h hh
      exact (cell_fixed_iff h c').mp (hc' h hh) w hw
    · intro hc
      exact ⟨c, fun h hh => (cell_fixed_iff h c).mpr fun w hw => hc w hw h hh, rfl⟩
  | 3 => by
    ext x
    rcases x with c | e
    · simp only [Set.mem_image, TT, Set.mem_ofPred_eq, over_fixColl_iff]
      constructor
      · rintro ⟨c', hc', h⟩ w hw g hg
        have h' : c' = c := Sum.inl_injective h
        subst h'
        exact (cell_fixed_iff g c').mp (hc' g hg) w hw
      · intro hc
        exact ⟨c, fun h hh => (cell_fixed_iff h c).mpr fun w hw => hc w hw h hh, rfl⟩
    · simp only [Set.mem_image, TT, Set.mem_ofPred_eq, iff_false, not_exists, not_and]
      intro c _ h; cases h
  | 4 => by
    ext x
    rcases x with c | e
    · simp only [Set.mem_image, TT, Set.mem_ofPred_eq, over_fixColl_iff]
      constructor
      · rintro ⟨c', hc', h⟩ w hw g hg
        have h' : c' = c := Sum.inl_injective h
        subst h'
        exact (cell_fixed_iff g c').mp (hc' g hg) w hw
      · intro hc
        exact ⟨c, fun h hh => (cell_fixed_iff h c).mpr fun w hw => hc w hw h hh, rfl⟩
    · simp only [Set.mem_image, TT, Set.mem_ofPred_eq, iff_false, not_exists, not_and]
      intro c _ h; cases h
  | 5 => by
    ext x; simp only [TT, Set.mem_empty_iff_false, iff_false]
    rintro ⟨c, -, -⟩; exact (isEmpty_cell 0).elim c
  | k + 6 => by
    ext x; simp only [TT, Set.mem_empty_iff_false, iff_false]
    rintro ⟨c, -, -⟩; exact (isEmpty_cell (k + 1)).elim c

/-- **The fixed part of `|K.tri|` is exact iff `K.tri` over the fixed sub-collection is.** -/
theorem fixExact_iff_TT (H : Set G) :
    (cellC (K := K)).FixExact H ↔ ExactOn K.nd (TT (K.fixColl H)) := by
  refine forall_congr' fun m => ?_
  rw [exactAt_iff_of_injective_smul fN fN_injective uN uN_sq fN_comm]
  simp only [fN_image]

/-! ### Stabilizers -/

/-- Whether `g` fixes a cell of `K`. -/
def FixK (K : CombComplex G) (g : G) : K.V ⊕ K.E ⊕ K.F → Prop
  | Sum.inl x => g • x = x
  | Sum.inr (Sum.inl e) => g • e = e
  | Sum.inr (Sum.inr σ) => g • σ = σ

lemma disk_fixed {σ : K.F} {k : ℕ} {t : Finset K.TV} (ht : t ∈ K.diskGen σ k) {g : G}
    (hg : g • σ = σ) {w : K.TV} (hw : w ∈ t) : g • w = w := by
  have hr : ∀ j, g • K.rv σ j = K.rv σ j := fun j => by rw [← K.rv_smul, hg]
  have hb : ∀ j, g • K.bpt σ j = K.bpt σ j := fun j => by rw [← K.bpt_smul, hg]
  have hc : g • (ctr σ : K.TV) = ctr σ := by simp [hg]
  have hv : g • (v (K.base σ) : K.TV) = v (K.base σ) := by simp [← K.smul_base, hg]
  rcases diskGen_cases ht with rfl | rfl | ⟨-, rfl⟩ <;> rcases mem3 hw with rfl | rfl | rfl <;>
    first | exact hr _ | exact hb _ | exact hc | (unfold xv; split_ifs; exact hv; exact hb _)

lemma seg_fixed {e : K.E} {t : Finset K.TV} (ht : t ∈ K.edgeGen e) {g : G} (hg : g • e = e)
    {w : K.TV} (hw : w ∈ t) : g • w = w := by
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl <;> rcases mem2 hw with rfl | rfl <;>
    simp [hg, ← K.smul_src, ← K.smul_tgt]

/-- **The stabilizer of a simplex is the stabilizer of a cell of `K`.** -/
lemma exists_carrier {s : Finset K.TV} (hs : s ∈ K.tri) :
    ∃ κ, ∀ g : G, (∀ w ∈ s, g • w = w) ↔ FixK K g κ := by
  obtain ⟨hne, t, ht, hst⟩ := hs
  by_cases hA : ∃ σ, ∃ w ∈ s, w = ctr σ ∨ ∃ j hj, w = ring σ j hj
  · obtain ⟨σ, w, hw, hw'⟩ := hA
    have htσ : ∃ k, t ∈ K.diskGen σ k ∨ t = {w} := by
      rcases ht with ⟨w', rfl⟩ | ⟨e, he⟩ | ⟨σ', k, -, hd⟩
      · exact ⟨0, Or.inr (by simpa using (Finset.mem_singleton.mp (hst hw)).symm ▸ rfl)⟩
      · have := K.not_mem_edgeGen_of_key he (hst hw)
        rcases hw' with rfl | ⟨j, hj, rfl⟩ <;> simp [key] at this
      · refine ⟨k, Or.inl ?_⟩
        rcases hw' with rfl | ⟨j, hj, rfl⟩
        · obtain ⟨h1, -⟩ := K.eq_of_ctr_mem hd (hst hw); subst h1; exact hd
        · have h1 := K.eq_of_ring_mem hd (hst hw); subst h1; exact hd
    refine ⟨Sum.inr (Sum.inr σ), fun g => ⟨fun h => ?_, fun h w' hw'' => ?_⟩⟩
    · have := h w hw
      rcases hw' with rfl | ⟨j, hj, rfl⟩ <;> simpa [FixK] using this
    · obtain ⟨k, hk | hk⟩ := htσ
      · exact disk_fixed hk h (hst hw'')
      · have := hst hw''; rw [hk, Finset.mem_singleton] at this; subst this
        rcases hw' with rfl | ⟨j, hj, rfl⟩ <;> simp [FixK] at h ⊢ <;> exact h
  push Not at hA
  by_cases hB : ∃ e i, (ep e i : K.TV) ∈ s
  · obtain ⟨e, i, hei⟩ := hB
    have hsub : ∀ w ∈ s, w = v (K.src e) ∨ w = ep e 0 ∨ w = ep e 1 ∨ w = v (K.tgt e) := by
      intro w hw
      have hnr : ∀ σ, w ≠ ctr σ ∧ ∀ j hj, w ≠ ring σ j hj := fun σ =>
        ⟨(hA σ w hw).1, fun j hj => (hA σ w hw).2 j hj⟩
      rcases ht with ⟨w', rfl⟩ | ⟨e', he'⟩ | ⟨σ', k, -, hd⟩
      · have h1 := Finset.mem_singleton.mp (hst hw); have h2 := Finset.mem_singleton.mp (hst hei)
        rw [h1, ← h2]; fin_cases i <;> simp
      · have := K.eq_of_ep_mem_edgeGen he' (hst hei); subst this
        have hw' := hst hw
        simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he'
        rcases he' with h | h | h <;> rw [h] at hw' <;> rcases mem2 hw' with rfl | rfl <;> simp
      · have hmem : ∀ x ∈ s, ∃ j, x = K.bpt σ' j ∨ x = v (K.base σ') := by
          intro x hx
          have hx' := hst hx
          have hnx : ∀ τ, x ≠ ctr τ ∧ ∀ j hj, x ≠ ring τ j hj := fun τ =>
            ⟨(hA τ x hx).1, fun j hj => (hA τ x hx).2 j hj⟩
          have hrv : ∀ j, x ≠ K.rv σ' j := fun j h => (hnx σ').2 _ _ h
          rcases diskGen_cases hd with rfl | rfl | ⟨-, rfl⟩ <;> rcases mem3 hx' with h | h | h
          · exact absurd h (hnx σ').1
          · exact absurd h (hrv _)
          · exact absurd h (hrv _)
          · exact absurd h (hrv _)
          · exact absurd h (hrv _)
          · unfold xv at h; split_ifs at h
            · exact ⟨0, Or.inr h⟩
            · exact ⟨_, Or.inl h⟩
          · exact absurd h (hrv _)
          · exact ⟨_, Or.inl h⟩
          · exact ⟨_, Or.inl h⟩
        -- all vertices of `s` lie on a segment through `eᵢ`
        rcases diskGen_cases hd with rfl | rfl | ⟨hw0, rfl⟩
        · rcases mem3 (hst hei) with h | h | h <;> simp [rv] at h
        · have hx := mem3 (hst hei)
          have hw' := mem3 (hst hw)
          rcases hx with h | h | h
          · simp [rv] at h
          · simp [rv] at h
          · rcases hw' with h' | h' | h'
            · exact ((hA σ' w hw).2 _ _ h').elim
            · exact ((hA σ' w hw).2 _ _ h').elim
            · rw [h', ← h]; fin_cases i <;> simp
        · obtain ⟨e3, he3⟩ := K.isSeg_bpt σ' (by simpa using hw0) k
          have hsub3 : s ⊆ {K.bpt σ' k, K.bpt σ' (k + 1)} := by
            intro x hx
            rcases mem3 (hst hx) with h | h | h
            · exact absurd h ((hA σ' x hx).2 _ _)
            · rw [h]; simp
            · rw [h]; simp
          have hee := K.eq_of_ep_mem_edgeGen he3 (hsub3 hei)
          subst hee
          have hw' := hsub3 hw
          simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he3
          rcases he3 with h | h | h <;> rw [h] at hw' <;> rcases mem2 hw' with rfl | rfl <;> simp
    refine ⟨Sum.inr (Sum.inl e), fun g => ⟨fun h => ?_, fun h w hw => ?_⟩⟩
    · have := h _ hei; simpa [FixK] using this
    · rcases hsub w hw with rfl | rfl | rfl | rfl <;> simp [FixK] at h ⊢ <;>
        first | exact h | rw [← K.smul_src, h] | rw [← K.smul_tgt, h]
  · push Not at hB
    obtain ⟨w, hw⟩ := hne
    have hv : ∀ w ∈ s, ∃ x, w = v x := by
      intro w hw
      rcases w with x | ⟨e, i⟩ | ⟨σ, j, hj⟩ | σ
      · exact ⟨x, rfl⟩
      · exact absurd hw (hB e i)
      · exact absurd rfl ((hA σ _ hw).2 j hj)
      · exact absurd rfl ((hA σ _ hw).1)
    obtain ⟨x, rfl⟩ := hv w hw
    have hs1 : ∀ w' ∈ s, w' = v x := by
      intro w' hw'
      by_contra hne'
      have hface : ({v x, w'} : Finset K.TV) ∈ K.tri :=
        ⟨by simp, t, ht, fun y hy => by rcases mem2 hy with rfl | rfl <;> [exact hst hw; exact hst hw']⟩
      obtain ⟨y, hy, hyv⟩ := exists_nonv_of_edge hface (Finset.card_pair (Ne.symm hne'))
      obtain ⟨z, hz⟩ := hv y (by rcases mem2 hy with rfl | rfl <;> assumption)
      exact hyv z hz
    refine ⟨Sum.inl x, fun g => ⟨fun h => ?_, fun h w' hw' => ?_⟩⟩
    · have := h _ hw; simpa [FixK] using this
    · rw [hs1 w' hw']; simp [FixK] at h ⊢; exact h

/-! ### Finiteness and dimension -/

/-- An injection of the vertices of `K.tri` into a type that is finite when `K` is. -/
def tvCode : K.TV → K.V ⊕ (K.E × Fin 2) ⊕ (Σ σ : K.F, Fin (K.nr σ)) ⊕ K.F
  | v x => Sum.inl x
  | ep e i => Sum.inr (Sum.inl (e, i))
  | ring σ k hk => Sum.inr (Sum.inr (Sum.inl ⟨σ, k, hk⟩))
  | ctr σ => Sum.inr (Sum.inr (Sum.inr σ))

lemma tvCode_injective : Function.Injective (tvCode (K := K)) := by
  intro a b h
  rcases a with x | ⟨e, i⟩ | ⟨σ, k, hk⟩ | σ <;> rcases b with x' | ⟨e', i'⟩ | ⟨σ', k', hk'⟩ | σ' <;>
    simp [tvCode] at h ⊢ <;> first | exact h | (obtain ⟨rfl, h2⟩ := h; simpa using h2)

instance [Finite K.V] [Finite K.E] [Finite K.F] : Finite K.TV :=
  Finite.of_injective _ tvCode_injective

instance [Finite K.V] [Finite K.E] [Finite K.F] (n : ℕ) : Finite (cell K.RC n) := by
  change Finite (AbstractSimplicialComplex.RealizationCell K.tri n)
  infer_instance

lemma dimLE_RC : DimLE K.RC 2 := fun _ hn => isEmpty_realizationCell (by omega)

/-! ### Fixed sets and acyclicity, for every `K`

No finiteness is assumed here: the comparison of `K.tri` with `K` (`exactOn_TT_iff_KK`) holds for
infinite `K`. -/

/-- **The `H`-fixed set of `|K.tri|` is acyclic iff the `H`-fixed part of `K.perm` is exact.** -/
theorem isAcyclic_fixedSet_iff (H : Subgroup G) :
    IsAcyclic (CDCompact.fixedSet H (K.RC : Set K.RX)) ↔ K.perm.FixExact (H : Set G) := by
  rw [fixExact_iff_KK, ← exactOn_TT_iff_KK, ← fixExact_iff_TT]
  exact ⟨fixExact_of_isAcyclic isAdmissible charEquivariant H,
    OSChain.isAcyclic_of_fixExact charEquivariant H⟩

lemma fixedSet_bot_RC : CDCompact.fixedSet (⊥ : Subgroup G) (K.RC : Set K.RX) = K.RC := by
  ext y
  simp only [CDCompact.fixedSet, Set.mem_image]
  constructor
  · rintro ⟨z, -, rfl⟩; exact z.2
  · intro hy
    refine ⟨⟨y, hy⟩, fun h hh => ?_, rfl⟩
    rw [Subgroup.mem_bot] at hh; subst hh; exact one_smul _ _

/-- **`|K.tri|` is acyclic iff `K` is**, for every combinatorial `G`-2-complex `K`. -/
theorem isAcyclic_RC_iff : IsAcyclic (K.RC : Set K.RX) ↔ K.Acyclic := by
  rw [← fixedSet_bot_RC, isAcyclic_fixedSet_iff]
  have h : ∀ n, K.perm.FixOf ((⊥ : Subgroup G) : Set G) n = Set.univ := fun n =>
    Set.eq_univ_of_forall fun s h hh => by rw [Subgroup.mem_bot.mp hh, one_smul]
  simp only [Smith.PermComplex.FixExact, Acyclic, Smith.PermComplex.Exact, h, supported_univ]

/-- **Realization of a combinatorial `G`-2-complex, any cardinality.** `|K.tri|` is a
`2`-dimensional admissible `G`-CW complex with equivariant characteristic maps; it is acyclic iff
`K` is, and its `H`-fixed set is acyclic iff the `H`-fixed part of `K.perm` is exact. (It has
finitely many cells when `K` does; see the instances above.) -/
theorem exists_realization (K : CombComplex G) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : Topology.CWComplex C)
      (_ : MulAction G C) (hadm : IsAdmissibleAction G C) (_ : CharEquivariant hadm),
      DimLE C 2 ∧ (IsAcyclic C ↔ K.Acyclic) ∧
      ∀ H : Subgroup G, IsAcyclic (CDCompact.fixedSet H C) ↔ K.perm.FixExact (H : Set G) :=
  ⟨K.RX, inferInstance, inferInstance, K.RC, K.instCW, inferInstance, isAdmissible,
    charEquivariant, dimLE_RC, isAcyclic_RC_iff, isAcyclic_fixedSet_iff⟩

end CDCompact.Comb.CombComplex
