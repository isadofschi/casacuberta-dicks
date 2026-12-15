/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.GCW.Tree.FixedPoint
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Connected

/-!
# [OS02, Prop. 5.13], combinatorial core

Let `α` be a finite poset with an order-preserving action of a group `K`. Write `Mx` for the
maximal elements, `NM` for the others, and `Cc` for the components of the comparability graph
of `NM`. The graph `Γ` has vertices `Mx ⊔ Cc` and an edge `[x] — m` whenever `x ∈ NM`, `x ≤ m`
(this is the graph of [OS02, Prop. 5.13], with the parallel edges collapsed).

The only input from `H₁(Δ(α)) = 0` is `CobHyp α`: every integral `1`-cocycle `c` on the
comparability pairs (`c x z = c x y + c y z` for `x ≤ y ≤ z`) is a real coboundary. From it:
* `pot`: every `ℤ`-valued "cochain on `Γ`" (a function `ω m x` of `x ≤ m`, constant along
  chains in `NM`) is a coboundary on the vertices of `Γ`;
* `isTree`: `Γ` is a tree in the chain sense of `Tree.IsTree` (so `K` fixes a vertex `x₀`);
* `Γ_acyclic`, `Γ_connected`: `Γ` is a tree in the sense of `SimpleGraph`;
* `cls_ne`: if `α_{<m}` is disconnected, two of its components lie in different components of
  `NM`, so `m` has two distinct neighbours in `Γ`.

`main`: if moreover (b) each nonmaximal element lies under two maximal ones and (a) no maximal
`m` is fixed by `K`, and `Stab m' ≰ Stab m` for maximal `m ≠ m'`, then each `α_{<m}` is nonempty
and connected. Proof: `x₀ ≠ m` by (a). If `m` has two neighbours `C₁ ≠ C₂`, one of them, `C`,
is not the next vertex on the geodesic from `m` to `x₀`. By (b), `C` has a neighbour `m' ≠ m`,
so `m' — C — m — ⋯ — x₀` is the geodesic from `m'` to `x₀` (non-backtracking walks in trees
are paths). An element `k` fixing `m'` but not `m` fixes `x₀`, hence maps this geodesic to
itself (uniqueness of paths), so it fixes its third vertex `m`: contradiction.
-/

open Finsupp Relation
open CDCompact.Nerve (CobHyp)

namespace CDCompact.OS513

variable {α : Type} [PartialOrder α]

variable (α) in
/-- Nonmaximal elements. -/
abbrev NM := {x : α // ¬ IsMax x}

variable (α) in
/-- Maximal elements. -/
abbrev Mx := {x : α // IsMax x}

variable (α) in
/-- Being in the same component of `NM`. -/
def nmSetoid : Setoid (NM α) := EqvGen.setoid (fun a b : NM α => a.1 ≤ b.1)

variable (α) in
/-- Components of `NM`. -/
abbrev Cc := Quotient (nmSetoid α)

/-- The component of a nonmaximal element. -/
def cls (x : NM α) : Cc α := Quotient.mk (nmSetoid α) x

lemma cls_eq_of_le {x y : NM α} (h : x.1 ≤ y.1) : cls x = cls y :=
  Quotient.sound (EqvGen.rel _ _ h)

variable (α) in
/-- Vertices of `Γ`. -/
abbrev VV := Mx α ⊕ Cc α

variable (α) in
/-- Edges of `Γ`. -/
abbrev EE := {p : Mx α × Cc α // ∃ x : NM α, cls x = p.2 ∧ x.1 ≤ p.1.1}

/-- Source (component end) of an edge. -/
def src (e : EE α) : VV α := Sum.inr e.1.2

/-- Target (maximal end) of an edge. -/
def tgt (e : EE α) : VV α := Sum.inl e.1.1

/-! ### Potentials -/

lemma pot (hcob : CobHyp α) (ω : Mx α → NM α → ℤ)
    (hω : ∀ m (x y : NM α), x.1 ≤ y.1 → y.1 ≤ m.1 → ω m x = ω m y) :
    ∃ H : VV α → ℝ, ∀ m (x : NM α), x.1 ≤ m.1 →
      H (Sum.inl m) - H (Sum.inr (cls x)) = ω m x := by
  classical
  let c : α → α → ℤ := fun a b =>
    if ha : IsMax a then 0 else if hb : IsMax b then ω ⟨b, hb⟩ ⟨a, ha⟩ else 0
  have hc : ∀ x y z, x ≤ y → y ≤ z → c x z = c x y + c y z := by
    intro x y z hxy hyz
    by_cases hx : IsMax x
    · have hy : x = y := le_antisymm hxy (hx hxy)
      subst hy
      have hz : x = z := le_antisymm hyz (hx hyz)
      subst hz
      simp [c, hx]
    · by_cases hy : IsMax y
      · have hz : y = z := le_antisymm hyz (hy hyz)
        subst hz
        simp [c, hx, hy]
      · by_cases hz : IsMax z
        · simp only [c, hx, hy, hz, dite_false, dite_true, zero_add]
          exact hω ⟨z, hz⟩ ⟨x, hx⟩ ⟨y, hy⟩ hxy hyz
        · simp [c, hx, hy, hz]
  obtain ⟨h, hh⟩ := hcob c hc
  have hN : ∀ x y : NM α, x.1 ≤ y.1 → h x.1 = h y.1 := by
    intro x y hxy
    have := hh x.1 y.1 hxy
    simp only [c, x.2, y.2, dite_false, Int.cast_zero] at this
    linarith
  let Hc : Cc α → ℝ := Quotient.lift (fun x : NM α => h x.1) (by
    intro a b hab
    have hab' : EqvGen (fun a b : NM α => a.1 ≤ b.1) a b := hab
    clear hab
    induction hab' with
    | rel x y hxy => exact hN x y hxy
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2)
  refine ⟨fun v => Sum.elim (fun m => h m.1) Hc v, ?_⟩
  intro m x hxm
  have := hh x.1 m.1 hxm
  simp only [c, x.2, m.2, dite_false, dite_true] at this
  simp only [Sum.elim_inl, Sum.elim_inr, Hc, cls, Quotient.lift_mk]
  linarith

open Classical in
lemma cut (hcob : CobHyp α) (e₀ : EE α) :
    ∃ H : VV α → ℝ, ∀ e : EE α, H (tgt e) - H (src e) = if e = e₀ then 1 else 0 := by
  classical
  obtain ⟨H, hH⟩ := pot hcob (fun m x => if m = e₀.1.1 ∧ cls x = e₀.1.2 then 1 else 0) (by
    intro m x y hxy _
    simp only [cls_eq_of_le hxy])
  refine ⟨H, fun e => ?_⟩
  obtain ⟨x, hx, hxm⟩ := e.2
  have h1 := hH e.1.1 x hxm
  rw [hx] at h1
  rw [tgt, src, h1]
  by_cases he : e = e₀
  · subst he
    simp [hx]
  · have hne : ¬(e.1.1 = e₀.1.1 ∧ e.1.2 = e₀.1.2) := fun ⟨h1, h2⟩ =>
      he (Subtype.ext (Prod.ext h1 h2))
    simp [hne, he]

/-! ### Connectivity -/

/-- The vertex of `Γ` of an element. -/
noncomputable def ι (a : α) : VV α := by
  classical
  exact if h : IsMax a then Sum.inl ⟨a, h⟩ else Sum.inr (cls ⟨a, h⟩)

lemma allRel (hconn : ∀ x y : α, ReflTransGen (SymmGen (· ≤ ·)) x y) {R : VV α → VV α → Prop}
    (hR : Equivalence R) (hE : ∀ e : EE α, R (src e) (tgt e)) : ∀ v w, R v w := by
  classical
  have step : ∀ a b : α, a ≤ b → R (ι a) (ι b) := by
    intro a b hab
    by_cases ha : IsMax a
    · have : b = a := le_antisymm (ha hab) hab
      subst this
      exact hR.refl _
    · by_cases hb : IsMax b
      · have := hE ⟨(⟨b, hb⟩, cls ⟨a, ha⟩), ⟨a, ha⟩, rfl, hab⟩
        simpa [ι, ha, hb, src, tgt] using this
      · have hcl : cls ⟨a, ha⟩ = cls ⟨b, hb⟩ := cls_eq_of_le (x := ⟨a, ha⟩) (y := ⟨b, hb⟩) hab
        simp only [ι, ha, hb, dite_false, hcl]
        exact hR.refl _
  have hall : ∀ a b, R (ι a) (ι b) := by
    intro a b
    induction hconn a b with
    | refl => exact hR.refl _
    | tail _ hbc ih =>
      rcases hbc with h | h
      · exact hR.trans ih (step _ _ h)
      · exact hR.trans ih (hR.symm (step _ _ h))
  have hsurj : ∀ v : VV α, ∃ a : α, ι a = v := by
    rintro (m | C)
    · exact ⟨m.1, by simp [ι, m.2]⟩
    · obtain ⟨x, rfl⟩ := Quotient.exists_rep C
      exact ⟨x.1, by simp [ι, x.2, cls]⟩
  intro v w
  obtain ⟨a, rfl⟩ := hsurj v
  obtain ⟨b, rfl⟩ := hsurj w
  exact hall a b

/-! ### `Γ` is a tree (chain form) -/

theorem isTree (hne : Nonempty α) (hconn : ∀ x y : α, ReflTransGen (SymmGen (· ≤ ·)) x y)
    (hcob : CobHyp α) : Tree.IsTree (src (α := α)) tgt := by
  classical
  refine ⟨⟨ι hne.some⟩, ?_, ?_⟩
  · have key : ∀ z : EE α →₀ ℤ, Tree.bd src tgt z = 0 → z = 0 := by
      intro z hz
      ext e₀
      obtain ⟨H, hH⟩ := cut hcob e₀
      let Λ : (VV α →₀ ℤ) →ₗ[ℤ] ℝ := Finsupp.linearCombination ℤ H
      have hcomp : ∀ y : EE α →₀ ℤ, Λ (Tree.bd src tgt y) = (y e₀ : ℝ) := by
        intro y
        induction y using Finsupp.induction_linear with
        | zero => simp
        | add a b ha hb => simp only [map_add, ha, hb, Finsupp.add_apply, Int.cast_add]
        | single e n =>
          rw [Tree.bd_single]
          simp only [Λ, map_zsmul, map_sub, linearCombination_single, one_smul, zsmul_eq_mul]
          rw [hH e]
          by_cases he : e = e₀
          · subst he; simp
          · simp [he, Finsupp.single_apply, Ne.symm he]
      have := hcomp z
      rw [hz, map_zero] at this
      simp only [Finsupp.coe_zero, Pi.zero_apply]
      exact_mod_cast this.symm
    intro a b hab
    have := key (a - b) (by rw [map_sub, hab, sub_self])
    exact sub_eq_zero.mp this
  · intro z hz
    let v₀ : VV α := ι hne.some
    let R : VV α → VV α → Prop := fun v w =>
      (Finsupp.single w (1 : ℤ) - Finsupp.single v 1) ∈ LinearMap.range (Tree.bd src tgt)
    have hR : Equivalence R := by
      refine ⟨fun v => ⟨0, by simp⟩, fun {v w} h => ?_, fun {u v w} h1 h2 => ?_⟩
      · have := neg_mem h
        rwa [neg_sub] at this
      · have := add_mem h2 h1
        convert this using 1
        abel
    have hE : ∀ e, R (src e) (tgt e) := fun e => ⟨single e 1, by simp [Tree.bd_single]⟩
    have hall := allRel hconn hR hE
    have : ∀ y : VV α →₀ ℤ, y - (Tree.aug y) • single v₀ 1 ∈ LinearMap.range (Tree.bd src tgt) := by
      intro y
      induction y using Finsupp.induction_linear with
      | zero => simp
      | add a b ha hb =>
        have := add_mem ha hb
        convert this using 1
        rw [map_add, add_smul]
        abel
      | single v n =>
        have := Submodule.smul_mem _ n (hall v₀ v)
        convert this using 1
        simp [smul_sub]
    obtain ⟨c, hc⟩ := this z
    exact ⟨c, by rw [hc, hz, zero_smul, sub_zero]⟩

/-! ### `Γ` as a simple graph -/

variable (α) in
/-- The graph `Γ`. -/
def Γ : SimpleGraph (VV α) := SimpleGraph.fromRel (fun v w => ∃ e : EE α, src e = v ∧ tgt e = w)

lemma src_ne_tgt (e : EE α) : src e ≠ tgt e := by simp [src, tgt]

lemma Γ_adj_edge (e : EE α) : (Γ α).Adj (src e) (tgt e) :=
  (SimpleGraph.fromRel_adj _ _ _).2 ⟨src_ne_tgt e, Or.inl ⟨e, rfl, rfl⟩⟩

lemma Γ_adj {v w : VV α} (h : (Γ α).Adj v w) :
    ∃ e : EE α, (src e = v ∧ tgt e = w) ∨ (src e = w ∧ tgt e = v) := by
  obtain ⟨-, ⟨e, h1, h2⟩ | ⟨e, h1, h2⟩⟩ := (SimpleGraph.fromRel_adj _ _ _).1 h
  exacts [⟨e, Or.inl ⟨h1, h2⟩⟩, ⟨e, Or.inr ⟨h1, h2⟩⟩]

theorem Γ_connected (hne : Nonempty α) (hconn : ∀ x y : α, ReflTransGen (SymmGen (· ≤ ·)) x y) :
    (Γ α).Connected := by
  haveI : Nonempty (VV α) := ⟨ι hne.some⟩
  exact ⟨allRel hconn (SimpleGraph.reachable_is_equivalence _)
    (fun e => (Γ_adj_edge e).reachable)⟩

theorem Γ_acyclic (hcob : CobHyp α) : (Γ α).IsAcyclic := by
  classical
  rw [SimpleGraph.isAcyclic_iff_forall_adj_isBridge]
  intro u v huv
  rw [SimpleGraph.isBridge_iff]
  obtain ⟨e₀, he₀⟩ := Γ_adj huv
  obtain ⟨H, hH⟩ := cut hcob e₀
  have hconst : ∀ a b, ((Γ α).deleteEdges {s(u, v)}).Adj a b → H a = H b := by
    intro a b hab
    rw [SimpleGraph.deleteEdges_adj] at hab
    obtain ⟨hab, hne⟩ := hab
    obtain ⟨e, he⟩ := Γ_adj hab
    have hee : e ≠ e₀ := by
      rintro rfl
      apply hne
      rw [Set.mem_singleton_iff]
      rcases he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> rcases he₀ with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
        first | rfl | exact Sym2.eq_swap
    have h0 := hH e
    rw [if_neg hee] at h0
    rcases he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> linarith
  have key : ∀ a b, ((Γ α).deleteEdges {s(u, v)}).Reachable a b → H a = H b := by
    rintro a b ⟨w⟩
    induction w with
    | nil => rfl
    | cons h _ ih => exact (hconst _ _ h).trans ih
  intro hreach
  have h1 := key u v hreach
  have h0 := hH e₀
  rw [if_pos rfl] at h0
  rcases he₀ with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> linarith

/-! ### Components of `α_{<m}` -/

/-- Connectivity inside `α_{<m}`. -/
def Z (m : α) : α → α → Prop := ReflTransGen (fun a b => a < m ∧ b < m ∧ SymmGen (· ≤ ·) a b)

private lemma rtg_symm {β : Type*} {r : β → β → Prop} (hr : ∀ a b, r a b → r b a) {a b : β}
    (h : ReflTransGen r a b) : ReflTransGen r b a := by
  induction h with
  | refl => exact .refl
  | tail _ hbc ih => exact ReflTransGen.head (hr _ _ hbc) ih

lemma Z_symm (m : α) : Symmetric (Z m) :=
  fun _ _ h => rtg_symm (fun _ _ h => ⟨h.2.1, h.1, h.2.2.symm⟩) h

/-- Transport of `Z` along a map out of `α_{<m}`. -/
lemma Z_lift {m : α} {β : Type*} (r : β → β → Prop) (g : ∀ a : α, a < m → β)
    (hg : ∀ a b ha hb, SymmGen (· ≤ ·) a b → r (g a ha) (g b hb)) {a b : α} (h : Z m a b) :
    ∀ ha hb, ReflTransGen r (g a ha) (g b hb) := by
  induction h with
  | refl => intro _ _; exact ReflTransGen.refl
  | tail _ hcd ih =>
    intro ha hd
    exact (ih ha hcd.1).tail (hg _ _ _ _ hcd.2.2)

lemma cls_ne (hcob : CobHyp α) {m : α} (hm : IsMax m) {x₁ x₂ : NM α} (h₁ : x₁.1 < m) (h₂ : x₂.1 < m)
    (hZ : ¬ Z m x₁.1 x₂.1) : cls x₁ ≠ cls x₂ := by
  classical
  intro heq
  let mm : Mx α := ⟨m, hm⟩
  obtain ⟨H, hH⟩ := pot hcob (fun m' y => if m' = mm ∧ Z m x₁.1 y.1 then 1 else 0) (by
    intro m' y y' hyy' hy'm
    by_cases hmm : m' = mm
    · have hy'm' : y'.1 ≤ m := by rw [hmm] at hy'm; exact hy'm
      have hy'lt : y'.1 < m := lt_of_le_of_ne hy'm' (fun h => y'.2 (h ▸ hm))
      have hylt : y.1 < m := lt_of_le_of_lt hyy' hy'lt
      have hstep : Z m y.1 y'.1 := ReflTransGen.single ⟨hylt, hy'lt, Or.inl hyy'⟩
      have : Z m x₁.1 y.1 ↔ Z m x₁.1 y'.1 :=
        ⟨fun h => h.trans hstep, fun h => h.trans (Z_symm m hstep)⟩
      simp only [hmm, true_and, this]
    · simp [hmm])
  have e1 := hH mm x₁ h₁.le
  have e2 := hH mm x₂ h₂.le
  rw [heq] at e1
  rw [if_pos ⟨rfl, ReflTransGen.refl⟩] at e1
  rw [if_neg (fun h => hZ h.2)] at e2
  push_cast at e1 e2
  linarith

/-! ### Group actions -/

section Action

variable {K : Type} [Group K] [MulAction K α]
  (hmono : ∀ (k : K) (a b : α), a ≤ b → k • a ≤ k • b)
include hmono

lemma isMax_smul (k : K) {a : α} (h : IsMax a) : IsMax (k • a) := by
  intro b hb
  have h1 := hmono k⁻¹ _ _ hb
  rw [inv_smul_smul] at h1
  have h2 := hmono k _ _ (h h1)
  rwa [smul_inv_smul] at h2

lemma not_isMax_smul (k : K) {a : α} (h : ¬ IsMax a) : ¬ IsMax (k • a) := fun h' =>
  h (by simpa using isMax_smul hmono k⁻¹ h')

/-- The action on nonmaximal elements. -/
def actNM : MulAction K (NM α) where
  smul k x := ⟨k • x.1, not_isMax_smul hmono k x.2⟩
  one_smul x := Subtype.ext (one_smul K x.1)
  mul_smul k l x := Subtype.ext (mul_smul k l x.1)

/-- The action on maximal elements. -/
def actMx : MulAction K (Mx α) where
  smul k x := ⟨k • x.1, isMax_smul hmono k x.2⟩
  one_smul x := Subtype.ext (one_smul K x.1)
  mul_smul k l x := Subtype.ext (mul_smul k l x.1)

lemma smul_rel (k : K) {a b : NM α} (h : EqvGen (fun a b : NM α => a.1 ≤ b.1) a b) :
    EqvGen (fun a b : NM α => a.1 ≤ b.1) (letI := actNM hmono; k • a)
      (letI := actNM hmono; k • b) := by
  letI := actNM hmono
  induction h with
  | rel x y hxy => exact EqvGen.rel _ _ (hmono k _ _ hxy)
  | refl => exact EqvGen.refl _
  | symm _ _ _ ih => exact EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact EqvGen.trans _ _ _ ih1 ih2

/-- The action on components. -/
def actCc : MulAction K (Cc α) := by
  letI := actNM hmono
  exact
  { smul := fun k => Quotient.map (fun x : NM α => k • x) (fun _ _ h => smul_rel hmono k h)
    one_smul := fun C => by
      obtain ⟨x, rfl⟩ := Quotient.exists_rep C
      exact congrArg (Quotient.mk _) (one_smul K x)
    mul_smul := fun k l C => by
      obtain ⟨x, rfl⟩ := Quotient.exists_rep C
      exact congrArg (Quotient.mk _) (mul_smul k l x) }

/-- The action on edges. -/
def actE : MulAction K (EE α) := by
  letI := actNM hmono
  letI := actMx hmono
  letI := actCc hmono
  exact
  { smul := fun k e => ⟨(k • e.1.1, k • e.1.2), by
      obtain ⟨x, hx, hxm⟩ := e.2
      exact ⟨k • x, by rw [← hx]; rfl, hmono k _ _ hxm⟩⟩
    one_smul := fun e => Subtype.ext (Prod.ext (one_smul K e.1.1) (one_smul K e.1.2))
    mul_smul := fun k l e => Subtype.ext (Prod.ext (mul_smul k l e.1.1) (mul_smul k l e.1.2)) }

end Action

/-! ### Main theorem -/

theorem main [Finite α] (K : Type) [Group K] [MulAction K α]
    (hmono : ∀ (k : K) (a b : α), a ≤ b → k • a ≤ k • b)
    (hne : Nonempty α) (hconn : ∀ x y : α, ReflTransGen (SymmGen (· ≤ ·)) x y) (hcob : CobHyp α)
    (hb : ∀ x : α, ¬ IsMax x → ∃ m₁ m₂, IsMax m₁ ∧ IsMax m₂ ∧ m₁ ≠ m₂ ∧ x ≤ m₁ ∧ x ≤ m₂)
    (ha : ∀ m m' : α, IsMax m → IsMax m' → m ≠ m' → ∃ k : K, k • m' = m' ∧ k • m ≠ m)
    (ha' : ∀ m : α, IsMax m → ∃ k : K, k • m ≠ m)
    (m : α) (hm : IsMax m) :
    (∃ x, x < m) ∧ ∀ x y, x < m → y < m → Z m x y := by
  classical
  letI := actNM (K := K) hmono
  letI iMx := actMx (K := K) hmono
  letI iCc := actCc (K := K) hmono
  letI iE := actE (K := K) hmono
  have hT := isTree hne hconn hcob
  have hconnΓ := Γ_connected hne hconn
  have hacyc := Γ_acyclic hcob
  obtain ⟨x₀, hx₀⟩ := Tree.IsTree.exists_fixed _ hT rfl K (fun _ _ => rfl) (fun _ _ => rfl)
  have hx₀ne : ∀ m' (hm' : IsMax m'), x₀ ≠ Sum.inl ⟨m', hm'⟩ := by
    intro m' hm' h
    obtain ⟨k, hk⟩ := ha' m' hm'
    have := hx₀ k
    rw [h, Sum.smul_inl] at this
    exact hk (congrArg Subtype.val (Sum.inl_injective this))
  let mm : Mx α := ⟨m, hm⟩
  have hadj : ∀ x : NM α, x.1 ≤ m → (Γ α).Adj (Sum.inr (cls x)) (Sum.inl mm) :=
    fun x hx => Γ_adj_edge ⟨(mm, cls x), x, rfl, hx⟩
  -- the graph automorphism given by `k`
  let gH : K → (Γ α →g Γ α) := fun k =>
    ⟨fun v => k • v, fun {v w} h => by
      obtain ⟨e, he⟩ := Γ_adj h
      rcases he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact Γ_adj_edge (k • e)
      · exact (Γ_adj_edge (k • e)).symm⟩
  have gH_inj : ∀ k, Function.Injective (gH k) := fun k a b h => MulAction.injective k h
  constructor
  · by_contra hno
    push_neg at hno
    obtain ⟨w⟩ := hconnΓ.preconnected (Sum.inl mm) x₀
    cases w with
    | nil => exact hx₀ne m hm rfl
    | cons h _ =>
      obtain ⟨e, he⟩ := Γ_adj h
      rcases he with ⟨h1, -⟩ | ⟨-, h2⟩
      · simp [src] at h1
      · obtain ⟨x, -, hxm⟩ := e.2
        have he1 : e.1.1 = mm := Sum.inl_injective h2
        rw [he1] at hxm
        exact hno x.1 (lt_of_le_of_ne hxm (fun h => x.2 (h ▸ hm)))
  · intro x₁ x₂ h₁ h₂
    by_contra hZ
    let n₁ : NM α := ⟨x₁, not_isMax_of_lt h₁⟩
    let n₂ : NM α := ⟨x₂, not_isMax_of_lt h₂⟩
    have hcl : cls n₁ ≠ cls n₂ := cls_ne hcob hm (x₁ := n₁) (x₂ := n₂) h₁ h₂ hZ
    obtain ⟨w₀⟩ := hconnΓ.preconnected (Sum.inl mm) x₀
    have hP := w₀.bypass_isPath
    generalize w₀.bypass = w at hP
    cases w with
    | nil => exact hx₀ne m hm rfl
    | @cons _ s _ h p =>
      obtain ⟨n, hnm, hns⟩ : ∃ n : NM α, n.1 < m ∧ Sum.inr (cls n) ≠ s := by
        by_cases hs : Sum.inr (cls n₁) = s
        · exact ⟨n₂, h₂, fun h' => hcl (Sum.inr_injective (hs.trans h'.symm))⟩
        · exact ⟨n₁, h₁, hs⟩
      obtain ⟨m₁, m₂, hm₁, hm₂, h12, hn1, hn2⟩ := hb n.1 n.2
      obtain ⟨m', hm', hm'ne, hnm'⟩ : ∃ m', IsMax m' ∧ m' ≠ m ∧ n.1 ≤ m' := by
        by_cases h1 : m₁ = m
        · exact ⟨m₂, hm₂, fun h2 => h12 (h1.trans h2.symm), hn2⟩
        · exact ⟨m₁, hm₁, h1, hn1⟩
      let mm' : Mx α := ⟨m', hm'⟩
      have hA1 : (Γ α).Adj (Sum.inl mm') (Sum.inr (cls n)) :=
        (Γ_adj_edge ⟨(mm', cls n), n, rfl, hnm'⟩).symm
      have hA2 : (Γ α).Adj (Sum.inr (cls n)) (Sum.inl mm) := hadj n hnm.le
      let W : (Γ α).Walk (Sum.inl mm') x₀ := .cons hA1 (.cons hA2 (.cons h p))
      have hW : W.IsPath := by
        rw [hacyc.isPath_iff_isChain]
        have hc := (hacyc.isPath_iff_isChain _).1 hP
        simp only [W, SimpleGraph.Walk.edges_cons] at hc ⊢
        refine List.isChain_cons_cons.2 ⟨?_, List.isChain_cons_cons.2 ⟨?_, hc⟩⟩
        · intro heq
          rcases Sym2.eq_iff.1 heq with ⟨h1, -⟩ | ⟨h1, -⟩
          · exact Sum.inl_ne_inr h1
          · exact hm'ne (congrArg Subtype.val (Sum.inl_injective h1))
        · intro heq
          rcases Sym2.eq_iff.1 heq with ⟨h1, -⟩ | ⟨h1, -⟩
          · exact Sum.inr_ne_inl h1
          · exact hns h1
      obtain ⟨k, hk1, hk2⟩ := ha m m' hm hm' (Ne.symm hm'ne)
      have e1 : gH k (Sum.inl mm') = Sum.inl mm' := by
        change Sum.inl (k • mm') = _
        exact congrArg Sum.inl (Subtype.ext hk1)
      have e2 : gH k x₀ = x₀ := hx₀ k
      let W' := (W.map (gH k)).copy e1 e2
      have hW' : W'.IsPath := by
        simp only [W', SimpleGraph.Walk.isPath_copy]
        exact hW.map (gH_inj k)
      have hpath := (hacyc.subsingleton_path _ _).elim ⟨W', hW'⟩ ⟨W, hW⟩
      have hsup := congrArg (fun q : (Γ α).Path _ _ => q.1.support[2]?) hpath
      simp only [W', W, SimpleGraph.Walk.support_copy, SimpleGraph.Walk.support_map,
        SimpleGraph.Walk.support_cons, List.map_cons] at hsup
      have h3 : gH k (Sum.inl mm) = Sum.inl mm := by simpa using hsup
      change Sum.inl (k • mm) = _ at h3
      exact hk2 (congrArg Subtype.val (Sum.inl_injective h3))

end CDCompact.OS513
