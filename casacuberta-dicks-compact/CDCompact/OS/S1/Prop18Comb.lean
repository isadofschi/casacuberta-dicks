/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Lemma32Counts

/-!
# [OS02, Prop. 1.8] for `d ≤ 2`, combinatorial form

`osProp18Comb`, given [OS02, Prop. 1.7]. The construction:
1. **The `d ≤ 1` region.** `T = {H ∈ F | d K ≤ 1 for every K ∈ F₀ with H ≤ K}` is a processed set
   (`shape_dle1`, `shapeS_dle1`). The `d ≤ 1` induction `P18.exists_good_on` runs on it and gives a
   `G`-graph with exact fixed parts for every `H ∈ T` (`inv_dle1`).
2. **The rest, largest classes first** (`invF_step`). At an unprocessed `H` of maximal order:
   * if `H ∉ F₀`, nothing is attached: `K^H` is exact because `Δ(F_{>H})` is acyclic
     (`exactAt_fixOf_iff_nerve`);
   * if `H ∈ F₀`, then `d H = 2`, and one `d = 2` stage (`inv2_step_ofD`) applies. Its inputs come
     from `Δ((F₀)_{>H})` being homologically `1`-dimensional, through the nerve lemmas *for the
     family `F₀`*: all isotropy stays in `F₀`.
3. The dimension bounds are tracked by `AllStabD` with `R18 F F₀ d` (`R18`).
-/

open Subgroup (map_conj_inv_map_conj map_conj_one)
open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

/-- Cell conditions: isotropy in `F₀`; vertices maximal; `1 ≤ d` on edges and `2 ≤ d` on
`2`-cells. -/
def R18 (F F₀ : Set (Subgroup G)) (d : Subgroup G → ℕ) : ℕ → Subgroup G → Prop
  | 0, L => L ∈ F₀ ∧ IsMaxIn F L
  | 1, L => L ∈ F₀ ∧ 1 ≤ d L
  | 2, L => L ∈ F₀ ∧ 2 ≤ d L
  | _ + 3, _ => True

/-- The `d ≤ 1` region. -/
def Dle1 (F F₀ : Set (Subgroup G)) (d : Subgroup G → ℕ) : Set (Subgroup G) :=
  {H | H ∈ F ∧ ∀ K ∈ F₀, H ≤ K → d K ≤ 1}

section Hyps

variable {F F₀ : Set (Subgroup G)} {d : Subgroup G → ℕ} (hF : IsSeparatingFamily F)
  (hF₀conj : ∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀)
  (hdconj : ∀ H (g : G), d (H.map (MulAut.conj g).toMonoidHom) = d H)

include hF hF₀conj hdconj in
lemma dle1_conj {H : Subgroup G} (hH : H ∈ Dle1 F F₀ d) (g : G) :
    H.map (MulAut.conj g).toMonoidHom ∈ Dle1 F F₀ d := by
  refine ⟨hF.conj_mem H hH.1 g, fun K hK hle => ?_⟩
  have h1 : H ≤ K.map (MulAut.conj g⁻¹).toMonoidHom := by
    have := Subgroup.map_mono (f := (MulAut.conj g⁻¹).toMonoidHom) hle
    rwa [map_conj_inv_map_conj] at this
  have := hH.2 _ (hF₀conj K hK g⁻¹) h1
  rwa [hdconj] at this

include hF hF₀conj hdconj in
lemma shape_dle1 : P18.Shape F (Dle1 F F₀ d) where
  sub _ h := h.1
  conj K hK g := dle1_conj hF hF₀conj hdconj hK g
  up K hK L hL hle := ⟨hL, fun M hM hLM => hK.2 M hM (hle.trans hLM)⟩

include hF hF₀conj hdconj in
lemma shapeS_dle1 (hF₀ : F₀ ⊆ F) (hdmax : ∀ H, IsMaxIn F H → d H = 0) :
    ShapeS F (Dle1 F F₀ d) where
  sub _ h := h.1
  conj K hK g := dle1_conj hF hF₀conj hdconj hK g
  up K hK L hL hle := ⟨hL, fun M hM hLM => hK.2 M hM (hle.trans hLM)⟩
  max M hM := ⟨hM.1, fun K hK hle => by rw [hM.2 K (hF₀ hK) hle, hdmax M hM]; omega⟩

end Hyps

/-! ### The graph on the `d ≤ 1` region -/

/-- The graph of a good edge set on a processed set `S` satisfies `Inv2`. -/
theorem inv2_toComb_of {F F₀ S : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hmax : Fmax F ⊆ S) {Es : Set (Prop18.Ed G)} (hgood : P18.Good F F₀ S Es) :
    Inv2 F S (P18.toComb hF hgood) := by
  refine ⟨Subtype.finite, Subtype.finite, inferInstanceAs (Finite PEmpty), fun n s => ?_,
    fun L hL => P18.toComb_fixExact hF hgood (hgood.tree L hL), fun H hH => ?_⟩
  · rcases n with _ | _ | n
    · show (@MulAction.stabilizer G (P18.toComb hF hgood).V _ (P18.toComb hF hgood).actV s) ∈ S
      rw [P18.stabilizer_toComb_V hF hgood s]
      exact hmax s.2
    · show (@MulAction.stabilizer G (P18.toComb hF hgood).E _ (P18.toComb hF hgood).actE s) ∈ S
      rw [P18.stabilizer_toComb_E hF hgood s]
      exact hgood.stab s.1 s.2
    · rcases n with _ | n
      · exact (s : PEmpty).elim
      · exact (s : PEmpty).elim
  · obtain ⟨M, hM, hHM⟩ := P18.exists_isMaxIn (F := F) hH
    exact ⟨⟨M, hM⟩, fun h hh => Subtype.ext ((P18.smul_eq_iff_mem hF hM).mpr (hHM hh))⟩

/-- The cell conditions hold on the graph. -/
theorem allStabD_toComb {F F₀ S : Set (Subgroup G)} {d : Subgroup G → ℕ}
    (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F) (hF₀max : ∀ H, IsMaxIn F H → H ∈ F₀)
    (hd1 : ∀ H ∈ F₀, ¬ IsMaxIn F H → 1 ≤ d H)
    {Es : Set (Prop18.Ed G)} (hgood : P18.Good F F₀ S Es) :
    AllStabD (P18.toComb hF hgood) (R18 F F₀ d) := by
  intro n s
  rcases n with _ | _ | n
  · show R18 F F₀ d 0 (@MulAction.stabilizer G (P18.toComb hF hgood).V _
      (P18.toComb hF hgood).actV s)
    rw [P18.stabilizer_toComb_V hF hgood s]
    exact ⟨hF₀max _ s.2, s.2⟩
  · show R18 F F₀ d 1 (@MulAction.stabilizer G (P18.toComb hF hgood).E _
      (P18.toComb hF hgood).actE s)
    rw [P18.stabilizer_toComb_E hF hgood s]
    have h0 := hgood.stab₀ s.1 s.2
    exact ⟨h0, hd1 _ h0 (P18.not_isMaxIn_stabilizer hF hgood s.2)⟩
  · rcases n with _ | n
    · exact (s : PEmpty).elim
    · exact (s : PEmpty).elim

/-! ### One step outside the `d ≤ 1` region -/

section Step

variable {F F₀ : Set (Subgroup G)} {d : Subgroup G → ℕ}
  (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F)
  (hF₀conj : ∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀)
  (hF₀max : ∀ H, IsMaxIn F H → H ∈ F₀)
  (hac : ∀ H ∈ F, H ∉ F₀ →
    ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
  (hdconj : ∀ H (g : G), d (H.map (MulAut.conj g).toMonoidHom) = d H)
  (hd2 : ∀ H ∈ F₀, d H ≤ 2)
  (hN : ∀ H ∈ F₀, ¬ IsMaxIn F H → 1 ≤ d H ∧ NerveHomDimLE (famAbove F₀ H) (d H - 1))
  (hanti : ∀ H ∈ F₀, ∀ K ∈ F₀, H ≤ K → d K ≤ d H)

omit [Finite G] in
lemma isFCx_of_R18 {K : CombComplex G} (hD : AllStabD K (R18 F F₀ d)) : K.perm.IsFCx F₀ := by
  intro n s
  rcases n with _ | _ | _ | n
  · exact (hD 0 s).1
  · exact (hD 1 s).1
  · exact (hD 2 s).1
  · exact (s : PEmpty).elim

include hF hF₀ hF₀conj hF₀max hac hdconj hd2 hN hanti in
/-- **One step outside the `d ≤ 1` region.** -/
theorem invF_step {S : Set (Subgroup G)} (hS : ShapeS F S) (hTS : Dle1 F F₀ d ⊆ S)
    {K : CombComplex G} (hK : Inv2 F S K) (hD : AllStabD K (R18 F F₀ d)) {H : Subgroup G}
    (hHF : H ∈ F) (hHS : H ∉ S) (hmax : ∀ L ∈ F, L ∉ S → Nat.card L ≤ Nat.card H) :
    ∃ K' : CombComplex G, Inv2 F (S ∪ conjCl H) K' ∧ AllStabD K' (R18 F F₀ d) := by
  have hFC : K.perm.IsFCx F := isFCx_of_allStab hS.sub hK.stab
  have hex : ∀ L ∈ F, H < L → K.perm.FixExact (L : Set G) := fun L hLF hHL =>
    hK.exact L (mem_of_lt_of_maxCard hmax hLF hHL)
  have hHst : ∀ n (s : K.perm.S (n + 2)),
      @stabilizer G (K.perm.S (n + 2)) _ (K.perm.mulAction (n + 2)) s ≠ H := fun n s h =>
    hHS (h ▸ hK.stab n s)
  have hnmax : ¬ IsMaxIn F H := fun h => hHS (hS.max h)
  obtain ⟨M, hM, hHM⟩ := P18.exists_isMaxIn (F := F) hHF
  have hHM' : H < M := lt_of_le_of_ne hHM fun h => hnmax (h ▸ hM)
  have hA := CombComplex.perm_isAug K
  by_cases hH0 : H ∈ F₀
  · -- a `d = 2` stage, with the nerve lemmas for `F₀`
    have hdH : d H = 2 := by
      have : ¬ ∀ K ∈ F₀, H ≤ K → d K ≤ 1 := fun h => hHS (hTS ⟨hHF, h⟩)
      push_neg at this
      obtain ⟨K', hK'0, hle, hlt⟩ := this
      have := hanti H hH0 K' hK'0 hle
      have := hd2 H hH0
      omega
    have hN1 : NerveHomDimLE (famAbove F₀ H) 1 := by
      have := (hN H hH0 hnmax).2
      rwa [hdH] at this
    have hFC0 := isFCx_of_R18 hD
    have hex0 : ∀ L ∈ F₀, H < L → K.perm.FixExact (L : Set G) := fun L hL hlt =>
      hex L (hF₀ hL) hlt
    have hne0 : (famGe F₀ {L | H < L}).Nonempty := ⟨M, hF₀max M hM, M, hHM', le_rfl⟩
    exact inv2_step_ofD hF hS hK hHF hHS hmax
      (exactAt3_of_nerve hA hFC0 hHst hex0 hne0 hN1)
      (torsionFreeFix_of_nerve hA hFC0 hHst hex0 hne0 hN1) hD
      (fun g => ⟨hF₀conj H hH0 g, by rw [hdconj]; omega⟩)
      (fun g => ⟨hF₀conj H hH0 g, by rw [hdconj]; omega⟩)
  · -- nothing to attach: `K^H` is exact by the nerve lemma
    have hne : (famGe F {L | H < L}).Nonempty := ⟨M, hM.1, M, hHM', le_rfl⟩
    have hHex : K.perm.FixExact (H : Set G) := fun m => by
      have h := hac H hHF hH0 m
      rw [famAbove_eq_famGe] at h
      exact (exactAt_fixOf_iff_nerve hA hFC hHst hex hne m).mp
        ((exactAt_inP_iff_subtype _ m).mp h)
    refine ⟨K, ⟨hK.finV, hK.finE, hK.finF, allStab_mono (fun L hL => Or.inl hL) hK.stab,
      ?_, hK.fixv⟩, hD⟩
    rintro L (hL | ⟨g, rfl⟩)
    · exact hK.exact L hL
    · exact (PermComplex.fixExact_map_conj_iff _ g H).mpr hHex

include hF hF₀ hF₀conj hF₀max hac hdconj hd2 hN hanti in
/-- **The induction outside the `d ≤ 1` region.** -/
theorem exists_invF_top :
    ∀ (n : ℕ) (S : Set (Subgroup G)), ShapeS F S → Dle1 F F₀ d ⊆ S → (F \ S).ncard = n →
      (∃ K, Inv2 F S K ∧ AllStabD K (R18 F F₀ d)) →
        ∃ K, Inv2 F F K ∧ AllStabD K (R18 F F₀ d) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro S hS hTS hn ⟨K, hK, hD⟩
  by_cases hemp : (F \ S) = ∅
  · have : S = F := Subset.antisymm hS.sub (sdiff_eq_empty.mp hemp)
    exact ⟨K, this ▸ hK, hD⟩
  · haveI : Nonempty ↥(F \ S) := (nonempty_iff_ne_empty.mpr hemp).to_subtype
    obtain ⟨⟨H, hHF, hHS⟩, hHmax⟩ := Finite.exists_max (fun L : ↥(F \ S) => Nat.card L.1)
    have hmax : ∀ L ∈ F, L ∉ S → Nat.card L ≤ Nat.card H := fun L hLF hLS =>
      hHmax ⟨L, hLF, hLS⟩
    have hlt : (F \ (S ∪ conjCl H)).ncard < n := by
      rw [← hn]
      refine ncard_lt_ncard ?_ (toFinite _)
      refine ⟨diff_subset_diff_right subset_union_left, fun h => ?_⟩
      exact (h ⟨hHF, hHS⟩).2 (Or.inr ⟨1, (map_conj_one H).symm⟩)
    exact ih _ hlt _ (shapeS_step hF hS hHF hmax) (hTS.trans subset_union_left) rfl
      (invF_step hF hF₀ hF₀conj hF₀max hac hdconj hd2 hN hanti hS hTS hK hD hHF hHS hmax)

end Step

/-! ### [OS02, Prop. 1.8] for `d ≤ 2` -/

/-- **[OS02, Prop. 1.8] for `d ≤ 2`, combinatorial form.** Hypotheses:
* `F` is separating and `F₀ ⊆ F` is conjugation-invariant and contains the maximal members;
* `Δ(F_{>H})` is acyclic (including the augmentation) for `H ∈ F ∖ F₀`;
* `d : Subgroup G → ℕ` is conjugation-invariant, `≤ 2` on `F₀`, `0` on maximal members, and
  antitone on `F₀`;
* for non-maximal `H ∈ F₀`: `d H ≥ 1` and `Δ((F₀)_{>H})` is homologically `(d H - 1)`-dimensional.

Then there is a finite combinatorial `G`-2-complex whose chains are an H-universal
`(G, F₀)`-complex, with vertex stabilizers maximal in `F` and with `d (G_σ) ≥ dim σ` for every
cell `σ`.

**[OS02, Prop. 1.8] for `d ≤ 2`, combinatorial form** (given [OS02, Prop. 1.7]). -/
theorem osProp18Comb :
    ∀ (G : Type) [Group G] [Finite G] (F F₀ : Set (Subgroup G)) (d : Subgroup G → ℕ),
      IsSeparatingFamily F → F₀ ⊆ F →
      (∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀) →
      (∀ H, IsMaxIn F H → H ∈ F₀) →
      (∀ H ∈ F, H ∉ F₀ →
        ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m) →
      (∀ H (g : G), d (H.map (MulAut.conj g).toMonoidHom) = d H) →
      (∀ H ∈ F₀, d H ≤ 2) →
      (∀ H, IsMaxIn F H → d H = 0) →
      (∀ H ∈ F₀, ¬ IsMaxIn F H → 1 ≤ d H ∧ NerveHomDimLE (famAbove F₀ H) (d H - 1)) →
      (∀ H ∈ F₀, ∀ K ∈ F₀, H ≤ K → d K ≤ d H) →
      ∃ K : Comb.CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.IsAug ∧
        K.perm.HUniv F₀ ∧
        (∀ v : K.V, IsMaxIn F (stabilizer G v)) ∧
        (∀ e : K.E, 1 ≤ d (stabilizer G e)) ∧
        (∀ σ : K.F, 2 ≤ d (stabilizer G σ)) := by
  intro G _ _ F F₀ d hF hF₀ hF₀conj hF₀max hac hdconj hd2 hdmax hN hanti
  have hd1 : ∀ H ∈ F₀, ¬ IsMaxIn F H → 1 ≤ d H := fun H hH hm => (hN H hH hm).1
  obtain ⟨Es, hgood⟩ := P18.exists_good_on hF hF₀ hF₀max hF₀conj (T := Dle1 F F₀ d)
    (fun H hH h0 => hac H hH.1 h0)
    (fun H h0 hT hm => by
      have h := (hN H h0 hm)
      have hle : d H ≤ 1 := hT.2 H h0 le_rfl
      have : d H - 1 = 0 := by omega
      rw [this] at h
      exact h.2) _ _ rfl
    (shape_dle1 hF hF₀conj hdconj) subset_rfl
  have hS₀ := shapeS_dle1 hF hF₀conj hdconj hF₀ hdmax
  obtain ⟨K, hK, hD⟩ := exists_invF_top hF hF₀ hF₀conj hF₀max hac hdconj hd2 hN hanti _
    (Dle1 F F₀ d) hS₀ subset_rfl rfl
    ⟨P18.toComb hF hgood, inv2_toComb_of hF hS₀.max hgood,
      allStabD_toComb hF hF₀ hF₀max hd1 hgood⟩
  refine ⟨K, hK.finV, hK.finE, hK.finF, CombComplex.perm_isAug K,
    ⟨isFCx_of_R18 hD, fun H hH => hK.exact H (hF₀ hH)⟩, fun v => (hD 0 v).2,
    fun e => (hD 1 e).2, fun σ => (hD 2 σ).2⟩

end CDCompact.OSChain
