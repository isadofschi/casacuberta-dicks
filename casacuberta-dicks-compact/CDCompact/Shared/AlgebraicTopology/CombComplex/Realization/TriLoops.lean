/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.TriModel
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.Iso
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.SubcomplexModel
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.SubModel
import CDCompact.Shared.AlgebraicTopology.CombComplex.Hurewicz

/-!
# Topological input 2 (`TriLoops`): attaching loops of realized 2-simplices

For a combinatorial complex `K`, any `Q : EqCW H K.RC`, and a `2`-cell `f = {a < b < c}` of
`K.RC`, the attaching loop `(M Q).loop f` is conjugate in the free groupoid to
`(ab · bc · (ac)⁻¹)^{±1}` (`triLoops`).

Proof.
* **Shape** (`good'_loop`). We push the loop to the free groupoid of `triComb K` by `tG`. The
  attaching loop of `f` only meets open edges that are faces of `f` (supports, `Ψ_map_mem`), so
  its image is a walk in the three edges `ab, bc, ac`. With the tree paths `T a = 𝟙`,
  `T b = ab`, `T c = ac` every such walk `m : x ⟶ y` satisfies
  `T x ≫ m ≫ (T y)⁻¹ = W ^ k`, `W = ab · bc · (ac)⁻¹`, where `k` is the coefficient of `bc` in the
  chain of `m` (`Tri.Good`).
* **Degree** (`isUnit_N`). `k = Λ (∂ f)` for a linear form `Λ` on the `1`-chains of `K.RC`. The
  closed simplex `Δ = {x | supp x ⊆ {a, b, c}}` is a subcomplex (`simplexSub`), homeomorphic to
  the closed ball, hence simply connected; by T2 the model of `Δ` has trivial `π₁`, so the chain of
  every loop of that model is a multiple of `∂ f`. The triangle loop of the model of `Δ` has
  `Λ`-value `1`, hence `k ∣ 1`.
* Pull back to `M Q` with `pG` (`gFm_Fm_of_retract`).
-/

open Set Topology Topology.RelCWComplex CategoryTheory Finsupp
open CDCompact.Bridge CDCompact.Bridge.Model CDCompact.Comb CDCompact.Comb.CombComplex
open CDCompact.Comb

noncomputable section

namespace CDCompact.Bridge

namespace TriLoopsProof

/-! ### Groupoid algebra -/

section Alg

variable {D : Type*} [Groupoid D]

/-- Integer powers in the vertex group (`Groupoid.vertexGroup`, multiplication = composition). -/
def wpow {A : D} (W : A ⟶ A) (n : ℤ) : A ⟶ A := W ^ n

lemma wpow_add {A : D} (W : A ⟶ A) (m n : ℤ) : wpow W (m + n) = wpow W m ≫ wpow W n :=
  zpow_add W m n

lemma wpow_zero {A : D} (W : A ⟶ A) : wpow W 0 = 𝟙 A := zpow_zero W

lemma wpow_one {A : D} (W : A ⟶ A) : wpow W 1 = W := zpow_one W

lemma wpow_neg {A : D} (W : A ⟶ A) (n : ℤ) : wpow W (-n) = Groupoid.inv (wpow W n) :=
  zpow_neg W n

lemma comp_alg {A X Y Z : D} (t₁ : A ⟶ X) (t₂ : A ⟶ Y) (t₃ : A ⟶ Z) (m₁ : X ⟶ Y)
    (m₂ : Y ⟶ Z) : t₁ ≫ (m₁ ≫ m₂) ≫ Groupoid.inv t₃ =
      (t₁ ≫ m₁ ≫ Groupoid.inv t₂) ≫ (t₂ ≫ m₂ ≫ Groupoid.inv t₃) := by
  simp [Groupoid.inv_eq_inv]

lemma inv_alg {A X Y : D} (t₁ : A ⟶ X) (t₂ : A ⟶ Y) (m : X ⟶ Y) :
    t₂ ≫ Groupoid.inv m ≫ Groupoid.inv t₁ = Groupoid.inv (t₁ ≫ m ≫ Groupoid.inv t₂) := by
  simp [Groupoid.inv_eq_inv]

/-- Solving a conjugation relation and transporting it along a functor. -/
lemma solve_conj {D' : Type*} [Groupoid D'] (F : D ⥤ D') {A X : D} {B : D'} (T : A ⟶ X)
    (L : X ⟶ X) (Wk : A ⟶ A) (h : T ≫ L ≫ Groupoid.inv T = Wk) (ℓ : B ⟶ B) (e : F.obj X = B)
    (hl : F.map L = eqToHom e ≫ ℓ ≫ eqToHom e.symm) :
    ℓ = (eqToHom e.symm ≫ F.map (Groupoid.inv T)) ≫ F.map Wk ≫
      Groupoid.inv (eqToHom e.symm ≫ F.map (Groupoid.inv T)) := by
  subst e h
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id] at hl ⊢
  rw [← hl]
  simp [Groupoid.inv_eq_inv]

end Alg

/-! ### Walks in a triangle of `triComb K` -/

variable {G : Type} [Group G] {K : CombComplex G}

/-- The free groupoid of `triComb K`. -/
abbrev FGT (K : CombComplex G) : Type := @Quiver.FreeGroupoid (triComb K).V (quiver (triComb K))

/-- A 2-simplex `a < b < c` of `K.tri`. -/
structure Tri (K : CombComplex G) where
  a : K.TV
  b : K.TV
  c : K.TV
  hab : a < b
  hbc : b < c
  h₁ : IsEdge a b
  h₂ : IsEdge b c
  h₃ : IsEdge a c

namespace Tri

variable (τ : Tri K)

/-- The boundary loop `ab · bc · (ac)⁻¹`. -/
def W : vtx (triComb K) τ.a ⟶ vtx (triComb K) τ.a :=
  seg τ.h₁ ≫ seg τ.h₂ ≫ Groupoid.inv (seg τ.h₃)

/-- The edge `bc`. -/
def ebc : TriE K := ⟨(τ.b, τ.c), τ.hbc, τ.h₂.2⟩

/-- A vertex of the triangle. -/
def Mem (x : K.TV) : Prop := x = τ.a ∨ x = τ.b ∨ x = τ.c

lemma a_ne_b : τ.a ≠ τ.b := ne_of_lt τ.hab
lemma b_ne_c : τ.b ≠ τ.c := ne_of_lt τ.hbc
lemma a_ne_c : τ.a ≠ τ.c := ne_of_lt (τ.hab.trans τ.hbc)

open Classical in
/-- The tree paths from `a`: `T a = 𝟙`, `T b = ab`, `T c = ac`. -/
def T (x : K.TV) (hx : τ.Mem x) : vtx (triComb K) τ.a ⟶ vtx (triComb K) x :=
  if h : x = τ.a then eqToHom (congrArg (vtx (triComb K)) h.symm)
  else if h' : x = τ.b then seg τ.h₁ ≫ eqToHom (congrArg (vtx (triComb K)) h'.symm)
  else seg τ.h₃ ≫ eqToHom (congrArg (vtx (triComb K)) ((hx.resolve_left h).resolve_left h').symm)

lemma T_a (hx : τ.Mem τ.a) : τ.T τ.a hx = 𝟙 _ := by
  unfold T; rw [dif_pos rfl]; rfl

lemma T_b (hx : τ.Mem τ.b) : τ.T τ.b hx = seg τ.h₁ := by
  unfold T; rw [dif_neg τ.a_ne_b.symm, dif_pos rfl]; exact Category.comp_id _

lemma T_c (hx : τ.Mem τ.c) : τ.T τ.c hx = seg τ.h₃ := by
  unfold T; rw [dif_neg τ.a_ne_c.symm, dif_neg τ.b_ne_c.symm]; exact Category.comp_id _

/-- **The invariant.** `m : X ⟶ Y` runs between vertices `x, y` of the triangle and
`T x ≫ m ≫ (T y)⁻¹ = W ^ k`, `k` the coefficient of `bc` in the chain of `m`. -/
def Good {X Y : FGT K} (m : X ⟶ Y) : Prop :=
  ∃ (x y : K.TV) (hx : τ.Mem x) (hy : τ.Mem y) (hX : vtx (triComb K) x = X)
    (hY : vtx (triComb K) y = Y),
    (τ.T x hx ≫ eqToHom hX) ≫ m ≫ Groupoid.inv (τ.T y hy ≫ eqToHom hY) =
      wpow τ.W (cch (K := triComb K) m τ.ebc)

/-- `Good` or an `eqToHom`. -/
def Good' {X Y : FGT K} (m : X ⟶ Y) : Prop := τ.Good m ∨ ∃ h : X = Y, m = eqToHom h

variable {τ}

lemma good_comp {X Y Z : FGT K} {m₁ : X ⟶ Y} {m₂ : Y ⟶ Z} (g₁ : τ.Good m₁) (g₂ : τ.Good m₂) :
    τ.Good (m₁ ≫ m₂) := by
  obtain ⟨x, y, hx, hy, hX, hY, e₁⟩ := g₁
  obtain ⟨y', z, hy', hz, hY', hZ, e₂⟩ := g₂
  obtain rfl : y = y' := vtx_injective (hY.trans hY'.symm)
  refine ⟨x, z, hx, hz, hX, hZ, ?_⟩
  refine (comp_alg _ (τ.T y hy ≫ eqToHom hY) _ m₁ m₂).trans ((congrArg₂ (· ≫ ·) e₁ e₂).trans ?_)
  rw [cch_comp, Finsupp.add_apply, wpow_add]

lemma good_ginv {X Y : FGT K} {m : X ⟶ Y} (g : τ.Good m) : τ.Good (Groupoid.inv m) := by
  obtain ⟨x, y, hx, hy, hX, hY, e⟩ := g
  refine ⟨y, x, hy, hx, hY, hX, ?_⟩
  rw [inv_alg, e, cch_inv, Finsupp.neg_apply, wpow_neg]

lemma good_inv {X Y : FGT K} {m : X ⟶ Y} (g : τ.Good m) : τ.Good (inv m) := by
  rw [← Groupoid.inv_eq_inv]; exact good_ginv g

lemma good_eqToHom_comp {X' X Y : FGT K} (h : X' = X) {m : X ⟶ Y} (g : τ.Good m) :
    τ.Good (eqToHom h ≫ m) := by
  subst h; rw [eqToHom_refl, Category.id_comp]; exact g

lemma good_comp_eqToHom {X Y Y' : FGT K} (h : Y = Y') {m : X ⟶ Y} (g : τ.Good m) :
    τ.Good (m ≫ eqToHom h) := by
  subst h; rw [eqToHom_refl, Category.comp_id]; exact g

lemma good'_comp {X Y Z : FGT K} {m₁ : X ⟶ Y} {m₂ : Y ⟶ Z} (g₁ : τ.Good' m₁)
    (g₂ : τ.Good' m₂) : τ.Good' (m₁ ≫ m₂) := by
  rcases g₁ with g₁ | ⟨h₁, rfl⟩ <;> rcases g₂ with g₂ | ⟨h₂, rfl⟩
  · exact Or.inl (good_comp g₁ g₂)
  · exact Or.inl (good_comp_eqToHom h₂ g₁)
  · exact Or.inl (good_eqToHom_comp h₁ g₂)
  · exact Or.inr ⟨h₁.trans h₂, eqToHom_trans h₁ h₂⟩

lemma good'_inv {X Y : FGT K} {m : X ⟶ Y} (g : τ.Good' m) : τ.Good' (inv m) := by
  rcases g with g | ⟨h, rfl⟩
  · exact Or.inl (good_inv g)
  · exact Or.inr ⟨h.symm, by simp⟩

lemma good'_eqToHom {X Y : FGT K} (h : X = Y) : τ.Good' (eqToHom h) := Or.inr ⟨h, rfl⟩

lemma good'_conj {X Y X' Y' : FGT K} (h : X' = X) (h' : Y = Y') {m : X ⟶ Y}
    (g : τ.Good' (eqToHom h ≫ m ≫ eqToHom h')) : τ.Good' m := by
  subst h h'
  simpa using g

/-! #### Chains of segments -/

open Classical in
lemma cch_seg_lt {x y : K.TV} (h : IsEdge x y) (hxy : x < y) (t : TriE K) :
    cch (K := triComb K) (seg h) t =
      (if x = t.1.1 ∧ y = t.1.2 then 1 else 0) - (if y = t.1.1 ∧ x = t.1.2 then 1 else 0) := by
  have e1 : cch (K := triComb K) (seg h) t =
      if (⟨(x, y), hxy, h.2⟩ : TriE K) = t then 1 else 0 := by
    rw [seg_of_lt h hxy]
    erw [cch_edge (K := triComb K)]
    exact Finsupp.single_apply
  rw [e1]
  have h2 : ¬ (y = t.1.1 ∧ x = t.1.2) := fun ⟨e1, e2⟩ => by
    have := t.2.1; rw [← e1, ← e2] at this; exact lt_asymm hxy this
  by_cases e : x = t.1.1 ∧ y = t.1.2
  · have e3 : (⟨(x, y), hxy, h.2⟩ : TriE K) = t := Subtype.ext (Prod.ext e.1 e.2)
    rw [if_pos e3, if_pos e, if_neg h2]; norm_num
  · have e3 : ¬ (⟨(x, y), hxy, h.2⟩ : TriE K) = t := fun h' =>
      e ⟨congrArg (fun s : TriE K => s.1.1) h', congrArg (fun s : TriE K => s.1.2) h'⟩
    simp [e3, e, h2]

lemma cch_seg (x y : K.TV) (h : IsEdge x y) (t : TriE K) :
    cch (K := triComb K) (seg h) t =
      (if x = t.1.1 ∧ y = t.1.2 then 1 else 0) - (if y = t.1.1 ∧ x = t.1.2 then 1 else 0) := by
  rcases lt_or_gt_of_ne h.1 with hxy | hyx
  · exact cch_seg_lt h hxy t
  · have e : seg h = Groupoid.inv (seg h.symm) := seg_symm h.symm
    rw [e, cch_inv, Finsupp.neg_apply, cch_seg_lt h.symm hyx t]
    ring

lemma cch_seg_congr {x y x' y' : K.TV} (h : IsEdge x y) (h' : IsEdge x' y') (hx : x = x')
    (hy : y = y') : cch (K := triComb K) (seg h) = cch (K := triComb K) (seg h') := by
  subst hx hy; rfl

variable (τ)

lemma cch_ab : cch (K := triComb K) (seg τ.h₁) τ.ebc = 0 := by
  rw [cch_seg]
  simp [ebc, τ.a_ne_b, τ.a_ne_c]

lemma cch_bc : cch (K := triComb K) (seg τ.h₂) τ.ebc = 1 := by
  rw [cch_seg]
  simp [ebc, τ.b_ne_c.symm]

lemma cch_ac : cch (K := triComb K) (seg τ.h₃) τ.ebc = 0 := by
  rw [cch_seg]
  simp [ebc, τ.a_ne_b, τ.b_ne_c.symm]

lemma memA : τ.Mem τ.a := Or.inl rfl
lemma memB : τ.Mem τ.b := Or.inr (Or.inl rfl)
lemma memC : τ.Mem τ.c := Or.inr (Or.inr rfl)

lemma good_ab : τ.Good (seg τ.h₁) := by
  refine ⟨τ.a, τ.b, τ.memA, τ.memB, rfl, rfl, ?_⟩
  rw [T_a, T_b, cch_ab, wpow_zero]
  simp [Groupoid.inv_eq_inv]

lemma good_bc : τ.Good (seg τ.h₂) := by
  refine ⟨τ.b, τ.c, τ.memB, τ.memC, rfl, rfl, ?_⟩
  rw [T_b, T_c, cch_bc, wpow_one]
  simp [W]

lemma good_ac : τ.Good (seg τ.h₃) := by
  refine ⟨τ.a, τ.c, τ.memA, τ.memC, rfl, rfl, ?_⟩
  rw [T_a, T_c, cch_ac, wpow_zero]
  simp [Groupoid.inv_eq_inv]

lemma good_symm {x y : K.TV} (h : IsEdge x y) (g : τ.Good (seg h)) : τ.Good (seg h.symm) := by
  rw [seg_symm h]; exact good_ginv g

/-- **Every segment between vertices of the triangle is good.** -/
lemma good_seg {x y : K.TV} (h : IsEdge x y) (hx : τ.Mem x) (hy : τ.Mem y) :
    τ.Good (seg h) := by
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl
  · exact absurd rfl h.1
  · exact τ.good_ab
  · exact τ.good_ac
  · exact τ.good_symm τ.h₁ τ.good_ab
  · exact absurd rfl h.1
  · exact τ.good_bc
  · exact τ.good_symm τ.h₃ τ.good_ac
  · exact τ.good_symm τ.h₂ τ.good_bc
  · exact absurd rfl h.1

end Tri

/-! ### Generic segments in a combinatorial complex -/

section GSeg

variable {Γ : Type} [Group Γ] (L : CombComplex Γ)

open Classical in
/-- The morphism traversing the edge `e` from `x` to `y` (its endpoints, in some order). -/
def gseg (e : L.E) {x y : L.V} (h : (L.src e = x ∧ L.tgt e = y) ∨ (L.src e = y ∧ L.tgt e = x)) :
    vtx L x ⟶ vtx L y :=
  if h' : L.src e = x ∧ L.tgt e = y then
    eqToHom (congrArg (vtx L) h'.1.symm) ≫ edgeHom L e ≫ eqToHom (congrArg (vtx L) h'.2)
  else
    eqToHom (congrArg (vtx L) (h.resolve_left h').2.symm) ≫ Groupoid.inv (edgeHom L e) ≫
      eqToHom (congrArg (vtx L) (h.resolve_left h').1)

variable {L}

open Classical in
lemma cch_gseg (e : L.E) {x y : L.V}
    (h : (L.src e = x ∧ L.tgt e = y) ∨ (L.src e = y ∧ L.tgt e = x)) :
    cch (gseg L e h) = if L.src e = x ∧ L.tgt e = y then single e 1 else -single e 1 := by
  unfold gseg
  by_cases h' : L.src e = x ∧ L.tgt e = y
  · rw [dif_pos h', if_pos h', cch_comp, cch_comp, cch_eqToHom h'.1.symm, cch_eqToHom h'.2,
      cch_edge]
    simp
  · rw [dif_neg h', if_neg h', cch_comp, cch_comp, cch_eqToHom (h.resolve_left h').2.symm,
      cch_eqToHom (h.resolve_left h').1, cch_inv, cch_edge]
    simp

/-- **Trivial `π₁` ⇒ loop chains are boundaries.** -/
lemma cch_mem_bdry {v₀ : L.V} (hs : Subsingleton (pi1 L v₀)) (ℓ : vtx L v₀ ⟶ vtx L v₀) :
    cch ℓ ∈ L.bdry := by
  let ψ := QuotientGroup.lift (rels L v₀) (loopHom v₀) (rels_le_ker v₀)
  have h1 : ψ (QuotientGroup.mk (toEnd ℓ)) = 1 := by
    rw [Subsingleton.elim (QuotientGroup.mk (toEnd ℓ) : pi1 L v₀) 1, map_one]
  rw [QuotientGroup.lift_mk] at h1
  have h2 : (Submodule.Quotient.mk (cch ℓ) : (L.E →₀ ℤ) ⧸ L.bdry) = 0 :=
    congrArg Multiplicative.toAdd h1
  exact (Submodule.Quotient.mk_eq_zero _).mp h2

end GSeg

/-! ### The attaching loop is a walk in the triangle -/

section Generic

/-- `Graph.Ψ_map_mem` for `Ψ₁` and the attaching loop, in a generic context (applying it directly
on `K.RC` makes the elaborator evaluate the points of the loop). -/
lemma Ψ₁_map_mem {X : Type} [TopologicalSpace X] [T2Space X] {Γ : Type} [Group Γ] {C : Set X}
    [CWComplex C] [MulAction Γ C] (Q : EqCW Γ C)
    (P : ∀ {a b : Quiver.FreeGroupoid (M₁ Q).V}, (a ⟶ b) → Prop)
    (hcomp : ∀ {a b c : Quiver.FreeGroupoid (M₁ Q).V} (f : a ⟶ b) (g : b ⟶ c), P f → P g →
      P (f ≫ g))
    (hinv : ∀ {a b : Quiver.FreeGroupoid (M₁ Q).V} (f : a ⟶ b), P f → P (inv f))
    (heq : ∀ {a b : Quiver.FreeGroupoid (M₁ Q).V} (h : a = b), P (eqToHom h)) (f : cell C 2)
    (hed : ∀ e : cell C 1, (∃ t, ((αpath f t : Graph.Y C) : X) ∈ openCell 1 e) →
      P (edgeHom (M₁ Q) e)) :
    P ((Ψ₁ Q).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)))) :=
  Graph.Ψ_map_mem (vt Q) (fun e => edgeHom (M₁ Q) e) P hcomp hinv heq (αpath f) hed

end Generic

section Shape

variable {H : Type} [Group H] [MulAction H K.RC] (Q : EqCW H K.RC) (hE : EdgeEnds Q)

lemma closedCell_RC {n : ℕ} (d : cell K.RC n) :
    closedCell n d = {x : K.RX | x.1.support ⊆
      (d : AbstractSimplicialComplex.RealizationCell K.tri n).1.1} :=
  AbstractSimplicialComplex.closedCell_realizationCellEquiv_symm K.tri d

lemma support_map_sub (f : cell K.RC 2) {y : Fin 2 → ℝ} (hy : y ∈ Metric.closedBall 0 1) :
    ((map 2 f y : K.RX) : K.TV →₀ ℝ).support ⊆
      (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 := by
  have h : (map 2 f y : K.RX) ∈
      (f : AbstractSimplicialComplex.RealizationCell K.tri 2).characteristicMap ''
        Metric.closedBall 0 1 := ⟨y, hy, rfl⟩
  rw [AbstractSimplicialComplex.RealizationCell.image_characteristicMap_closedBall] at h
  exact h

/-- Open edges met by the attaching loop of `f` are faces of `f`. -/
lemma face_of_αpath (f : cell K.RC 2) (e : cell K.RC 1) (t : unitInterval)
    (ht : ((αpath f t : Graph.Y K.RC) : K.RX) ∈ openCell 1 e) :
    (e : AbstractSimplicialComplex.RealizationCell K.tri 1).1.1 ⊆
      (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 := by
  obtain ⟨y, hy, hxy⟩ := αpath_apply f t
  rw [openCell_eq] at ht
  have ht' : ((αpath f t : Graph.Y K.RC) : K.RX).1.support =
      (e : AbstractSimplicialComplex.RealizationCell K.tri 1).1.1 := ht
  rw [← ht', hxy]
  exact support_map_sub f hy

lemma mem_of_sub (τ : Tri K) {s : Finset K.TV} (hs : s ⊆ {τ.a, τ.b, τ.c}) {x : K.TV}
    (hx : x ∈ s) : τ.Mem x := by
  have := hs hx
  simp only [Finset.mem_insert, Finset.mem_singleton] at this
  exact this

/-- The functor `FreeGroupoid (M₁ Q) ⥤ FreeGroupoid (triComb K)`. -/
def Fc : Quiver.FreeGroupoid (M₁ Q).V ⥤ FGT K := (J Q).F ⋙ (tG Q hE).F

lemma F_edge' (e : cell K.RC 1) :
    (Fc Q hE).map (edgeHom (M₁ Q) e) = seg (isEdge_ends hE e) :=
  (congrArg (tG Q hE).F.map ((J Q).F_edge e)).trans ((tG Q hE).F_edge e)

lemma good'_hed (τ : Tri K) (f : cell K.RC 2)
    (hf : (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 = {τ.a, τ.b, τ.c})
    (e : cell K.RC 1) (he : ∃ t, ((αpath f t : Graph.Y K.RC) : K.RX) ∈ openCell 1 e) :
    τ.Good' ((Fc Q hE).map (edgeHom (M₁ Q) e)) := by
  obtain ⟨t, ht⟩ := he
  have hsub := face_of_αpath f e t ht
  rw [hf, ← hE e] at hsub
  have g : τ.Good (seg (isEdge_ends hE e)) :=
    τ.good_seg _ (mem_of_sub τ hsub (Finset.mem_insert_self _ _))
      (mem_of_sub τ hsub (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)))
  rw [F_edge']
  exact Or.inl g

lemma good'_hcomp (τ : Tri K) {a b c : Quiver.FreeGroupoid (M₁ Q).V} (m₁ : a ⟶ b) (m₂ : b ⟶ c)
    (g₁ : τ.Good' ((Fc Q hE).map m₁)) (g₂ : τ.Good' ((Fc Q hE).map m₂)) :
    τ.Good' ((Fc Q hE).map (m₁ ≫ m₂)) := by
  rw [Functor.map_comp]; exact Tri.good'_comp g₁ g₂

lemma good'_hinv (τ : Tri K) {a b : Quiver.FreeGroupoid (M₁ Q).V} (m : a ⟶ b)
    (g : τ.Good' ((Fc Q hE).map m)) : τ.Good' ((Fc Q hE).map (inv m)) := by
  rw [Functor.map_inv]; exact Tri.good'_inv g

lemma good'_heq (τ : Tri K) {a b : Quiver.FreeGroupoid (M₁ Q).V} (h : a = b) :
    τ.Good' ((Fc Q hE).map (eqToHom h)) := by
  rw [eqToHom_map]; exact Tri.good'_eqToHom _

lemma good'_Ψ (τ : Tri K) (f : cell K.RC 2)
    (hf : (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 = {τ.a, τ.b, τ.c}) :
    τ.Good' ((Fc Q hE).map ((Ψ₁ Q).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f))))) :=
  Ψ₁_map_mem Q (fun {_ _} m => τ.Good' ((Fc Q hE).map m)) (good'_hcomp Q hE τ) (good'_hinv Q hE τ)
    (good'_heq Q hE τ) f (good'_hed Q hE τ f hf)

/-- **Shape of the attaching loop** in `triComb K`. -/
theorem good'_loop (τ : Tri K) (f : cell K.RC 2)
    (hf : (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 = {τ.a, τ.b, τ.c}) :
    τ.Good' ((tG Q hE).F.map ((M Q).loop f)) := by
  obtain ⟨hx, hl, hend, heq⟩ := sec_rep Q f
  have hw : (J Q).F.map ((M₁ Q).wh (sec Q f).1 (sec Q f).2 hl (sec Q f).1 hend) =
      (M Q).loop f := J_Fm_wh Q _ _ hl _ hend
  have hΨ := good'_Ψ Q hE τ f hf
  rw [heq, Functor.map_comp, Functor.map_comp, eqToHom_map, eqToHom_map] at hΨ
  have h2 := Tri.good'_conj _ _ hΨ
  have h3 : (Fc Q hE).map ((M₁ Q).wh (sec Q f).1 (sec Q f).2 hl (sec Q f).1 hend) =
      (tG Q hE).F.map ((M Q).loop f) := congrArg (tG Q hE).F.map hw
  exact h3 ▸ h2

/-! ### The linear form `Λ` -/

variable (τ : Tri K)

/-- The weight of an edge: coefficient of `bc` in the chain of its image in `triComb K`. -/
def wt (e : (M Q).E) : ℤ := cch (K := triComb K) ((tG Q hE).fE e) τ.ebc

/-- `Λ` on the chains of `M Q`. -/
def Λ : ((M Q).E →₀ ℤ) →ₗ[ℤ] ℤ := Finsupp.linearCombination ℤ (wt Q hE τ)

lemma Λ_single (e : (M Q).E) :
    Λ Q hE τ (single e 1) = cch (K := triComb K) (seg (isEdge_ends hE e)) τ.ebc := by
  rw [Λ, linearCombination_single, one_smul]
  rfl

lemma cch_tG {x y : (M Q).V} (m : vtx (M Q) x ⟶ vtx (M Q) y) :
    cch (K := triComb K) ((tG Q hE).Fm m) τ.ebc = Λ Q hE τ (cch m) := by
  induction m using Quiver.FreeGroupoid.induction_on with
  | nil x =>
    rw [GMap.Fm_id, cch_id, cch_id, map_zero]; rfl
  | pos ℓ f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [GMap.Fm_comp, cch_comp, cch_comp, Finsupp.add_apply, ih, map_add, GMap.Fm_edge]
    congr 1
    erw [cch_edge (K := M Q), Λ_single]
    rfl
  | neg ℓ f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [GMap.Fm_comp, cch_comp, cch_comp, Finsupp.add_apply, ih, map_add, GMap.Fm_inv,
      GMap.Fm_edge, cch_inv, cch_inv, Finsupp.neg_apply, map_neg]
    congr 2
    erw [cch_edge (K := M Q), Λ_single]
    rfl

/-- The degree. -/
def N (f : cell K.RC 2) : ℤ := Λ Q hE τ (walkChain ((M Q).walk f))

lemma cch_tG_loop (f : cell K.RC 2) :
    cch (K := triComb K) ((tG Q hE).F.map ((M Q).loop f)) τ.ebc = N Q hE τ f := by
  have h1 := cch_tG Q hE τ ((M Q).loop f)
  have h2 : ∀ σ : (M Q).F, cch ((M Q).loop σ) = walkChain ((M Q).walk σ) := fun σ => by
    rw [cch_loop, d_three_single, one_smul]
  exact h1.trans (congrArg (Λ Q hE τ) (h2 f))

end Shape

section Simplex

variable (f : cell K.RC 2)

/-- The closed simplex of `f`, as a subcomplex of `K.RC`. -/
def simplexSub : CWComplex.Subcomplex K.RC :=
  CWComplex.Subcomplex.mk' K.RC
    {x : K.RX | x.1.support ⊆ (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1}
    (fun n => {d : cell K.RC n | (d : AbstractSimplicialComplex.RealizationCell K.tri n).1.1 ⊆
      (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1})
    (fun n i => by
      rw [closedCell_RC]
      intro x hx
      have hx' : x.1.support ⊆ _ := hx
      exact hx'.trans i.2)
    (by
      ext x
      simp only [mem_iUnion]
      constructor
      · rintro ⟨n, j, hx⟩
        rw [openCell_eq] at hx
        have hx' : x.1.support = (j.1 : AbstractSimplicialComplex.RealizationCell K.tri n).1.1 :=
          hx
        show x.1.support ⊆ _
        rw [hx']; exact j.2
      · intro hx
        have hface := AbstractSimplicialComplex.support_mem K.tri x
        have hne : x.1.support.Nonempty := K.tri.isRelLowerSet_faces.prop_of_mem hface
        have hcard : x.1.support.card = (x.1.support.card - 1) + 1 :=
          (Nat.sub_add_cancel (Finset.card_pos.mpr hne)).symm
        let d : AbstractSimplicialComplex.RealizationCell K.tri (x.1.support.card - 1) :=
          ⟨⟨x.1.support, hface⟩, hcard⟩
        refine ⟨x.1.support.card - 1, ⟨d, hx⟩, ?_⟩
        rw [openCell_eq]
        rfl)

lemma coe_simplexSub : ((simplexSub f : CWComplex.Subcomplex K.RC) : Set K.RX) =
    {x : K.RX | x.1.support ⊆ (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1} := rfl

lemma dimLE_simplexSub : CDCompact.DimLE ((simplexSub f : CWComplex.Subcomplex K.RC) : Set K.RX) 2 :=
  fun n hn => ⟨fun x => (dimLE_RC (K := K) n hn).false x.1⟩

lemma two_cell_eq (σ : cell ((simplexSub f : CWComplex.Subcomplex K.RC) : Set K.RX) 2) :
    σ.1 = f := by
  apply AbstractSimplicialComplex.RealizationCell.ext
  have hs : (σ.1 : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 ⊆
      (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 := σ.2
  refine Finset.eq_of_subset_of_card_le hs ?_
  rw [(f : AbstractSimplicialComplex.RealizationCell K.tri 2).2,
    (σ.1 : AbstractSimplicialComplex.RealizationCell K.tri 2).2]

/-- The closed ball onto the closed simplex. -/
def ballMap : D2 → ((simplexSub f : CWComplex.Subcomplex K.RC) : Set K.RX) :=
  fun y => ⟨map 2 f y, support_map_sub f y.2⟩

lemma continuous_ballMap : Continuous (ballMap f) :=
  ((continuousOn 2 f).comp_continuous continuous_subtype_val fun y => y.2).subtype_mk _

lemma bijective_ballMap : Function.Bijective (ballMap f) := by
  refine ⟨fun y y' h => Subtype.ext ?_, fun z => ?_⟩
  · exact (f : AbstractSimplicialComplex.RealizationCell K.tri 2).injOn_characteristicMap_closedBall
      y.2 y'.2 (congrArg Subtype.val h)
  · have hz : (z : K.RX) ∈
        (f : AbstractSimplicialComplex.RealizationCell K.tri 2).characteristicMap ''
          Metric.closedBall 0 1 := by
      rw [AbstractSimplicialComplex.RealizationCell.image_characteristicMap_closedBall]
      exact z.2
    obtain ⟨y, hy, hyz⟩ := hz
    exact ⟨⟨y, hy⟩, Subtype.ext hyz⟩

instance : CompactSpace D2 :=
  isCompact_iff_compactSpace.mp (isCompact_closedBall (0 : Fin 2 → ℝ) 1)

instance : ContractibleSpace D2 :=
  (convex_closedBall (0 : Fin 2 → ℝ) 1).contractibleSpace
    ⟨0, Metric.mem_closedBall_self zero_le_one⟩

/-- The closed simplex is homeomorphic to the closed ball. -/
def ballHomeo : D2 ≃ₜ ((simplexSub f : CWComplex.Subcomplex K.RC) : Set K.RX) :=
  (continuous_ballMap f).homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ (bijective_ballMap f))

instance contractible_simplexSub :
    ContractibleSpace ((simplexSub f : CWComplex.Subcomplex K.RC) : Set K.RX) :=
  (ballHomeo f).symm.contractibleSpace

/-- The model of the closed simplex. -/
abbrev MS : CombComplex PUnit :=
  M (EqCW.trivial ((simplexSub f : CWComplex.Subcomplex K.RC) : Set K.RX))

/-- **T2 on the closed simplex**: its model has trivial `π₁`. -/
lemma subsingleton_pi1_MS (v₀ : (MS f).V) : Subsingleton (pi1 (MS f) v₀) := by
  have hC : ∀ a b : ((simplexSub f : CWComplex.Subcomplex K.RC) : Set K.RX), Joined a b :=
    fun a b => PathConnectedSpace.joined a b
  exact (pi1MulEquivC (EqCW.trivial ((simplexSub f : CWComplex.Subcomplex K.RC) : Set K.RX)) v₀
    (dimLE_simplexSub f) hC).symm.injective.subsingleton

end Simplex

/-! ### The degree is `±1` -/

section Degree

variable {H : Type} [Group H] [MulAction H K.RC] (Q : EqCW H K.RC) (hE : EdgeEnds Q) (τ : Tri K)
  (f : cell K.RC 2)

/-- `Λ` on the chains of the model of the closed simplex. -/
def ΛS : ((MS f).E →₀ ℤ) →ₗ[ℤ] ℤ :=
  Finsupp.linearCombination ℤ fun ε : (MS f).E => wt Q hE τ ε.1

lemma ΛS_eq (z : (MS f).E →₀ ℤ) :
    ΛS Q hE τ f z = Λ Q hE τ (mapDomain Subtype.val z) := by
  unfold ΛS Λ
  exact (Finsupp.linearCombination_mapDomain (R := ℤ) (v' := wt Q hE τ)
    (f := (Subtype.val : (MS f).E → (M Q).E)) z).symm

lemma ΛS_walk (σ : (MS f).F) : ΛS Q hE τ f (walkChain ((MS f).walk σ)) = N Q hE τ f := by
  have h := walkChain_sub Q (simplexSub f) (EqCW.trivial _) σ
  have h2 : walkChain ((M Q).walk σ.1) = walkChain ((M Q).walk f) := by
    rw [two_cell_eq f σ]
  exact (ΛS_eq Q hE τ f _).trans ((congrArg (Λ Q hE τ) (h.trans h2)))

lemma dvd_ΛS_d3 (x : (MS f).F →₀ ℤ) : N Q hE τ f ∣ ΛS Q hE τ f ((MS f).d 3 x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add]; exact dvd_add hx hy
  | single σ n =>
    rw [d_three_single, map_smul, ΛS_walk]
    exact Dvd.intro_left n rfl

lemma val_src_MS (ε : (MS f).E) : ((MS f).src ε).1 = (M Q).src ε.1 := vOf_sub (simplexSub f) _

lemma val_tgt_MS (ε : (MS f).E) : ((MS f).tgt ε).1 = (M Q).tgt ε.1 := vOf_sub (simplexSub f) _

/-- A vertex of the closed simplex. -/
def vS {x : K.TV} (hx : x ∈ (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1) :
    (MS f).V :=
  ⟨vcell x, by
    show (vcell x : AbstractSimplicialComplex.RealizationCell K.tri 0).1.1 ⊆ _
    rw [vcell, AbstractSimplicialComplex.RealizationCell.vertex_val]
    exact Finset.singleton_subset_iff.mpr hx⟩

/-- An edge of the closed simplex. -/
def eS {x y : K.TV} (h : IsEdge x y)
    (hs : ({x, y} : Finset K.TV) ⊆ (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1) :
    (MS f).E := ⟨eCell h, hs⟩

include Q hE in
lemma ends_eS {x y : K.TV} (h : IsEdge x y)
    (hs : ({x, y} : Finset K.TV) ⊆ (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1) :
    ((MS f).src (eS f h hs) = vS f (hs (Finset.mem_insert_self _ _)) ∧
        (MS f).tgt (eS f h hs) =
          vS f (hs (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)))) ∨
      ((MS f).src (eS f h hs) =
          vS f (hs (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))) ∧
        (MS f).tgt (eS f h hs) = vS f (hs (Finset.mem_insert_self _ _))) := by
  have hs' := val_src_MS Q f (eS f h hs)
  have ht' := val_tgt_MS Q f (eS f h hs)
  rcases ends_cases hE h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · left
    exact ⟨Subtype.ext (hs'.trans ((vcell_vert _).symm.trans (congrArg vcell h1))),
      Subtype.ext (ht'.trans ((vcell_vert _).symm.trans (congrArg vcell h2)))⟩
  · right
    exact ⟨Subtype.ext (hs'.trans ((vcell_vert _).symm.trans (congrArg vcell h1))),
      Subtype.ext (ht'.trans ((vcell_vert _).symm.trans (congrArg vcell h2)))⟩

lemma ΛS_single (ε : (MS f).E) :
    ΛS Q hE τ f (single ε 1) = cch (K := triComb K) (seg (isEdge_ends hE ε.1)) τ.ebc := by
  rw [ΛS, linearCombination_single, one_smul]
  rfl

lemma ΛS_gseg (ε : (MS f).E) {vx vy : (MS f).V}
    (h : ((MS f).src ε = vx ∧ (MS f).tgt ε = vy) ∨ ((MS f).src ε = vy ∧ (MS f).tgt ε = vx))
    {x y : K.TV} (hxy : IsEdge x y) (hvx : vx.1 = vcell x) (hvy : vy.1 = vcell y) :
    ΛS Q hE τ f (cch (gseg (MS f) ε h)) = cch (K := triComb K) (seg hxy) τ.ebc := by
  have hs := val_src_MS Q f ε
  have ht := val_tgt_MS Q f ε
  rw [cch_gseg]
  split_ifs with h'
  · rw [ΛS_single]
    refine congrFun (congrArg DFunLike.coe (Tri.cch_seg_congr _ hxy ?_ ?_)) _
    · rw [← hs, h'.1, hvx, vert_vcell]
    · rw [← ht, h'.2, hvy, vert_vcell]
  · obtain ⟨h1, h2⟩ := h.resolve_left h'
    rw [map_neg, ΛS_single]
    have e1 := congrFun (congrArg DFunLike.coe (Tri.cch_seg_congr (isEdge_ends hE ε.1) hxy.symm
      (by rw [← hs, h1, hvy, vert_vcell]) (by rw [← ht, h2, hvx, vert_vcell]))) τ.ebc
    rw [e1, seg_symm hxy, cch_inv, Finsupp.neg_apply, neg_neg]

/-- **The degree is a unit.** -/
theorem isUnit_N (hf : (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 =
    {τ.a, τ.b, τ.c}) : IsUnit (N Q hE τ f) := by
  have sab : ({τ.a, τ.b} : Finset K.TV) ⊆
      (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 := by
    rw [hf]; exact pair_sub_ab _ _ _
  have sbc : ({τ.b, τ.c} : Finset K.TV) ⊆
      (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 := by
    rw [hf]; exact pair_sub_bc _ _ _
  have sac : ({τ.a, τ.c} : Finset K.TV) ⊆
      (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 := by
    rw [hf]; exact pair_sub_ac _ _ _
  have g1 := ends_eS Q hE f τ.h₁ sab
  have g2 := ends_eS Q hE f τ.h₂ sbc
  have g3 := (ends_eS Q hE f τ.h₃ sac).symm
  have hℓ : ΛS Q hE τ f (cch (gseg (MS f) _ g1 ≫ gseg (MS f) _ g2 ≫ gseg (MS f) _ g3)) = 1 := by
    rw [cch_comp, cch_comp, map_add, map_add, ΛS_gseg Q hE τ f _ g1 τ.h₁ rfl rfl,
      ΛS_gseg Q hE τ f _ g2 τ.h₂ rfl rfl, ΛS_gseg Q hE τ f _ g3 τ.h₃.symm rfl rfl,
      seg_symm τ.h₃, cch_inv, Finsupp.neg_apply, τ.cch_ab, τ.cch_bc, τ.cch_ac]
    norm_num
  obtain ⟨x, hx⟩ := LinearMap.mem_range.mp
    (cch_mem_bdry (subsingleton_pi1_MS f _) (gseg (MS f) _ g1 ≫ gseg (MS f) _ g2 ≫ gseg (MS f) _ g3))
  have hd := dvd_ΛS_d3 Q hE τ f x
  rw [hx, hℓ] at hd
  exact isUnit_of_dvd_one hd

end Degree

/-! ### Assembly -/

section Assembly

variable {H : Type} [Group H] [MulAction H K.RC] (Q : EqCW H K.RC) (hE : EdgeEnds Q) (τ : Tri K)

lemma pG_W : (pG Q hE).F.map τ.W = segM hE τ.h₁ ≫ segM hE τ.h₂ ≫ Groupoid.inv (segM hE τ.h₃) := by
  show (pG Q hE).Fm (seg τ.h₁ ≫ seg τ.h₂ ≫ Groupoid.inv (seg τ.h₃)) = _
  rw [GMap.Fm_comp, GMap.Fm_comp, GMap.Fm_inv, seg_of_lt τ.h₁ τ.hab, seg_of_lt τ.h₂ τ.hbc,
    seg_of_lt τ.h₃ (τ.hab.trans τ.hbc)]
  erw [GMap.Fm_edge, GMap.Fm_edge, GMap.Fm_edge]
  rfl

end Assembly

end TriLoopsProof

open TriLoopsProof in
/-- **Topological input 2 holds** (any `K`, any `Q`): the attaching loop of the `2`-cell of
`{a < b < c}` in `M Q` is conjugate to `(ab · bc · (ac)⁻¹)^{±1}`. -/
theorem triLoops {G : Type} [Group G] {K : CombComplex G} {H : Type} [Group H]
    [MulAction H K.RC] (Q : EqCW H K.RC) (hE : EdgeEnds Q) : TriLoops Q hE := by
  intro f a b c hab hbc hf h₁ h₂ h₃
  let τ : Tri K := ⟨a, b, c, hab, hbc, h₁, h₂, h₃⟩
  have hN := isUnit_N Q hE τ f hf
  have hc := cch_tG_loop Q hE τ f
  rcases good'_loop Q hE τ f hf with ⟨x, y, hx, hy, hX, hY, e⟩ | ⟨h, hL⟩
  · obtain rfl : x = y := vtx_injective (hX.trans hY.symm)
    have hret := gFm_Fm_of_retract (tG Q hE) (pG Q hE) vcell_vert (pG_tG_edge hE) ((M Q).loop f)
    have key := solve_conj (pG Q hE).F (τ.T x hx ≫ eqToHom hX) _ _ e ((M Q).loop f)
      (congrArg (vtx (M Q)) (vcell_vert ((M Q).base f))) hret
    refine ⟨eqToHom (congrArg (vtx (M Q)) (vcell_vert ((M Q).base f))).symm ≫
      (pG Q hE).F.map (Groupoid.inv (τ.T x hx ≫ eqToHom hX)), ?_⟩
    rw [hc] at key
    rcases Int.isUnit_iff.mp hN with h1 | h1
    · rw [h1, wpow_one, pG_W] at key
      exact Or.inl key
    · rw [h1, wpow_neg, wpow_one, map_ginv (pG Q hE).F τ.W, pG_W] at key
      exact Or.inr key
  · exfalso
    rw [hL, cch_eqToHom'] at hc
    rcases Int.isUnit_iff.mp hN with h1 | h1 <;> rw [← hc] at h1 <;> simp at h1

end CDCompact.Bridge
