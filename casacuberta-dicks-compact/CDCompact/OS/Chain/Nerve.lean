/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Defs
import CDCompact.OS.S1.Lemma14

/-!
# [OS02, Prop. 1.3] and [OS02, Lemma 1.4] for chain-level complexes

The CW proofs (`osProp13_qiso`, `isHUniversal_of_famAbove`) only use the cellular chains, so they
transfer verbatim to `PermComplex`es. For an augmented H-universal `(G, F)`-complex `C` and a set
`𝓗` of subgroups, the fixed subcomplexes `C^K`, `K ∈ F_{≥𝓗}`, form a covering satisfying the
hypotheses of the nerve lemma (`Nerve.GNerveCover`):
* `K ≤ K'` gives `C^{K'} ⊆ C^K`;
* the largest index of a cell is its isotropy group, which lies in `F_{≥𝓗}`;
* each `C^K` is exact.

* `permProp13_qiso`: `Δ(F_{≥𝓗}) → C^𝓗` is a homology isomorphism in every degree.
* `permProp13_exact_iff`: exactness transfer.
* `permLemma14`: H-universal for `F₀` implies H-universal for `F` when `Δ(F_{>H})` is acyclic for
  `H ∈ F ∖ F₀`.
-/

open Set MulAction Finsupp CDCompact.Smith CDCompact.Nerve

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ}

/-- The covering of `C^𝓗` by the fixed subcomplexes `C^K`, `K ∈ F_{≥𝓗}`. -/
def famCov (C : PermComplex.{0} G ℤ) (F 𝓗 : Set (Subgroup G)) (K : famGe F 𝓗) :
    ∀ m, Set (C.S m) :=
  fun m => C.FixOf (K.1 : Set G) m

/-- **The covering satisfies the hypotheses of the nerve lemma.** -/
theorem gNerveCover_famCov (hA : C.IsAug) {F : Set (Subgroup G)} (hU : C.HUniv F)
    (𝓗 : Set (Subgroup G)) : GNerveCover C.d (famCov C F 𝓗) where
  anti h m := fixOf_anti h m
  one _ := fixOf_one hA _
  closed _ _ _ hσ := C.d_mem_fixOf _ (single_mem_supported ℤ (1 : ℤ) hσ)
  max n s hs := by
    obtain ⟨_, ⟨K, rfl⟩, hsK⟩ := hs
    obtain ⟨_, H, hH, hHK⟩ := K.2
    have hle : K.1 ≤ stabilizer G s := mem_fixOf_iff_le.mp hsK
    exact ⟨⟨stabilizer G s, hU.1 n s, H, hH, hHK.trans hle⟩, mem_fixOf_iff_le.mpr le_rfl,
      fun β hβ => mem_fixOf_iff_le.mp hβ⟩
  acyc K m := hU.2 K.1 K.2.1 m

/-- The cells of `C^𝓗` are those with isotropy in `F_{≥𝓗}`. -/
lemma mem_gCov_famCov {F : Set (Subgroup G)} (hU : C.HUniv F) (𝓗 : Set (Subgroup G)) (n : ℕ)
    (s : C.S (n + 2)) : s ∈ gCov (famCov C F 𝓗) (n + 2) ↔ stabilizer G s ∈ famGe F 𝓗 := by
  constructor
  · rintro ⟨_, ⟨K, rfl⟩, hsK⟩
    obtain ⟨_, H, hH, hHK⟩ := K.2
    exact ⟨hU.1 n s, H, hH, hHK.trans (mem_fixOf_iff_le.mp hsK)⟩
  · intro h
    exact mem_iUnion.mpr ⟨⟨_, h⟩, mem_fixOf_iff_le.mpr le_rfl⟩

/-- **[OS02, Prop. 1.3], homology form, chain level.** -/
theorem permProp13_qiso (hA : C.IsAug) {F : Set (Subgroup G)} (hU : C.HUniv F)
    (𝓗 : Set (Subgroup G)) (hne : (famGe F 𝓗).Nonempty) :
    ∃ ψ : ∀ n, (oS (famGe F 𝓗) n →₀ ℤ) →ₗ[ℤ] (C.S n →₀ ℤ),
      (∀ n x, ψ n x ∈ supported ℤ ℤ (gCov (famCov C F 𝓗) n)) ∧
      (∀ n x, C.d n (ψ (n + 1) x) = ψ n (od (famGe F 𝓗) n x)) ∧
      ∀ m, QIsoAt (od (famGe F 𝓗)) C.d (fun _ => ⊤)
        (fun n => supported ℤ ℤ (gCov (famCov C F 𝓗) n)) ψ m := by
  haveI : Nonempty (famGe F 𝓗) := hne.to_subtype
  obtain ⟨u, hu⟩ := hA.point
  haveI : Unique (C.S 1) := ⟨⟨u⟩, hu⟩
  exact gnerve_qiso hA.empty0 C.dd (gNerveCover_famCov hA hU 𝓗)

/-- **Exactness transfer**: `C^𝓗` and `Δ(F_{≥𝓗})` are exact in the same degrees. -/
theorem permProp13_exact_iff (hA : C.IsAug) {F : Set (Subgroup G)} (hU : C.HUniv F)
    (𝓗 : Set (Subgroup G)) (hne : (famGe F 𝓗).Nonempty) (m : ℕ) :
    ExactAt (C := fun n => oS (famGe F 𝓗) n →₀ ℤ) (od (famGe F 𝓗)) (fun _ => ⊤) m ↔
      ExactAt C.d (fun n => supported ℤ ℤ (gCov (famCov C F 𝓗) n)) m := by
  obtain ⟨ψ, hψ, hchain, hq⟩ := permProp13_qiso hA hU 𝓗 hne
  exact exactAt_iff_of_qisoAt (hq m) (fun x _ => hψ _ x) (fun v _ => hψ _ v)
    (fun x _ => hchain _ x) (fun v _ => hchain _ v)

/-- When `F_{≥{K}}` is nonempty and `K` lies below everything relevant, the covering of
`C^{{K}}` is the fixed subcomplex `C^K`. -/
lemma gCov_famCov_single (hA : C.IsAug) {F : Set (Subgroup G)} (hU : C.HUniv F) (K : Subgroup G)
    (hne : (famGe F {K}).Nonempty) (n : ℕ) :
    gCov (famCov C F {K}) n = C.FixOf (K : Set G) n := by
  obtain ⟨K₀, hK₀⟩ := hne
  match n with
  | 0 => rw [fixOf_zero hA]; haveI := hA.empty0; exact eq_univ_of_forall fun s => isEmptyElim s
  | 1 =>
    rw [fixOf_one hA]
    exact eq_univ_of_subset (subset_iUnion (fun α => famCov C F {K} α 1) ⟨K₀, hK₀⟩)
      (fixOf_one hA _)
  | k + 2 =>
    ext s
    rw [mem_gCov_famCov hU, mem_fixOf_iff_le]
    constructor
    · rintro ⟨-, L, rfl, hL⟩
      exact hL
    · intro h
      exact ⟨hU.1 k s, K, rfl, h⟩

variable [Finite G]

/-- **[OS02, Lemma 1.4](i), chain level.** -/
theorem permLemma14 (hA : C.IsAug) {F₀ F : Set (Subgroup G)} (hsub : F₀ ⊆ F)
    (hup : ∀ H ∈ F, H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
    (hU : C.HUniv F₀) : C.HUniv F := by
  refine ⟨fun n s => hsub (hU.1 n s), fun K hK => ?_⟩
  by_cases hK0 : K ∈ F₀
  · exact hU.2 K hK0
  have hcone : ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famGe F {K}) n)) m :=
    fun m => exactAt_cone (P := famGe F {K}) (a := K) ⟨hK, K, rfl, le_rfl⟩
      (fun _ h => by obtain ⟨-, L, rfl, hL⟩ := h; exact hL) m
  have h0 : ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famGe F₀ {K}) n)) m :=
    fun m => (exactAt_iff_of_qisoAt (qisoAt_famGe hsub hup {K} m)
      (fun x hx => supported_mono (inP_mono (famGe_mono hsub _) _) hx)
      (fun v hv => supported_mono (inP_mono (famGe_mono hsub _) _) hv)
      (fun _ _ => rfl) (fun _ _ => rfl)).mpr (hcone m)
  have hne : (famGe F₀ {K}).Nonempty := nonempty_of_exactAt_zero (h0 0)
  have hsubtype : ∀ m, ExactAt (C := fun n => oS (famGe F₀ {K}) n →₀ ℤ)
      (od (famGe F₀ {K})) (fun _ => ⊤) m := fun m => by
    refine exactAt_of_embed (OrderEmbedding.subtype (· ∈ famGe F₀ {K})) m ?_
    have hr : range (OrderEmbedding.subtype (· ∈ famGe F₀ {K})) = famGe F₀ {K} :=
      Subtype.range_coe
    rw [hr]
    exact h0 m
  intro m
  have := (permProp13_exact_iff hA hU {K} hne m).mp (hsubtype m)
  simpa only [gCov_famCov_single hA hU K hne] using this

end CDCompact.Smith.PermComplex
