/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Extension
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic
import CDCompact.OS.S1.Defs

/-!
# [OS02, Prop. A.6]: equivariant extension and uniqueness

* `osPropA6Ext`, `osPropA6Uniq`: the statements for an admissible `G`-CW complex relative to an
  invariant subcomplex. They follow from the equivariant extension lemma
  (`exists_gMap_extension_of_charEquivariant`) and its uniqueness counterpart
  (`gHomotopicRel_of_charEquivariant`), after passing to the reoriented CW structure
  (`Smith.reoriented`, same cells), which has equivariant characteristic maps.
* `universalGHomotopyEquiv`: two universal `(G, F)`-complexes are `G`-homotopy equivalent.
-/

open Set Metric Topology Topology.RelCWComplex unitInterval TauCeti

namespace CDCompact.Equivariant

/-! ### [OS02, Prop. A.6] -/

/-- **[OS02, Prop. A.6], existence** (relative, any dimension). Let `(C, A)` be a relative
`G`-CW complex and `Y` a `G`-space such that for every `n`-cell `j` of `C` not in `A`, every map
`S^{n-1} → Y^{G_j}` is nullhomotopic. Then every `G`-map `A → Y` extends to a `G`-map `C → Y`.

**[OS02, Prop. A.6], existence.** -/
theorem osPropA6Ext :
    ∀ (G : Type) [Group G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
      [MulAction G C] (hadm : IsAdmissibleAction G C) (A : CWComplex.Subcomplex C)
      (hA : IsInvariantSubcomplex G A) (Y : Type) [TopologicalSpace Y] [MulAction G Y]
      [ContinuousConstSMul G Y],
      (∀ (n : ℕ) (j : cell C n), j ∉ A.I n →
        ∀ φ : C(Metric.sphere (0 : Fin n → ℝ) 1, fixedPts G (Y := Y) (cellStab hadm j)),
          φ.Nullhomotopic) →
      ∀ f : C((A : Set X), Y), @IsGMap G _ _ _ _ _ (subAction A hA) _ f →
        ∃ F : C(C, Y), IsGMap G F ∧ ∀ z : (A : Set X), F (subToC A z) = f z := by
  intro G _ X _ _ C _ _ hadm A hA Y _ _ _ hsph f hf
  exact exists_gMap_extension_of_charEquivariant (hCW := Smith.reoriented hadm)
    (hadm := Smith.isAdmissible_reoriented hadm) (Smith.charEquivariant_reoriented hadm)
    (subcomplexReoriented hadm A) hA
    (fun n j hj => nullhomotopic_of_mem_iff (mem_cellStab_reoriented_iff hadm j) (hsph n j hj))
    f hf

/-- **[OS02, Prop. A.6], uniqueness**. If for every `n`-cell `j` of `C` not in `A` every map
`S^n → Y^{G_j}` is nullhomotopic, then two `G`-maps `C → Y` agreeing on `A` are `G`-homotopic
relative to `A`.

**[OS02, Prop. A.6], uniqueness.** -/
theorem osPropA6Uniq :
    ∀ (G : Type) [Group G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
      [MulAction G C] (hadm : IsAdmissibleAction G C) (A : CWComplex.Subcomplex C)
      (_hA : IsInvariantSubcomplex G A) (Y : Type) [TopologicalSpace Y] [MulAction G Y]
      [ContinuousConstSMul G Y],
      (∀ (n : ℕ) (j : cell C n), j ∉ A.I n →
        ∀ φ : C(Metric.sphere (0 : Fin (n + 1) → ℝ) 1, fixedPts G (Y := Y) (cellStab hadm j)),
          φ.Nullhomotopic) →
      ∀ F₀ F₁ : C(C, Y), IsGMap G F₀ → IsGMap G F₁ →
        (∀ x : C, (x : X) ∈ (A : Set X) → F₀ x = F₁ x) →
        GHomotopicRel G F₀ F₁ {x : C | (x : X) ∈ (A : Set X)} := by
  intro G _ X _ _ C _ _ hadm A hA Y _ _ _ hsph F₀ F₁ h₀ h₁ h
  exact gHomotopicRel_of_charEquivariant (hCW := Smith.reoriented hadm)
    (hadm := Smith.isAdmissible_reoriented hadm) (Smith.charEquivariant_reoriented hadm)
    (subcomplexReoriented hadm A) hA
    (fun n j hj => nullhomotopic_of_mem_iff (mem_cellStab_reoriented_iff hadm j) (hsph n j hj))
    F₀ F₁ h₀ h₁ h

/-! ### Universal complexes -/

section Universal

variable {G : Type} [Group G] {F : Set (Subgroup G)}
  {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C] [MulAction G C]
  {X' : Type} [TopologicalSpace X'] [T2Space X'] {C' : Set X'} [CWComplex C'] [MulAction G C']

omit [T2Space X'] [CWComplex C'] in
/-- In a universal `(G, F)`-complex, every map into the fixed points of `H ∈ F` is
nullhomotopic. -/
lemma nullhomotopic_fixedPts_of_universal (hU : IsUniversal G C' F) {H : Subgroup G}
    (hH : H ∈ F) {Z : Type*} [TopologicalSpace Z] (φ : C(Z, fixedPts G (Y := C') H)) :
    φ.Nullhomotopic := by
  let _ : ContractibleSpace ↥(Subtype.val '' (fixedPts G (Y := C') H)) := hU.2 H hH
  have : ContractibleSpace (fixedPts G (Y := C') H) :=
    (IsEmbedding.subtypeVal.homeomorphImage (fixedPts G (Y := C') H)).contractibleSpace
  exact (id_nullhomotopic _).comp_left φ

lemma cellStab_mem_of_isFComplex (hadm : IsAdmissibleAction G C) (hF : IsFComplex G C F)
    {n : ℕ} (j : cell C n) : cellStab hadm j ∈ F := by
  obtain ⟨x, hx⟩ := exists_mem_openCell n j
  rw [← stabilizer_eq_cellStab hadm hx]
  exact hF x

omit [T2Space X'] in
/-- A `G`-map from a `(G, F)`-complex into a universal `(G, F)`-complex. -/
lemma exists_gMap_of_universal (hadm : IsAdmissibleAction G C) (hF : IsFComplex G C F)
    (hadm' : IsAdmissibleAction G C') (hU' : IsUniversal G C' F) :
    ∃ f : C(C, C'), IsGMap G f := by
  have : ContinuousConstSMul G C' := ⟨hadm'.continuous_smul⟩
  have : IsEmpty (skeletonLT C 0 : Set X) :=
    ⟨fun z => False.elim ((CWComplex.skeletonLT_zero_eq_empty (C := C)).subset z.2)⟩
  obtain ⟨f, hf, -⟩ := osPropA6Ext G X C hadm (skeletonLT C 0) (skeletonLT_invariant hadm 0) C'
    (fun n j _ φ => nullhomotopic_fixedPts_of_universal hU'
      (cellStab_mem_of_isFComplex hadm hF j) φ)
    ⟨fun z => isEmptyElim z, continuous_of_const fun z => isEmptyElim z⟩
    (fun _ z => isEmptyElim z)
  exact ⟨f, hf⟩

omit [T2Space X'] in
/-- Any two `G`-maps from a `(G, F)`-complex into a universal `(G, F)`-complex are
`G`-homotopic. -/
lemma gHomotopic_of_universal (hadm : IsAdmissibleAction G C) (hF : IsFComplex G C F)
    (hadm' : IsAdmissibleAction G C') (hU' : IsUniversal G C' F) (F₀ F₁ : C(C, C'))
    (h₀ : IsGMap G F₀) (h₁ : IsGMap G F₁) : GHomotopic G F₀ F₁ := by
  have : ContinuousConstSMul G C' := ⟨hadm'.continuous_smul⟩
  obtain ⟨H, -⟩ := osPropA6Uniq G X C hadm (skeletonLT C 0) (skeletonLT_invariant hadm 0) C'
    (fun n j _ φ => nullhomotopic_fixedPts_of_universal hU'
      (cellStab_mem_of_isFComplex hadm hF j) φ)
    F₀ F₁ h₀ h₁ (fun x hx =>
      False.elim ((CWComplex.skeletonLT_zero_eq_empty (C := C)).subset hx))
  exact ⟨H⟩

end Universal

/-- **[OS02, Prop. A.6], last sentence**: any two universal `(G, F)`-complexes are `G`-homotopy
equivalent.

**[OS02, Prop. A.6], last sentence**: two universal `(G, F)`-complexes are `G`-homotopy
equivalent. -/
theorem universalGHomotopyEquiv :
    ∀ (G : Type) [Group G] (F : Set (Subgroup G))
      (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C]
      (X' : Type) [TopologicalSpace X'] [T2Space X'] (C' : Set X') [CWComplex C'] [MulAction G C'],
      IsAdmissibleAction G C → IsAdmissibleAction G C' →
      IsUniversal G C F → IsUniversal G C' F → GHomotopyEquivalent G C C' := by
  intro G _ F X _ _ C _ _ X' _ _ C' _ _ hadm hadm' hU hU'
  obtain ⟨f, hf⟩ := exists_gMap_of_universal hadm hU.1 hadm' hU'
  obtain ⟨g, hg⟩ := exists_gMap_of_universal hadm' hU'.1 hadm hU
  exact ⟨{ toFun := f, invFun := g, isGMap_toFun := hf, isGMap_invFun := hg
           left_inv := gHomotopic_of_universal hadm hU.1 hadm hU _ _ (hg.comp hf) (IsGMap.id G)
           right_inv := gHomotopic_of_universal hadm' hU'.1 hadm' hU' _ _ (hf.comp hg)
             (IsGMap.id G) }⟩

end CDCompact.Equivariant
