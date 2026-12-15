/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Realize
import CDCompact.OS.Chain.CombRealization

/-!
# [OS02, Prop. 1.8] with `d = 1` off the trivial subgroup; the construction of [OS02, Lemma 3.2]

`osProp18D1Two`: let `F` be separating and `F₀ ⊆ F` conjugation-invariant, containing the maximal
members. Suppose, for nontrivial `H ∈ F`:
* `Δ(F_{>H})` is acyclic when `H ∉ F₀`;
* `Δ((F₀)_{>H})` is homologically `0`-dimensional when `H ∈ F₀` is not maximal.

Then, given [OS02, Prop. 1.7], there is a finite combinatorial `G`-`2`-complex whose chain complex
is H-universal for `F`. No hypothesis is made on `Δ(F_{>1})`.

Construction ([OS02, proof of Lemma 3.2]):
1. The `d ≤ 1` induction of `Prop18D1` on the nontrivial members (`P18.exists_good_on`) gives a
   `G`-graph `T`: vertices are the maximal members, and `T^H` is a tree for every `H ≠ 1`.
2. One free stage (`inv2_step_of` at `H = 1`) makes it acyclic. Since `T` has no `2`-cells, `T`
   has no `2`-cycles and `H_1(T)` is free; this is where OS's "`X_s` is `1`-dimensional" enters.

`osLemma32_nerve`: consequently `Δ(F_{>1})` is homologically `1`-dimensional (`osCor110Perm_forward`).
`inU_of_osProp18D1Two`: the topological form, via `combRealization`.
-/

open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

/-! ### Complexes without `2`-cells -/

section NoCells

variable (K : CombComplex G) [IsEmpty K.F]

omit [Finite G] in
lemma eq_zero_of_noCells (v : K.perm.S 4 →₀ ℤ) : v = 0 := by
  haveI : IsEmpty (K.perm.S 4) := inferInstanceAs (IsEmpty K.F)
  exact Subsingleton.elim _ _

omit [Finite G] in
/-- Without `2`-cells there are no `2`-cycles. -/
lemma exactAt3_of_noCells (P : ∀ n, Set (K.perm.S n)) :
    ExactAt K.perm.d (fun n => supported ℤ ℤ (P n)) 3 := fun z _ _ =>
  ⟨0, zero_mem _, by rw [map_zero, eq_zero_of_noCells K z]⟩

omit [Finite G] in
/-- Without `2`-cells, `H_1` of every fixed part is torsion-free (it is a group of cycles). -/
lemma torsionFreeFix_of_noCells (H : Subgroup G) : TorsionFreeFix K.perm H := by
  intro n hn x _ ⟨v, _, hvx⟩
  rw [eq_zero_of_noCells K v, map_zero] at hvx
  have hx : x = 0 := (smul_eq_zero.mp hvx.symm).resolve_left hn
  exact ⟨0, zero_mem _, by rw [map_zero, hx]⟩

end NoCells

/-! ### The nontrivial members -/

/-- The nontrivial members of `F`. -/
def Fne (F : Set (Subgroup G)) : Set (Subgroup G) := {H | H ∈ F ∧ H ≠ ⊥}

omit [Finite G] in
lemma shape_fne {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) : P18.Shape F (Fne F) where
  sub _ h := h.1
  conj K hK g := ⟨P18.smul_mem_fam hF hK.1 g, Subgroup.conjugateBy_ne_bot (g := g) hK.2⟩
  up K hK L hL hle := ⟨hL, ne_bot_of_le_ne_bot hK.2 hle⟩

lemma shapeS_fne {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hbm : ¬ IsMaxIn F ⊥) :
    ShapeS F (Fne F) where
  sub _ h := h.1
  conj K hK g := ⟨hF.conj_mem K hK.1 g, Subgroup.conjugateBy_ne_bot (g := g) hK.2⟩
  up K hK L hL hle := ⟨hL, ne_bot_of_le_ne_bot hK.2 hle⟩
  max M hM := ⟨hM.1, fun h => hbm (h ▸ hM)⟩

omit [Finite G] in
lemma fne_union_bot {F : Set (Subgroup G)} (hbot : ⊥ ∈ F) : Fne F ∪ conjCl ⊥ = F := by
  ext L
  constructor
  · rintro (h | ⟨g, rfl⟩)
    · exact h.1
    · rwa [Subgroup.map_bot]
  · intro hL
    by_cases h : L = ⊥
    · exact Or.inr ⟨1, by rw [h, Subgroup.map_bot]⟩
    · exact Or.inl ⟨hL, h⟩

/-- The graph of `Prop18D1` on the nontrivial members satisfies the invariant there. -/
theorem inv2_toComb {F F₀ : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hbm : ¬ IsMaxIn F ⊥)
    {Es : Set (Prop18.Ed G)} (hgood : P18.Good F F₀ (Fne F) Es) :
    Inv2 F (Fne F) (P18.toComb hF hgood) := by
  refine ⟨Subtype.finite, Subtype.finite, inferInstanceAs (Finite PEmpty), fun n s => ?_,
    fun L hL => P18.toComb_fixExact hF hgood (hgood.tree L hL), fun H hH => ?_⟩
  · rcases n with _ | _ | n
    · show (@MulAction.stabilizer G (P18.toComb hF hgood).V _ (P18.toComb hF hgood).actV s) ∈ Fne F
      rw [P18.stabilizer_toComb_V hF hgood s]
      exact ⟨s.2.1, fun h => hbm (h ▸ s.2)⟩
    · show (@MulAction.stabilizer G (P18.toComb hF hgood).E _ (P18.toComb hF hgood).actE s) ∈ Fne F
      rw [P18.stabilizer_toComb_E hF hgood s]
      exact hgood.stab s.1 s.2
    · rcases n with _ | n
      · exact (s : PEmpty).elim
      · exact (s : PEmpty).elim
  · obtain ⟨M, hM, hHM⟩ := P18.exists_isMaxIn (F := F) hH
    exact ⟨⟨M, hM⟩, fun h hh => Subtype.ext ((P18.smul_eq_iff_mem hF hM).mpr (hHM hh))⟩

/-! ### The construction -/

/-- **[OS02, Prop. 1.8] with `d = 1` on nontrivial members and `d = 2` at `1`** (chain level, given
[OS02, Prop. 1.7]). -/
theorem osProp18D1Two {F F₀ : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hF₀ : F₀ ⊆ F) (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀)
    (hF₀conj : ∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀)
    (hac : ∀ H ∈ F, H ≠ ⊥ → H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
    (hdim : ∀ H ∈ F₀, H ≠ ⊥ → ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0) :
    ∃ K : CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv F := by
  have hbot : (⊥ : Subgroup G) ∈ F := by
    obtain ⟨H, hH⟩ := hF.nonempty
    exact hF.le_mem H hH ⊥ bot_le
  by_cases hbm : IsMaxIn F ⊥
  · exact osCor110Comb_backward hF fun H hH hn =>
      (hn (hbm.2 H hH bot_le ▸ hbm)).elim
  obtain ⟨Es, hgood⟩ := P18.exists_good_on hF hF₀ hF₀max hF₀conj (T := Fne F)
    (fun H hH h0 => hac H hH.1 hH.2 h0) (fun H h0 hT hm => hdim H h0 hT.2 hm) _ _ rfl
    (shape_fne hF) subset_rfl
  have : IsEmpty (P18.toComb hF hgood).F := inferInstanceAs (IsEmpty PEmpty)
  obtain ⟨K', hK'⟩ := inv2_step_of hF (shapeS_fne hF hbm) (inv2_toComb hF hbm hgood)
    hbot (fun h => h.2 rfl)
    (fun L hL hLn => by
      have : L = ⊥ := by by_contra h; exact hLn ⟨hL, h⟩
      rw [this])
    (exactAt3_of_noCells _ _) (torsionFreeFix_of_noCells _ _)
  rw [fne_union_bot hbot] at hK'
  exact ⟨K', hK'.finV, hK'.finE, hK'.finF, isFCx_of_allStab subset_rfl hK'.stab, hK'.exact⟩

/-- Under the hypotheses of `osProp18D1Two`, `Δ(F_{>1})` is homologically `1`-dimensional. -/
theorem osLemma32_nerve {F F₀ : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F) (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀)
    (hF₀conj : ∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀)
    (hac : ∀ H ∈ F, H ≠ ⊥ → H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
    (hdim : ∀ H ∈ F₀, H ≠ ⊥ → ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0) :
    ∀ H ∈ F, NerveHomDimLE (famAbove F H) 1 := by
  obtain ⟨K, hV, hE, hFc, hU⟩ := osProp18D1Two hF hF₀ hF₀max hF₀conj hac hdim
  have hbot : (⊥ : Subgroup G) ∈ F := by
    obtain ⟨H, hH⟩ := hF.nonempty
    exact hF.le_mem H hH ⊥ bot_le
  exact (osCor110Perm_forward hbot ⟨K.perm, CombComplex.perm_isAug K, CombComplex.perm_isFin K,
    graphLike_perm K, CombComplex.perm_bounded K, hU⟩).1

/-- **The topological form** (given the realization of combinatorial complexes). -/
theorem inU_of_osProp18D1Two
    {F F₀ : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F)
    (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀)
    (hF₀conj : ∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀)
    (hac : ∀ H ∈ F, H ≠ ⊥ → H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
    (hdim : ∀ H ∈ F₀, H ≠ ⊥ → ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0) : InU G F :=
  inU_of_nerve hF (osLemma32_nerve hF hF₀ hF₀max hF₀conj hac hdim)

end CDCompact.OSChain
