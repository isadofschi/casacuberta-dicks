/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Comb.UniversalCover.Construction

/-!
# Every connected complex has a universal cover

The cover `UCover.cover K v₀` and the projection `UCover.proj K v₀` are built in
`CasacubertaDicks.Comb.UniversalCover.Construction`. Here we prove:

* `act_Fm` (monodromy): a morphism `m : P ⟶ Q` of the cover's free groupoid transports the point
  of `P` to the point of `Q`, by its projection: `act (Fm m) P.2 = Q.2`.
* `liftHom_fst`: the path lift (`CDCompact.Comb.CellMap.liftHom`) of `q` from `(v, x)`
  ends at `(w, act q x)`.
* `cover_connected`: every point `(v, [c])` is reached from the base point by lifting `c`.
* `cover_simplyConnected`: a loop `ℓ` at the base point projects into `N = rels K v₀`
  (monodromy). Every generator `p ≫ loop σ ≫ p⁻¹` of `N` is the projection of a relator of the
  cover (lift `p`, then the face `(σ, [p])`), and `relSet` is conjugation-closed, so
  `N ⊆ proj (rels cover)`. The projection is faithful (`toGMap_Fm_injective`), so `ℓ` is a
  relator. Other base points follow by conjugation (`mem_rels_of_conj`).
* `exists_universalCover`: every connected complex has a universal cover.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex IsGGraph

noncomputable section

namespace CasacubertaDicks.Comb


namespace UCover

variable {Γ : Type} [Group Γ] {K : CombComplex Γ} {v₀ : K.V}

lemma act_conj_self {v w : K.V} (h1 : v = v) (q : vtx K v ⟶ vtx K w) (h2 : w = w)
    (x : Pt K v₀ v) :
    act (eqToHom (congrArg (vtx K) h1) ≫ q ≫ eqToHom (congrArg (vtx K) h2)) x = act q x := by
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id]

lemma act_inv_conj_self {v w : K.V} (h1 : v = v) (q : vtx K v ⟶ vtx K w) (h2 : w = w)
    (x : Pt K v₀ v) :
    act (Groupoid.inv (eqToHom (congrArg (vtx K) h1) ≫ q ≫ eqToHom (congrArg (vtx K) h2)))
      (act q x) = x := by
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id]
  exact act_inv_act q x

/-- **Monodromy**: a morphism of the cover transports points by its projection. -/
theorem act_Fm {P Q : (cover K v₀).V} (m : vtx (cover K v₀) P ⟶ vtx (cover K v₀) Q) :
    act (v := P.1) (w := Q.1) ((proj K v₀).toGMap.Fm m) P.2 = Q.2 := by
  induction m using Quiver.FreeGroupoid.induction_on with
  | nil x =>
    erw [GMap.Fm_id]
    exact act_id _
  | pos q f ih =>
    obtain ⟨e', rfl, rfl⟩ := f
    erw [GMap.Fm_comp, act_comp, ih, GMap.Fm_edge]
    exact act_conj_self rfl _ rfl _
  | neg q f ih =>
    obtain ⟨e', rfl, rfl⟩ := f
    erw [GMap.Fm_comp, act_comp, ih, GMap.Fm_inv, GMap.Fm_edge]
    exact act_inv_conj_self rfl _ rfl _

variable (hp : (proj K v₀).IsCovering)

/-- **End point of a lift**: lifting `q` from `(v, x)` ends at `(w, act q x)`. -/
theorem liftHom_fst {w : K.V} (P : (cover K v₀).V) (q : vtx K P.1 ⟶ vtx K w) :
    ((CellMap.liftHom hp q ⟨P, rfl⟩).1.1 : (cover K v₀).V) = ⟨w, act q P.2⟩ := by
  obtain ⟨⟨⟨⟨y1, y2⟩, hY⟩, m⟩, hl⟩ : ∃ s, CellMap.liftHom hp q ⟨P, rfl⟩ = s := ⟨_, rfl⟩
  rw [hl]
  have h1 := CellMap.toGMap_Fm_liftHom hp q _ _ m hl
  have h2 := act_Fm m
  rw [h1] at h2
  change y1 = w at hY
  subst hY
  show (⟨y1, y2⟩ : CV K v₀) = ⟨y1, act q P.2⟩
  exact congrArg (Sigma.mk y1) (h2.symm.trans (act_conj_self rfl q rfl P.2))

variable (K v₀)

/-- The connectivity hypothesis used by `proj_isCovering`. -/
lemma conn_base (hK : Connected K) : ∀ v : K.V, Nonempty (vtx K v₀ ⟶ vtx K v) :=
  fun v => hK.2 v₀ v

variable {K v₀}

include hp in
/-- Every point of the cover is reached from the base point. -/
theorem path_from_base (P : (cover K v₀).V) :
    Nonempty (vtx (cover K v₀) (basePt K v₀) ⟶ vtx (cover K v₀) P) := by
  obtain ⟨v, x⟩ := P
  obtain ⟨c, rfl⟩ := mk_surjective x
  have hf := liftHom_fst hp (basePt K v₀) c
  have e : (⟨v, act c (mk K v₀ (𝟙 _))⟩ : CV K v₀) = ⟨v, mk K v₀ c⟩ := by
    rw [act_mk, Category.id_comp]
  exact ⟨(CellMap.liftHom hp (v := (basePt K v₀).1) c ⟨basePt K v₀, rfl⟩).2 ≫
    eqToHom (congrArg (vtx (cover K v₀)) (hf.trans e))⟩

include hp in
/-- **The cover is connected.** -/
theorem cover_connected : Connected (cover K v₀) :=
  ⟨⟨basePt K v₀⟩, fun P Q =>
    ⟨Groupoid.inv (path_from_base hp P).some ≫ (path_from_base hp Q).some⟩⟩

variable (K v₀) in
/-- The projection on vertex groups at the base point, typed at `v₀`. -/
def projEnd : graphPi1 (cover K v₀) (basePt K v₀) →* graphPi1 K v₀ :=
  (proj K v₀).toGMap.endMap (basePt K v₀)

lemma projEnd_apply (ℓ : graphPi1 (cover K v₀) (basePt K v₀)) :
    projEnd K v₀ ℓ = ((proj K v₀).toGMap.Fm (ℓ : vtx (cover K v₀) (basePt K v₀) ⟶ _) :
      vtx K v₀ ⟶ vtx K v₀) := rfl

/-- A loop at the base point projects into the relators of `K`. -/
lemma projEnd_mem_rels (ℓ : graphPi1 (cover K v₀) (basePt K v₀)) :
    projEnd K v₀ ℓ ∈ rels K v₀ := by
  have h' := act_Fm (ℓ : vtx (cover K v₀) (basePt K v₀) ⟶ _)
  set F : vtx K v₀ ⟶ vtx K v₀ := (proj K v₀).toGMap.Fm ℓ with hF
  have h2 : mk K v₀ (𝟙 (vtx K v₀) ≫ F) = mk K v₀ (𝟙 _) := h'
  have h := mk_eq_mk.mp h2
  have e : ((𝟙 (vtx K v₀) ≫ F) ≫ Groupoid.inv (𝟙 (vtx K v₀))) = F := by
    simp [Groupoid.inv_eq_inv]
  rw [e] at h
  exact h

omit [Group Γ] in
private lemma conj_chain {Γ' : Type} [Group Γ'] {L : CombComplex Γ'} {A B M N : L.V}
    (h0 : vtx L A = vtx L A) (p : vtx L A ⟶ vtx L B) (h1 : vtx L B = vtx L M)
    (h2 : vtx L M = vtx L N) (h3 : vtx L N = vtx L B) (ℓ : vtx L B ⟶ vtx L B)
    (h4 : vtx L B = vtx L N) :
    ((eqToHom h0 ≫ p ≫ eqToHom h1) ≫ eqToHom h2) ≫ (eqToHom h3 ≫ ℓ ≫ eqToHom h4) ≫
      Groupoid.inv ((eqToHom h0 ≫ p ≫ eqToHom h1) ≫ eqToHom h2) =
        p ≫ ℓ ≫ Groupoid.inv p := by
  simp [Groupoid.inv_eq_inv]

include hp in
/-- **The relators of `K` are projections of relators of the cover.** -/
lemma rels_le_map : rels K v₀ ≤ (rels (cover K v₀) (basePt K v₀)).map (projEnd K v₀) := by
  refine rels_le_of_relSet_subset ?_
  rintro g ⟨σ, pth, rfl⟩
  have hf := liftHom_fst hp (basePt K v₀) pth
  have hm := CellMap.toGMap_Fm_liftHom hp (v := (basePt K v₀).1) pth _ _
    (CellMap.liftHom hp (v := (basePt K v₀).1) pth ⟨basePt K v₀, rfl⟩).2 rfl
  let σ' : (cover K v₀).F := ⟨σ, act pth (basePt K v₀).2⟩
  obtain ⟨m', hm'⟩ : ∃ m' : vtx (cover K v₀) (basePt K v₀) ⟶ vtx (cover K v₀) ((cover K v₀).base σ'),
      m' = (CellMap.liftHom hp (v := (basePt K v₀).1) pth ⟨basePt K v₀, rfl⟩).2 ≫
        eqToHom (congrArg (vtx (cover K v₀)) hf) := ⟨_, rfl⟩
  refine ⟨toEnd (m' ≫ loop (cover K v₀) σ' ≫ Groupoid.inv m'),
    Subgroup.subset_normalClosure ⟨σ', m', rfl⟩, ?_⟩
  rw [projEnd_apply]
  change (proj K v₀).toGMap.Fm (m' ≫ loop (cover K v₀) σ' ≫ Groupoid.inv m') =
    pth ≫ loop K σ ≫ Groupoid.inv pth
  rw [GMap.Fm_comp, GMap.Fm_comp, GMap.Fm_inv, hm', GMap.Fm_comp, hm, GMap.Fm_eqToHom _ hf,
    CellMap.toGMap_Fm_loop (proj K v₀) (σ := σ') (τ := σ) rfl]
  exact conj_chain _ _ _ _ _ _ _

include hp in
/-- **The cover is simply connected.** -/
theorem cover_simplyConnected : SimplyConnected (cover K v₀) := by
  refine ⟨cover_connected hp, fun w => subsingleton_pi1_of fun g => ?_⟩
  have hbase : ∀ ℓ : graphPi1 (cover K v₀) (basePt K v₀), ℓ ∈ rels (cover K v₀) (basePt K v₀) := by
    intro ℓ
    obtain ⟨ℓ', hℓ', he⟩ := Subgroup.mem_map.mp (rels_le_map hp (projEnd_mem_rels ℓ))
    have := CellMap.toGMap_Fm_injective hp (a := basePt K v₀) (b := basePt K v₀)
      (ℓ := (ℓ' : vtx (cover K v₀) (basePt K v₀) ⟶ _)) (ℓ' := ℓ) he
    rw [← this]
    exact hℓ'
  obtain ⟨a⟩ := path_from_base hp w
  exact mem_rels_of_conj a g (hbase _)

end UCover

/-- **Every connected complex has a universal cover**, with the trivial action of `PUnit`. -/
theorem exists_universalCover (Γ : Type) [Group Γ] (K : CombComplex Γ) (hK : Connected K) :
    ∃ (K' : CombComplex PUnit) (p : CellMap K' K), p.IsUniversalCover := by
  obtain ⟨v₀⟩ := hK.1
  have hp := UCover.proj_isCovering (UCover.conn_base K v₀ hK)
  exact ⟨UCover.cover K v₀, UCover.proj K v₀, hp, UCover.cover_simplyConnected hp⟩

end CasacubertaDicks.Comb

end
