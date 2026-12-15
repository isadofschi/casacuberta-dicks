/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Brown.Inverse
import CDCompact.Cited.Brown.EdgePath

/-!
# The two maps of Brown's sequence, characterized

Brown's short exact sequence `1 → π₁(X₁, v₀) →ⁱ Γ →^φ G → 1` (`brown_exact_sequence_pres`) is
used in [SC25] and [PSC25] through explicit properties of the two maps.  This file proves them, with
`Γ` the group *presented* by Brown's data (`c.toBrownData.Γ`).

## `φ : Γ → G`
* `BrownData.φ_x`, `BrownData.φ_ι` (in `Cited/Brown/Presentation.lean`): `φ(x_e) = g_e`, and `φ`
  is the
  inclusion on each `G_v`;
* `BrownData.φ_unique`: these two properties determine `φ`.

## `i : π₁(X₁, v₀) → Γ`
* (I1) `iPres_word`: **Brown's edge-path formula.**  For a closed edge word `ω`,
  `i(ω⁻¹) = ι_{v₀}(h₁) x_{e₁}^{ε₁} ⋯ ι(hₙ) x_{eₙ}^{εₙ} ι_{v₀}(g₁⋯gₙ)⁻¹` (`Word.iClosed`).  The
  inversion is the composition convention of `EndHom` (see `Brown/EdgePath.lean`).
* (I2) `exists_word`: every closed edge path is the path of a closed edge word, so
* (I3) `iPres_unique`: the formula (I1) determines `i`.
* (I4) `iPres_translate`: **equivariance**.  Conjugating `i(p)` in `Γ` by the element with
  components `(a, q)` (`a ∈ G`, `q` a path from `a • v₀` to `v₀`) gives `i` of the loop
  `q⁻¹ · (a • p) · q` (`translate a q p`); and every element of `Γ` has such components, with
  `φ = a` (`exists_eq_psi_gammaMk`).
* (I5) `iEquivKer`: `i` is an isomorphism onto `N = ker φ`.
-/

universe u v w s t

open CategoryTheory Quiver

/-! ### `φ` -/

set_option backward.isDefEq.respectTransparency false

namespace BrownData

variable {G : Type*} [Group G] (D : BrownData G)

/-- **`φ` is determined by `φ(x_e) = g_e` and `φ ∘ ι_v = inclusion`.** -/
theorem φ_unique (f : D.Γ →* G) (hx : ∀ e, f (D.x e) = D.g e)
    (hι : ∀ (v : D.V) (a : D.Gv v), f (D.ι v a) = (a : G)) : f = D.φ :=
  D.hom_ext (fun e => by rw [hx, D.φ_x]) (fun v a => by rw [hι, D.φ_ι])

end BrownData

namespace IsGGraph

variable {G : Type u} {V : Type v} [Group G] [Quiver.{w} V]
  [MulAction G V] [MulAction G (Edges V)] [IsGGraph G V]

/-! ### Translating a loop -/

/-- The loop `a • p`, carried back to `v₀` along `q : a • v₀ ⟶ v₀`. -/
def translate {v₀ : V} (a : G) (q : vertex (a • v₀) ⟶ vertex v₀) (p : pi1 (V := V) v₀) :
    pi1 (V := V) v₀ :=
  (Groupoid.inv q ≫ pathSMul a (p : vertex v₀ ⟶ vertex v₀) ≫ q : vertex v₀ ⟶ vertex v₀)

/-- In `Γ_top`: `i(translate a q p) · (a, q) = (a, q) · i(p)`. -/
theorem iTop_translate_mul {v₀ : V} (a : G) (q : vertex (a • v₀) ⟶ vertex v₀)
    (p : pi1 (V := V) v₀) :
    iTop (G := G) v₀ (translate a q p) * gammaMk a q = gammaMk a q * iTop v₀ p := by
  rw [iTop_eq_gammaMk, iTop_eq_gammaMk, gammaMk_mul, gammaMk_mul]
  refine gammaMk_eq (by rw [one_mul, mul_one]) ?_
  simp only [translate, pathSMul_one, pathSMul_comp, pathSMul_eqToHom, Category.assoc,
    eqToHom_trans_assoc]
  simp [← Category.assoc]

/-- **Conjugation in `Γ_top` translates loops.** -/
theorem iTop_translate {v₀ : V} (a : G) (q : vertex (a • v₀) ⟶ vertex v₀)
    (p : pi1 (V := V) v₀) :
    iTop (G := G) v₀ (translate a q p) = gammaMk a q * iTop v₀ p * (gammaMk a q)⁻¹ := by
  rw [← iTop_translate_mul, mul_inv_cancel_right]

namespace Choices

variable {X : Type v} [Quiver.{w} X] [MulAction G X] [MulAction G (Edges X)] [IsGGraph G X]
variable (c : Choices.{u, v, w, s, t} G X)

/-! ### `φ` on `Γ_top` versus `φ` on `Γ` -/

theorem φ_psi (γ : Gamma (G := G) c.basepoint) : c.toBrownData.φ (c.psi γ) = phiTop c.basepoint γ := by
  rw [← c.phiTop_comp_compare, MonoidHom.comp_apply, c.compare_psi]

/-- **Every element of `Γ` has components `(a, q)`**, with `a = φ(γ)`. -/
theorem exists_eq_psi_gammaMk (γ : c.toBrownData.Γ) :
    ∃ (a : G) (q : vertex (a • c.basepoint) ⟶ vertex c.basepoint),
      γ = c.psi (gammaMk a q) ∧ c.toBrownData.φ γ = a := by
  obtain ⟨a, q, hq⟩ := gammaMk_surjective (c.compare γ)
  refine ⟨a, q, ?_, ?_⟩
  · rw [← hq, c.psi_compare]
  · rw [← c.psi_compare γ, hq, φ_psi, phiTop_gammaMk]

/-- (I4) **Equivariance of `i`**: conjugation by the element with components `(a, q)` is
translation of loops by `a`, tethered along `q`. -/
theorem iPres_translate (a : G) (q : vertex (a • c.basepoint) ⟶ vertex c.basepoint)
    (p : pi1 (V := X) c.basepoint) :
    c.iPres (translate a q p) =
      c.psi (gammaMk a q) * c.iPres p * (c.psi (gammaMk a q))⁻¹ := by
  simp only [iPres, MonoidHom.comp_apply, iTop_translate, map_mul, map_inv]

/-- (I4), as a closure property: conjugates of `i(p)` are `i` of translates of `p`. -/
theorem conj_iPres (γ : c.toBrownData.Γ) (p : pi1 (V := X) c.basepoint) :
    ∃ (a : G) (q : vertex (a • c.basepoint) ⟶ vertex c.basepoint),
      c.toBrownData.φ γ = a ∧ γ * c.iPres p * γ⁻¹ = c.iPres (translate a q p) := by
  obtain ⟨a, q, rfl, ha⟩ := c.exists_eq_psi_gammaMk γ
  exact ⟨a, q, ha, (c.iPres_translate a q p).symm⟩

/-! ### (I1) Brown's formula -/

/-- (I1) **Brown's edge-path formula**: `i` of a closed edge word (inverted, by the composition
convention) is Brown's product `Word.iClosed`. -/
theorem iPres_word (wd : Word c c.basepoint) :
    c.iPres ((wd.hom : pi1 (V := X) c.basepoint))⁻¹ = wd.iClosed := by
  apply c.compare_injective
  rw [compare_iPres, Word.compare_iClosed']

/-! ### (I2) Words exhaust the edge paths -/

namespace Word

variable {c}

/-- Transport a word along an equality of endpoints. -/
def cast {x y : X} (wd : Word c x) (h : x = y) : Word c y := h ▸ wd

theorem hom_cast {x y : X} (wd : Word c x) (h : x = y) :
    (wd.cast h).hom = wd.hom ≫ eqToHom (congrArg vertex h) := by
  subst h
  simp [cast]

end Word

/-- Every edge, in either direction, is the path of a step, up to naming its endpoints. -/
theorem exists_step {y z : X} (f : y ⟶ z) :
    ∃ (st : Step c) (hs : st.srcVertex = y) (ht : st.tgtVertex = z),
      edgeToHom f = eqToHom (congrArg vertex hs).symm ≫ st.hom ≫ eqToHom (congrArg vertex ht) ∧
      ∃ (st' : Step c) (hs' : st'.srcVertex = z) (ht' : st'.tgtVertex = y),
      Groupoid.inv (edgeToHom f) =
        eqToHom (congrArg vertex hs').symm ≫ st'.hom ≫ eqToHom (congrArg vertex ht') := by
  obtain ⟨i, a, hia⟩ := c.erep_exists (Edges.mk f)
  have hx : a • c.vrep (c.src i) = y := by
    have := congrArg Edges.src hia
    simpa [c.erep_src i] using this.symm
  have hy : (a * c.g i) • c.vrep (c.tgt i) = z := by
    have := congrArg Edges.tgt hia
    rw [Edges.tgt_mk, smul_tgt, c.erep_tgt i, ← mul_smul] at this
    exact this.symm
  have hy' : a • (c.g i • c.vrep (c.tgt i)) = z := by rw [← mul_smul]; exact hy
  have hf := c.edgeToHom_eq_pathSMul_edgeHom f hia hx hy'
  have hfwd : edgeToHom f = eqToHom (congrArg vertex hx).symm ≫ (Step.fwd a i : Step c).hom ≫
      eqToHom (congrArg vertex hy) := by
    rw [hf]
    simp only [Step.hom, edgeStepHom, Category.assoc, eqToHom_trans]
  refine ⟨.fwd a i, hx, hy, hfwd, .bwd a i, hy, hx, ?_⟩
  rw [hfwd]
  simp [Step.hom]

/-- (I2) **Every edge path from `v₀` is the path of an edge word.** -/
theorem exists_word {y : X} (p : vertex c.basepoint ⟶ vertex y) :
    ∃ wd : Word c y, wd.hom = p := by
  have key : ∀ {x y : X} (p : (FreeGroupoid.of X).obj x ⟶ (FreeGroupoid.of X).obj y)
      (h : x = c.basepoint), ∃ wd : Word c y, wd.hom = eqToHom (congrArg vertex h.symm) ≫ p := by
    intro x y p
    induction p using Quiver.FreeGroupoid.induction_on with
    | nil x =>
      intro h
      subst h
      exact ⟨.nil, by simp [Word.hom]⟩
    | pos p f ih =>
      intro h
      obtain ⟨wd, hwd⟩ := ih h
      obtain ⟨st, hs, ht, hst, -⟩ := c.exists_step f
      refine ⟨(Word.cons wd st hs).cast ht, ?_⟩
      rw [Word.hom_cast, Word.hom, hwd,
        show (FreeGroupoid.of X).map f = edgeToHom f from rfl, hst]
      simp
    | neg p f ih =>
      intro h
      obtain ⟨wd, hwd⟩ := ih h
      obtain ⟨-, -, -, -, st, hs, ht, hst⟩ := c.exists_step f
      refine ⟨(Word.cons wd st hs).cast ht, ?_⟩
      rw [Word.hom_cast, Word.hom, hwd,
        show Groupoid.inv ((FreeGroupoid.of X).map f) = Groupoid.inv (edgeToHom f) from rfl, hst]
      simp
  simpa using key p rfl

/-- (I3) **Brown's formula determines `i`.** -/
theorem iPres_unique (f : pi1 (V := X) c.basepoint →* c.toBrownData.Γ)
    (hf : ∀ wd : Word c c.basepoint, f ((wd.hom : pi1 (V := X) c.basepoint))⁻¹ = wd.iClosed) :
    f = c.iPres := by
  ext p
  obtain ⟨wd, hwd⟩ := c.exists_word ((p⁻¹ : pi1 (V := X) c.basepoint) :
    vertex c.basepoint ⟶ vertex c.basepoint)
  have hp : p = ((wd.hom : pi1 (V := X) c.basepoint))⁻¹ := by
    rw [show (wd.hom : pi1 (V := X) c.basepoint) = p⁻¹ from hwd, inv_inv]
  rw [hp, hf, c.iPres_word]

/-! ### (I5) `i` is an isomorphism onto `N = ker φ` -/

/-- (I5) **`π₁(X₁, v₀) ≅ N = ker φ`**, via `i`. -/
noncomputable def iEquivKer : pi1 (V := X) c.basepoint ≃* c.toBrownData.φ.ker :=
  (MonoidHom.ofInjective c.iPres_injective).trans
    (MulEquiv.subgroupCongr c.range_iPres_eq_ker_φ)

@[simp] theorem iEquivKer_apply (p : pi1 (V := X) c.basepoint) :
    (c.iEquivKer p : c.toBrownData.Γ) = c.iPres p := by
  simp [iEquivKer, MonoidHom.ofInjective_apply]

end Choices

end IsGGraph
