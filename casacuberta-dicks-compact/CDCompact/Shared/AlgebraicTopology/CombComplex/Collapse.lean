/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops

/-!
# Collapsing two disjoint invariant subcomplexes

A `G`-**subcomplex** `A : K.Sub` is given by `G`-invariant sets of vertices, edges and 2-cells,
closed under endpoints, and the boundary chain of each of its 2-cells lies on its edges (`chain_mem`;
the attaching walk itself may leave `A`). It is **acyclic** (`Sub.Acyclic`) if its augmented
chains (supported on `A`) are exact.

For subcomplexes `A`, `B` with disjoint vertex sets, `K.collapse A B hAB` is the combinatorial
`G`-2-complex `K / A / B`:
* vertices: those outside `A ∪ B`, plus two new `G`-fixed vertices `a` (`inr false`) and
  `b` (`inr true`);
* edges and 2-cells: those outside `A ∪ B`;
* endpoints and walks are pushed forward along `cmap : V → V'`, and the edges of `A ∪ B` are
  deleted from walks. Such edges become loops at `a` or `b`, so the walks stay walks.

`acyclic_collapse`: if `K`, `A` and `B` are acyclic, so is `K / A / B`. This is a chain-level
argument with the surjective chain map `π : C(K) → C(K/A/B)`. A cycle of `K/A/B` lifts to a chain
of `K` whose boundary lies in `ker π`, and such boundaries are boundaries of chains in `ker π`
because `A` and `B` are acyclic (`kerBoundary`).

[OS02, Cor. 4.2] (`Comb.cor42`, in `OS/S4/CombCollapse.lean`) is the application.
-/

open Finsupp Set

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G}

variable (K) in
/-- A linear map sending the basis vectors of `S` into `N` sends `S`-supported chains into `N`. -/
lemma map_mem_of_supported {α M : Type*} [AddCommGroup M]
    (f : (α →₀ ℤ) →ₗ[ℤ] M) {S : Set α} {N : Submodule ℤ M}
    (h : ∀ a ∈ S, f (single a 1) ∈ N) : ∀ x ∈ supported ℤ ℤ S, f x ∈ N := by
  intro x hx
  rw [supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨a, ha, rfl⟩ := hy
    exact h a ha
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
  | smul r x _ hx => rw [map_smul]; exact Submodule.smul_mem _ r hx

/-- A walk in the edges `S` has its chain supported on `S`. -/
lemma walkChain_mem_supported {E : Type} {S : Set E} :
    ∀ l : List (E × Bool), (∀ p ∈ l, p.1 ∈ S) → walkChain l ∈ supported ℤ ℤ S
  | [], _ => by simp [walkChain]
  | p :: l, h => by
    rw [walkChain]
    refine add_mem ?_ (walkChain_mem_supported l fun q hq => h q (List.mem_cons_of_mem _ hq))
    have hp : single p.1 (1 : ℤ) ∈ supported ℤ ℤ S :=
      single_mem_supported ℤ 1 (h p List.mem_cons_self)
    split_ifs
    · exact hp
    · exact neg_mem hp

/-- A `G`-subcomplex. -/
structure Sub where
  V : Set K.V
  E : Set K.E
  F : Set K.F
  src_mem : ∀ e ∈ E, K.src e ∈ V
  tgt_mem : ∀ e ∈ E, K.tgt e ∈ V
  /-- The boundary of a `2`-cell of the subcomplex is a chain in its edges (the attaching walk
  itself may leave the subcomplex, e.g. through cancelling detours). -/
  chain_mem : ∀ σ ∈ F, walkChain (K.walk σ) ∈ Finsupp.supported ℤ ℤ E
  smul_V : ∀ (g : G) v, v ∈ V → g • v ∈ V
  smul_E : ∀ (g : G) e, e ∈ E → g • e ∈ E
  smul_F : ∀ (g : G) σ, σ ∈ F → g • σ ∈ F

namespace Sub

variable (A : K.Sub)

lemma smul_V_iff (g : G) (v : K.V) : g • v ∈ A.V ↔ v ∈ A.V :=
  ⟨fun hv => by simpa using A.smul_V g⁻¹ _ hv, A.smul_V g v⟩
lemma smul_E_iff (g : G) (e : K.E) : g • e ∈ A.E ↔ e ∈ A.E :=
  ⟨fun he => by simpa using A.smul_E g⁻¹ _ he, A.smul_E g e⟩
lemma smul_F_iff (g : G) (σ : K.F) : g • σ ∈ A.F ↔ σ ∈ A.F :=
  ⟨fun hσ => by simpa using A.smul_F g⁻¹ _ hσ, A.smul_F g σ⟩

/-- The cells of `A`, in shifted degrees. -/
def supp : ∀ n, Set (K.S n)
  | 0 => univ
  | 1 => univ
  | 2 => A.V
  | 3 => A.E
  | 4 => A.F
  | _ + 5 => univ

/-- `A` is acyclic: its augmented chains are exact. -/
def Acyclic : Prop := ∀ m, Smith.ExactAt K.d (fun n => supported ℤ ℤ (A.supp n)) m

lemma Acyclic.nonempty {A : K.Sub} (hA : A.Acyclic) : A.V.Nonempty := by
  obtain ⟨w, hw, hdw⟩ := hA 0 (single PUnit.unit 1) (by simp [supp]) rfl
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  have hw0 : w = 0 := by
    have : w ∈ supported ℤ ℤ (∅ : Set K.V) := by rw [← h]; exact hw
    rwa [supported_empty, Submodule.mem_bot] at this
  rw [hw0, map_zero] at hdw
  have := congrArg (fun f => f PUnit.unit) hdw
  simp at this

end Sub

variable (A B : K.Sub)

/-! ### The collapse -/

/-- The vertices of the collapse. -/
abbrev CV := {v : K.V // v ∉ A.V ∧ v ∉ B.V} ⊕ Bool
/-- The edges of the collapse. -/
abbrev CE := {e : K.E // e ∉ A.E ∧ e ∉ B.E}
/-- The 2-cells of the collapse. -/
abbrev CF := {σ : K.F // σ ∉ A.F ∧ σ ∉ B.F}

instance cvAct : MulAction G (CV A B) where
  smul g x := match x with
    | Sum.inl v => Sum.inl ⟨g • v.1, fun h => v.2.1 ((A.smul_V_iff g _).mp h),
        fun h => v.2.2 ((B.smul_V_iff g _).mp h)⟩
    | Sum.inr t => Sum.inr t
  one_smul x := by
    rcases x with v | t
    · exact congrArg Sum.inl (Subtype.ext (one_smul G v.1))
    · rfl
  mul_smul g h x := by
    rcases x with v | t
    · exact congrArg Sum.inl (Subtype.ext (mul_smul g h v.1))
    · rfl

instance ceAct : MulAction G (CE A B) where
  smul g e := ⟨g • e.1, fun h => e.2.1 ((A.smul_E_iff g _).mp h),
    fun h => e.2.2 ((B.smul_E_iff g _).mp h)⟩
  one_smul e := Subtype.ext (one_smul G e.1)
  mul_smul g h e := Subtype.ext (mul_smul g h e.1)

instance cfAct : MulAction G (CF A B) where
  smul g σ := ⟨g • σ.1, fun h => σ.2.1 ((A.smul_F_iff g _).mp h),
    fun h => σ.2.2 ((B.smul_F_iff g _).mp h)⟩
  one_smul σ := Subtype.ext (one_smul G σ.1)
  mul_smul g h σ := Subtype.ext (mul_smul g h σ.1)

@[simp] lemma ce_smul_val (g : G) (e : CE A B) : (g • e).1 = g • e.1 := rfl
@[simp] lemma cf_smul_val (g : G) (σ : CF A B) : (g • σ).1 = g • σ.1 := rfl
@[simp] lemma cv_smul_inr (g : G) (t : Bool) : g • (Sum.inr t : CV A B) = Sum.inr t := rfl
@[simp] lemma cv_smul_inl (g : G) (v : {v : K.V // v ∉ A.V ∧ v ∉ B.V}) :
    g • (Sum.inl v : CV A B) = Sum.inl ⟨g • v.1, fun h => v.2.1 ((A.smul_V_iff g _).mp h),
        fun h => v.2.2 ((B.smul_V_iff g _).mp h)⟩ := rfl

open Classical in
/-- The collapse map on vertices. -/
noncomputable def cmap (v : K.V) : CV A B :=
  if hA : v ∈ A.V then Sum.inr false else if hB : v ∈ B.V then Sum.inr true
    else Sum.inl ⟨v, hA, hB⟩

lemma cmap_of_A {v : K.V} (h : v ∈ A.V) : cmap A B v = Sum.inr false := by
  classical
  unfold cmap; rw [dite_eq_left h]

lemma cmap_of_B (hAB : Disjoint A.V B.V) {v : K.V} (h : v ∈ B.V) : cmap A B v = Sum.inr true := by
  classical
  unfold cmap; rw [dite_eq_right (fun h' => Set.disjoint_left.mp hAB h' h), dite_eq_left h]

lemma cmap_of_not {v : K.V} (h : v ∉ A.V ∧ v ∉ B.V) : cmap A B v = Sum.inl ⟨v, h⟩ := by
  classical
  unfold cmap; rw [dite_eq_right h.1, dite_eq_right h.2]

lemma cmap_eq_inl_iff (v : K.V) (w : {v : K.V // v ∉ A.V ∧ v ∉ B.V}) :
    cmap A B v = Sum.inl w ↔ v = w.1 := by
  by_cases h : v ∉ A.V ∧ v ∉ B.V
  · rw [cmap_of_not A B h, Sum.inl.injEq]
    exact ⟨fun h' => by rw [← h'], fun h' => Subtype.ext h'⟩
  · classical
    unfold cmap
    constructor
    · intro h'
      split_ifs at h' with h1 h2
      exact absurd ⟨h1, h2⟩ h
    · rintro rfl; exact absurd w.2 h

lemma cmap_eq_inr_false_iff (v : K.V) : cmap A B v = Sum.inr false ↔ v ∈ A.V := by
  classical
  unfold cmap
  split_ifs with h1 h2 <;> simp_all

lemma cmap_smul (g : G) (v : K.V) : cmap A B (g • v) = g • cmap A B v := by
  classical
  unfold cmap
  by_cases ha : v ∈ A.V
  · rw [dite_eq_left ((A.smul_V_iff g v).mpr ha), dite_eq_left ha]; rfl
  · rw [dite_eq_right (fun h => ha ((A.smul_V_iff g v).mp h)), dite_eq_right ha]
    by_cases hb : v ∈ B.V
    · rw [dite_eq_left ((B.smul_V_iff g v).mpr hb), dite_eq_left hb]; rfl
    · rw [dite_eq_right (fun h => hb ((B.smul_V_iff g v).mp h)), dite_eq_right hb]; rfl

lemma cmap_src_eq_tgt (hAB : Disjoint A.V B.V) {e : K.E} (he : ¬ (e ∉ A.E ∧ e ∉ B.E)) :
    cmap A B (K.src e) = cmap A B (K.tgt e) := by
  rw [not_and_or, not_not, not_not] at he
  rcases he with he | he
  · rw [cmap_of_A A B (A.src_mem e he), cmap_of_A A B (A.tgt_mem e he)]
  · rw [cmap_of_B A B hAB (B.src_mem e he), cmap_of_B A B hAB (B.tgt_mem e he)]

open Classical in
/-- A signed edge of the collapse, or `none` if the edge was collapsed. -/
noncomputable def cstep (p : K.E × Bool) : Option (CE A B × Bool) :=
  if h : p.1 ∉ A.E ∧ p.1 ∉ B.E then some (⟨p.1, h⟩, p.2) else none

lemma cstep_of_mem {p : K.E × Bool} (h : p.1 ∉ A.E ∧ p.1 ∉ B.E) :
    cstep A B p = some (⟨p.1, h⟩, p.2) := by
  classical
  unfold cstep; rw [dite_eq_left h]

lemma cstep_of_not {p : K.E × Bool} (h : ¬ (p.1 ∉ A.E ∧ p.1 ∉ B.E)) : cstep A B p = none := by
  classical
  unfold cstep; rw [dite_eq_right h]

/-- The endpoints of the collapse. -/
noncomputable abbrev csrc (e : CE A B) : CV A B := cmap A B (K.src e.1)
noncomputable abbrev ctgt (e : CE A B) : CV A B := cmap A B (K.tgt e.1)

lemma walk_cstep (hAB : Disjoint A.V B.V) : ∀ (x : K.V) (l : List (K.E × Bool)),
    IsWalk K.src K.tgt x l →
    IsWalk (csrc A B) (ctgt A B) (cmap A B x) (l.filterMap (cstep A B)) ∧
      walkEnd (csrc A B) (ctgt A B) (cmap A B x) (l.filterMap (cstep A B)) =
        cmap A B (walkEnd K.src K.tgt x l)
  | x, [], _ => ⟨trivial, rfl⟩
  | x, p :: l, h => by
    have ih := walk_cstep hAB _ l h.2
    by_cases hp : p.1 ∉ A.E ∧ p.1 ∉ B.E
    · rw [List.filterMap_cons_some (cstep_of_mem A B hp)]
      have hs : stStart (csrc A B) (ctgt A B) (⟨p.1, hp⟩, p.2) = cmap A B (stStart K.src K.tgt p) := by
        unfold stStart; split_ifs <;> rfl
      have he : stEnd (csrc A B) (ctgt A B) (⟨p.1, hp⟩, p.2) = cmap A B (stEnd K.src K.tgt p) := by
        unfold stEnd; split_ifs <;> rfl
      refine ⟨⟨by rw [hs, h.1], ?_⟩, ?_⟩
      · rw [he]; exact ih.1
      · simp only [walkEnd]; rw [he]; exact ih.2
    · rw [List.filterMap_cons_none (cstep_of_not A B hp)]
      have hx : cmap A B x = cmap A B (stEnd K.src K.tgt p) := by
        rw [← h.1]
        unfold stStart stEnd
        have := cmap_src_eq_tgt A B hAB hp
        split_ifs
        · exact this
        · exact this.symm
      rw [hx]
      exact ⟨ih.1, ih.2⟩

lemma filterMap_cstep_smul (g : G) (l : List (K.E × Bool)) :
    (l.map fun p => (g • p.1, p.2)).filterMap (cstep A B) =
      (l.filterMap (cstep A B)).map fun p => (g • p.1, p.2) := by
  rw [List.filterMap_map, List.map_filterMap]
  refine List.filterMap_congr rfl fun p _ => ?_
  by_cases hp : p.1 ∉ A.E ∧ p.1 ∉ B.E
  · have hp' : g • p.1 ∉ A.E ∧ g • p.1 ∉ B.E :=
      ⟨fun h => hp.1 ((A.smul_E_iff g _).mp h), fun h => hp.2 ((B.smul_E_iff g _).mp h)⟩
    simp only [Function.comp_apply, cstep_of_mem A B hp, cstep_of_mem A B (p := (g • p.1, p.2)) hp', Option.map_some]
    rfl
  · have hp' : ¬ (g • p.1 ∉ A.E ∧ g • p.1 ∉ B.E) := fun h =>
      hp ⟨fun h' => h.1 ((A.smul_E_iff g _).mpr h'), fun h' => h.2 ((B.smul_E_iff g _).mpr h')⟩
    simp only [Function.comp_apply, cstep_of_not A B hp, cstep_of_not A B (p := (g • p.1, p.2)) hp', Option.map_none]

/-- **The collapse `K / A / B`.** -/
@[reducible] noncomputable def collapse (hAB : Disjoint A.V B.V) : CombComplex G where
  V := CV A B
  E := CE A B
  F := CF A B
  src := csrc A B
  tgt := ctgt A B
  smul_src g e := by
    show cmap A B (K.src (g • e.1)) = _
    rw [K.smul_src, cmap_smul]
  smul_tgt g e := by
    show cmap A B (K.tgt (g • e.1)) = _
    rw [K.smul_tgt, cmap_smul]
  base σ := cmap A B (K.base σ.1)
  walk σ := (K.walk σ.1).filterMap (cstep A B)
  isWalk σ := (walk_cstep A B hAB _ _ (K.isWalk σ.1)).1
  closed σ := by rw [(walk_cstep A B hAB _ _ (K.isWalk σ.1)).2, K.closed]
  smul_base g σ := by
    show cmap A B (K.base (g • σ.1)) = _
    rw [K.smul_base, cmap_smul]
  smul_walk g σ := by
    show (K.walk (g • σ.1)).filterMap (cstep A B) = _
    rw [K.smul_walk, filterMap_cstep_smul]

/-! ### The collapse chain map -/

variable (hAB : Disjoint A.V B.V)

open Classical in
/-- The image of a cell under the collapse chain map. -/
noncomputable def pcell : ∀ n, K.S n → ((K.collapse A B hAB).S n →₀ ℤ)
  | 0 => fun _ => 0
  | 1 => fun _ => single PUnit.unit 1
  | 2 => fun v => single (cmap A B v) 1
  | 3 => fun e => if h : e ∉ A.E ∧ e ∉ B.E then single (⟨e, h⟩ : CE A B) 1 else 0
  | 4 => fun σ => if h : σ ∉ A.F ∧ σ ∉ B.F then single (⟨σ, h⟩ : CF A B) 1 else 0
  | _ + 5 => fun _ => 0

/-- **The collapse chain map** `π : C(K) → C(K / A / B)`. -/
noncomputable def proj (n : ℕ) : (K.S n →₀ ℤ) →ₗ[ℤ] ((K.collapse A B hAB).S n →₀ ℤ) :=
  linearCombination ℤ (pcell A B hAB n)

lemma proj_single (n : ℕ) (s : K.S n) (c : ℤ) :
    proj A B hAB n (single s c) = c • pcell A B hAB n s := by
  rw [proj, linearCombination_single]

lemma proj3_single_of_mem (e : K.E) (h : e ∉ A.E ∧ e ∉ B.E) (c : ℤ) :
    proj A B hAB 3 (single e c) = single (⟨e, h⟩ : CE A B) c := by
  rw [proj_single]; simp only [pcell]; rw [dite_eq_left h, smul_single, smul_eq_mul, mul_one]

lemma proj3_single_of_not (e : K.E) (h : ¬ (e ∉ A.E ∧ e ∉ B.E)) (c : ℤ) :
    proj A B hAB 3 (single e c) = 0 := by
  rw [proj_single]; simp only [pcell]; rw [dite_eq_right h, smul_zero]

lemma proj4_single_of_not (σ : K.F) (h : ¬ (σ ∉ A.F ∧ σ ∉ B.F)) (c : ℤ) :
    proj A B hAB 4 (single σ c) = 0 := by
  rw [proj_single]; simp only [pcell]; rw [dite_eq_right h, smul_zero]

lemma proj_three_walkChain : ∀ l : List (K.E × Bool),
    proj A B hAB 3 (walkChain l) = walkChain (l.filterMap (cstep A B))
  | [] => by simp [walkChain]
  | p :: l => by
    rw [walkChain, map_add, proj_three_walkChain l]
    by_cases hp : p.1 ∉ A.E ∧ p.1 ∉ B.E
    · rw [List.filterMap_cons_some (cstep_of_mem A B hp), walkChain]
      congr 1
      rcases p with ⟨e, b⟩
      have h1 := proj3_single_of_mem A B hAB e hp 1
      cases b <;> simp [h1]
    · rw [List.filterMap_cons_none (cstep_of_not A B hp)]
      rcases p with ⟨e, b⟩
      have h1 := proj3_single_of_not A B hAB e hp 1
      cases b <;> simp [h1]

include hAB in
lemma walkChain_cstep_eq_zero {σ : K.F} (hσ : ¬ (σ ∉ A.F ∧ σ ∉ B.F)) :
    walkChain ((K.walk σ).filterMap (cstep A B)) = 0 := by
  rw [← proj_three_walkChain A B hAB]
  have kill : ∀ C : K.Sub, (∀ e ∈ C.E, ¬ (e ∉ A.E ∧ e ∉ B.E)) →
      ∀ y ∈ supported ℤ ℤ C.E, proj A B hAB 3 y = 0 := fun C hC y hy => by
    have := map_mem_of_supported (proj A B hAB 3) (N := ⊥)
      (fun e he => by rw [proj3_single_of_not A B hAB e (hC e he)]; exact zero_mem _) y hy
    rwa [Submodule.mem_bot] at this
  rw [not_and_or, not_not, not_not] at hσ
  rcases hσ with hσ | hσ
  · exact kill A (fun e he h => h.1 he) _ (A.chain_mem σ hσ)
  · exact kill B (fun e he h => h.2 he) _ (B.chain_mem σ hσ)

/-- `π` is a chain map. -/
lemma proj_comm : ∀ n (x : K.S (n + 1) →₀ ℤ),
    (K.collapse A B hAB).d n (proj A B hAB (n + 1) x) = proj A B hAB n (K.d n x) := by
  intro n x
  induction x using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | single s c =>
    rw [proj_single, map_zsmul]
    match n, s with
    | 0, s => simp
    | 1, v =>
      rw [d_one_apply, d_one_apply, CDCompact.Tree.aug_single, proj_single]
      simp [pcell, CDCompact.Tree.aug]
    | 2, e =>
      change _ = proj A B hAB 2 (CDCompact.Tree.bd K.src K.tgt (single e c))
      rw [CDCompact.Tree.bd_single, map_zsmul, map_sub, proj_single, proj_single]
      simp only [pcell, one_smul]
      by_cases he : e ∉ A.E ∧ e ∉ B.E
      · rw [dite_eq_left he]
        change c • CDCompact.Tree.bd (csrc A B) (ctgt A B) (single _ 1) = _
        rw [CDCompact.Tree.bd_single, one_smul]
      · rw [dite_eq_right he, map_zero, smul_zero, cmap_src_eq_tgt A B hAB he, sub_self, smul_zero]
    | 3, σ =>
      rw [d_three_single, map_zsmul, proj_three_walkChain]
      simp only [pcell]
      by_cases hσ : σ ∉ A.F ∧ σ ∉ B.F
      · rw [dite_eq_left hσ, d_three_single, one_smul]
      · rw [dite_eq_right hσ, map_zero, smul_zero, walkChain_cstep_eq_zero A B hAB hσ, smul_zero]
    | _ + 4, s => simp

/-! ### Surjectivity and the kernel of `π` -/

lemma pcell_hit {a b : K.V} (ha : a ∈ A.V) (hb : b ∈ B.V) :
    ∀ n (s' : (K.collapse A B hAB).S n), ∃ s, pcell A B hAB n s = single s' 1 := by
  intro n s'
  match n, s' with
  | 0, s' => exact isEmptyElim (α := PEmpty) s'
  | 1, s' => exact ⟨PUnit.unit, rfl⟩
  | 2, s' =>
    rcases s' with v | t
    · exact ⟨v.1, by simp only [pcell]; rw [cmap_of_not A B v.2]⟩
    · cases t
      · exact ⟨a, by simp only [pcell]; rw [cmap_of_A A B ha]⟩
      · exact ⟨b, by simp only [pcell]; rw [cmap_of_B A B hAB hb]⟩
  | 3, e => exact ⟨e.1, by simp only [pcell]; rw [dite_eq_left e.2]⟩
  | 4, σ => exact ⟨σ.1, by simp only [pcell]; rw [dite_eq_left σ.2]⟩
  | _ + 5, s' => exact isEmptyElim (α := PEmpty) s'

lemma proj_surj {a b : K.V} (ha : a ∈ A.V) (hb : b ∈ B.V) (n : ℕ)
    (z : (K.collapse A B hAB).S n →₀ ℤ) : ∃ x, proj A B hAB n x = z := by
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨0, map_zero _⟩
  | add x y hx hy =>
    obtain ⟨x', rfl⟩ := hx
    obtain ⟨y', rfl⟩ := hy
    exact ⟨x' + y', map_add _ _ _⟩
  | single s' c =>
    obtain ⟨s, hs⟩ := pcell_hit A B hAB ha hb n s'
    exact ⟨single s c, by rw [proj_single, hs, smul_single, smul_eq_mul, mul_one]⟩


lemma proj1_eq (x : PUnit →₀ ℤ) : proj A B hAB 1 x = x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, hx, hy]
  | single u c => rw [proj_single]; simp [pcell]

lemma proj2_inl (c : K.V →₀ ℤ) (w : {v : K.V // v ∉ A.V ∧ v ∉ B.V}) :
    proj A B hAB 2 c (Sum.inl w) = c w.1 := by
  classical
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, Finsupp.add_apply, hx, hy, Finsupp.add_apply]
  | single v n =>
    rw [proj_single]
    simp only [pcell, Finsupp.smul_apply, smul_eq_mul]
    by_cases hv : v = w.1
    · subst hv; rw [(cmap_eq_inl_iff A B _ w).mpr rfl]; simp
    · have : cmap A B v ≠ Sum.inl w := fun h => hv ((cmap_eq_inl_iff A B v w).mp h)
      simp [this, hv]

open Classical in
lemma proj2_inr_false (c : K.V →₀ ℤ) :
    proj A B hAB 2 c (Sum.inr false) = CDCompact.Tree.aug (c.filter (· ∈ A.V)) := by
  induction c using Finsupp.induction_linear with
  | zero => rw [map_zero, Finsupp.zero_apply, filter_zero, map_zero]
  | add x y hx hy => rw [map_add, Finsupp.add_apply, hx, hy, filter_add, map_add]
  | single v n =>
    rw [proj_single]
    simp only [pcell, Finsupp.smul_apply, smul_eq_mul]
    by_cases hv : v ∈ A.V
    · rw [cmap_of_A A B hv, filter_single_of_pos _ hv, CDCompact.Tree.aug_single]; simp
    · rw [filter_single_of_neg _ hv, map_zero, single_apply, ite_eq_right, mul_zero]
      exact fun h => hv ((cmap_eq_inr_false_iff A B v).mp h)

lemma proj3_apply (c : K.E →₀ ℤ) (e : CE A B) : proj A B hAB 3 c e = c e.1 := by
  classical
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, Finsupp.add_apply, hx, hy, Finsupp.add_apply]
  | single e' n =>
    by_cases h : e' ∉ A.E ∧ e' ∉ B.E
    · rw [proj3_single_of_mem A B hAB e' h, single_apply, single_apply]
      congr 1
      exact propext ⟨fun h' => by rw [← h'], fun h' => Subtype.ext h'⟩
    · rw [proj3_single_of_not A B hAB e' h, single_apply, ite_eq_right, Finsupp.zero_apply]
      rintro rfl; exact h e.2

lemma d2_mem (C : K.Sub) : ∀ x ∈ supported ℤ ℤ C.E, K.d 2 x ∈ supported ℤ ℤ C.V :=
  map_mem_of_supported (K.d 2) fun e he => by
    change CDCompact.Tree.bd K.src K.tgt (single e 1) ∈ _
    rw [CDCompact.Tree.bd_single, one_smul]
    exact sub_mem (single_mem_supported ℤ 1 (C.tgt_mem e he))
      (single_mem_supported ℤ 1 (C.src_mem e he))

/-- **Boundaries in `ker π` bound in `ker π`**, since `A` and `B` are acyclic. -/
lemma kerBoundary (hA : A.Acyclic) (hB : B.Acyclic) : ∀ m (z : K.S (m + 1) →₀ ℤ),
    proj A B hAB m (K.d m z) = 0 →
      ∃ y, proj A B hAB (m + 1) y = 0 ∧ K.d m y = K.d m z := by
  classical
  intro m z hz
  match m with
  | 0 => exact ⟨0, map_zero _, by simp⟩
  | 1 =>
    rw [proj1_eq] at hz
    exact ⟨0, map_zero _, by rw [map_zero, hz]⟩
  | 2 =>
    set c := K.d 2 z with hc
    let cA := c.filter (· ∈ A.V)
    have hcA : cA ∈ supported ℤ ℤ A.V := by
      rw [mem_supported']; intro v hv; exact filter_apply_neg _ _ hv
    have hcB : c - cA ∈ supported ℤ ℤ B.V := by
      rw [mem_supported']; intro v hv
      rw [Finsupp.sub_apply]
      by_cases hvA : v ∈ A.V
      · rw [show cA v = c v from filter_apply_pos _ _ hvA, sub_self]
      · rw [show cA v = 0 from filter_apply_neg _ _ hvA, sub_zero,
          ← proj2_inl A B hAB c ⟨v, hvA, hv⟩, hz, Finsupp.zero_apply]
    have haugA : CDCompact.Tree.aug cA = 0 := by
      rw [← proj2_inr_false A B hAB c, hz, Finsupp.zero_apply]
    have haug : CDCompact.Tree.aug c = 0 := CDCompact.Tree.aug_bd _
    obtain ⟨yA, hyA, hdA⟩ := hA 1 cA hcA (by rw [d_one_apply, haugA, single_zero])
    obtain ⟨yB, hyB, hdB⟩ := hB 1 (c - cA) hcB
      (by rw [d_one_apply, map_sub, haug, haugA, sub_zero, single_zero])
    refine ⟨yA + yB, ?_, ?_⟩
    · rw [map_add]
      have kill : ∀ C : K.Sub, (∀ e ∈ C.E, ¬ (e ∉ A.E ∧ e ∉ B.E)) →
          ∀ y ∈ supported ℤ ℤ C.E, proj A B hAB 3 y = 0 := fun C hC y hy => by
        have := map_mem_of_supported (proj A B hAB 3) (N := ⊥)
          (fun e he => by rw [proj3_single_of_not A B hAB e (hC e he)]; exact zero_mem _) y hy
        rwa [Submodule.mem_bot] at this
      rw [kill A (fun e he h => h.1 he) yA hyA, kill B (fun e he h => h.2 he) yB hyB, add_zero]
    · rw [map_add, hdA, hdB, add_sub_cancel]
  | 3 =>
    set c := K.d 3 z with hc
    let cA := c.filter (· ∈ A.E)
    have hcA : cA ∈ supported ℤ ℤ A.E := by
      rw [mem_supported']; intro e he; exact filter_apply_neg _ _ he
    have hcB : c - cA ∈ supported ℤ ℤ B.E := by
      rw [mem_supported']; intro e he
      rw [Finsupp.sub_apply]
      by_cases heA : e ∈ A.E
      · rw [show cA e = c e from filter_apply_pos _ _ heA, sub_self]
      · rw [show cA e = 0 from filter_apply_neg _ _ heA, sub_zero,
          ← proj3_apply A B hAB c ⟨e, heA, he⟩, hz, Finsupp.zero_apply]
    have hdd : K.d 2 c = 0 := K.dd 2 z
    have hdA0 : K.d 2 cA = 0 := by
      have h1 := d2_mem A cA hcA
      have h2 : K.d 2 cA ∈ supported ℤ ℤ B.V := by
        have := neg_mem (d2_mem B _ hcB)
        rwa [map_sub, hdd, zero_sub, neg_neg] at this
      exact (Submodule.disjoint_def.mp (disjoint_supported_supported hAB)) _ h1 h2
    obtain ⟨yA, hyA, hdA⟩ := hA 2 cA hcA hdA0
    obtain ⟨yB, hyB, hdB⟩ := hB 2 (c - cA) hcB (by rw [map_sub, hdd, hdA0, sub_zero])
    refine ⟨yA + yB, ?_, ?_⟩
    · rw [map_add]
      have kill : ∀ C : K.Sub, (∀ σ ∈ C.F, ¬ (σ ∉ A.F ∧ σ ∉ B.F)) →
          ∀ y ∈ supported ℤ ℤ C.F, proj A B hAB 4 y = 0 := fun C hC y hy => by
        have := map_mem_of_supported (proj A B hAB 4) (N := ⊥)
          (fun σ hσ => by rw [proj4_single_of_not A B hAB σ (hC σ hσ)]; exact zero_mem _) y hy
        rwa [Submodule.mem_bot] at this
      rw [kill A (fun σ hσ h => h.1 hσ) yA hyA, kill B (fun σ hσ h => h.2 hσ) yB hyB, add_zero]
    · rw [map_add, hdA, hdB, add_sub_cancel]
  | _ + 4 => exact ⟨0, map_zero _, by simp⟩

/-- **Collapsing acyclic subcomplexes keeps acyclicity.** -/
theorem acyclic_collapse (hK : K.Acyclic) (hA : A.Acyclic) (hB : B.Acyclic) :
    (K.collapse A B hAB).Acyclic := by
  obtain ⟨a, ha⟩ := hA.nonempty
  obtain ⟨b, hb⟩ := hB.nonempty
  intro m z' _ hz'
  obtain ⟨z, rfl⟩ := proj_surj A B hAB ha hb (m + 1) z'
  have h1 : proj A B hAB m (K.d m z) = 0 := by rw [← proj_comm]; exact hz'
  obtain ⟨y, hy, hdy⟩ := kerBoundary A B hAB hA hB m z h1
  obtain ⟨w, -, hw⟩ := hK m (z - y) Submodule.mem_top (by
    change K.d m (z - y) = 0
    rw [map_sub, hdy, sub_self])
  refine ⟨proj A B hAB (m + 2) w, Submodule.mem_top, ?_⟩
  change (K.collapse A B hAB).d (m + 1) _ = _
  rw [proj_comm]
  rw [hw, map_sub, hy, sub_zero]

end CombComplex

end CDCompact.Comb
