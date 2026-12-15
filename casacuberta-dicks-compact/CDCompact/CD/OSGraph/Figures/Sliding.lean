/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Examples.OSGraphOf
import CDCompact.CD.OSGraph.Defs
import CDCompact.Shared.AlgebraicTopology.Smith.Reorient
import CDCompact.Shared.Algebra.ChainComplex.Exact

/-!
# Sliding 1-cells ([SC25, Lemma 3.9]), combinatorial form

Let `K` be a combinatorial `G`-2-complex, `e' : v → w` an edge and `s` a signed edge from `u` to
`v` (`stEnd s = src e'`), in a different orbit, with `G_{e'} ≤ G_{s}` (`SlideData`). The
**slide** `D.slide` replaces the orbit `G e'` by a new orbit `G e''` with `e'' : u → w`; every
occurrence of `g e'` in an attaching walk is replaced by `g (s⁻¹) · g e''` (and by the reverse
`g e''⁻¹ · g s` when `e'` is traversed backwards).

**Model.** As a `G`-set, `(E ∖ G e') ⊔ G/G_{e'} ≅ E` (via `g e'' ↦ g e'`), so we keep the edge
set `K.E` and only move the source of the edges of the orbit `G e'`: in `D.slide`, the edge
`g • e'` runs from `g • u` to `g • w` (`slide_src_smul_e`). Hence vertices, edges, 2-cells and all
actions are literally those of `K`, and:

* (a) finiteness, (c) `HasFixedVertex`, (d) all stabilizers, (f) `orbTypeCount` in every degree
  are unchanged by definition (`orbTypeCount_slide`, `allStabD_slide_iff`, ...);
* (b), (e) **chain level**: `φ : C(slide) → C(K)`, identity except on edges, where
  `g e'' ↦ g e' ± g s` (`φ = 1 + T`, `T² = 0`, inverse `1 - T`), is a chain isomorphism which maps
  the `L`-fixed chains onto the `L`-fixed chains for every `L ⊆ G` (since `G_{e'} ≤ G_s`). Hence
  `FixExact L`, `Acyclic` and `HUniv F` are unchanged (`fixExact_slide_iff`, `acyclic_slide_iff`,
  `hUniv_slide_iff`).
* `isOSGraph_oneSkel_slide`: the hypotheses of `isOSGraph_oneSkel` pass to the slide, so its
  `1`-skeleton is again an OS graph.
* The topological form ([SC25, Lemma 3.9] as a `G`-homotopy equivalence of realizations) is not
  formalized.

## Source

[SC25, Lemma 3.9], combinatorial form.
-/

open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain

namespace CDCompact.Comb

namespace CombComplex

variable {G : Type} [Group G]

/-! ### Sliding data -/

/-- **Data for sliding the edge `e : v → w` along the signed edge `s : u → v`** ([SC25, Lemma 3.9]):
`s` ends at the source of `e`, lies in a different orbit, and `G_e ≤ G_s`. -/
structure SlideData (K : CombComplex G) where
  /-- The edge that slides (`e'` in [SC25]). -/
  e : K.E
  /-- The signed edge along which it slides, from `u` to `v = src e`. -/
  s : K.E × Bool
  hs : stEnd K.src K.tgt s = K.src e
  stab_le : stabilizer G e ≤ stabilizer G s.1
  not_orbit : ∀ g : G, g • e ≠ s.1

namespace SlideData

variable {K : CombComplex G} (D : K.SlideData)

/-- `x` lies in the orbit of the sliding edge. -/
def InO (x : K.E) : Prop := ∃ g : G, g • D.e = x

lemma inO_smul_iff (g : G) (x : K.E) : D.InO (g • x) ↔ D.InO x :=
  ⟨fun ⟨k, hk⟩ => ⟨g⁻¹ * k, by rw [mul_smul, hk, inv_smul_smul]⟩,
    fun ⟨k, hk⟩ => ⟨g * k, by rw [mul_smul, hk]⟩⟩

lemma inO_e : D.InO D.e := ⟨1, one_smul G _⟩

lemma not_inO_s : ¬ D.InO D.s.1 := fun ⟨g, hg⟩ => D.not_orbit g hg

open Classical in
/-- A group element carrying `e` to `x` (if `x` is in its orbit). -/
noncomputable def rep (x : K.E) : G := if h : D.InO x then h.choose else 1

lemma rep_spec {x : K.E} (h : D.InO x) : D.rep x • D.e = x := by
  rw [rep, dite_eq_left h]; exact h.choose_spec

/-- Well-definedness: `G_e ≤ G_s`. -/
lemma smul_s_eq {g₁ g₂ : G} (h : g₁ • D.e = g₂ • D.e) : g₁ • D.s.1 = g₂ • D.s.1 := by
  have hm : g₂⁻¹ * g₁ ∈ stabilizer G D.e := by
    rw [mem_stabilizer_iff, mul_smul, h, inv_smul_smul]
  have := mem_stabilizer_iff.mp (D.stab_le hm)
  rw [mul_smul] at this
  calc g₁ • D.s.1 = g₂ • (g₂⁻¹ • g₁ • D.s.1) := by rw [smul_inv_smul]
    _ = g₂ • D.s.1 := by rw [this]

lemma smul_stStart_eq {g₁ g₂ : G} (h : g₁ • D.e = g₂ • D.e) :
    g₁ • stStart K.src K.tgt D.s = g₂ • stStart K.src K.tgt D.s := by
  rw [← stStart_smul, ← stStart_smul, D.smul_s_eq h]

lemma rep_smul_e (g : G) {x : K.E} (h : D.InO x) : D.rep (g • x) • D.e = (g * D.rep x) • D.e := by
  rw [D.rep_spec ((D.inO_smul_iff g x).mpr h), mul_smul, D.rep_spec h]

/-- The partner `g • s` of the edge `x = g • e`. -/
noncomputable def par (x : K.E) : K.E := D.rep x • D.s.1

lemma par_smul (g : G) {x : K.E} (h : D.InO x) : D.par (g • x) = g • D.par x := by
  unfold par; rw [D.smul_s_eq (D.rep_smul_e g h), mul_smul]

lemma not_inO_par (x : K.E) : ¬ D.InO (D.par x) := by
  rw [par, D.inO_smul_iff]; exact D.not_inO_s

open Classical in
/-- The new sources: `g • e` now starts at `g • u`. -/
noncomputable def src' (x : K.E) : K.V :=
  if D.InO x then D.rep x • stStart K.src K.tgt D.s else K.src x

lemma src'_of_not {x : K.E} (h : ¬ D.InO x) : D.src' x = K.src x := by
  unfold src'; rw [ite_eq_right h]

lemma src'_of_inO {x : K.E} (h : D.InO x) : D.src' x = D.rep x • stStart K.src K.tgt D.s := by
  unfold src'; rw [ite_eq_left h]

lemma src'_smul (g : G) (x : K.E) : D.src' (g • x) = g • D.src' x := by
  by_cases h : D.InO x
  · rw [D.src'_of_inO ((D.inO_smul_iff g x).mpr h), D.src'_of_inO h,
      D.smul_stStart_eq (D.rep_smul_e g h), mul_smul]
  · rw [D.src'_of_not (mt (D.inO_smul_iff g x).mp h), D.src'_of_not h, K.smul_src]

lemma src_of_inO {x : K.E} (h : D.InO x) : K.src x = D.rep x • stEnd K.src K.tgt D.s := by
  rw [D.hs, ← K.smul_src, D.rep_spec h]

/-! ### Walk substitution -/

open Classical in
/-- The image of a step: `g e ↦ (g s)⁻¹ · g e''`, `(g e)⁻¹ ↦ (g e'')⁻¹ · g s`. -/
noncomputable def step (p : K.E × Bool) : List (K.E × Bool) :=
  if D.InO p.1 then
    (if p.2 then [(D.par p.1, !D.s.2), (p.1, true)] else [(p.1, false), (D.par p.1, D.s.2)])
  else [p]

lemma step_of_not {y : K.E} (h : ¬ D.InO y) (b : Bool) : D.step (y, b) = [(y, b)] := by
  unfold step; rw [ite_eq_right h]

lemma step_true {y : K.E} (h : D.InO y) :
    D.step (y, true) = [(D.par y, !D.s.2), (y, true)] := by
  unfold step; rw [ite_eq_left h]; rfl

lemma step_false {y : K.E} (h : D.InO y) :
    D.step (y, false) = [(y, false), (D.par y, D.s.2)] := by
  unfold step; rw [ite_eq_left h]; rfl

/-- The substituted walk. -/
noncomputable def swalk (l : List (K.E × Bool)) : List (K.E × Bool) := l.flatMap D.step

lemma stStart'_of_not {y : K.E} (h : ¬ D.InO y) (b : Bool) :
    stStart D.src' K.tgt (y, b) = stStart K.src K.tgt (y, b) := by
  cases b <;> simp [stStart, D.src'_of_not h]

lemma stEnd'_of_not {y : K.E} (h : ¬ D.InO y) (b : Bool) :
    stEnd D.src' K.tgt (y, b) = stEnd K.src K.tgt (y, b) := by
  cases b <;> simp [stEnd, D.src'_of_not h]

lemma stStart_par (x : K.E) (b : Bool) :
    stStart K.src K.tgt (D.par x, b) = D.rep x • stStart K.src K.tgt (D.s.1, b) :=
  stStart_smul K (D.rep x) (D.s.1, b)

lemma stEnd_par (x : K.E) (b : Bool) :
    stEnd K.src K.tgt (D.par x, b) = D.rep x • stEnd K.src K.tgt (D.s.1, b) :=
  stEnd_smul K (D.rep x) (D.s.1, b)

lemma stStart_par_s (x : K.E) :
    stStart K.src K.tgt (D.par x, D.s.2) = D.rep x • stStart K.src K.tgt D.s :=
  stStart_smul K (D.rep x) D.s

lemma stEnd_par_s (x : K.E) :
    stEnd K.src K.tgt (D.par x, D.s.2) = D.rep x • stEnd K.src K.tgt D.s :=
  stEnd_smul K (D.rep x) D.s

lemma stStart_flip_s : stStart K.src K.tgt (D.s.1, !D.s.2) = stEnd K.src K.tgt D.s :=
  stStart_flip (src := K.src) (tgt := K.tgt) D.s

lemma stEnd_flip_s : stEnd K.src K.tgt (D.s.1, !D.s.2) = stStart K.src K.tgt D.s :=
  stEnd_flip (src := K.src) (tgt := K.tgt) D.s

lemma step_walk (p : K.E × Bool) :
    IsWalk D.src' K.tgt (stStart K.src K.tgt p) (D.step p) ∧
      walkEnd D.src' K.tgt (stStart K.src K.tgt p) (D.step p) = stEnd K.src K.tgt p := by
  rcases p with ⟨y, b⟩
  by_cases h : D.InO y
  · have hp := D.not_inO_par y
    cases b
    · rw [D.step_false h]
      refine ⟨⟨rfl, ?_, trivial⟩, ?_⟩
      · show stStart D.src' K.tgt (D.par y, D.s.2) = D.src' y
        rw [D.stStart'_of_not hp, D.stStart_par, D.src'_of_inO h]
      · show stEnd D.src' K.tgt (D.par y, D.s.2) = K.src y
        rw [D.stEnd'_of_not hp, D.stEnd_par, D.src_of_inO h]
    · rw [D.step_true h]
      refine ⟨⟨?_, ?_, trivial⟩, ?_⟩
      · show stStart D.src' K.tgt (D.par y, !D.s.2) = K.src y
        rw [D.stStart'_of_not hp, D.stStart_par, D.stStart_flip_s, D.src_of_inO h]
      · show D.src' y = stEnd D.src' K.tgt (D.par y, !D.s.2)
        rw [D.stEnd'_of_not hp, D.stEnd_par, D.stEnd_flip_s, D.src'_of_inO h]
      · rfl
  · rw [D.step_of_not h]
    exact ⟨⟨(D.stStart'_of_not h b), trivial⟩, D.stEnd'_of_not h b⟩

lemma walk_swalk : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l →
    IsWalk D.src' K.tgt x (D.swalk l) ∧
      walkEnd D.src' K.tgt x (D.swalk l) = walkEnd K.src K.tgt x l
  | x, [], _ => ⟨trivial, rfl⟩
  | _, p :: l, ⟨rfl, h2⟩ => by
    have ih := walk_swalk _ l h2
    have hs := D.step_walk p
    simp only [swalk, List.flatMap_cons] at ih ⊢
    rw [isWalk_append, walkEnd_append, hs.2]
    exact ⟨⟨hs.1, ih.1⟩, ih.2⟩

lemma step_smul (g : G) (p : K.E × Bool) :
    D.step (g • p.1, p.2) = (D.step p).map fun q => (g • q.1, q.2) := by
  rcases p with ⟨y, b⟩
  by_cases h : D.InO y
  · have h' := (D.inO_smul_iff g y).mpr h
    cases b
    · rw [D.step_false h', D.step_false h, D.par_smul g h]; rfl
    · rw [D.step_true h', D.step_true h, D.par_smul g h]; rfl
  · rw [D.step_of_not (mt (D.inO_smul_iff g y).mp h), D.step_of_not h]; rfl

lemma swalk_smul (g : G) (l : List (K.E × Bool)) :
    D.swalk (l.map fun p => (g • p.1, p.2)) = (D.swalk l).map fun p => (g • p.1, p.2) := by
  simp only [swalk, List.flatMap_map, List.map_flatMap]
  congr 1
  funext p
  exact D.step_smul g p

/-- **The slide** ([SC25, Lemma 3.9]). Same cells and actions; the edge `g • e` now runs from
`g • u` to `g • w`; attaching walks are substituted by `step`. -/
@[reducible] noncomputable def slide : CombComplex G where
  V := K.V
  E := K.E
  F := K.F
  actV := K.actV
  actE := K.actE
  actF := K.actF
  src := D.src'
  tgt := K.tgt
  smul_src := D.src'_smul
  smul_tgt := K.smul_tgt
  base := K.base
  walk σ := D.swalk (K.walk σ)
  isWalk σ := (D.walk_swalk _ _ (K.isWalk σ)).1
  closed σ := by rw [(D.walk_swalk _ _ (K.isWalk σ)).2, K.closed]
  smul_base := K.smul_base
  smul_walk g σ := by
    show D.swalk (K.walk (g • σ)) = _
    rw [K.smul_walk, D.swalk_smul]

/-- The new orbit: `g • e''` runs from `g • u` to `g • w`. -/
lemma slide_src_smul_e (g : G) :
    D.slide.src (g • D.e) = g • stStart K.src K.tgt D.s := by
  show D.src' (g • D.e) = _
  rw [D.src'_smul, D.src'_of_inO D.inO_e, D.smul_stStart_eq (g₁ := D.rep D.e) (g₂ := 1)
    (by rw [D.rep_spec D.inO_e, one_smul]), one_smul]

lemma slide_tgt (x : K.E) : D.slide.tgt x = K.tgt x := rfl

lemma slide_src_of_not {x : K.E} (h : ¬ D.InO x) : D.slide.src x = K.src x := D.src'_of_not h

/-! ### (a), (c), (d), (f): cells, actions and stabilizers are unchanged -/

instance [Finite K.V] : Finite D.slide.V := ‹Finite K.V›
instance [Finite K.E] : Finite D.slide.E := ‹Finite K.E›
instance [Finite K.F] : Finite D.slide.F := ‹Finite K.F›

lemma hasFixedVertex_slide_iff : D.slide.HasFixedVertex ↔ K.HasFixedVertex := Iff.rfl

lemma stabilizer_slide_E (x : K.E) :
    stabilizer G (show D.slide.E from x) = stabilizer G x := rfl

lemma stabilizer_slide_F (σ : K.F) :
    stabilizer G (show D.slide.F from σ) = stabilizer G σ := rfl

lemma allStabD_slide_iff (R : ℕ → Subgroup G → Prop) : AllStabD D.slide R ↔ AllStabD K R := by
  constructor
  · intro h n s
    match n with
    | 0 => exact h 0 s
    | 1 => exact h 1 s
    | 2 => exact h 2 s
    | n + 3 => exact h (n + 3) s
  · intro h n s
    match n with
    | 0 => exact h 0 s
    | 1 => exact h 1 s
    | 2 => exact h 2 s
    | n + 3 => exact h (n + 3) s

lemma orbTypeCount_slide (H : Subgroup G) :
    ∀ n, orbTypeCount D.slide.perm H n = orbTypeCount K.perm H n
  | 0 => by unfold orbTypeCount; rfl
  | 1 => by unfold orbTypeCount; rfl
  | 2 => by unfold orbTypeCount; rfl
  | _ + 3 => by unfold orbTypeCount; rfl

/-- The fixed cells are unchanged. -/
lemma fixOf_slide (L : Set G) : ∀ n, D.slide.perm.FixOf L n = K.perm.FixOf L n
  | 0 => by unfold PermComplex.FixOf; rfl
  | 1 => by unfold PermComplex.FixOf; rfl
  | 2 => by unfold PermComplex.FixOf; rfl
  | 3 => by unfold PermComplex.FixOf; rfl
  | 4 => by unfold PermComplex.FixOf; rfl
  | _ + 5 => by unfold PermComplex.FixOf; rfl

lemma isFCx_slide_iff (F : Set (Subgroup G)) : D.slide.perm.IsFCx F ↔ K.perm.IsFCx F := by
  constructor
  · intro h n s
    match n with
    | 0 => exact h 0 s
    | 1 => exact h 1 s
    | 2 => exact h 2 s
    | n + 3 => exact h (n + 3) s
  · intro h n s
    match n with
    | 0 => exact h 0 s
    | 1 => exact h 1 s
    | 2 => exact h 2 s
    | n + 3 => exact h (n + 3) s

/-! ### (b), (e): the chain isomorphism `g e'' ↦ g e' ± g s` -/

open Classical in
/-- The correction on an edge: `x = g • e ↦ ±(g • s)`. -/
noncomputable def tcell (x : K.E) : K.E →₀ ℤ :=
  if D.InO x then walkChain [(D.par x, D.s.2)] else 0

/-- `T`, with `T² = 0`. -/
noncomputable def T : (K.E →₀ ℤ) →ₗ[ℤ] (K.E →₀ ℤ) := linearCombination ℤ D.tcell

lemma T_single (x : K.E) (c : ℤ) : D.T (single x c) = c • D.tcell x := by
  rw [T, linearCombination_single]

lemma T_of_not {x : K.E} (h : ¬ D.InO x) (c : ℤ) : D.T (single x c) = 0 := by
  rw [T_single, tcell, ite_eq_right h, smul_zero]

lemma T_of_inO {x : K.E} (h : D.InO x) : D.T (single x 1) = walkChain [(D.par x, D.s.2)] := by
  rw [T_single, tcell, ite_eq_left h, one_smul]

lemma walkChain_one (y : K.E) (b : Bool) :
    (walkChain [(y, b)] : K.E →₀ ℤ) = if b then single y 1 else -single y 1 := by
  simp [walkChain]

lemma T_walkChain_par (x : K.E) (b : Bool) : D.T (walkChain [(D.par x, b)]) = 0 := by
  rw [walkChain_one]
  cases b
  · simp [D.T_of_not (D.not_inO_par x)]
  · simp [D.T_of_not (D.not_inO_par x)]

lemma T_T (z : K.E →₀ ℤ) : D.T (D.T z) = 0 := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single x c =>
    rw [T_single, map_zsmul, tcell]
    split_ifs
    · rw [T_walkChain_par, smul_zero]
    · rw [map_zero, smul_zero]

/-- `φ : C(slide) → C(K)`: `1 + T` on edges, the identity elsewhere. -/
noncomputable def φ : ∀ n, (D.slide.perm.S n →₀ ℤ) →ₗ[ℤ] (K.perm.S n →₀ ℤ)
  | 0 => LinearMap.id
  | 1 => LinearMap.id
  | 2 => LinearMap.id
  | 3 => (LinearMap.id + D.T : (K.E →₀ ℤ) →ₗ[ℤ] (K.E →₀ ℤ))
  | 4 => LinearMap.id
  | _ + 5 => LinearMap.id

/-- `ψ : C(K) → C(slide)`: `1 - T` on edges, the identity elsewhere. -/
noncomputable def ψ : ∀ n, (K.perm.S n →₀ ℤ) →ₗ[ℤ] (D.slide.perm.S n →₀ ℤ)
  | 0 => LinearMap.id
  | 1 => LinearMap.id
  | 2 => LinearMap.id
  | 3 => (LinearMap.id - D.T : (K.E →₀ ℤ) →ₗ[ℤ] (K.E →₀ ℤ))
  | 4 => LinearMap.id
  | _ + 5 => LinearMap.id

lemma φ_three (z : K.E →₀ ℤ) : D.φ 3 z = z + D.T z := rfl
lemma ψ_three (z : K.E →₀ ℤ) : D.ψ 3 z = z - D.T z := rfl

lemma ψφ : ∀ n x, D.ψ n (D.φ n x) = x
  | 0, _ => rfl
  | 1, _ => rfl
  | 2, _ => rfl
  | 3, x => by
    show D.ψ 3 (D.φ 3 x) = x
    rw [φ_three, ψ_three, map_add, T_T, add_zero, add_sub_cancel_right]
  | 4, _ => rfl
  | _ + 5, _ => rfl

lemma φψ : ∀ n x, D.φ n (D.ψ n x) = x
  | 0, _ => rfl
  | 1, _ => rfl
  | 2, _ => rfl
  | 3, x => by
    show D.φ 3 (D.ψ 3 x) = x
    rw [φ_three, ψ_three, map_sub, T_T, sub_zero, sub_add_cancel]
  | 4, _ => rfl
  | _ + 5, _ => rfl

/-- `φ` on the substituted image of a step. -/
lemma φ_step (p : K.E × Bool) :
    walkChain (D.step p) + D.T (walkChain (D.step p)) = walkChain [p] := by
  rcases p with ⟨y, b⟩
  by_cases h : D.InO y
  · have hp := D.T_of_not (D.not_inO_par y)
    cases b
    · rw [D.step_false h]
      cases hb : D.s.2 <;>
        simp [walkChain, hp, D.T_of_inO h, hb, map_neg]
    · rw [D.step_true h]
      cases hb : D.s.2 <;>
        simp [walkChain, hp, D.T_of_inO h, hb, map_neg]
  · rw [D.step_of_not h]
    cases b <;> simp [walkChain, D.T_of_not h]

lemma φ_swalk : ∀ l : List (K.E × Bool),
    walkChain (D.swalk l) + D.T (walkChain (D.swalk l)) = walkChain l
  | [] => by simp [swalk, walkChain]
  | p :: l => by
    have ih := φ_swalk l
    have hp := D.φ_step p
    simp only [swalk, List.flatMap_cons] at ih ⊢
    rw [walkChain_append, map_add]
    have e : walkChain (p :: l) = walkChain [p] + walkChain l := by
      simp [walkChain]
    rw [e, ← hp, ← ih]
    abel

/-- **`φ` is a chain map.** -/
lemma φ_comm : ∀ n (x : D.slide.perm.S (n + 1) →₀ ℤ),
    K.perm.d n (D.φ (n + 1) x) = D.φ n (D.slide.perm.d n x)
  | 0, _ => by simp
  | 1, _ => rfl
  | 2, x => by
    change CDCompact.Tree.bd K.src K.tgt (x + D.T x) = CDCompact.Tree.bd D.src' K.tgt x
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb =>
      have := congrArg₂ (· + ·) ha hb
      simp only [map_add] at this ⊢
      rw [← this]
      abel
    | single y c =>
      rw [← smul_single_one, map_zsmul, ← smul_add, map_zsmul, map_zsmul]
      congr 1
      by_cases h : D.InO y
      · rw [D.T_of_inO h, map_add, K.bd_walkChain (stStart K.src K.tgt (D.par y, D.s.2))
          [(D.par y, D.s.2)] ⟨rfl, trivial⟩]
        simp only [CDCompact.Tree.bd_single, one_smul, walkEnd]
        rw [D.stEnd_par_s, D.stStart_par_s, ← D.src_of_inO h, ← D.src'_of_inO h]
        abel
      · rw [D.T_of_not h, add_zero]
        simp only [CDCompact.Tree.bd_single, D.src'_of_not h]
  | 3, x => by
    change K.d 3 x = D.slide.d 3 x + D.T (D.slide.d 3 x)
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, ha, hb, map_add, map_add]; abel
    | single σ c =>
      rw [K.d_three_single, D.slide.d_three_single, map_zsmul, ← smul_add]
      exact congrArg (c • ·) (D.φ_swalk (K.walk σ)).symm
  | _ + 4, _ => by simp

lemma T_mem (L : Set G) (z : K.E →₀ ℤ) (hz : z ∈ supported ℤ ℤ (K.perm.FixOf L 3)) :
    D.T z ∈ supported ℤ ℤ (K.perm.FixOf L 3) := by
  refine Smith.map_mem_of_supported D.T _ (fun y hy => ?_) z hz
  by_cases h : D.InO y
  · rw [D.T_of_inO h]
    refine supported_mono ?_ (K.mem_supported_walkChain [(D.par y, D.s.2)])
    rintro z ⟨b, hb⟩ k hk
    rw [List.mem_singleton] at hb
    obtain rfl := congrArg Prod.fst hb
    have hy' : k • y = y := hy k hk
    show k • D.par y = D.par y
    rw [← D.par_smul k h, hy']
  · rw [D.T_of_not h]; exact zero_mem _

lemma φ_mem (L : Set G) : ∀ n x, x ∈ supported ℤ ℤ (D.slide.perm.FixOf L n) →
    D.φ n x ∈ supported ℤ ℤ (K.perm.FixOf L n)
  | 0, _, h => by rw [D.fixOf_slide L 0] at h; exact h
  | 1, _, h => by rw [D.fixOf_slide L 1] at h; exact h
  | 2, _, h => by rw [D.fixOf_slide L 2] at h; exact h
  | 3, x, h => by rw [D.fixOf_slide L 3] at h; exact add_mem h (D.T_mem L x h)
  | 4, _, h => by rw [D.fixOf_slide L 4] at h; exact h
  | n + 5, _, h => by rw [D.fixOf_slide L (n + 5)] at h; exact h

lemma ψ_mem (L : Set G) : ∀ n x, x ∈ supported ℤ ℤ (K.perm.FixOf L n) →
    D.ψ n x ∈ supported ℤ ℤ (D.slide.perm.FixOf L n)
  | 0, _, h => by rw [D.fixOf_slide L 0]; exact h
  | 1, _, h => by rw [D.fixOf_slide L 1]; exact h
  | 2, _, h => by rw [D.fixOf_slide L 2]; exact h
  | 3, x, h => by rw [D.fixOf_slide L 3]; exact sub_mem h (D.T_mem L x h)
  | 4, _, h => by rw [D.fixOf_slide L 4]; exact h
  | n + 5, _, h => by rw [D.fixOf_slide L (n + 5)]; exact h

/-- **(e) The fixed subcomplexes stay exact**: `FixExact L` is unchanged for every `L ⊆ G`. -/
theorem fixExact_slide_iff (L : Set G) : D.slide.perm.FixExact L ↔ K.perm.FixExact L :=
  forall_congr' fun m => ChainComplex.exactAt_iff_of_inverse D.φ D.ψ D.ψφ D.φψ D.φ_comm (D.φ_mem L)
    (D.ψ_mem L) m

/-- **(b) Acyclicity is unchanged.** -/
theorem acyclic_slide_iff : D.slide.Acyclic ↔ K.Acyclic :=
  forall_congr' fun m => ChainComplex.exactAt_iff_of_inverse D.φ D.ψ D.ψφ D.φψ D.φ_comm
    (fun _ _ _ => Submodule.mem_top) (fun _ _ _ => Submodule.mem_top) m

/-- **H-universality is unchanged.** -/
theorem hUniv_slide_iff (F : Set (Subgroup G)) : D.slide.perm.HUniv F ↔ K.perm.HUniv F :=
  and_congr (D.isFCx_slide_iff F) (forall₂_congr fun _ _ => D.fixExact_slide_iff _)

end SlideData

end CombComplex

end CDCompact.Comb

namespace CDCompact.OSChain

open CDCompact.Comb.CombComplex

variable {G : Type} [Group G] [Finite G]

/-- **Sliding preserves the hypotheses of `isOSGraph_oneSkel`**, so the `1`-skeleton of the slide
is again an OS graph. -/
theorem isOSGraph_oneSkel_slide (hG : ¬ Group.IsSolvable G) (K : Comb.CombComplex G)
    (D : K.SlideData) [Finite K.V] [Finite K.E] [Finite K.F] (hU : K.perm.HUniv (SLV G))
    (hD : AllStabD K (R32s (SLV G)))
    (hM : ∀ M, IsMaxIn (SLV G) M → orbTypeCount K.perm M 0 = 1)
    (h2 : orbTypeCount K.perm ⊥ 2 = 1) :
    D.slide.perm.HUniv (SLV G) ∧ AllStabD D.slide (R32s (SLV G)) ∧
      (∀ M, IsMaxIn (SLV G) M → orbTypeCount D.slide.perm M 0 = 1) ∧
      orbTypeCount D.slide.perm ⊥ 2 = 1 ∧ IsOSGraph (oneSkel D.slide) := by
  have hU' := (D.hUniv_slide_iff _).mpr hU
  have hD' := (D.allStabD_slide_iff _).mpr hD
  have hM' : ∀ M, IsMaxIn (SLV G) M → orbTypeCount D.slide.perm M 0 = 1 :=
    fun M h => (D.orbTypeCount_slide M 0).trans (hM M h)
  have h2' : orbTypeCount D.slide.perm ⊥ 2 = 1 := (D.orbTypeCount_slide ⊥ 2).trans h2
  exact ⟨hU', hD', hM', h2', isOSGraph_oneSkel hG D.slide hU' hD' hM' h2'⟩

end CDCompact.OSChain
