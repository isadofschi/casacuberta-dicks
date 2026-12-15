/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1Map
import CDCompact.Shared.AlgebraicTopology.CombComplex.Graph

/-!
# Operations on edge walks: append, reverse, and their free-groupoid morphisms

`wh K x l h y hy : x ⟶ y` is the morphism of a walk `l` from `x`, with its end `y` a free
variable (`hy : walkEnd x l = y`), so that `subst` can remove all transport.
* `wh_nil`, `wh_cons`, `wh_append`;
* `rev l` (reverse with flipped orientations), with `isWalk_rev`, `walkEnd_rev`, `walkChain_rev`
  and `wh_rev : wh (rev l) = (wh l)⁻¹`.
-/

open CategoryTheory Finsupp

namespace CDCompact.Comb

section Walks

variable {V E : Type} {src tgt : E → V}

lemma isWalk_append : ∀ (x : V) (l₁ l₂ : List (E × Bool)),
    IsWalk src tgt x (l₁ ++ l₂) ↔ IsWalk src tgt x l₁ ∧ IsWalk src tgt (walkEnd src tgt x l₁) l₂
  | x, [], l₂ => by simp [IsWalk, walkEnd]
  | x, p :: l₁, l₂ => by
    simp only [List.cons_append, IsWalk, walkEnd]
    rw [isWalk_append _ l₁ l₂, and_assoc]

lemma walkEnd_append : ∀ (x : V) (l₁ l₂ : List (E × Bool)),
    walkEnd src tgt x (l₁ ++ l₂) = walkEnd src tgt (walkEnd src tgt x l₁) l₂
  | x, [], l₂ => rfl
  | x, p :: l₁, l₂ => walkEnd_append _ l₁ l₂

lemma walkChain_append : ∀ l₁ l₂ : List (E × Bool),
    walkChain (l₁ ++ l₂) = walkChain l₁ + walkChain l₂
  | [], l₂ => by simp [walkChain]
  | p :: l₁, l₂ => by simp only [List.cons_append, walkChain, walkChain_append l₁ l₂, add_assoc]

/-- A step traversed backwards. -/
def flipStep (p : E × Bool) : E × Bool := (p.1, !p.2)

@[simp] lemma stStart_flip (p : E × Bool) : stStart src tgt (flipStep p) = stEnd src tgt p := by
  rcases p with ⟨e, b⟩; cases b <;> rfl

@[simp] lemma stEnd_flip (p : E × Bool) : stEnd src tgt (flipStep p) = stStart src tgt p := by
  rcases p with ⟨e, b⟩; cases b <;> rfl

/-- The reversed walk. -/
def rev (l : List (E × Bool)) : List (E × Bool) := (l.map flipStep).reverse

@[simp] lemma rev_nil : rev ([] : List (E × Bool)) = [] := rfl
lemma rev_cons (p : E × Bool) (l : List (E × Bool)) : rev (p :: l) = rev l ++ [flipStep p] := by
  simp [rev]

lemma isWalk_rev : ∀ (x : V) (l : List (E × Bool)), IsWalk src tgt x l →
    IsWalk src tgt (walkEnd src tgt x l) (rev l) ∧ walkEnd src tgt (walkEnd src tgt x l) (rev l) = x
  | x, [], _ => ⟨trivial, rfl⟩
  | _, p :: l, ⟨rfl, h2⟩ => by
    obtain ⟨ih1, ih2⟩ := isWalk_rev _ l h2
    show IsWalk src tgt (walkEnd src tgt (stEnd src tgt p) l) (rev (p :: l)) ∧
      walkEnd src tgt (walkEnd src tgt (stEnd src tgt p) l) (rev (p :: l)) = stStart src tgt p
    rw [rev_cons, isWalk_append, walkEnd_append, ih2]
    exact ⟨⟨ih1, ⟨by simp, trivial⟩⟩, by simp [walkEnd]⟩

lemma walkChain_rev : ∀ l : List (E × Bool), walkChain (rev l) = -walkChain l
  | [] => by simp [walkChain]
  | p :: l => by
    rw [rev_cons, walkChain_append, walkChain_rev l]
    rcases p with ⟨e, b⟩
    cases b <;> simp [walkChain, flipStep]

end Walks

namespace CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-- The morphism of a walk, with a free end. -/
noncomputable def wh (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l) (y : K.V)
    (hy : walkEnd K.src K.tgt x l = y) : vtx K x ⟶ vtx K y :=
  walkHom K x l h ≫ eqToHom (congrArg (vtx K) hy)

variable {K}

lemma wh_nil' (x y : K.V) (h : IsWalk K.src K.tgt x []) (hy : walkEnd K.src K.tgt x [] = y) :
    K.wh x [] h y hy = eqToHom (congrArg (vtx K) hy) := by
  subst hy; simp only [wh, eqToHom_refl, Category.comp_id]; rfl

lemma wh_nil (x : K.V) (h : IsWalk K.src K.tgt x []) : K.wh x [] h x rfl = 𝟙 _ :=
  (wh_nil' x x h rfl).trans rfl

lemma wh_cons (p : K.E × Bool) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt
    (stStart K.src K.tgt p) (p :: l)) (y : K.V) (hy : walkEnd K.src K.tgt (stStart K.src K.tgt p)
    (p :: l) = y) :
    K.wh _ (p :: l) h y hy = stepHom K p ≫ K.wh _ l h.2 y hy := by
  simp only [wh, walkHom, eqToHom_refl, Category.id_comp]
  erw [Category.assoc]
  rfl

lemma wh_congr {x : K.V} {l l' : List (K.E × Bool)} (e : l = l') (h : IsWalk K.src K.tgt x l)
    (h' : IsWalk K.src K.tgt x l') (y : K.V) (hy : walkEnd K.src K.tgt x l = y)
    (hy' : walkEnd K.src K.tgt x l' = y) : K.wh x l h y hy = K.wh x l' h' y hy' := by
  subst e; rfl

lemma wh_append : ∀ (x : K.V) (l₁ l₂ : List (K.E × Bool)) (h : IsWalk K.src K.tgt x (l₁ ++ l₂))
    (y : K.V) (hy : walkEnd K.src K.tgt x l₁ = y) (z : K.V)
    (hz : walkEnd K.src K.tgt x (l₁ ++ l₂) = z),
    K.wh x (l₁ ++ l₂) h z hz = K.wh x l₁ ((isWalk_append x l₁ l₂).mp h).1 y hy ≫
      K.wh y l₂ (hy ▸ ((isWalk_append x l₁ l₂).mp h).2) z
        (by rw [← hy, ← walkEnd_append]; exact hz)
  | x, [], l₂, h, y, hy, z, hz => by
    subst hy
    rw [wh_nil']
    have hX : ∀ h' : vtx K x = vtx K (walkEnd K.src K.tgt x []), eqToHom h' = 𝟙 _ := fun _ => rfl
    erw [hX, Category.id_comp]
    rfl
  | x, p :: l₁, l₂, h, y, hy, z, hz => by
    have h' := h
    obtain ⟨h1, h2⟩ := h
    subst h1
    have ih := wh_append _ l₁ l₂ h2 y hy z hz
    have e1 := wh_cons p (l₁ ++ l₂) h' z hz
    have e2 := wh_cons p l₁ ((isWalk_append _ (p :: l₁) l₂).mp h').1 y hy
    refine e1.trans ?_
    rw [e2, Category.assoc, ← ih]

/-- The step `flipStep p` is the inverse of `p`. -/
lemma stepHom_flip (p : K.E × Bool) :
    stepHom K (flipStep p) = eqToHom (congrArg (vtx K) (stStart_flip p)) ≫
      Groupoid.inv (stepHom K p) ≫ eqToHom (congrArg (vtx K) (stEnd_flip p)).symm := by
  rcases p with ⟨e, b⟩
  cases b
  · show edgeHom K e = 𝟙 _ ≫ Groupoid.inv (Groupoid.inv (edgeHom K e)) ≫ 𝟙 _
    simp [Groupoid.inv_eq_inv]
  · show Groupoid.inv (edgeHom K e) = 𝟙 _ ≫ Groupoid.inv (edgeHom K e) ≫ 𝟙 _
    simp

lemma wh_single_flip (p : K.E × Bool) (h : IsWalk K.src K.tgt (stEnd K.src K.tgt p) [flipStep p])
    (hz : walkEnd K.src K.tgt (stEnd K.src K.tgt p) [flipStep p] = stStart K.src K.tgt p) :
    K.wh _ [flipStep p] h _ hz = Groupoid.inv (stepHom K p) := by
  rcases p with ⟨e, b⟩
  cases b
  · show K.wh (K.src e) [(e, true)] h (K.tgt e) hz = Groupoid.inv (Groupoid.inv (edgeHom K e))
    simp only [wh, walkHom]
    erw [eqToHom_refl, eqToHom_refl, Category.id_comp, Category.comp_id, Category.comp_id]
    simp only [Groupoid.inv_eq_inv, IsIso.inv_inv]
    rfl
  · show K.wh (K.tgt e) [(e, false)] h (K.src e) hz = Groupoid.inv (edgeHom K e)
    simp only [wh, walkHom]
    erw [eqToHom_refl, eqToHom_refl, Category.id_comp, Category.comp_id, Category.comp_id]
    rfl

lemma wh_rev : ∀ (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l) (y : K.V)
    (hy : walkEnd K.src K.tgt x l = y) (h' : IsWalk K.src K.tgt y (rev l))
    (hx : walkEnd K.src K.tgt y (rev l) = x),
    K.wh y (rev l) h' x hx = Groupoid.inv (K.wh x l h y hy)
  | x, [], h, y, hy, h', hx => by
    subst hy
    have h'' : IsWalk K.src K.tgt (walkEnd K.src K.tgt x []) [] := rev_nil ▸ h'
    have hx' : walkEnd K.src K.tgt (walkEnd K.src K.tgt x []) [] = x := hx
    rw [wh_nil', wh_congr (l' := []) rev_nil h' h'' x hx hx', wh_nil']
    exact (ginv_eqToHom _).symm
  | x, p :: l, h, y, hy, h', hx => by
    have h1 : stStart K.src K.tgt p = x := h.1
    have h2 : IsWalk K.src K.tgt (stEnd K.src K.tgt p) l := h.2
    subst h1
    have hrev := (isWalk_rev _ l h2)
    have hyl : walkEnd K.src K.tgt (stEnd K.src K.tgt p) l = y := hy
    have ih := wh_rev _ l h2 y hyl (hyl ▸ hrev.1) (by rw [← hyl]; exact hrev.2)
    rw [wh_cons, ginv_comp, ← ih]
    have hw : IsWalk K.src K.tgt y (rev l ++ [flipStep p]) := rev_cons p l ▸ h'
    have hz : walkEnd K.src K.tgt y (rev l ++ [flipStep p]) = stStart K.src K.tgt p := by
      rw [← rev_cons]; exact hx
    rw [wh_congr (rev_cons p l) h' hw _ hx hz,
      wh_append y (rev l) [flipStep p] hw (stEnd K.src K.tgt p) (by rw [← hyl]; exact hrev.2) _ hz,
      wh_single_flip]

/-- A walk from connectivity. -/
lemma exists_walk_of_conn {Es : Set K.E} {a b : K.V} (h : Graph.conn K.src K.tgt Es a b) :
    ∃ l : List (K.E × Bool), IsWalk K.src K.tgt a l ∧ walkEnd K.src K.tgt a l = b ∧
      ∀ p ∈ l, p.1 ∈ Es := by
  induction h with
  | rel x y hxy =>
    obtain ⟨e, he, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ := hxy
    · exact ⟨[(e, true)], ⟨rfl, trivial⟩, rfl, by simp [he]⟩
    · exact ⟨[(e, false)], ⟨rfl, trivial⟩, rfl, by simp [he]⟩
  | refl x => exact ⟨[], trivial, rfl, by simp⟩
  | symm x y _ ih =>
    obtain ⟨l, hl, hle, hlE⟩ := ih
    have := isWalk_rev _ _ hl
    rw [hle] at this
    refine ⟨rev l, this.1, this.2, fun p hp => ?_⟩
    simp only [rev, List.mem_reverse, List.mem_map] at hp
    obtain ⟨q, hq, rfl⟩ := hp
    exact hlE q hq
  | trans x y z _ _ ih1 ih2 =>
    obtain ⟨l₁, h₁, he₁, hE₁⟩ := ih1
    obtain ⟨l₂, h₂, he₂, hE₂⟩ := ih2
    refine ⟨l₁ ++ l₂, (isWalk_append _ _ _).mpr ⟨h₁, he₁ ▸ h₂⟩, by
      rw [walkEnd_append, he₁, he₂], fun p hp => ?_⟩
    rcases List.mem_append.mp hp with hp | hp
    · exact hE₁ p hp
    · exact hE₂ p hp

end CombComplex

/-- Transport of the morphism of a closed walk along equalities of base points and walks. -/
lemma wh_transport {Γ : Type} [Group Γ] {L : CombComplex Γ} {x x' : L.V} (hx : x' = x)
    {l l' : List (L.E × Bool)} (hl : l' = l) (h : IsWalk L.src L.tgt x l)
    (h' : IsWalk L.src L.tgt x' l') (hy : walkEnd L.src L.tgt x l = x)
    (hy' : walkEnd L.src L.tgt x' l' = x') :
    L.wh x l h x hy = eqToHom (congrArg (CombComplex.vtx L) hx.symm) ≫ L.wh x' l' h' x' hy' ≫
      eqToHom (congrArg (CombComplex.vtx L) hx) := by
  subst hx; subst hl; simp

end CDCompact.Comb
