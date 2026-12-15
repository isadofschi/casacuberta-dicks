/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Criterion.Criterion
import CDCompact.CD.Assembly.AssembleCore
import CDCompact.CD.Degree.NonSurjective.TZ
import CDCompact.CD.Representations.FamilyRep
import CDCompact.CD.Presentation.ChoicesExt
import CDCompact.CD.OSGraph.Figures.Main
import CDCompact.CD.OSGraph.FigureChoices
import CDCompact.CD.Reduction.CombBridge
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# Assembly of Theorem B for `PSL₂(2ⁿ)`

* `combRepThm_of_choices` (**family-independent**, tree shape (S1), `t = 2`): Brown choices `c₀` on
  an OS graph `X` with the chain `v₀ →η₀ v₁ →η₁ v₂`, non-tree `ηx : v₂ → g·v₀`, a representation
  `ρ` with `⟨χ,χ⟩_G = ⟨χ|,χ|⟩_{G_{v₀}} = 1`, every element conjugate into a vertex group, and
  `SuitableRep ρ (G_{v₁}) (G_{η₀}) (G_{η₁}) A C` give `CombRepThm G X` (QMT + three degree clauses).
  For every `K' ⊇ X`: `extChoices` (viewed on `K'.comap id`), `hdim` from
  `finrank_moduli_sub_gauge` + `dimModuliGauge` minus `m²` per free edge class,
  `TZ.exists_insertions_S1_two`, `Criterion.combRep_of_data`.
* `Subgroup.conjugateBy_eq_of_conjugateBy_le_of_card_eq_two_mul` (Shared) bridges "stabilizers
  conjugate to the table entries" (figure
  choices) to the common conjugator required by `FamilyRepFacts.suitable_conj`.
* `exists_isOSGraph_combRepThm_even`: the `PSL₂(2ⁿ)` family, `X = oneSkel R.reorient` from
  `xos_even` + `figureChoices_even`.

## Source

[SC25, §10–§11] (proof of Theorem B) for `PSL₂(2ⁿ)`.
-/

open Subgroup (conjugateBy conjugateBy_mul conjugateBy_one)
open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
  CDCompact.Criterion.ULShortcut
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

open MulAction IsGGraph CDCompact.Comb CDCompact.Comb.CombComplex CDCompact.OSExamples
  CDCompact.OSChain

open CDCompact.AssembleCore

namespace CDCompact.AssembleEven

noncomputable section

set_option synthInstance.maxHeartbeats 400000

variable {G : Type} [Group G]

/-! ### The family-independent assembly, tree shape (S1) with `t = 2` -/

set_option maxHeartbeats 1600000 in
/-- **`CombRepThm` from choices on the OS graph** (tree `v₀ →η₀ v₁ →η₁ v₂`, `ηx : v₂ → g·v₀`). -/
theorem combRepThm_of_choices [Finite G] {m : ℕ} (X : CombComplex G) [Finite X.V] [Finite X.E]
    (hX : IsOSGraph X) (c₀ : Choices.{0, 0, 1, 0, 0} G X.GV) (ρ : G →* U m)
    (hconj : ∀ g : G, ∃ (v : c₀.V) (a : G), a * g * a⁻¹ ∈ c₀.Gv v)
    (htop : Criterion.charNorm ρ ⊤ = 1) (hroot : Criterion.charNorm ρ (c₀.Gv c₀.root) = 1)
    {v₁ v₂ : c₀.V} {η₀ η₁ ηx : c₀.E} {A C : U m}
    (h0 : c₀.par v₁ = some η₀) (hs0 : c₀.src η₀ = c₀.root)
    (h1 : c₀.par v₂ = some η₁) (hs1 : c₀.src η₁ = v₁)
    (hη : ∀ v, c₀.par v ≠ some ηx) (hsrc : c₀.src ηx = v₂) (htgt : c₀.tgt ηx = c₀.root)
    (hS : SuitableRep ρ (c₀.Gv v₁) (c₀.Ge η₀) (c₀.Ge η₁) A C) : CombRepThm G X := by
  classical
  intro K' _ _ _ ψ hK' _ hfreeE hfreeF hcount v
  haveI : Finite c₀.V := c₀.finite_V
  haveI : Finite c₀.E := c₀.finite_E
  haveI : Fintype c₀.E := Fintype.ofFinite _
  haveI : Fintype (ExtIdx ψ) := Fintype.ofFinite _
  set cc := extChoicesId ψ c₀ with hcc
  haveI iE : Fintype cc.toBrownData.E := Fintype.ofFinite (c₀.E ⊕ ExtIdx ψ)
  haveI iV : Fintype cc.toBrownData.V := Fintype.ofFinite c₀.V
  have hGv : ∀ w : c₀.V, cc.Gv w = c₀.Gv w := extChoicesId_Gv ψ c₀
  have hGe : ∀ e : c₀.E, cc.Ge (Sum.inl e : c₀.E ⊕ ExtIdx ψ) = c₀.Ge e := extChoicesId_Ge_inl ψ c₀
  have hGe' : ∀ q : ExtIdx ψ, cc.Ge (Sum.inr q : c₀.E ⊕ ExtIdx ψ) = ⊥ :=
    extChoicesId_Ge_inr ψ c₀ hfreeE
  have hpar : ∀ w : c₀.V, cc.par w = (c₀.par w).map Sum.inl := extChoicesId_par ψ c₀
  have hsc : ∀ g ∈ (MonoidHom.id G).ker, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1 := by
    intro g hg
    have hg1 : g = 1 := hg
    exact ⟨1, by rw [hg1, map_one, one_smul]; rfl⟩
  have hroot' : Criterion.charNorm ρ (cc.Gv cc.root) = 1 := by
    rw [show cc.root = c₀.root from rfl, hGv]; exact hroot
  -- the set `SX` of edge classes of `X`
  let SX : Finset cc.toBrownData.E :=
    (Finset.univ : Finset c₀.E).map ⟨Sum.inl, Sum.inl_injective⟩
  have hmemSX : ∀ e : c₀.E, (Sum.inl e : c₀.E ⊕ ExtIdx ψ) ∈ SX := fun e =>
    Finset.mem_map_of_mem _ (Finset.mem_univ e)
  -- dimensions
  let f : cc.toBrownData.E → ℤ := fun e =>
    (Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Ge e) : ℤ)
  have hgauge := BrownData.dimModuliGauge cc.toBrownData (ULI m) (toUL ρ)
  have hms := Criterion.finrank_moduli_sub_gauge K' hK' hfreeF (MonoidHom.id G)
    (fun g => ⟨g, rfl⟩) cc ρ hsc htop hroot'
  have htotal : ∑ e, f e - ∑ w, (Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Gv w) : ℤ) +
      Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Gv cc.toBrownData.root) =
      Nat.card (orbitRel.Quotient G (K'.comap (MonoidHom.id G)).F) * (m ^ 2 : ℕ) := by
    rw [← hgauge]; exact hms
  have hsplit : ∑ e, f e = ∑ e : c₀.E, f (Sum.inl e) + ∑ q : ExtIdx ψ, f (Sum.inr q) := by
    have h := Fintype.sum_sum_type (fun e : c₀.E ⊕ ExtIdx ψ => f e)
    refine Eq.trans ?_ h
    exact Fintype.sum_equiv (ι := cc.toBrownData.E) (κ := c₀.E ⊕ ExtIdx ψ) (Equiv.refl _) f
      (fun e => f e) (fun _ => rfl)
  have hfreeSum : ∑ q : ExtIdx ψ, f (Sum.inr q) = Nat.card (ExtIdx ψ) * (m : ℤ) ^ 2 := by
    have : ∀ q : ExtIdx ψ, f (Sum.inr q) = (m : ℤ) ^ 2 := by
      intro q
      show (Comb.dimCent (ULI m) (toUL ρ) (cc.Ge (Sum.inr q : c₀.E ⊕ ExtIdx ψ)) : ℤ) = _
      rw [hGe' q, dimCent_UL_bot]
      push_cast; ring
    rw [Finset.sum_congr rfl fun q _ => this q, Finset.sum_const, Finset.card_univ,
      ← Nat.card_eq_fintype_card, nsmul_eq_mul]
  have hXsum : ∑ e ∈ SX, f e = ∑ e : c₀.E, f (Sum.inl e) := Finset.sum_map _ _ _
  -- counting: `#F'/G = #(new edge classes) + 1`
  have hcnt : (Nat.card (orbitRel.Quotient G (K'.comap (MonoidHom.id G)).F) : ℤ) =
      Nat.card (ExtIdx ψ) + 1 := by
    have ha := card_nonTree_of_combRep ψ hX hcount (extChoices ψ c₀)
    have hb := (extChoices ψ c₀).card_nonTree
    have hc : Nat.card (extChoices ψ c₀).E = Nat.card c₀.E + Nat.card (ExtIdx ψ) :=
      Nat.card_sum
    have hd : Nat.card (extChoices ψ c₀).V = Nat.card c₀.V := rfl
    have he := c₀.card_nonTree
    have hf : (Nat.card {e : c₀.E // ∀ w, c₀.par w ≠ some e} : ℤ) = 1 := by
      rw [c₀.card_nonTree_orbits, hX.orbits]; ring
    have hF : Nat.card (orbitRel.Quotient G (K'.comap (MonoidHom.id G)).F) =
        Nat.card (orbitRel.Quotient G K'.F) := card_orbits_comap_F K' (MonoidHom.id G)
          (fun g => ⟨g, rfl⟩)
    rw [hF, ← ha, hb, hc, hd]
    push_cast
    linarith
  have hdim : ∑ e ∈ SX, f e -
      ∑ w, (Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Gv w) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Gv cc.toBrownData.root) = (m : ℤ) ^ 2 := by
    rw [hXsum]
    rw [hsplit, hfreeSum] at htotal
    push_cast at htotal
    linear_combination htotal + (m : ℤ) ^ 2 * hcnt
  -- the tree shape in `cc`
  have h0' : cc.toBrownData.par v₁ = some (Sum.inl η₀ : c₀.E ⊕ ExtIdx ψ) := by
    show cc.par v₁ = _
    rw [hpar, h0]; rfl
  have h1' : cc.toBrownData.par v₂ = some (Sum.inl η₁ : c₀.E ⊕ ExtIdx ψ) := by
    show cc.par v₂ = _
    rw [hpar, h1]; rfl
  have hη' : ∀ w, cc.toBrownData.par w ≠ some (Sum.inl ηx : c₀.E ⊕ ExtIdx ψ) := by
    intro w h
    have h2 : Option.map Sum.inl (c₀.par w) = some (Sum.inl ηx : c₀.E ⊕ ExtIdx ψ) :=
      (hpar w).symm.trans h
    exact hη w (Option.map_injective Sum.inl_injective h2)
  have hT : ∀ w e, cc.toBrownData.par w = some e → e ∈ SX := by
    intro w e h
    have h2 : Option.map Sum.inl (c₀.par w) = some e := (hpar w).symm.trans h
    cases hw : c₀.par w with
    | none => rw [hw] at h2; exact absurd h2 (by simp)
    | some e' =>
      rw [hw] at h2
      have : (Sum.inl e' : c₀.E ⊕ ExtIdx ψ) = e := Option.some_injective _ h2
      exact this ▸ hmemSX e'
  have hS' : SuitableRep ρ (cc.toBrownData.Gv v₁)
      (cc.toBrownData.Ge (Sum.inl η₀ : c₀.E ⊕ ExtIdx ψ))
      (cc.toBrownData.Ge (Sum.inl η₁ : c₀.E ⊕ ExtIdx ψ)) A C := by
    show SuitableRep ρ (cc.Gv v₁) (cc.Ge (Sum.inl η₀ : c₀.E ⊕ ExtIdx ψ))
      (cc.Ge (Sum.inl η₁ : c₀.E ⊕ ExtIdx ψ)) A C
    rw [hGv, hGe, hGe]
    exact hS
  have hdeg := TZ.exists_insertions_S1_two (D := cc.toBrownData) ρ h0' hs0 h1' hs1 hη' hsrc htgt
    hT (hmemSX ηx) hS' hdim
  have hyp : Criterion.CriterionHyp cc ρ := by
    refine ⟨fun g => ?_, htop, hroot', hdeg⟩
    obtain ⟨w, a, h⟩ := hconj g
    exact ⟨w, a, by rw [hGv]; exact h⟩
  obtain ⟨ρ', hρ'⟩ := Criterion.combRep_of_data (MonoidHom.id G) (fun g => ⟨g, rfl⟩) K' hK'
    hfreeF cc ρ hsc hyp v
  exact ⟨m, ρ', hρ'⟩

/-! ### `PSL₂(2ⁿ)` -/

set_option maxHeartbeats 1600000 in
/-- **[SC25, Theorem B], combinatorial side, `PSL₂(2ⁿ)`, `n ≥ 2`**: the OS graph
`X = oneSkel R.reorient` of [OS02, Ex. 3.4] / [SC25, Fig. 1] satisfies `CombRepThm`. -/
theorem exists_isOSGraph_combRepThm_even [Finite G] {n : ℕ} (hn : 2 ≤ n) (hG : IsPSL2 G 2 n)
    (D : PSL2EvenData G (2 ^ n)) (hT : IsCyclic D.T) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  classical
  letI : Fintype G := Fintype.ofFinite G
  have hq : 4 ≤ 2 ^ n :=
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  obtain ⟨K, hK, eT, ec₁, ec₂, hE, hFig⟩ := xos_even D hq
  obtain ⟨vB, hvB, -⟩ := hK.stabParam.existsUnique D.B (D.core.maxSolv 0)
  obtain ⟨vm, hvm, -⟩ := hK.stabParam.existsUnique D.Dm (D.core.maxSolv 1)
  obtain ⟨vp, hvp, -⟩ := hK.stabParam.existsUnique D.Dp (D.core.maxSolv 2)
  obtain ⟨R, hR, c₀, iv, ie, hroot, -, hGroot, hGv, hst, hpar, -, hGe⟩ :=
    figureChoices_even D hK hE hvB hvm hvp (hFig vB vm vp hvB hvm hvp)
  obtain ⟨ρ, hρ⟩ := FamilyRep.exists_familyRep_even hn hG D hT
  haveI := hR.finV
  haveI := hR.finE
  have hX : IsOSGraph (oneSkel R.reorient) := hR.isOSGraph
  refine ⟨oneSkel R.reorient, hR.finV, hR.finE, hX, ?_⟩
  let c₁ : Choices.{0, 0, 1, 0, 0} G (oneSkel R.reorient).GV := c₀
  -- tree shape
  have h0 : c₁.par (iv 1) = some (ie 0) := (hpar 1).trans rfl
  have h1 : c₁.par (iv 2) = some (ie 1) := (hpar 2).trans rfl
  have hs0 : c₁.src (ie 0) = c₁.root := (hst 0).1.trans hroot.symm
  have hs1 : c₁.src (ie 1) = iv 1 := (hst 1).1
  have hsrc : c₁.src (ie 2) = iv 2 := (hst 2).1
  have htgt : c₁.tgt (ie 2) = c₁.root := (hst 2).2.trans hroot.symm
  have hη : ∀ w, c₁.par w ≠ some (ie 2) := by
    intro w h
    obtain ⟨i, rfl⟩ := iv.surjective w
    have h' : treeEven.par i = some 2 :=
      Option.map_injective ie.injective ((hpar i).symm.trans h)
    have key : ∀ i : Fin 3, treeEven.par i ≠ some 2 := by decide
    exact key i h'
  -- vertex groups
  have hconj : ∀ g : G, ∃ (w : c₁.V) (a : G), a * g * a⁻¹ ∈ c₁.Gv w := by
    intro g
    obtain ⟨i, a, h⟩ := D.core.exists_conj_mem g
    obtain ⟨b, hb⟩ := hGv i
    refine ⟨iv i, b * a, ?_⟩
    show b * a * g * (b * a)⁻¹ ∈ c₀.Gv (iv i)
    rw [hb]
    refine Subgroup.mem_map.mpr ⟨a * g * a⁻¹, h, ?_⟩
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    group
  have hrootB : c₁.Gv c₁.root = D.B := by
    show c₀.Gv c₀.root = D.B
    rw [hroot]; exact hGroot
  have htop : Criterion.charNorm ρ ⊤ = 1 := charNorm_top_of_real ρ hρ.norm_top
  have hroot' : Criterion.charNorm ρ (c₁.Gv c₁.root) = 1 := by
    rw [hrootB]; exact charNorm_eq_one_of_real ρ D.B hρ.norm_B
  -- `SuitableRep` at `(G_{v₁}, G_{η₀}, G_{η₁})`
  obtain ⟨a, ha⟩ := hGv 1
  obtain ⟨a₀, ha₀⟩ := hGe 0
  obtain ⟨b, hb⟩ := hGe 1
  have ha' : c₁.Gv (iv 1) = conjugateBy a D.Dm := ha
  have ha₀' : c₁.Ge (ie 0) = conjugateBy a₀ D.T := ha₀
  have hb' : c₁.Ge (ie 1) = conjugateBy b (Subgroup.zpowers D.c) := hb
  have hle0 : c₁.Ge (ie 0) ≤ c₁.Gv (iv 1) := by
    intro x hx
    have := c₁.conj_mem_Gv_tgt (ie 0) x hx
    rwa [c₁.par_g h0, c₁.par_tgt h0, inv_one, one_mul, mul_one] at this
  have hle1 : c₁.Ge (ie 1) ≤ c₁.Gv (iv 1) := by
    have := c₁.Ge_le_Gv_src (ie 1)
    rwa [hs1] at this
  have hTc : Nat.card D.T = 2 ^ n - 1 := D.card_T
  have hTle : D.T ≤ D.Dm := D.normalizer_T ▸ Subgroup.le_normalizer
  have hcardDm : Nat.card D.Dm = 2 * Nat.card D.T := by rw [D.card_Dm, hTc]
  have hodd : Odd (Nat.card D.T) := hTc ▸ Nat.odd_two_pow_sub_one (by omega)
  have hTeq : conjugateBy a₀ D.T = conjugateBy a D.T :=
    Subgroup.conjugateBy_eq_of_conjugateBy_le_of_card_eq_two_mul hTle hcardDm hodd a a₀
      (by rw [← ha₀', ← ha']; exact hle0)
  obtain ⟨A, C, hAC⟩ := hρ.suitable_conj a b D.c D.order_c (by rw [← hb', ← ha']; exact hle1)
  have hS : SuitableRep ρ (c₁.Gv (iv 1)) (c₁.Ge (ie 0)) (c₁.Ge (ie 1)) A C := by
    rw [ha', ha₀', hb', hTeq]; exact hAC
  exact combRepThm_of_choices (oneSkel R.reorient) hX c₁ ρ hconj htop hroot' h0 hs0 h1 hs1 hη
    hsrc htgt hS

end

end CDCompact.AssembleEven
