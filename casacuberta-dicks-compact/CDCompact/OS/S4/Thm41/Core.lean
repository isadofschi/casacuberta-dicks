/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S4.Thm41.Reduction
import CDCompact.Shared.AlgebraicTopology.CWComplex.Components
import CDCompact.OS.S0.NerveLemma01CW
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Cones
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Embed
import CDCompact.OS.S1.Prop18.Construction
import CDCompact.Shared.AlgebraicTopology.GCW.FixedSubcomplex
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge
import CDCompact.Shared.GroupTheory.Solvable

/-!
# [OS02, Theorem 4.1] (Segev): the core

The statement is Segev's [S1, Theorem 3.4]; the proof formalized here is [OS02]'s proof of
Theorem 4.1 (Lemma 0.1, Lemma 1.6, Prop. 1.8 for `d = 1`, Smith theory), not the proof in [S1].

`segevSimpleCore` proves the core by the argument of [OS02, Thm. 4.1]. Suppose `X^G` is
not connected. Fix a proper subgroup `H`, and cover `X^{>H}` by:
* the fixed sets `X^K` for `H < K < G`;
* the components of `X^G`.

The index poset is `{K | H < K < G}`, with the components added as pairwise incomparable tops
(`Sum.Lex`). The cover is acyclic (`CWComplex.Subcomplex.exactAt_componentSubcomplex`) and has
largest indices: the
stabilizer of a cell, or its component. `X^{>H}` has `H₂ = 0` because `X` is `2`-dimensional
and acyclic. So the nerve lemma (`exactAt_nerve`) gives `H₂ = 0` for the order complex of the
index poset. There are at least two tops, so `exactAt_of_two_tops` gives `H₁ = 0` for
`Δ({K | H < K < G})` (via `exactAt_of_embed`). This is the hypothesis of
`Prop18.false_of_hyp` ([OS02, Prop. 1.8] for `d = 1` with the tree fixed point theorem), so we get
a contradiction.

`segevAcyclicFixedSet` is then Segev's theorem ([OS02, Thm. 4.1]): the reduction to nonabelian
simple groups (helpers in `Reduction.lean`) and the core.
-/

open Finsupp CDCompact.Smith CDCompact.Nerve Set Topology Topology.RelCWComplex TauCeti Sum
open Topology.CWComplex.Subcomplex (componentSubcomplex exactAt_componentSubcomplex
  exists_connectedComponentIn_ne openCell_subset_connectedComponentIn
  connectedComponentIn_eq_of_mem_I)

namespace CDCompact.Segev

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
  {G : Type} [Group G] [MulAction G C] (hadm : IsAdmissibleAction G C)

/-- The stabilizer of a cell. -/
noncomputable def cellStab {n : ℕ} (i : cell C n) : Subgroup G :=
  @MulAction.stabilizer G _ _ (cellAction hadm n) i

lemma mem_fixedCells_iff_le {n : ℕ} {i : cell C n} {K : Subgroup G} :
    i ∈ fixedCells K n ↔ K ≤ cellStab hadm i := by
  rw [mem_fixedCells_iff' (hadm := hadm)]
  exact ⟨fun h g hg => h g hg, fun h g hg => h hg⟩

lemma mem_subCells_fixed {K : Subgroup G} {n : ℕ} (s : cell C n) :
    s ∈ subCells (fixedSubcomplex hadm K) (n + 2) ↔ s ∈ fixedCells K n := by
  rw [subCells_fixedSubcomplex]

section Nerve

variable [Finite G] (hdim : DimLE C 2) (hC : IsAcyclic C)
  (hH : ∀ K : Subgroup G, K ≠ ⊤ → IsAcyclic (fixedSet K C))
  (hZ : ∀ k, ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (subCells (fixedSubcomplex hadm ⊤) n))
    (k + 2))
  {z₁ z₂ : X} (hz₁ : z₁ ∈ (fixedSubcomplex hadm ⊤ : Set X))
  (hz₂ : z₂ ∈ (fixedSubcomplex hadm ⊤ : Set X))
  (hc : connectedComponentIn (fixedSubcomplex hadm ⊤ : Set X) z₁ ≠
    connectedComponentIn (fixedSubcomplex hadm ⊤ : Set X) z₂)

include hdim hC hH hZ hz₁ hz₂ hc in
/-- **`Δ({K | H < K < G})` has `H₁ = 0`** when `X^G` is disconnected. -/
theorem nerveExact (H : Subgroup G) :
    ExactAt (C := fun n => Nerve.oS {K : Subgroup G // H < K ∧ K ≠ ⊤} n →₀ ℤ)
      (Nerve.od {K : Subgroup G // H < K ∧ K ≠ ⊤}) (fun _ => ⊤) 2 := by
  classical
  set Z := fixedSubcomplex hadm ⊤ with hZdef
  let ι := {K : Subgroup G // H < K ∧ K ≠ ⊤}
  let Cp := {S : Set X // ∃ z ∈ (Z : Set X), S = connectedComponentIn (Z : Set X) z}
  let Q := Lex (ι ⊕ Cp)
  have hzc : ∀ c : Cp,
      c.2.choose ∈ (Z : Set X) ∧ c.1 = connectedComponentIn (Z : Set X) c.2.choose :=
    fun c => c.2.choose_spec
  -- components contained in each other are equal
  have hCp_le : ∀ c c' : Cp, c ≤ c' → c = c' := by
    rintro ⟨_, z, hz, rfl⟩ ⟨_, z', hz', rfl⟩ h
    apply Subtype.ext
    have hmem : z ∈ connectedComponentIn (Z : Set X) z' := h (mem_connectedComponentIn hz)
    exact (connectedComponentIn_eq hmem).symm
  let E : Q → CWComplex.Subcomplex C := fun q =>
    Sum.elim (fun K : ι => fixedSubcomplex hadm K.1)
      (fun c : Cp => componentSubcomplex Z c.2.choose)
      (ofLex q)
  have hEl : ∀ K : ι, E (toLex (inl K)) = fixedSubcomplex hadm K.1 := fun _ => rfl
  have hEr : ∀ c : Cp, E (toLex (inr c)) = componentSubcomplex Z c.2.choose := fun _ => rfl
  have hZI : ∀ n, Z.I n = fixedCells (⊤ : Subgroup G) n := fun n => by
    ext s; rw [← mem_subCells_iff, mem_subCells_fixed]
  -- cells of the components are cells of `Z`
  have hrZ : ∀ (c : Cp) n (s : cell C n), s ∈ subCells (E (toLex (inr c))) (n + 2) →
      s ∈ fixedCells (⊤ : Subgroup G) n := fun c n s hs => by
    rw [hEr, mem_subCells_iff] at hs
    rw [← hZI]; exact hs.1
  have hexC : ∀ m, ExactAt (C := fun m => cS C m →₀ ℤ) (cd C ℤ) (fun _ => ⊤) m :=
    (exact_cd_iff ℤ).mpr hC
  have hE : NerveCover E :=
    { anti := fun {α β} hαβ m => by
        match m with
        | 0 => exact fun s => isEmptyElim (α := PEmpty) s
        | 1 => rw [subCells_one, subCells_one]
        | n + 2 =>
          intro s hs
          induction α using Lex.rec with
          | h α =>
          induction β using Lex.rec with
          | h β =>
          rcases α with K | c <;> rcases β with K' | c'
          · rw [hEl, mem_subCells_fixed] at hs ⊢
            exact fixedCells_mono hadm ((Lex.inl_le_inl_iff (α := ι) (β := Cp)).mp hαβ) hs
          · rw [hEl, mem_subCells_fixed]
            exact fixedCells_mono hadm le_top (hrZ c' n s hs)
          · exact absurd hαβ Lex.not_inr_le_inl
          · rw [hCp_le c c' ((Lex.inr_le_inr_iff (α := ι) (β := Cp)).mp hαβ)]; exact hs
      max := fun n s hs => by
        by_cases hsZ : s ∈ fixedCells (⊤ : Subgroup G) n
        · have hsZ' : s ∈ Z.I n := (hZI n).symm ▸ hsZ
          obtain ⟨x, hx⟩ := nonempty_openCell n s
          have hxZ : x ∈ (Z : Set X) := RelCWComplex.Subcomplex.openCell_subset_of_mem Z hsZ' hx
          let cx : Cp := ⟨connectedComponentIn (Z : Set X) x, x, hxZ, rfl⟩
          have hcx : connectedComponentIn (Z : Set X) (cx.2.choose) =
              connectedComponentIn (Z : Set X) x := ((hzc cx).2).symm
          refine ⟨toLex (inr cx), ?_, fun β hβ => ?_⟩
          · rw [hEr, mem_subCells_iff]
            refine ⟨hsZ', ?_⟩
            rw [hcx]; exact openCell_subset_connectedComponentIn Z hsZ' hx
          · induction β using Lex.rec with
            | h β =>
            rcases β with K | c
            · exact Lex.inl_le_inr _ _
            · rw [hEr, mem_subCells_iff] at hβ
              have h1 : s ∈ (componentSubcomplex Z cx.2.choose).I n := by
                refine ⟨hsZ', ?_⟩
                rw [hcx]; exact openCell_subset_connectedComponentIn Z hsZ' hx
              have heq := connectedComponentIn_eq_of_mem_I Z hβ h1
              have : c = cx := Subtype.ext (by rw [(hzc c).2, (hzc cx).2, heq])
              rw [this]
        · obtain ⟨_, ⟨α, rfl⟩, hα⟩ := hs
          induction α using Lex.rec with
          | h α =>
          rcases α with K | c
          · beta_reduce at hα
            rw [hEl, mem_subCells_fixed] at hα
            have hKs : K.1 ≤ cellStab hadm s := (mem_fixedCells_iff_le hadm).mp hα
            have hst : cellStab hadm s ≠ ⊤ := fun h =>
              hsZ ((mem_fixedCells_iff_le hadm).mpr (h ▸ le_rfl))
            let γ : ι := ⟨cellStab hadm s, lt_of_lt_of_le K.2.1 hKs, hst⟩
            refine ⟨toLex (inl γ), ?_, fun β hβ => ?_⟩
            · rw [hEl, mem_subCells_fixed]
              exact (mem_fixedCells_iff_le hadm).mpr le_rfl
            · induction β using Lex.rec with
              | h β =>
              rcases β with K' | c'
              · rw [hEl, mem_subCells_fixed] at hβ
                exact Lex.inl_le_inl_iff.mpr ((mem_fixedCells_iff_le hadm).mp hβ)
              · exact absurd (hrZ c' n s hβ) hsZ
          · exact absurd (hrZ c n s hα) hsZ
      acyc := fun α m => by
        induction α using Lex.rec with
        | h α =>
        rcases α with K | c
        · rw [hEl, ← exactAt_subcomplex_iff]
          exact (exact_cd_iff ℤ (Y := (fixedSubcomplex hadm K.1 : Set X))).mpr (hH K.1 K.2.2) m
        · rw [hEr]
          exact exactAt_componentSubcomplex Z (hzc c).1 hZ m }
  -- the two tops
  let c₁ : Cp := ⟨connectedComponentIn (Z : Set X) z₁, z₁, hz₁, rfl⟩
  let c₂ : Cp := ⟨connectedComponentIn (Z : Set X) z₂, z₂, hz₂, rfl⟩
  have : Nonempty Q := ⟨toLex (inr c₁)⟩
  -- `X^{>H}` has `H₂ = 0`
  have hY : ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (covCells E n)) 3 := by
    intro z _ hdz
    have hz0 : z = 0 := cd_three_injective hexC hdim (by rw [hdz, map_zero])
    exact ⟨0, zero_mem _, by rw [map_zero, hz0]⟩
  have hQ := exactAt_nerve hE 3 hY
  have hQ' : ExactAt (od Q) (fun m => supported ℤ ℤ (inP (univ : Set Q) m)) 3 := by
    have : (fun m => supported ℤ ℤ (inP (univ : Set Q) m)) = fun _ => ⊤ := by
      funext m
      have : inP (univ : Set Q) m = univ := by
        match m with
        | 0 => rfl
        | 1 => rfl
        | _ + 2 => exact eq_univ_of_forall fun _ _ => trivial
      rw [this, supported_univ]
    rw [this]; exact hQ
  -- the tops are maximal and incomparable
  have hnlt : ∀ (c : Cp) (x : Q), ¬ toLex (inr c) < x := by
    intro c x hx
    induction x using Lex.rec with
    | h x =>
    rcases x with K | c'
    · exact Lex.not_inr_le_inl hx.le
    · exact hx.ne (by rw [hCp_le c c' (Lex.inr_le_inr_iff.mp hx.le)])
  let f : ι ↪o Q := OrderEmbedding.ofMapLEIff (fun K => toLex (inl K))
    (fun _ _ => Lex.inl_le_inl_iff)
  have h2 := exactAt_of_two_tops (P := range f) (Q := univ) (t₁ := toLex (inr c₁))
    (t₂ := toLex (inr c₂)) (subset_univ _) trivial trivial
    (fun h => hc (congrArg Subtype.val (inr_injective (toLex.injective h))))
    (by rintro _ ⟨K, rfl⟩; exact Lex.inl_lt_inr _ _)
    (by rintro _ ⟨K, rfl⟩; exact Lex.inl_lt_inr _ _)
    (fun x _ => hnlt c₁ x)
    (fun x _ hx => by
      induction x using Lex.rec with
      | h x =>
      rcases x with K | c
      · exact ⟨K, rfl⟩
      · exact absurd hx (fun h => hnlt c (toLex (inr c₁)) (by
          have := hCp_le c c₁ (Lex.inr_le_inr_iff.mp h.le)
          rw [this] at h; exact absurd h (lt_irrefl _))))
    0 hQ'
  exact exactAt_of_embed f 2 h2

end Nerve

/-- **The core of [OS02, Thm 4.1]**: under the minimal-counterexample hypotheses, `C^G` is
connected (`H̃₀ = 0`). The remaining proof uses [OS02, Lemma 0.1], [OS02, Prop. 1.8] and the
fixed point theorem for trees.

**The core of [OS02, Thm. 4.1].** -/
theorem segevSimpleCore :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [MulAction G C],
      IsSimpleGroup G → ¬ Group.IsSolvable G →
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      (∀ H : Subgroup G, H ≠ ⊤ → IsAcyclic (fixedSet H C)) →
      (fixedSet (⊤ : Subgroup G) C).Nonempty →
      (∀ q : ℕ, Subsingleton ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) (q + 1)).obj
        (TopCat.of (fixedSet (⊤ : Subgroup G) C)))) →
      Subsingleton ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).obj
        (TopCat.of (fixedSet (⊤ : Subgroup G) C))) := by
  intro G _ _ X _ _ C _ _ hsimp hns hadm hdim hC hH hne hq
  by_contra hnot
  set Z := fixedSubcomplex hadm ⊤
  have hZ : ∀ k, ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (subCells Z n)) (k + 2) := fun k =>
    (exactAt_subcomplex_iff Z (k + 2)).mp
      ((exactAt_cd_succ_iff_reduced ℤ k (Y := (Z : Set X))).mpr (hq k))
  obtain ⟨z₁, hz₁, z₂, hz₂, hc⟩ := exists_connectedComponentIn_ne Z hne hnot
  haveI : Nontrivial G := IsSimpleGroup.toNontrivial
  refine Prop18.false_of_hyp (G := G) ⟨fun M hM hMn => ?_, fun N hN => ?_, fun p hp hpG => ?_,
    fun H _ _ => nerveExact hadm hdim hC hH hZ hz₁ hz₂ hc H⟩
  · -- a normal maximal subgroup is trivial, so `G` is cyclic
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal M with rfl | rfl
    · obtain ⟨g, hg⟩ := exists_ne (1 : G)
      have hcyc : IsCyclic G := isCyclic_iff_exists_zpowers_eq_top.mpr
        ⟨g, hM.2 _ (bot_lt_iff_ne_bot.mpr (fun h => hg ((Subgroup.zpowers_eq_bot).mp h)))⟩
      exact hns (Group.isSolvable_of_comm (@IsCyclic.commGroup G _ hcyc).mul_comm)
    · exact hM.1 rfl
  · exact IsSimpleGroup.eq_bot_or_eq_top_of_normal N
  · have := Fact.mk hp
    haveI := hpG.isNilpotent
    exact hns inferInstance

/-- **Segev / [OS02, Thm. 4.1]**: for a 2-dimensional acyclic
`G`-complex (not necessarily finite), `C^G` is acyclic or empty, and acyclic if `G` is solvable.

The reduction to nonabelian simple groups follows [S1] (minimal counterexample), and the
simple case is `segevSimpleCore`. -/
theorem segevAcyclicFixedSet :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      (fixedSet (⊤ : Subgroup G) C = ∅ ∨ IsAcyclic (fixedSet (⊤ : Subgroup G) C)) ∧
      (Group.IsSolvable G → IsAcyclic (fixedSet (⊤ : Subgroup G) C)) := by
  suffices h : ∀ n (G : Type) [Group G] [Finite G], Nat.card G = n →
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      (fixedSet (⊤ : Subgroup G) C = ∅ ∨ IsAcyclic (fixedSet (⊤ : Subgroup G) C)) ∧
        (Group.IsSolvable G → IsAcyclic (fixedSet (⊤ : Subgroup G) C)) by
    intro G _ _ X _ _ C _ _ hadm hdim hC
    exact h _ G rfl X C hadm hdim hC
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro G _ _ hn X _ _ C _ _ hadm hdim hC
  -- the p-group case
  have hpgrp : ∀ p m, p.Prime → Nat.card G = p ^ m →
      (fixedSet (⊤ : Subgroup G) C = ∅ ∨ IsAcyclic (fixedSet (⊤ : Subgroup G) C)) ∧
        (Group.IsSolvable G → IsAcyclic (fixedSet (⊤ : Subgroup G) C)) := by
    intro p m hp hcard
    have : Fact p.Prime := ⟨hp⟩
    exact Smith.segevAcyclicFixedSet_pGroup hadm hcard hdim hC
  by_cases hN : ∃ N : Subgroup G, N.Normal ∧ N ≠ ⊥ ∧ N ≠ ⊤
  · obtain ⟨N, hNn, hNb, hNt⟩ := hN
    have hcardN : Nat.card N < n := by
      rw [← hn, ← Subgroup.card_top (G := G)]
      exact Subgroup.card_lt_of_lt (lt_top_iff_ne_top.mpr hNt)
    have hIHN := ih _ hcardN N rfl X C (hadm.restrict N) hdim hC
    rw [fixedSet_top_subgroup] at hIHN
    have hsub : fixedSet (⊤ : Subgroup G) C ⊆ fixedSet N C := fixedSet_anti le_top C
    have hcardQ : Nat.card (G ⧸ N) < n := by
      have h1 := Subgroup.card_mul_index N
      have h2 := (Subgroup.one_lt_card_iff_ne_bot N).mpr hNb
      rw [Subgroup.index_eq_card] at h1
      have hpos : 0 < Nat.card (G ⧸ N) := Nat.card_pos
      rw [← hn, ← h1]
      nlinarith
    rcases hIHN.1 with hempty | hacN
    · refine ⟨Or.inl (subset_empty_iff.mp (hempty ▸ hsub)), fun hsol => ?_⟩
      exact absurd hempty (hIHN.2 inferInstance).1.ne_empty
    · have hQ := ih _ hcardQ (G ⧸ N) rfl X (fixedSub hadm N) (isAdmissibleAction_quotient)
        (dimLE_subcomplex hdim _) hacN
      rw [fixedSet_top_quotient] at hQ
      exact ⟨hQ.1, fun hsol => hQ.2 inferInstance⟩
  push Not at hN
  by_cases htriv : Nat.card G = 1
  · exact hpgrp 2 0 Nat.prime_two (by rw [htriv, pow_zero])
  have : Nontrivial G := by
    rw [← Finite.one_lt_card_iff_nontrivial]
    have := Nat.card_pos (α := G)
    omega
  have : IsSimpleGroup G := ⟨fun N hN' => by
    by_cases hb : N = ⊥
    · exact Or.inl hb
    · exact Or.inr (hN N hN' hb)⟩
  by_cases hsol : Group.IsSolvable G
  · obtain ⟨p, hp, hcard⟩ := IsSimpleGroup.exists_prime_card_of_isSolvable hsol
    exact hpgrp p 1 hp (by rw [hcard, pow_one])
  refine ⟨?_, fun h => absurd h hsol⟩
  by_cases hemp : fixedSet (⊤ : Subgroup G) C = ∅
  · exact Or.inl hemp
  right
  have hne : (fixedSet (⊤ : Subgroup G) C).Nonempty := nonempty_iff_ne_empty.mpr hemp
  -- every proper fixed set is acyclic
  have hall : ∀ H : Subgroup G, H ≠ ⊤ → IsAcyclic (fixedSet H C) := by
    intro H hH
    have hcardH : Nat.card H < n := by
      rw [← hn, ← Subgroup.card_top (G := G)]
      exact Subgroup.card_lt_of_lt (lt_top_iff_ne_top.mpr hH)
    have h := (ih _ hcardH H rfl X C (hadm.restrict H) hdim hC).1
    rw [fixedSet_top_subgroup] at h
    exact h.resolve_left fun he =>
      hemp (subset_empty_iff.mp (he ▸ fixedSet_anti le_top C))
  -- proper subgroups generate `G`
  have hgen : ⨆ H : {H : Subgroup G // H ≠ ⊤}, (H : Subgroup G) = ⊤ := by
    rw [eq_top_iff]
    intro g _
    have hz : Subgroup.zpowers g ≠ ⊤ := by
      intro h
      apply hsol
      refine Group.isSolvable_of_comm fun a b => ?_
      obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp (h ▸ Subgroup.mem_top a)
      obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp (h ▸ Subgroup.mem_top b)
      exact zpow_mul_comm g i j
    exact (le_iSup (fun H : {H : Subgroup G // H ≠ ⊤} => (H : Subgroup G)) ⟨_, hz⟩)
      (Subgroup.mem_zpowers g)
  have : Nonempty {H : Subgroup G // H ≠ ⊤} := ⟨⟨⊥, bot_ne_top⟩⟩
  have hhigh := fun q => Smith.fixedSet_homDimZero hadm hdim hC
    (fun H : {H : Subgroup G // H ≠ ⊤} => (H : Subgroup G)) hgen (fun H => hall H.1 H.2) q
  refine ⟨hne, fun q => ?_⟩
  cases q with
  | zero => exact segevSimpleCore G X C inferInstance hsol hadm hdim hC hall hne hhigh
  | succ q => exact hhigh q

end CDCompact.Segev

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

/-- Segev's theorem for a subgroup: a nonempty fixed set is acyclic (from `segevAcyclicFixedSet`
applied to the restricted action). -/
theorem isAcyclic_fixedSet {G : Type} [Group G] [Finite G]
    [T2Space X] {C : Set X} [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C)
    (hdim : DimLE C 2) (hacyc : IsAcyclic C) (H : Subgroup G) (hne : (fixedSet H C).Nonempty) :
    IsAcyclic (fixedSet H C) := by
  have h := (Segev.segevAcyclicFixedSet H X C (hadm.restrict H) hdim hacyc).1
  rw [fixedSet_top_subgroup] at h
  exact h.resolve_left hne.ne_empty

end CDCompact
