/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Presentation.Pi1BridgeA
import CDCompact.Shared.AlgebraicTopology.CombComplex.Quot

/-!
# The `π₁` bridge: `CombComplex.pi1` versus Brown's `Pi1Comb`

For `K : CombComplex G`, Brown choices `c : Choices G K.GV`, orbit representatives
`σ : J → K.F` of the 2-cells and tethers `t j : v₀ ⟶ base (σ j)` (`v₀ = c.basepoint`):

* (P2) `omega c σ t j`: the tethered attaching loop, an element of `π₁(K.GV, v₀)`;
  `image_relSet`: `graphPi1Equiv` carries the relators of `K` (all 2-cells, all tethers) **onto**
  Brown's `loopSet` (all translates of the `omega j`); hence
  `pi1Equiv : pi1 K v₀ ≃* c.Pi1Comb (omega c σ t)`.
  Change of base point: `pi1ConjEquiv p : pi1 K v ≃* pi1 K w` along `p : v ⟶ w`.
* (P3) `brownWord c σ t j`: a closed edge word with `(brownWord j).hom = omega j`
  (`brownWord_hom`), so `c.iPres (omega j) = ((brownWord j).iClosed)⁻¹` (`iPres_omega`).
* (P4) `stepSum_brownWord`: the step–walk identity, for `X : K.E → A` equivariant w.r.t. any
  `act : G → A →+ A`; variants for `DistribMulAction` (`stepSum_brownWord_smul`), for
  representations (`stepSum_brownWord_rep`) and with the real signs `Step.sign`
  (`stepSum_brownWord_real`).
* (P5) `exists_brown_presentation`: the packaged statement, for acyclic `K`.

## Source

Brown's presentation as [SC25, §5 and proof of Theorem A] uses it, made explicit for
combinatorial complexes. No faithfulness is assumed, so it applies to the `Ĝ`-action of
[PSC25, §5]. The step–walk identity lets the regular point be computed on the complex itself
(`RegularPoint/`).
-/

open CategoryTheory Quiver IsGGraph

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-! ### Quotients by normal closures of corresponding sets -/

/-- A group isomorphism carrying `S` onto `T` induces `A ⧸ ⟪S⟫ ≃* B ⧸ ⟪T⟫`. -/
noncomputable def quotEquivOfImage {A B : Type*} [Group A] [Group B] (e : A ≃* B) {S : Set A}
    {T : Set B} (h : e '' S = T) :
    A ⧸ Subgroup.normalClosure S ≃* B ⧸ Subgroup.normalClosure T :=
  QuotientGroup.congr _ _ e (by
    rw [Subgroup.map_normalClosure S (e : A →* B) e.surjective, ← h]
    rfl)

lemma quotEquivOfImage_mk {A B : Type*} [Group A] [Group B] (e : A ≃* B) {S : Set A}
    {T : Set B} (h : e '' S = T) (a : A) :
    quotEquivOfImage e h (QuotientGroup.mk a) = QuotientGroup.mk (e a) := rfl

/-! ### Change of base point -/

variable {K : CombComplex G}

lemma conjEquiv_image_relSet {v w : K.V} (p : vtx K v ⟶ vtx K w) :
    EndHom.conjEquiv p '' relSet K v = relSet K w := by
  ext r
  constructor
  · rintro ⟨_, ⟨σ, q, rfl⟩, rfl⟩
    refine ⟨σ, Groupoid.inv p ≫ q, ?_⟩
    change (Groupoid.inv p ≫ (q ≫ loop K σ ≫ Groupoid.inv q) ≫ p : vtx K w ⟶ vtx K w) =
      ((Groupoid.inv p ≫ q) ≫ loop K σ ≫ Groupoid.inv (Groupoid.inv p ≫ q))
    simp [Groupoid.inv_eq_inv]
  · rintro ⟨σ, q, rfl⟩
    refine ⟨_, ⟨σ, p ≫ q, rfl⟩, ?_⟩
    change (Groupoid.inv p ≫ ((p ≫ q) ≫ loop K σ ≫ Groupoid.inv (p ≫ q)) ≫ p :
      vtx K w ⟶ vtx K w) = (q ≫ loop K σ ≫ Groupoid.inv q)
    simp [Groupoid.inv_eq_inv]

/-- **Change of base point** for the combinatorial fundamental group, along a path. -/
noncomputable def pi1ConjEquiv {v w : K.V} (p : vtx K v ⟶ vtx K w) : pi1 K v ≃* pi1 K w :=
  quotEquivOfImage (EndHom.conjEquiv p) (conjEquiv_image_relSet p)

/-! ### Translated attaching loops -/

/-- The attaching loop of `g • σ` is the translate of that of `σ`. -/
lemma loop_smul (g : G) (σ : K.F) :
    loop K (g • σ) = eqToHom (congrArg (vtx K) (K.smul_base g σ)) ≫
      (K.actGMap g).Fm (loop K σ) ≫ eqToHom (congrArg (vtx K) (K.smul_base g σ)).symm := by
  have e1 : loop K (g • σ) = K.wh _ _ (K.isWalk (g • σ)) _ (K.closed (g • σ)) := rfl
  have e2 : loop K σ = K.wh _ _ (K.isWalk σ) _ (K.closed σ) := rfl
  rw [e1, e2]
  simp only [actGMap_Fm_wh]
  exact wh_transport (K.smul_base g σ).symm (K.smul_walk g σ).symm _ _ _ _

/-- The attaching loop of `g • σ`, in the free groupoid of `K.GV`. -/
lemma toGV_loop_smul (g : G) (σ : K.F) :
    (toGV K).map (loop K (g • σ)) =
      eqToHom (congrArg (vertex (V := K.GV)) (K.smul_base g σ)) ≫
        pathSMul (V := K.GV) g ((toGV K).map (loop K σ)) ≫
        eqToHom (congrArg (vertex (V := K.GV)) (K.smul_base g σ)).symm := by
  rw [loop_smul]
  exact ((toGV K).map_comp _ _).trans (congrArg₂ (· ≫ ·) (eqToHom_map _ _)
    (((toGV K).map_comp _ _).trans (congrArg₂ (· ≫ ·) (toGV_map_actGMap g _)
      (eqToHom_map _ _))))

lemma toGV_conj {x y : K.V} (p : vtx K x ⟶ vtx K y) (ℓ : vtx K y ⟶ vtx K y) :
    (toGV K).map (p ≫ ℓ ≫ Groupoid.inv p) =
      (toGV K).map p ≫ (toGV K).map ℓ ≫ Groupoid.inv ((toGV K).map p) := by
  exact ((toGV K).map_comp _ _).trans (congrArg₂ (· ≫ ·) rfl
    (((toGV K).map_comp _ _).trans (congrArg₂ (· ≫ ·) rfl (map_ginv _ _))))

/-! ### Two conjugation identities in Brown's free groupoid -/

section BrownAux

variable {V : Type} [Quiver.{1} V] [MulAction G V] [MulAction G (Edges V)] [IsGGraph G V]

lemma brown_aux1 (g : G) {v₀ b b' : V} (h : b' = g • b) (P : vertex v₀ ⟶ vertex b')
    (T : vertex v₀ ⟶ vertex b) (L : vertex b ⟶ vertex b) (ω : vertex v₀ ⟶ vertex v₀)
    (hω : ω = T ≫ L ≫ Groupoid.inv T) :
    P ≫ (eqToHom (congrArg vertex h) ≫ pathSMul g L ≫ eqToHom (congrArg vertex h).symm) ≫
        Groupoid.inv P =
      Groupoid.inv (pathSMul g T ≫ eqToHom (congrArg vertex h).symm ≫ Groupoid.inv P) ≫
        pathSMul g ω ≫ (pathSMul g T ≫ eqToHom (congrArg vertex h).symm ≫ Groupoid.inv P) := by
  subst hω h
  simp [Groupoid.inv_eq_inv]

lemma brown_aux2 (a : G) {v₀ b b' : V} (h : b' = a • b) (q : vertex (a • v₀) ⟶ vertex v₀)
    (T : vertex v₀ ⟶ vertex b) (L : vertex b ⟶ vertex b) (ω : vertex v₀ ⟶ vertex v₀)
    (hω : ω = T ≫ L ≫ Groupoid.inv T) :
    (Groupoid.inv q ≫ pathSMul a T ≫ eqToHom (congrArg vertex h).symm) ≫
        (eqToHom (congrArg vertex h) ≫ pathSMul a L ≫ eqToHom (congrArg vertex h).symm) ≫
        Groupoid.inv (Groupoid.inv q ≫ pathSMul a T ≫ eqToHom (congrArg vertex h).symm) =
      Groupoid.inv q ≫ pathSMul a ω ≫ q := by
  subst hω h
  simp [Groupoid.inv_eq_inv]

end BrownAux

/-! ### (P2) The attaching loops and the isomorphism -/

section Attach

variable (c : Choices.{0, 0, 1, 0, 0} G K.GV) {J : Type} (σ : J → K.F)
  (t : ∀ j, vtx K c.basepoint ⟶ vtx K (K.base (σ j)))

/-- **The tethered attaching loops** `ω j = t_j · ∂σ_j · t_j⁻¹`, in `π₁(K.GV, v₀)`. -/
noncomputable def omega (j : J) : IsGGraph.pi1 (V := K.GV) c.basepoint :=
  graphPi1Equiv K c.basepoint
    ((t j ≫ loop K (σ j) ≫ Groupoid.inv (t j) : vtx K c.basepoint ⟶ vtx K c.basepoint))

lemma omega_eq (j : J) :
    (omega c σ t j : vertex (V := K.GV) c.basepoint ⟶ vertex c.basepoint) =
      (toGV K).map (t j) ≫ (toGV K).map (loop K (σ j)) ≫ Groupoid.inv ((toGV K).map (t j)) :=
  toGV_conj _ _

/-- **The relators of `K` correspond exactly to Brown's translated attaching loops.** -/
theorem image_relSet (hcov : ∀ f : K.F, ∃ (j : J) (g : G), g • σ j = f) :
    graphPi1Equiv K c.basepoint '' relSet K c.basepoint = c.loopSet (omega c σ t) := by
  ext r
  constructor
  · rintro ⟨_, ⟨f, p, rfl⟩, rfl⟩
    obtain ⟨j, g, rfl⟩ := hcov f
    refine ⟨j, g, pathSMul (V := K.GV) g ((toGV K).map (t j)) ≫
      eqToHom (congrArg (vertex (V := K.GV)) (K.smul_base g (σ j))).symm ≫
      Groupoid.inv ((toGV K).map p), ?_⟩
    refine (toGV_conj p (loop K (g • σ j))).trans ?_
    refine Eq.trans (congrArg (fun w => (toGV K).map p ≫ w ≫ Groupoid.inv ((toGV K).map p))
      (toGV_loop_smul g (σ j))) ?_
    exact brown_aux1 (V := K.GV) g (K.smul_base g (σ j)) ((toGV K).map p) ((toGV K).map (t j))
      ((toGV K).map (loop K (σ j))) _ (omega_eq c σ t j)
  · rintro ⟨j, a, q, rfl⟩
    refine ⟨_, ⟨a • σ j, (ofGV K).map (Groupoid.inv q ≫
      pathSMul (V := K.GV) a ((toGV K).map (t j)) ≫
      eqToHom (congrArg (vertex (V := K.GV)) (K.smul_base a (σ j))).symm), rfl⟩, ?_⟩
    refine (toGV_conj ((ofGV K).map (Groupoid.inv q ≫
      pathSMul (V := K.GV) a ((toGV K).map (t j)) ≫
      eqToHom (congrArg (vertex (V := K.GV)) (K.smul_base a (σ j))).symm))
      (loop K (a • σ j))).trans ?_
    refine Eq.trans (congrArg₂ (fun z w => z ≫ w ≫ Groupoid.inv z) (toGV_ofGV_map _)
      (toGV_loop_smul a (σ j))) ?_
    exact brown_aux2 (V := K.GV) a (K.smul_base a (σ j)) q ((toGV K).map (t j))
      ((toGV K).map (loop K (σ j))) _ (omega_eq c σ t j)

/-- **(P2) `π₁(K, v₀) ≅ Pi1Comb ω`.** -/
noncomputable def pi1Equiv (hcov : ∀ f : K.F, ∃ (j : J) (g : G), g • σ j = f) :
    pi1 K c.basepoint ≃* c.Pi1Comb (omega c σ t) :=
  quotEquivOfImage (graphPi1Equiv K c.basepoint) (image_relSet c σ t hcov)

lemma pi1Equiv_mk (hcov : ∀ f : K.F, ∃ (j : J) (g : G), g • σ j = f) (m : graphPi1 K c.basepoint) :
    pi1Equiv c σ t hcov (QuotientGroup.mk m) = QuotientGroup.mk (graphPi1Equiv K c.basepoint m) :=
  rfl

/-- (P2) at an arbitrary base point, along a path `p : v ⟶ v₀`. -/
noncomputable def pi1EquivAt (hcov : ∀ f : K.F, ∃ (j : J) (g : G), g • σ j = f) {v : K.V}
    (p : vtx K v ⟶ vtx K c.basepoint) : pi1 K v ≃* c.Pi1Comb (omega c σ t) :=
  (pi1ConjEquiv p).trans (pi1Equiv c σ t hcov)

/-! ### (P3) Edge words -/

/-- **(P3) A closed edge word whose path is `omega j`.** -/
noncomputable def brownWord (j : J) : Choices.Word c c.basepoint :=
  (c.exists_word (omega c σ t j : vertex (V := K.GV) c.basepoint ⟶ vertex c.basepoint)).choose

lemma brownWord_hom (j : J) :
    (brownWord c σ t j).hom =
      (omega c σ t j : vertex (V := K.GV) c.basepoint ⟶ vertex c.basepoint) :=
  (c.exists_word _).choose_spec

/-- **(P3) `i(ω_j) = i(word_j)⁻¹`** (the inversion is the composition convention of `EndHom`,
see `Brown/EdgePath.lean`). -/
theorem iPres_omega (j : J) : c.iPres (omega c σ t j) = ((brownWord c σ t j).iClosed)⁻¹ := by
  have h := c.iPres_word (brownWord c σ t j)
  have hh : ((brownWord c σ t j).hom : IsGGraph.pi1 (V := K.GV) c.basepoint) = omega c σ t j :=
    brownWord_hom c σ t j
  rw [hh, map_inv] at h
  rw [← h, inv_inv]

/-! ### (P4) The step–walk identity -/

/-- **(P4) The step–walk identity**: for `X` equivariant w.r.t. `act`, the step sum of the edge
word of `ω_j` is the signed sum of `X` along the attaching walk of `σ_j` (tethers cancel). -/
theorem stepSum_brownWord {A : Type} [AddCommGroup A] (act : G → A →+ A) (X : K.E → A)
    (hX : ∀ (g : G) (e : K.E), X (g • e) = act g (X e)) (j : J) :
    ((brownWord c σ t j).steps.map fun st =>
        st.zsign • act st.elt (X (GV.edgeVal K (c.erep st.edge)))).sum =
      ((K.walk (σ j)).map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1).sum := by
  rw [← xs_word_hom act hX c]
  have h1 : xs K X (brownWord c σ t j).hom = xs K X ((toGV K).map (t j) ≫
      (toGV K).map (loop K (σ j)) ≫ Groupoid.inv ((toGV K).map (t j))) :=
    congrArg (fun q => xs K X q) ((brownWord_hom c σ t j).trans (omega_eq c σ t j))
  rw [h1, xs_conj, xs_toGV_loop]
  rfl

/-- (P4) for a distributive action. -/
theorem stepSum_brownWord_smul {A : Type} [AddCommGroup A] [DistribMulAction G A] (X : K.E → A)
    (hX : ∀ (g : G) (e : K.E), X (g • e) = g • X e) (j : J) :
    ((brownWord c σ t j).steps.map fun st =>
        st.zsign • (st.elt • X (GV.edgeVal K (c.erep st.edge)))).sum =
      ((K.walk (σ j)).map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1).sum :=
  stepSum_brownWord c σ t (fun g => ⟨⟨fun a => g • a, smul_zero g⟩, smul_add g⟩) X hX j

/-- (P4) for a representation. -/
theorem stepSum_brownWord_rep {k W : Type} [CommSemiring k] [AddCommGroup W] [Module k W]
    (ρ : Representation k G W) (X : K.E → W) (hX : ∀ (g : G) (e : K.E), X (g • e) = ρ g (X e))
    (j : J) :
    ((brownWord c σ t j).steps.map fun st =>
        st.zsign • ρ st.elt (X (GV.edgeVal K (c.erep st.edge)))).sum =
      ((K.walk (σ j)).map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1).sum :=
  stepSum_brownWord c σ t (fun g => (ρ g).toAddMonoidHom) X hX j

lemma Step_sign_smul {W : Type} [AddCommGroup W] [Module ℝ W] (st : Choices.Step c) (w : W) :
    st.sign • w = st.zsign • w := by
  cases st <;> simp [Choices.Step.sign, Choices.Step.zsign]

/-- (P4) for a representation on a real vector space, with the real signs `Step.sign`. -/
theorem stepSum_brownWord_real {W : Type} [AddCommGroup W] [Module ℝ W]
    (ρ : Representation ℝ G W) (X : K.E → W) (hX : ∀ (g : G) (e : K.E), X (g • e) = ρ g (X e))
    (j : J) :
    ((brownWord c σ t j).steps.map fun st =>
        st.sign • ρ st.elt (X (GV.edgeVal K (c.erep st.edge)))).sum =
      ((K.walk (σ j)).map fun p => (if p.2 then (1 : ℝ) else -1) • X p.1).sum := by
  have h := stepSum_brownWord_rep c σ t ρ X hX j
  have e1 : ((brownWord c σ t j).steps.map fun st =>
        st.sign • ρ st.elt (X (GV.edgeVal K (c.erep st.edge)))) =
      ((brownWord c σ t j).steps.map fun st =>
        st.zsign • ρ st.elt (X (GV.edgeVal K (c.erep st.edge)))) :=
    List.map_congr_left fun st _ => Step_sign_smul c st _
  have e2 : ((K.walk (σ j)).map fun p => (if p.2 then (1 : ℝ) else -1) • X p.1) =
      ((K.walk (σ j)).map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1) :=
    List.map_congr_left fun p _ => by cases p.2 <;> simp
  rw [e1, e2, h]

end Attach

/-! ### (P5) The packaged statement -/

/-- **(P5) Brown's presentation of `π₁` of a connected (e.g. acyclic) combinatorial complex.**

For Brown choices `c` on the `1`-skeleton and orbit representatives `σ j` of the 2-cells there are
closed edge words `wd j` and loops `ω j = (wd j).hom` (the tethered attaching loops) with
`i(ω_j) = (wd j).iClosed⁻¹`, `π₁(K, v) ≅ Pi1Comb ω` for every `v`, and the step–walk identity. -/
theorem exists_brown_presentation (K : CombComplex G) (hK : K.Acyclic)
    (c : Choices.{0, 0, 1, 0, 0} G K.GV) {J : Type} (σ : J → K.F)
    (hcov : ∀ f : K.F, ∃ (j : J) (g : G), g • σ j = f) :
    ∃ (wd : J → Choices.Word c c.basepoint) (ω : J → IsGGraph.pi1 (V := K.GV) c.basepoint),
      (∀ j, (wd j).hom = (ω j : vertex (V := K.GV) c.basepoint ⟶ vertex c.basepoint)) ∧
      (∀ j, c.iPres (ω j) = ((wd j).iClosed)⁻¹) ∧
      (∀ v : K.V, Nonempty (pi1 K v ≃* c.Pi1Comb ω)) ∧
      (∀ (A : Type) [AddCommGroup A] (act : G → A →+ A) (X : K.E → A),
        (∀ (g : G) (e : K.E), X (g • e) = act g (X e)) → ∀ j,
          ((wd j).steps.map fun st =>
              st.zsign • act st.elt (X (GV.edgeVal K (c.erep st.edge)))).sum =
            ((K.walk (σ j)).map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1).sum) := by
  let t : ∀ j, vtx K c.basepoint ⟶ vtx K (K.base (σ j)) := fun j =>
    (hom_of_acyclic hK c.basepoint (K.base (σ j))).some
  refine ⟨brownWord c σ t, omega c σ t, brownWord_hom c σ t, iPres_omega c σ t, fun v => ?_,
    fun A _ act X hX j => stepSum_brownWord c σ t act X hX j⟩
  exact ⟨pi1EquivAt c σ t hcov (hom_of_acyclic hK v c.basepoint).some⟩

end CDCompact.Comb.CombComplex
