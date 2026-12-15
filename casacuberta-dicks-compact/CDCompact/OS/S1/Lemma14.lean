/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S1.Cor110
import CDCompact.OS.S0.NerveRemove
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Embed
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Connected

/-!
# [OS02, Lemma 1.4], chain level

`osLemma14Chain`: let `F₀ ⊆ F` with `Δ(F_{>H})` acyclic (order chains) for every
`H ∈ F ∖ F₀`. Then
* (ii) `Δ((F₀)_{≥𝓗}) ⊆ Δ(F_{≥𝓗})` is a homology isomorphism for every `𝓗`. The upper link of
  `a ∈ F_{≥𝓗} ∖ (F₀)_{≥𝓗}` in `F_{≥𝓗}` is `F_{>a}`, so [OS02, Lemma 0.4] applies
  (`Nerve.qisoAt_of_upper`).
* (i) every H-universal `(G, F₀)`-complex is H-universal for `F`. For `K ∈ F ∖ F₀`, `F_{≥K}` is
  a cone, so by (ii) `Δ((F₀)_{≥K})` is exact, and by Prop. 1.3 so are the cells of `X^K`. These
  are the cells of the fixed subcomplex, because all isotropy lies in `F₀`.

This is the homology form of [OS02, Lemma 1.4]. The universal (homotopy) clause is not covered.
-/

open Set Topology Topology.RelCWComplex Finsupp CDCompact.Smith CDCompact.Nerve

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

variable {G : Type} [Group G] [Finite G]

omit [Finite G] in
lemma famGe_mono {F₀ F : Set (Subgroup G)} (h : F₀ ⊆ F) (𝓗 : Set (Subgroup G)) :
    famGe F₀ 𝓗 ⊆ famGe F 𝓗 := fun _ hK => ⟨h hK.1, hK.2⟩

/-- **(ii)**: the inclusion of order complexes is a homology isomorphism. -/
theorem qisoAt_famGe {F₀ F : Set (Subgroup G)} (hsub : F₀ ⊆ F)
    (hup : ∀ H ∈ F, H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
    (𝓗 : Set (Subgroup G)) (m : ℕ) :
    QIsoAt (od (Subgroup G)) (od (Subgroup G))
      (fun n => supported ℤ ℤ (inP (famGe F₀ 𝓗) n)) (fun n => supported ℤ ℤ (inP (famGe F 𝓗) n))
      (fun _ => LinearMap.id) m := by
  refine qisoAt_of_upper _ _ _ (famGe_mono hsub 𝓗) (Set.toFinite _) rfl (fun a ha m => ?_) m
  obtain ⟨⟨haF, L, hL, hLa⟩, ha0⟩ := ha
  have haF0 : a ∉ F₀ := fun h => ha0 ⟨h, L, hL, hLa⟩
  have heq : {x | x ∈ famGe F 𝓗 ∧ a < x} = famAbove F a := by
    ext x
    constructor
    · rintro ⟨⟨hxF, -⟩, hax⟩
      exact ⟨hxF, hax⟩
    · rintro ⟨hxF, hax⟩
      exact ⟨⟨hxF, L, hL, hLa.trans hax.le⟩, hax⟩
  rw [heq]
  exact hup a haF haF0 m

/-- **(i)**: H-universal for `F₀` implies H-universal for `F`. -/
theorem isHUniversal_of_famAbove {F₀ F : Set (Subgroup G)} (hsub : F₀ ⊆ F)
    (hup : ∀ H ∈ F, H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
    {C : Set X} [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C)
    (hU : IsHUniversal G C F₀) : IsHUniversal G C F := by
  refine ⟨fun x => hsub (hU.1 x), fun K hK => ?_⟩
  by_cases hK0 : K ∈ F₀
  · exact hU.2 K hK0
  -- `Δ(F_{≥K})` is a cone, hence so is `Δ((F₀)_{≥K})` up to homology
  have hcone : ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famGe F {K}) n)) m :=
    fun m => exactAt_cone (P := famGe F {K}) (a := K) ⟨hK, K, rfl, le_rfl⟩
      (fun _ h => by obtain ⟨-, L, rfl, hL⟩ := h; exact hL) m
  have h0 : ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famGe F₀ {K}) n)) m :=
    fun m => (exactAt_iff_of_qisoAt (qisoAt_famGe hsub hup {K} m)
      (fun x hx => supported_mono (inP_mono (famGe_mono hsub _) _) hx)
      (fun v hv => supported_mono (inP_mono (famGe_mono hsub _) _) hv)
      (fun _ _ => rfl) (fun _ _ => rfl)).mpr (hcone m)
  have hne : (famGe F₀ {K}).Nonempty := nonempty_of_exactAt_zero (h0 0)
  -- the order complex of `(F₀)_{≥K}` as a poset in its own right
  have hsubtype : ∀ m, ExactAt (C := fun n => oS (famGe F₀ {K}) n →₀ ℤ)
      (od (famGe F₀ {K})) (fun _ => ⊤) m := fun m => by
    refine exactAt_of_embed (OrderEmbedding.subtype (· ∈ famGe F₀ {K})) m ?_
    have hr : range (OrderEmbedding.subtype (· ∈ famGe F₀ {K})) = famGe F₀ {K} :=
      Subtype.range_coe
    rw [hr]
    exact h0 m
  -- the cells of `X^K`
  have hcells : ∀ m, ExactAt (cd C ℤ)
      (fun n => supported ℤ ℤ (covCells (famCover hadm F₀ {K}) n)) m :=
    fun m => (osProp13_exact_iff hadm hU {K} hne m).mp (hsubtype m)
  have heq : ∀ n, covCells (famCover hadm F₀ {K}) n = subCells (fixedSubcomplex hadm K) n := by
    intro n
    obtain ⟨K₀, hK₀⟩ := hne
    match n with
    | 0 => ext s; exact PEmpty.elim (s : PEmpty)
    | 1 =>
      rw [subCells_one]
      exact eq_univ_of_subset (subset_iUnion _ ⟨K₀, hK₀⟩) (subCells_one _)
    | k + 2 =>
      ext s
      rw [mem_covCells_famCover hadm hU, subCells_fixedSubcomplex,
        Segev.mem_fixedCells_iff_le hadm]
      constructor
      · rintro ⟨-, L, rfl, hL⟩
        exact hL
      · intro h
        exact ⟨cellStab_mem hadm hU.1 s, K, rfl, h⟩
  have hfix : ∀ m, ExactAt (C := fun n => cS (fixedSubcomplex hadm K : Set X) n →₀ ℤ)
      (cd (fixedSubcomplex hadm K : Set X) ℤ) (fun _ => ⊤) m := fun m => by
    rw [exactAt_subcomplex_iff]
    have := hcells m
    simp only [heq] at this
    exact this
  have := (exact_cd_iff ℤ (Y := (fixedSubcomplex hadm K : Set X))).mp hfix
  rwa [coe_fixedSubcomplex] at this

/-- **[OS02, Lemma 1.4], chain-level form.**

**[OS02, Lemma 1.4], chain level, proved.** -/
theorem osLemma14Chain :
    ∀ (G : Type) [Group G] [Finite G] (F₀ F : Set (Subgroup G)), F₀ ⊆ F →
      (∀ H ∈ F, H ∉ F₀ →
        ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m) →
      (∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C],
        IsAdmissibleAction G C → IsHUniversal G C F₀ → IsHUniversal G C F) ∧
      ∀ (𝓗 : Set (Subgroup G)) (m : ℕ), QIsoAt (od (Subgroup G)) (od (Subgroup G))
        (fun n => supported ℤ ℤ (inP (famGe F₀ 𝓗) n)) (fun n => supported ℤ ℤ (inP (famGe F 𝓗) n))
        (fun _ => LinearMap.id) m := by
  intro G _ _ F₀ F hsub hup
  exact ⟨fun X _ _ C _ _ hadm hU => isHUniversal_of_famAbove hsub hup hadm hU,
    fun 𝓗 m => qisoAt_famGe hsub hup 𝓗 m⟩

end CDCompact
