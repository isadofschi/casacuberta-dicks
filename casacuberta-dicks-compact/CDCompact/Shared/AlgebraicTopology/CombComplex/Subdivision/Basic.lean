/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Pi1Functor
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.Walks
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Triangulation

/-!
# The combinatorial complex of the triangulation `K.tri`

A complex `K : CombComplex G` is triangulated as the abstract simplicial complex `K.tri`
on `K.TV` (`Realization/Triangulation.lean`): each edge is cut into three
segments and each 2-cell `σ` is coned off through a ring `r_k` and a center `c`.

* `triComb K : CombComplex PUnit`: vertices `K.TV`; edges the ordered 1-simplices `a < b`;
  2-cells the 2-simplices `a < b < c`, attached along `[ab⁺, bc⁺, ac⁻]` at `a`.
* `seg h : a ⟶ b`: the free-groupoid morphism of a 1-simplex `{a, b}`, in either direction.
* `Hmt L w₀ m m'`: `m ≫ m'⁻¹` dies in `π₁(L, w₀)`; a congruence on the free groupoid.
* **`simplyConnected_triComb`**: `SimplyConnected K → SimplyConnected (triComb K)`.

Proof of `simplyConnected_triComb`. `sG : GMap K (triComb K)` sends an edge to its three
segments. It respects the relations (`sG_respectsRels`): the subdivided boundary of `σ` is,
modulo triangles, the ring (collar triangles) and the ring is trivial (cone triangles).
Conversely every vertex `w` of `triComb K` has a vertex `r w` of `K` and a path `h w : w ⟶ r w`, and
every edge `a — b` of
`triComb K` is, modulo triangles, `h a ≫ sG(μ) ≫ (h b)⁻¹` for some path `μ` of `K` (`P_all`).
Hence every loop of `triComb K` is conjugate, modulo triangles, to the image of a loop of `K`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

noncomputable section

namespace CDCompact.Comb

/-- The trivial action of `PUnit`. -/
def punitAct (α : Type) : MulAction PUnit α where
  smul _ x := x
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

/-! ### Killed loops: base change and the homotopy relation -/

section Hmt

variable {Γ : Type} [Group Γ] (L : CombComplex Γ) (w₀ : L.V)

/-- `m` and `m'` agree modulo the attaching loops: `m ≫ m'⁻¹` dies in `π₁(L, w₀)`. -/
def Hmt {x y : Quiver.FreeGroupoid L.V} (m m' : x ⟶ y) : Prop :=
  Killed L w₀ (m ≫ Groupoid.inv m')

variable {L w₀}

lemma hmt_of_eq {x y : Quiver.FreeGroupoid L.V} {m m' : x ⟶ y} (h : m = m') :
    Hmt L w₀ m m' := by
  subst h
  exact killed_of_eq (killed_id x) (by simp [Groupoid.inv_eq_inv])

lemma Hmt.symm {x y : Quiver.FreeGroupoid L.V} {m m' : x ⟶ y} (h : Hmt L w₀ m m') :
    Hmt L w₀ m' m :=
  killed_of_eq (killed_inv h) (by simp [Groupoid.inv_eq_inv])

lemma Hmt.trans {x y : Quiver.FreeGroupoid L.V} {m m' m'' : x ⟶ y} (h : Hmt L w₀ m m')
    (h' : Hmt L w₀ m' m'') : Hmt L w₀ m m'' :=
  killed_of_eq (killed_comp h h') (by simp [Groupoid.inv_eq_inv])

lemma Hmt.comp_left {x y z : Quiver.FreeGroupoid L.V} (a : z ⟶ x) {m m' : x ⟶ y}
    (h : Hmt L w₀ m m') : Hmt L w₀ (a ≫ m) (a ≫ m') :=
  killed_of_eq (killed_conj a h) (by simp [Groupoid.inv_eq_inv])

lemma Hmt.comp_right {x y z : Quiver.FreeGroupoid L.V} (b : y ⟶ z) {m m' : x ⟶ y}
    (h : Hmt L w₀ m m') : Hmt L w₀ (m ≫ b) (m' ≫ b) :=
  killed_of_eq h (by simp [Groupoid.inv_eq_inv])

lemma Hmt.comp {x y z : Quiver.FreeGroupoid L.V} {m m' : x ⟶ y} {n n' : y ⟶ z}
    (h : Hmt L w₀ m m') (h' : Hmt L w₀ n n') : Hmt L w₀ (m ≫ n) (m' ≫ n') :=
  (h.comp_right n).trans (h'.comp_left m')

lemma Hmt.inv {x y : Quiver.FreeGroupoid L.V} {m m' : x ⟶ y} (h : Hmt L w₀ m m') :
    Hmt L w₀ (Groupoid.inv m) (Groupoid.inv m') :=
  killed_of_eq (killed_conj (Groupoid.inv m) h.symm) (by simp [Groupoid.inv_eq_inv])

lemma killed_of_hmt {x : Quiver.FreeGroupoid L.V} {ℓ : x ⟶ x} (h : Hmt L w₀ ℓ (𝟙 x)) :
    Killed L w₀ ℓ :=
  killed_of_eq h (by simp [Groupoid.inv_eq_inv])

lemma hmt_of_killed {x : Quiver.FreeGroupoid L.V} {ℓ : x ⟶ x} (h : Killed L w₀ ℓ) :
    Hmt L w₀ ℓ (𝟙 x) :=
  killed_of_eq h (by simp [Groupoid.inv_eq_inv])

lemma comp_ginv_cancel {C : Type*} [Groupoid C] {a b c : C} (f : a ⟶ b) (g : b ⟶ c) :
    (f ≫ g) ≫ Groupoid.inv g = f := by
  simp [Groupoid.inv_eq_inv]

end Hmt

/-! ### The complex `triComb K` -/

section TriComb

variable {G : Type} [Group G] (K : CombComplex G)

/-- Edges of `triComb K`: the ordered 1-simplices `a < b` of `K.tri`. -/
def TriE : Type := {p : K.TV × K.TV // p.1 < p.2 ∧ ({p.1, p.2} : Finset K.TV) ∈ K.tri.faces}

/-- 2-cells of `triComb K`: the ordered 2-simplices `a < b < c` of `K.tri`. -/
def TriF : Type :=
  {q : K.TV × K.TV × K.TV // q.1 < q.2.1 ∧ q.2.1 < q.2.2 ∧
    ({q.1, q.2.1, q.2.2} : Finset K.TV) ∈ K.tri.faces}

variable {K}

lemma face_mono {s t : Finset K.TV} (ht : t ∈ K.tri.faces) (hst : s ⊆ t) (hs : s.Nonempty) :
    s ∈ K.tri.faces := by
  obtain ⟨-, u, hu, htu⟩ := ht
  exact ⟨hs, u, hu, hst.trans htu⟩

lemma pair_sub_ab (a b c : K.TV) : ({a, b} : Finset K.TV) ⊆ {a, b, c} := by
  intro x hx; simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢; tauto

lemma pair_sub_bc (a b c : K.TV) : ({b, c} : Finset K.TV) ⊆ {a, b, c} := by
  intro x hx; simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢; tauto

lemma pair_sub_ac (a b c : K.TV) : ({a, c} : Finset K.TV) ⊆ {a, b, c} := by
  intro x hx; simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢; tauto

/-- The edge `ab` of a 2-simplex `a < b < c`. -/
def TriF.ab (q : TriF K) : TriE K :=
  ⟨(q.1.1, q.1.2.1), q.2.1, face_mono q.2.2.2 (pair_sub_ab _ _ _) (Finset.insert_nonempty _ _)⟩

/-- The edge `bc` of a 2-simplex `a < b < c`. -/
def TriF.bc (q : TriF K) : TriE K :=
  ⟨(q.1.2.1, q.1.2.2), q.2.2.1,
    face_mono q.2.2.2 (pair_sub_bc _ _ _) (Finset.insert_nonempty _ _)⟩

/-- The edge `ac` of a 2-simplex `a < b < c`. -/
def TriF.ac (q : TriF K) : TriE K :=
  ⟨(q.1.1, q.1.2.2), q.2.1.trans q.2.2.1,
    face_mono q.2.2.2 (pair_sub_ac _ _ _) (Finset.insert_nonempty _ _)⟩

variable (K)

/-- **The combinatorial complex of the triangulation `K.tri`** (trivial group). Its 2-cell
`a < b < c` is attached along `ab · bc · (ac)⁻¹`, based at `a`. -/
@[reducible] def triComb : CombComplex PUnit where
  V := K.TV
  E := TriE K
  F := TriF K
  actV := punitAct _
  actE := punitAct _
  actF := punitAct _
  src e := e.1.1
  tgt e := e.1.2
  smul_src _ _ := rfl
  smul_tgt _ _ := rfl
  base q := q.1.1
  walk q := [(q.ab, true), (q.bc, true), (q.ac, false)]
  isWalk _ := ⟨rfl, rfl, rfl, trivial⟩
  closed _ := rfl
  smul_base _ _ := rfl
  smul_walk _ _ := rfl

variable {K}

/-! ### Segments -/

/-- `{a, b}` is a 1-simplex of `K.tri` (`a ≠ b`). -/
def IsEdge (a b : K.TV) : Prop := a ≠ b ∧ ({a, b} : Finset K.TV) ∈ K.tri.faces

lemma IsEdge.symm {a b : K.TV} (h : IsEdge a b) : IsEdge b a :=
  ⟨h.1.symm, by rw [Finset.pair_comm]; exact h.2⟩

/-- The morphism of the free groupoid of `triComb K` traversing the 1-simplex `{a, b}` from `a`
to `b`. -/
def seg {a b : K.TV} (h : IsEdge a b) : vtx (triComb K) a ⟶ vtx (triComb K) b :=
  if hab : a < b then edgeHom (triComb K) (⟨(a, b), hab, h.2⟩ : TriE K)
  else Groupoid.inv (edgeHom (triComb K)
    (⟨(b, a), lt_of_le_of_ne (not_lt.1 hab) h.1.symm, h.symm.2⟩ : TriE K))

lemma seg_of_lt {a b : K.TV} (h : IsEdge a b) (hab : a < b) :
    seg h = edgeHom (triComb K) (⟨(a, b), hab, h.2⟩ : TriE K) := dif_pos hab

lemma seg_symm {a b : K.TV} (h : IsEdge a b) : seg h.symm = Groupoid.inv (seg h) := by
  rcases lt_or_gt_of_ne h.1 with hab | hba
  · rw [seg_of_lt h hab]
    exact dif_neg (not_lt.2 hab.le)
  · rw [seg_of_lt h.symm hba]
    have : seg h = Groupoid.inv (edgeHom (triComb K) (⟨(b, a), hba, h.symm.2⟩ : TriE K)) :=
      dif_neg (not_lt.2 hba.le)
    rw [this, Groupoid.inv_eq_inv, Groupoid.inv_eq_inv, IsIso.inv_inv]

lemma seg_comp_seg_symm {a b : K.TV} (h : IsEdge a b) : seg h ≫ seg h.symm = 𝟙 _ := by
  rw [seg_symm h]; simp [Groupoid.inv_eq_inv]

lemma seg_symm_comp_seg {a b : K.TV} (h : IsEdge a b) : seg h.symm ≫ seg h = 𝟙 _ := by
  rw [seg_symm h]; simp [Groupoid.inv_eq_inv]

/-- Transport of segments along equalities of endpoints. -/
lemma seg_congr {a b a' b' : K.TV} (h : IsEdge a b) (h' : IsEdge a' b') (ha : a = a')
    (hb : b = b') : seg h = eqToHom (congrArg (vtx (triComb K)) ha) ≫ seg h' ≫
      eqToHom (congrArg (vtx (triComb K)) hb.symm) := by
  subst ha hb; simp

lemma isEdge_of_sub {a b : K.TV} {t : Finset K.TV} (ht : t ∈ K.tri.faces)
    (hs : ({a, b} : Finset K.TV) ⊆ t) (hab : a ≠ b) : IsEdge a b :=
  ⟨hab, face_mono ht hs (Finset.insert_nonempty _ _)⟩

lemma ne_of_key {a b : K.TV} (h : TV.key a ≠ TV.key b) : a ≠ b := fun e => h (congrArg _ e)

lemma isEdge_of_isSeg {a b : K.TV} (h : K.IsSeg a b) : IsEdge a b := by
  obtain ⟨e, he⟩ := h
  exact ⟨ne_of_key (IsSeg.key_ne K ⟨e, he⟩),
    ⟨Finset.insert_nonempty _ _, _, Or.inr (Or.inl ⟨e, he⟩), subset_rfl⟩⟩

/-! ### The faces of the triangulation -/

open TV in
lemma isEdge_src_ep (e : K.E) : IsEdge (TV.v (K.src e)) (TV.ep e 0) :=
  isEdge_of_isSeg (K.isSeg_src e)

lemma isEdge_ep (e : K.E) : IsEdge (TV.ep e 0 : K.TV) (TV.ep e 1) :=
  isEdge_of_isSeg (K.isSeg_mid e)

lemma isEdge_ep_tgt (e : K.E) : IsEdge (TV.ep e 1) (TV.v (K.tgt e)) :=
  isEdge_of_isSeg (K.isSeg_tgt e)

lemma bpt_congr (σ : K.F) {a b : ℕ} (h : a % K.nr σ = b % K.nr σ) : K.bpt σ a = K.bpt σ b := by
  unfold CombComplex.bpt
  by_cases hw : (K.walk σ).length = 0
  · have : K.bnd σ = [] := by
      rw [← List.length_eq_zero_iff, K.length_bnd, hw]
    simp [this]
  · rw [K.length_bnd_of_ne σ hw, h]

lemma rv_congr (σ : K.F) {a b : ℕ} (h : a % K.nr σ = b % K.nr σ) : K.rv σ a = K.rv σ b := by
  simp only [CombComplex.rv]
  congr 1

lemma rv_of_lt (σ : K.F) (j : ℕ) (hj : j < K.nr σ) : K.rv σ j = TV.ring σ j hj := by
  simp only [CombComplex.rv]
  congr 1
  exact Nat.mod_eq_of_lt hj

lemma bpt_of_nil (σ : K.F) (hw : (K.walk σ).length = 0) (k : ℕ) :
    K.bpt σ k = TV.v (K.base σ) := by
  have : K.bnd σ = [] := by rw [← List.length_eq_zero_iff, K.length_bnd, hw]
  simp [CombComplex.bpt, this]

lemma nr_pos (σ : K.F) : 0 < K.nr σ := by have := K.three_le_nr σ; omega

lemma mod_succ (σ : K.F) (k : ℕ) : (k % K.nr σ + 1) % K.nr σ = (k + 1) % K.nr σ :=
  Nat.mod_add_mod k _ 1

lemma face_of_diskGen (σ : K.F) {k : ℕ} (hk : k < K.nr σ) {t : Finset K.TV}
    (ht : t ∈ K.diskGen σ k) (hne : t.Nonempty) : t ∈ K.tri.faces :=
  ⟨hne, t, Or.inr (Or.inr ⟨σ, k, hk, ht⟩), subset_rfl⟩

lemma face1 (σ : K.F) (k : ℕ) :
    ({TV.ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) ∈ K.tri.faces := by
  have h := face_of_diskGen σ (Nat.mod_lt k (nr_pos σ))
    (t := {TV.ctr σ, K.rv σ (k % K.nr σ), K.rv σ (k % K.nr σ + 1)})
    (by unfold CombComplex.diskGen; split_ifs <;> simp) (Finset.insert_nonempty _ _)
  rwa [rv_congr σ (Nat.mod_mod k _), rv_congr σ (mod_succ σ k)] at h

lemma face2 (σ : K.F) (k : ℕ) :
    ({K.rv σ k, K.rv σ (k + 1), K.bpt σ (k + 1)} : Finset K.TV) ∈ K.tri.faces := by
  by_cases hw : (K.walk σ).length = 0
  · have h := face_of_diskGen σ (Nat.mod_lt k (nr_pos σ))
      (t := {K.rv σ (k % K.nr σ), K.rv σ (k % K.nr σ + 1), TV.v (K.base σ)})
      (by unfold CombComplex.diskGen; rw [if_pos hw]; simp) (Finset.insert_nonempty _ _)
    rwa [rv_congr σ (Nat.mod_mod k _), rv_congr σ (mod_succ σ k), ← bpt_of_nil σ hw (k + 1)] at h
  · have h := face_of_diskGen σ (Nat.mod_lt k (nr_pos σ))
      (t := {K.rv σ (k % K.nr σ), K.rv σ (k % K.nr σ + 1), K.bpt σ (k % K.nr σ + 1)})
      (by unfold CombComplex.diskGen; rw [if_neg hw]; simp) (Finset.insert_nonempty _ _)
    rwa [rv_congr σ (Nat.mod_mod k _), rv_congr σ (mod_succ σ k),
      bpt_congr σ (mod_succ σ k)] at h

lemma face3 (σ : K.F) (hw : (K.walk σ).length ≠ 0) (k : ℕ) :
    ({K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)} : Finset K.TV) ∈ K.tri.faces := by
  have h := face_of_diskGen σ (Nat.mod_lt k (nr_pos σ))
    (t := {K.rv σ (k % K.nr σ), K.bpt σ (k % K.nr σ), K.bpt σ (k % K.nr σ + 1)})
    (by unfold CombComplex.diskGen; rw [if_neg hw]; simp) (Finset.insert_nonempty _ _)
  rwa [rv_congr σ (Nat.mod_mod k _), bpt_congr σ (Nat.mod_mod k _),
    bpt_congr σ (mod_succ σ k)] at h

lemma rv_ne_bpt (σ : K.F) (j k : ℕ) : K.rv σ j ≠ K.bpt σ k := ne_of_key fun h => by
  have := K.key_fst_bpt_le σ k
  rw [← h, K.key_rv] at this
  exact absurd this (by norm_num)

lemma ctr_ne_rv (σ : K.F) (k : ℕ) : (TV.ctr σ : K.TV) ≠ K.rv σ k :=
  ne_of_key (by rw [K.key_rv]; simp [TV.key])

lemma rv_ne_succ (σ : K.F) (k : ℕ) : K.rv σ k ≠ K.rv σ (k + 1) := ne_of_key (K.rv_key_ne σ k)

lemma bpt_ne_succ (σ : K.F) (hw : (K.walk σ).length ≠ 0) (k : ℕ) :
    K.bpt σ k ≠ K.bpt σ (k + 1) :=
  ne_of_key (IsSeg.key_ne K (K.isSeg_bpt σ (by simpa using hw) k))

lemma isEdge_rv_bpt (σ : K.F) (k : ℕ) : IsEdge (K.rv σ k) (K.bpt σ k) := by
  by_cases hw : (K.walk σ).length = 0
  · have h := face2 σ k
    rw [bpt_of_nil σ hw (k + 1)] at h
    rw [bpt_of_nil σ hw k]
    exact isEdge_of_sub h (pair_sub_ac _ _ _)
      (by rw [← bpt_of_nil σ hw k]; exact rv_ne_bpt σ k k)
  · exact isEdge_of_sub (face3 σ hw k) (pair_sub_ab _ _ _) (rv_ne_bpt σ k k)

lemma isEdge_ring_bpt (σ : K.F) (j : ℕ) (hj : j < K.nr σ) :
    IsEdge (TV.ring σ j hj : K.TV) (K.bpt σ j) := by
  rw [← rv_of_lt σ j hj]; exact isEdge_rv_bpt σ j

lemma isEdge_ctr_rv (σ : K.F) (k : ℕ) : IsEdge (TV.ctr σ : K.TV) (K.rv σ k) :=
  isEdge_of_sub (face1 σ k) (pair_sub_ab _ _ _) (ctr_ne_rv σ k)

/-! ### The retraction data `r`, `hh` and the subdivision map `sG` -/

/-- The vertex of `K` attached to a vertex of level `≤ 1` of `K.tri`. -/
def rE : K.TV → K.V
  | .v x => x
  | .ep e ⟨0, _⟩ => K.src e
  | .ep e ⟨_ + 1, _⟩ => K.tgt e
  | .ring σ _ _ => K.base σ
  | .ctr σ => K.base σ

/-- The path from a vertex of level `≤ 1` to its vertex of `K`. -/
def hE : (w : K.TV) → (TV.key w).1 ≤ 1 →
    (vtx (triComb K) w ⟶ vtx (triComb K) (TV.v (rE w)))
  | .v _, _ => 𝟙 _
  | .ep e ⟨0, _⟩, _ => seg (isEdge_src_ep e).symm
  | .ep e ⟨n + 1, hn⟩, _ => seg (a := TV.ep e ⟨n + 1, hn⟩) (b := TV.v (K.tgt e))
      (by obtain rfl : n = 0 := by omega
          exact isEdge_ep_tgt e)
  | .ring _ _ _, h => absurd h (by simp [TV.key])
  | .ctr _, h => absurd h (by simp [TV.key])

/-- The ring vertex `r_j` goes to the vertex of `b_j`, through the spoke `r_j — b_j`. -/
def hRing (σ : K.F) (j : ℕ) (hj : j < K.nr σ) :
    vtx (triComb K) (TV.ring σ j hj) ⟶ vtx (triComb K) (TV.v (rE (K.bpt σ j))) :=
  seg (isEdge_ring_bpt σ j hj) ≫ hE (K.bpt σ j) (K.key_fst_bpt_le σ j)

/-- **The vertex of `K` attached to a vertex of `K.tri`.** -/
def rV : K.TV → K.V
  | .ring σ j _ => rE (K.bpt σ j)
  | .ctr σ => rE (K.bpt σ (0 % K.nr σ))
  | w => rE w

/-- **The path from a vertex of `K.tri` to its vertex of `K`.** -/
def hh : (w : K.TV) → (vtx (triComb K) w ⟶ vtx (triComb K) (TV.v (rV w)))
  | .v _ => 𝟙 _
  | .ep e i => hE (.ep e i) le_rfl
  | .ring σ j hj => hRing σ j hj
  | .ctr σ => seg (isEdge_ctr_rv σ 0) ≫ hRing σ (0 % K.nr σ) (Nat.mod_lt _ (nr_pos σ))

lemma hh_eq_hE (w : K.TV) (hw : (TV.key w).1 ≤ 1) : ∃ e : rV w = rE w,
    hh w = hE w hw ≫ eqToHom (congrArg (fun x => vtx (triComb K) (TV.v x)) e.symm) := by
  cases w with
  | v x => exact ⟨rfl, by simp; rfl⟩
  | ep e i => exact ⟨rfl, by erw [eqToHom_refl, Category.comp_id]; obtain ⟨_ | n, hn⟩ := i <;> rfl⟩
  | ring σ j hj => exact absurd hw (by simp [TV.key])
  | ctr σ => exact absurd hw (by simp [TV.key])

variable (K) in
/-- **The subdivision map** `K → triComb K`: an edge goes to its three segments. -/
@[reducible] def sG : GMap K (triComb K) where
  fV := TV.v
  fE e := seg (isEdge_src_ep e) ≫ seg (isEdge_ep e) ≫ seg (isEdge_ep_tgt e)

/-! ### Edges of `triComb K` are images of paths of `K`, modulo triangles -/

section P

variable (w₀ : K.TV)

/-- The square `a — b` / `rV a — rV b` commutes modulo triangles. -/
def P (a b : K.TV) (hab : IsEdge a b) : Prop :=
  ∃ μ : vtx K (rV a) ⟶ vtx K (rV b),
    Hmt (triComb K) w₀ (seg hab ≫ hh b) (hh a ≫ (sG K).Fm μ)

variable {w₀}

lemma hmt_congr {Γ : Type} [Group Γ] {L : CombComplex Γ} {v₀ : L.V}
    {x y : Quiver.FreeGroupoid L.V} {m n m' n' : x ⟶ y} (h : Hmt L v₀ m n) (hm : m = m')
    (hn : n = n') : Hmt L v₀ m' n' := hm ▸ hn ▸ h

/-- Composition of commuting squares. -/
lemma hmt_square_comp {a b c : K.TV} {p : vtx (triComb K) a ⟶ vtx (triComb K) b}
    {q : vtx (triComb K) b ⟶ vtx (triComb K) c} {μ₁ : vtx K (rV a) ⟶ vtx K (rV b)}
    {μ₂ : vtx K (rV b) ⟶ vtx K (rV c)}
    (h₁ : Hmt (triComb K) w₀ (p ≫ hh b) (hh a ≫ (sG K).Fm μ₁))
    (h₂ : Hmt (triComb K) w₀ (q ≫ hh c) (hh b ≫ (sG K).Fm μ₂)) :
    Hmt (triComb K) w₀ ((p ≫ q) ≫ hh c) (hh a ≫ (sG K).Fm (μ₁ ≫ μ₂)) := by
  refine (hmt_congr (h₂.comp_left p) (Category.assoc _ _ _).symm rfl).trans ?_
  refine hmt_congr (h₁.comp_right ((sG K).Fm μ₂)) (Category.assoc _ _ _) ?_
  rw [GMap.Fm_comp, Category.assoc]

lemma P_symm {a b : K.TV} {hab : IsEdge a b} (h : P w₀ a b hab) : P w₀ b a hab.symm := by
  obtain ⟨μ, hμ⟩ := h
  refine ⟨Groupoid.inv μ, ?_⟩
  refine hmt_congr ((hμ.symm.comp_left (seg hab.symm)).comp_right
    (Groupoid.inv ((sG K).Fm μ))) ?_ ?_
  · simp [Groupoid.inv_eq_inv]
  · rw [GMap.Fm_inv, ← Category.assoc (seg hab.symm), seg_symm_comp_seg, Category.id_comp]

lemma P_tri {a b c : K.TV} {hab : IsEdge a b} {hbc : IsEdge b c} {hac : IsEdge a c}
    (h₁ : P w₀ a b hab) (h₂ : P w₀ b c hbc)
    (ht : Hmt (triComb K) w₀ (seg hab ≫ seg hbc) (seg hac)) : P w₀ a c hac := by
  obtain ⟨μ₁, h₁⟩ := h₁
  obtain ⟨μ₂, h₂⟩ := h₂
  exact ⟨μ₁ ≫ μ₂, (ht.symm.comp_right (hh c)).trans (hmt_square_comp h₁ h₂)⟩

lemma P_transport {a b a' b' : K.TV} {hab : IsEdge a b} (hab' : IsEdge a' b') (ha : a = a')
    (hb : b = b') (h : P w₀ a b hab) : P w₀ a' b' hab' := by
  subst ha hb; exact h

/-! #### Edge segments -/

lemma P_src_ep (e : K.E) : P w₀ (TV.v (K.src e)) (TV.ep e 0) (isEdge_src_ep e) := by
  refine ⟨𝟙 _, hmt_of_eq ?_⟩
  show seg (isEdge_src_ep e) ≫ seg (isEdge_src_ep e).symm = 𝟙 _ ≫ (sG K).Fm (𝟙 _)
  rw [seg_comp_seg_symm, GMap.Fm_id, Category.id_comp]

lemma P_ep (e : K.E) : P w₀ (TV.ep e 0) (TV.ep e 1) (isEdge_ep e) := by
  refine ⟨edgeHom K e, hmt_of_eq ?_⟩
  show seg (isEdge_ep e) ≫ seg (isEdge_ep_tgt e) =
    seg (isEdge_src_ep e).symm ≫ (sG K).Fm (edgeHom K e)
  rw [GMap.Fm_edge]
  show _ = seg (isEdge_src_ep e).symm ≫
    (seg (isEdge_src_ep e) ≫ seg (isEdge_ep e) ≫ seg (isEdge_ep_tgt e))
  rw [← Category.assoc (seg (isEdge_src_ep e).symm), seg_symm_comp_seg, Category.id_comp]

lemma P_ep_tgt (e : K.E) : P w₀ (TV.ep e 1) (TV.v (K.tgt e)) (isEdge_ep_tgt e) := by
  refine ⟨𝟙 _, hmt_of_eq ?_⟩
  show seg (isEdge_ep_tgt e) ≫ 𝟙 _ = seg (isEdge_ep_tgt e) ≫ (sG K).Fm (𝟙 _)
  rw [GMap.Fm_id]

lemma mem_pair_cases {a b x y : K.TV} (hs : ({a, b} : Finset K.TV) ⊆ {x, y}) :
    (a = x ∨ a = y) ∧ (b = x ∨ b = y) := by
  have ha := hs (Finset.mem_insert_self a {b})
  have hb := hs (Finset.mem_insert_of_mem (Finset.mem_singleton_self b))
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
  exact ⟨ha, hb⟩

lemma mem_triple_cases {a b x y z : K.TV} (hs : ({a, b} : Finset K.TV) ⊆ {x, y, z}) :
    (a = x ∨ a = y ∨ a = z) ∧ (b = x ∨ b = y ∨ b = z) := by
  have ha := hs (Finset.mem_insert_self a {b})
  have hb := hs (Finset.mem_insert_of_mem (Finset.mem_singleton_self b))
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
  exact ⟨ha, hb⟩

lemma P_pair {a b x y : K.TV} (hab : IsEdge a b) (hs : ({a, b} : Finset K.TV) ⊆ {x, y})
    (hxy : ∀ h, P w₀ x y h) : P w₀ a b hab := by
  obtain ⟨ha, hb⟩ := mem_pair_cases hs
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · exact absurd rfl hab.1
  · exact hxy hab
  · exact P_symm (hxy hab.symm)
  · exact absurd rfl hab.1

lemma P_triple {a b x y z : K.TV} (hab : IsEdge a b) (hs : ({a, b} : Finset K.TV) ⊆ {x, y, z})
    (hxy : ∀ h, P w₀ x y h) (hyz : ∀ h, P w₀ y z h) (hxz : ∀ h, P w₀ x z h) : P w₀ a b hab := by
  obtain ⟨ha, hb⟩ := mem_triple_cases hs
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl
  · exact absurd rfl hab.1
  · exact hxy hab
  · exact hxz hab
  · exact P_symm (hxy hab.symm)
  · exact absurd rfl hab.1
  · exact hyz hab
  · exact P_symm (hxz hab.symm)
  · exact P_symm (hyz hab.symm)
  · exact absurd rfl hab.1

lemma P_of_edgeGen {a b : K.TV} (hab : IsEdge a b) {e : K.E} {t : Finset K.TV}
    (ht : t ∈ K.edgeGen e) (hs : ({a, b} : Finset K.TV) ⊆ t) : P w₀ a b hab := by
  simp only [CombComplex.edgeGen, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl
  · exact P_pair hab hs fun _ => P_src_ep e
  · exact P_pair hab hs fun _ => P_ep e
  · exact P_pair hab hs fun _ => P_ep_tgt e

/-! #### Triangles -/

lemma hmt_tri_sorted {a b c : K.TV} (hab : a < b) (hbc : b < c)
    (hf : ({a, b, c} : Finset K.TV) ∈ K.tri.faces) (h₁ : IsEdge a b) (h₂ : IsEdge b c)
    (h₃ : IsEdge a c) : Hmt (triComb K) w₀ (seg h₁ ≫ seg h₂) (seg h₃) := by
  let q : TriF K := ⟨(a, b, c), hab, hbc, hf⟩
  have hk := killed_loop (K' := triComb K) (v₀' := w₀) q
  refine killed_of_eq hk ?_
  rw [seg_of_lt h₁ hab, seg_of_lt h₂ hbc, seg_of_lt h₃ (hab.trans hbc)]
  simp only [CombComplex.loop, CombComplex.walkHom, eqToHom_refl, Category.id_comp,
    Category.comp_id, Category.assoc]
  rfl

lemma tri_swap12 {x y z : K.TV} {hxy : IsEdge x y} {hyz : IsEdge y z} {hxz : IsEdge x z}
    (h : Hmt (triComb K) w₀ (seg hxy ≫ seg hyz) (seg hxz)) :
    Hmt (triComb K) w₀ (seg hxy.symm ≫ seg hxz) (seg hyz) :=
  hmt_congr (h.symm.comp_left (seg hxy.symm)) rfl (by
    rw [← Category.assoc, seg_symm_comp_seg, Category.id_comp])

lemma tri_swap23 {x y z : K.TV} {hxy : IsEdge x y} {hyz : IsEdge y z} {hxz : IsEdge x z}
    (h : Hmt (triComb K) w₀ (seg hxy ≫ seg hyz) (seg hxz)) :
    Hmt (triComb K) w₀ (seg hxz ≫ seg hyz.symm) (seg hxy) :=
  hmt_congr (h.symm.comp_right (seg hyz.symm)) rfl (by
    rw [Category.assoc, seg_comp_seg_symm, Category.comp_id])

lemma face_perm {x y z a b c : K.TV} (hf : ({x, y, z} : Finset K.TV) ∈ K.tri.faces)
    (h : ∀ w, w = a ∨ w = b ∨ w = c ↔ w = x ∨ w = y ∨ w = z) :
    ({a, b, c} : Finset K.TV) ∈ K.tri.faces := by
  convert hf using 1
  ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; exact h w

/-- **The triangle relation**, for any order of the vertices of a 2-simplex. -/
lemma hmt_tri {x y z : K.TV} (hf : ({x, y, z} : Finset K.TV) ∈ K.tri.faces)
    (hxy : IsEdge x y) (hyz : IsEdge y z) (hxz : IsEdge x z) :
    Hmt (triComb K) w₀ (seg hxy ≫ seg hyz) (seg hxz) := by
  rcases lt_or_gt_of_ne hxy.1 with h1 | h1 <;> rcases lt_or_gt_of_ne hyz.1 with h2 | h2 <;>
    rcases lt_or_gt_of_ne hxz.1 with h3 | h3
  · exact hmt_tri_sorted h1 h2 hf _ _ _
  · exact absurd (h1.trans h2) (not_lt.2 h3.le)
  · -- x < z < y
    exact tri_swap23 (hmt_tri_sorted h3 h2 (face_perm hf (by tauto)) hxz hyz.symm hxy)
  · -- z < x < y
    exact tri_swap23 (tri_swap12
      (hmt_tri_sorted h3 h1 (face_perm hf (by tauto)) hxz.symm hxy hyz.symm))
  · -- y < x < z
    exact tri_swap12 (hmt_tri_sorted h1 h3 (face_perm hf (by tauto)) hxy.symm hxz hyz)
  · -- y < z < x
    exact tri_swap12 (tri_swap23
      (hmt_tri_sorted h2 h3 (face_perm hf (by tauto)) hyz hxz.symm hxy.symm))
  · exact absurd (h2.trans h1) (not_lt.2 h3.le)
  · -- z < y < x
    exact tri_swap23 (tri_swap12 (tri_swap23
      (hmt_tri_sorted h2 h1 (face_perm hf (by tauto)) hyz.symm hxy.symm hxz.symm)))

/-! #### Disk edges -/

lemma P_rv_bpt (σ : K.F) (k : ℕ) : P w₀ (K.rv σ k) (K.bpt σ k) (isEdge_rv_bpt σ k) := by
  have hb : K.bpt σ (k % K.nr σ) = K.bpt σ k := bpt_congr σ (Nat.mod_mod k _)
  refine P_transport (hab := ?_) _ rfl hb ?_
  · rw [hb]; exact isEdge_rv_bpt σ k
  obtain ⟨e, he⟩ := hh_eq_hE (K.bpt σ (k % K.nr σ)) (K.key_fst_bpt_le σ _)
  refine ⟨eqToHom (congrArg (vtx K)
    (show rV (K.rv σ k) = rV (K.bpt σ (k % K.nr σ)) from e.symm)), hmt_of_eq ?_⟩
  rw [he, (sG K).Fm_eqToHom (show rV (K.rv σ k) = rV (K.bpt σ (k % K.nr σ)) from e.symm)]
  exact (Category.assoc _ _ _).symm

lemma P_bpt_succ (σ : K.F) (hw : (K.walk σ).length ≠ 0) (k : ℕ) (h : IsEdge (K.bpt σ k)
    (K.bpt σ (k + 1))) : P w₀ (K.bpt σ k) (K.bpt σ (k + 1)) h := by
  obtain ⟨e, he⟩ := K.isSeg_bpt σ (by simpa using hw) k
  exact P_of_edgeGen h he subset_rfl

lemma P_rv_bpt_succ (σ : K.F) (k : ℕ) (h : IsEdge (K.rv σ k) (K.bpt σ (k + 1))) :
    P w₀ (K.rv σ k) (K.bpt σ (k + 1)) h := by
  by_cases hw : (K.walk σ).length = 0
  · exact P_transport h rfl (by rw [bpt_of_nil σ hw, bpt_of_nil σ hw]) (P_rv_bpt σ k)
  · exact P_tri (P_rv_bpt σ k) (P_bpt_succ σ hw k (isEdge_of_isSeg
      (K.isSeg_bpt σ (by simpa using hw) k)))
      (hmt_tri (face3 σ hw k) _ _ _)

lemma P_ring (σ : K.F) (k : ℕ) (h : IsEdge (K.rv σ k) (K.rv σ (k + 1))) :
    P w₀ (K.rv σ k) (K.rv σ (k + 1)) h := by
  have hf := face2 σ k
  have h1 : IsEdge (K.rv σ k) (K.bpt σ (k + 1)) :=
    isEdge_of_sub hf (pair_sub_ac _ _ _) (rv_ne_bpt σ _ _)
  exact P_tri (P_rv_bpt_succ σ k h1) (P_symm (P_rv_bpt σ (k + 1)))
    (hmt_tri (face_perm hf (by tauto)) _ _ _)

lemma P_ctr (σ : K.F) : ∀ (k : ℕ) (h : IsEdge (TV.ctr σ : K.TV) (K.rv σ k)),
    P w₀ (TV.ctr σ) (K.rv σ k) h
  | 0, h => ⟨𝟙 _, hmt_of_eq ((Category.comp_id _).symm.trans
      (congrArg (fun m => hh (TV.ctr σ) ≫ m) ((sG K).Fm_id (rV (TV.ctr σ))).symm))⟩
  | k + 1, h => by
    have hf := face1 σ k
    exact P_tri (P_ctr σ k (isEdge_ctr_rv σ k))
      (P_ring σ k (isEdge_of_sub hf (pair_sub_bc _ _ _) (rv_ne_succ σ k)))
      (hmt_tri hf _ _ _)

/-- **Every edge of `triComb K` is a commuting square modulo triangles.** -/
theorem P_all {a b : K.TV} (hab : IsEdge a b) : P w₀ a b hab := by
  obtain ⟨-, t, ht, hs⟩ := hab.2
  rcases ht with ⟨w, rfl⟩ | ⟨e, he⟩ | ⟨σ, k, -, hk⟩
  · have ha := hs (Finset.mem_insert_self a {b})
    have hb := hs (Finset.mem_insert_of_mem (Finset.mem_singleton_self b))
    rw [Finset.mem_singleton] at ha hb
    exact absurd (ha.trans hb.symm) hab.1
  · exact P_of_edgeGen hab he hs
  · have hring : ∀ h, P w₀ (K.rv σ k) (K.rv σ (k + 1)) h := P_ring σ k
    have hc : ∀ j h, P w₀ (TV.ctr σ) (K.rv σ j) h := P_ctr σ
    unfold CombComplex.diskGen at hk
    split_ifs at hk with hw <;>
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
    · rcases hk with rfl | rfl
      · exact P_triple hab hs (hc k) hring (hc (k + 1))
      · refine P_triple hab hs hring (fun h => ?_) (fun h => ?_)
        · exact P_transport h rfl (bpt_of_nil σ hw _) (P_rv_bpt σ (k + 1))
        · exact P_transport h rfl (bpt_of_nil σ hw _) (P_rv_bpt σ k)
    · rcases hk with rfl | rfl | rfl
      · exact P_triple hab hs (hc k) hring (hc (k + 1))
      · exact P_triple hab hs hring (fun _ => P_rv_bpt σ (k + 1))
          (P_rv_bpt_succ σ k)
      · exact P_triple hab hs (fun _ => P_rv_bpt σ k) (P_bpt_succ σ hw k)
          (P_rv_bpt_succ σ k)

end P

/-- **Every morphism of `triComb K` is a commuting square modulo triangles.** -/
theorem square_all (w₀ : K.TV) : ∀ {a b : K.TV} (m : vtx (triComb K) a ⟶ vtx (triComb K) b),
    ∃ μ : vtx K (rV a) ⟶ vtx K (rV b),
      Hmt (triComb K) w₀ (m ≫ hh b) (hh a ≫ (sG K).Fm μ) := by
  intro a b m
  induction m using Quiver.FreeGroupoid.induction_on with
  | nil x =>
    exact ⟨𝟙 _, hmt_of_eq (by rw [(sG K).Fm_id, Category.id_comp, Category.comp_id])⟩
  | pos p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    obtain ⟨μ₁, h₁⟩ := ih
    have he : IsEdge e.1.1 e.1.2 := ⟨ne_of_lt e.2.1, e.2.2⟩
    obtain ⟨μ₂, h₂⟩ := P_all (w₀ := w₀) he
    exact ⟨μ₁ ≫ μ₂, hmt_congr (hmt_square_comp h₁ h₂)
      (by rw [seg_of_lt he e.2.1]; rfl) rfl⟩
  | neg p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    obtain ⟨μ₁, h₁⟩ := ih
    have he : IsEdge e.1.1 e.1.2 := ⟨ne_of_lt e.2.1, e.2.2⟩
    obtain ⟨μ₂, h₂⟩ := P_symm (P_all (w₀ := w₀) he)
    exact ⟨μ₁ ≫ μ₂, hmt_congr (hmt_square_comp h₁ h₂)
      (by rw [seg_symm he, seg_of_lt he e.2.1]; rfl) rfl⟩

/-! ### The subdivided boundary of a 2-cell dies (collar and cone triangles) -/

section Disk

variable {w₀ : K.TV} (σ : K.F)

lemma isEdge_ring (k : ℕ) : IsEdge (K.rv σ k) (K.rv σ (k + 1)) :=
  isEdge_of_sub (face1 σ k) (pair_sub_bc _ _ _) (rv_ne_succ σ k)

/-- The ring path `r_0 → r_m`. -/
def pathR : (m : ℕ) → (vtx (triComb K) (K.rv σ 0) ⟶ vtx (triComb K) (K.rv σ m))
  | 0 => 𝟙 _
  | m + 1 => pathR m ≫ seg (isEdge_ring σ m)

lemma hmt_pathR : ∀ m, Hmt (triComb K) w₀ (pathR σ m)
    (seg (isEdge_ctr_rv σ 0).symm ≫ seg (isEdge_ctr_rv σ m))
  | 0 => hmt_of_eq (seg_symm_comp_seg _).symm
  | m + 1 => by
    refine ((hmt_pathR m).comp_right (seg (isEdge_ring σ m))).trans ?_
    exact hmt_congr ((hmt_tri (face1 σ m) (isEdge_ctr_rv σ m) (isEdge_ring σ m)
      (isEdge_ctr_rv σ (m + 1))).comp_left (seg (isEdge_ctr_rv σ 0).symm))
      (Category.assoc _ _ _).symm rfl

lemma walk_ne_nil {σ : K.F} (hw : (K.walk σ).length ≠ 0) : K.walk σ ≠ [] :=
  fun h => hw (by rw [h]; rfl)

lemma isEdge_bnd (hw : (K.walk σ).length ≠ 0) (k : ℕ) : IsEdge (K.bpt σ k) (K.bpt σ (k + 1)) :=
  isEdge_of_isSeg (K.isSeg_bpt σ (walk_ne_nil hw) k)

/-- The boundary path `b_0 → b_m`. -/
def pathB (hw : (K.walk σ).length ≠ 0) :
    (m : ℕ) → (vtx (triComb K) (K.bpt σ 0) ⟶ vtx (triComb K) (K.bpt σ m))
  | 0 => 𝟙 _
  | m + 1 => pathB hw m ≫ seg (isEdge_bnd σ hw m)

lemma hmt_pathB (hw : (K.walk σ).length ≠ 0) : ∀ m, Hmt (triComb K) w₀ (pathB σ hw m)
    (seg (isEdge_rv_bpt σ 0).symm ≫ pathR σ m ≫ seg (isEdge_rv_bpt σ m))
  | 0 => hmt_of_eq (by
      show 𝟙 _ = seg (isEdge_rv_bpt σ 0).symm ≫ 𝟙 _ ≫ seg (isEdge_rv_bpt σ 0)
      rw [Category.id_comp, seg_symm_comp_seg])
  | m + 1 => by
    have hrb : IsEdge (K.rv σ m) (K.bpt σ (m + 1)) :=
      isEdge_of_sub (face2 σ m) (pair_sub_ac _ _ _) (rv_ne_bpt σ _ _)
    have t3 := hmt_tri (w₀ := w₀) (face3 σ hw m) (isEdge_rv_bpt σ m) (isEdge_bnd σ hw m) hrb
    have t2 := hmt_tri (w₀ := w₀) (face2 σ m) (isEdge_ring σ m) (isEdge_rv_bpt σ (m + 1)) hrb
    refine ((hmt_pathB hw m).comp_right (seg (isEdge_bnd σ hw m))).trans ?_
    refine hmt_congr ((t3.trans t2.symm).comp_left
      (seg (isEdge_rv_bpt σ 0).symm ≫ pathR σ m)) ?_ ?_
    · simp only [Category.assoc]
    · show _ = seg (isEdge_rv_bpt σ 0).symm ≫ (pathR σ m ≫ seg (isEdge_ring σ m)) ≫ _
      simp only [Category.assoc]

lemma nr_eq (hw : (K.walk σ).length ≠ 0) : K.nr σ = 3 * (K.walk σ).length := by
  unfold CombComplex.nr; rw [if_neg hw]

lemma close_aux {x y : K.TV} (hx : x = K.rv σ 0) (hy : y = K.bpt σ 0)
    (h₁ : IsEdge (TV.ctr σ) x) (h₂ : IsEdge x y) :
    seg h₁ ≫ seg h₂ ≫ eqToHom (congrArg (vtx (triComb K)) hy) =
      seg (isEdge_ctr_rv σ 0) ≫ seg (isEdge_rv_bpt σ 0) := by
  subst hx hy; simp

/-- **The boundary loop of the disk of `σ` dies.** -/
lemma killed_pathB (hw : (K.walk σ).length ≠ 0) (hb : K.bpt σ (3 * (K.walk σ).length) =
    K.bpt σ 0) :
    Killed (triComb K) w₀ (pathB σ hw (3 * (K.walk σ).length) ≫
      eqToHom (congrArg (vtx (triComb K)) hb)) := by
  set n := 3 * (K.walk σ).length
  have hr : K.rv σ n = K.rv σ 0 := rv_congr σ (by rw [nr_eq σ hw, Nat.mod_self, Nat.zero_mod])
  have H := (hmt_pathB (w₀ := w₀) σ hw n).trans
    ((((hmt_pathR (w₀ := w₀) σ n).comp_right (seg (isEdge_rv_bpt σ n))).comp_left
      (seg (isEdge_rv_bpt σ 0).symm)))
  refine killed_of_hmt (hmt_congr (H.comp_right (eqToHom (congrArg (vtx (triComb K)) hb)))
    rfl ?_)
  have hc := close_aux σ hr hb (isEdge_ctr_rv σ n) (isEdge_rv_bpt σ n)
  simp only [Category.assoc]
  rw [hc, ← Category.assoc (seg (isEdge_ctr_rv σ 0).symm), seg_symm_comp_seg, Category.id_comp,
    seg_symm_comp_seg]

end Disk

/-! ### The subdivision map respects the relations -/

section Walk

/-- The second boundary point of a signed edge. -/
def q1 (p : K.E × Bool) : K.TV := if p.2 then TV.ep p.1 0 else TV.ep p.1 1

/-- The third boundary point of a signed edge. -/
def q2 (p : K.E × Bool) : K.TV := if p.2 then TV.ep p.1 1 else TV.ep p.1 0

lemma stepPts_eq (p : K.E × Bool) :
    K.stepPts p = [TV.v (stStart K.src K.tgt p), q1 p, q2 p] := by
  rcases p with ⟨e, _ | _⟩ <;> rfl

lemma isEdge_q0 (p : K.E × Bool) : IsEdge (TV.v (stStart K.src K.tgt p)) (q1 p) := by
  rcases p with ⟨e, _ | _⟩
  · exact (isEdge_ep_tgt e).symm
  · exact isEdge_src_ep e

lemma isEdge_q1 (p : K.E × Bool) : IsEdge (q1 p) (q2 p) := by
  rcases p with ⟨e, _ | _⟩
  · exact (isEdge_ep e).symm
  · exact isEdge_ep e

lemma isEdge_q2 (p : K.E × Bool) : IsEdge (q2 p) (TV.v (stEnd K.src K.tgt p)) := by
  rcases p with ⟨e, _ | _⟩
  · exact (isEdge_src_ep e).symm
  · exact isEdge_ep_tgt e

lemma sG_step (p : K.E × Bool) :
    (sG K).Fm (stepHom K p) = seg (isEdge_q0 p) ≫ seg (isEdge_q1 p) ≫ seg (isEdge_q2 p) := by
  rcases p with ⟨e, _ | _⟩
  · rw [GMap.Fm_step_false]
    show Groupoid.inv (seg (isEdge_src_ep e) ≫ seg (isEdge_ep e) ≫ seg (isEdge_ep_tgt e)) =
      seg (isEdge_ep_tgt e).symm ≫ seg (isEdge_ep e).symm ≫ seg (isEdge_src_ep e).symm
    rw [seg_symm (isEdge_ep_tgt e), seg_symm (isEdge_ep e), seg_symm (isEdge_src_ep e)]
    simp [Groupoid.inv_eq_inv]
  · rw [GMap.Fm_step_true]; rfl

lemma length_stepPts (p : K.E × Bool) : (K.stepPts p).length = 3 := by
  rw [stepPts_eq]; rfl

lemma flatMap_getElem? : ∀ (l : List (K.E × Bool)) (j i : ℕ) (hj : j < l.length) (hi : i < 3),
    (l.flatMap K.stepPts)[3 * j + i]? = (K.stepPts l[j])[i]?
  | [], j, _, hj, _ => absurd hj (by simp)
  | p :: l, 0, i, _, hi => by
    rw [List.flatMap_cons, List.getElem?_append_left (by rw [length_stepPts]; omega)]
    simp
  | p :: l, j + 1, i, hj, hi => by
    rw [List.flatMap_cons, List.getElem?_append_right (by rw [length_stepPts]; omega),
      length_stepPts, show 3 * (j + 1) + i - 3 = 3 * j + i by omega]
    exact flatMap_getElem? l j i (by simpa using hj) hi

lemma bpt_eq_some (σ : K.F) {j i : ℕ} (hj : j < (K.walk σ).length) (hi : i < 3) :
    some (K.bpt σ (3 * j + i)) = (K.stepPts (K.walk σ)[j])[i]? := by
  have hlt : 3 * j + i < (K.bnd σ).length := by rw [K.length_bnd]; omega
  unfold CombComplex.bpt
  rw [Nat.mod_eq_of_lt hlt, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt,
    Option.getD_some, ← List.getElem?_eq_getElem hlt]
  exact flatMap_getElem? _ j i hj hi

lemma bpt_pos0 (σ : K.F) {j : ℕ} (hj : j < (K.walk σ).length) :
    K.bpt σ (3 * j) = TV.v (stStart K.src K.tgt (K.walk σ)[j]) :=
  Option.some.inj ((bpt_eq_some σ hj (i := 0) (by norm_num)).trans (by rw [stepPts_eq]; rfl))

lemma bpt_pos1 (σ : K.F) {j : ℕ} (hj : j < (K.walk σ).length) :
    K.bpt σ (3 * j + 1) = q1 (K.walk σ)[j] :=
  Option.some.inj ((bpt_eq_some σ hj (i := 1) (by norm_num)).trans (by rw [stepPts_eq]; rfl))

lemma bpt_pos2 (σ : K.F) {j : ℕ} (hj : j < (K.walk σ).length) :
    K.bpt σ (3 * j + 2) = q2 (K.walk σ)[j] :=
  Option.some.inj ((bpt_eq_some σ hj (i := 2) (by norm_num)).trans (by rw [stepPts_eq]; rfl))

lemma bpt_zero (σ : K.F) : K.bpt σ 0 = TV.v (K.base σ) := by
  by_cases hw : (K.walk σ).length = 0
  · exact bpt_of_nil σ hw 0
  · have := bpt_pos0 σ (j := 0) (by omega)
    rw [this]
    have h := K.isWalk σ
    obtain ⟨p, l, hpl⟩ := List.exists_cons_of_ne_nil (walk_ne_nil hw)
    simp only [hpl] at h ⊢
    exact congrArg TV.v h.1

lemma bpt_take (σ : K.F) {j : ℕ} (hj : j ≤ (K.walk σ).length) :
    K.bpt σ (3 * j) = TV.v (walkEnd K.src K.tgt (K.base σ) ((K.walk σ).take j)) := by
  rcases Nat.lt_or_ge j (K.walk σ).length with hlt | hge
  · rw [bpt_pos0 σ hlt, (stStart_getElem _ _ (K.isWalk σ) j hlt).1]
  · have hjl : j = (K.walk σ).length := le_antisymm hj hge
    subst hjl
    by_cases hw : (K.walk σ).length = 0
    · rw [bpt_of_nil σ hw, List.take_length, K.closed σ]
    · rw [bpt_congr σ (b := 0) (by rw [nr_eq σ hw, Nat.mod_self, Nat.zero_mod]), bpt_zero,
        List.take_length, K.closed σ]

lemma wh_single_eq (p : K.E × Bool) {y : K.V} (hy : stStart K.src K.tgt p = y)
    (h : IsWalk K.src K.tgt y [p]) (z : K.V) (hz : walkEnd K.src K.tgt y [p] = z) :
    K.wh y [p] h z hz = eqToHom (congrArg (vtx K) hy.symm) ≫ stepHom K p ≫
      eqToHom (congrArg (vtx K) (show stEnd K.src K.tgt p = z by subst hy; exact hz)) := by
  subst hy
  rw [wh_cons]
  show stepHom K p ≫ (𝟙 _ ≫ eqToHom _) = _
  simp

lemma segs3_congr {a0 a1 a2 a3 b0 b1 b2 b3 : K.TV} (e0 : a0 = b0) (e1 : a1 = b1)
    (e2 : a2 = b2) (e3 : a3 = b3) (h0 : IsEdge a0 a1) (h1 : IsEdge a1 a2) (h2 : IsEdge a2 a3)
    (g0 : IsEdge b0 b1) (g1 : IsEdge b1 b2) (g2 : IsEdge b2 b3) :
    seg h0 ≫ seg h1 ≫ seg h2 = eqToHom (congrArg (vtx (triComb K)) e0) ≫ seg g0 ≫ seg g1 ≫
      seg g2 ≫ eqToHom (congrArg (vtx (triComb K)) e3.symm) := by
  subst e0 e1 e2 e3; simp

/-- **The image of a prefix of the attaching walk is a prefix of the boundary path.** -/
lemma sG_wh_take (σ : K.F) (hw : (K.walk σ).length ≠ 0) : ∀ j (hj : j ≤ (K.walk σ).length)
    (h : IsWalk K.src K.tgt (K.base σ) ((K.walk σ).take j)) (z : K.V)
    (hz : walkEnd K.src K.tgt (K.base σ) ((K.walk σ).take j) = z),
    (sG K).Fm (K.wh _ _ h z hz) = eqToHom (congrArg (vtx (triComb K)) (bpt_zero σ).symm) ≫
      pathB σ hw (3 * j) ≫
        eqToHom (congrArg (vtx (triComb K)) ((bpt_take σ hj).trans (congrArg TV.v hz)))
  | 0, _, h, z, hz => by
    show (sG K).Fm (𝟙 _ ≫ eqToHom (congrArg (vtx K) hz)) = _ ≫ 𝟙 _ ≫ _
    rw [Category.id_comp, (sG K).Fm_eqToHom hz, Category.id_comp]
    exact (eqToHom_trans _ _).symm
  | j + 1, hj, h, z, hz => by
    have hjl : j < (K.walk σ).length := by omega
    have e : (K.walk σ).take (j + 1) = (K.walk σ).take j ++ [(K.walk σ)[j]] := by
      rw [List.take_add_one, List.getElem?_eq_getElem hjl, Option.toList_some]
    have h' : IsWalk K.src K.tgt (K.base σ) ((K.walk σ).take j ++ [(K.walk σ)[j]]) := e ▸ h
    have hz' : walkEnd K.src K.tgt (K.base σ) ((K.walk σ).take j ++ [(K.walk σ)[j]]) = z := e ▸ hz
    have hA := ((isWalk_append _ _ _).mp h').1
    have hst := stStart_getElem _ _ (K.isWalk σ) j hjl
    rw [wh_congr e h h' z hz hz', wh_append _ _ _ h' _ rfl z hz', GMap.Fm_comp,
      sG_wh_take σ hw j hjl.le hA _ rfl, wh_single_eq (K.walk σ)[j] hst.1, GMap.Fm_comp, GMap.Fm_comp,
      (sG K).Fm_eqToHom, (sG K).Fm_eqToHom, sG_step,
      segs3_congr (bpt_pos0 σ hjl).symm (bpt_pos1 σ hjl).symm (bpt_pos2 σ hjl).symm
        (show TV.v (stEnd K.src K.tgt (K.walk σ)[j]) = K.bpt σ (3 * j + 2 + 1) from
          (congrArg TV.v hst.2).trans (bpt_take σ hj).symm)
        _ _ _ (isEdge_bnd σ hw _) (isEdge_bnd σ hw _) (isEdge_bnd σ hw _)]
    show _ = _ ≫ (((pathB σ hw (3 * j) ≫ seg _) ≫ seg _) ≫ seg _) ≫ _
    simp only [Category.assoc, eqToHom_trans, eqToHom_trans_assoc, eqToHom_refl,
      Category.id_comp]
    all_goals first | exact hst.2.trans hz | exact hst.1.symm

/-- **The subdivided attaching loop of every 2-cell dies in `triComb K`.** -/
theorem sG_killed_loop (w₀ : K.TV) (σ : K.F) :
    Killed (triComb K) w₀ ((sG K).Fm (loop K σ)) := by
  have e1 : loop K σ = K.wh _ _ (K.isWalk σ) _ (K.closed σ) := rfl
  by_cases hw : (K.walk σ).length = 0
  · have hnil : K.walk σ = [] := List.length_eq_zero_iff.mp hw
    have h' : IsWalk K.src K.tgt (K.base σ) [] := trivial
    have hz' : walkEnd K.src K.tgt (K.base σ) [] = K.base σ := rfl
    rw [e1, wh_congr hnil _ h' _ _ hz', wh_nil']
    exact killed_of_eq (killed_id _) (((sG K).Fm_eqToHom hz').trans (eqToHom_refl _ _)).symm
  · have ht := (List.take_length (l := K.walk σ)).symm
    have h' : IsWalk K.src K.tgt (K.base σ) ((K.walk σ).take (K.walk σ).length) :=
      ht ▸ K.isWalk σ
    have hz' : walkEnd K.src K.tgt (K.base σ) ((K.walk σ).take (K.walk σ).length) =
        K.base σ := ht ▸ K.closed σ
    have hb : K.bpt σ (3 * (K.walk σ).length) = K.bpt σ 0 :=
      bpt_congr σ (by rw [nr_eq σ hw, Nat.mod_self, Nat.zero_mod])
    rw [e1, wh_congr ht _ h' _ _ hz', sG_wh_take σ hw _ le_rfl h' _ hz']
    refine killed_of_eq (killed_conj (eqToHom (congrArg (vtx (triComb K)) (bpt_zero σ).symm))
      (killed_pathB σ hw hb)) ?_
    rw [ginv_eqToHom]
    simp only [Category.assoc, eqToHom_trans]

lemma sG_respectsRels (v₀ : K.V) : (sG K).RespectsRels v₀ := fun σ => sG_killed_loop _ σ

end Walk

/-! ### The triangulation is simply connected -/

/-- The triangulation of a simply connected combinatorial 2-complex is simply
connected. -/
theorem simplyConnected_triComb (hK : SimplyConnected K) : SimplyConnected (triComb K) := by
  obtain ⟨⟨⟨x⟩, hc⟩, hpi⟩ := hK
  refine ⟨⟨⟨TV.v x⟩, fun a b => ?_⟩, fun w₀ => ?_⟩
  · obtain ⟨q⟩ := hc (rV a) (rV b)
    exact ⟨hh a ≫ (sG K).Fm q ≫ Groupoid.inv (hh b)⟩
  · refine subsingleton_of_forall_eq 1 fun g => ?_
    obtain ⟨ℓ, rfl⟩ := QuotientGroup.mk_surjective g
    refine (QuotientGroup.eq_one_iff ℓ).mpr ?_
    obtain ⟨μ, hμ⟩ := square_all w₀ (ℓ : vtx (triComb K) w₀ ⟶ vtx (triComb K) w₀)
    have h1 : toGraphPi1 K (rV w₀) μ ∈ rels K (rV w₀) := by
      have h0 := @Subsingleton.elim _ (hpi (rV w₀))
        (QuotientGroup.mk (s := rels K (rV w₀)) (toGraphPi1 K (rV w₀) μ)) 1
      exact (QuotientGroup.eq_one_iff _).mp h0
    have h2 : toGraphPi1 (triComb K) (TV.v (rV w₀)) ((sG K).Fm μ) ∈
        rels (triComb K) (TV.v (rV w₀)) :=
      (sG K).map_rels_le (sG_respectsRels (rV w₀)) h1
    have h3 : Killed (triComb K) w₀ ((sG K).Fm μ) := killed_of_mem_rels h2
    have h4 : Hmt (triComb K) w₀ (ℓ : vtx (triComb K) w₀ ⟶ vtx (triComb K) w₀) (𝟙 _) :=
      hmt_congr ((hμ.trans ((hmt_of_killed h3).comp_left (hh w₀))).comp_right
        (Groupoid.inv (hh w₀))) (comp_ginv_cancel _ _) (by simp [Groupoid.inv_eq_inv])
    exact mem_rels_of_killed (killed_of_hmt h4)
end TriComb

end CDCompact.Comb
