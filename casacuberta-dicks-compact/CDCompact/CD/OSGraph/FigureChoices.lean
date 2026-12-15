/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Presentation.ToGGraph
import CDCompact.CD.OSGraph.Figures.Pattern
import CDCompact.CD.OSGraph.Figures.ConnectEven
import CDCompact.CD.OSGraph.Figures.ConnectOdd
import CDCompact.CD.OSGraph.Figures.ConnectSuzuki

/-!
# Brown's choices from an orbit pattern

* `ClassData K ι κ`: a classification of the vertices and edges of `K` into orbits indexed by
  `ι`, `κ` (each fibre one orbit), with every edge of class `k` running from class `s k` to class
  `t k`. `TreeData ι κ s t`: a spanning tree of the quotient multigraph (`par`, `depth`), with tree
  edges oriented away from the root.
* `ClassData.choices`: Brown's `Choices` for `K.GV` with `V = ι`, `E = κ`, the given
  `src`, `tgt`, tree, `g = 1` on tree edges, and a prescribed root representative.
* `RepData K ι κ`: orbit representatives `v i`, `e k` (types and edge orbits bijectively indexed)
  and a pattern `pattern (G e k) = {type (v (s k)), type (v (t k))}`, with no orientation
  requirement. `RepData.reorientData` reorients the edges so that every edge of class `k` runs
  from class `s k` to class `t k`, and `exists_choices_of_reps` is the resulting existence
  statement (with the root representative `v root`).

## Source

Brown's choices ([SC25, §5–§6]) read off an orbit pattern of [SC25, Prop. 3.10]. The trees and
choices of [SC25, §6] (Theorem B) and of [PSC25, §3] (Theorem C) are both built with it.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mul)
open Subgroup (IsMaxSolvable)
open MulAction Quiver IsGGraph

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-! ### Classification of cells into orbits -/

/-- A classification of vertices and edges of `K` into orbits indexed by `ι` and `κ`, with the
edges of class `k` running from class `s k` to class `t k`. -/
structure ClassData (K : CombComplex G) (ι κ : Type) where
  vo : K.V → ι
  eo : K.E → κ
  s : κ → ι
  t : κ → ι
  vo_eq_iff : ∀ x y, vo x = vo y ↔ ∃ a : G, a • x = y
  eo_eq_iff : ∀ e f, eo e = eo f ↔ ∃ a : G, a • e = f
  vo_surj : Function.Surjective vo
  eo_surj : Function.Surjective eo
  vo_src : ∀ f, vo (K.src f) = s (eo f)
  vo_tgt : ∀ f, vo (K.tgt f) = t (eo f)

/-- A spanning tree of the quotient multigraph with vertices `ι` and edges `k : s k → t k`, rooted
at `root`, given by parent edges and a depth certificate (as in `Choices`). -/
structure TreeData (ι κ : Type) (s t : κ → ι) where
  root : ι
  par : ι → Option κ
  depth : ι → ℕ
  par_root : par root = none
  par_isSome : ∀ v, v ≠ root → (par v).isSome
  par_tgt : ∀ {v e}, par v = some e → t e = v
  depth_lt : ∀ {v e}, par v = some e → depth (s e) < depth v

namespace ClassData

variable {K : CombComplex G} {ι κ : Type} (C : K.ClassData ι κ)

lemma vo_smul (a : G) (x : K.V) : C.vo (a • x) = C.vo x :=
  (C.vo_eq_iff _ _).mpr ⟨a⁻¹, inv_smul_smul a x⟩

lemma eo_smul (a : G) (f : K.E) : C.eo (a • f) = C.eo f :=
  (C.eo_eq_iff _ _).mpr ⟨a⁻¹, inv_smul_smul a f⟩

/-- An edge of class `k` starting at any prescribed vertex of class `s k`. -/
lemma exists_edge_from (k : κ) (x : K.V) (hx : C.vo x = C.s k) :
    ∃ f, C.eo f = k ∧ K.src f = x := by
  obtain ⟨f0, rfl⟩ := C.eo_surj k
  obtain ⟨a, ha⟩ := (C.vo_eq_iff (K.src f0) x).mp (by rw [C.vo_src, hx])
  exact ⟨a • f0, C.eo_smul a f0, by rw [K.smul_src, ha]⟩

variable (Tr : TreeData ι κ C.s C.t) (x0 : K.V) (hx0 : C.vo x0 = Tr.root)
include hx0

/-- The tree of representatives, built up to depth `d`. -/
lemma exists_vreps_aux : ∀ d : ℕ, ∃ vr : ι → K.V, vr Tr.root = x0 ∧ (∀ i, C.vo (vr i) = i) ∧
    ∀ i k, Tr.par i = some k → Tr.depth i < d →
      ∃ f, C.eo f = k ∧ K.src f = vr (C.s k) ∧ K.tgt f = vr i
  | 0 => by
    classical
    choose y hy using C.vo_surj
    refine ⟨fun i => if i = Tr.root then x0 else y i, by simp, fun i => ?_,
      fun _ _ _ h => absurd h (Nat.not_lt_zero _)⟩
    by_cases h : i = Tr.root
    · simp only [h, ite_true, hx0]
    · simp only [h, ite_false, hy]
  | d + 1 => by
    obtain ⟨vr, hroot, hvo, htree⟩ := exists_vreps_aux d
    have step : ∀ i, ∃ y : K.V, C.vo y = i ∧ ((Tr.par i = none ∨ Tr.depth i ≠ d) → y = vr i) ∧
        ∀ k, Tr.par i = some k → Tr.depth i = d →
          ∃ f, C.eo f = k ∧ K.src f = vr (C.s k) ∧ K.tgt f = y := by
      intro i
      by_cases hd : Tr.depth i = d
      · cases hp : Tr.par i with
        | none => exact ⟨vr i, hvo i, fun _ => rfl, fun k hk => by cases hk⟩
        | some k =>
          obtain ⟨f, hf, hfs⟩ := C.exists_edge_from k (vr (C.s k)) (hvo _)
          refine ⟨K.tgt f, by rw [C.vo_tgt, hf, Tr.par_tgt hp], fun h => ?_, fun k' hk' _ => ?_⟩
          · rcases h with h | h
            · cases h
            · exact absurd hd h
          · cases hk'
            exact ⟨f, hf, hfs, rfl⟩
      · exact ⟨vr i, hvo i, fun _ => rfl, fun k _ h => absurd h hd⟩
    choose y hy1 hy2 hy3 using step
    refine ⟨y, ?_, hy1, ?_⟩
    · rw [← hroot]; exact hy2 _ (Or.inl Tr.par_root)
    · intro i k hk hlt
      have hdl := Tr.depth_lt hk
      have hs : y (C.s k) = vr (C.s k) := hy2 _ (Or.inr (by omega))
      by_cases heq : Tr.depth i = d
      · obtain ⟨f, hf, h1, h2⟩ := hy3 i k hk heq
        exact ⟨f, hf, h1.trans hs.symm, h2⟩
      · obtain ⟨f, hf, h1, h2⟩ := htree i k hk (by omega)
        exact ⟨f, hf, h1.trans hs.symm, h2.trans (hy2 _ (Or.inr heq)).symm⟩

/-- **The tree of representatives**. -/
lemma exists_vreps [Finite ι] : ∃ vr : ι → K.V, vr Tr.root = x0 ∧ (∀ i, C.vo (vr i) = i) ∧
    ∀ i k, Tr.par i = some k → ∃ f, C.eo f = k ∧ K.src f = vr (C.s k) ∧ K.tgt f = vr i := by
  obtain ⟨N, hN⟩ := (Set.finite_range Tr.depth).bddAbove
  obtain ⟨vr, h1, h2, h3⟩ := C.exists_vreps_aux Tr x0 hx0 (N + 1)
  exact ⟨vr, h1, h2, fun i k hk => h3 i k hk (Nat.lt_succ_of_le (hN ⟨i, rfl⟩))⟩

variable [Finite ι]

/-- The chosen vertex representatives. -/
noncomputable def vreps : ι → K.V := (C.exists_vreps Tr x0 hx0).choose

lemma vreps_root : C.vreps Tr x0 hx0 Tr.root = x0 := (C.exists_vreps Tr x0 hx0).choose_spec.1

lemma vo_vreps (i : ι) : C.vo (C.vreps Tr x0 hx0 i) = i :=
  (C.exists_vreps Tr x0 hx0).choose_spec.2.1 i

lemma vreps_tree (i : ι) (k : κ) (hk : Tr.par i = some k) :
    ∃ f, C.eo f = k ∧ K.src f = C.vreps Tr x0 hx0 (C.s k) ∧ K.tgt f = C.vreps Tr x0 hx0 i :=
  (C.exists_vreps Tr x0 hx0).choose_spec.2.2 i k hk

/-- **The edge representatives**. -/
lemma exists_ereps (k : κ) : ∃ (f : K.E) (g : G), C.eo f = k ∧
    K.src f = C.vreps Tr x0 hx0 (C.s k) ∧ K.tgt f = g • C.vreps Tr x0 hx0 (C.t k) ∧
    (Tr.par (C.t k) = some k → g = 1) := by
  by_cases hp : Tr.par (C.t k) = some k
  · obtain ⟨f, hf, h1, h2⟩ := C.vreps_tree Tr x0 hx0 _ k hp
    exact ⟨f, 1, hf, h1, by rw [one_smul]; exact h2, fun _ => rfl⟩
  · obtain ⟨f, hf, h1⟩ := C.exists_edge_from k _ (C.vo_vreps Tr x0 hx0 _)
    obtain ⟨a, ha⟩ := (C.vo_eq_iff (C.vreps Tr x0 hx0 (C.t k)) (K.tgt f)).mp
      (by rw [C.vo_vreps, C.vo_tgt, hf])
    exact ⟨f, a, hf, h1, ha.symm, fun h => absurd h hp⟩

/-- The chosen edge representatives. -/
noncomputable def ereps (k : κ) : K.E := (C.exists_ereps Tr x0 hx0 k).choose

/-- Brown's `g_e`. -/
noncomputable def egs (k : κ) : G := (C.exists_ereps Tr x0 hx0 k).choose_spec.choose

lemma ereps_spec (k : κ) : C.eo (C.ereps Tr x0 hx0 k) = k ∧
    K.src (C.ereps Tr x0 hx0 k) = C.vreps Tr x0 hx0 (C.s k) ∧
    K.tgt (C.ereps Tr x0 hx0 k) = C.egs Tr x0 hx0 k • C.vreps Tr x0 hx0 (C.t k) ∧
    (Tr.par (C.t k) = some k → C.egs Tr x0 hx0 k = 1) :=
  (C.exists_ereps Tr x0 hx0 k).choose_spec.choose_spec

/-- **Brown's choices from a classification and a spanning tree of the quotient.** -/
noncomputable def choices : Choices.{0, 0, 1, 0, 0} G K.GV where
  V := ι
  E := κ
  vrep i := (C.vreps Tr x0 hx0 i : K.V)
  erep k := GV.edgeOf K (C.ereps Tr x0 hx0 k)
  src := C.s
  tgt := C.t
  g := C.egs Tr x0 hx0
  erep_src k := (C.ereps_spec Tr x0 hx0 k).2.1
  erep_tgt k := (C.ereps_spec Tr x0 hx0 k).2.2.1
  vrep_exists x := by
    obtain ⟨a, ha⟩ := (C.vo_eq_iff (C.vreps Tr x0 hx0 (C.vo x)) x).mp (C.vo_vreps Tr x0 hx0 _)
    exact ⟨C.vo x, a, ha.symm⟩
  vrep_unique v v' a h := by
    have h' : C.vo (a • (C.vreps Tr x0 hx0 v : K.V)) = C.vo (C.vreps Tr x0 hx0 v') :=
      congrArg C.vo h
    rwa [C.vo_smul, C.vo_vreps, C.vo_vreps] at h'
  erep_exists x := by
    obtain ⟨a, ha⟩ := (C.eo_eq_iff (C.ereps Tr x0 hx0 (C.eo (GV.edgeVal K x)))
      (GV.edgeVal K x)).mp (C.ereps_spec Tr x0 hx0 _).1
    refine ⟨C.eo (GV.edgeVal K x), a, ?_⟩
    rw [← GV.edgeOf_smul, ha, GV.edgeOf_edgeVal]
  erep_unique i i' a h := by
    have h' := congrArg (GV.edgeVal K) h
    rw [GV.edgeVal_smul, GV.edgeVal_edgeOf, GV.edgeVal_edgeOf] at h'
    have h'' := congrArg C.eo h'
    rwa [C.eo_smul, (C.ereps_spec Tr x0 hx0 i).1, (C.ereps_spec Tr x0 hx0 i').1] at h''
  root := Tr.root
  par := Tr.par
  depth := Tr.depth
  par_root := Tr.par_root
  par_isSome := Tr.par_isSome
  par_tgt := Tr.par_tgt
  par_g {v e} h := (C.ereps_spec Tr x0 hx0 e).2.2.2 (by rw [Tr.par_tgt h]; exact h)
  depth_lt := Tr.depth_lt

end ClassData

/-! ### Orbit representatives and a pattern -/

/-- Orbit representatives `v i` of vertices and `e k` of edges (indexed bijectively), with the
pattern of the orbit of `e k` equal to `{type (v (s k)), type (v (t k))}`. No orientation is
required. -/
structure RepData (K : CombComplex G) (ι κ : Type) where
  v : ι → K.V
  e : κ → K.E
  s : κ → ι
  t : κ → ι
  v_cover : ∀ x : K.V, ∃ i, K.vtype x = K.vtype (v i)
  v_inj : Function.Injective fun i => K.vtype (v i)
  e_cover : ∀ f : K.E, ∃ k, K.eorb f = K.eorb (e k)
  e_inj : Function.Injective fun k => K.eorb (e k)
  pat : ∀ k, K.pattern (K.eorb (e k)) = s(K.vtype (v (s k)), K.vtype (v (t k)))

namespace RepData

variable {K : CombComplex G} {ι κ : Type} (Rd : K.RepData ι κ)

/-- The class of a vertex. -/
noncomputable def vo (x : K.V) : ι := (Rd.v_cover x).choose

/-- The class of an edge. -/
noncomputable def eo (f : K.E) : κ := (Rd.e_cover f).choose

lemma vtype_vo (x : K.V) : K.vtype x = K.vtype (Rd.v (Rd.vo x)) := (Rd.v_cover x).choose_spec

lemma eorb_eo (f : K.E) : K.eorb f = K.eorb (Rd.e (Rd.eo f)) := (Rd.e_cover f).choose_spec

lemma vo_eq_iff_vtype (x y : K.V) : Rd.vo x = Rd.vo y ↔ K.vtype x = K.vtype y := by
  constructor
  · intro h; rw [Rd.vtype_vo x, Rd.vtype_vo y, h]
  · intro h; apply Rd.v_inj; simp only; rw [← Rd.vtype_vo, ← Rd.vtype_vo, h]

lemma eo_eq_iff_eorb (f f' : K.E) : Rd.eo f = Rd.eo f' ↔ K.eorb f = K.eorb f' := by
  constructor
  · intro h; rw [Rd.eorb_eo f, Rd.eorb_eo f', h]
  · intro h; apply Rd.e_inj; simp only; rw [← Rd.eorb_eo, ← Rd.eorb_eo, h]

lemma vo_v (i : ι) : Rd.vo (Rd.v i) = i := Rd.v_inj (Rd.vtype_vo (Rd.v i)).symm

lemma eo_e (k : κ) : Rd.eo (Rd.e k) = k := Rd.e_inj (Rd.eorb_eo (Rd.e k)).symm

lemma vo_smul (a : G) (x : K.V) : Rd.vo (a • x) = Rd.vo x :=
  (Rd.vo_eq_iff_vtype _ _).mpr (K.vtype_smul a x)

lemma eo_smul (a : G) (f : K.E) : Rd.eo (a • f) = Rd.eo f :=
  (Rd.eo_eq_iff_eorb _ _).mpr (K.eorb_smul a f)

/-- The endpoints of an edge of class `k` have classes `s k, t k`, in some order. -/
lemma ends (f : K.E) :
    (Rd.vo (K.src f) = Rd.s (Rd.eo f) ∧ Rd.vo (K.tgt f) = Rd.t (Rd.eo f)) ∨
      (Rd.vo (K.src f) = Rd.t (Rd.eo f) ∧ Rd.vo (K.tgt f) = Rd.s (Rd.eo f)) := by
  have h := Rd.pat (Rd.eo f)
  rw [← Rd.eorb_eo, pattern_eorb, Rd.vtype_vo (K.src f), Rd.vtype_vo (K.tgt f)] at h
  rcases Sym2.eq_iff.mp h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨Rd.v_inj h1, Rd.v_inj h2⟩
  · exact Or.inr ⟨Rd.v_inj h1, Rd.v_inj h2⟩

/-- Reorient the edges whose source is not of class `s k`. -/
def reorientData : K.ReorientData where
  P f := Rd.vo (K.src f) ≠ Rd.s (Rd.eo f)
  smul_iff g f := by rw [K.smul_src, Rd.vo_smul, Rd.eo_smul]

lemma src_reorient (f : K.E) : Rd.vo (Rd.reorientData.reorient.src f) = Rd.s (Rd.eo f) := by
  rw [ReorientData.reorient_src]
  by_cases hP : Rd.reorientData.P f
  · rw [ReorientData.src'_of _ hP]
    rcases Rd.ends f with ⟨h1, -⟩ | ⟨-, h2⟩
    · exact absurd h1 hP
    · exact h2
  · rw [ReorientData.src'_of_not _ hP]
    exact not_not.mp hP

lemma tgt_reorient (f : K.E) : Rd.vo (Rd.reorientData.reorient.tgt f) = Rd.t (Rd.eo f) := by
  rw [ReorientData.reorient_tgt]
  by_cases hP : Rd.reorientData.P f
  · rw [ReorientData.tgt'_of _ hP]
    rcases Rd.ends f with ⟨h1, -⟩ | ⟨h1, -⟩
    · exact absurd h1 hP
    · exact h1
  · rw [ReorientData.tgt'_of_not _ hP]
    have hs : Rd.vo (K.src f) = Rd.s (Rd.eo f) := not_not.mp hP
    rcases Rd.ends f with ⟨-, h2⟩ | ⟨h1, h2⟩
    · exact h2
    · rw [h2, ← hs, h1]

/-- The classification of the reoriented complex. -/
noncomputable def classData : Rd.reorientData.reorient.ClassData ι κ where
  vo := Rd.vo
  eo := Rd.eo
  s := Rd.s
  t := Rd.t
  vo_eq_iff x y := by
    rw [Rd.vo_eq_iff_vtype, K.vtype_eq_iff]
    exact ⟨fun ⟨a, ha⟩ => ⟨a⁻¹, by rw [← ha, inv_smul_smul]⟩,
      fun ⟨a, ha⟩ => ⟨a⁻¹, by rw [← ha, inv_smul_smul]⟩⟩
  eo_eq_iff f f' := by
    rw [Rd.eo_eq_iff_eorb, K.eorb_eq_iff]
    exact ⟨fun ⟨a, ha⟩ => ⟨a⁻¹, by rw [← ha, inv_smul_smul]⟩,
      fun ⟨a, ha⟩ => ⟨a⁻¹, by rw [← ha, inv_smul_smul]⟩⟩
  vo_surj i := ⟨Rd.v i, Rd.vo_v i⟩
  eo_surj k := ⟨Rd.e k, Rd.eo_e k⟩
  vo_src := Rd.src_reorient
  vo_tgt := Rd.tgt_reorient

end RepData

/-- **Existence form.** Given orbit representatives with a pattern (`RepData`) and a
spanning tree of the quotient multigraph oriented away from the root, some reorientation `R` of
`K` has Brown choices with vertex index `ι` (via `iv`), edge index `κ` (via `ie`), root
representative `v root`, `src`/`tgt` given by `s`/`t`, parent edges given by the tree,
`g_e = 1` on tree edges, every representative in the orbit of the given one, and stabilizers
conjugate to the given ones. -/
theorem exists_choices_of_reps {K : CombComplex G} {ι κ : Type} [Finite ι] (Rd : K.RepData ι κ)
    (Tr : TreeData ι κ Rd.s Rd.t) :
    ∃ R : K.ReorientData, ∃ c : Choices.{0, 0, 1, 0, 0} G R.reorient.GV,
      ∃ (iv : ι ≃ c.V) (ie : κ ≃ c.E),
        c.root = iv Tr.root ∧ (c.vrep (iv Tr.root) : K.V) = Rd.v Tr.root ∧
        (∀ k, c.src (ie k) = iv (Rd.s k)) ∧ (∀ k, c.tgt (ie k) = iv (Rd.t k)) ∧
        (∀ i, c.par (iv i) = (Tr.par i).map ie) ∧
        (∀ i k, Tr.par i = some k → c.g (ie k) = 1) ∧
        (∀ i, ∃ a : G, (c.vrep (iv i) : K.V) = a • Rd.v i) ∧
        (∀ k, ∃ a : G, GV.edgeVal _ (c.erep (ie k)) = a • Rd.e k) ∧
        (∀ i, ∃ a : G, c.Gv (iv i) = conjugateBy a (stabilizer G (Rd.v i))) ∧
        (∀ k, ∃ a : G, c.Ge (ie k) = conjugateBy a (stabilizer G (Rd.e k))) := by
  let C := Rd.classData
  have hx0 : C.vo (Rd.v Tr.root) = Tr.root := Rd.vo_v _
  have hvorb : ∀ i : ι, ∃ a : G, (C.vreps Tr _ hx0 i : K.V) = a • Rd.v i := by
    intro i
    obtain ⟨a, ha⟩ := (C.vo_eq_iff (Rd.v i) (C.vreps Tr _ hx0 i)).mp
      ((Rd.vo_v i).trans (C.vo_vreps Tr _ hx0 i).symm)
    exact ⟨a, ha.symm⟩
  have heorb : ∀ k : κ, ∃ a : G, (C.ereps Tr _ hx0 k : K.E) = a • Rd.e k := by
    intro k
    obtain ⟨a, ha⟩ := (C.eo_eq_iff (Rd.e k) (C.ereps Tr _ hx0 k)).mp
      ((Rd.eo_e k).trans (C.ereps_spec Tr _ hx0 k).1.symm)
    exact ⟨a, ha.symm⟩
  refine ⟨Rd.reorientData, C.choices Tr (Rd.v Tr.root) hx0, Equiv.refl ι, Equiv.refl κ, rfl,
    C.vreps_root Tr _ hx0, fun _ => rfl, fun _ => rfl, fun i => ?_,
    fun i k hk => (C.choices Tr (Rd.v Tr.root) hx0).par_g (v := i) hk, hvorb, heorb,
    fun i => ?_, fun k => ?_⟩
  · change Tr.par i = Option.map (Equiv.refl κ) (Tr.par i)
    cases Tr.par i <;> rfl
  · obtain ⟨a, ha⟩ := hvorb i
    refine ⟨a, ?_⟩
    change stabilizer G (C.vreps Tr _ hx0 i : K.V) = _
    rw [ha, stabilizer_smul_eq_stabilizer_map_conj]
  · obtain ⟨a, ha⟩ := heorb k
    refine ⟨a, ?_⟩
    change stabilizer G (GV.edgeOf _ (C.ereps Tr _ hx0 k)) = _
    rw [GV.stabilizer_edgeOf]
    rw [ha, stabilizer_smul_eq_stabilizer_map_conj]

end CDCompact.Comb.CombComplex

/-! ### The figures of [SC25, Fig. 1] -/

namespace CDCompact.OSExamples

open CDCompact.Comb CDCompact.OSChain CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-- **Brown choices realizing a table of [SC25, §6]**: some reorientation `R` of
`K` (still `OSCx`) has `Choices` with vertex index `ι` (via `iv`) and edge index `κ` (via `ie`)
such that
* the root is `iv Tr.root`, its representative is `vB`, with stabilizer exactly `Gv Tr.root`;
* `G_{v_i}` is conjugate to `Gv i`, and `G_{η_k}` is conjugate to `Ge k`;
* `η_k` runs from `v_{s k}` to `g_k · v_{t k}`;
* the tree of representatives is `Tr` (`par`), with `g = 1` on tree edges. -/
def FigureChoicesSpec (K : CombComplex G) {ι κ : Type} (vB : K.V) (Gv : ι → Subgroup G)
    (Ge : κ → Subgroup G) {s t : κ → ι} (Tr : TreeData ι κ s t) : Prop :=
  ∃ R : K.ReorientData, OSCx R.reorient ∧ ∃ c : Choices.{0, 0, 1, 0, 0} G R.reorient.GV,
    ∃ (iv : ι ≃ c.V) (ie : κ ≃ c.E),
      c.root = iv Tr.root ∧ (c.vrep (iv Tr.root) : K.V) = vB ∧ c.Gv (iv Tr.root) = Gv Tr.root ∧
      (∀ i, ∃ a : G, c.Gv (iv i) = conjugateBy a (Gv i)) ∧
      (∀ k, c.src (ie k) = iv (s k) ∧ c.tgt (ie k) = iv (t k)) ∧
      (∀ i, c.par (iv i) = (Tr.par i).map ie) ∧
      (∀ i k, Tr.par i = some k → c.g (ie k) = 1) ∧
      (∀ k, ∃ a : G, c.Ge (ie k) = conjugateBy a (Ge k))

lemma card_stab_of_eorb [Finite G] {K : CombComplex G} {e f : K.E} (h : K.eorb e = K.eorb f) :
    Nat.card (stabilizer G e) = Nat.card (stabilizer G f) := by
  obtain ⟨g, rfl⟩ := (K.eorb_eq_iff).mp h
  rw [stabilizer_smul_eq_stabilizer_map_conj]
  exact card_conjugateBy g _

/-- **Generic form of the figure choices**: from one vertex per type (stabilizers exactly the
maximal solvable classes `M i` of an `OSGroupCore`-like cover), one edge per orbit, the pattern,
and a spanning tree of the quotient. -/
theorem figureChoicesSpec_of [Finite G] {n m : ℕ} {K : CombComplex G} (hK : OSCx K)
    (M : Fin n → Subgroup G) (hcov : ∀ L : Subgroup G, IsMaxSolvable L → ∃ i g, L = conjugateBy g (M i))
    (hnc : ∀ (g : G) (i j : Fin n), conjugateBy g (M i) = M j → i = j) (Ge : Fin m → Subgroup G)
    {s t : Fin m → Fin n} (Tr : TreeData (Fin n) (Fin m) s t) (v : Fin n → K.V)
    (e : Fin m → K.E) (hv : ∀ i, stabilizer G (v i) = M i)
    (he : ∀ k, ∃ g : G, stabilizer G (e k) = conjugateBy g (Ge k))
    (hec : ∀ f : K.E, ∃ k, K.eorb f = K.eorb (e k))
    (hpat : ∀ k, K.pattern (K.eorb (e k)) = s(K.vtype (v (s k)), K.vtype (v (t k))))
    (hei : ∀ k k', K.eorb (e k) = K.eorb (e k') → s(s k, t k) = s(s k', t k') → k = k') :
    FigureChoicesSpec K (v Tr.root) M Ge Tr := by
  have hvi : Function.Injective fun i => K.vtype (v i) := by
    intro i j h
    obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp h
    rw [hv, hv] at hg
    exact (hnc g j i hg.symm).symm
  have hvc : ∀ x : K.V, ∃ i, K.vtype x = K.vtype (v i) := by
    intro x
    obtain ⟨i, g, h⟩ := hcov _ (hK.maxSolv_vertex x)
    exact ⟨i, hK.vtype_eq_iff_conj.mpr ⟨g, by rw [h, hv]⟩⟩
  have hinj : Function.Injective fun k => K.eorb (e k) := by
    intro k k' h
    refine hei k k' h ?_
    have h2 := congrArg K.pattern h
    simp only [hpat] at h2
    rw [← Sym2.map_mk, ← Sym2.map_mk] at h2
    exact Sym2.map.injective hvi h2
  obtain ⟨R, c, iv, ie, h1, h2, h3, h4, h5, h6, -, -, h9, h10⟩ :=
    exists_choices_of_reps (⟨v, e, s, t, hvc, hvi, hec, hinj, hpat⟩ : K.RepData (Fin n) (Fin m)) Tr
  refine ⟨R, hK.reorient R, c, iv, ie, h1, h2, ?_, fun i => ?_, fun k => ⟨h3 k, h4 k⟩, h5, h6,
    fun k => ?_⟩
  · change stabilizer G (c.vrep (iv Tr.root) : K.V) = _
    exact (congrArg (fun x : K.V => stabilizer G x) h2).trans (hv _)
  · obtain ⟨a, ha⟩ := h9 i
    exact ⟨a, by rw [ha]; change conjugateBy a (stabilizer G (v i)) = _; rw [hv]⟩
  · obtain ⟨a, ha⟩ := h10 k
    obtain ⟨g, hg⟩ := he k
    exact ⟨a * g, by rw [ha]; change conjugateBy a (stabilizer G (e k)) = _; rw [hg, conjugateBy_mul]⟩

/-! #### Trees of [SC25, §6] -/

/-- Tree `v₀ →η₀ v₁ →η₁ v₂`, non-tree `η₂ : v₂ → g·v₀` (`PSL₂(2ⁿ)`). -/
def treeEven : TreeData (Fin 3) (Fin 3) ![0, 1, 2] ![1, 2, 0] where
  root := 0
  par := ![none, some 0, some 1]
  depth := ![0, 1, 2]
  par_root := rfl
  par_isSome := by decide
  par_tgt := by decide
  depth_lt := by decide

/-- Tree `v₀ →η₀ v₁ →η₁ v₂ →η₂ v₃`, non-tree `η₃ : v₃ → g·v₀` (`3ⁿ`, `19`, `Sz`). Edge indices:
`η₀ = T`, `η₁ = C₂`, `η₂ = W` (`C₄` for `Sz`), `η₃ = Y` (`C₄` for `Sz`). -/
def treeChain : TreeData (Fin 4) (Fin 4) ![0, 1, 2, 3] ![1, 2, 3, 0] where
  root := 0
  par := ![none, some 0, some 1, some 2]
  depth := ![0, 1, 2, 3]
  par_root := rfl
  par_isSome := by decide
  par_tgt := by decide
  depth_lt := by decide

/-- As `treeChain`, but `η₃ : v₃ → g·v₂` (`q ≡ 11 mod 24`). -/
def tree11 : TreeData (Fin 4) (Fin 4) ![0, 1, 2, 3] ![1, 2, 3, 2] where
  root := 0
  par := ![none, some 0, some 1, some 2]
  depth := ![0, 1, 2, 3]
  par_root := rfl
  par_isSome := by decide
  par_tgt := by decide
  depth_lt := by decide

/-! #### `PSL₂(2ⁿ)` -/

section Even

variable [Finite G] {q : ℕ} (D : PSL2EvenData G q)

/-- **Choices for `PSL₂(2ⁿ)`** ([SC25, §6]): `G_{v₀} = B` (exactly), `G_{v₁} ~ Dm`,
`G_{v₂} ~ Dp`; `η₀ : v₀ → v₁` (`T`), `η₁ : v₁ → v₂` (`C₂`), `η₂ : v₂ → g·v₀` (`C₂`); tree
`η₀, η₁`. -/
theorem figureChoices_even {K : CombComplex G} (hK : OSCx K) {eT ec₁ ec₂ : K.E}
    (hE : EvenEdgeTypes D K eT ec₁ ec₂) {vB vm vp : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp)
    (hF : FigureEven K (K.eorb eT) (K.eorb ec₁) (K.eorb ec₂) vB vm vp) :
    FigureChoicesSpec K vB (evenMax D.B D.Dm D.Dp)
      ![D.T, Subgroup.zpowers D.c, Subgroup.zpowers D.c] treeEven := by
  have key : ∀ ea eb : K.E, (∃ g, stabilizer G ea = conjugateBy g (Subgroup.zpowers D.c)) →
      (∃ g, stabilizer G eb = conjugateBy g (Subgroup.zpowers D.c)) →
      (∀ f, K.eorb f = K.eorb eT ∨ K.eorb f = K.eorb ea ∨ K.eorb f = K.eorb eb) →
      K.pattern (K.eorb ea) = s(K.vtype vm, K.vtype vp) →
      K.pattern (K.eorb eb) = s(K.vtype vp, K.vtype vB) →
      FigureChoicesSpec K vB (evenMax D.B D.Dm D.Dp)
        ![D.T, Subgroup.zpowers D.c, Subgroup.zpowers D.c] treeEven := by
    intro ea eb ha hb hall hpa hpb
    refine figureChoicesSpec_of hK _ D.core.cover D.core.nonconj _ treeEven ![vB, vm, vp]
      ![eT, ea, eb] ?_ ?_ ?_ ?_ ?_
    · intro i; fin_cases i
      · exact hB
      · exact hm
      · exact hp
    · intro k; fin_cases k
      · exact hE.stab_eT
      · exact ha
      · exact hb
    · intro f
      rcases hall f with h | h | h
      · exact ⟨0, h⟩
      · exact ⟨1, h⟩
      · exact ⟨2, h⟩
    · intro k; fin_cases k
      · exact hF.1
      · exact hpa
      · exact hpb
    · have hd : ∀ k k' : Fin 3, s((![0, 1, 2] : Fin 3 → Fin 3) k, (![1, 2, 0] : Fin 3 → Fin 3) k) =
          s((![0, 1, 2] : Fin 3 → Fin 3) k', (![1, 2, 0] : Fin 3 → Fin 3) k') → k = k' := by decide
      exact fun k k' _ h => hd k k' h
  rcases hF with ⟨-, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
  · exact key ec₂ ec₁ hE.stab_ec₂ hE.stab_ec₁
      (fun f => by rcases hE.orbits f with h | h | h <;> simp [h]) h2 (h1.trans Sym2.eq_swap)
  · exact key ec₁ ec₂ hE.stab_ec₁ hE.stab_ec₂ hE.orbits h1 (h2.trans Sym2.eq_swap)

end Even

/-! #### `PSL₂(q)`, `q` odd (`3ⁿ`, `19`, `11` mod `24`) -/

section Odd

variable [Finite G] {p q : ℕ} (D : PSL2OddData G p q)

/-- Common part of the odd cases. Vertex indices `v₀..v₃ = B, Dm, Dp, Tet`; edge indices
`η₀ = T`, `η₁ = ⟨c⟩ (C₂)`, `η₂ = W (C₂²)`, `η₃ = Y (C₃)`. -/
theorem figureChoices_odd_of {s t : Fin 4 → Fin 4} (Tr : TreeData (Fin 4) (Fin 4) s t)
    {K : CombComplex G} (hK : OSCx K) {eT eW eY ec : K.E} (hE : OddEdgeTypes D K eT eW eY ec)
    {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B) (hm : stabilizer G vm = D.Dm)
    (hp : stabilizer G vp = D.Dp) (ht : stabilizer G vt = D.Tet)
    (hpat : ∀ k, K.pattern (K.eorb (![eT, ec, eW, eY] k)) =
      s(K.vtype (![vB, vm, vp, vt] (s k)), K.vtype (![vB, vm, vp, vt] (t k))))
    (hei : ∀ k k', K.eorb (![eT, ec, eW, eY] k) = K.eorb (![eT, ec, eW, eY] k') →
      s(s k, t k) = s(s k', t k') → k = k') :
    FigureChoicesSpec K (![vB, vm, vp, vt] Tr.root) (oddMax D.B D.Dm D.Dp D.Tet)
      ![D.T, Subgroup.zpowers D.c, D.W, D.Y] Tr := by
  refine figureChoicesSpec_of hK _ D.core.cover D.core.nonconj _ Tr _ _ ?_ ?_ ?_ hpat hei
  · intro i; fin_cases i
    · exact hB
    · exact hm
    · exact hp
    · exact ht
  · intro k; fin_cases k
    · exact hE.stab_eT
    · exact hE.stab_ec
    · exact hE.stab_eW
    · exact hE.stab_eY
  · intro f
    rcases hE.orbits f with h | h | h | h
    · exact ⟨0, h⟩
    · exact ⟨2, h⟩
    · exact ⟨3, h⟩
    · exact ⟨1, h⟩

/-- Distinct quotient edges of `treeChain`. -/
lemma treeChain_idx : ∀ k k' : Fin 4,
    s((![0, 1, 2, 3] : Fin 4 → Fin 4) k, (![1, 2, 3, 0] : Fin 4 → Fin 4) k) =
      s((![0, 1, 2, 3] : Fin 4 → Fin 4) k', (![1, 2, 3, 0] : Fin 4 → Fin 4) k') → k = k' := by
  decide

/-- **Choices for `q = 3ⁿ`** (`q % 24 = 3`; [SC25, §6]): `G_{v₀} = B` (exactly),
`G_{v₁..v₃} ~ Dm, Dp, Tet`; `η₀ : v₀ → v₁` (`T`), `η₁ : v₁ → v₂` (`C₂`), `η₂ : v₂ → v₃` (`W`),
`η₃ : v₃ → g·v₀` (`Y`); tree `η₀, η₁, η₂`. -/
theorem figureChoices_odd_3 {K : CombComplex G} (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp) (ht : stabilizer G vt = D.Tet)
    (hF : FigureOdd_3 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt) :
    FigureChoicesSpec K vB (oddMax D.B D.Dm D.Dp D.Tet)
      ![D.T, Subgroup.zpowers D.c, D.W, D.Y] treeChain := by
  obtain ⟨hT, hY, hW, hC⟩ := hF
  refine figureChoices_odd_of D treeChain hK hE hB hm hp ht ?_ fun k k' _ h => treeChain_idx k k' h
  intro k; fin_cases k
  · exact hT
  · exact hC
  · exact hW.trans Sym2.eq_swap
  · exact hY.trans Sym2.eq_swap

/-- **Choices for `q ≡ 19 mod 24`**: the same table as `3ⁿ`. -/
theorem figureChoices_odd_19 {K : CombComplex G} (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp) (ht : stabilizer G vt = D.Tet)
    (hF : FigureOdd_19 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt) :
    FigureChoicesSpec K vB (oddMax D.B D.Dm D.Dp D.Tet)
      ![D.T, Subgroup.zpowers D.c, D.W, D.Y] treeChain :=
  figureChoices_odd_3 D hK hE hB hm hp ht hF

/-- **Choices for `q ≡ 11 mod 24`**: as `3ⁿ`, but `η₃ : v₃ → g·v₂` (`Y`). The orbits `W`, `Y`
have the same pattern `Tet – Dp`; they are told apart by `|W| = 4 ≠ 3 = |Y|`. -/
theorem figureChoices_odd_11 {K : CombComplex G} (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp) (ht : stabilizer G vt = D.Tet)
    (hF : FigureOdd_11 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt) :
    FigureChoicesSpec K vB (oddMax D.B D.Dm D.Dp D.Tet)
      ![D.T, Subgroup.zpowers D.c, D.W, D.Y] tree11 := by
  obtain ⟨hT, hW, hY, hC⟩ := hF
  have hWY : K.eorb eW ≠ K.eorb eY := by
    intro h
    have hc := card_stab_of_eorb h
    obtain ⟨g, hg⟩ := hE.stab_eW
    obtain ⟨g', hg'⟩ := hE.stab_eY
    rw [hg, hg', card_conjugateBy, card_conjugateBy, D.card_W, D.card_Y] at hc
    omega
  refine figureChoices_odd_of D tree11 hK hE hB hm hp ht ?_ ?_
  · intro k; fin_cases k
    · exact hT
    · exact hC
    · exact hW.trans Sym2.eq_swap
    · exact hY
  · intro k k' ho hp
    fin_cases k <;> fin_cases k' <;>
      first | rfl | exact absurd hp (by decide) | exact absurd ho hWY | exact absurd ho.symm hWY

end Odd

/-! #### `Sz(q)` -/

section Suzuki

variable [Finite G] {q r : ℕ} (D : SuzukiData G q r)

/-- **Choices for `Sz(q)`** ([SC25, §6]): `G_{v₀} = B` (exactly),
`G_{v₁..v₃} ~ N, M₊, M₋`; `η₀ : v₀ → v₁` (`T`), `η₁ : v₁ → v₂` (`⟨ρ²⟩ ≅ C₂`),
`η₂ : v₂ → v₃` (`⟨ρ⟩ ≅ C₄`), `η₃ : v₃ → g·v₀` (`⟨ρ⟩ ≅ C₄`); tree `η₀, η₁, η₂`. -/
theorem figureChoices_suzuki {K : CombComplex G} (hK : OSCx K) {eT eρ₁ eρ₂ eσ : K.E}
    (hE : SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ) {vB vN vp vm : K.V} (hB : stabilizer G vB = D.B)
    (hN : stabilizer G vN = D.N) (hp : stabilizer G vp = D.Mp) (hm : stabilizer G vm = D.Mm)
    (hF : FigureSuzuki K (K.eorb eT) (K.eorb eρ₁) (K.eorb eρ₂) (K.eorb eσ) vB vN vp vm) :
    FigureChoicesSpec K vB (suzMax D.B D.N D.Mp D.Mm)
      ![D.T, Subgroup.zpowers (D.ρ ^ 2), Subgroup.zpowers D.ρ, Subgroup.zpowers D.ρ]
      treeChain := by
  obtain ⟨hT, hσ, hρ⟩ := hF
  have key : ∀ ea eb : K.E, (∃ g, stabilizer G ea = conjugateBy g (Subgroup.zpowers D.ρ)) →
      (∃ g, stabilizer G eb = conjugateBy g (Subgroup.zpowers D.ρ)) →
      (∀ f, K.eorb f = K.eorb eT ∨ K.eorb f = K.eorb ea ∨ K.eorb f = K.eorb eb ∨
        K.eorb f = K.eorb eσ) →
      K.pattern (K.eorb ea) = s(K.vtype vp, K.vtype vm) →
      K.pattern (K.eorb eb) = s(K.vtype vm, K.vtype vB) →
      FigureChoicesSpec K vB (suzMax D.B D.N D.Mp D.Mm)
        ![D.T, Subgroup.zpowers (D.ρ ^ 2), Subgroup.zpowers D.ρ, Subgroup.zpowers D.ρ]
        treeChain := by
    intro ea eb ha hb hall hpa hpb
    refine figureChoicesSpec_of hK _ D.core.cover D.core.nonconj _ treeChain ![vB, vN, vp, vm]
      ![eT, eσ, ea, eb] ?_ ?_ ?_ ?_ fun k k' _ h => treeChain_idx k k' h
    · intro i; fin_cases i
      · exact hB
      · exact hN
      · exact hp
      · exact hm
    · intro k; fin_cases k
      · exact hE.stab_eT
      · exact hE.stab_eσ
      · exact ha
      · exact hb
    · intro f
      rcases hall f with h | h | h | h
      · exact ⟨0, h⟩
      · exact ⟨2, h⟩
      · exact ⟨3, h⟩
      · exact ⟨1, h⟩
    · intro k; fin_cases k
      · exact hT
      · exact hσ
      · exact hpa
      · exact hpb
  rcases hρ with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact key eρ₁ eρ₂ hE.stab_eρ₁ hE.stab_eρ₂ hE.orbits h1 h2
  · exact key eρ₂ eρ₁ hE.stab_eρ₂ hE.stab_eρ₁
      (fun f => by rcases hE.orbits f with h | h | h | h <;> simp [h]) h2 h1

end Suzuki

end CDCompact.OSExamples
