/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Nerve

/-!
# [OS02, Prop. 1.3] with partial exactness

During the construction of [OS02, Prop. 1.8], when the class of `H` is about to be processed, the
complex is a `(G, F)`-complex whose fixed parts `C^L` are exact only for the processed `L`, all of
which lie strictly above `H` up to conjugacy. The nerve comparison only needs exactness of the
pieces of the covering that is used.

* `gNerveCover_famCov'`, `permProp13_exact_iff'`: as `permProp13_*`, assuming only `IsFCx F` and
  `FixExact L` for `L ∈ F_{≥𝓗}`.
* `fixOf_eq_gCov_above`: if no cell has isotropy exactly `H`, then `C^H` is covered by the
  `C^L`, `L ∈ F_{>H}`.
* `exactAt_fixOf_iff_nerve`: so `C^H` and `Δ(F_{>H})` are exact in the same degrees.
-/

open Set MulAction Finsupp CDCompact.Smith CDCompact.Nerve

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ}

/-- The covering, with exactness only on the indices used. -/
theorem gNerveCover_famCov' (hA : C.IsAug) {F : Set (Subgroup G)} (hF : C.IsFCx F)
    (𝓗 : Set (Subgroup G)) (hex : ∀ L ∈ famGe F 𝓗, C.FixExact (L : Set G)) :
    GNerveCover C.d (famCov C F 𝓗) where
  anti h m := fixOf_anti h m
  one _ := fixOf_one hA _
  closed _ _ _ hσ := C.d_mem_fixOf _ (single_mem_supported ℤ (1 : ℤ) hσ)
  max n s hs := by
    obtain ⟨_, ⟨K, rfl⟩, hsK⟩ := hs
    obtain ⟨_, H, hH, hHK⟩ := K.2
    have hle : K.1 ≤ stabilizer G s := mem_fixOf_iff_le.mp hsK
    exact ⟨⟨stabilizer G s, hF n s, H, hH, hHK.trans hle⟩, mem_fixOf_iff_le.mpr le_rfl,
      fun β hβ => mem_fixOf_iff_le.mp hβ⟩
  acyc K m := hex K.1 K.2 m

/-- **Exactness transfer with partial exactness.** -/
theorem permProp13_exact_iff' (hA : C.IsAug) {F : Set (Subgroup G)} (hF : C.IsFCx F)
    (𝓗 : Set (Subgroup G)) (hex : ∀ L ∈ famGe F 𝓗, C.FixExact (L : Set G))
    (hne : (famGe F 𝓗).Nonempty) (m : ℕ) :
    ExactAt (C := fun n => oS (famGe F 𝓗) n →₀ ℤ) (od (famGe F 𝓗)) (fun _ => ⊤) m ↔
      ExactAt C.d (fun n => supported ℤ ℤ (gCov (famCov C F 𝓗) n)) m := by
  haveI : Nonempty (famGe F 𝓗) := hne.to_subtype
  obtain ⟨u, hu⟩ := hA.point
  haveI : Unique (C.S 1) := ⟨⟨u⟩, hu⟩
  obtain ⟨ψ, hψ, hchain, hq⟩ := gnerve_qiso hA.empty0 C.dd (gNerveCover_famCov' hA hF 𝓗 hex)
  exact exactAt_iff_of_qisoAt (hq m) (fun x _ => hψ _ x) (fun v _ => hψ _ v)
    (fun x _ => hchain _ x) (fun v _ => hchain _ v)

/-- **`C^H` is covered by the `C^L`, `L > H`, when no cell has isotropy exactly `H`.** -/
lemma fixOf_eq_gCov_above (hA : C.IsAug) {F : Set (Subgroup G)} (hF : C.IsFCx F)
    {H : Subgroup G} (hH : ∀ n (s : C.S (n + 2)), stabilizer G s ≠ H)
    (hne : (famGe F {L | H < L}).Nonempty) (n : ℕ) :
    C.FixOf (H : Set G) n = gCov (famCov C F {L | H < L}) n := by
  obtain ⟨K₀, hK₀⟩ := hne
  match n with
  | 0 =>
    rw [fixOf_zero hA]; haveI := hA.empty0
    exact (eq_univ_of_forall fun s => isEmptyElim s).symm
  | 1 =>
    rw [fixOf_one hA]
    exact (eq_univ_of_subset (subset_iUnion (fun α => famCov C F {L | H < L} α 1) ⟨K₀, hK₀⟩)
      (fixOf_one hA _)).symm
  | k + 2 =>
    ext s
    rw [mem_gCov_famCov' hF, mem_fixOf_iff_le]
    constructor
    · intro h
      exact ⟨hF k s, stabilizer G s, lt_of_le_of_ne h (hH k s).symm, le_rfl⟩
    · rintro ⟨-, L, hL, hLs⟩
      exact (le_of_lt hL).trans hLs
where
  mem_gCov_famCov' {F : Set (Subgroup G)} (hF : C.IsFCx F) {𝓗 : Set (Subgroup G)} {k : ℕ}
      {s : C.S (k + 2)} : s ∈ gCov (famCov C F 𝓗) (k + 2) ↔ stabilizer G s ∈ famGe F 𝓗 := by
    constructor
    · rintro ⟨_, ⟨K, rfl⟩, hsK⟩
      obtain ⟨_, H', hH', hHK⟩ := K.2
      exact ⟨hF k s, H', hH', hHK.trans (mem_fixOf_iff_le.mp hsK)⟩
    · intro h
      exact mem_iUnion.mpr ⟨⟨_, h⟩, mem_fixOf_iff_le.mpr le_rfl⟩

/-- **`C^H` versus `Δ(F_{>H})`.** -/
theorem exactAt_fixOf_iff_nerve (hA : C.IsAug) {F : Set (Subgroup G)} (hF : C.IsFCx F)
    {H : Subgroup G} (hH : ∀ n (s : C.S (n + 2)), stabilizer G s ≠ H)
    (hex : ∀ L ∈ F, H < L → C.FixExact (L : Set G))
    (hne : (famGe F {L | H < L}).Nonempty) (m : ℕ) :
    ExactAt (C := fun n => oS (famGe F {L | H < L}) n →₀ ℤ) (od (famGe F {L | H < L}))
        (fun _ => ⊤) m ↔
      ExactAt C.d (fun n => supported ℤ ℤ (C.FixOf (H : Set G) n)) m := by
  rw [permProp13_exact_iff' hA hF _ (fun L hL => by
    obtain ⟨hLF, H', hH', hle⟩ := hL
    exact hex L hLF (lt_of_lt_of_le hH' hle)) hne]
  simp only [fixOf_eq_gCov_above hA hF hH hne]

end CDCompact.Smith.PermComplex
