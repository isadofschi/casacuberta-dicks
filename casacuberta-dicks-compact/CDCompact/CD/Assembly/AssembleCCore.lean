/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Assembly.AssembleCore
import CDCompact.CD.Degree.NonSurjective.SL2Trees
import CDCompact.CD.OSGraph.FigureChoicesSL2

/-!
# Assembly of Theorem C: the family-independent part

For `π : Ĝ ↠ G` (`Ĝ = SL₂(q)`, `G = PSL₂(q)`):

* `finrank_commutantOn_cj`, `dimCent_cj`: conjugation invariance.
* `card_sup_le_twelve`: `|L₁ ⊔ L₃| ≤ 12` inside `2D_{q+1}` (`L₃ ≅ C₆` lies in the cyclic torus, so
  it is normalized by `L₁`; `L₁` meets `≤ 2` cosets of `L₃`).
* `DegHyp`: hypothesis (D) of the criterion for every Brown datum carrying a copy of the choices
  of `X` (abstract form; the free edges are invisible to it except through `hdim`).
* `combRepThm_of_comap`: choices on an OS graph `X`, `ρ : Ĝ → U(m)` scalar on `ker π`, (U1), (U2),
  `DegHyp` ⇒ `CombRepThm G X` (QMT + three degree clauses). The free edge classes of `K'` have
  `Ĝ_e = ker π`, `dim C(ρ(ker π)) = m²`; `hdim` by the counting route of `AssembleEven`.

## Source

[PSC25, §5]: the transfer of the proof of Theorem B to `Ĝ = SL₂(q)`, through the general criterion.
The bound `card_sup_le_twelve` is used in the Lean proof of [PSC25, Prop. 7.2].
-/

open Subgroup (conjugateBy conjugateBy_mul conjugateBy_one mem_conjugateBy mem_normalizer_of_conjugateBy_eq)
open scoped Manifold ContDiff Matrix Matrix.Norms.Operator Pointwise CDCompact.ULInst
  CDCompact.Criterion.ULShortcut
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

open MulAction IsGGraph CDCompact.Comb CDCompact.Comb.CombComplex CDCompact.OSExamples
  CDCompact.OSChain Module

namespace CDCompact.AssembleCCore

noncomputable section

set_option synthInstance.maxHeartbeats 400000

variable {Ĝ G : Type} [Group Ĝ] [Group G]

/-! ### Conjugation -/

theorem finrank_commutantOn_cj_le {m : ℕ} (ρ : Ĝ →* U m) (a : Ĝ) (L : Subgroup Ĝ) :
    finrank ℂ (commutantOn ρ L) ≤ finrank ℂ (commutantOn ρ (conjugateBy a L)) := by
  set P : Matrix (Fin m) (Fin m) ℂ := (ρ a : Matrix (Fin m) (Fin m) ℂ) with hP
  have hPs : P * star P = 1 := Matrix.mem_unitaryGroup_iff.mp (ρ a).2
  have hsP : star P * P = 1 := Matrix.mem_unitaryGroup_iff'.mp (ρ a).2
  have hsP' : ∀ X : Matrix (Fin m) (Fin m) ℂ, star P * (P * X) = X := fun X => by
    rw [← mul_assoc, hsP, one_mul]
  let φ : Matrix (Fin m) (Fin m) ℂ →ₗ[ℂ] Matrix (Fin m) (Fin m) ℂ :=
    (LinearMap.mulLeft ℂ P).comp (LinearMap.mulRight ℂ (star P))
  have hφ : ∀ M, φ M = P * (M * star P) := fun M => rfl
  have hinj : Function.Injective φ := by
    intro M N h
    rw [hφ, hφ] at h
    have h2 := congrArg (fun X => star P * X * P) h
    simp only [hsP', mul_assoc, hsP, mul_one] at h2
    exact h2
  have hle : (commutantOn ρ L).map φ ≤ commutantOn ρ (conjugateBy a L) := by
    rintro _ ⟨M, hM, rfl⟩
    have hM' := (mem_commutantOn (ρ := ρ) (L := L)).mp hM
    rw [mem_commutantOn]
    intro g hg
    rw [mem_conjugateBy] at hg
    set R : Matrix (Fin m) (Fin m) ℂ := (ρ (a⁻¹ * g * a) : Matrix (Fin m) (Fin m) ℂ) with hR
    have h1 : M * R = R * M := hM' _ hg
    have hPR : P * R = (ρ g : Matrix (Fin m) (Fin m) ℂ) * P := by
      have e : ρ a * ρ (a⁻¹ * g * a) = ρ g * ρ a := by
        rw [← map_mul, ← map_mul]; congr 1; group
      exact congrArg (fun u : U m => (u : Matrix (Fin m) (Fin m) ℂ)) e
    have hg' : (ρ g : Matrix (Fin m) (Fin m) ℂ) = P * R * star P := by
      rw [hPR, mul_assoc, hPs, mul_one]
    rw [hg', hφ]
    simp only [mul_assoc, hsP']
    rw [← mul_assoc M R, h1, mul_assoc]
  calc finrank ℂ (commutantOn ρ L) = finrank ℂ ((commutantOn ρ L).map φ) :=
        (LinearEquiv.finrank_eq (Submodule.equivMapOfInjective φ hinj _))
    _ ≤ finrank ℂ (commutantOn ρ (conjugateBy a L)) := Submodule.finrank_mono hle

theorem finrank_commutantOn_cj {m : ℕ} (ρ : Ĝ →* U m) (a : Ĝ) (L : Subgroup Ĝ) :
    finrank ℂ (commutantOn ρ (conjugateBy a L)) = finrank ℂ (commutantOn ρ L) := by
  apply le_antisymm
  · have h := finrank_commutantOn_cj_le ρ a⁻¹ (conjugateBy a L)
    rwa [← conjugateBy_mul, inv_mul_cancel, conjugateBy_one] at h
  · exact finrank_commutantOn_cj_le ρ a L

theorem dimCent_cj [Finite Ĝ] {m : ℕ} (ρ : Ĝ →* U m) (a : Ĝ) (L : Subgroup Ĝ) :
    Comb.dimCent (ULI m) (toUL ρ) (conjugateBy a L) = Comb.dimCent (ULI m) (toUL ρ) L := by
  rw [dimCent_UL_eq_finrank_commutantOn, dimCent_UL_eq_finrank_commutantOn,
    finrank_commutantOn_cj]

/-! ### The bound `|L₁ ⊔ L₃| ≤ 12` in `2D_{q+1}` -/

/-- Inside `P ⊇ Cp`, `Cp` cyclic, every element of `P ∖ Cp` of order `4`: a subgroup of order `6`
of `P` lies in `Cp`. -/
theorem le_of_card_six {P Cp S : Subgroup Ĝ}
    (hfour : ∀ g ∈ P, g ∉ Cp → orderOf g = 4) (hSP : S ≤ P) (hS : Nat.card S = 6) : S ≤ Cp := by
  intro g hg
  by_contra hn
  have h4 := hfour g (hSP hg) hn
  have hd : orderOf g ∣ 6 := hS ▸ Subgroup.orderOf_dvd_natCard S hg
  rw [h4] at hd
  norm_num at hd

/-- **`|L₁ ⊔ L₃| ≤ 12`** (used in the Lean proof of [PSC25, Prop. 7.2]): `L₁, L₃ ≤ P`, `|L₃| = 6`,
`ker π ≤ L₃`, `π(L₁) ⊆ {1, c}`. -/
theorem card_sup_le_twelve [Finite Ĝ] (π : Ĝ →* G) {P Cp L₁ L₃ : Subgroup Ĝ} {c : G}
    (hcyc : IsCyclic Cp) (hfour : ∀ g ∈ P, g ∉ Cp → orderOf g = 4)
    (h1P : L₁ ≤ P) (h3P : L₃ ≤ P) (hc3 : Nat.card L₃ = 6)
    (h1 : ∀ x ∈ L₁, π x = 1 ∨ π x = c) (hc : ∃ y, π y = c) (hker : π.ker ≤ L₃) :
    Nat.card (L₁ ⊔ L₃ : Subgroup Ĝ) ≤ 12 := by
  classical
  -- `L₁` normalizes `L₃`
  have h3C : L₃ ≤ Cp := le_of_card_six hfour h3P hc3
  have hnorm : L₁ ≤ Subgroup.normalizer (L₃ : Set Ĝ) := by
    intro x hx
    apply mem_normalizer_of_conjugateBy_eq
    have hxP : x ∈ P := h1P hx
    have hSP : conjugateBy x L₃ ≤ P := by
      intro g hg
      rw [mem_conjugateBy] at hg
      have : g = x * (x⁻¹ * g * x) * x⁻¹ := by group
      rw [this]
      exact P.mul_mem (P.mul_mem hxP (h3P hg)) (P.inv_mem hxP)
    have hS6 : Nat.card (conjugateBy x L₃) = 6 := (Subgroup.card_conjugateBy x L₃).trans hc3
    have hSC : conjugateBy x L₃ ≤ Cp := le_of_card_six hfour hSP hS6
    haveI := hcyc
    have hcard : Nat.card ((conjugateBy x L₃).subgroupOf Cp) = Nat.card (L₃.subgroupOf Cp) := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hSC).toEquiv,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe h3C).toEquiv, hS6, hc3]
    have heq := (IsCyclic.subgroup_eq_iff_card_eq).mpr hcard
    have hinf := Subgroup.subgroupOf_inj.mp heq
    rwa [inf_of_le_left hSC, inf_of_le_left h3C] at hinf
  -- `L₁ ⊔ L₃ = L₁ * L₃` as sets
  have hset := Subgroup.coe_mul_of_left_le_normalizer_right L₁ L₃ hnorm
  have hc1 : Nat.card (L₁ ⊔ L₃ : Subgroup Ĝ) = Nat.card ((L₁ : Set Ĝ) * (L₃ : Set Ĝ) : Set Ĝ) :=
    Nat.card_congr (Set.equivOfEq hset)
  rw [hc1, Subgroup.card_mul_eq_card_subgroup_mul_card_quotient, hc3]
  -- at most two cosets
  obtain ⟨y, hy⟩ := hc
  have hsub : ((L₁ : Set Ĝ).image ((↑) : Ĝ → Ĝ ⧸ L₃)) ⊆
      ({((1 : Ĝ) : Ĝ ⧸ L₃), ((y : Ĝ) : Ĝ ⧸ L₃)} : Set (Ĝ ⧸ L₃)) := by
    rintro _ ⟨x, hx, rfl⟩
    rw [Set.mem_insert_iff, Set.mem_singleton_iff]
    rcases h1 x hx with h | h
    · left
      rw [QuotientGroup.eq]
      apply hker
      rw [MonoidHom.mem_ker]
      simp [h]
    · right
      rw [QuotientGroup.eq]
      apply hker
      rw [MonoidHom.mem_ker]
      simp [h, hy]
  have h2 : Nat.card ((L₁ : Set Ĝ).image ((↑) : Ĝ → Ĝ ⧸ L₃)) ≤ 2 := by
    refine (Nat.card_mono (Set.toFinite _) hsub).trans ?_
    rw [Nat.card_coe_set_eq]
    exact (Set.ncard_insert_le _ _).trans (by rw [Set.ncard_singleton])
  omega

/-! ### Hypothesis (D), abstract form -/

/-- **Hypothesis (D) for every Brown datum carrying the choices `c₀` of `X`** (pulled back along
`π`): `κ` identifies the vertex classes, `ι` embeds the edge classes of `X` (image `SX`), with the
same tree, ends and (preimages of the) stabilizers, and the dimension identity `hdim` over `SX`. -/
def DegHyp (π : Ĝ →* G) {X : CombComplex G} (c₀ : Choices.{0, 0, 1, 0, 0} G X.GV) {m : ℕ}
    (ρ : Ĝ →* U m) : Prop :=
  ∀ (D : BrownData.{0, 0, 0} Ĝ) [Fintype D.E] [Fintype D.V] (κ : c₀.V ≃ D.V) (ι : c₀.E → D.E)
    (SX : Finset D.E), Function.Injective ι → (∀ e, e ∈ SX ↔ ∃ e₀, ι e₀ = e) →
    D.root = κ c₀.root → (∀ v, D.par (κ v) = (c₀.par v).map ι) →
    (∀ e, D.src (ι e) = κ (c₀.src e)) → (∀ e, D.tgt (ι e) = κ (c₀.tgt e)) →
    (∀ v, D.Gv (κ v) = (c₀.Gv v).comap π) → (∀ e, D.Ge (ι e) = (c₀.Ge e).comap π) →
    ∑ e ∈ SX, (Comb.dimCent (ULI m) (toUL ρ) (D.Ge e) : ℤ) -
      ∑ v, (Comb.dimCent (ULI m) (toUL ρ) (D.Gv v) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (D.Gv D.root) = (m : ℤ) ^ 2 →
    ∃ (cc cc' : D.V → UL m) (η : D.E), D.IsAdmissibleInsertion (toUL ρ) cc ∧
      D.IsAdmissibleInsertion (toUL ρ) cc' ∧ (∀ v, D.par v ≠ some η) ∧
      ¬ Function.Surjective (fun τ : D.Moduli (toUL ρ) => D.deformX (toUL ρ) cc cc' η τ)

/-! ### The family-independent assembly over `π : Ĝ ↠ G` -/

set_option maxHeartbeats 1600000 in
/-- **`CombRepThm` from choices on the OS graph, through `π : Ĝ ↠ G`.** [PSC25, §5]: the proof of
[SC25, Theorem B] carried over to `Ĝ` acting through `π`, by the criterion `combRep_of_data`. -/
theorem combRepThm_of_comap [Finite Ĝ] [Finite G] {m : ℕ} (π : Ĝ →* G)
    (hπ : Function.Surjective π) (X : CombComplex G) [Finite X.V] [Finite X.E]
    (hX : IsOSGraph X) (c₀ : Choices.{0, 0, 1, 0, 0} G X.GV) (ρ : Ĝ →* U m)
    (hsc : ∀ g ∈ π.ker, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1)
    (hconj : ∀ g : Ĝ, ∃ (v : c₀.V) (a : Ĝ), a * g * a⁻¹ ∈ (c₀.Gv v).comap π)
    (htop : Criterion.charNorm ρ ⊤ = 1)
    (hroot : Criterion.charNorm ρ ((c₀.Gv c₀.root).comap π) = 1)
    (hdeg : DegHyp π c₀ ρ) : CombRepThm G X := by
  classical
  intro K' _ _ _ ψ hK' _ hfreeE hfreeF hcount v
  haveI : Finite c₀.V := c₀.finite_V
  haveI : Finite c₀.E := c₀.finite_E
  haveI : Fintype c₀.E := Fintype.ofFinite _
  haveI : Fintype (ExtIdx ψ) := Fintype.ofFinite _
  set cc := comapChoices π hπ (extChoices ψ c₀) with hcc
  haveI iE : Fintype cc.toBrownData.E := Fintype.ofFinite (c₀.E ⊕ ExtIdx ψ)
  haveI iV : Fintype cc.toBrownData.V := Fintype.ofFinite c₀.V
  have hGv : ∀ w : c₀.V, cc.Gv w = (c₀.Gv w).comap π := fun w =>
    (comapChoices_Gv π hπ (extChoices ψ c₀) w).trans
      (congrArg (Subgroup.comap π) (extChoices_Gv ψ c₀ w))
  have hGe : ∀ e : c₀.E, cc.Ge (Sum.inl e : c₀.E ⊕ ExtIdx ψ) = (c₀.Ge e).comap π := fun e =>
    (comapChoices_Ge π hπ (extChoices ψ c₀) (Sum.inl e)).trans
      (congrArg (Subgroup.comap π) (extChoices_Ge_inl ψ c₀ e))
  have hGe' : ∀ q : ExtIdx ψ, cc.Ge (Sum.inr q : c₀.E ⊕ ExtIdx ψ) = π.ker := fun q =>
    (comapChoices_Ge π hπ (extChoices ψ c₀) (Sum.inr q)).trans
      ((congrArg (Subgroup.comap π) (extChoices_Ge_inr ψ c₀ hfreeE q)).trans
        (MonoidHom.comap_bot π))
  have hpar : ∀ w : c₀.V, cc.par w = (c₀.par w).map Sum.inl := extChoices_par ψ c₀
  have hroot' : Criterion.charNorm ρ (cc.Gv cc.root) = 1 := by
    show Criterion.charNorm ρ (cc.Gv c₀.root) = 1
    rw [hGv]; exact hroot
  -- the set `SX` of edge classes of `X`
  let SX : Finset cc.toBrownData.E :=
    (Finset.univ : Finset c₀.E).map ⟨Sum.inl, Sum.inl_injective⟩
  have hSX : ∀ e : cc.toBrownData.E, e ∈ SX ↔ ∃ e₀ : c₀.E, (Sum.inl e₀ : c₀.E ⊕ ExtIdx ψ) = e :=
    fun e => by
      simp only [SX, Finset.mem_map, Finset.mem_univ, true_and]
      exact Iff.rfl
  -- dimensions
  let f : cc.toBrownData.E → ℤ := fun e =>
    (Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Ge e) : ℤ)
  have hgauge := BrownData.dimModuliGauge cc.toBrownData (ULI m) (toUL ρ)
  have hms := Criterion.finrank_moduli_sub_gauge K' hK' hfreeF π hπ cc ρ hsc htop hroot'
  have htotal : ∑ e, f e - ∑ w, (Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Gv w) : ℤ) +
      Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Gv cc.toBrownData.root) =
      Nat.card (orbitRel.Quotient G K'.F) * (m ^ 2 : ℕ) := by
    rw [← hgauge]; exact hms
  have hsplit : ∑ e, f e = ∑ e : c₀.E, f (Sum.inl e) + ∑ q : ExtIdx ψ, f (Sum.inr q) := by
    have h := Fintype.sum_sum_type (fun e : c₀.E ⊕ ExtIdx ψ => f e)
    refine Eq.trans ?_ h
    exact Fintype.sum_equiv (ι := cc.toBrownData.E) (κ := c₀.E ⊕ ExtIdx ψ) (Equiv.refl _) f
      (fun e => f e) (fun _ => rfl)
  have hker : Comb.dimCent (ULI m) (toUL ρ) π.ker = m ^ 2 := dimCent_UL_of_scalar ρ π.ker hsc
  have hfreeSum : ∑ q : ExtIdx ψ, f (Sum.inr q) = Nat.card (ExtIdx ψ) * (m : ℤ) ^ 2 := by
    have : ∀ q : ExtIdx ψ, f (Sum.inr q) = (m : ℤ) ^ 2 := by
      intro q
      show (Comb.dimCent (ULI m) (toUL ρ) (cc.Ge (Sum.inr q : c₀.E ⊕ ExtIdx ψ)) : ℤ) = _
      rw [hGe' q, hker]
      push_cast; ring
    rw [Finset.sum_congr rfl fun q _ => this q, Finset.sum_const, Finset.card_univ,
      ← Nat.card_eq_fintype_card, nsmul_eq_mul]
  have hXsum : ∑ e ∈ SX, f e = ∑ e : c₀.E, f (Sum.inl e) := Finset.sum_map _ _ _
  -- counting: `#F'/G = #(new edge classes) + 1`
  have hcnt : (Nat.card (orbitRel.Quotient G K'.F) : ℤ) = Nat.card (ExtIdx ψ) + 1 := by
    have ha := card_nonTree_of_combRep ψ hX hcount (extChoices ψ c₀)
    have hb := (extChoices ψ c₀).card_nonTree
    have hc : Nat.card (extChoices ψ c₀).E = Nat.card c₀.E + Nat.card (ExtIdx ψ) :=
      Nat.card_sum
    have hd : Nat.card (extChoices ψ c₀).V = Nat.card c₀.V := rfl
    have he := c₀.card_nonTree
    have hf : (Nat.card {e : c₀.E // ∀ w, c₀.par w ≠ some e} : ℤ) = 1 := by
      rw [c₀.card_nonTree_orbits, hX.orbits]; ring
    rw [← ha, hb, hc, hd]
    push_cast
    linarith
  have hdim : ∑ e ∈ SX, f e -
      ∑ w, (Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Gv w) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (cc.toBrownData.Gv cc.toBrownData.root) = (m : ℤ) ^ 2 := by
    rw [hXsum]
    rw [hsplit, hfreeSum] at htotal
    push_cast at htotal
    linear_combination htotal + (m : ℤ) ^ 2 * hcnt
  have hdeg' := hdeg cc.toBrownData (Equiv.refl c₀.V) Sum.inl SX Sum.inl_injective hSX rfl
    (fun w => hpar w) (fun _ => rfl) (fun _ => rfl) hGv hGe hdim
  have hyp : Criterion.CriterionHyp cc ρ := by
    refine ⟨fun g => ?_, htop, hroot', hdeg'⟩
    obtain ⟨w, a, h⟩ := hconj g
    exact ⟨w, a, by rw [hGv]; exact h⟩
  obtain ⟨ρ', hρ'⟩ := Criterion.combRep_of_data π hπ K' hK' hfreeF cc ρ hsc hyp v
  exact ⟨m, ρ', hρ'⟩

end

end CDCompact.AssembleCCore
