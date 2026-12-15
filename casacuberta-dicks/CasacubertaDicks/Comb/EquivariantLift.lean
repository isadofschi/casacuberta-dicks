/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Lifting
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Pi1Functor
import CasacubertaDicks.Comb.UniversalCover

/-!
# The equivariant lift

Let `f : Z → K` be an equivariant cell map with `Z` simply connected and `K` connected, and let
`p : U → K` be a universal cover (`exists_universalCover`). Fix `z₀ ∈ Z` and a lift
`f̃ : Z → U` of `f` (`CDCompact.Comb.liftingCriterion`). For `g ∈ G` let `act K g : K → K` be
the action of `g`, and let `T g : U → U` be the lift of `act K g ∘ p` with
`T g (f̃ z₀) = f̃ (g z₀)`. By uniqueness of lifts (`lift_eq`):

* `T g ∘ f̃ = f̃ ∘ act Z g` (`Setup.T_ft`),
* `T 1 = id` (`Setup.T_one`) and `T (g h) = T g ∘ T h` (`Setup.T_mul`).

`T g` collapses no 2-cell because `p ∘ T g = act K g ∘ p` collapses none. So the cells of `U` carry
a `G`-action, and `Setup.cover` is `U` with this action. The covering map and `f̃` stay the same
cell by cell, and they are equivariant (`exists_equivariantLift`). This is the step of the tower
argument where `g` lifts uniquely to `g̃` with `g̃ f̃ = f̃ g`, and `g ↦ g̃` is a homomorphism.

Everything except the final theorem lives in the namespace `CasacubertaDicks.Comb.EqLift`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Comb

namespace EqLift

/-! ### Generalities on cell maps -/

section General

variable {Γ Γ' Γ'' Γ''' : Type} [Group Γ] [Group Γ'] [Group Γ''] [Group Γ''']
  {A : CombComplex Γ} {B : CombComplex Γ'} {C : CombComplex Γ''} {D : CombComplex Γ'''}

lemma cellMap_ext {f₁ f₂ : CellMap A B} (hV : f₁.fV = f₂.fV) (hE : f₁.fE = f₂.fE)
    (hF : f₁.fF = f₂.fF) : f₁ = f₂ := by
  rcases f₁ with ⟨fV₁, fE₁, fF₁, _, _, _, _, _⟩
  rcases f₂ with ⟨fV₂, fE₂, fF₂, _, _, _, _, _⟩
  dsimp only at hV hE hF
  subst hV hE hF
  rfl

/-- The identity cell map. -/
def idMap (A : CombComplex Γ) : CellMap A A where
  fV := id
  fE := id
  fF := some
  src_fE _ := rfl
  tgt_fE _ := rfl
  base_fF σ τ h := by obtain rfl := Option.some.inj h; rfl
  walk_fF σ τ h := by
    obtain rfl := Option.some.inj h
    exact (List.map_id _).symm
  collapse σ h := by cases h

lemma comp_id (f : CellMap A B) : f.comp (idMap A) = f := cellMap_ext rfl rfl rfl

lemma comp_assoc (f₃ : CellMap C D) (f₂ : CellMap B C) (f₁ : CellMap A B) :
    f₃.comp (f₂.comp f₁) = (f₃.comp f₂).comp f₁ :=
  cellMap_ext rfl rfl (funext fun σ => by
    show ((f₁.fF σ).bind f₂.fF).bind f₃.fF = (f₁.fF σ).bind (fun τ => (f₂.fF τ).bind f₃.fF)
    cases f₁.fF σ <;> rfl)

lemma eq_comp_of_isComp {h : CellMap A C} {f : CellMap A B} {f' : CellMap B C}
    (hc : CellMap.IsComp h f f') : h = f'.comp f :=
  cellMap_ext (funext hc.fV) (funext hc.fE) (funext hc.fF)

/-- Uniqueness of lifts, in the form used below: two maps out of a simply connected complex with
the same composite with a covering, agreeing at one vertex, are equal. -/
lemma lift_eq {p : CellMap C B} (hp : p.IsCovering) (hA : SimplyConnected A)
    {f₁ f₂ : CellMap A C} (h : p.comp f₁ = p.comp f₂) (a : A.V) (h0 : f₁.fV a = f₂.fV a) :
    f₁ = f₂ := by
  obtain ⟨f', -, -, hu⟩ :=
    liftingCriterion Γ Γ' Γ'' A B C p (p.comp f₁) hp hA a (f₁.fV a) rfl
  have h1 := hu f₁ (CellMap.isComp_comp p f₁) rfl
  have h2 := hu f₂ (by rw [h]; exact CellMap.isComp_comp p f₂) h0.symm
  exact cellMap_ext (h1.1.trans h2.1.symm) (h1.2.1.trans h2.2.1.symm)
    (h1.2.2.trans h2.2.2.symm)

end General

/-! ### The action of a group element as a cell map -/

section Act

variable {G : Type} [Group G]

/-- The action of `g` on `K`, as a cell map. -/
def act (K : CombComplex G) (g : G) : CellMap K K where
  fV v := g • v
  fE e := g • e
  fF σ := some (g • σ)
  src_fE e := K.smul_src g e
  tgt_fE e := K.smul_tgt g e
  base_fF σ τ h := by obtain rfl := Option.some.inj h; exact K.smul_base g σ
  walk_fF σ τ h := by obtain rfl := Option.some.inj h; exact K.smul_walk g σ
  collapse σ h := by cases h

lemma act_one_comp {Γ : Type} [Group Γ] {A : CombComplex Γ} (K : CombComplex G)
    (q : CellMap A K) : (act K (1 : G)).comp q = q :=
  cellMap_ext (funext fun v => one_smul G (q.fV v)) (funext fun e => one_smul G (q.fE e))
    (funext fun σ => by
      show (q.fF σ).bind (fun τ => some ((1 : G) • τ)) = q.fF σ
      cases q.fF σ with
      | none => rfl
      | some τ => exact congrArg some (one_smul G τ))

lemma act_comp_act (K : CombComplex G) (g h : G) :
    (act K g).comp (act K h) = act K (g * h) :=
  cellMap_ext (funext fun v => (mul_smul g h v).symm) (funext fun e => (mul_smul g h e).symm)
    (funext fun σ => congrArg some (mul_smul g h σ).symm)

lemma comp_act_of_equivariant {Z K : CombComplex G} (f : CellMap Z K) (hf : f.Equivariant)
    (g : G) : f.comp (act Z g) = (act K g).comp f :=
  cellMap_ext (funext fun v => hf.fV g v) (funext fun e => hf.fE g e) (funext fun σ => by
    show f.fF (g • σ) = (f.fF σ).bind (fun τ => some (g • τ))
    rw [hf.fF]
    cases f.fF σ <;> rfl)

end Act

/-! ### The construction -/

/-- The data of the construction: an equivariant `f : Z → K` with `Z` simply connected, a
universal cover `p : U → K`, a lift `ft` of `f`, and a base vertex `z₀`. -/
structure Setup (G : Type) [Group G] where
  Z : CombComplex G
  K : CombComplex G
  f : CellMap Z K
  hf : f.Equivariant
  hZ : SimplyConnected Z
  U : CombComplex PUnit
  p : CellMap U K
  hp : p.IsCovering
  hU : SimplyConnected U
  ft : CellMap Z U
  hft : p.comp ft = f
  z₀ : Z.V

namespace Setup

variable {G : Type} [Group G] (S : Setup G)

lemma fV_ft (z : S.Z.V) : S.p.fV (S.ft.fV z) = S.f.fV z :=
  congrFun (congrArg CellMap.fV S.hft) z

lemma T_exists (g : G) : ∃ T : CellMap S.U S.U,
    CellMap.IsComp ((act S.K g).comp S.p) T S.p ∧ T.fV (S.ft.fV S.z₀) = S.ft.fV (g • S.z₀) := by
  obtain ⟨T, h1, h2, -⟩ := liftingCriterion PUnit G PUnit S.U S.K S.U S.p ((act S.K g).comp S.p)
    S.hp S.hU (S.ft.fV S.z₀) (S.ft.fV (g • S.z₀)) (by
      show S.p.fV (S.ft.fV (g • S.z₀)) = g • S.p.fV (S.ft.fV S.z₀)
      rw [S.fV_ft, S.fV_ft, S.hf.fV])
  exact ⟨T, h1, h2⟩

/-- The lift `g̃ : U → U` of `act K g ∘ p` sending `f̃ z₀` to `f̃ (g z₀)`. -/
noncomputable def T (g : G) : CellMap S.U S.U := Classical.choose (S.T_exists g)

lemma T_comp (g : G) : S.p.comp (S.T g) = (act S.K g).comp S.p :=
  (eq_comp_of_isComp (Classical.choose_spec (S.T_exists g)).1).symm

lemma T_base (g : G) : (S.T g).fV (S.ft.fV S.z₀) = S.ft.fV (g • S.z₀) :=
  (Classical.choose_spec (S.T_exists g)).2

/-- `g̃ ∘ f̃ = f̃ ∘ g`. -/
lemma T_ft (g : G) : (S.T g).comp S.ft = S.ft.comp (act S.Z g) := by
  refine lift_eq S.hp S.hZ ?_ S.z₀ (S.T_base g)
  rw [comp_assoc, S.T_comp, ← comp_assoc, S.hft, comp_assoc, S.hft,
    comp_act_of_equivariant _ S.hf]

lemma T_one : S.T 1 = idMap S.U := by
  refine lift_eq S.hp S.hU ?_ (S.ft.fV S.z₀) ?_
  · rw [S.T_comp, act_one_comp, comp_id]
  · rw [S.T_base, one_smul]; rfl

lemma T_mul (g h : G) : S.T (g * h) = (S.T g).comp (S.T h) := by
  refine lift_eq S.hp S.hU ?_ (S.ft.fV S.z₀) ?_
  · rw [S.T_comp, comp_assoc, S.T_comp, ← comp_assoc, S.T_comp, comp_assoc, act_comp_act]
  · show _ = (S.T g).fV ((S.T h).fV (S.ft.fV S.z₀))
    rw [S.T_base, S.T_base, mul_smul]
    exact (congrFun (congrArg CellMap.fV (S.T_ft g)) (h • S.z₀)).symm

lemma T_fF_isSome (g : G) (σ : S.U.F) : ∃ τ, (S.T g).fF σ = some τ := by
  have h := congrFun (congrArg CellMap.fF (S.T_comp g)) σ
  change ((S.T g).fF σ).bind S.p.fF = (S.p.fF σ).bind (act S.K g).fF at h
  cases hT : (S.T g).fF σ with
  | some τ => exact ⟨τ, rfl⟩
  | none =>
    exfalso
    obtain ⟨τ, hτ⟩ := Option.ne_none_iff_exists'.mp (S.hp.noCollapse σ)
    rw [hT, hτ] at h
    cases h

/-- The action of `g` on the 2-cells of `U`. -/
noncomputable def smulF (g : G) (σ : S.U.F) : S.U.F := ((S.T g).fF σ).getD σ

lemma T_fF (g : G) (σ : S.U.F) : (S.T g).fF σ = some (S.smulF g σ) := by
  obtain ⟨τ, h⟩ := S.T_fF_isSome g σ
  unfold smulF
  rw [h]
  rfl

/-- The action on vertices. -/
noncomputable def mulV : MulAction G S.U.V where
  smul g u := (S.T g).fV u
  one_smul u := by show (S.T 1).fV u = u; rw [S.T_one]; rfl
  mul_smul g h u := by
    show (S.T (g * h)).fV u = (S.T g).fV ((S.T h).fV u)
    rw [S.T_mul]; rfl

/-- The action on edges. -/
noncomputable def mulE : MulAction G S.U.E where
  smul g e := (S.T g).fE e
  one_smul e := by show (S.T 1).fE e = e; rw [S.T_one]; rfl
  mul_smul g h e := by
    show (S.T (g * h)).fE e = (S.T g).fE ((S.T h).fE e)
    rw [S.T_mul]; rfl

/-- The action on 2-cells. -/
noncomputable def mulF : MulAction G S.U.F where
  smul g σ := S.smulF g σ
  one_smul σ := by
    show S.smulF 1 σ = σ
    apply Option.some.inj
    rw [← S.T_fF, S.T_one]
    rfl
  mul_smul g h σ := by
    show S.smulF (g * h) σ = S.smulF g (S.smulF h σ)
    apply Option.some.inj
    rw [← S.T_fF, S.T_mul]
    show ((S.T h).fF σ).bind (S.T g).fF = _
    rw [S.T_fF h σ]
    exact S.T_fF g _

/-- The universal cover `U` with the lifted `G`-action. -/
noncomputable def cover : CombComplex G where
  V := S.U.V
  E := S.U.E
  F := S.U.F
  actV := S.mulV
  actE := S.mulE
  actF := S.mulF
  src := S.U.src
  tgt := S.U.tgt
  smul_src g e := (S.T g).src_fE e
  smul_tgt g e := (S.T g).tgt_fE e
  base := S.U.base
  walk := S.U.walk
  isWalk := S.U.isWalk
  closed := S.U.closed
  smul_base g σ := (S.T g).base_fF σ _ (S.T_fF g σ)
  smul_walk g σ := (S.T g).walk_fF σ _ (S.T_fF g σ)

/-- The covering map, on the cover with the lifted action. -/
noncomputable def p' : CellMap S.cover S.K where
  fV := S.p.fV
  fE := S.p.fE
  fF := S.p.fF
  src_fE := S.p.src_fE
  tgt_fE := S.p.tgt_fE
  base_fF := S.p.base_fF
  walk_fF := S.p.walk_fF
  collapse := S.p.collapse

/-- The lift of `f`, into the cover with the lifted action. -/
noncomputable def f' : CellMap S.Z S.cover where
  fV := S.ft.fV
  fE := S.ft.fE
  fF := S.ft.fF
  src_fE := S.ft.src_fE
  tgt_fE := S.ft.tgt_fE
  base_fF := S.ft.base_fF
  walk_fF := S.ft.walk_fF
  collapse := S.ft.collapse

/-- `S.cover` and `S.U` have different acting groups, so this is checked field by field. -/
lemma p'_isCovering : S.p'.IsCovering :=
  ⟨S.hp.surjV, S.hp.noCollapse, S.hp.liftSrc, S.hp.liftTgt, S.hp.liftFace⟩

/-- The identity on cells, `S.cover → S.U`. -/
def toU : CellMap S.cover S.U where
  fV := id
  fE := id
  fF := some
  src_fE _ := rfl
  tgt_fE _ := rfl
  base_fF := (idMap S.U).base_fF
  walk_fF := (idMap S.U).walk_fF
  collapse σ h := by cases h

/-- The identity on cells, `S.U → S.cover`. -/
def ofU : CellMap S.U S.cover where
  fV := id
  fE := id
  fF := some
  src_fE _ := rfl
  tgt_fE _ := rfl
  base_fF := (idMap S.U).base_fF
  walk_fF := (idMap S.U).walk_fF
  collapse σ h := by cases h

/-- `π₁` of `S.cover` is not definitionally that of `S.U` (the acting groups differ), so we use
the retract lemma with the identity maps. -/
lemma cover_simplyConnected : SimplyConnected S.cover :=
  ⟨⟨S.hU.1.1, S.hU.1.2⟩, fun v₀ => CellMap.subsingleton_pi1_of_retract S.toU S.ofU
    (fun _ => rfl) (fun _ => rfl) v₀ (S.hU.2 v₀)⟩

lemma p_fF_smulF (g : G) (σ : S.U.F) :
    S.p.fF (S.smulF g σ) = (S.p.fF σ).map (fun τ => g • τ) := by
  have h := congrFun (congrArg CellMap.fF (S.T_comp g)) σ
  change ((S.T g).fF σ).bind S.p.fF = (S.p.fF σ).bind (fun τ => some (g • τ)) at h
  rw [S.T_fF] at h
  refine h.trans ?_
  cases S.p.fF σ <;> rfl

lemma p'_equivariant : S.p'.Equivariant where
  fV g v := congrFun (congrArg CellMap.fV (S.T_comp g)) v
  fE g e := congrFun (congrArg CellMap.fE (S.T_comp g)) e
  fF g σ := S.p_fF_smulF g σ

lemma f'_equivariant : S.f'.Equivariant where
  fV g z := (congrFun (congrArg CellMap.fV (S.T_ft g)) z).symm
  fE g e := (congrFun (congrArg CellMap.fE (S.T_ft g)) e).symm
  fF g σ := by
    have h := congrFun (congrArg CellMap.fF (S.T_ft g)) σ
    change (S.ft.fF σ).bind (S.T g).fF = S.ft.fF (g • σ) at h
    show S.ft.fF (g • σ) = (S.ft.fF σ).map (S.smulF g)
    refine h.symm.trans ?_
    cases S.ft.fF σ with
    | none => rfl
    | some τ => exact S.T_fF g τ

lemma isComp : CellMap.IsComp S.f S.f' S.p' where
  fV z := (congrFun (congrArg CellMap.fV S.hft) z).symm
  fE e := (congrFun (congrArg CellMap.fE S.hft) e).symm
  fF σ := (congrFun (congrArg CellMap.fF S.hft) σ).symm

lemma result : ∃ (K' : CombComplex G) (p : CellMap K' S.K) (f' : CellMap S.Z K'),
    p.IsUniversalCover ∧ p.Equivariant ∧ f'.Equivariant ∧ CellMap.IsComp S.f f' p :=
  ⟨S.cover, S.p', S.f', ⟨S.p'_isCovering, S.cover_simplyConnected⟩, S.p'_equivariant,
    S.f'_equivariant, S.isComp⟩

end Setup

end EqLift

open EqLift in
/-- **The equivariant lift.** Let `f : Z → K` be an equivariant cell map with `Z` simply connected
and `K` connected. Then the universal cover of `K` carries a `G`-action for which the covering map
and a lift of `f` are equivariant. In formulas, `g̃ f̃ = f̃ g`; explicitly
`g̃ (v, [c]) = (g v, [f(q_g) · g c])`, where `q_g` is a path `z₀ → g z₀` in `Z`. -/
theorem exists_equivariantLift (G : Type) [Group G] (Z K : CombComplex G) (f : CellMap Z K)
    (hf : f.Equivariant) (hZ : SimplyConnected Z) (hK : Connected K) :
    ∃ (K' : CombComplex G) (p : CellMap K' K) (f' : CellMap Z K'),
      p.IsUniversalCover ∧ p.Equivariant ∧ f'.Equivariant ∧ CellMap.IsComp f f' p := by
  obtain ⟨U, p, hp, hU⟩ := exists_universalCover G K hK
  obtain ⟨z₀⟩ := hZ.1.1
  obtain ⟨u₀, hu₀⟩ := hp.surjV (f.fV z₀)
  obtain ⟨ft, hft, -, -⟩ := liftingCriterion G G PUnit Z K U p f hp hZ z₀ u₀ hu₀
  exact (Setup.mk Z K f hf hZ U p hp hU ft (eq_comp_of_isComp hft).symm z₀).result

end CasacubertaDicks.Comb

