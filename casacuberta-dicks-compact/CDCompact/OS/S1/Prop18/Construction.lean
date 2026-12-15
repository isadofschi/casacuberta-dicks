/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S1.Prop18.Shifted
import CDCompact.OS.S1.Prop18.Lemma15
import CDCompact.Shared.GroupTheory.Subgroup.ConjAction
import CDCompact.Shared.GroupTheory.GroupAction.Basic

/-!
# [OS02, Prop. 1.8] for `d = 1`: a finite `G`-tree without fixed vertex

Let `G` be a finite group such that:
* no maximal subgroup is normal;
* `G` is simple and not a `p`-group;
* for every proper non-maximal `H`, the order complex of `{K | H < K < G}` has `H₁ = 0`
  (`Hyp`).

We build a finite `G`-graph with these properties:
* vertices are the maximal subgroups (conjugation action);
* edges are triples `(K, a, b)` of subgroups, joining `a` to `b`, with `K` the stabilizer;
* the fixed subgraph `T^K` is a subtree for every proper `K` (`Good`).

The construction runs over the conjugacy classes, largest subgroups first (`step`). At `H`:
* `T^H` is a forest, by the nerve lemma (`forest_inj`);
* its components form an `N(H)`-set that satisfies [OS02, Lemma 1.5]: one root component, and the
  others are permuted freely by `N(H)/H` (`exists_root`);
* one `G`-orbit of edges of type `G/H` is added per free orbit of components. Each joins a
  component to the root component.

At the end `T = T^1` is a finite tree on which `G` acts. By `Tree.IsTree.exists_fixed`, `G` fixes
a maximal subgroup, which is then normal: a contradiction (`false_of_hyp`).
-/

open Finsupp CDCompact.Tree CDCompact.Graph CDCompact.Smith MulAction Set

namespace CDCompact.Prop18

variable {G : Type} [Group G]

attribute [local instance] Subgroup.conjMulAction

open Subgroup.ConjMulAction (smul_def mem_smul_iff smul_mem_smul smul_le_smul smul_lt_smul
  smul_top smul_eq_top isCoatom_smul smul_eq_self_of_mem mem_normalizer_of_smul_eq
  normal_of_stabilizer_eq_top card_smul smul_eq_of_le)

/-! ### The graph -/

/-- Edges: a stabilizer and two endpoints. -/
abbrev Ed (G : Type) [Group G] := Subgroup G × Subgroup G × Subgroup G

/-- Source. -/
def src : Ed G → Subgroup G := fun e => e.2.1
/-- Target. -/
def tgt : Ed G → Subgroup G := fun e => e.2.2

@[simp] lemma src_smul (g : G) (e : Ed G) : src (g • e) = g • src e := rfl
@[simp] lemma tgt_smul (g : G) (e : Ed G) : tgt (g • e) = g • tgt e := rfl

/-- Vertices: the maximal subgroups. -/
def Vs (G : Type) [Group G] : Set (Subgroup G) := {M | IsCoatom M}

/-- Vertices fixed by `K`. -/
def FixV (K : Subgroup G) : Set (Subgroup G) := {v | v ∈ Vs G ∧ ∀ k ∈ K, k • v = v}

/-- Edges of `Es` fixed by `K`. -/
def FixE (Es : Set (Ed G)) (K : Subgroup G) : Set (Ed G) := {e | e ∈ Es ∧ ∀ k ∈ K, k • e = e}

lemma FixV_anti {K L : Subgroup G} (h : K ≤ L) : FixV L ⊆ FixV K :=
  fun _ hv => ⟨hv.1, fun k hk => hv.2 k (h hk)⟩

lemma FixE_anti {Es : Set (Ed G)} {K L : Subgroup G} (h : K ≤ L) : FixE Es L ⊆ FixE Es K :=
  fun _ he => ⟨he.1, fun k hk => he.2 k (h hk)⟩

/-- The shape of the set of processed subgroups. -/
structure Shape (S : Set (Subgroup G)) : Prop where
  proper : ∀ K ∈ S, K ≠ ⊤
  conj : ∀ K ∈ S, ∀ g : G, g • K ∈ S
  up : ∀ K ∈ S, ∀ L, K ≤ L → L ≠ ⊤ → L ∈ S

/-- The invariant of the construction. -/
structure Good (S : Set (Subgroup G)) (Es : Set (Ed G)) : Prop where
  inv : ∀ g : G, ∀ e ∈ Es, g • e ∈ Es
  cl : Closed src tgt (Vs G) Es
  stab : ∀ e ∈ Es, stabilizer G e ∈ S
  tree : ∀ K ∈ S, SubTree src tgt (FixV K) (FixE Es K)

lemma closed_fix {Es : Set (Ed G)} (hcl : Closed src tgt (Vs G) Es) (K : Subgroup G) :
    Closed src tgt (FixV K) (FixE Es K) := fun e he =>
  ⟨⟨(hcl e he.1).1, fun k hk => by rw [← src_smul, he.2 k hk]⟩,
   ⟨(hcl e he.1).2, fun k hk => by rw [← tgt_smul, he.2 k hk]⟩⟩

/-- The hypotheses on `G`. -/
structure Hyp (G : Type) [Group G] : Prop where
  coatom : ∀ M : Subgroup G, IsCoatom M → ¬ M.Normal
  simple : ∀ H : Subgroup G, H.Normal → H = ⊥ ∨ H = ⊤
  notP : ∀ p : ℕ, p.Prime → ¬ IsPGroup p G
  nerve : ∀ H : Subgroup G, H ≠ ⊤ → ¬ IsCoatom H →
    ExactAt (C := fun n => Nerve.oS {K : Subgroup G // H < K ∧ K ≠ ⊤} n →₀ ℤ)
      (Nerve.od {K : Subgroup G // H < K ∧ K ≠ ⊤}) (fun _ => ⊤) 2

lemma stabilizer_ne_top_of_coatom (hG : Hyp G) {M : Subgroup G} (hM : IsCoatom M) :
    stabilizer G M ≠ ⊤ := fun h => hG.coatom M hM (normal_of_stabilizer_eq_top h)

/-! ### Step A: `T^H` is a forest -/

section Step

variable [Finite G] (hG : Hyp G) {S₀ : Set (Subgroup G)} (hS : Shape S₀) {Es₀ : Set (Ed G)}
  (hgood : Good S₀ Es₀) {H : Subgroup G} (hHt : H ≠ ⊤) (hHS : ∀ g : G, g • H ∉ S₀)
  (hup : ∀ K, H < K → K ≠ ⊤ → K ∈ S₀)

omit [Finite G] in
include hG hS hgood hHt hHS hup in
theorem forest_inj : ∀ c ∈ supported ℤ ℤ (FixE Es₀ H), bd src tgt c = 0 → c = 0 := by
  have hHS' : H ∉ S₀ := by simpa using hHS 1
  -- stabilizers of edges of `T^H` lie strictly above `H`
  have hlt : ∀ e ∈ FixE Es₀ H, H < stabilizer G e := fun e he =>
    lt_of_le_of_ne (le_stabilizer_iff.mpr he.2) fun h => hHS' (h ▸ hgood.stab e he.1)
  by_cases hcoat : IsCoatom H
  · intro c hc _
    have hempty : FixE Es₀ H = ∅ := eq_empty_of_forall_notMem fun e he =>
      (hS.proper _ (hgood.stab e he.1)) (hcoat.2 _ (hlt e he))
    rw [hempty, supported_empty, Submodule.mem_bot] at hc
    exact hc
  · have hne : ∃ K, H < K ∧ K ≠ ⊤ := by
      by_contra h
      push Not at h
      exact hcoat ⟨hHt, fun K hK => h K hK⟩
    let ι := {K : Subgroup G // H < K ∧ K ≠ ⊤}
    have : Nonempty ι := let ⟨K, hK⟩ := hne; ⟨⟨K, hK⟩⟩
    have key := inj_union_of_nerve (ι := ι) (fun K => FixV K.1) (fun K => FixE Es₀ K.1)
      (fun h => FixV_anti h) (fun h => FixE_anti h) (fun K => closed_fix hgood.cl K.1)
      (fun K v hv => ⟨⟨stabilizer G v, lt_of_lt_of_le K.2.1 (le_stabilizer_iff.mpr hv.2),
          stabilizer_ne_top_of_coatom hG hv.1⟩,
        ⟨hv.1, le_stabilizer_iff.mp le_rfl⟩, fun β hβ => le_stabilizer_iff.mpr hβ.2⟩)
      (fun K e he => ⟨⟨stabilizer G e, lt_of_lt_of_le K.2.1 (le_stabilizer_iff.mpr he.2),
          hS.proper _ (hgood.stab e he.1)⟩,
        ⟨he.1, le_stabilizer_iff.mp le_rfl⟩, fun β hβ => le_stabilizer_iff.mpr hβ.2⟩)
      (fun K => hgood.tree K.1 (hup K.1 K.2.1 K.2.2)) (hG.nerve H hHt hcoat)
    intro c hc hc0
    refine key c (supported_mono (fun e he => ?_) hc) hc0
    exact mem_iUnion.mpr ⟨⟨stabilizer G e, hlt e he, hS.proper _ (hgood.stab e he.1)⟩,
      ⟨he.1, le_stabilizer_iff.mp le_rfl⟩⟩

end Step

/-! ### Step B: the root component -/

lemma smul_mem_FixV {n : G} {H : Subgroup G} (hn : n ∈ Subgroup.normalizer (H : Set G))
    {v : Subgroup G} (hv : v ∈ FixV H) : n • v ∈ FixV H :=
  ⟨isCoatom_smul hv.1, fun k hk => by
    rw [show k • n • v = n • (n⁻¹ * k * n) • v by simp [smul_smul, mul_assoc],
      hv.2 _ ((Subgroup.mem_normalizer_iff''.mp hn k).mp hk)]⟩

lemma smul_mem_FixE {Es : Set (Ed G)} (hinv : ∀ g : G, ∀ e ∈ Es, g • e ∈ Es) {n : G}
    {H : Subgroup G} (hn : n ∈ Subgroup.normalizer (H : Set G)) {e : Ed G} (he : e ∈ FixE Es H) :
    n • e ∈ FixE Es H :=
  ⟨hinv n e he.1, fun k hk => by
    rw [show k • n • e = n • (n⁻¹ * k * n) • e by simp [smul_smul, mul_assoc],
      he.2 _ ((Subgroup.mem_normalizer_iff''.mp hn k).mp hk)]⟩

lemma conn_smul {Es : Set (Ed G)} {g : G} (hEs : ∀ e ∈ Es, g • e ∈ Es) {a b : Subgroup G}
    (h : conn src tgt Es a b) : conn src tgt Es (g • a) (g • b) := by
  induction h with
  | rel x y hxy =>
    obtain ⟨e, he, hxy⟩ := hxy
    refine Relation.EqvGen.rel _ _ ⟨g • e, hEs e he, ?_⟩
    rcases hxy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact Or.inl ⟨rfl, rfl⟩
    · exact Or.inr ⟨rfl, rfl⟩
  | refl => exact conn_refl _ _
  | symm _ _ _ ih => exact conn_symm ih
  | trans _ _ _ _ _ ih1 ih2 => exact conn_trans ih1 ih2

/-- An action on a quotient by a compatible setoid. -/
@[reducible] def quotAct {N Y : Type*} [Group N] [MulAction N Y] (s : Setoid Y)
    (hs : ∀ (n : N) a b, s a b → s (n • a) (n • b)) : MulAction N (Quotient s) where
  smul n := Quotient.map (n • ·) (hs n)
  one_smul := Quotient.ind fun a => by
    change Quotient.mk s ((1 : N) • a) = _
    rw [one_smul]
  mul_smul n m := Quotient.ind fun a => by
    change Quotient.mk s ((n * m) • a) = Quotient.mk s (n • m • a)
    rw [mul_smul]

lemma exists_coatom_fix {H : Subgroup G} [Finite G] (hHt : H ≠ ⊤) : (FixV H).Nonempty := by
  obtain h | ⟨M, hM, hHM⟩ := IsCoatomic.eq_top_or_exists_le_coatom H
  · exact absurd h hHt
  · exact ⟨M, hM, fun k hk => smul_eq_self_of_mem (Subgroup.le_normalizer (hHM hk))⟩

section Step

variable [Finite G] (hG : Hyp G) {S₀ : Set (Subgroup G)} (hS : Shape S₀) {Es₀ : Set (Ed G)}
  (hgood : Good S₀ Es₀) {H : Subgroup G} (hHt : H ≠ ⊤) (hHS : ∀ g : G, g • H ∉ S₀)
  (hup : ∀ K, H < K → K ≠ ⊤ → K ∈ S₀)

include hG hS hgood hHt hHS hup in
/-- **The root component** ([OS02, Lemma 1.5] applied to the components of `T^H`). -/
theorem exists_root : ∃ b ∈ FixV H,
    (∀ n ∈ Subgroup.normalizer (H : Set G), conn src tgt (FixE Es₀ H) b (n • b)) ∧
    ∀ v ∈ FixV H, ¬ conn src tgt (FixE Es₀ H) b v →
      ∀ n ∈ Subgroup.normalizer (H : Set G), conn src tgt (FixE Es₀ H) v (n • v) → n ∈ H := by
  classical
  set Ey := FixE Es₀ H with hEy
  set N := Subgroup.normalizer (H : Set G) with hN
  have hinj := forest_inj hG hS hgood hHt hHS hup
  have hNE : ∀ n : N, ∀ e ∈ Ey, (n : G) • e ∈ Ey := fun n e he => smul_mem_FixE hgood.inv n.2 he
  -- the `N`-set of components
  let YV := {v // v ∈ FixV H}
  let : MulAction N YV := subAction (G := N) (· ∈ FixV H) (fun n v hv => smul_mem_FixV n.2 hv)
  let s : Setoid YV := ⟨fun a b => conn src tgt Ey a.1 b.1,
    ⟨fun a => conn_refl _ _, fun h => conn_symm h, fun h h' => conn_trans h h'⟩⟩
  have hs : ∀ (n : N) (a b : YV), s a b → s (n • a) (n • b) := fun n a b h =>
    conn_smul (g := (n : G)) (hNE n) h
  let := quotAct s hs
  have hmk : ∀ (n : N) (a : YV), (n • Quotient.mk s a) = Quotient.mk s (n • a) := fun _ _ => rfl
  have : Nonempty (Quotient s) := by
    obtain ⟨v, hv⟩ := exists_coatom_fix hHt
    exact ⟨Quotient.mk s ⟨v, hv⟩⟩
  let K : Subgroup N := H.subgroupOf N
  have hK : ∀ k ∈ K, ∀ x : Quotient s, k • x = x := by
    intro k hk x
    induction x using Quotient.inductionOn with
    | h a =>
      rw [hmk]
      congr 1
      exact Subtype.ext (a.2.2 _ (Subgroup.mem_subgroupOf.mp hk))
  have hX : ∀ p : ℕ, p.Prime → ∀ P : Subgroup (N ⧸ K), IsPGroup p P → P ≠ ⊥ →
      ∃! x : Quotient s, ∀ n ∈ P.comap (QuotientGroup.mk' K), n • x = x := by
    intro p hp P hP hPb
    set Q := P.comap (QuotientGroup.mk' K)
    set Pt : Subgroup G := Q.map N.subtype with hPt
    have hHPt : H ≤ Pt := fun h hh => by
      have h1 : QuotientGroup.mk' K (⟨h, Subgroup.le_normalizer hh⟩ : N) = 1 := by
        rw [QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
        exact Subgroup.mem_subgroupOf.mpr hh
      exact ⟨⟨h, Subgroup.le_normalizer hh⟩, Subgroup.mem_comap.mpr (h1 ▸ one_mem P), rfl⟩
    have hPtH : Pt ≠ H := by
      intro he
      apply hPb
      rw [eq_bot_iff]
      intro w hw
      obtain ⟨n, rfl⟩ := QuotientGroup.mk'_surjective K w
      have : (n : G) ∈ H := he ▸ ⟨n, hw, rfl⟩
      exact (Subgroup.mem_bot).mpr
        ((QuotientGroup.eq_one_iff n).mpr (Subgroup.mem_subgroupOf.mpr this))
    have hPtT : Pt ≠ ⊤ := by
      intro htop
      have hNt : N = ⊤ := eq_top_iff.mpr fun g _ => by
        have : g ∈ Pt := htop ▸ Subgroup.mem_top g
        obtain ⟨n, -, rfl⟩ := this
        exact n.2
      have hHn : H.Normal := Subgroup.normalizer_eq_top_iff.mp hNt
      rcases hG.simple H hHn with hbot | htop'
      · apply hG.notP p hp
        intro g
        have : g ∈ Pt := htop ▸ Subgroup.mem_top g
        obtain ⟨n, hn, rfl⟩ := this
        obtain ⟨k, hk⟩ := hP ⟨QuotientGroup.mk' K n, hn⟩
        refine ⟨k, ?_⟩
        have h1 : (QuotientGroup.mk' K n) ^ (p ^ k) = 1 := congrArg Subtype.val hk
        rw [← map_pow, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff] at h1
        have h2 : ((n ^ (p ^ k) : N) : G) ∈ H := Subgroup.mem_subgroupOf.mp h1
        rw [hbot, Subgroup.mem_bot] at h2
        simpa using h2
      · exact hHt htop'
    have hPtS : Pt ∈ S₀ := hup Pt (lt_of_le_of_ne hHPt (Ne.symm hPtH)) hPtT
    have htr := hgood.tree Pt hPtS
    obtain ⟨u, hu⟩ := htr.nonempty
    have huH : u ∈ FixV H := FixV_anti hHPt hu
    refine ⟨Quotient.mk s ⟨u, huH⟩, fun n hn => ?_, fun y hy => ?_⟩
    · rw [hmk]
      congr 1
      exact Subtype.ext (hu.2 _ ⟨n, hn, rfl⟩)
    · induction y using Quotient.inductionOn with
      | h w =>
      have hwfix : ∀ g ∈ Pt, conn src tgt Ey w.1 (g • w.1) := by
        rintro _ ⟨n, hn, rfl⟩
        have := hy n hn
        rw [hmk] at this
        exact conn_symm (Quotient.exact this)
      have hPtN : ∀ g ∈ Pt, g ∈ N := by
        rintro _ ⟨n, -, rfl⟩
        exact n.2
      have hcomp := subTree_component (src := src) (tgt := tgt) hinj w.2
      have hclc := closed_component (closed_fix hgood.cl H) w.1
      obtain ⟨u', hu'c, hu'fix⟩ := hcomp.exists_fixed hclc Pt (fun g e => rfl) (fun g e => rfl)
        (fun g v hv => ⟨smul_mem_FixV (hPtN g g.2) hv.1,
          conn_trans (hwfix g g.2) (conn_smul (g := (g : G)) (hNE ⟨g, hPtN g g.2⟩) hv.2)⟩)
        (fun g e he => ⟨hNE ⟨g, hPtN g g.2⟩ e he.1,
          conn_trans (hwfix g g.2) (conn_smul (g := (g : G)) (hNE ⟨g, hPtN g g.2⟩) he.2)⟩)
      have hu'P : u' ∈ FixV Pt := ⟨hu'c.1.1, fun k hk => hu'fix ⟨k, hk⟩⟩
      obtain ⟨c, hc, hbd⟩ := htr.conn (single u' 1 - single u 1)
        (sub_mem (single_mem_supported ℤ 1 hu'P) (single_mem_supported ℤ 1 hu)) (by simp)
      have huu' : conn src tgt Ey u u' := conn_mono (FixE_anti hHPt) (conn_of_bd hc hbd)
      exact Quotient.sound (conn_trans hu'c.2 (conn_symm huu'))
  obtain ⟨x0, hfix, hfree⟩ := exists_root_of_ker K hK hX
  set b := x0.out with hbdef
  have hb : Quotient.mk s b = x0 := Quotient.out_eq x0
  refine ⟨b.1, b.2, fun n hn => ?_, fun v hv hbv n hn hvn => ?_⟩
  · have := hfix ⟨n, hn⟩
    rw [← hb, hmk] at this
    exact conn_symm (Quotient.exact this)
  · have hne : Quotient.mk s ⟨v, hv⟩ ≠ x0 := fun h => by
      rw [← hb] at h
      exact hbv (conn_symm (Quotient.exact h))
    have := hfree _ hne ⟨n, hn⟩ (by rw [hmk]; exact Quotient.sound (conn_symm hvn))
    exact Subgroup.mem_subgroupOf.mp this

end Step

/-! ### Step C: adding one orbit of edges per free orbit of components -/

lemma FixV_smul (g : G) (H : Subgroup G) :
    FixV (g • H) = (MulAction.toPerm g⁻¹ : Equiv.Perm (Subgroup G)) ⁻¹' FixV H := by
  ext v
  simp only [FixV, Vs, mem_ofPred_eq, mem_preimage, MulAction.toPerm_apply]
  constructor
  · rintro ⟨hv, hfix⟩
    refine ⟨isCoatom_smul hv, fun h hh => ?_⟩
    have := hfix _ (smul_mem_smul (g := g) hh)
    rw [show h • g⁻¹ • v = g⁻¹ • (g * h * g⁻¹) • v by simp [smul_smul, mul_assoc], this]
  · rintro ⟨hv, hfix⟩
    refine ⟨by simpa [smul_smul] using isCoatom_smul (g := g) hv, fun k hk => ?_⟩
    have := hfix _ (mem_smul_iff.mp hk)
    have h2 := congrArg (g • ·) this
    simp only [smul_smul, mul_assoc, mul_inv_cancel, mul_one] at h2
    simpa [smul_smul, mul_assoc] using h2

lemma FixE_smul {Es : Set (Ed G)} (hinv : ∀ g : G, ∀ e ∈ Es, g • e ∈ Es) (g : G)
    (H : Subgroup G) :
    FixE Es (g • H) = (MulAction.toPerm g⁻¹ : Equiv.Perm (Ed G)) ⁻¹' FixE Es H := by
  ext e
  simp only [FixE, mem_ofPred_eq, mem_preimage, MulAction.toPerm_apply]
  constructor
  · rintro ⟨he, hfix⟩
    refine ⟨hinv _ e he, fun h hh => ?_⟩
    have := hfix _ (smul_mem_smul (g := g) hh)
    rw [show h • g⁻¹ • e = g⁻¹ • (g * h * g⁻¹) • e by simp [smul_smul, mul_assoc], this]
  · rintro ⟨he, hfix⟩
    refine ⟨by simpa [smul_smul] using hinv g _ he, fun k hk => ?_⟩
    have := hfix _ (mem_smul_iff.mp hk)
    have h2 := congrArg (g • ·) this
    simp only [smul_smul, mul_assoc, mul_inv_cancel, mul_one] at h2
    simpa [smul_smul, mul_assoc] using h2

section Step

variable [Finite G] (hG : Hyp G) {S₀ : Set (Subgroup G)} (hS : Shape S₀) {Es₀ : Set (Ed G)}
  (hgood : Good S₀ Es₀) {H : Subgroup G} (hHt : H ≠ ⊤) (hHS : ∀ g : G, g • H ∉ S₀)
  (hup : ∀ K, H < K → K ≠ ⊤ → K ∈ S₀)

include hG hS hgood hHt hHS hup in
/-- **One step of the construction.** -/
theorem step : ∃ Es, Good (S₀ ∪ {K | ∃ g : G, K = g • H}) Es := by
  classical
  obtain ⟨b, hbH, hroot, hfree⟩ := exists_root hG hS hgood hHt hHS hup
  have hinj := forest_inj hG hS hgood hHt hHS hup
  set Ey := FixE Es₀ H with hEy
  set N := Subgroup.normalizer (H : Set G) with hN
  have hNE : ∀ n ∈ N, ∀ e ∈ Ey, n • e ∈ Ey := fun n hn e he => smul_mem_FixE hgood.inv hn he
  -- orbits of components
  let YV := {v // v ∈ FixV H}
  let R : Setoid YV := ⟨fun a w => ∃ n ∈ N, conn src tgt Ey (n • a.1) w.1,
    ⟨fun a => ⟨1, one_mem _, by rw [one_smul]; exact conn_refl _ _⟩,
     fun {a w} ⟨n, hn, h⟩ => ⟨n⁻¹, inv_mem hn, by
        have := conn_smul (g := n⁻¹) (hNE _ (inv_mem hn)) h
        rw [smul_smul, inv_mul_cancel, one_smul] at this
        exact conn_symm this⟩,
     fun {a w u} ⟨n, hn, h⟩ ⟨m, hm, h'⟩ => ⟨m * n, mul_mem hm hn, by
        have := conn_smul (g := m) (hNE _ hm) h
        rw [smul_smul] at this
        exact conn_trans this h'⟩⟩⟩
  -- the new edges
  let x : Quotient R → Ed G := fun X => (H, X.out.1, b)
  let F : Set (Ed G) :=
    {e | ∃ g : G, ∃ X : Quotient R, ¬ conn src tgt Ey b X.out.1 ∧ e = g • x X}
  -- stabilizers of the new edges
  have hstabx : ∀ X : Quotient R, ¬ conn src tgt Ey b X.out.1 → stabilizer G (x X) = H := by
    intro X hX
    ext g
    rw [mem_stabilizer_iff]
    constructor
    · intro hg
      have h1 : g • H = H := congrArg Prod.fst hg
      have h2 : g • X.out.1 = X.out.1 := congrArg (fun e : Ed G => e.2.1) hg
      have hgN : g ∈ N := mem_normalizer_of_smul_eq h1
      exact hfree _ X.out.2 hX g hgN (by rw [h2]; exact conn_refl _ _)
    · intro hg
      have hgN : g ∈ N := Subgroup.le_normalizer hg
      exact Prod.ext (smul_eq_self_of_mem hgN) (Prod.ext (X.out.2.2 g hg) (hbH.2 g hg))
  have hFstab : ∀ f ∈ F, ∃ g : G, stabilizer G f = g • H := by
    rintro f ⟨g, X, hX, rfl⟩
    exact ⟨g, by rw [stabilizer_smul_eq_stabilizer_map_conj, hstabx X hX]; rfl⟩
  have hFinv : ∀ g : G, ∀ f ∈ F, g • f ∈ F := by
    rintro g' f ⟨g, X, hX, rfl⟩
    exact ⟨g' * g, X, hX, by rw [mul_smul]⟩
  -- no new edge is fixed by a member of `S₀`
  have hFS : ∀ K ∈ S₀, FixE F K = ∅ := by
    intro K hK
    refine eq_empty_of_forall_notMem fun f hf => ?_
    obtain ⟨g, hg⟩ := hFstab f hf.1
    have hle : K ≤ g • H := hg ▸ le_stabilizer_iff.mpr hf.2
    exact hHS g (hS.up K hK _ hle fun h => hHt (smul_eq_top.mp h))
  have hFixU : ∀ K, FixE (Es₀ ∪ F) K = FixE Es₀ K ∪ FixE F K := fun K => by
    ext e; simp only [FixE, mem_union, mem_ofPred_eq]; tauto
  -- the tree at `H`
  have htreeH : SubTree src tgt (FixV H) (FixE (Es₀ ∪ F) H) := by
    rw [hFixU]
    have hFH : ∀ f ∈ FixE F H, ∃ g ∈ N, ∃ X : Quotient R,
        ¬ conn src tgt Ey b X.out.1 ∧ f = g • x X := by
      rintro f ⟨⟨g, X, hX, rfl⟩, hfix⟩
      have hle : H ≤ g • H := by
        have h1 : stabilizer G (g • x X) = g • H := by
          rw [stabilizer_smul_eq_stabilizer_map_conj, hstabx X hX]; rfl
        rw [← h1]; exact le_stabilizer_iff.mpr hfix
      exact ⟨g, mem_normalizer_of_smul_eq (smul_eq_of_le hle), X, hX, rfl⟩
    have hnot : ∀ g ∈ N, ∀ a, ¬ conn src tgt Ey b a → ¬ conn src tgt Ey b (g • a) := by
      intro g hg a ha h
      apply ha
      have := conn_smul (g := g⁻¹) (hNE _ (inv_mem hg)) h
      rw [smul_smul, inv_mul_cancel, one_smul] at this
      exact conn_trans (hroot _ (inv_mem hg)) this
    refine subTree_of_join hbH hinj ?_ ?_ ?_ ?_
    · intro f hf
      obtain ⟨g, hg, X, hX, rfl⟩ := hFH f hf
      exact ⟨smul_mem_FixV hg X.out.2, hnot g hg _ hX⟩
    · intro f hf
      obtain ⟨g, hg, X, hX, rfl⟩ := hFH f hf
      exact ⟨smul_mem_FixV hg hbH, hroot g hg⟩
    · intro f hf f' hf' hc
      obtain ⟨g, hg, X, hX, rfl⟩ := hFH f hf
      obtain ⟨g', hg', X', hX', rfl⟩ := hFH f' hf'
      change conn src tgt Ey (g • X.out.1) (g' • X'.out.1) at hc
      have hXX : X = X' := by
        rw [← Quotient.out_eq X, ← Quotient.out_eq X']
        refine Quotient.sound ⟨g'⁻¹ * g, mul_mem (inv_mem hg') hg, ?_⟩
        have := conn_smul (g := g'⁻¹) (hNE _ (inv_mem hg')) hc
        rwa [smul_smul, smul_smul, inv_mul_cancel, one_smul] at this
      subst hXX
      have hc' := conn_smul (g := g⁻¹) (hNE _ (inv_mem hg)) hc
      rw [smul_smul, smul_smul, inv_mul_cancel, one_smul] at hc'
      have hmem : g⁻¹ * g' ∈ H := hfree _ X.out.2 hX _ (mul_mem (inv_mem hg) hg') hc'
      have hfix : (g⁻¹ * g') • x X = x X := by
        rw [← mem_stabilizer_iff, hstabx X hX]; exact hmem
      conv_lhs => rw [← hfix]
      rw [smul_smul, mul_inv_cancel_left]
    · intro v hv hbv
      set X : Quotient R := Quotient.mk R ⟨v, hv⟩
      obtain ⟨n, hn, hnv⟩ : R X.out ⟨v, hv⟩ := Quotient.exact (Quotient.out_eq X)
      have hX : ¬ conn src tgt Ey b X.out.1 := fun h => hbv (by
        have := conn_smul (g := n) (hNE _ hn) h
        exact conn_trans (hroot n hn) (conn_trans this hnv))
      refine ⟨n • x X, ⟨⟨n, X, hX, rfl⟩, fun k hk => ?_⟩, hnv⟩
      rw [← mem_stabilizer_iff, stabilizer_smul_eq_stabilizer_map_conj, hstabx X hX]
      change k ∈ n • H
      rw [smul_eq_self_of_mem hn]; exact hk
  refine ⟨Es₀ ∪ F, ⟨?_, ?_, ?_, ?_⟩⟩
  · rintro g e (he | he)
    · exact Or.inl (hgood.inv g e he)
    · exact Or.inr (hFinv g e he)
  · rintro e (he | ⟨g, X, hX, rfl⟩)
    · exact hgood.cl e he
    · exact ⟨isCoatom_smul X.out.2.1, isCoatom_smul hbH.1⟩
  · rintro e (he | he)
    · exact Or.inl (hgood.stab e he)
    · obtain ⟨g, hg⟩ := hFstab e he
      exact Or.inr ⟨g, hg⟩
  · rintro K (hK | ⟨g, rfl⟩)
    · rw [hFixU, hFS K hK, union_empty]
      exact hgood.tree K hK
    · rw [FixV_smul, FixE_smul (fun g e he => by
        rcases he with he | he
        · exact Or.inl (hgood.inv g e he)
        · exact Or.inr (hFinv g e he))]
      exact htreeH.preimage _ _ (fun e => rfl) (fun e => rfl)

end Step

/-! ### Induction over conjugacy classes, and the contradiction -/

theorem exists_good [Finite G] (hG : Hyp G) :
    ∀ n (S : Set (Subgroup G)), S.ncard = n → Shape S → ∃ Es, Good S Es := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro S hn hS
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, fun _ _ h => h.elim, fun _ h => h.elim, fun _ h => h.elim, fun _ h => h.elim⟩
  obtain ⟨H, hHS, hmin⟩ := Set.exists_min_image S (fun K => Nat.card K) S.toFinite hne
  let O : Set (Subgroup G) := {K | ∃ g : G, K = g • H}
  have hOS : O ⊆ S := by rintro _ ⟨g, rfl⟩; exact hS.conj H hHS g
  have hS₀ : Shape (S \ O) :=
    { proper := fun K hK => hS.proper K hK.1
      conj := fun K hK g => ⟨hS.conj K hK.1 g, fun ⟨g', hg'⟩ => hK.2 ⟨g⁻¹ * g', by
        rw [mul_smul, ← hg', smul_smul, inv_mul_cancel, one_smul]⟩⟩
      up := fun K hK L hKL hL => ⟨hS.up K hK.1 L hKL hL, fun ⟨g, hg⟩ => hK.2 ⟨g, by
        have hc : Nat.card L ≤ Nat.card K := by
          rw [hg, card_smul]; exact hmin K hK.1
        rw [← hg]
        exact Subgroup.eq_of_le_of_card_ge hKL hc⟩⟩ }
  have hlt : (S \ O).ncard < n := by
    rw [← hn]
    exact Set.ncard_lt_ncard (Set.sdiff_ssubset_left_iff.mpr ⟨H, hHS, ⟨1, (one_smul G H).symm⟩⟩)
      S.toFinite
  obtain ⟨Es₀, hgood⟩ := ih _ hlt (S \ O) rfl hS₀
  have hHt : H ≠ ⊤ := hS.proper H hHS
  obtain ⟨Es, hEs⟩ := step hG hS₀ hgood hHt (fun g h => h.2 ⟨g, rfl⟩) (fun K hK hKt =>
    ⟨hS.up H hHS K hK.le hKt, fun ⟨g, hg⟩ => by
      have : g • H = H := smul_eq_of_le (hg ▸ hK.le)
      exact hK.ne (hg.trans this).symm⟩)
  rw [Set.sdiff_union_of_subset hOS] at hEs
  exact ⟨Es, hEs⟩

/-- **[OS02, Prop. 1.8] for `d = 1`, with the tree fixed point theorem.** Under `Hyp G` there is a
finite tree on which `G` acts without a fixed vertex, which is impossible. -/
theorem false_of_hyp [Finite G] (hG : Hyp G) : False := by
  have hbt : (⊥ : Subgroup G) ≠ ⊤ := by
    intro h
    apply hG.notP 2 Nat.prime_two
    intro g
    refine ⟨0, ?_⟩
    have : g ∈ (⊥ : Subgroup G) := h ▸ Subgroup.mem_top g
    rw [Subgroup.mem_bot] at this
    simp [this]
  have hS : Shape {K : Subgroup G | K ≠ ⊤} :=
    { proper := fun _ h => h
      conj := fun _ h g => fun h' => h (smul_eq_top.mp h')
      up := fun _ _ _ _ h => h }
  obtain ⟨Es, hgood⟩ := exists_good hG _ _ rfl hS
  have ht := hgood.tree ⊥ hbt
  obtain ⟨M, hM, hfix⟩ := ht.exists_fixed (closed_fix hgood.cl ⊥) G (fun _ _ => rfl)
    (fun _ _ => rfl) (fun g v hv => ⟨isCoatom_smul hv.1, fun k hk => by
      rw [Subgroup.mem_bot.mp hk, one_smul]⟩)
    (fun g e he => ⟨hgood.inv g e he.1, fun k hk => by rw [Subgroup.mem_bot.mp hk, one_smul]⟩)
  apply hG.coatom M hM.1
  rw [← Subgroup.normalizer_eq_top_iff]
  exact eq_top_iff.mpr fun g _ => mem_normalizer_of_smul_eq (hfix g)

end CDCompact.Prop18
