/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Subdivision.Basic
import CDCompact.Shared.AlgebraicTopology.FundamentalGroupoid.Conj
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Classify

/-!
# The converse of `simplyConnected_triComb`: `triComb K` simply connected ⇒ `K` simply connected

`Subdivision/Basic.lean` gives the subdivision map `sG : K → triComb K` (an edge goes to its three
segments) and proves that it is onto on `π₁`. Here we build a graph map back,
`ret : GMap (triComb K) K`, with
* vertices `rV` (`ret (v x) = x`);
* the edge `a — b` of the subdivided edge `e` goes to `e` (middle segment) or to an identity
  (outer segments);
* fix a 2-cell `σ`, and let `D_k` be the image in `K` of the boundary path `b_0 → b_k` of the disk
  of `σ`. The ring vertex `r_k` sits over `b_k`; the spoke `c — r_k` goes to `D_k`, the ring
  edge `r_j — r_k` to `D_j⁻¹ D_k`, and the collar edges `r_k — b_k`, `r_k — b_{k+1}` to an
  identity and to the image of the boundary segment `b_k — b_{k+1}`.

Every triangle of `triComb K` goes to an identity of the free groupoid, except the collar
triangle `{r_{n-1}, r_0, b_n}` closing the disk, which goes to a conjugate of the attaching loop of
`σ`. So `ret` respects the relations (`ret_respectsRels`), and `ret ∘ sG = id` on the free
groupoid (`ret_sG_edge`). Hence:

* **`simplyConnected_of_triComb`**: `SimplyConnected (triComb K) → SimplyConnected K`;
* `simplyConnected_triComb_iff`;
* **`pi1EquivTri`**: `pi1 K v ≃* pi1 (triComb K) (v v)` (induced by `sG`).

No finiteness assumptions.

The values of `ret` are first defined as partial functions (`Option`), and all computations are
made up to `eqToHom`s at the ends (`CDCompact.Bridge.Conj`), through the predicate `Ap o c`:
`o = some m` with `m` equal to `c` up to `eqToHom`s.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex
open CDCompact.Bridge (Conj)

noncomputable section

namespace CDCompact.Comb

namespace TriRet

/-! ### Groupoid algebra up to `eqToHom` -/

section ConjAlg

variable {D : Type*} [Groupoid D]

lemma conj_of_eq {a b : D} {m m' : a ⟶ b} (h : m = m') : Conj m m' := ⟨rfl, rfl, by simp [h]⟩

lemma conj_eqToHom {a b c : D} (h : a = b) (hc : a = c) : Conj (eqToHom h) (𝟙 c) :=
  ⟨hc, by rw [← h, hc], by subst h hc; simp⟩

lemma conj_eqToHom_left {a a' b : D} (h : a = a') (m : a' ⟶ b) : Conj (eqToHom h ≫ m) m :=
  ⟨h, rfl, by simp⟩

lemma conj_eqToHom_right {a b b' : D} (m : a ⟶ b) (h : b = b') : Conj (m ≫ eqToHom h) m :=
  ⟨rfl, h, by simp⟩

lemma conj_ginv {a b a' b' : D} {m : a ⟶ b} {m' : a' ⟶ b'} (h : Conj m m') :
    Conj (Groupoid.inv m) (Groupoid.inv m') := by
  obtain ⟨h₁, h₂, rfl⟩ := h
  subst h₁ h₂
  exact ⟨rfl, rfl, by simp [Groupoid.inv_eq_inv]⟩

/-- Composition, with an `eqToHom` in the middle of the right-hand side. -/
lemma conj_comp' {a b c a' b' b'' c' : D} {m₁ : a ⟶ b} {m₂ : b ⟶ c} {m₁' : a' ⟶ b'}
    {m₂' : b'' ⟶ c'} (h₁ : Conj m₁ m₁') (h₂ : Conj m₂ m₂') (hb : b' = b'') :
    Conj (m₁ ≫ m₂) (m₁' ≫ eqToHom hb ≫ m₂') := by
  obtain ⟨e₁, e₂, rfl⟩ := h₁
  obtain ⟨e₃, e₄, rfl⟩ := h₂
  subst e₁ e₂ e₄ hb
  exact ⟨rfl, rfl, by simp⟩

lemma conj_comp {a b c a' b' c' : D} {m₁ : a ⟶ b} {m₂ : b ⟶ c} {m₁' : a' ⟶ b'}
    {m₂' : b' ⟶ c'} (h₁ : Conj m₁ m₁') (h₂ : Conj m₂ m₂') : Conj (m₁ ≫ m₂) (m₁' ≫ m₂') :=
  (conj_comp' h₁ h₂ rfl).trans (conj_of_eq (by simp))

/-- A loop equal to an identity up to `eqToHom`s is an identity. -/
lemma eq_id_of_conj {a a' : D} {m : a ⟶ a} (h : Conj m (𝟙 a')) : m = 𝟙 a := by
  obtain ⟨h₁, h₂, h⟩ := h
  subst h₁
  simpa using h

end ConjAlg

variable {G : Type} [Group G] {K : CombComplex G}

/-! ### Killed loops up to `eqToHom` -/

section Killed

variable {Γ : Type} [Group Γ] {L : CombComplex Γ} {v₀ : L.V}

lemma killed_of_conj {x y : Quiver.FreeGroupoid L.V} {m : x ⟶ x} {c : y ⟶ y} (h : Conj m c)
    (hc : Killed L v₀ c) : Killed L v₀ m := by
  obtain ⟨h₁, h₂, rfl⟩ := h
  subst h₁
  simpa using hc

lemma killed_of_conj_id {x y : Quiver.FreeGroupoid L.V} {m : x ⟶ x} (h : Conj m (𝟙 y)) :
    Killed L v₀ m := by
  rw [eq_id_of_conj h]; exact killed_id _

end Killed

/-! ### `Ap`: a partial morphism, up to `eqToHom`s -/

/-- `o` is defined and equal to `c` up to `eqToHom`s at the ends. -/
def Ap {x y : K.V} (o : Option (vtx K x ⟶ vtx K y)) {X Y : Quiver.FreeGroupoid K.V}
    (c : X ⟶ Y) : Prop :=
  ∃ m, o = some m ∧ Conj m c

lemma Ap.ofConj {x y : K.V} {m : vtx K x ⟶ vtx K y} {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Conj m c) : Ap (some m) c := ⟨m, rfl, h⟩

lemma Ap.selfM {x y : K.V} (m : vtx K x ⟶ vtx K y) : Ap (some m) m := Ap.ofConj (Conj.refl m)

lemma Ap.conj {x y : K.V} {o : Option (vtx K x ⟶ vtx K y)} {X Y X' Y' : Quiver.FreeGroupoid K.V}
    {c : X ⟶ Y} {c' : X' ⟶ Y'} (h : Ap o c) (hc : Conj c c') : Ap o c' := by
  obtain ⟨m, hm, h⟩ := h; exact ⟨m, hm, h.trans hc⟩

lemma Ap.unique {x y : K.V} {o : Option (vtx K x ⟶ vtx K y)} {X Y X' Y' : Quiver.FreeGroupoid K.V}
    {c : X ⟶ Y} {c' : X' ⟶ Y'} (h : Ap o c) (h' : Ap o c') : Conj c c' := by
  obtain ⟨m, hm, h⟩ := h
  obtain ⟨m', hm', h'⟩ := h'
  rw [hm] at hm'
  cases hm'
  exact h.symm.trans h'

lemma Ap.map {x y x' y' : K.V} {o : Option (vtx K x ⟶ vtx K y)}
    {f : (vtx K x ⟶ vtx K y) → (vtx K x' ⟶ vtx K y')} {X Y X' Y' : Quiver.FreeGroupoid K.V}
    {c : X ⟶ Y} {c' : X' ⟶ Y'} (h : Ap o c) (hf : ∀ m, Conj m c → Conj (f m) c') :
    Ap (o.map f) c' := by
  obtain ⟨m, rfl, h⟩ := h
  exact ⟨f m, rfl, hf m h⟩

lemma Ap.of_map {x y x' y' : K.V} {o : Option (vtx K x ⟶ vtx K y)}
    {f : (vtx K x ⟶ vtx K y) → (vtx K x' ⟶ vtx K y')} {X Y : Quiver.FreeGroupoid K.V}
    {c : X ⟶ Y} (h : Ap (o.map f) c) : ∃ m, o = some m ∧ Conj (f m) c := by
  obtain ⟨m', hm', h⟩ := h
  cases ho : o with
  | none => rw [ho] at hm'; cases hm'
  | some m => rw [ho] at hm'; cases hm'; exact ⟨m, rfl, h⟩

/-- Transport along an equality of vertices. -/
abbrev tv {x y : K.V} (h : x = y) : vtx K x ⟶ vtx K y := eqToHom (congrArg (vtx K) h)

lemma conj_tv {x y : K.V} (h : x = y) : Conj (tv h) (𝟙 (vtx K x)) :=
  conj_eqToHom _ rfl

lemma conj_tv_comp {x y z : K.V} (h : x = y) (m : vtx K y ⟶ vtx K z) : Conj (tv h ≫ m) m :=
  conj_eqToHom_left _ m

lemma conj_comp_tv {x y z : K.V} (m : vtx K x ⟶ vtx K y) (h : y = z) : Conj (m ≫ tv h) m :=
  conj_eqToHom_right m _

lemma ginv_tv {x y : K.V} (h : x = y) : Groupoid.inv (tv (K := K) h) = tv h.symm := by
  subst h; simp [Groupoid.inv_eq_inv]

/-! ### Vertices of `K` under the vertices of the triangulation -/

lemma rV_low (w : K.TV) (hw : (TV.key w).1 ≤ 1) : rV w = rE w := by
  cases w with
  | v x => rfl
  | ep e i => rfl
  | ring σ j hj => exact absurd hw (by simp [TV.key])
  | ctr σ => exact absurd hw (by simp [TV.key])

lemma rV_ring (σ : K.F) (j : ℕ) (hj : j < K.nr σ) :
    rV (TV.ring σ j hj : K.TV) = rV (K.bpt σ j) :=
  (rV_low _ (K.key_fst_bpt_le σ j)).symm

lemma rV_ctr (σ : K.F) : rV (TV.ctr σ : K.TV) = rV (K.bpt σ 0) := by
  show rE (K.bpt σ (0 % K.nr σ)) = _
  rw [Nat.zero_mod]
  exact (rV_low _ (K.key_fst_bpt_le σ 0)).symm

lemma rV_ep_zero (e : K.E) : rV (TV.ep e 0 : K.TV) = K.src e := rfl

lemma rV_ep_one (e : K.E) : rV (TV.ep e 1 : K.TV) = K.tgt e := rfl

lemma fin2_eq_one {i : Fin 2} (h : i ≠ 0) : i = 1 := by revert i; decide

lemma fin2_ne {i j : Fin 2} (h : i ≠ j) (hi : i = 0) : j = 1 := by
  subst hi; exact fin2_eq_one (Ne.symm h)

lemma fin2_ne' {i j : Fin 2} (h : i ≠ j) (hi : i ≠ 0) : j = 0 := by
  have := fin2_eq_one hi; subst this; revert j; decide

/-! ### The partial edge map on vertices of level `≤ 1` -/

open Classical in
/-- `eqToHom` when the vertices of `K` agree. -/
def eqO (a b : K.TV) : Option (vtx K (rV a) ⟶ vtx K (rV b)) :=
  if h : rV a = rV b then some (tv h) else none

/-- The middle segment of an edge, in either direction. -/
def midH (e e' : K.E) (i j : Fin 2) (h : e = e' ∧ i ≠ j) :
    vtx K (rV (TV.ep e i : K.TV)) ⟶ vtx K (rV (TV.ep e' j : K.TV)) :=
  if hi : i = 0 then
    tv (show rV (TV.ep e i : K.TV) = K.src e by subst hi; rfl) ≫ edgeHom K e ≫
      tv (show K.tgt e = rV (TV.ep e' j : K.TV) by
        obtain ⟨rfl, h2⟩ := h; rw [fin2_ne h2 hi] <;> rfl)
  else
    tv (show rV (TV.ep e i : K.TV) = K.tgt e by rw [fin2_eq_one hi] <;> rfl) ≫
      Groupoid.inv (edgeHom K e) ≫
      tv (show K.src e = rV (TV.ep e' j : K.TV) by
        obtain ⟨rfl, h2⟩ := h; rw [fin2_ne' h2 hi] <;> rfl)

open Classical in
/-- The edge map on vertices of level `≤ 1`: the middle segment of `e` goes to `e`, every other
pair with the same vertex of `K` to an identity. -/
def rhoL : (a b : K.TV) → Option (vtx K (rV a) ⟶ vtx K (rV b))
  | .ep e i, .ep e' j => if h : e = e' ∧ i ≠ j then some (midH e e' i j h) else eqO _ _
  | a, b => eqO a b

lemma ap_eqO {a b : K.TV} (h : rV a = rV b) : Ap (eqO a b) (𝟙 (vtx K (rV a))) :=
  ⟨tv h, dif_pos h, conj_tv h⟩

lemma rhoL_self (a : K.TV) : Ap (rhoL a a) (𝟙 (vtx K (rV a))) := by
  cases a with
  | ep e i =>
    have : rhoL (TV.ep e i : K.TV) (TV.ep e i) = eqO _ _ := dif_neg (fun h => h.2 rfl)
    rw [this]; exact ap_eqO rfl
  | v x => exact ap_eqO rfl
  | ring σ j hj => exact ap_eqO rfl
  | ctr σ => exact ap_eqO rfl

lemma rhoL_mid0 (e : K.E) : Ap (rhoL (TV.ep e 0 : K.TV) (TV.ep e 1)) (edgeHom K e) := by
  have h : e = e ∧ (0 : Fin 2) ≠ 1 := ⟨rfl, by decide⟩
  refine ⟨midH e e 0 1 h, dif_pos h, ?_⟩
  unfold midH
  rw [dif_pos rfl]
  exact (conj_tv_comp _ _).trans (conj_comp_tv _ _)

lemma rhoL_mid1 (e : K.E) :
    Ap (rhoL (TV.ep e 1 : K.TV) (TV.ep e 0)) (Groupoid.inv (edgeHom K e)) := by
  have h : e = e ∧ (1 : Fin 2) ≠ 0 := ⟨rfl, by decide⟩
  refine ⟨midH e e 1 0 h, dif_pos h, ?_⟩
  unfold midH
  rw [dif_neg (by decide)]
  exact (conj_tv_comp _ _).trans (conj_comp_tv _ _)

/-- `rhoL` is either a middle segment or `eqO` (both ways). -/
lemma rhoL_cases (a b : K.TV) :
    (∃ e, a = TV.ep e 0 ∧ b = TV.ep e 1) ∨ (∃ e, a = TV.ep e 1 ∧ b = TV.ep e 0) ∨
      (rhoL a b = eqO a b ∧ rhoL b a = eqO b a) := by
  cases a <;> cases b <;> try exact Or.inr (Or.inr ⟨rfl, rfl⟩)
  rename_i e i e' j
  by_cases h : e = e' ∧ i ≠ j
  · obtain ⟨rfl, hij⟩ := h
    by_cases hi : i = 0
    · subst hi; rw [fin2_ne hij rfl]; exact Or.inl ⟨e, rfl, rfl⟩
    · rw [fin2_eq_one hi, fin2_ne' hij hi]; exact Or.inr (Or.inl ⟨e, rfl, rfl⟩)
  · have h' : ¬ (e' = e ∧ j ≠ i) := fun h' => h ⟨h'.1.symm, Ne.symm h'.2⟩
    exact Or.inr (Or.inr ⟨dif_neg h, dif_neg h'⟩)

lemma ap_eqO_symm {a b : K.TV} {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap (eqO a b) c) : Ap (eqO b a) (Groupoid.inv c) := by
  obtain ⟨m, hm, hc⟩ := h
  by_cases hab : rV a = rV b
  · unfold eqO at hm
    rw [dif_pos hab] at hm
    cases hm
    refine ⟨tv hab.symm, dif_pos hab.symm, ?_⟩
    rw [← ginv_tv hab]
    exact conj_ginv hc
  · unfold eqO at hm
    rw [dif_neg hab] at hm
    cases hm

lemma rhoL_symm {a b : K.TV} {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap (rhoL a b) c) : Ap (rhoL b a) (Groupoid.inv c) := by
  rcases rhoL_cases a b with ⟨e, rfl, rfl⟩ | ⟨e, rfl, rfl⟩ | ⟨h1, h2⟩
  · have hc := Ap.unique h (rhoL_mid0 e)
    exact (rhoL_mid1 e).conj (conj_ginv hc.symm)
  · have hc := Ap.unique h (rhoL_mid1 e)
    refine (rhoL_mid0 e).conj ?_
    refine (conj_of_eq (ginv_ginv _).symm).trans (conj_ginv hc.symm)
  · rw [h1] at h; rw [h2]; exact ap_eqO_symm h

lemma Ap.not_none {x y : K.V} {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap (none : Option (vtx K x ⟶ vtx K y)) c) : False := by
  obtain ⟨m, hm, -⟩ := h; cases hm

lemma Ap.isSome {x y : K.V} {o : Option (vtx K x ⟶ vtx K y)} {X Y : Quiver.FreeGroupoid K.V}
    {c : X ⟶ Y} (h : Ap o c) : ∃ m, o = some m := by
  obtain ⟨m, hm, -⟩ := h; exact ⟨m, hm⟩

lemma rhoL_congr {a a' b b' : K.TV} (ha : a = a') (hb : b = b') {X Y : Quiver.FreeGroupoid K.V}
    {c : X ⟶ Y} (h : Ap (rhoL a b) c) : Ap (rhoL a' b') c := by
  subst ha hb; exact h

lemma rhoL_eq_ap {a b : K.TV} (h : a = b) : Ap (rhoL a b) (𝟙 (vtx K (rV a))) := by
  subst h; exact rhoL_self a

/-! ### Signed steps -/

lemma rhoL_step0 (p : K.E × Bool) :
    Ap (rhoL (TV.v (stStart K.src K.tgt p)) (q1 p)) (𝟙 (vtx K (stStart K.src K.tgt p))) := by
  rcases p with ⟨e, _ | _⟩
  · exact ap_eqO (K := K) (a := TV.v (K.tgt e)) (b := TV.ep e 1) rfl
  · exact ap_eqO (K := K) (a := TV.v (K.src e)) (b := TV.ep e 0) rfl

lemma rhoL_step1 (p : K.E × Bool) : Ap (rhoL (q1 p) (q2 p)) (stepHom K p) := by
  rcases p with ⟨e, _ | _⟩
  · exact rhoL_mid1 e
  · exact rhoL_mid0 e

lemma rhoL_step2 (p : K.E × Bool) :
    Ap (rhoL (q2 p) (TV.v (stEnd K.src K.tgt p))) (𝟙 (vtx K (stEnd K.src K.tgt p))) := by
  rcases p with ⟨e, _ | _⟩
  · exact ap_eqO (K := K) (a := TV.ep e 0) (b := TV.v (K.src e)) rfl
  · exact ap_eqO (K := K) (a := TV.ep e 1) (b := TV.v (K.tgt e)) rfl

lemma rhoL_isSeg {a b : K.TV} (h : K.IsSeg a b) : ∃ s, rhoL a b = some s := by
  obtain ⟨e, he⟩ := h
  have hab : a ≠ b := ne_of_key (IsSeg.key_ne K ⟨e, he⟩)
  simp only [CombComplex.edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with he | he | he <;>
    (obtain ⟨ha, hb⟩ := mem_pair_cases he.le
     rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
     first
      | exact absurd rfl hab
      | exact Ap.isSome (ap_eqO (K := K) rfl)
      | exact Ap.isSome (rhoL_mid0 e)
      | exact Ap.isSome (rhoL_mid1 e))

/-! ### Boundary paths of the disks -/

section Disk

variable (σ : K.F)

/-- The image in `K` of the boundary path `b_0 → b_k` of the disk of `σ`. -/
def D : (k : ℕ) → Option (vtx K (rV (K.bpt σ 0)) ⟶ vtx K (rV (K.bpt σ k)))
  | 0 => some (𝟙 _)
  | k + 1 => (D k).bind fun d => (rhoL (K.bpt σ k) (K.bpt σ (k + 1))).map fun s => d ≫ s

variable {σ}

lemma D_zero : D σ 0 = some (𝟙 _) := rfl

lemma D_succ {k : ℕ} {d : vtx K (rV (K.bpt σ 0)) ⟶ vtx K (rV (K.bpt σ k))}
    {s : vtx K (rV (K.bpt σ k)) ⟶ vtx K (rV (K.bpt σ (k + 1)))} (hd : D σ k = some d)
    (hs : rhoL (K.bpt σ k) (K.bpt σ (k + 1)) = some s) : D σ (k + 1) = some (d ≫ s) := by
  show (D σ k).bind _ = _
  rw [hd]; simp [hs]

lemma rhoL_bnd (k : ℕ) : ∃ s, rhoL (K.bpt σ k) (K.bpt σ (k + 1)) = some s := by
  by_cases hw : (K.walk σ).length = 0
  · exact Ap.isSome (rhoL_eq_ap (a := K.bpt σ k) (b := K.bpt σ (k + 1))
      (by rw [bpt_of_nil σ hw, bpt_of_nil σ hw]))
  · exact rhoL_isSeg (K.isSeg_bpt σ (walk_ne_nil hw) k)

lemma D_some : ∀ k, ∃ d, D σ k = some d
  | 0 => ⟨_, rfl⟩
  | k + 1 => by
    obtain ⟨d, hd⟩ := D_some k
    obtain ⟨s, hs⟩ := rhoL_bnd (σ := σ) k
    exact ⟨_, D_succ hd hs⟩

lemma D_succ_ap {k : ℕ} {X Y Y' Z : Quiver.FreeGroupoid K.V} {c : X ⟶ Y} {t : Y' ⟶ Z}
    (hc : Ap (D σ k) c) (ht : Ap (rhoL (K.bpt σ k) (K.bpt σ (k + 1))) t) (hY : Y = Y') :
    Ap (D σ (k + 1)) (c ≫ eqToHom hY ≫ t) := by
  obtain ⟨d, hd, h1⟩ := hc
  obtain ⟨s, hs, h2⟩ := ht
  exact ⟨_, D_succ hd hs, conj_comp' h1 h2 hY⟩

/-- For an empty attaching walk all boundary paths are trivial. -/
lemma D_nil (hw : (K.walk σ).length = 0) : ∀ k, Ap (D σ k) (𝟙 (vtx K (rV (K.bpt σ 0))))
  | 0 => Ap.selfM _
  | k + 1 => by
    have h := D_succ_ap (D_nil hw k)
      (rhoL_eq_ap (by rw [bpt_of_nil σ hw, bpt_of_nil σ hw])) (by rw [bpt_of_nil σ hw k,
        bpt_of_nil σ hw 0])
    refine h.conj ?_
    rw [Category.id_comp, Category.comp_id]
    exact conj_eqToHom _ rfl

end Disk

/-! ### Walk morphisms -/

lemma isWalk_take {x : K.V} {l : List (K.E × Bool)} (h : IsWalk K.src K.tgt x l) (j : ℕ) :
    IsWalk K.src K.tgt x (l.take j) :=
  ((isWalk_append x (l.take j) (l.drop j)).mp (by rw [List.take_append_drop]; exact h)).1

lemma walkHom_congr_list {x : K.V} {l l' : List (K.E × Bool)} (e : l = l')
    (h : IsWalk K.src K.tgt x l) (h' : IsWalk K.src K.tgt x l') :
    Conj (walkHom K x l h) (walkHom K x l' h') := by
  subst e; exact Conj.refl _

lemma walkHom_concat (p : K.E × Bool) : ∀ (x : K.V) (l : List (K.E × Bool))
    (h : IsWalk K.src K.tgt x (l ++ [p])),
    Conj (walkHom K x (l ++ [p]) h)
      (walkHom K x l ((isWalk_append x l [p]).mp h).1 ≫
        eqToHom (congrArg (vtx K) ((isWalk_append x l [p]).mp h).2.1.symm) ≫ stepHom K p)
  | x, [], h => by
    refine ⟨rfl, rfl, ?_⟩
    show eqToHom _ ≫ stepHom K p ≫ 𝟙 _ =
      𝟙 _ ≫ (𝟙 _ ≫ eqToHom _ ≫ stepHom K p) ≫ (𝟙 (vtx K (stEnd K.src K.tgt p)))
    simp
  | x, q :: l, h => by
    obtain ⟨e1, e2, ih⟩ := walkHom_concat p _ l h.2
    refine ⟨rfl, e2, ?_⟩
    show eqToHom _ ≫ stepHom K q ≫ walkHom K _ (l ++ [p]) h.2 = _
    rw [ih]
    simp only [walkHom, Category.assoc, eqToHom_refl, Category.id_comp]
    exact congrArg (fun t => eqToHom _ ≫ t) (Category.assoc _ _ _).symm

/-- **The boundary path through the first `j` steps of the attaching walk.** -/
lemma D_walk (σ : K.F) : ∀ (j : ℕ) (hj : j ≤ (K.walk σ).length),
    Ap (D σ (3 * j)) (walkHom K (K.base σ) ((K.walk σ).take j) (isWalk_take (K.isWalk σ) j))
  | 0, _ => Ap.ofConj (⟨congrArg (fun t => vtx K (rV t)) (bpt_zero σ),
      (congrArg (fun t => vtx K (rV t)) (bpt_zero σ)).symm, by
      show 𝟙 _ = eqToHom _ ≫ 𝟙 _ ≫ eqToHom _
      rw [Category.id_comp]
      exact ((eqToHom_trans _ _).trans (eqToHom_refl _ _)).symm⟩)
  | j + 1, hj => by
    have hjl : j < (K.walk σ).length := by omega
    have hst := stStart_getElem _ _ (K.isWalk σ) j hjl
    have ih := D_walk σ j hjl.le
    have s0 : Ap (rhoL (K.bpt σ (3 * j)) (K.bpt σ (3 * j + 1)))
        (𝟙 (vtx K (stStart K.src K.tgt (K.walk σ)[j]))) := by
      rw [bpt_pos0 σ hjl, bpt_pos1 σ hjl]; exact rhoL_step0 (K.walk σ)[j]
    have s1 : Ap (rhoL (K.bpt σ (3 * j + 1)) (K.bpt σ (3 * j + 1 + 1))) (stepHom K (K.walk σ)[j]) := by
      rw [bpt_pos1 σ hjl, show 3 * j + 1 + 1 = 3 * j + 2 by ring, bpt_pos2 σ hjl]
      exact rhoL_step1 (K.walk σ)[j]
    have hb3 : TV.v (stEnd K.src K.tgt (K.walk σ)[j]) = K.bpt σ (3 * j + 2 + 1) := by
      rw [show 3 * j + 2 + 1 = 3 * (j + 1) by ring, bpt_take σ hj, hst.2]
    have s2 : Ap (rhoL (K.bpt σ (3 * j + 2)) (K.bpt σ (3 * j + 2 + 1)))
        (𝟙 (vtx K (stEnd K.src K.tgt (K.walk σ)[j]))) := by
      rw [bpt_pos2 σ hjl, ← hb3]; exact rhoL_step2 (K.walk σ)[j]
    have h0 : (vtx K (walkEnd K.src K.tgt (K.base σ) ((K.walk σ).take j))) =
        vtx K (stStart K.src K.tgt (K.walk σ)[j]) := congrArg (vtx K) hst.1.symm
    have d1 := D_succ_ap ih s0 h0
    have d2 := D_succ_ap d1 s1 rfl
    have d3 := D_succ_ap d2 s2 rfl
    rw [show 3 * (j + 1) = 3 * j + 2 + 1 by ring]
    refine d3.conj ?_
    have e : (K.walk σ).take (j + 1) = (K.walk σ).take j ++ [(K.walk σ)[j]] := by
      rw [List.take_add_one, List.getElem?_eq_getElem hjl, Option.toList_some]
    have hw : IsWalk K.src K.tgt (K.base σ) ((K.walk σ).take j ++ [(K.walk σ)[j]]) :=
      e ▸ isWalk_take (K.isWalk σ) (j + 1)
    refine Conj.trans ?_ ((walkHom_concat (K.walk σ)[j] _ _ hw).symm.trans
      (walkHom_congr_list e.symm hw _))
    exact conj_of_eq (by simp)

/-- **The full boundary path is the attaching loop.** -/
lemma D_loop (σ : K.F) : Ap (D σ (3 * (K.walk σ).length)) (loop K σ) := by
  refine (D_walk σ _ le_rfl).conj ?_
  refine (walkHom_congr_list (List.take_length) _ (K.isWalk σ)).trans ?_
  exact (conj_eqToHom_right _ _).symm

/-! ### Anchors of ring vertices -/

/-- The boundary path `b_0 → b_j`, read from the center to the ring vertex `r_j`. -/
def Dr (σ : K.F) (j : ℕ) (hj : j < K.nr σ) :
    Option (vtx K (rV (TV.ctr σ : K.TV)) ⟶ vtx K (rV (TV.ring σ j hj : K.TV))) :=
  (D σ j).map fun d => tv (rV_ctr σ) ≫ d ≫ tv (rV_ring σ j hj).symm

lemma Dr_ap {σ : K.F} {j k : ℕ} (hj : j < K.nr σ) (hjk : j = k) {X Y : Quiver.FreeGroupoid K.V}
    {c : X ⟶ Y} (h : Ap (D σ k) c) : Ap (Dr σ j hj) c := by
  subst hjk
  exact h.map fun m hm => (conj_tv_comp _ _).trans ((conj_comp_tv _ _).trans hm)

lemma Dr_some (σ : K.F) (j : ℕ) (hj : j < K.nr σ) : ∃ d, Dr σ j hj = some d := by
  obtain ⟨d, hd⟩ := D_some (σ := σ) j
  exact Ap.isSome (Dr_ap hj rfl (⟨d, hd, Conj.refl d⟩ : Ap (D σ j) d))

/-! ### The edge map -/

open Classical in
/-- **The edge map of `triComb K → K`**, as a partial function on pairs of vertices. -/
def rhoT : (a b : K.TV) → Option (vtx K (rV a) ⟶ vtx K (rV b))
  | .ring σ j hj, .ring σ' j' hj' =>
      if h : rV (TV.ctr σ : K.TV) = rV (TV.ctr σ' : K.TV) then
        (Dr σ j hj).bind fun d => (Dr σ' j' hj').map fun d' => Groupoid.inv d ≫ tv h ≫ d'
      else none
  | .ring σ j hj, .ctr σ' =>
      if h : rV (TV.ctr σ : K.TV) = rV (TV.ctr σ' : K.TV) then
        (Dr σ j hj).map fun d => Groupoid.inv d ≫ tv h
      else none
  | .ctr σ', .ring σ j hj =>
      if h : rV (TV.ctr σ' : K.TV) = rV (TV.ctr σ : K.TV) then
        (Dr σ j hj).map fun d => tv h ≫ d
      else none
  | .ctr _, _ => none
  | _, .ctr _ => none
  | .ring σ j hj, b => (rhoL (K.bpt σ j) b).map fun s => tv (rV_ring σ j hj) ≫ s
  | a, .ring σ j hj => (rhoL a (K.bpt σ j)).map fun s => s ≫ tv (rV_ring σ j hj).symm
  | a, b => rhoL a b

lemma rhoT_low {a b : K.TV} (ha : (TV.key a).1 ≤ 1) (hb : (TV.key b).1 ≤ 1) :
    rhoT a b = rhoL a b := by
  cases a <;> cases b <;> first | rfl | (exfalso; simp [TV.key] at ha hb)

lemma rhoT_ring_low (σ : K.F) (j : ℕ) (hj : j < K.nr σ) {b : K.TV} (hb : (TV.key b).1 ≤ 1) :
    rhoT (TV.ring σ j hj) b = (rhoL (K.bpt σ j) b).map fun s => tv (rV_ring σ j hj) ≫ s := by
  cases b <;> first | rfl | (exfalso; simp [TV.key] at hb)

lemma rhoT_low_ring (σ : K.F) (j : ℕ) (hj : j < K.nr σ) {a : K.TV} (ha : (TV.key a).1 ≤ 1) :
    rhoT a (TV.ring σ j hj) = (rhoL a (K.bpt σ j)).map fun s => s ≫ tv (rV_ring σ j hj).symm := by
  cases a <;> first | rfl | (exfalso; simp [TV.key] at ha)

lemma rhoT_ring_low_ap (σ : K.F) (j : ℕ) (hj : j < K.nr σ) {b x : K.TV}
    (hb : (TV.key b).1 ≤ 1) (hx : K.bpt σ j = x) {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap (rhoL x b) c) : Ap (rhoT (TV.ring σ j hj) b) c := by
  subst hx
  rw [rhoT_ring_low σ j hj hb]
  exact h.map fun m hm => (conj_tv_comp _ _).trans hm

lemma rhoT_ring_ring_ap (σ : K.F) (j j' : ℕ) (hj : j < K.nr σ) (hj' : j' < K.nr σ)
    {X Y Y' : Quiver.FreeGroupoid K.V} {c : X ⟶ Y} {c' : X ⟶ Y'}
    (h : Ap (Dr σ j hj) c) (h' : Ap (Dr σ j' hj') c') :
    Ap (rhoT (TV.ring σ j hj) (TV.ring σ j' hj')) (Groupoid.inv c ≫ c') := by
  obtain ⟨d, hd, h1⟩ := h
  obtain ⟨d', hd', h2⟩ := h'
  refine ⟨Groupoid.inv d ≫ tv rfl ≫ d', ?_, ?_⟩
  · simp only [rhoT]
    rw [dif_pos trivial, hd, hd'] <;> rfl
  · refine (conj_of_eq (by simp)).trans (conj_comp (conj_ginv h1) h2)

lemma ap_ring_low_symm {σ : K.F} {j : ℕ} (hj : j < K.nr σ) {b : K.TV}
    {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap ((rhoL (K.bpt σ j) b).map fun s => tv (rV_ring σ j hj) ≫ s) c) :
    Ap ((rhoL b (K.bpt σ j)).map fun s => s ≫ tv (rV_ring σ j hj).symm) (Groupoid.inv c) := by
  obtain ⟨s, hs, hc⟩ := Ap.of_map h
  have := rhoL_symm (⟨s, hs, (conj_tv_comp _ _).symm.trans hc⟩ : Ap (rhoL (K.bpt σ j) b) c)
  exact this.map fun m hm => (conj_comp_tv _ _).trans hm

lemma ap_low_ring_symm {σ : K.F} {j : ℕ} (hj : j < K.nr σ) {a : K.TV}
    {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap ((rhoL a (K.bpt σ j)).map fun s => s ≫ tv (rV_ring σ j hj).symm) c) :
    Ap ((rhoL (K.bpt σ j) a).map fun s => tv (rV_ring σ j hj) ≫ s) (Groupoid.inv c) := by
  obtain ⟨s, hs, hc⟩ := Ap.of_map h
  have := rhoL_symm (⟨s, hs, (conj_comp_tv _ _).symm.trans hc⟩ : Ap (rhoL a (K.bpt σ j)) c)
  exact this.map fun m hm => (conj_tv_comp _ _).trans hm

lemma ap_ring_ring_symm {σ σ' : K.F} {j j' : ℕ} (hj : j < K.nr σ) (hj' : j' < K.nr σ')
    {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap (rhoT (TV.ring σ j hj) (TV.ring σ' j' hj')) c) :
    Ap (rhoT (TV.ring σ' j' hj') (TV.ring σ j hj)) (Groupoid.inv c) := by
  have h0 := h
  simp only [rhoT] at h0 ⊢
  by_cases hh : rV (TV.ctr σ : K.TV) = rV (TV.ctr σ' : K.TV)
  · rw [dif_pos hh] at h0
    rw [dif_pos hh.symm]
    obtain ⟨m, hm, hc⟩ := h0
    cases hd : Dr σ j hj with
    | none => rw [hd] at hm; cases hm
    | some d =>
      cases hd' : Dr σ' j' hj' with
      | none => rw [hd, hd'] at hm; cases hm
      | some d' =>
        rw [hd, hd'] at hm
        cases hm
        refine ⟨Groupoid.inv d' ≫ tv hh.symm ≫ d, rfl, ?_⟩
        refine (conj_of_eq ?_).trans (conj_ginv hc)
        simp [Groupoid.inv_eq_inv]
  · rw [dif_neg hh] at h0
    exact (Ap.not_none h0).elim

lemma ap_ring_ctr_symm {σ σ' : K.F} {j : ℕ} (hj : j < K.nr σ)
    {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap (rhoT (TV.ring σ j hj) (TV.ctr σ')) c) :
    Ap (rhoT (TV.ctr σ') (TV.ring σ j hj)) (Groupoid.inv c) := by
  have h0 := h
  simp only [rhoT] at h0 ⊢
  by_cases hh : rV (TV.ctr σ : K.TV) = rV (TV.ctr σ' : K.TV)
  · rw [dif_pos hh] at h0
    rw [dif_pos hh.symm]
    obtain ⟨d, hd, hc⟩ := Ap.of_map h0
    rw [hd]
    refine ⟨_, rfl, (conj_of_eq ?_).trans (conj_ginv hc)⟩
    simp [Groupoid.inv_eq_inv]
  · rw [dif_neg hh] at h0
    exact (Ap.not_none h0).elim

lemma ap_ctr_ring_symm {σ σ' : K.F} {j : ℕ} (hj : j < K.nr σ)
    {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap (rhoT (TV.ctr σ') (TV.ring σ j hj)) c) :
    Ap (rhoT (TV.ring σ j hj) (TV.ctr σ')) (Groupoid.inv c) := by
  have h0 := h
  simp only [rhoT] at h0 ⊢
  by_cases hh : rV (TV.ctr σ' : K.TV) = rV (TV.ctr σ : K.TV)
  · rw [dif_pos hh] at h0
    rw [dif_pos hh.symm]
    obtain ⟨d, hd, hc⟩ := Ap.of_map h0
    rw [hd]
    refine ⟨_, rfl, (conj_of_eq ?_).trans (conj_ginv hc)⟩
    simp [Groupoid.inv_eq_inv]
  · rw [dif_neg hh] at h0
    exact (Ap.not_none h0).elim

/-- **Symmetry of the edge map.** -/
lemma rhoT_symm {a b : K.TV} {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (h : Ap (rhoT a b) c) : Ap (rhoT b a) (Groupoid.inv c) := by
  cases a with
  | v x =>
    cases b with
    | v y => exact rhoL_symm h
    | ep e i => exact rhoL_symm h
    | ring σ j hj => exact ap_low_ring_symm hj h
    | ctr σ => exact (Ap.not_none h).elim
  | ep e i =>
    cases b with
    | v y => exact rhoL_symm h
    | ep e' i' => exact rhoL_symm h
    | ring σ j hj => exact ap_low_ring_symm hj h
    | ctr σ => exact (Ap.not_none h).elim
  | ring σ j hj =>
    cases b with
    | v y => exact ap_ring_low_symm hj h
    | ep e i => exact ap_ring_low_symm hj h
    | ring σ' j' hj' => exact ap_ring_ring_symm hj hj' h
    | ctr σ' => exact ap_ring_ctr_symm hj h
  | ctr σ' =>
    cases b with
    | v y => exact (Ap.not_none h).elim
    | ep e i => exact (Ap.not_none h).elim
    | ring σ j hj => exact ap_ctr_ring_symm hj h
    | ctr σ => exact (Ap.not_none h).elim


lemma Ap.selfM' {x y : K.V} {o : Option (vtx K x ⟶ vtx K y)} {m : vtx K x ⟶ vtx K y}
    (h : o = some m) : Ap o m := ⟨m, h, Conj.refl m⟩

lemma conj_id {D : Type*} [Category D] {a b : D} (h : a = b) : Conj (𝟙 a) (𝟙 b) :=
  ⟨h, h.symm, by subst h; simp⟩

/-! ### Triangles -/

/-- The three edges of `x, y, z` are defined and the boundary loop dies. -/
def TriOK (x y z : K.TV) : Prop :=
  ∃ (m₁ : vtx K (rV x) ⟶ vtx K (rV y)) (m₂ : vtx K (rV y) ⟶ vtx K (rV z))
    (m₃ : vtx K (rV x) ⟶ vtx K (rV z)), rhoT x y = some m₁ ∧ rhoT y z = some m₂ ∧
    rhoT x z = some m₃ ∧ ∀ v₀ : K.V, Killed K v₀ (m₁ ≫ m₂ ≫ Groupoid.inv m₃)

lemma triOK_of_ap {x y z : K.TV} {X Y Z : Quiver.FreeGroupoid K.V} {c₁ : X ⟶ Y} {c₂ : Y ⟶ Z}
    {c₃ : X ⟶ Z} (h₁ : Ap (rhoT x y) c₁) (h₂ : Ap (rhoT y z) c₂) (h₃ : Ap (rhoT x z) c₃)
    (hk : ∀ v₀ : K.V, Killed K v₀ (c₁ ≫ c₂ ≫ Groupoid.inv c₃)) : TriOK x y z := by
  obtain ⟨m₁, e₁, k₁⟩ := h₁
  obtain ⟨m₂, e₂, k₂⟩ := h₂
  obtain ⟨m₃, e₃, k₃⟩ := h₃
  exact ⟨m₁, m₂, m₃, e₁, e₂, e₃, fun v₀ =>
    killed_of_conj (conj_comp k₁ (conj_comp k₂ (conj_ginv k₃))) (hk v₀)⟩

lemma TriOK.swap12 {x y z : K.TV} (h : TriOK x y z) : TriOK y x z := by
  obtain ⟨m₁, m₂, m₃, e₁, e₂, e₃, hk⟩ := h
  refine triOK_of_ap (rhoT_symm (Ap.selfM' e₁)) (Ap.selfM' e₃) (Ap.selfM' e₂) fun v₀ => ?_
  refine killed_of_eq (killed_conj (Groupoid.inv m₁) (killed_inv (hk v₀))) ?_
  simp [Groupoid.inv_eq_inv]

lemma TriOK.swap23 {x y z : K.TV} (h : TriOK x y z) : TriOK x z y := by
  obtain ⟨m₁, m₂, m₃, e₁, e₂, e₃, hk⟩ := h
  refine triOK_of_ap (Ap.selfM' e₃) (rhoT_symm (Ap.selfM' e₂)) (Ap.selfM' e₁) fun v₀ => ?_
  refine killed_of_eq (killed_inv (hk v₀)) ?_
  simp [Groupoid.inv_eq_inv]

lemma triOK_perm {x y z : K.TV} (hT : TriOK x y z) {a b c : K.TV} (ha : a = x ∨ a = y ∨ a = z)
    (hb : b = x ∨ b = y ∨ b = z) (hc : c = x ∨ c = y ∨ c = z) (hab : a ≠ b) (hbc : b ≠ c)
    (hac : a ≠ c) : TriOK a b c := by
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl <;>
    first
      | exact absurd rfl hab | exact absurd rfl hbc | exact absurd rfl hac
      | exact hT | exact hT.swap12 | exact hT.swap23 | exact hT.swap12.swap23
      | exact hT.swap23.swap12 | exact hT.swap12.swap23.swap12

/-- Cone triangles `{c, r_j, r_j'}`. -/
lemma triOK_cone (σ : K.F) (j j' : ℕ) (hj : j < K.nr σ) (hj' : j' < K.nr σ) :
    TriOK (TV.ctr σ) (TV.ring σ j hj) (TV.ring σ j' hj') := by
  obtain ⟨d, hd⟩ := Dr_some σ j hj
  obtain ⟨d', hd'⟩ := Dr_some σ j' hj'
  have h1 : rhoT (TV.ctr σ : K.TV) (TV.ring σ j hj) = some (tv rfl ≫ d) := by
    simp only [rhoT]
    rw [dif_pos trivial, hd] <;> rfl
  have h3 : rhoT (TV.ctr σ : K.TV) (TV.ring σ j' hj') = some (tv rfl ≫ d') := by
    simp only [rhoT]
    rw [dif_pos trivial, hd'] <;> rfl
  have h2 := rhoT_ring_ring_ap σ j j' hj hj' (Ap.selfM' hd) (Ap.selfM' hd')
  exact triOK_of_ap (Ap.selfM' h1) h2 (Ap.selfM' h3) fun v₀ =>
    killed_of_conj_id (conj_of_eq (by simp [Groupoid.inv_eq_inv]))

/-- Collar triangles `{r_k, b_k, b_{k+1}}`. -/
lemma triOK_collar3 (σ : K.F) (k : ℕ) : TriOK (K.rv σ k) (K.bpt σ k) (K.bpt σ (k + 1)) := by
  obtain ⟨s, hs⟩ := rhoL_bnd (σ := σ) k
  have hb : K.bpt σ (k % K.nr σ) = K.bpt σ k := bpt_congr σ (Nat.mod_mod k _)
  have h1 : Ap (rhoT (K.rv σ k) (K.bpt σ k)) (𝟙 (vtx K (rV (K.bpt σ k)))) :=
    rhoT_ring_low_ap σ _ _ (K.key_fst_bpt_le σ k) hb (rhoL_self _)
  have h2 : Ap (rhoT (K.bpt σ k) (K.bpt σ (k + 1))) s := by
    rw [rhoT_low (K.key_fst_bpt_le σ k) (K.key_fst_bpt_le σ (k + 1))]; exact Ap.selfM' hs
  have h3 : Ap (rhoT (K.rv σ k) (K.bpt σ (k + 1))) s :=
    rhoT_ring_low_ap σ _ _ (K.key_fst_bpt_le σ _) hb (Ap.selfM' hs)
  exact triOK_of_ap h1 h2 h3 fun v₀ =>
    killed_of_conj_id (conj_of_eq (by simp [Groupoid.inv_eq_inv]))

/-- Collar triangles `{r_k, r_{k+1}, b_{k+1}}`; the last one closes the disk and carries the
relation. -/
lemma triOK_collar2 (σ : K.F) (hw : (K.walk σ).length ≠ 0) (k : ℕ) (hk : k < K.nr σ) :
    TriOK (K.rv σ k) (K.rv σ (k + 1)) (K.bpt σ (k + 1)) := by
  obtain ⟨d, hd⟩ := D_some (σ := σ) k
  obtain ⟨s, hs⟩ := rhoL_bnd (σ := σ) k
  have hkk : k % K.nr σ = k := Nat.mod_eq_of_lt hk
  have hb1 : K.bpt σ ((k + 1) % K.nr σ) = K.bpt σ (k + 1) := bpt_congr σ (Nat.mod_mod _ _)
  have hb0 : K.bpt σ (k % K.nr σ) = K.bpt σ k := bpt_congr σ (Nat.mod_mod _ _)
  have h2 : Ap (rhoT (K.rv σ (k + 1)) (K.bpt σ (k + 1))) (𝟙 (vtx K (rV (K.bpt σ (k + 1))))) :=
    rhoT_ring_low_ap σ _ _ (K.key_fst_bpt_le σ _) hb1 (rhoL_self _)
  have h3 : Ap (rhoT (K.rv σ k) (K.bpt σ (k + 1))) s :=
    rhoT_ring_low_ap σ _ _ (K.key_fst_bpt_le σ _) hb0 (Ap.selfM' hs)
  rcases Nat.lt_or_ge (k + 1) (K.nr σ) with hlt | hge
  · have hkk1 : (k + 1) % K.nr σ = k + 1 := Nat.mod_eq_of_lt hlt
    have h1 : Ap (rhoT (K.rv σ k) (K.rv σ (k + 1))) (Groupoid.inv d ≫ (d ≫ s)) :=
      rhoT_ring_ring_ap σ _ _ _ _ (Dr_ap _ hkk (Ap.selfM' hd))
        (Dr_ap _ hkk1 (Ap.selfM' (D_succ hd hs)))
    exact triOK_of_ap h1 h2 h3 fun v₀ =>
      killed_of_conj_id (conj_of_eq (by simp [Groupoid.inv_eq_inv]))
  · have hnr : k + 1 = K.nr σ := by omega
    have hk0 : (k + 1) % K.nr σ = 0 := by rw [hnr, Nat.mod_self]
    have hb : rV (K.bpt σ 0) = rV (K.bpt σ (k + 1)) := by
      rw [bpt_congr σ (a := k + 1) (b := 0) (by rw [hnr, Nat.mod_self, Nat.zero_mod])]
    have h1 : Ap (rhoT (K.rv σ k) (K.rv σ (k + 1)))
        (Groupoid.inv d ≫ 𝟙 (vtx K (rV (K.bpt σ 0)))) :=
      rhoT_ring_ring_ap σ _ _ _ _ (Dr_ap _ hkk (Ap.selfM' hd)) (Dr_ap _ hk0 (Ap.selfM' D_zero))
    have h2' : Ap (rhoT (K.rv σ (k + 1)) (K.bpt σ (k + 1))) (tv hb) :=
      h2.conj ((conj_id (congrArg (vtx K) hb.symm)).trans (conj_tv hb).symm)
    have hD : Ap (D σ (k + 1)) (loop K σ) := by
      rw [hnr, nr_eq σ hw]; exact D_loop σ
    have hc : Conj (d ≫ s) (loop K σ) := by
      obtain ⟨m, hm, hc⟩ := hD
      rw [D_succ hd hs] at hm
      cases hm
      exact hc
    refine triOK_of_ap h1 h2' h3 fun v₀ => ?_
    have e : (Groupoid.inv d ≫ 𝟙 _) ≫ tv hb ≫ Groupoid.inv s =
        Groupoid.inv d ≫ (tv hb ≫ Groupoid.inv (d ≫ s)) ≫ Groupoid.inv (Groupoid.inv d) := by
      simp [Groupoid.inv_eq_inv]
    rw [e]
    refine killed_conj _ (killed_of_conj ?_ (killed_inv (killed_loop (K' := K) (v₀' := v₀) σ)))
    exact (conj_tv_comp hb _).trans (conj_ginv hc)

/-- Collar triangles of a disk with empty attaching walk. -/
lemma triOK_collar_nil (σ : K.F) (hw : (K.walk σ).length = 0) (k : ℕ) :
    TriOK (K.rv σ k) (K.rv σ (k + 1)) (TV.v (K.base σ)) := by
  have hb : ∀ j, K.bpt σ j = TV.v (K.base σ) := bpt_of_nil σ hw
  have hX : rV (K.bpt σ 0) = K.base σ := (congrArg rV (hb 0)).trans rfl
  have h1 : Ap (rhoT (K.rv σ k) (K.rv σ (k + 1)))
      (Groupoid.inv (𝟙 (vtx K (rV (K.bpt σ 0)))) ≫ 𝟙 (vtx K (rV (K.bpt σ 0)))) :=
    rhoT_ring_ring_ap σ _ _ _ _ (Dr_ap _ rfl (D_nil hw _)) (Dr_ap _ rfl (D_nil hw _))
  have hc : Conj (𝟙 (vtx K (K.base σ))) (tv hX) :=
    (conj_id (congrArg (vtx K) hX.symm)).trans (conj_tv hX).symm
  have h2 : Ap (rhoT (K.rv σ (k + 1)) (TV.v (K.base σ))) (tv hX) :=
    (rhoT_ring_low_ap σ _ _ (by simp [TV.key]) (hb _) (rhoL_self (TV.v (K.base σ)))).conj hc
  have h3 : Ap (rhoT (K.rv σ k) (TV.v (K.base σ))) (tv hX) :=
    (rhoT_ring_low_ap σ _ _ (by simp [TV.key]) (hb _) (rhoL_self (TV.v (K.base σ)))).conj hc
  exact triOK_of_ap h1 h2 h3 fun v₀ =>
    killed_of_conj_id (conj_of_eq (by simp [Groupoid.inv_eq_inv]))

/-- **Every triangle of `triComb K` is good.** -/
lemma triOK_of_face {a b c : K.TV} (hab : a < b) (hbc : b < c)
    (hf : ({a, b, c} : Finset K.TV) ∈ K.tri.faces) : TriOK a b c := by
  have hac := hab.trans hbc
  have h3 : ({a, b, c} : Finset K.TV).card = 3 :=
    Finset.card_eq_three.mpr ⟨a, b, c, hab.ne, hac.ne, hbc.ne, rfl⟩
  obtain ⟨σ, k, hk, ht⟩ := K.exists_diskGen_of_card_three hf h3
  have mem : ∀ {x y z : K.TV}, ({a, b, c} : Finset K.TV) = {x, y, z} → TriOK x y z →
      TriOK a b c := by
    intro x y z he hT
    have hm : ∀ w, w ∈ ({a, b, c} : Finset K.TV) → w = x ∨ w = y ∨ w = z := by
      intro w hw; rw [he] at hw; simpa using hw
    exact triOK_perm hT (hm a (by simp)) (hm b (by simp)) (hm c (by simp)) hab.ne hbc.ne hac.ne
  unfold CombComplex.diskGen at ht
  split_ifs at ht with hw <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
  · rcases ht with he | he
    · exact mem he (triOK_cone σ _ _ _ _)
    · exact mem he (triOK_collar_nil σ hw k)
  · rcases ht with he | he | he
    · exact mem he (triOK_cone σ _ _ _ _)
    · exact mem he (triOK_collar2 σ hw k hk)
    · exact mem he (triOK_collar3 σ k)

end TriRet

open TriRet

/-! ### The retraction -/

variable {G : Type} [Group G] {K : CombComplex G}

variable (K) in
/-- **The retraction `triComb K → K`** on graphs (vertices: `rV`). -/
def ret : GMap (triComb K) K where
  fV := rV
  fE e := (rhoT e.1.1 e.1.2).getD (P_all (w₀ := e.1.1) (⟨ne_of_lt e.2.1, e.2.2⟩ :
    IsEdge e.1.1 e.1.2)).choose

lemma ret_fE_of (e : TriE K) {m : vtx K (rV e.1.1) ⟶ vtx K (rV e.1.2)}
    (h : rhoT e.1.1 e.1.2 = some m) : (ret K).fE e = m := by
  show Option.getD _ _ = _
  simp only [h]; rfl

lemma loop_triComb' (q : TriF K) :
    loop (triComb K) q = edgeHom (triComb K) q.ab ≫ edgeHom (triComb K) q.bc ≫
      Groupoid.inv (edgeHom (triComb K) q.ac) := by
  simp only [CombComplex.loop, CombComplex.walkHom]
  rfl

/-- **The retraction respects the relations.** -/
theorem ret_respectsRels (w : K.TV) : (ret K).RespectsRels w := by
  intro q
  obtain ⟨m₁, m₂, m₃, e₁, e₂, e₃, hk⟩ := triOK_of_face q.2.1 q.2.2.1 q.2.2.2
  rw [loop_triComb']
  erw [GMap.Fm_comp, GMap.Fm_comp, GMap.Fm_inv, GMap.Fm_edge, GMap.Fm_edge, GMap.Fm_edge]
  rw [ret_fE_of q.ab e₁, ret_fE_of q.bc e₂, ret_fE_of q.ac e₃]
  exact hk _

lemma ret_Fm_seg {a b : K.TV} (h : IsEdge a b) {X Y : Quiver.FreeGroupoid K.V} {c : X ⟶ Y}
    (hc : Ap (rhoT a b) c) : Conj ((ret K).Fm (seg h)) c := by
  rcases lt_or_gt_of_ne h.1 with hab | hba
  · rw [seg_of_lt h hab]
    obtain ⟨m, hm, hmc⟩ := hc
    erw [GMap.Fm_edge]
    rw [ret_fE_of (⟨(a, b), hab, h.2⟩ : TriE K) hm]
    exact hmc
  · have hs : seg h = Groupoid.inv (seg h.symm) := seg_symm h.symm
    rw [hs, GMap.Fm_inv, seg_of_lt h.symm hba]
    obtain ⟨m, hm, hmc⟩ := rhoT_symm hc
    erw [GMap.Fm_edge]
    rw [ret_fE_of (⟨(b, a), hba, h.symm.2⟩ : TriE K) hm]
    exact (conj_ginv hmc).trans (conj_of_eq (ginv_ginv c))

/-- **`ret ∘ sG` is the identity on edges** (up to `eqToHom`s). -/
lemma ret_sG_edge (e : K.E) : Conj ((ret K).Fm ((sG K).fE e)) (edgeHom K e) := by
  show Conj ((ret K).Fm (seg (isEdge_src_ep e) ≫ seg (isEdge_ep e) ≫ seg (isEdge_ep_tgt e))) _
  rw [GMap.Fm_comp, GMap.Fm_comp]
  have h1 : Ap (rhoT (TV.v (K.src e)) (TV.ep e 0)) (𝟙 (vtx K (K.src e))) := by
    rw [rhoT_low (by simp [TV.key]) (by simp [TV.key])]
    exact ap_eqO (K := K) (a := TV.v (K.src e)) (b := TV.ep e 0) rfl
  have h2 : Ap (rhoT (TV.ep e 0 : K.TV) (TV.ep e 1)) (edgeHom K e) := by
    rw [rhoT_low (by simp [TV.key]) (by simp [TV.key])]
    exact rhoL_mid0 e
  have h3 : Ap (rhoT (TV.ep e 1 : K.TV) (TV.v (K.tgt e))) (𝟙 (vtx K (K.tgt e))) := by
    rw [rhoT_low (by simp [TV.key]) (by simp [TV.key])]
    exact ap_eqO (K := K) (a := TV.ep e 1) (b := TV.v (K.tgt e)) rfl
  exact (conj_comp (ret_Fm_seg _ h1) (conj_comp (ret_Fm_seg _ h2) (ret_Fm_seg _ h3))).trans
    (conj_of_eq (by simp))

lemma ret_sG_edge' (e : K.E) : (ret K).Fm ((sG K).fE e) =
    eqToHom (congrArg (vtx K) (rfl : rV (TV.v (K.src e) : K.TV) = K.src e)) ≫ edgeHom K e ≫
      eqToHom (congrArg (vtx K) (rfl : rV (TV.v (K.tgt e) : K.TV) = K.tgt e)).symm := by
  obtain ⟨h₁, h₂, h⟩ := ret_sG_edge e
  exact h

/-! ### The converse -/

/-- **Converse of `simplyConnected_triComb`.** If the triangulation `triComb K` is simply connected,
so is `K`. -/
theorem simplyConnected_of_triComb (h : SimplyConnected (triComb K)) : SimplyConnected K := by
  obtain ⟨⟨⟨w⟩, hc⟩, hpi⟩ := h
  refine ⟨⟨⟨rV w⟩, fun x y => ?_⟩, fun v₀ => ?_⟩
  · obtain ⟨q⟩ := hc (TV.v x) (TV.v y)
    exact ⟨(ret K).Fm q⟩
  · exact subsingleton_pi1_of_gretract (sG K) (ret K) (fun _ => rfl) ret_sG_edge' v₀
      (ret_respectsRels _) (hpi _)

/-- `simplyConnected_triComb` and its converse. -/
theorem simplyConnected_triComb_iff : SimplyConnected (triComb K) ↔ SimplyConnected K :=
  ⟨simplyConnected_of_triComb, simplyConnected_triComb⟩

/-! ### The isomorphism `π₁(K) ≅ π₁(triComb K)` -/

lemma ret_sG_Fm {x y : K.V} (ℓ : vtx K x ⟶ vtx K y) : (ret K).Fm ((sG K).Fm ℓ) = ℓ := by
  have h := gFm_Fm_of_retract (sG K) (ret K) (fun _ => rfl) ret_sG_edge' ℓ
  rw [h]
  exact (congrArg (· ≫ ℓ ≫ _) (eqToHom_refl _ _)).trans
    ((Category.id_comp _).trans ((congrArg (ℓ ≫ ·) (eqToHom_refl _ _)).trans (Category.comp_id _)))

lemma ret_sG_pi1 (v : K.V) (x : pi1 K v) :
    (ret K).pi1Hom (ret_respectsRels (TV.v v)) ((sG K).pi1Hom (sG_respectsRels v) x) = x := by
  obtain ⟨ℓ, rfl⟩ := QuotientGroup.mk_surjective x
  rw [GMap.pi1Hom_mk, GMap.pi1Hom_mk]
  exact congrArg (QuotientGroup.mk (s := rels K v)) (ret_sG_Fm (ℓ : vtx K v ⟶ vtx K v))

lemma sG_hmt (v : K.V) (m : vtx (triComb K) (TV.v v) ⟶ vtx (triComb K) (TV.v v)) :
    ∃ μ : vtx K v ⟶ vtx K v,
      Killed (triComb K) (TV.v v) (m ≫ Groupoid.inv ((sG K).Fm μ)) := by
  obtain ⟨μ, hμ⟩ := square_all (TV.v v) m
  have e1 : hh (TV.v v : K.TV) = 𝟙 _ := rfl
  rw [e1] at hμ
  exact ⟨μ, killed_of_eq (ℓ' := m ≫ Groupoid.inv ((sG K).Fm μ)) hμ (by erw [Category.comp_id, Category.id_comp]; rfl)⟩

lemma sG_pi1_surjective (v : K.V) :
    Function.Surjective ((sG K).pi1Hom (sG_respectsRels v)) := by
  intro y
  obtain ⟨ℓ, rfl⟩ := QuotientGroup.mk_surjective y
  obtain ⟨μ, hk⟩ := sG_hmt v (ℓ : vtx (triComb K) (TV.v v) ⟶ vtx (triComb K) (TV.v v))
  refine ⟨QuotientGroup.mk (toGraphPi1 K v μ), ?_⟩
  rw [GMap.pi1Hom_mk]
  exact QuotientGroup.eq.mpr (mem_rels_of_killed hk)

/-- **`π₁(K, v) ≃* π₁(triComb K, v)`**, induced by the subdivision map `sG`. -/
def pi1EquivTri (v : K.V) : pi1 K v ≃* pi1 (triComb K) (TV.v v) :=
  MulEquiv.ofBijective ((sG K).pi1Hom (sG_respectsRels v))
    ⟨Function.LeftInverse.injective (g := fun y => ((ret K).pi1Hom (ret_respectsRels (TV.v v)) y :
      pi1 K v)) (ret_sG_pi1 v), sG_pi1_surjective v⟩

end CDCompact.Comb
