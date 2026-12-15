/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.Figures.CombReorient
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1Map
import CDCompact.CD.Reduction.CombBridge
import CDCompact.Shared.GroupTheory.Subgroup.MulEquiv

/-!
# Reorienting edges does not change `π₁`, and `CombRepThm` is invariant

For `R : K.ReorientData`:
* `pi1Reorient : pi1 R.reorient v ≃* pi1 K v` (`GMap`s sending a flipped edge to the inverse);
* acyclicity, fixed vertices, stabilizers, orbit counts are unchanged (re-exported);
* a reorientation of `X` extends along a `PartEmb X K' univ` to a reorientation of `K'`;
* `combRepThm_of_reorient`;
* `isOSGraph_reorient_iff`.

## Source

Auxiliary to this formalization. [SC25, Prop. 3.10] and [SC25, §6] use the figures with a
chosen orientation of the edges; this module shows that the orientation does not matter for `π₁`
or for `CombRepThm`.
It is used for both [SC25, Theorem B] and [PSC25, Theorem C].
-/

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.deprecated false
set_option linter.style.longLine false

open Set Finsupp MulAction CategoryTheory CDCompact.Smith CDCompact.Comb

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

namespace ReorientData

variable {K : CombComplex G} (R : K.ReorientData)

lemma rs_rs (p : K.E × Bool) : R.rs (R.rs p) = p := by
  rcases p with ⟨e, b⟩
  unfold rs
  by_cases h : R.P e <;> simp [h]

/-! ### The two `GMap`s -/

open Classical in
/-- `R.reorient → K`: a flipped edge goes to the inverse of the edge. -/
@[reducible] noncomputable def toG : GMap R.reorient K where
  fV := fun v => v
  fE e :=
    if h : R.P e then
      eqToHom (congrArg (vtx K) (R.src'_of h)) ≫ Groupoid.inv (edgeHom K e) ≫
        eqToHom (congrArg (vtx K) (R.tgt'_of h).symm)
    else
      eqToHom (congrArg (vtx K) (R.src'_of_not h)) ≫ edgeHom K e ≫
        eqToHom (congrArg (vtx K) (R.tgt'_of_not h).symm)

open Classical in
/-- `K → R.reorient`. -/
@[reducible] noncomputable def ofG : GMap K R.reorient where
  fV := fun v => v
  fE e :=
    if h : R.P e then
      eqToHom (congrArg (vtx R.reorient) (R.tgt'_of h).symm) ≫
        Groupoid.inv (edgeHom R.reorient e) ≫
        eqToHom (congrArg (vtx R.reorient) (R.src'_of h))
    else
      eqToHom (congrArg (vtx R.reorient) (R.src'_of_not h).symm) ≫ edgeHom R.reorient e ≫
        eqToHom (congrArg (vtx R.reorient) (R.tgt'_of_not h))

lemma toG_fE_pos {e : K.E} (h : R.P e) : R.toG.fE e =
    eqToHom (congrArg (vtx K) (R.src'_of h)) ≫ Groupoid.inv (edgeHom K e) ≫
      eqToHom (congrArg (vtx K) (R.tgt'_of h).symm) := by
  unfold toG; exact dif_pos h

lemma toG_fE_neg {e : K.E} (h : ¬ R.P e) : R.toG.fE e =
    eqToHom (congrArg (vtx K) (R.src'_of_not h)) ≫ edgeHom K e ≫
      eqToHom (congrArg (vtx K) (R.tgt'_of_not h).symm) := by
  unfold toG; exact dif_neg h

lemma ofG_fE_pos {e : K.E} (h : R.P e) : R.ofG.fE e =
    eqToHom (congrArg (vtx R.reorient) (R.tgt'_of h).symm) ≫
        Groupoid.inv (edgeHom R.reorient e) ≫
        eqToHom (congrArg (vtx R.reorient) (R.src'_of h)) := by
  unfold ofG; exact dif_pos h

lemma ofG_fE_neg {e : K.E} (h : ¬ R.P e) : R.ofG.fE e =
    eqToHom (congrArg (vtx R.reorient) (R.src'_of_not h).symm) ≫ edgeHom R.reorient e ≫
        eqToHom (congrArg (vtx R.reorient) (R.tgt'_of_not h)) := by
  unfold ofG; exact dif_neg h

/-! ### Steps -/

lemma toG_step (p : K.E × Bool)
    (hS : R.toG.fV (stStart R.reorient.src R.reorient.tgt p) = stStart K.src K.tgt (R.rs p))
    (hE : R.toG.fV (stEnd R.reorient.src R.reorient.tgt p) = stEnd K.src K.tgt (R.rs p)) :
    R.toG.Fm (stepHom R.reorient p) = eqToHom (congrArg (vtx K) hS) ≫ stepHom K (R.rs p) ≫
      eqToHom (congrArg (vtx K) hE.symm) := by
  rcases p with ⟨e, b⟩
  by_cases hP : R.P e
  · have hq : R.rs (e, b) = (e, !b) := by unfold rs; rw [if_pos hP]
    revert hS hE
    rw [hq]
    intro hS hE
    cases b
    · change R.toG.Fm (Groupoid.inv (edgeHom R.reorient e)) = eqToHom _ ≫ edgeHom K e ≫ _
      rw [GMap.Fm_inv, GMap.Fm_edge, R.toG_fE_pos hP]
      simp [Groupoid.inv_eq_inv]
      all_goals rfl
    · change R.toG.Fm (edgeHom R.reorient e) = eqToHom _ ≫ Groupoid.inv (edgeHom K e) ≫ _
      rw [GMap.Fm_edge, R.toG_fE_pos hP]
      all_goals rfl
  · have hq : R.rs (e, b) = (e, b) := by unfold rs; rw [if_neg hP]
    revert hS hE
    rw [hq]
    intro hS hE
    cases b
    · change R.toG.Fm (Groupoid.inv (edgeHom R.reorient e)) =
        eqToHom _ ≫ Groupoid.inv (edgeHom K e) ≫ _
      rw [GMap.Fm_inv, GMap.Fm_edge, R.toG_fE_neg hP]
      simp [Groupoid.inv_eq_inv]
      all_goals rfl
    · change R.toG.Fm (edgeHom R.reorient e) = eqToHom _ ≫ edgeHom K e ≫ _
      rw [GMap.Fm_edge, R.toG_fE_neg hP]
      all_goals rfl

lemma ofG_step (p : K.E × Bool)
    (hS : R.ofG.fV (stStart K.src K.tgt p) = stStart R.reorient.src R.reorient.tgt (R.rs p))
    (hE : R.ofG.fV (stEnd K.src K.tgt p) = stEnd R.reorient.src R.reorient.tgt (R.rs p)) :
    R.ofG.Fm (stepHom K p) = eqToHom (congrArg (vtx R.reorient) hS) ≫
      stepHom R.reorient (R.rs p) ≫ eqToHom (congrArg (vtx R.reorient) hE.symm) := by
  rcases p with ⟨e, b⟩
  by_cases hP : R.P e
  · have hq : R.rs (e, b) = (e, !b) := by unfold rs; rw [if_pos hP]
    revert hS hE
    rw [hq]
    intro hS hE
    cases b
    · change R.ofG.Fm (Groupoid.inv (edgeHom K e)) = eqToHom _ ≫ edgeHom R.reorient e ≫ _
      rw [GMap.Fm_inv, GMap.Fm_edge, R.ofG_fE_pos hP]
      simp [Groupoid.inv_eq_inv]
      all_goals rfl
    · change R.ofG.Fm (edgeHom K e) = eqToHom _ ≫ Groupoid.inv (edgeHom R.reorient e) ≫ _
      rw [GMap.Fm_edge, R.ofG_fE_pos hP]
      all_goals rfl
      all_goals rfl
  · have hq : R.rs (e, b) = (e, b) := by unfold rs; rw [if_neg hP]
    revert hS hE
    rw [hq]
    intro hS hE
    cases b
    · change R.ofG.Fm (Groupoid.inv (edgeHom K e)) =
        eqToHom _ ≫ Groupoid.inv (edgeHom R.reorient e) ≫ _
      rw [GMap.Fm_inv, GMap.Fm_edge, R.ofG_fE_neg hP]
      simp [Groupoid.inv_eq_inv]
      all_goals rfl
      all_goals rfl
    · change R.ofG.Fm (edgeHom K e) = eqToHom _ ≫ edgeHom R.reorient e ≫ _
      rw [GMap.Fm_edge, R.ofG_fE_neg hP]
      all_goals rfl
      all_goals rfl

/-! ### Loops -/

lemma toG_loop (σ : K.F) : R.toG.Fm (loop R.reorient σ) = loop K σ := by
  have hw : (R.reorient.walk σ).map R.rs = K.walk σ := by
    show ((K.walk σ).map R.rs).map R.rs = K.walk σ
    rw [List.map_map]
    conv_rhs => rw [← List.map_id (K.walk σ)]
    congr 1
    funext p
    exact R.rs_rs p
  have hs : ∀ p : R.reorient.E × Bool, R.toG.fV (stStart R.reorient.src R.reorient.tgt p) =
      stStart K.src K.tgt (R.rs p) := fun p => by
    have := R.stStart_rs (R.rs p)
    rw [R.rs_rs] at this
    exact this
  have he : ∀ p : R.reorient.E × Bool, R.toG.fV (stEnd R.reorient.src R.reorient.tgt p) =
      stEnd K.src K.tgt (R.rs p) := fun p => by
    have := R.stEnd_rs (R.rs p)
    rw [R.rs_rs] at this
    exact this
  have key := GMap.Fm_walkHom R.toG R.rs hs he (fun p => R.toG_step p (hs p) (he p))
    (R.reorient.walk σ) (K.walk σ) hw
    (K.base σ) (K.base σ) rfl (R.reorient.isWalk σ) (K.isWalk σ)
    ((R.reorient.closed σ).trans (K.closed σ).symm)
  unfold loop
  rw [GMap.Fm_comp, key, GMap.Fm_eqToHom _ (R.reorient.closed σ)]
  simp only [Category.assoc, eqToHom_trans, eqToHom_refl, Category.id_comp]

lemma ofG_loop (σ : K.F) : R.ofG.Fm (loop K σ) = loop R.reorient σ := by
  have hs : ∀ p : K.E × Bool, R.ofG.fV (stStart K.src K.tgt p) =
      stStart R.reorient.src R.reorient.tgt (R.rs p) := fun p => (R.stStart_rs p).symm
  have he : ∀ p : K.E × Bool, R.ofG.fV (stEnd K.src K.tgt p) =
      stEnd R.reorient.src R.reorient.tgt (R.rs p) := fun p => (R.stEnd_rs p).symm
  have key := GMap.Fm_walkHom R.ofG R.rs hs he (fun p => R.ofG_step p (hs p) (he p))
    (K.walk σ) (R.reorient.walk σ) rfl
    (K.base σ) (K.base σ) rfl (K.isWalk σ) (R.reorient.isWalk σ)
    ((K.closed σ).trans (R.reorient.closed σ).symm)
  unfold loop
  rw [GMap.Fm_comp, key, GMap.Fm_eqToHom _ (K.closed σ)]
  simp only [Category.assoc, eqToHom_trans, eqToHom_refl, Category.id_comp]

/-! ### The composites are the identity -/

lemma toG_ofG_edge (e : K.E) : R.toG.Fm (R.ofG.Fm (edgeHom K e)) = edgeHom K e := by
  rw [GMap.Fm_edge]
  by_cases hP : R.P e
  · rw [R.ofG_fE_pos hP]
    refine (GMap.Fm_eqToHom_comp_eqToHom R.toG (R.tgt'_of hP).symm (R.src'_of hP).symm
      (Groupoid.inv (edgeHom R.reorient e))).trans ?_
    rw [GMap.Fm_inv, GMap.Fm_edge, R.toG_fE_pos hP]
    simp [Groupoid.inv_eq_inv]
  · rw [R.ofG_fE_neg hP]
    refine (GMap.Fm_eqToHom_comp_eqToHom R.toG (R.src'_of_not hP).symm (R.tgt'_of_not hP).symm
      (edgeHom R.reorient e)).trans ?_
    rw [GMap.Fm_edge, R.toG_fE_neg hP]
    simp

lemma ofG_toG_edge (e : K.E) :
    R.ofG.Fm (R.toG.Fm (edgeHom R.reorient e)) = edgeHom R.reorient e := by
  rw [GMap.Fm_edge]
  by_cases hP : R.P e
  · rw [R.toG_fE_pos hP]
    refine (GMap.Fm_eqToHom_comp_eqToHom R.ofG (R.src'_of hP) (R.tgt'_of hP) (Groupoid.inv (edgeHom K e))).trans ?_
    rw [GMap.Fm_inv, GMap.Fm_edge, R.ofG_fE_pos hP]
    simp [Groupoid.inv_eq_inv]
  · rw [R.toG_fE_neg hP]
    refine (GMap.Fm_eqToHom_comp_eqToHom R.ofG (R.src'_of_not hP) (R.tgt'_of_not hP) (edgeHom K e)).trans ?_
    rw [GMap.Fm_edge, R.ofG_fE_neg hP]
    first | simp | simp only [eqToHom_trans_assoc, eqToHom_trans, Category.assoc, eqToHom_refl, Category.id_comp, Category.comp_id]

lemma toG_ofG {x y : K.V} (f : vtx K x ⟶ vtx K y) : R.toG.Fm (R.ofG.Fm f) = f := by
  induction f using Quiver.FreeGroupoid.induction_on with
  | nil x => rw [GMap.Fm_id, GMap.Fm_id]
  | pos p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [GMap.Fm_comp, GMap.Fm_comp, ih]
    exact congrArg (p ≫ ·) (R.toG_ofG_edge e)
  | neg p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [GMap.Fm_comp, GMap.Fm_comp, ih, GMap.Fm_inv, GMap.Fm_inv]
    exact congrArg (p ≫ ·) (congrArg Groupoid.inv (R.toG_ofG_edge e))

lemma ofG_toG {x y : K.V} (f : vtx R.reorient x ⟶ vtx R.reorient y) :
    R.ofG.Fm (R.toG.Fm f) = f := by
  induction f using Quiver.FreeGroupoid.induction_on with
  | nil x => rw [GMap.Fm_id, GMap.Fm_id]
  | pos p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [GMap.Fm_comp, GMap.Fm_comp, ih]
    exact congrArg (p ≫ ·) (R.ofG_toG_edge e)
  | neg p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [GMap.Fm_comp, GMap.Fm_comp, ih, GMap.Fm_inv, GMap.Fm_inv]
    exact congrArg (p ≫ ·) (congrArg Groupoid.inv (R.ofG_toG_edge e))

lemma toG_respects (v : K.V) : R.toG.RespectsRels v := fun σ => by
  rw [R.toG_loop σ]; exact killed_loop (K' := K) (v₀' := v) σ

lemma ofG_respects (v : K.V) : R.ofG.RespectsRels v := fun σ => by
  rw [R.ofG_loop σ]; exact killed_loop (K' := R.reorient) (v₀' := v) σ

/-- **Reorienting edges does not change `π₁`.** -/
noncomputable def pi1Reorient (v : K.V) : pi1 R.reorient v ≃* pi1 K v :=
  MonoidHom.toMulEquiv (R.toG.pi1Hom (R.toG_respects v)) (R.ofG.pi1Hom (R.ofG_respects v))
    (MonoidHom.ext fun x => QuotientGroup.induction_on x fun ℓ => by
      show QuotientGroup.mk (R.ofG.endMap v (R.toG.endMap v ℓ)) = QuotientGroup.mk ℓ
      have : R.ofG.endMap v (R.toG.endMap v ℓ) = ℓ := R.ofG_toG _
      exact congrArg QuotientGroup.mk this)
    (MonoidHom.ext fun x => QuotientGroup.induction_on x fun ℓ => by
      show QuotientGroup.mk (R.toG.endMap v (R.ofG.endMap v ℓ)) = QuotientGroup.mk ℓ
      have : R.toG.endMap v (R.ofG.endMap v ℓ) = ℓ := R.toG_ofG _
      exact congrArg QuotientGroup.mk this)

end ReorientData

/-- **Nontrivial representations of `π₁` are unchanged by reorientation.** -/
theorem exists_nontrivial_reorient_iff {K : CombComplex G} (R : K.ReorientData) (v : K.V)
    (H : Type) [Group H] :
    (∃ ρ : pi1 R.reorient v →* H, ρ ≠ 1) ↔ (∃ ρ : pi1 K v →* H, ρ ≠ 1) :=
  MulEquiv.exists_monoidHom_ne_one_iff (R.pi1Reorient v)

/-! ### Other invariants (re-exports) -/

namespace ReorientData

variable {K : CombComplex G} (R : K.ReorientData)

theorem hasFixedVertex_reorient_iff : R.reorient.HasFixedVertex ↔ K.HasFixedVertex := Iff.rfl

lemma stabilizer_reorient_V (v : K.V) :
    stabilizer G (show R.reorient.V from v) = stabilizer G v := rfl

lemma stabilizer_reorient_E (e : K.E) :
    stabilizer G (show R.reorient.E from e) = stabilizer G e := rfl

lemma stabilizer_reorient_F (σ : K.F) :
    stabilizer G (show R.reorient.F from σ) = stabilizer G σ := rfl

lemma card_orbit_reorient_V :
    Nat.card (orbitRel.Quotient G R.reorient.V) = Nat.card (orbitRel.Quotient G K.V) := rfl

lemma card_orbit_reorient_E :
    Nat.card (orbitRel.Quotient G R.reorient.E) = Nat.card (orbitRel.Quotient G K.E) := rfl

lemma card_orbit_reorient_F :
    Nat.card (orbitRel.Quotient G R.reorient.F) = Nat.card (orbitRel.Quotient G K.F) := rfl

end ReorientData

/-! ### Extending a reorientation along an embedding -/

section Extend

variable {X K' : CombComplex G}

/-- The reorientation of `K'` flipping exactly the images of the flipped edges of `X`. -/
def ReorientData.extend (R : X.ReorientData) (ψ : PartEmb X K' univ) : K'.ReorientData where
  P e' := ∃ e, R.P e ∧ ψ.fE e = e'
  smul_iff g e' := by
    constructor
    · rintro ⟨e, hP, he⟩
      refine ⟨g⁻¹ • e, (R.smul_iff g⁻¹ e).mpr hP, ?_⟩
      rw [ψ.smul_E g⁻¹ e trivial, he, inv_smul_smul]
    · rintro ⟨e, hP, he⟩
      exact ⟨g • e, (R.smul_iff g e).mpr hP, by rw [ψ.smul_E g e trivial, he]⟩

lemma ReorientData.extend_P_fE (R : X.ReorientData) (ψ : PartEmb X K' univ) (e : X.E) :
    (R.extend ψ).P (ψ.fE e) ↔ R.P e := by
  constructor
  · rintro ⟨e', hP, he⟩
    rw [← ψ.injE e' trivial e trivial he]; exact hP
  · intro h; exact ⟨e, h, rfl⟩

/-- **The embedding of the reoriented `X` in the reoriented `K'`**, with the same maps. -/
noncomputable def ReorientData.extendEmb (R : X.ReorientData) (ψ : PartEmb X K' univ) :
    PartEmb R.reorient (R.extend ψ).reorient univ where
  fV := ψ.fV
  fE := ψ.fE
  smul_V := ψ.smul_V
  bijV := ψ.bijV
  smul_E g e h := ψ.smul_E g e h
  src e _ := by
    show (R.extend ψ).src' (ψ.fE e) = ψ.fV (R.src' e)
    by_cases h : R.P e
    · rw [(R.extend ψ).src'_of ((R.extend_P_fE ψ e).mpr h), R.src'_of h]
      exact ψ.tgt e trivial
    · rw [(R.extend ψ).src'_of_not (fun h' => h ((R.extend_P_fE ψ e).mp h')),
        R.src'_of_not h]
      exact ψ.src e trivial
  tgt e _ := by
    show (R.extend ψ).tgt' (ψ.fE e) = ψ.fV (R.tgt' e)
    by_cases h : R.P e
    · rw [(R.extend ψ).tgt'_of ((R.extend_P_fE ψ e).mpr h), R.tgt'_of h]
      exact ψ.src e trivial
    · rw [(R.extend ψ).tgt'_of_not (fun h' => h ((R.extend_P_fE ψ e).mp h')),
        R.tgt'_of_not h]
      exact ψ.tgt e trivial
  injE e he e' he' h := ψ.injE e he e' he' h

lemma ReorientData.range_extendEmb (R : X.ReorientData) (ψ : PartEmb X K' univ) :
    range (R.extendEmb ψ).fE = range ψ.fE := rfl

end Extend

/-- **`CombRepThm` is invariant under reorienting `X`.** -/
theorem combRepThm_of_reorient {X : CombComplex G} (R : X.ReorientData)
    (h : CombRepThm G R.reorient) : CombRepThm G X := by
  intro K' _ _ _ ψ hac hfix hfreeE hfreeF hcount v
  obtain ⟨m, ρ, hρ⟩ := h (R.extend ψ).reorient (R.extendEmb ψ)
    ((ReorientData.acyclic_reorient_iff _).mpr hac) (fun hf => hfix hf)
    (fun e he => hfreeE e he) (fun σ => hfreeF σ) hcount v
  obtain ⟨ρ', hρ'⟩ :=
    (MulEquiv.exists_monoidHom_ne_one_iff ((R.extend ψ).pi1Reorient v)).mp ⟨ρ, hρ⟩
  exact ⟨m, ρ', hρ'⟩

/-! ### OS graphs -/

namespace ReorientData

variable {K : CombComplex G} (R : K.ReorientData)

lemma bd_sgn (c : K.E →₀ ℤ) :
    CDCompact.Tree.bd K.src K.tgt (R.sgn c) = CDCompact.Tree.bd R.src' R.tgt' c := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, map_add, ha, hb, map_add]
  | single e c =>
    by_cases h : R.P e
    · rw [R.sgn_single_of h, map_neg, CDCompact.Tree.bd_single, CDCompact.Tree.bd_single,
        R.src'_of h, R.tgt'_of h, ← smul_neg, neg_sub]
    · rw [R.sgn_single_of_not h, CDCompact.Tree.bd_single, CDCompact.Tree.bd_single,
        R.src'_of_not h, R.tgt'_of_not h]

lemma sgn_mem_supported (S : Set K.E) (z : K.E →₀ ℤ) (hz : z ∈ supported ℤ ℤ S) :
    R.sgn z ∈ supported ℤ ℤ S := by
  refine Smith.map_mem_of_supported R.sgn _ (fun y hy => ?_) z hz
  by_cases h : R.P y
  · rw [R.sgn_single_of h]; exact neg_mem (single_mem_supported ℤ _ hy)
  · rw [R.sgn_single_of_not h]; exact single_mem_supported ℤ _ hy

lemma isForestSet_reorient_iff (S : Set K.E) :
    IsForestSet (K := R.reorient) S ↔ IsForestSet (K := K) S := by
  constructor
  · intro h c hc hbd
    have h0 := h (R.sgn c) (R.sgn_mem_supported S c hc) (by
      show CDCompact.Tree.bd R.src' R.tgt' (R.sgn c) = 0
      rw [← R.bd_sgn, R.sgn_sgn]; exact hbd)
    rw [← R.sgn_sgn c, h0, map_zero]
  · intro h c hc hbd
    have h0 := h (R.sgn c) (R.sgn_mem_supported S c hc) (by
      rw [R.bd_sgn]; exact hbd)
    rw [← R.sgn_sgn c, h0, map_zero]

lemma adj_reorient (S : Set K.E) (a b : K.V) :
    Graph.adj R.src' R.tgt' S a b ↔ Graph.adj K.src K.tgt S a b := by
  constructor
  · rintro ⟨e, he, h⟩
    refine ⟨e, he, ?_⟩
    by_cases hP : R.P e
    · rw [R.src'_of hP, R.tgt'_of hP] at h; tauto
    · rw [R.src'_of_not hP, R.tgt'_of_not hP] at h; exact h
  · rintro ⟨e, he, h⟩
    refine ⟨e, he, ?_⟩
    by_cases hP : R.P e
    · rw [R.src'_of hP, R.tgt'_of hP]; tauto
    · rw [R.src'_of_not hP, R.tgt'_of_not hP]; exact h

lemma conn_reorient (S : Set K.E) (a b : K.V) :
    Graph.conn R.src' R.tgt' S a b ↔ Graph.conn K.src K.tgt S a b :=
  ⟨fun h => Relation.EqvGen.mono (fun _ _ hh => (R.adj_reorient S _ _).mp hh) a b h,
    fun h => Relation.EqvGen.mono (fun _ _ hh => (R.adj_reorient S _ _).mpr hh) a b h⟩

/-- **Reorienting edges preserves being an OS graph.** -/
theorem isOSGraph_reorient_iff : IsOSGraph R.reorient ↔ IsOSGraph K := by
  constructor
  · intro h
    exact ⟨h.noFaces, h.stabParam,
      fun H hH hs => (R.isForestSet_reorient_iff _).mp (h.forest H hH hs),
      fun H hH hs v w hv hw => (R.conn_reorient _ _ _).mp (h.conn H hH hs v w hv hw),
      h.orbits⟩
  · intro h
    exact ⟨h.noFaces, h.stabParam,
      fun H hH hs => (R.isForestSet_reorient_iff _).mpr (h.forest H hH hs),
      fun H hH hs v w hv hw => (R.conn_reorient _ _ _).mpr (h.conn H hH hs v w hv hw),
      h.orbits⟩

end ReorientData

/-- **An OS graph `X₀` with `CombRepThm` for a reorientation yields a good `X`.** -/
theorem exists_isOSGraph_combRepThm_of_reorient {X₀ : CombComplex G} (hX : IsOSGraph X₀)
    (R : X₀.ReorientData) (h : CombRepThm G R.reorient) :
    ∃ X : CombComplex G, IsOSGraph X ∧ CombRepThm G X :=
  ⟨X₀, hX, combRepThm_of_reorient R h⟩

end CDCompact.Comb.CombComplex
