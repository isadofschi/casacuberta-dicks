/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Comap
import CDCompact.Shared.AlgebraicTopology.CombComplex.OrbitEuler
import CDCompact.Shared.GroupTheory.GroupAction.Orbit
import CDCompact.CD.Presentation.Pi1Bridge
import CDCompact.CD.Presentation.ChoicesExt
import CDCompact.CD.RegularPoint.LinCombMulti
import CDCompact.CD.RegularPoint.RegularPointMulti
import CDCompact.CD.Lie.CentralizerU
import CDCompact.CD.Dimension.FixedDim
import CDCompact.Shared.Geometry.Lie.LieAlgCentralizer
import TauCeti.Algebra.BigOperators.Finprod
import TauCeti.RepresentationTheory.Quotient

/-!
# The criterion, part A: bookkeeping and the regular point

* `card_nonTree_eq`: for choices on `K.comap π` (`K` finite acyclic, `π` onto), the number of
  non-tree edge indices is the number of `G`-orbits of 2-cells (`χ(K/G) = 1`,
  `CombComplex.Acyclic.card_orbits_sub_add_eq_one`).
* `adRepG`: `Ad ∘ ρ` descended along `π` (TauCeti `Representation.ofSurjective`).
* `adRep_toUL_eq_one_of_scalar`: `Ad ∘ ρ` is trivial on elements acting by scalars.
* `regularPoint_of_presentation`: `𝟙` is a regular point of
  `τ ↦ (ρ_τ(w_j))_j` on the moduli of `K.comap π`, `w_j = (wd j).iClosed` the closed edge words of a
  Brown presentation.

## Source

`adRep_toUL_eq_one_of_scalar` and `adRepG` are [PSC25, Prop. 6.2] (`Ad ∘ ρ(z) = 1`) for any
`ρ` scalar on `ker π`. The Lean proof `regularPoint_of_presentation` replaces [SC25, Lemma 9.1,
Props. 9.2–9.3] and [PSC25, Lemmas 6.1, 6.3]. `card_nonTree_eq` (`#{non-tree edges} = #F/G`) is
the count that [SC25] reads off the shape of `XOS_k(G)`.
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

open MulAction IsGGraph CDCompact.Comb CDCompact.Comb.CombComplex TauCeti

namespace CDCompact.Criterion

/-! ### Shortcut instances on `ULModel m`

Without these, elaborating `ModelWithCorners.pi fun _ : Fin k => ULI m` (and `ModelPi` of it)
runs the instance search through `LeftInvariantDerivation` and fails. They unfold (instance
reducibility) to the instances used in `ULI m`. Activate with `open scoped CDCompact.Criterion`. -/

noncomputable section
namespace ULShortcut
scoped instance instNACG (m : ℕ) : NormedAddCommGroup (ULModel m) := inferInstance
scoped instance instNS (m : ℕ) : NormedSpace ℝ (ULModel m) := inferInstance
scoped instance instFD (m : ℕ) : FiniteDimensional ℝ (ULModel m) := inferInstance
scoped instance instTS (m : ℕ) : TopologicalSpace (ULModel m) := inferInstance
scoped instance instACG (m : ℕ) : AddCommGroup (ULModel m) := inferInstance
scoped instance instMod (m : ℕ) : Module ℝ (ULModel m) := inferInstance
scoped instance instSNACG (m : ℕ) : SeminormedAddCommGroup (ULModel m) := inferInstance
end ULShortcut
end

open scoped ULShortcut

noncomputable section

set_option synthInstance.maxHeartbeats 400000

variable {Ĝ G : Type} [Group Ĝ] [Group G]

/-! ### Counting -/

/-- **Number of non-tree edge indices = number of 2-cell orbits.** -/
theorem card_nonTree_eq [Finite G] (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F]
    (hK : K.Acyclic) (π : Ĝ →* G) (hπ : Function.Surjective π)
    (c : Choices.{0, 0, 1, 0, 0} Ĝ (K.comap π).GV) :
    Nat.card {e : c.E // ∀ v, c.par v ≠ some e} = Nat.card (orbitRel.Quotient G K.F) := by
  have h1 := c.card_nonTree_orbits
  rw [card_orbits_comap_E K π hπ, card_orbits_comap_V K π hπ] at h1
  have h2 := hK.card_orbits_sub_add_eq_one
  have : (Nat.card {e : c.E // ∀ v, c.par v ≠ some e} : ℤ) =
      Nat.card (orbitRel.Quotient G K.F) := by rw [h1]; linarith
  exact_mod_cast this

/-- Covering and injectivity of orbit representatives pass to `K.comap π`. -/
lemma hcov_comap (K : CombComplex G) (π : Ĝ →* G) (hπ : Function.Surjective π) {J : Type}
    (σ : J → K.F) (hcov : ∀ f : K.F, ∃ (j : J) (g : G), g • σ j = f) :
    ∀ f : (K.comap π).F, ∃ (j : J) (g : Ĝ), g • (show (K.comap π).F from σ j) = f := by
  intro f
  obtain ⟨j, g, hg⟩ := hcov f
  obtain ⟨g', rfl⟩ := hπ g
  exact ⟨j, g', hg⟩

/-! ### `Ad` of scalars -/

variable {m : ℕ}

lemma toUL_central_of_scalar (ρ : Ĝ →* U m) (g : Ĝ)
    (hsc : ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1) (x : UL m) :
    toUL ρ g * x = x * toUL ρ g := by
  obtain ⟨z, hz⟩ := hsc
  apply Subtype.ext; apply Units.ext
  show (ρ g : Matrix (Fin m) (Fin m) ℂ) * ((x : GLm m) : Matrix (Fin m) (Fin m) ℂ) =
    ((x : GLm m) : Matrix (Fin m) (Fin m) ℂ) * (ρ g : Matrix (Fin m) (Fin m) ℂ)
  rw [hz, Matrix.smul_mul, Matrix.mul_smul, mul_one, one_mul]

/-- [PSC25, Prop. 6.2], for any element acting by a scalar: `Ad ∘ ρ` is trivial on it. -/
lemma adRep_toUL_eq_one_of_scalar (ρ : Ĝ →* U m) (g : Ĝ)
    (hsc : ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1) :
    adRep (ULI m) (toUL ρ) g = 1 := by
  apply LinearMap.ext
  intro v
  have hfun : (fun h : UL m => toUL ρ g * h * (toUL ρ g)⁻¹) = fun h => h := by
    funext x; rw [toUL_central_of_scalar ρ g hsc x, mul_inv_cancel_right]
  show (Ad (ULI m) (toUL ρ g)) v = v
  unfold Ad
  rw [hfun]
  exact congrArg (fun f : ULModel m →L[ℝ] ULModel m => f v)
    (mfderiv_id (I := ULI m) (M := UL m) (x := 1))

/-- `Ad ∘ ρ` is trivial on `ker π` when `ρ` is scalar there. -/
lemma isTrivial_adRep_comp_ker (π : Ĝ →* G) (ρ : Ĝ →* U m)
    (hsc : ∀ g ∈ π.ker, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1) :
    Representation.IsTrivial ((adRep (ULI m) (toUL ρ)).comp π.ker.subtype) :=
  ⟨fun g => adRep_toUL_eq_one_of_scalar ρ g (hsc g g.2)⟩

/-- The adjoint representation of `G` on `𝔲(m)` induced by `ρ` (scalar on `ker π`), through
TauCeti `Representation.ofSurjective`. Since `Ad ∘ ρ` is trivial on `ker π`
([PSC25, Prop. 6.2]), the fixed-point decomposition is done over `G`. -/
def adRepG (π : Ĝ →* G) (hπ : Function.Surjective π) (ρ : Ĝ →* U m)
    (hsc : ∀ g ∈ π.ker, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1) :
    Representation ℝ G (ULModel m) :=
  haveI := isTrivial_adRep_comp_ker π ρ hsc
  (adRep (ULI m) (toUL ρ)).ofSurjective π hπ

lemma adRepG_apply (π : Ĝ →* G) (hπ : Function.Surjective π) (ρ : Ĝ →* U m)
    (hsc : ∀ g ∈ π.ker, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1) (g : Ĝ) :
    adRepG π hπ ρ hsc (π g) = adRep (ULI m) (toUL ρ) g :=
  haveI := isTrivial_adRep_comp_ker π ρ hsc
  (adRep (ULI m) (toUL ρ)).ofSurjective_apply π hπ g

/-! ### The regular point -/

set_option maxHeartbeats 800000 in
/-- **`𝟙` is a regular point of the word map of a Brown presentation.** This replaces
[SC25, Lemma 9.1, Props. 9.2–9.3] and [PSC25, Lemmas 6.1, 6.3] in the Lean proof. `K` is a finite
acyclic `G`-complex with free 2-cells, `σ` enumerates the 2-cell orbits, `c` are Brown choices for
`K.comap π`, and `wd` are closed edge words satisfying the step–walk identity of
`exists_brown_presentation` (clause 4). -/
theorem regularPoint_of_presentation [Finite Ĝ] [Finite G] (K : CombComplex G)
    [Finite K.V] [Finite K.E] [Finite K.F] (hK : K.Acyclic)
    (hfree : ∀ f : K.F, stabilizer G f = ⊥)
    (π : Ĝ →* G) (hπ : Function.Surjective π)
    (c : Choices.{0, 0, 1, 0, 0} Ĝ (K.comap π).GV)
    [Fintype c.toBrownData.E] [Fintype c.toBrownData.V]
    (ρ : Ĝ →* U m) (hsc : ∀ g ∈ π.ker, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1)
    {k : ℕ} (σ : Fin k → K.F)
    (hcov : ∀ f : K.F, ∃ (j : Fin k) (g : G), g • σ j = f)
    (hinj : ∀ (i j : Fin k) (g : G), g • σ i = σ j → i = j)
    (wd : Fin k → Choices.Word c c.basepoint)
    (hstep : ∀ (A : Type) [AddCommGroup A] (act : Ĝ → A →+ A) (X : (K.comap π).E → A),
        (∀ (g : Ĝ) (e : (K.comap π).E), X (g • e) = act g (X e)) → ∀ j,
          ((wd j).steps.map fun st =>
              st.zsign • act st.elt (X (GV.edgeVal (K.comap π) (c.erep st.edge)))).sum =
            (((K.comap π).walk (σ j)).map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1).sum) :
    IsRegularPoint (BrownData.moduliModel c.toBrownData (ULI m) (toUL ρ))
      (ModelWithCorners.pi fun _ : Fin k => ULI m)
      (fun τ : c.toBrownData.Moduli (toUL ρ) => fun j =>
        c.toBrownData.repr (toUL ρ) τ (wd j).iClosed) 1 := by
  refine c.regularPointOfWords' (ULI m) (toUL ρ) inferInstance wd
    fun Z => ?_
  obtain ⟨X, hXeq, -, hXsum⟩ := fixedPointDecompositionMulti K hK hfree σ hcov hinj
    (adRepG π hπ ρ hsc) Z
  -- `X` is `Ĝ`-equivariant for `Ad ∘ ρ`
  have hXeq' : ∀ (g : Ĝ) (e : (K.comap π).E),
      X (g • e) = adRep (ULI m) (toUL ρ) g (X e) := by
    intro g e
    have h1 := hXeq (π g) e
    rw [adRepG_apply] at h1
    exact h1
  refine ⟨fun e => X (GV.edgeVal (K.comap π) (c.erep e)), fun e => ?_, fun j => ?_⟩
  · -- fixed by the edge group
    rw [Comb.fixedSub, Submodule.mem_iInf]
    intro h
    rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]
    have hst : (h : Ĝ) ∈ stabilizer Ĝ (GV.edgeVal (K.comap π) (c.erep e)) := by
      have := GV.stabilizer_edges (K := K.comap π) (c.erep e)
      have h2 : (h : Ĝ) ∈ stabilizer Ĝ (c.erep e) := h.2
      rw [this] at h2
      exact h2
    have := hXeq' h (GV.edgeVal (K.comap π) (c.erep e))
    rw [mem_stabilizer_iff.1 hst] at this
    exact this.symm
  · have h1 := hstep (ULModel m) (fun g => (adRep (ULI m) (toUL ρ) g).toAddMonoidHom) X hXeq' j
    have e1 : ((wd j).steps.map fun st =>
          st.sign • adRep (ULI m) (toUL ρ) st.elt
            (X (GV.edgeVal (K.comap π) (c.erep st.edge)))) =
        ((wd j).steps.map fun st =>
          st.zsign • (adRep (ULI m) (toUL ρ) st.elt).toAddMonoidHom
            (X (GV.edgeVal (K.comap π) (c.erep st.edge)))) :=
      List.map_congr_left fun st _ => Step_sign_smul c st _
    refine (congrArg List.sum e1).trans (h1.trans ?_)
    have h2 := hXsum j
    have e2 : (((K.comap π).walk (σ j)).map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1) =
        ((K.walk (σ j)).map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1) := rfl
    rw [e2]
    exact h2

end

end CDCompact.Criterion
