/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Criterion.Criterion
import CDCompact.CD.Degree.NonSurjective.TZ
import CDCompact.CD.Representations.FamilyRep
import CDCompact.CD.Presentation.ChoicesExt
import CDCompact.CD.OSGraph.Figures.Main
import CDCompact.CD.OSGraph.FigureChoices
import CDCompact.CD.Reduction.CombBridge
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# Shared assembly core for Theorem B, chains of length three

The helpers `charNorm_eq_one_of_real`, `charNorm_top_of_real` and `extChoicesId*` (choices on
`K'.comap id`) are also used by `AssembleEven` and `AssembleC`.

* `combRepThm_of_choices₃` (**family-independent**): Brown choices `c₀` on an OS graph `X` with
  tree `v₀ →η₀ v₁ →η₁ v₂ →η₂ v₃`, non-tree `ηx : v₃ → g·v₀` (shape (S1), `t = 3`) or
  `ηx : v₃ → g·v₂` (shape (S2)), plus `ρ`, (U1), (U2) and `SuitableRep` at
  `(G_{v₁}, G_{η₀}, G_{η₁})`, give `CombRepThm G X`.
* `exists_isOSGraph_combRepThm_of_figure₄`: from a `FigureChoicesSpec` with four vertex and four
  edge types, chain tree, `M 1 ⊇ Ge 0` dihedral of order `2|Ge 0|`, `|Ge 0|` odd, `Ge 1 = ⟨c₀⟩`
  an involution, and `FamilyRepFacts ρ (M 0) (M 1) (Ge 0)`. Used for `PSL₂(q)`, `q ≡ 3, 19, 11
  mod 24`, and for `Sz(q)` (with `N` in the role of `Dm`).

## Source

[SC25, §10–§11] (proof of Theorem B) for the tree shapes (S1), `t = 3`, and (S2) of [SC25]. It
goes through the general criterion (`Criterion/Criterion.lean`) with `π = id`.
-/

open Subgroup (conjugateBy conjugateBy_mul conjugateBy_one)
open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
  CDCompact.Criterion.ULShortcut
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

open MulAction IsGGraph CDCompact.Comb CDCompact.Comb.CombComplex CDCompact.OSExamples
  CDCompact.OSChain

namespace CDCompact.AssembleCore

noncomputable section

set_option synthInstance.maxHeartbeats 400000

variable {G : Type} [Group G]

/-! ### Character norms in the form of `CriterionHyp` -/

theorem charNorm_eq_one_of_real {m : ℕ} (ρ : G →* U m) (L : Subgroup G) [Finite L]
    (h : (Nat.card L : ℝ)⁻¹ * ∑ᶠ b : L, ‖utr (ρ b)‖ ^ 2 = 1) : Criterion.charNorm ρ L = 1 := by
  classical
  haveI : Fintype L := Fintype.ofFinite L
  have hs : (∑ᶠ g : L, Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ) *
      star (Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ))) =
      (((∑ᶠ b : L, ‖utr (ρ b)‖ ^ 2 : ℝ)) : ℂ) := by
    rw [finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype, Complex.ofReal_sum]
    refine Finset.sum_congr rfl fun g _ => ?_
    rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  rw [Criterion.charNorm, hs]
  have : ((Nat.card L : ℂ))⁻¹ * (((∑ᶠ b : L, ‖utr (ρ b)‖ ^ 2 : ℝ)) : ℂ) =
      (((Nat.card L : ℝ)⁻¹ * ∑ᶠ b : L, ‖utr (ρ b)‖ ^ 2 : ℝ) : ℂ) := by push_cast; ring
  rw [this, h, Complex.ofReal_one]

theorem charNorm_top_of_real [Fintype G] {m : ℕ} (ρ : G →* U m)
    (h : (Fintype.card G : ℝ)⁻¹ * ∑ g : G, ‖utr (ρ g)‖ ^ 2 = 1) :
    Criterion.charNorm ρ ⊤ = 1 := by
  apply charNorm_eq_one_of_real
  have h1 : Nat.card (⊤ : Subgroup G) = Fintype.card G := by
    rw [Subgroup.card_top, Nat.card_eq_fintype_card]
  have h2 : ∑ᶠ b : (⊤ : Subgroup G), ‖utr (ρ b)‖ ^ 2 = ∑ g : G, ‖utr (ρ g)‖ ^ 2 := by
    rw [← finsum_eq_sum_of_fintype]
    exact finsum_comp_equiv (Subgroup.topEquiv.toEquiv) (f := fun g : G => ‖utr (ρ g)‖ ^ 2)
  rw [h1, h2, h]

/-! ### Choices for `K'` regarded on `K'.comap id` -/

section Ext

variable {X K' : CombComplex G} (ψ : PartEmb X K' Set.univ)
  (c₀ : Choices.{0, 0, 1, 0, 0} G X.GV)

/-- `extChoices ψ c₀`, typed as choices for `K'.comap (MonoidHom.id G)`. -/
abbrev extChoicesId : Choices.{0, 0, 1, 0, 0} G (K'.comap (MonoidHom.id G)).GV :=
  extChoices ψ c₀

theorem extChoicesId_Gv (v : c₀.V) : (extChoicesId ψ c₀).Gv v = c₀.Gv v :=
  extChoices_Gv ψ c₀ v

theorem extChoicesId_Ge_inl (e : c₀.E) :
    (extChoicesId ψ c₀).Ge (Sum.inl e : c₀.E ⊕ ExtIdx ψ) = c₀.Ge e :=
  extChoices_Ge_inl ψ c₀ e

theorem extChoicesId_Ge_inr (hfree : ∀ e : K'.E, e ∉ Set.range ψ.fE → stabilizer G e = ⊥)
    (q : ExtIdx ψ) : (extChoicesId ψ c₀).Ge (Sum.inr q : c₀.E ⊕ ExtIdx ψ) = ⊥ :=
  extChoices_Ge_inr ψ c₀ hfree q

theorem extChoicesId_par (v : c₀.V) :
    (extChoicesId ψ c₀).par v = (c₀.par v).map Sum.inl :=
  extChoices_par ψ c₀ v

end Ext

/-! ### The family-independent assembly, chains of length three ((S1) `t = 3`, (S2)) -/

set_option maxHeartbeats 1600000 in
/-- **`CombRepThm` from choices on the OS graph** (tree `v₀ →η₀ v₁ →η₁ v₂ →η₂ v₃`,
`ηx : v₃ → g·v₀` or `ηx : v₃ → g·v₂`). -/
theorem combRepThm_of_choices₃ [Finite G] {m : ℕ} (X : CombComplex G) [Finite X.V] [Finite X.E]
    (hX : IsOSGraph X) (c₀ : Choices.{0, 0, 1, 0, 0} G X.GV) (ρ : G →* U m)
    (hconj : ∀ g : G, ∃ (v : c₀.V) (a : G), a * g * a⁻¹ ∈ c₀.Gv v)
    (htop : Criterion.charNorm ρ ⊤ = 1) (hroot : Criterion.charNorm ρ (c₀.Gv c₀.root) = 1)
    {v₁ v₂ v₃ : c₀.V} {η₀ η₁ η₂ ηx : c₀.E} {A C : U m}
    (h0 : c₀.par v₁ = some η₀) (hs0 : c₀.src η₀ = c₀.root)
    (h1 : c₀.par v₂ = some η₁) (hs1 : c₀.src η₁ = v₁)
    (h2 : c₀.par v₃ = some η₂) (hs2 : c₀.src η₂ = v₂)
    (hη : ∀ v, c₀.par v ≠ some ηx) (hsrc : c₀.src ηx = v₃)
    (htgt : c₀.tgt ηx = c₀.root ∨ c₀.tgt ηx = v₂)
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
  have h2' : cc.toBrownData.par v₃ = some (Sum.inl η₂ : c₀.E ⊕ ExtIdx ψ) := by
    show cc.par v₃ = _
    rw [hpar, h2]; rfl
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
  -- descendants of `η₁`
  have hD2 : cc.toBrownData.Desc (Sum.inl η₁ : c₀.E ⊕ ExtIdx ψ) v₂ := BrownData.Desc.base h1'
  have hD3 : cc.toBrownData.Desc (Sum.inl η₁ : c₀.E ⊕ ExtIdx ψ) v₃ := by
    have hs2' : cc.toBrownData.src (Sum.inl η₂ : c₀.E ⊕ ExtIdx ψ) = v₂ := hs2
    refine BrownData.Desc.step h2' ?_
    rw [hs2']; exact hD2
  have hsrc' : cc.toBrownData.Desc (Sum.inl η₁ : c₀.E ⊕ ExtIdx ψ)
      (cc.toBrownData.src (Sum.inl ηx : c₀.E ⊕ ExtIdx ψ)) := by
    have : cc.toBrownData.src (Sum.inl ηx : c₀.E ⊕ ExtIdx ψ) = v₃ := hsrc
    rw [this]; exact hD3
  have htgt' : cc.toBrownData.tgt (Sum.inl ηx : c₀.E ⊕ ExtIdx ψ) = cc.toBrownData.root ∨
      cc.toBrownData.Desc (Sum.inl η₁ : c₀.E ⊕ ExtIdx ψ)
        (cc.toBrownData.tgt (Sum.inl ηx : c₀.E ⊕ ExtIdx ψ)) := by
    rcases htgt with h | h
    · exact Or.inl h
    · right
      have : cc.toBrownData.tgt (Sum.inl ηx : c₀.E ⊕ ExtIdx ψ) = v₂ := h
      rw [this]; exact hD2
  have hs1' : cc.toBrownData.src (Sum.inl η₁ : c₀.E ⊕ ExtIdx ψ) = v₁ := hs1
  have hdeg := TZ.exists_insertions_not_surjective_UL (D := cc.toBrownData) ρ h0' hs0 hs1' hη'
    hsrc' htgt' hT (hmemSX ηx) hS' hdim
  have hyp : Criterion.CriterionHyp cc ρ := by
    refine ⟨fun g => ?_, htop, hroot', hdeg⟩
    obtain ⟨w, a, h⟩ := hconj g
    exact ⟨w, a, by rw [hGv]; exact h⟩
  obtain ⟨ρ', hρ'⟩ := Criterion.combRep_of_data (MonoidHom.id G) (fun g => ⟨g, rfl⟩) K' hK'
    hfreeF cc ρ hsc hyp v
  exact ⟨m, ρ', hρ'⟩

/-! ### From figure choices with four vertex and four edge types -/

set_option maxHeartbeats 1600000 in
/-- **Assembly from a four-type figure** (chain tree `η₀, η₁, η₂`, non-tree `η₃ : v₃ → g·v₀` or
`v₃ → g·v₂`): `M 0` is the root group (exactly), `M 1 ⊇ Ge 0` with `|M 1| = 2|Ge 0|`, `|Ge 0|`
odd, `Ge 1 = ⟨c₀⟩` with `c₀` an involution, and `ρ` satisfies `FamilyRepFacts` for
`(M 0, M 1, Ge 0)`. -/
theorem exists_isOSGraph_combRepThm_of_figure₄ [Fintype G] {m : ℕ} {K : CombComplex G}
    {vB : K.V} {M Ge : Fin 4 → Subgroup G} {s t : Fin 4 → Fin 4}
    {Tr : TreeData (Fin 4) (Fin 4) s t} (hFig : FigureChoicesSpec K vB M Ge Tr)
    (hTroot : Tr.root = 0)
    (hTpar : ∀ i, Tr.par i = (![none, some 0, some 1, some 2] : Fin 4 → Option (Fin 4)) i)
    (hs : ∀ k, s k = (![0, 1, 2, 3] : Fin 4 → Fin 4) k)
    (ht3 : t 3 = 0 ∨ t 3 = 2)
    (hcov : ∀ g : G, ∃ (i : Fin 4) (a : G), a * g * a⁻¹ ∈ M i)
    (ρ : G →* U m) (hρ : FamilyRep.FamilyRepFacts ρ (M 0) (M 1) (Ge 0))
    {c₀ : G} (hc₀ : orderOf c₀ = 2) (hGe1 : Ge 1 = Subgroup.zpowers c₀)
    (hTle : Ge 0 ≤ M 1) (hcard : Nat.card (M 1) = 2 * Nat.card (Ge 0))
    (hodd : Odd (Nat.card (Ge 0))) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  classical
  obtain ⟨R, hR, c₀', iv, ie, hroot, -, hGroot, hGv, hst, hpar, -, hGe⟩ := hFig
  haveI := hR.finV
  haveI := hR.finE
  have hX : IsOSGraph (oneSkel R.reorient) := hR.isOSGraph
  refine ⟨oneSkel R.reorient, hR.finV, hR.finE, hX, ?_⟩
  let c₁ : Choices.{0, 0, 1, 0, 0} G (oneSkel R.reorient).GV := c₀'
  have hpar' : ∀ i, c₁.par (iv i) =
      ((![none, some 0, some 1, some 2] : Fin 4 → Option (Fin 4)) i).map ie := fun i =>
    (hpar i).trans (by rw [hTpar])
  have hroot0 : c₁.root = iv 0 := hroot.trans (by rw [hTroot])
  -- tree shape
  have h0 : c₁.par (iv 1) = some (ie 0) := hpar' 1
  have h1 : c₁.par (iv 2) = some (ie 1) := hpar' 2
  have h2 : c₁.par (iv 3) = some (ie 2) := hpar' 3
  have hs0 : c₁.src (ie 0) = c₁.root :=
    ((hst 0).1.trans (congrArg iv (hs 0))).trans hroot0.symm
  have hs1 : c₁.src (ie 1) = iv 1 := (hst 1).1.trans (congrArg iv (hs 1))
  have hs2 : c₁.src (ie 2) = iv 2 := (hst 2).1.trans (congrArg iv (hs 2))
  have hsrc : c₁.src (ie 3) = iv 3 := (hst 3).1.trans (congrArg iv (hs 3))
  have htgt : c₁.tgt (ie 3) = c₁.root ∨ c₁.tgt (ie 3) = iv 2 := by
    rcases ht3 with h | h
    · exact Or.inl ((hst 3).2.trans (by rw [h, hroot0]))
    · exact Or.inr ((hst 3).2.trans (by rw [h]))
  have hη : ∀ w, c₁.par w ≠ some (ie 3) := by
    intro w h
    obtain ⟨i, rfl⟩ := iv.surjective w
    have h' : (![none, some 0, some 1, some 2] : Fin 4 → Option (Fin 4)) i = some 3 :=
      Option.map_injective ie.injective ((hpar' i).symm.trans h)
    have key : ∀ i : Fin 4,
        (![none, some 0, some 1, some 2] : Fin 4 → Option (Fin 4)) i ≠ some 3 := by decide
    exact key i h'
  -- vertex groups
  have hconj : ∀ g : G, ∃ (w : c₁.V) (a : G), a * g * a⁻¹ ∈ c₁.Gv w := by
    intro g
    obtain ⟨i, a, h⟩ := hcov g
    obtain ⟨b, hb⟩ := hGv i
    refine ⟨iv i, b * a, ?_⟩
    show b * a * g * (b * a)⁻¹ ∈ c₀'.Gv (iv i)
    rw [hb]
    refine Subgroup.mem_map.mpr ⟨a * g * a⁻¹, h, ?_⟩
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    group
  have hrootB : c₁.Gv c₁.root = M 0 := by
    show c₀'.Gv c₀'.root = M 0
    rw [hroot, hGroot, hTroot]
  have htop : Criterion.charNorm ρ ⊤ = 1 := charNorm_top_of_real ρ hρ.norm_top
  have hroot' : Criterion.charNorm ρ (c₁.Gv c₁.root) = 1 := by
    rw [hrootB]; exact charNorm_eq_one_of_real ρ (M 0) hρ.norm_B
  -- `SuitableRep` at `(G_{v₁}, G_{η₀}, G_{η₁})`
  obtain ⟨a, ha⟩ := hGv 1
  obtain ⟨a₀, ha₀⟩ := hGe 0
  obtain ⟨b, hb⟩ := hGe 1
  have ha' : c₁.Gv (iv 1) = conjugateBy a (M 1) := ha
  have ha₀' : c₁.Ge (ie 0) = conjugateBy a₀ (Ge 0) := ha₀
  have hb' : c₁.Ge (ie 1) = conjugateBy b (Subgroup.zpowers c₀) := hb.trans (by rw [hGe1])
  have hle0 : c₁.Ge (ie 0) ≤ c₁.Gv (iv 1) := by
    intro x hx
    have := c₁.conj_mem_Gv_tgt (ie 0) x hx
    rwa [c₁.par_g h0, c₁.par_tgt h0, inv_one, one_mul, mul_one] at this
  have hle1 : c₁.Ge (ie 1) ≤ c₁.Gv (iv 1) := by
    have := c₁.Ge_le_Gv_src (ie 1)
    rwa [hs1] at this
  have hTeq : conjugateBy a₀ (Ge 0) = conjugateBy a (Ge 0) :=
    Subgroup.conjugateBy_eq_of_conjugateBy_le_of_card_eq_two_mul hTle hcard hodd a a₀
      (by rw [← ha₀', ← ha']; exact hle0)
  obtain ⟨A, C, hAC⟩ := hρ.suitable_conj a b c₀ hc₀ (by rw [← hb', ← ha']; exact hle1)
  have hS : SuitableRep ρ (c₁.Gv (iv 1)) (c₁.Ge (ie 0)) (c₁.Ge (ie 1)) A C := by
    rw [ha', ha₀', hb', hTeq]; exact hAC
  exact combRepThm_of_choices₃ (oneSkel R.reorient) hX c₁ ρ hconj htop hroot' h0 hs0 h1 hs1
    h2 hs2 hη hsrc htgt hS

end

end CDCompact.AssembleCore
