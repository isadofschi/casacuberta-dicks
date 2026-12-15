/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Criterion.CriterionB
import CDCompact.CD.Degree.DegZero
import CDCompact.CD.Moduli.Orient
import CDCompact.CD.Degree.GoodRepCore
import CDCompact.CD.Presentation.Consequences

/-!
# The criterion `combRep_of_data` ([SC25, Thm. 11.1 and proof of Theorem B])

The argument of [SC25, §11], in the generality that [PSC25, §5–§6] needs: the group `Ĝ` acts on the
complex through a surjection `π : Ĝ ↠ G`, and the 2-cells have stabilizer `ker π`. [SC25] is the
case `π = id`; [PSC25] applies it with `Ĝ = SL₂(q)`, `G = PSL₂(q)`.

Let `π : Ĝ ↠ G` be a surjection of finite groups, `K` a finite acyclic `G`-2-complex with free
2-cells, `c` Brown choices for `K.comap π`, and `ρ : Ĝ → U(m)` scalar on `ker π`. If

* (U1) every element of `Ĝ` is conjugate into a vertex group,
* (U2) `⟨χ, χ⟩_Ĝ = 1` and `⟨χ|, χ|⟩_{Ĝ_{v₀}} = 1`,
* (D) for some admissible insertions `cc, cc'` and some non-tree edge `η` the deformed edge map
  `deformX cc cc' η` is not onto,

(bundled as `CriterionHyp c ρ`), then `π₁(K, v)` has a nontrivial representation in `U(m)` for
every vertex `v` (the quotient manifold theorem and the degree clauses are used as proved in
`Shared/Geometry/Manifold/`).

Proof: regular point, `regularPoint_of_presentation` + `regularPointWWbar`; dimension,
`finrank_moduli_sub_gauge`; orientations from `Orient.lean`; degree, `degZeroW_of_insertions`;
conclusion, `goodRepresentationCore`, `universalIsUnique_UL`, `exists_ne_one_of_repr`, and the
`π₁` bridge.

## Source

[SC25, Thm. 11.1 and proof of Theorem B], stated in the setting of [PSC25]: `Ĝ` acts through a
surjection `π : Ĝ ↠ G` and `ρ` is scalar on `ker π`. [SC25] is the case `π = id`; [PSC25, §5–§7]
is the case `Ĝ = SL₂(q)`. The Lean statement covers both with a single statement.
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
  CDCompact.Criterion.ULShortcut
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

open MulAction IsGGraph CDCompact.Comb CDCompact.Comb.CombComplex TauCeti CategoryTheory

namespace CDCompact.Criterion

noncomputable section

set_option synthInstance.maxHeartbeats 400000

variable {Ĝ G : Type} [Group Ĝ] [Group G] {m : ℕ}

/-- **The group-specific hypotheses of the criterion**, for Brown choices `c` on a `Ĝ`-graph and
`ρ : Ĝ → U(m)`:

* `conj` (U1): every element of `Ĝ` is conjugate into a vertex group `c.Gv v`;
* `charNorm_top`, `charNorm_root` (U2): `ρ` is irreducible on `Ĝ` and on the root vertex group,
  as `⟨χ, χ⟩ = 1` (`charNorm`);
* `degree` (D): admissible insertions `cc`, `cc'` (for `ρL = toUL ρ`) and a non-tree edge index `η`
  such that `τ ↦ deformX ρL cc cc' η τ` is not onto. -/
structure CriterionHyp {X : Type} [Quiver.{1} X] [MulAction Ĝ X] [MulAction Ĝ (Quiver.Edges X)]
    [IsGGraph Ĝ X] (c : Choices.{0, 0, 1, 0, 0} Ĝ X) (ρ : Ĝ →* U m) : Prop where
  conj : ∀ g : Ĝ, ∃ (v : c.V) (a : Ĝ), a * g * a⁻¹ ∈ c.Gv v
  charNorm_top : charNorm ρ ⊤ = 1
  charNorm_root : charNorm ρ (c.Gv c.root) = 1
  degree : ∃ (cc cc' : c.toBrownData.V → UL m) (η : c.E),
    c.toBrownData.IsAdmissibleInsertion (toUL ρ) cc ∧
    c.toBrownData.IsAdmissibleInsertion (toUL ρ) cc' ∧
    (∀ v, c.par v ≠ some η) ∧
    ¬ Function.Surjective
      (fun τ : c.toBrownData.Moduli (toUL ρ) => c.toBrownData.deformX (toUL ρ) cc cc' η τ)

/-- `π₁` of `K.comap π` is `π₁` of `K`. -/
def pi1ComapEquiv (K : CombComplex G) (π : Ĝ →* G) (v : K.V) :
    (K.comap π).pi1 v ≃* K.pi1 v :=
  quotEquivOfImage (MulEquiv.refl (graphPi1 K v)) (by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      rw [← relSet_comap K π v]
      exact hy
    · intro hx
      rw [← relSet_comap K π v] at hx
      exact ⟨x, hx, rfl⟩)

lemma ofUL_ne_one {H : Type} [Group H] {f : H →* UL m} (hf : f ≠ 1) : ofUL f ≠ 1 := by
  intro h
  apply hf
  rw [← toUL_ofUL f, h]
  ext g
  simp

set_option maxHeartbeats 1600000 in
/-- **The criterion.** For `π = id` this is [SC25, Thm. 11.1 and proof of Theorem B]; for
`Ĝ = SL₂(q)`, `G = PSL₂(q)` it is the argument of [PSC25, §5–§7] for Theorem C. The Lean
statement is a single statement over a surjection `π : Ĝ ↠ G`. -/
theorem combRep_of_data [Finite Ĝ] [Finite G] (π : Ĝ →* G) (hπ : Function.Surjective π)
    (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F] (hK : K.Acyclic)
    (hfree : ∀ f : K.F, stabilizer G f = ⊥)
    (c : Choices.{0, 0, 1, 0, 0} Ĝ (K.comap π).GV) (ρ : Ĝ →* U m)
    (hsc : ∀ g ∈ π.ker, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1)
    (hyp : CriterionHyp c ρ) :
    ∀ v : K.V, ∃ ρ' : K.pi1 v →* U m, ρ' ≠ 1 := by
  classical
  haveI iE : Fintype c.E := @Fintype.ofFinite _ c.finite_E
  haveI iV : Fintype c.V := @Fintype.ofFinite _ c.finite_V
  haveI : Fintype c.toBrownData.E := iE
  haveI : Fintype c.toBrownData.V := iV
  obtain ⟨cc, cc', η, hc, hc', hη, hns⟩ := hyp.degree
  -- (a) bookkeeping
  obtain ⟨σ, hcov, hinj⟩ := MulAction.exists_fin_orbit_reps (G := G) K.F
  have hk := card_nonTree_eq K hK π hπ c
  let eY : {e : c.E // ∀ v, c.par v ≠ some e} ≃ Fin (Nat.card (orbitRel.Quotient G K.F)) :=
    Finite.equivFinOfCardEq hk
  let y : Fin (Nat.card (orbitRel.Quotient G K.F)) → c.toBrownData.E := fun j => (eY.symm j).1
  have hy : ∀ e, e ∉ c.toBrownData.T → ∃ j, y j = e := by
    intro e he
    have he' : ∀ v, c.par v ≠ some e := fun v hv => he ⟨v, hv⟩
    refine ⟨eY ⟨e, he'⟩, ?_⟩
    exact congrArg Subtype.val (Equiv.symm_apply_apply eY ⟨e, he'⟩)
  have hns' : ∃ j₀, ¬ Function.Surjective
      (fun τ : c.toBrownData.Moduli (toUL ρ) => c.toBrownData.deformX (toUL ρ) cc cc' (y j₀) τ) :=
    ⟨eY ⟨η, hη⟩, by
      show ¬ Function.Surjective (fun τ : c.toBrownData.Moduli (toUL ρ) =>
        c.toBrownData.deformX (toUL ρ) cc cc' (eY.symm (eY ⟨η, hη⟩)).1 τ)
      rw [Equiv.symm_apply_apply]
      exact hns⟩
  -- the Brown presentation
  obtain ⟨wd, om, -, hiP, hiso, hstep⟩ := exists_brown_presentation (K.comap π) hK c σ
    (hcov_comap K π hπ σ hcov)
  let w : Fin (Nat.card (orbitRel.Quotient G K.F)) → c.toBrownData.Γ := fun j => (wd j).iClosed
  have hw : ∀ j, w j ∈ c.toBrownData.φ.ker := by
    intro j
    rw [← c.range_iPres_eq_ker_φ]
    refine ⟨(om j)⁻¹, ?_⟩
    rw [map_inv, hiP j, inv_inv]
  -- (b) dimensions
  set n := Nat.card (orbitRel.Quotient G K.F) * m ^ 2 with hn
  have hdim := finrank_moduli_sub_gauge K hK hfree π hπ c ρ hsc hyp.charNorm_top
    hyp.charNorm_root
  obtain ⟨d, -⟩ := BrownData.quotientModuli_smooth (D := c.toBrownData) (I := ULI m)
    (ρ₀ := toUL ρ)
  letI := d.chartedSpace
  haveI := d.isManifold
  have hE : Module.finrank ℝ (QuotientModel (BrownData.GaugeModel c.toBrownData (ULI m) (toUL ρ))
      (∀ e : c.toBrownData.E, BrownData.EdgeModel (ULI m) (toUL ρ) e)) = n :=
    finrank_quotientModel_eq (by rw [hdim, hn]; push_cast; ring)
  have hE' : Module.finrank ℝ (Fin (Nat.card (orbitRel.Quotient G K.F)) → ULModel m) = n :=
    finrank_pi_ULModel _
  -- orientations
  haveI hor := BrownData.orientable_moduliBar_of_connected d
    (BrownData.connectedSpace_gauge fun v => vertexCentralizer_UL_isPathConnected (toUL ρ) v)
  obtain ⟨o⟩ := nonempty_orientation_fin_of_orientable
    (I := 𝓘(ℝ, QuotientModel (BrownData.GaugeModel c.toBrownData (ULI m) (toUL ρ))
      (∀ e : c.toBrownData.E, BrownData.EdgeModel (ULI m) (toUL ρ) e)))
    (M := c.toBrownData.ModuliBar (toUL ρ)) hE
  obtain ⟨o'⟩ := nonempty_orientation_fin_of_orientable
    (I := ModelWithCorners.pi fun _ : Fin (Nat.card (orbitRel.Quotient G K.F)) => ULI m)
    (M := Fin (Nat.card (orbitRel.Quotient G K.F)) → UL m) hE'
  -- (d) degree zero
  have hdeg := BrownData.degZeroW_of_insertions c.toBrownData (ULI m) (toUL ρ) d
    (fun v => vertexCentralizer_UL_centralizer_isPathConnected (toUL ρ) v) cc cc' hc hc'
    _ n y hy hns' hE hE' o o' w
  -- (c) regular point
  have hreg := BrownData.regularPointWWbar c.toBrownData (ULI m) (toUL ρ) d _ w
    (regularPoint_of_presentation K hK hfree π hπ c ρ hsc σ hcov hinj wd hstep)
  -- uniqueness of the universal point
  have hconn : ∀ x y : (K.comap π).GV,
      Nonempty (vertex (V := (K.comap π).GV) x ⟶ vertex y) := fun x y =>
    ⟨(toGV (K.comap π)).map (hom_of_acyclic (K := K.comap π) hK x y).some⟩
  have hφ := (c.brown_exact_sequence_pres hconn).2.2
  have huniq := universalIsUnique_UL c.toBrownData ρ inferInstance hφ hyp.conj
    (scalar_of_charNorm ρ (c.Gv c.root) hyp.charNorm_root)
  -- (e) the good representation
  obtain ⟨x, -, hxw, hnu⟩ := BrownData.goodRepresentationCore c.toBrownData (ULI m) (toUL ρ)
    d _ n w hw huniq hE hE' o o' hdeg hreg
  obtain ⟨τ, rfl⟩ := Quotient.mk_surjective x
  have hτ : ∀ j, c.toBrownData.repr (toUL ρ) τ (c.iPres (om j)) = 1 := by
    intro j
    rw [hiP j, map_inv]
    have := hxw j
    rw [inv_eq_one]
    exact this
  obtain ⟨s, hs⟩ := c.exists_ne_one_of_repr om (toUL ρ) τ hτ hnu
  -- transport to `π₁(K, v)`
  intro v
  obtain ⟨e1⟩ := hiso v
  let f : K.pi1 v →* UL m :=
    (s.comp e1.toMonoidHom).comp (pi1ComapEquiv K π v).symm.toMonoidHom
  refine ⟨ofUL f, ofUL_ne_one fun hf => hs ?_⟩
  refine MonoidHom.ext fun p => ?_
  have h1 : f ((pi1ComapEquiv K π v) (e1.symm p)) = 1 := by rw [hf]; rfl
  simpa [f] using h1

end

end CDCompact.Criterion
