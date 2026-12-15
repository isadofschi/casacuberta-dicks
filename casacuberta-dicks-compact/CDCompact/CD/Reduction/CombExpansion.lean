/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Forest
import CDCompact.Shared.AlgebraicTopology.CombComplex.ActWalk
import CDCompact.CD.Reduction.CombLemma37
import CDCompact.Shared.Data.Finsupp.Basic

/-!
# Equivariant expansions ([SC25, Lemma 3.6])

Let `H ≤ G`, `x₀, x₁` be `H`-fixed vertices and `γ` an `H`-fixed edge walk from `x₁` to `x₀`.
`X.expansion` attaches to `K`:
* an orbit of edges of type `G/H`: `gH` runs from `g x₀` to `g x₁`;
* an orbit of 2-cells of type `G/H`: `gH` is attached along `(gH) · gγ`, based at `g x₀`.

Vertices and the action on them are unchanged, so fixed vertices are unchanged.
* `acyclic_expansion`: an elementary expansion preserves acyclicity, chain-level, degree by
  degree.
* `exists_expData`: such a `γ` exists when `K` is acyclic and `G` finite, since `K^H` is acyclic
  and hence connected (`combSegev`).

## Source

[SC25, Lemma 3.6] (equivariant expansions), in combinatorial form.
-/

open CategoryTheory Finsupp Set

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

variable (K : CombComplex G) (H : Subgroup G)

/-- Data of an equivariant elementary expansion. -/
structure ExpData where
  x₀ : K.V
  x₁ : K.V
  hx₀ : ∀ h ∈ H, h • x₀ = x₀
  hx₁ : ∀ h ∈ H, h • x₁ = x₁
  γ : List (K.E × Bool)
  isWalk : IsWalk K.src K.tgt x₁ γ
  closed : walkEnd K.src K.tgt x₁ γ = x₀
  fixed : ∀ p ∈ γ, ∀ h ∈ H, h • p.1 = p.1

/-- A path of `H`-fixed edges gives an `H`-fixed edge walk. -/
lemma exists_walk_of_reflTransGen {a b : K.V}
    (h : Relation.ReflTransGen (IncomparableStabilizers.Adj K.src K.tgt H) a b) :
    ∃ l : List (K.E × Bool), IsWalk K.src K.tgt a l ∧ walkEnd K.src K.tgt a l = b ∧
      ∀ p ∈ l, ∀ g ∈ H, g • p.1 = p.1 := by
  induction h using Relation.ReflTransGen.head_induction_on with
  | refl => exact ⟨[], trivial, rfl, by simp⟩
  | head hab _ ih =>
    obtain ⟨l, hl, hle, hlf⟩ := ih
    obtain ⟨e, hef, (⟨hs, ht⟩ | ⟨hs, ht⟩)⟩ := hab
    · refine ⟨(e, true) :: l, ⟨hs, ?_⟩, ?_, ?_⟩
      · show IsWalk K.src K.tgt (K.tgt e) l; rw [ht]; exact hl
      · show walkEnd K.src K.tgt (K.tgt e) l = _; rw [ht]; exact hle
      · intro p hp
        rcases List.mem_cons.mp hp with rfl | hp
        · exact hef
        · exact hlf p hp
    · refine ⟨(e, false) :: l, ⟨ht, ?_⟩, ?_, ?_⟩
      · show IsWalk K.src K.tgt (K.src e) l; rw [hs]; exact hl
      · show walkEnd K.src K.tgt (K.src e) l = _; rw [hs]; exact hle
      · intro p hp
        rcases List.mem_cons.mp hp with rfl | hp
        · exact hef
        · exact hlf p hp

/-- **Expansion data exist** for any two `H`-fixed vertices of an acyclic complex. -/
lemma exists_expData [Finite G] (hK : K.Acyclic) {x₀ x₁ : K.V} (hx₀ : ∀ h ∈ H, h • x₀ = x₀)
    (hx₁ : ∀ h ∈ H, h • x₁ = x₁) : ∃ X : K.ExpData H, X.x₀ = x₀ ∧ X.x₁ = x₁ := by
  obtain ⟨l, hl, hle, hlf⟩ := exists_walk_of_reflTransGen K H
    (fixedConnected hK H x₁ x₀ (fun h hh => hx₁ h hh) (fun h hh => hx₀ h hh))
  exact ⟨⟨x₀, x₁, hx₀, hx₁, l, hl, hle, hlf⟩, rfl, rfl⟩

namespace ExpData

variable {K H} (X : K.ExpData H)

lemma γ_smul {h : G} (hh : h ∈ H) : X.γ.map (mapStep (h • ·)) = X.γ := by
  conv_rhs => rw [← List.map_id X.γ]
  refine List.map_congr_left fun p hp => ?_
  simp [mapStep, X.fixed p hp h hh]

/-- The source of the new edge `gH`. -/
def srcN (c : G ⧸ H) : K.V :=
  Quotient.liftOn' c (fun g => g • X.x₀) (fun a b hab => by
    have := QuotientGroup.leftRel_apply.mp hab
    rw [show b = a * (a⁻¹ * b) by group, mul_smul, X.hx₀ _ this])

/-- The target of the new edge `gH`. -/
def tgtN (c : G ⧸ H) : K.V :=
  Quotient.liftOn' c (fun g => g • X.x₁) (fun a b hab => by
    have := QuotientGroup.leftRel_apply.mp hab
    rw [show b = a * (a⁻¹ * b) by group, mul_smul, X.hx₁ _ this])

/-- The translate `gγ` of the walk. -/
def γN (c : G ⧸ H) : List (K.E × Bool) :=
  Quotient.liftOn' c (fun g => X.γ.map (mapStep (g • ·))) (fun a b hab => by
    have := QuotientGroup.leftRel_apply.mp hab
    rw [show b = a * (a⁻¹ * b) by group, ← map_comp_smul, X.γ_smul this])

@[simp] lemma srcN_mk (g : G) : X.srcN (QuotientGroup.mk g) = g • X.x₀ := rfl
@[simp] lemma tgtN_mk (g : G) : X.tgtN (QuotientGroup.mk g) = g • X.x₁ := rfl
@[simp] lemma γN_mk (g : G) : X.γN (QuotientGroup.mk g) = X.γ.map (mapStep (g • ·)) := rfl

lemma srcN_smul (g : G) (c : G ⧸ H) : X.srcN (g • c) = g • X.srcN c := by
  induction c using QuotientGroup.induction_on with | H a =>
  rw [MulAction.Quotient.smul_mk, srcN_mk, srcN_mk, smul_eq_mul, mul_smul]

lemma tgtN_smul (g : G) (c : G ⧸ H) : X.tgtN (g • c) = g • X.tgtN c := by
  induction c using QuotientGroup.induction_on with | H a =>
  rw [MulAction.Quotient.smul_mk, tgtN_mk, tgtN_mk, smul_eq_mul, mul_smul]

lemma γN_smul (g : G) (c : G ⧸ H) : X.γN (g • c) = (X.γN c).map (mapStep (g • ·)) := by
  induction c using QuotientGroup.induction_on with | H a =>
  rw [MulAction.Quotient.smul_mk, γN_mk, γN_mk, map_comp_smul, smul_eq_mul]

lemma isWalk_γN (c : G ⧸ H) : IsWalk K.src K.tgt (X.tgtN c) (X.γN c) := by
  induction c using QuotientGroup.induction_on with | H a =>
  exact isWalk_smul K a _ _ X.isWalk

lemma walkEnd_γN (c : G ⧸ H) : walkEnd K.src K.tgt (X.tgtN c) (X.γN c) = X.srcN c := by
  induction c using QuotientGroup.induction_on with | H a =>
  rw [tgtN_mk, γN_mk, walkEnd_smul, X.closed]; rfl

/-- The source map of the expansion. -/
abbrev esrc : K.E ⊕ (G ⧸ H) → K.V := Sum.elim K.src X.srcN
/-- The target map of the expansion. -/
abbrev etgt : K.E ⊕ (G ⧸ H) → K.V := Sum.elim K.tgt X.tgtN

lemma isWalk_inl (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l) :
    IsWalk X.esrc X.etgt x (l.map (mapStep Sum.inl)) :=
  (isWalk_map (src' := X.esrc) (tgt' := X.etgt) id Sum.inl (fun _ => rfl) (fun _ => rfl)
    Function.injective_id x l).mpr h

lemma walkEnd_inl (x : K.V) (l : List (K.E × Bool)) :
    walkEnd X.esrc X.etgt x (l.map (mapStep Sum.inl)) = walkEnd K.src K.tgt x l :=
  walkEnd_map (src' := X.esrc) (tgt' := X.etgt) id Sum.inl (fun _ => rfl) (fun _ => rfl) x l

/-- The walk of a 2-cell of the expansion. -/
def ewalk : K.F ⊕ (G ⧸ H) → List ((K.E ⊕ (G ⧸ H)) × Bool) :=
  Sum.elim (fun σ => (K.walk σ).map (mapStep Sum.inl))
    (fun c => (Sum.inr c, true) :: (X.γN c).map (mapStep Sum.inl))

/-- **The expansion.** -/
@[reducible] def expansion : CombComplex G where
  V := K.V
  E := K.E ⊕ (G ⧸ H)
  F := K.F ⊕ (G ⧸ H)
  src := X.esrc
  tgt := X.etgt
  smul_src g e := by
    rcases e with e | c
    · exact K.smul_src g e
    · exact X.srcN_smul g c
  smul_tgt g e := by
    rcases e with e | c
    · exact K.smul_tgt g e
    · exact X.tgtN_smul g c
  base := Sum.elim K.base X.srcN
  walk := X.ewalk
  isWalk σ := by
    rcases σ with σ | c
    · exact X.isWalk_inl _ _ (K.isWalk σ)
    · exact ⟨rfl, X.isWalk_inl _ _ (X.isWalk_γN c)⟩
  closed σ := by
    rcases σ with σ | c
    · show walkEnd X.esrc X.etgt _ ((K.walk σ).map (mapStep Sum.inl)) = _
      rw [X.walkEnd_inl]; exact K.closed σ
    · show walkEnd X.esrc X.etgt (X.tgtN c) ((X.γN c).map (mapStep Sum.inl)) = X.srcN c
      rw [X.walkEnd_inl, X.walkEnd_γN]
  smul_base g σ := by
    rcases σ with σ | c
    · exact K.smul_base g σ
    · exact X.srcN_smul g c
  smul_walk g σ := by
    rcases σ with σ | c
    · show ((K.walk (g • σ)).map (mapStep Sum.inl)) = _
      rw [K.smul_walk]
      simp only [ewalk, Sum.elim_inl, List.map_map]
      rfl
    · show (Sum.inr (g • c), true) :: (X.γN (g • c)).map (mapStep Sum.inl) = _
      rw [X.γN_smul]
      simp only [ewalk, Sum.elim_inr, List.map_cons, List.map_map]
      rfl

/-! ### Acyclicity -/

lemma d2_inl (w : K.E →₀ ℤ) : X.expansion.d 2 (mapDomain Sum.inl w) = K.d 2 w := by
  change CDCompact.Tree.bd X.esrc X.etgt (mapDomain Sum.inl w) = CDCompact.Tree.bd K.src K.tgt w
  rw [Graph.bd_mapDomain (src' := X.esrc) (tgt' := X.etgt) id Sum.inl (fun _ => rfl) (fun _ => rfl),
    mapDomain_id]

lemma d3_inl (w : K.F →₀ ℤ) :
    X.expansion.d 3 (mapDomain Sum.inl w) = mapDomain Sum.inl (K.d 3 w) := by
  induction w using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [mapDomain_add, map_add, ha, hb, map_add, mapDomain_add]
  | single σ n =>
    rw [mapDomain_single, d_three_single, d_three_single, mapDomain_smul]
    change n • walkChain ((K.walk σ).map (mapStep Sum.inl)) = _
    rw [walkChain_map']

lemma d3_inr (c : G ⧸ H) (n : ℤ) : X.expansion.d 3 (single (Sum.inr c) n) =
    n • (single (Sum.inr c) 1 + mapDomain Sum.inl (walkChain (X.γN c))) := by
  rw [d_three_single]
  change n • walkChain ((Sum.inr c, true) :: (X.γN c).map (mapStep Sum.inl)) = _
  rw [walkChain, walkChain_map']
  simp

lemma d3_apply_inr (x : (K.F ⊕ (G ⧸ H)) →₀ ℤ) (c : G ⧸ H) :
    X.expansion.d 3 x (Sum.inr c) = x (Sum.inr c) := by
  classical
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, Finsupp.add_apply, ha, hb, Finsupp.add_apply]
  | single σ n =>
    rcases σ with σ | c'
    · rw [show (single (Sum.inl σ) n : (K.F ⊕ (G ⧸ H)) →₀ ℤ) = mapDomain Sum.inl (single σ n) by
        rw [mapDomain_single], X.d3_inl, mapDomain_of_notMem_range _ _ (by simp),
        mapDomain_of_notMem_range _ _ (by simp)]
    · rw [X.d3_inr, Finsupp.smul_apply, Finsupp.add_apply,
        mapDomain_of_notMem_range _ _ (by simp), add_zero]
      by_cases hc : c' = c
      · subst hc; simp
      · have hne : (Sum.inr c' : K.E ⊕ (G ⧸ H)) ≠ Sum.inr c := fun h => hc (Sum.inr_injective h)
        have hne' : (Sum.inr c' : K.F ⊕ (G ⧸ H)) ≠ Sum.inr c := fun h => hc (Sum.inr_injective h)
        simp [hne, hne']

/-- **Equivariant expansions preserve acyclicity.** -/
theorem acyclic_expansion (hK : K.Acyclic) : X.expansion.Acyclic := by
  intro m z' _ hz'
  match m with
  | 0 =>
    obtain ⟨w, -, hw⟩ := hK 0 z' trivial hz'
    refine ⟨w, trivial, ?_⟩
    change X.expansion.d 1 w = z'
    change K.d 1 w = z' at hw
    rw [d_one_apply] at hw ⊢
    exact hw
  | 1 =>
    have hz : K.d 1 z' = 0 := by
      change X.expansion.d 1 z' = 0 at hz'
      rw [d_one_apply] at hz' ⊢
      exact hz'
    obtain ⟨w, -, hw⟩ := hK 1 z' trivial hz
    exact ⟨mapDomain Sum.inl w, trivial, (X.d2_inl w).trans hw⟩
  | 2 =>
    let a : (G ⧸ H) →₀ ℤ := comapDomain Sum.inr z' Sum.inr_injective.injOn
    let s : (K.F ⊕ (G ⧸ H)) →₀ ℤ := mapDomain Sum.inr a
    let z'' := z' - X.expansion.d 3 s
    have hinr : ∀ c, z'' (Sum.inr c) = 0 := by
      intro c
      simp only [z'', Finsupp.sub_apply, X.d3_apply_inr, s,
        mapDomain_apply_of_injective Sum.inr_injective, a, comapDomain_apply, sub_self]
    have heq := (mapDomain_inl_comapDomain_inl z'' hinr).symm
    set zK := comapDomain Sum.inl z'' Sum.inl_injective.injOn
    have hdz : K.d 2 zK = 0 := by
      rw [← X.d2_inl, ← heq]
      simp only [z'', map_sub]
      change X.expansion.d 2 z' - X.expansion.d 2 (X.expansion.d 3 s) = 0
      rw [show X.expansion.d 2 z' = 0 from hz', X.expansion.dd 2 s, sub_self]
    obtain ⟨w, -, hw⟩ := hK 2 zK trivial hdz
    refine ⟨mapDomain Sum.inl w + s, trivial, ?_⟩
    change X.expansion.d 3 (mapDomain Sum.inl w + s) = z'
    rw [map_add, X.d3_inl]
    change mapDomain Sum.inl (K.d 3 w) + _ = _
    rw [hw, ← heq]
    simp [z'']
  | 3 =>
    have hinr : ∀ c, z' (Sum.inr c) = 0 := by
      intro c
      rw [← X.d3_apply_inr]
      exact congrArg (fun f => f (Sum.inr c)) hz'
    have heq := (mapDomain_inl_comapDomain_inl z' hinr).symm
    set zK := comapDomain Sum.inl z' Sum.inl_injective.injOn
    have hdz : K.d 3 zK = 0 := by
      apply mapDomain_injective Sum.inl_injective
      rw [← X.d3_inl, ← heq, mapDomain_zero]
      exact hz'
    obtain ⟨w, -, hw⟩ := hK 3 zK trivial hdz
    have hzK : zK = 0 := by rw [← hw]; rfl
    refine ⟨0, trivial, ?_⟩
    rw [map_zero]
    change (0 : (K.F ⊕ (G ⧸ H)) →₀ ℤ) = z'
    rw [heq, hzK, mapDomain_zero]
  | k + 4 =>
    refine ⟨0, trivial, ?_⟩
    ext x
    exact isEmptyElim (α := PEmpty) x

lemma hasFixedVertex_expansion_iff : X.expansion.HasFixedVertex ↔ K.HasFixedVertex := Iff.rfl

/-! ### `π₁` -/

/-- The inclusion `K → K ∪ cells` on free groupoids. -/
noncomputable def incl : GMap K X.expansion where
  fV := id
  fE e := edgeHom X.expansion (Sum.inl e)

lemma Fm_walkHom_inl_aux : ∀ (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l)
    (l' : List ((K.E ⊕ (G ⧸ H)) × Bool)) (hl : l.map (mapStep Sum.inl) = l')
    (h' : IsWalk X.esrc X.etgt x l')
    (he : vtx X.expansion (walkEnd X.esrc X.etgt x l') = vtx X.expansion (walkEnd K.src K.tgt x l)),
    X.incl.Fm (walkHom K x l h) = walkHom X.expansion x l' h' ≫ eqToHom he
  | x, [], h, l', hl, h', he => by
    subst hl
    show X.incl.Fm (𝟙 (vtx K x)) = 𝟙 _ ≫ eqToHom _
    rw [X.incl.Fm_id, Category.id_comp]
    rfl
  | _, (e, b) :: l, ⟨rfl, h2⟩, l', hl, h', he => by
    rw [List.map_cons] at hl
    subst hl
    have ih := Fm_walkHom_inl_aux _ l h2 _ rfl h'.2 (by rw [X.walkEnd_inl])
    simp only [walkHom]
    erw [GMap.Fm_comp, GMap.Fm_comp, ih, eqToHom_refl, GMap.Fm_id, Category.id_comp]
    cases b
    · erw [GMap.Fm_step_false]
      have hX : ∀ h : vtx X.expansion (stStart K.src K.tgt (e, false)) =
          vtx X.expansion (stStart X.esrc X.etgt (mapStep Sum.inl (e, false))),
          eqToHom h = 𝟙 _ := fun h => rfl
      erw [hX, Category.id_comp, Category.assoc]
      rfl
    · erw [GMap.Fm_step_true]
      have hX : ∀ h : vtx X.expansion (stStart K.src K.tgt (e, true)) =
          vtx X.expansion (stStart X.esrc X.etgt (mapStep Sum.inl (e, true))),
          eqToHom h = 𝟙 _ := fun h => rfl
      erw [hX, Category.id_comp, Category.assoc]
      rfl

lemma Fm_walkHom_inl (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l) :
    X.incl.Fm (walkHom K x l h) =
      walkHom X.expansion x (l.map (mapStep Sum.inl)) (X.isWalk_inl x l h) ≫
        eqToHom (congrArg (vtx X.expansion) (X.walkEnd_inl x l)) :=
  X.Fm_walkHom_inl_aux x l h _ rfl _ _

lemma respectsRels (v₀ : K.V) : X.incl.RespectsRels v₀ := by
  intro σ
  unfold loop
  rw [GMap.Fm_comp, GMap.Fm_eqToHom _ (K.closed σ), X.Fm_walkHom_inl]
  refine killed_of_eq (killed_loop (K' := X.expansion) (Sum.inl σ)) ?_
  unfold loop
  erw [Category.assoc, eqToHom_trans]
  rfl

/-- The translate of `γ`, as a morphism of `K` from `g x₁` to `g x₀`. -/
noncomputable def γHom (c : G ⧸ H) : vtx K (X.tgtN c) ⟶ vtx K (X.srcN c) :=
  walkHom K (X.tgtN c) (X.γN c) (X.isWalk_γN c) ≫ eqToHom (congrArg (vtx K) (X.walkEnd_γN c))

/-- The attaching loop of a new 2-cell is the new edge followed by the image of `gγ`. -/
lemma loop_inr (c : G ⧸ H) :
    loop X.expansion (Sum.inr c) = edgeHom X.expansion (Sum.inr c) ≫ X.incl.Fm (X.γHom c) := by
  unfold γHom
  rw [GMap.Fm_comp, GMap.Fm_eqToHom _ (X.walkEnd_γN c), X.Fm_walkHom_inl]
  unfold loop
  show (eqToHom _ ≫ edgeHom X.expansion (Sum.inr c) ≫ walkHom X.expansion (X.tgtN c)
    ((X.γN c).map (mapStep Sum.inl)) _) ≫ eqToHom _ = _
  have hX : ∀ h : vtx X.expansion (X.expansion.base (Sum.inr c)) =
      vtx X.expansion (stStart X.esrc X.etgt (Sum.inr c, true)), eqToHom h = 𝟙 _ := fun h => rfl
  erw [hX, Category.id_comp, Category.assoc, Category.assoc, eqToHom_trans]
  rfl

/-- **Expansions are onto on `π₁`** (in fact isomorphisms). -/
theorem pi1_expansion_surjective (hK : K.Acyclic) (v₀ : K.V) :
    Function.Surjective (X.incl.pi1Hom (X.respectsRels v₀)) := by
  let p : ∀ x : K.V, vtx K v₀ ⟶ vtx K x := fun x => (hom_of_acyclic hK v₀ x).some
  let c : ∀ y : X.expansion.V, vtx X.expansion (X.incl.fV v₀) ⟶ vtx X.expansion y :=
    fun y => X.incl.Fm (p y)
  refine X.incl.pi1Hom_surjective_of_connectors' _ c
    (Subgroup.mem_sup_left (MonoidHom.mem_range.mpr ⟨toEnd (p v₀), rfl⟩)) ?_
  intro e'
  rcases e' with e | d
  · refine Subgroup.mem_sup_left (MonoidHom.mem_range.mpr
      ⟨toEnd (p (K.src e) ≫ edgeHom K e ≫ Groupoid.inv (p (K.tgt e))), ?_⟩)
    show X.incl.Fm (p (K.src e) ≫ edgeHom K e ≫ Groupoid.inv (p (K.tgt e))) = _
    rw [GMap.Fm_comp, GMap.Fm_comp, GMap.Fm_inv, GMap.Fm_edge]
    rfl
  · -- the new edge is `loop ≫ γ⁻¹`
    have hedge : edgeHom X.expansion (Sum.inr d) =
        loop X.expansion (Sum.inr d) ≫ Groupoid.inv (X.incl.Fm (X.γHom d)) :=
      eq_comp_ginv_of (X.loop_inr d)
    have hsplit : tl c (edgeHom X.expansion (Sum.inr d)) =
        toEnd (c (X.srcN d) ≫ Groupoid.inv (X.incl.Fm (X.γHom d)) ≫
          Groupoid.inv (c (X.tgtN d))) *
        tether X.expansion (X.incl.fV v₀) (c (X.srcN d)) (loop X.expansion (Sum.inr d)) := by
      show c (X.srcN d) ≫ edgeHom X.expansion (Sum.inr d) ≫ Groupoid.inv (c (X.tgtN d)) =
        (c (X.srcN d) ≫ loop X.expansion (Sum.inr d) ≫ Groupoid.inv (c (X.srcN d))) ≫
          (c (X.srcN d) ≫ Groupoid.inv (X.incl.Fm (X.γHom d)) ≫ Groupoid.inv (c (X.tgtN d)))
      rw [hedge]
      exact split_conj _ _ _ _
    show tl c (edgeHom X.expansion (Sum.inr d)) ∈ _
    rw [hsplit]
    refine mul_mem (Subgroup.mem_sup_left (MonoidHom.mem_range.mpr
      ⟨toEnd (p (X.srcN d) ≫ Groupoid.inv (X.γHom d) ≫ Groupoid.inv (p (X.tgtN d))), ?_⟩))
      (Subgroup.mem_sup_right (killed_loop (K' := X.expansion) (v₀' := X.incl.fV v₀) (Sum.inr d)
        (c (X.srcN d))))
    show X.incl.Fm (p (X.srcN d) ≫ Groupoid.inv (X.γHom d) ≫ Groupoid.inv (p (X.tgtN d))) = _
    rw [GMap.Fm_comp, GMap.Fm_comp, GMap.Fm_inv, GMap.Fm_inv]
    rfl

end ExpData

end CDCompact.Comb.CombComplex
