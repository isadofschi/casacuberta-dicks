/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.Figures.Sliding

/-!
# Reorienting a `G`-invariant set of edges

For a `G`-invariant predicate `P` on the edges of a combinatorial `G`-complex `K`
(`ReorientData`), `R.reorient` swaps `src`/`tgt` on the edges satisfying `P` and flips the
Boolean of each step `(e, b)` with `P e` in every attaching walk. Cells and actions are literally
those of `K`.

The chain map `e ↦ -e` on `P` (the identity elsewhere) is an involutive chain isomorphism which
preserves the `L`-fixed chains for every `L`, so `FixExact L`, `Acyclic` and `HUniv F` are
unchanged (`fixExact_reorient_iff`, `acyclic_reorient_iff`, `hUniv_reorient_iff`); stabilizers and
`orbTypeCount` are unchanged by definition.

Used to put the moving end of a slid edge at its source (`Sliding` moves sources only).

## Source

Auxiliary to this formalization: reorientation of edge orbits, needed because the slides of
[SC25, Lemma 3.9] move only the source of an edge.
-/

open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-- **Data for reorienting** the edges satisfying a `G`-invariant predicate `P`. -/
structure ReorientData (K : CombComplex G) where
  P : K.E → Prop
  smul_iff : ∀ (g : G) (e : K.E), P (g • e) ↔ P e

namespace ReorientData

variable {K : CombComplex G} (R : K.ReorientData)

open Classical in
/-- New sources. -/
noncomputable def src' (e : K.E) : K.V := if R.P e then K.tgt e else K.src e

open Classical in
/-- New targets. -/
noncomputable def tgt' (e : K.E) : K.V := if R.P e then K.src e else K.tgt e

open Classical in
/-- Reoriented step. -/
noncomputable def rs (p : K.E × Bool) : K.E × Bool := if R.P p.1 then (p.1, !p.2) else p

lemma src'_smul (g : G) (e : K.E) : R.src' (g • e) = g • R.src' e := by
  unfold src'
  by_cases h : R.P e
  · rw [ite_eq_left ((R.smul_iff g e).mpr h), ite_eq_left h, K.smul_tgt]
  · rw [ite_eq_right (mt (R.smul_iff g e).mp h), ite_eq_right h, K.smul_src]

lemma tgt'_smul (g : G) (e : K.E) : R.tgt' (g • e) = g • R.tgt' e := by
  unfold tgt'
  by_cases h : R.P e
  · rw [ite_eq_left ((R.smul_iff g e).mpr h), ite_eq_left h, K.smul_src]
  · rw [ite_eq_right (mt (R.smul_iff g e).mp h), ite_eq_right h, K.smul_tgt]

lemma src'_of_not {e : K.E} (h : ¬ R.P e) : R.src' e = K.src e := by
  unfold src'; rw [ite_eq_right h]

lemma tgt'_of_not {e : K.E} (h : ¬ R.P e) : R.tgt' e = K.tgt e := by
  unfold tgt'; rw [ite_eq_right h]

lemma src'_of {e : K.E} (h : R.P e) : R.src' e = K.tgt e := by
  unfold src'; rw [ite_eq_left h]

lemma tgt'_of {e : K.E} (h : R.P e) : R.tgt' e = K.src e := by
  unfold tgt'; rw [ite_eq_left h]

lemma stStart_rs (p : K.E × Bool) : stStart R.src' R.tgt' (R.rs p) = stStart K.src K.tgt p := by
  rcases p with ⟨e, b⟩
  unfold rs src' tgt'
  by_cases h : R.P e <;> cases b <;> simp [h, stStart]

lemma stEnd_rs (p : K.E × Bool) : stEnd R.src' R.tgt' (R.rs p) = stEnd K.src K.tgt p := by
  rcases p with ⟨e, b⟩
  unfold rs src' tgt'
  by_cases h : R.P e <;> cases b <;> simp [h, stEnd]

lemma walk_map : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l →
    IsWalk R.src' R.tgt' x (l.map R.rs) ∧
      walkEnd R.src' R.tgt' x (l.map R.rs) = walkEnd K.src K.tgt x l
  | x, [], _ => ⟨trivial, rfl⟩
  | _, p :: l, ⟨rfl, h2⟩ => by
    have ih := walk_map _ l h2
    refine ⟨⟨R.stStart_rs p, ?_⟩, ?_⟩
    · show IsWalk R.src' R.tgt' (stEnd R.src' R.tgt' (R.rs p)) _
      rw [R.stEnd_rs]; exact ih.1
    · show walkEnd R.src' R.tgt' (stEnd R.src' R.tgt' (R.rs p)) _ = _
      rw [R.stEnd_rs]; exact ih.2

lemma rs_smul (g : G) (p : K.E × Bool) :
    R.rs (g • p.1, p.2) = (g • (R.rs p).1, (R.rs p).2) := by
  rcases p with ⟨e, b⟩
  unfold rs
  by_cases h : R.P e
  · rw [ite_eq_left ((R.smul_iff g e).mpr h), ite_eq_left h]
  · rw [ite_eq_right (mt (R.smul_iff g e).mp h), ite_eq_right h]

/-- **The reoriented complex.** Same cells and actions; `src`/`tgt` swapped on `P`. -/
@[reducible] noncomputable def reorient : CombComplex G where
  V := K.V
  E := K.E
  F := K.F
  actV := K.actV
  actE := K.actE
  actF := K.actF
  src := R.src'
  tgt := R.tgt'
  smul_src := R.src'_smul
  smul_tgt := R.tgt'_smul
  base := K.base
  walk σ := (K.walk σ).map R.rs
  isWalk σ := (R.walk_map _ _ (K.isWalk σ)).1
  closed σ := by rw [(R.walk_map _ _ (K.isWalk σ)).2, K.closed]
  smul_base := K.smul_base
  smul_walk g σ := by
    show (K.walk (g • σ)).map R.rs = _
    rw [K.smul_walk, List.map_map, List.map_map]
    congr 1
    funext p
    exact R.rs_smul g p

lemma reorient_src (e : K.E) : R.reorient.src e = R.src' e := rfl
lemma reorient_tgt (e : K.E) : R.reorient.tgt e = R.tgt' e := rfl

/-! ### Cells, actions and stabilizers are unchanged -/

instance [Finite K.V] : Finite R.reorient.V := ‹Finite K.V›
instance [Finite K.E] : Finite R.reorient.E := ‹Finite K.E›
instance [Finite K.F] : Finite R.reorient.F := ‹Finite K.F›

lemma allStabD_reorient_iff (Q : ℕ → Subgroup G → Prop) :
    AllStabD R.reorient Q ↔ AllStabD K Q := by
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

lemma orbTypeCount_reorient (H : Subgroup G) :
    ∀ n, orbTypeCount R.reorient.perm H n = orbTypeCount K.perm H n
  | 0 => by unfold orbTypeCount; rfl
  | 1 => by unfold orbTypeCount; rfl
  | 2 => by unfold orbTypeCount; rfl
  | _ + 3 => by unfold orbTypeCount; rfl

lemma fixOf_reorient (L : Set G) : ∀ n, R.reorient.perm.FixOf L n = K.perm.FixOf L n
  | 0 => by unfold PermComplex.FixOf; rfl
  | 1 => by unfold PermComplex.FixOf; rfl
  | 2 => by unfold PermComplex.FixOf; rfl
  | 3 => by unfold PermComplex.FixOf; rfl
  | 4 => by unfold PermComplex.FixOf; rfl
  | _ + 5 => by unfold PermComplex.FixOf; rfl

lemma isFCx_reorient_iff (F : Set (Subgroup G)) :
    R.reorient.perm.IsFCx F ↔ K.perm.IsFCx F := by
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

/-! ### The chain isomorphism `e ↦ ± e` -/

open Classical in
/-- The sign change on one edge. -/
noncomputable def sgnc (e : K.E) : K.E →₀ ℤ := if R.P e then -single e 1 else single e 1

/-- The (involutive) sign change on `1`-chains. -/
noncomputable def sgn : (K.E →₀ ℤ) →ₗ[ℤ] (K.E →₀ ℤ) := linearCombination ℤ R.sgnc

lemma sgn_single (e : K.E) (c : ℤ) : R.sgn (single e c) = c • R.sgnc e := by
  rw [sgn, linearCombination_single]

lemma sgn_single_of {e : K.E} (h : R.P e) (c : ℤ) : R.sgn (single e c) = -single e c := by
  rw [sgn_single, sgnc, ite_eq_left h, smul_neg, smul_single, smul_eq_mul, mul_one]

lemma sgn_single_of_not {e : K.E} (h : ¬ R.P e) (c : ℤ) : R.sgn (single e c) = single e c := by
  rw [sgn_single, sgnc, ite_eq_right h, smul_single, smul_eq_mul, mul_one]

lemma sgn_sgn (z : K.E →₀ ℤ) : R.sgn (R.sgn z) = z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | single e c =>
    by_cases h : R.P e
    · rw [R.sgn_single_of h, map_neg, R.sgn_single_of h, neg_neg]
    · rw [R.sgn_single_of_not h, R.sgn_single_of_not h]

lemma sgn_walkChain : ∀ l : List (K.E × Bool), R.sgn (walkChain (l.map R.rs)) = walkChain l
  | [] => by simp [walkChain]
  | (e, b) :: l => by
    have ih := sgn_walkChain l
    simp only [List.map_cons, walkChain, map_add, ih]
    congr 1
    unfold rs
    by_cases h : R.P e
    · rw [ite_eq_left h]
      cases b
      · simp [R.sgn_single_of h]
      · simp [R.sgn_single_of h]
    · rw [ite_eq_right h]
      cases b
      · simp [R.sgn_single_of_not h]
      · simp [R.sgn_single_of_not h]

/-- `φ : C(reorient) → C(K)`: `sgn` on edges, the identity elsewhere. -/
noncomputable def φ : ∀ n, (R.reorient.perm.S n →₀ ℤ) →ₗ[ℤ] (K.perm.S n →₀ ℤ)
  | 0 => LinearMap.id
  | 1 => LinearMap.id
  | 2 => LinearMap.id
  | 3 => (R.sgn : (K.E →₀ ℤ) →ₗ[ℤ] (K.E →₀ ℤ))
  | 4 => LinearMap.id
  | _ + 5 => LinearMap.id

/-- `ψ : C(K) → C(reorient)`: `sgn` on edges, the identity elsewhere. -/
noncomputable def ψ : ∀ n, (K.perm.S n →₀ ℤ) →ₗ[ℤ] (R.reorient.perm.S n →₀ ℤ)
  | 0 => LinearMap.id
  | 1 => LinearMap.id
  | 2 => LinearMap.id
  | 3 => (R.sgn : (K.E →₀ ℤ) →ₗ[ℤ] (K.E →₀ ℤ))
  | 4 => LinearMap.id
  | _ + 5 => LinearMap.id

lemma ψφ : ∀ n x, R.ψ n (R.φ n x) = x
  | 0, _ => rfl
  | 1, _ => rfl
  | 2, _ => rfl
  | 3, x => R.sgn_sgn x
  | 4, _ => rfl
  | _ + 5, _ => rfl

lemma φψ : ∀ n x, R.φ n (R.ψ n x) = x
  | 0, _ => rfl
  | 1, _ => rfl
  | 2, _ => rfl
  | 3, x => R.sgn_sgn x
  | 4, _ => rfl
  | _ + 5, _ => rfl

/-- **`φ` is a chain map.** -/
lemma φ_comm : ∀ n (x : R.reorient.perm.S (n + 1) →₀ ℤ),
    K.perm.d n (R.φ (n + 1) x) = R.φ n (R.reorient.perm.d n x)
  | 0, _ => by simp
  | 1, _ => rfl
  | 2, x => by
    change CDCompact.Tree.bd K.src K.tgt (R.sgn x) = CDCompact.Tree.bd R.src' R.tgt' x
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add, ha, hb, map_add]
    | single e c =>
      by_cases h : R.P e
      · rw [R.sgn_single_of h, map_neg, CDCompact.Tree.bd_single, CDCompact.Tree.bd_single,
          R.src'_of h, R.tgt'_of h, ← smul_neg, neg_sub]
      · rw [R.sgn_single_of_not h, CDCompact.Tree.bd_single, CDCompact.Tree.bd_single,
          R.src'_of_not h, R.tgt'_of_not h]
  | 3, x => by
    change K.d 3 x = R.sgn (R.reorient.d 3 x)
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, ha, hb, map_add, map_add]
    | single σ c =>
      rw [K.d_three_single, R.reorient.d_three_single, map_zsmul]
      exact congrArg (c • ·) (R.sgn_walkChain (K.walk σ)).symm
  | _ + 4, _ => by simp

lemma sgn_mem (L : Set G) (z : K.E →₀ ℤ) (hz : z ∈ supported ℤ ℤ (K.perm.FixOf L 3)) :
    R.sgn z ∈ supported ℤ ℤ (K.perm.FixOf L 3) := by
  refine Smith.map_mem_of_supported R.sgn _ (fun y hy => ?_) z hz
  by_cases h : R.P y
  · rw [R.sgn_single_of h]; exact neg_mem (single_mem_supported ℤ _ hy)
  · rw [R.sgn_single_of_not h]; exact single_mem_supported ℤ _ hy

lemma φ_mem (L : Set G) : ∀ n x, x ∈ supported ℤ ℤ (R.reorient.perm.FixOf L n) →
    R.φ n x ∈ supported ℤ ℤ (K.perm.FixOf L n)
  | 0, _, h => by rw [R.fixOf_reorient L 0] at h; exact h
  | 1, _, h => by rw [R.fixOf_reorient L 1] at h; exact h
  | 2, _, h => by rw [R.fixOf_reorient L 2] at h; exact h
  | 3, x, h => by rw [R.fixOf_reorient L 3] at h; exact R.sgn_mem L x h
  | 4, _, h => by rw [R.fixOf_reorient L 4] at h; exact h
  | n + 5, _, h => by rw [R.fixOf_reorient L (n + 5)] at h; exact h

lemma ψ_mem (L : Set G) : ∀ n x, x ∈ supported ℤ ℤ (K.perm.FixOf L n) →
    R.ψ n x ∈ supported ℤ ℤ (R.reorient.perm.FixOf L n)
  | 0, _, h => by rw [R.fixOf_reorient L 0]; exact h
  | 1, _, h => by rw [R.fixOf_reorient L 1]; exact h
  | 2, _, h => by rw [R.fixOf_reorient L 2]; exact h
  | 3, x, h => by rw [R.fixOf_reorient L 3]; exact R.sgn_mem L x h
  | 4, _, h => by rw [R.fixOf_reorient L 4]; exact h
  | n + 5, _, h => by rw [R.fixOf_reorient L (n + 5)]; exact h

/-- **The fixed subcomplexes stay exact.** -/
theorem fixExact_reorient_iff (L : Set G) : R.reorient.perm.FixExact L ↔ K.perm.FixExact L :=
  forall_congr' fun m => ChainComplex.exactAt_iff_of_inverse R.φ R.ψ R.ψφ R.φψ R.φ_comm (R.φ_mem L)
    (R.ψ_mem L) m

/-- **Acyclicity is unchanged.** -/
theorem acyclic_reorient_iff : R.reorient.Acyclic ↔ K.Acyclic :=
  forall_congr' fun m => ChainComplex.exactAt_iff_of_inverse R.φ R.ψ R.ψφ R.φψ R.φ_comm
    (fun _ _ _ => Submodule.mem_top) (fun _ _ _ => Submodule.mem_top) m

/-- **H-universality is unchanged.** -/
theorem hUniv_reorient_iff (F : Set (Subgroup G)) :
    R.reorient.perm.HUniv F ↔ K.perm.HUniv F :=
  and_congr (R.isFCx_reorient_iff F) (forall₂_congr fun _ _ => R.fixExact_reorient_iff _)

end ReorientData

end CDCompact.Comb.CombComplex
