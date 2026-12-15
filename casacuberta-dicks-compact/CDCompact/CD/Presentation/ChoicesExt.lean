/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Presentation.ToGGraph
import CDCompact.CD.Reduction.CombRefinement
import CDCompact.CD.Moduli.Defs

/-!
# Brown choices for the big complex `K'` of `CombRepThm`

Part 1 (generic, any `c : Choices G K.GV` for a combinatorial complex `K`):
* `Choices.vclass_bijective`, `Choices.eclass_bijective`: the index types are in bijection with
  the orbit quotients; `Choices.card_V_eq`, `Choices.card_E_eq`;
* `Choices.isBrownDataFor`: `c.toBrownData.IsBrownDataFor K`;
* `Choices.exists_edge_step`: every edge is a translate of a chosen representative;
* `Choices.card_nonTree_orbits`: `#{e ∉ T} = #E/G − #V/G + 1`;
* `Choices.existsUnique_nonTree`: an OS graph has exactly one non-tree edge class.

Part 2 (extension): for `ψ : PartEmb X K' univ` and `c : Choices G X.GV`, `extChoices ψ c` are
choices for `K'` with the same vertex classes, tree, `g`, stabilizers on the classes of `X`, and one
extra class (`ExtIdx ψ`) for every edge orbit of `K'` off `range ψ.fE`. Summarized in
`exists_extChoices`. Counting for `CombRepThm`: `card_nonTree_of_combRep`.

## Source

Brown's choices for the complex `K′` produced by [SC25, Thm. 3.8], extending choices for the OS
graph. [SC25] instead normalizes the free edges to loops at `v₀` ([SC25, Cor. 3.5]); here the
moduli is built on `K′` directly. Used for both Theorems B and C.
-/

open MulAction Quiver IsGGraph Set CDCompact.Comb CDCompact.Comb.CombComplex

/-! ### Part 1: generic facts on choices for a combinatorial complex -/

namespace IsGGraph.Choices

variable {G : Type} [Group G] {K : CombComplex G} (c : Choices.{0, 0, 1, 0, 0} G K.GV)

/-- The vertex index type is in bijection with the vertex orbits. -/
lemma vclass_bijective : Function.Bijective
    (fun v : c.V => (Quotient.mk (orbitRel G K.V) (c.vrep v : K.V) : orbitRel.Quotient G K.V)) := by
  constructor
  · intro v v' h
    obtain ⟨a, ha⟩ := Quotient.exact h
    exact (c.vrep_unique v' v a ha).symm
  · intro q
    induction q using Quotient.inductionOn with
    | h x =>
      obtain ⟨v, a, ha⟩ := c.vrep_exists x
      refine ⟨v, Quotient.sound ⟨a⁻¹, ?_⟩⟩
      exact (congrArg (fun z : K.V => a⁻¹ • z) ha).trans (inv_smul_smul a _)

/-- The edge index type is in bijection with the edge orbits. -/
lemma eclass_bijective : Function.Bijective
    (fun e : c.E => (Quotient.mk (orbitRel G K.E) (GV.edgeVal K (c.erep e)) :
      orbitRel.Quotient G K.E)) := by
  constructor
  · intro e e' h
    obtain ⟨a, ha⟩ := Quotient.exact h
    refine (c.erep_unique e' e a ?_).symm
    apply GV.edgeVal_injective
    rw [GV.edgeVal_smul]
    exact ha
  · intro q
    induction q using Quotient.inductionOn with
    | h x =>
      obtain ⟨i, a, ha⟩ := c.erep_exists (GV.edgeOf K x)
      refine ⟨i, Quotient.sound ⟨a⁻¹, ?_⟩⟩
      have h' := congrArg (GV.edgeVal K) ha
      rw [GV.edgeVal_edgeOf, GV.edgeVal_smul] at h'
      exact (congrArg (fun z : K.E => a⁻¹ • z) h').trans (inv_smul_smul a _)

lemma card_V_eq : Nat.card c.V = Nat.card (orbitRel.Quotient G K.V) :=
  Nat.card_eq_of_bijective _ c.vclass_bijective

lemma card_E_eq : Nat.card c.E = Nat.card (orbitRel.Quotient G K.E) :=
  Nat.card_eq_of_bijective _ c.eclass_bijective

lemma finite_V [Finite K.V] : Finite c.V := Finite.of_injective _ c.vclass_bijective.1

lemma finite_E [Finite K.E] : Finite c.E := Finite.of_injective _ c.eclass_bijective.1

/-- **Choices on `K.GV` give Brown data for `K`.** -/
theorem isBrownDataFor : c.toBrownData.IsBrownDataFor K :=
  ⟨⟨fun v => (c.vrep v : K.V), c.vclass_bijective, fun _ => rfl⟩,
    ⟨fun e => GV.edgeVal K (c.erep e), c.eclass_bijective, fun e => GV.stabilizer_edges (c.erep e)⟩⟩

/-- **Step data**: every edge of `K` is a translate of a chosen representative. -/
lemma exists_edge_step (f : K.E) : ∃ (e : c.E) (a : G), f = a • GV.edgeVal K (c.erep e) := by
  obtain ⟨i, a, ha⟩ := c.erep_exists (GV.edgeOf K f)
  refine ⟨i, a, ?_⟩
  have h' := congrArg (GV.edgeVal K) ha
  rwa [GV.edgeVal_edgeOf, GV.edgeVal_smul] at h'

end IsGGraph.Choices

/-! ### Tree counting (any `G`-graph) -/

namespace IsGGraph.Choices

universe u v w a b

variable {G : Type u} {X : Type v} [Group G] [Quiver.{w} X] [MulAction G X]
  [MulAction G (Edges X)] [IsGGraph G X] (c : Choices.{u, v, w, a, b} G X)

omit [IsGGraph G X] in
/-- Non-root vertices are in bijection with the tree edges (`v ↦ par v`). -/
lemma card_tree_add_one [Finite c.V] :
    Nat.card {e : c.E // ∃ v, c.par v = some e} + 1 = Nat.card c.V := by
  classical
  have hbij : Function.Bijective (fun v : {v : c.V // v ≠ c.root} =>
      (⟨(c.par v.1).get (c.par_isSome v.1 v.2), v.1, (Option.some_get _).symm⟩ :
        {e : c.E // ∃ v, c.par v = some e})) := by
    constructor
    · rintro ⟨v, hv⟩ ⟨v', hv'⟩ h
      have h' := congrArg Subtype.val h
      simp only at h'
      have e1 : c.par v = some ((c.par v).get (c.par_isSome v hv)) := (Option.some_get _).symm
      have e2 : c.par v' = some ((c.par v').get (c.par_isSome v' hv')) := (Option.some_get _).symm
      rw [← h'] at e2
      exact Subtype.ext ((c.par_tgt e1).symm.trans (c.par_tgt e2))
    · rintro ⟨e, v, hv⟩
      have hne : v ≠ c.root := by
        rintro rfl
        rw [c.par_root] at hv
        cases hv
      refine ⟨⟨v, hne⟩, Subtype.ext ?_⟩
      simp only [hv, Option.get_some]
  rw [← Nat.card_eq_of_bijective _ hbij]
  have hfin : Finite {v : c.V // v ≠ c.root} := Subtype.finite
  rw [← Nat.card_congr (Equiv.optionSubtypeNe c.root), Nat.card_congr (Equiv.optionEquivSumPUnit.{0} _),
    Nat.card_sum]
  simp

omit [IsGGraph G X] in
/-- **Number of non-tree edge indices**: `#E − #V + 1`. -/
lemma card_nonTree [Finite c.V] [Finite c.E] :
    (Nat.card {e : c.E // ∀ v, c.par v ≠ some e} : ℤ) = Nat.card c.E - Nat.card c.V + 1 := by
  classical
  have h1 := c.card_tree_add_one
  have h2 : Nat.card {e : c.E // ∃ v, c.par v = some e} +
      Nat.card {e : c.E // ∀ v, c.par v ≠ some e} = Nat.card c.E := by
    rw [← Nat.card_congr (Equiv.sumCompl fun e : c.E => ∃ v, c.par v = some e), Nat.card_sum]
    congr 1
    exact Nat.card_congr (Equiv.subtypeEquivRight fun e => by simp only [not_exists, ne_eq])
  omega

end IsGGraph.Choices

namespace IsGGraph.Choices

variable {G : Type} [Group G] {K : CombComplex G} (c : Choices.{0, 0, 1, 0, 0} G K.GV)

/-- **Non-tree edge classes in terms of orbits**: `#{e ∉ T} = #E/G − #V/G + 1`. -/
lemma card_nonTree_orbits [Finite K.V] [Finite K.E] :
    (Nat.card {e : c.E // ∀ v, c.par v ≠ some e} : ℤ) =
      Nat.card (orbitRel.Quotient G K.E) - Nat.card (orbitRel.Quotient G K.V) + 1 := by
  have := c.finite_V
  have := c.finite_E
  rw [c.card_nonTree, c.card_V_eq, c.card_E_eq]

/-- **The unique non-tree edge class of an OS graph.** -/
theorem existsUnique_nonTree [Finite K.V] [Finite K.E] (hX : IsOSGraph K) :
    ∃! e : c.E, ∀ v, c.par v ≠ some e := by
  have h := c.card_nonTree_orbits
  rw [hX.orbits, sub_self, zero_add] at h
  have h1 : Nat.card {e : c.E // ∀ v, c.par v ≠ some e} = 1 := by exact_mod_cast h
  obtain ⟨hs, ⟨⟨e, he⟩⟩⟩ := Nat.card_eq_one_iff_unique.mp h1
  have := hs
  exact ⟨e, he, fun e' he' => congrArg Subtype.val
    (Subsingleton.elim (α := {e : c.E // ∀ v, c.par v ≠ some e}) ⟨e', he'⟩ ⟨e, he⟩)⟩

end IsGGraph.Choices

/-! ### Part 2: extending choices along `ψ : PartEmb X K' univ` -/

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {X K' : CombComplex G} (ψ : PartEmb X K' univ)

namespace PartEmb

include ψ in
/-- Orbits correspond along `ψ.fV`. -/
lemma card_orbits_V : Nat.card (orbitRel.Quotient G X.V) = Nat.card (orbitRel.Quotient G K'.V) :=
  Nat.card_congr (Quotient.congr (Equiv.ofBijective ψ.fV ψ.bijV) fun x y => by
    change x ∈ orbit G y ↔ ψ.fV x ∈ orbit G (ψ.fV y)
    constructor
    · rintro ⟨g, hg⟩
      exact ⟨g, by rw [← hg, ψ.smul_V]⟩
    · rintro ⟨g, hg⟩
      exact ⟨g, ψ.bijV.1 (by rw [ψ.smul_V]; exact hg)⟩)

lemma stabilizer_fV (x : X.V) : stabilizer G (ψ.fV x) = stabilizer G x := by
  ext g
  rw [mem_stabilizer_iff, mem_stabilizer_iff, ← ψ.smul_V]
  exact ψ.bijV.1.eq_iff

lemma fE_smul (g : G) (e : X.E) : ψ.fE (g • e) = g • ψ.fE e := ψ.smul_E g e trivial

lemma fE_injective : Function.Injective ψ.fE := fun e e' h => ψ.injE e trivial e' trivial h

lemma stabilizer_fE (e : X.E) : stabilizer G (ψ.fE e) = stabilizer G e := by
  ext g
  rw [mem_stabilizer_iff, mem_stabilizer_iff, ← ψ.fE_smul]
  exact ψ.fE_injective.eq_iff

lemma smul_mem_range_iff (a : G) (f : K'.E) : a • f ∈ range ψ.fE ↔ f ∈ range ψ.fE := by
  constructor
  · rintro ⟨y, hy⟩
    exact ⟨a⁻¹ • y, by rw [ψ.fE_smul, hy, inv_smul_smul]⟩
  · rintro ⟨y, hy⟩
    exact ⟨a • y, by rw [ψ.fE_smul, hy]⟩

end PartEmb

lemma mk_eq_of_smul {Y : Type} [MulAction G Y] {f f' : Y} (a : G) (h : a • f = f') :
    (Quotient.mk (orbitRel G Y) f : orbitRel.Quotient G Y) = Quotient.mk _ f' :=
  Quotient.sound ⟨a⁻¹, by subst h; exact inv_smul_smul a f⟩

/-- Indices of the edge orbits of `K'` that do not meet `range ψ.fE`. -/
def ExtIdx : Type :=
  {q : orbitRel.Quotient G K'.E // ∀ e : X.E, (Quotient.mk _ (ψ.fE e) : orbitRel.Quotient G K'.E) ≠ q}

instance [Finite K'.E] : Finite (ExtIdx ψ) :=
  Subtype.finite

variable (c : Choices.{0, 0, 1, 0, 0} G X.GV)

/-- Normalizing an edge of `K'`: a translate starts at a chosen vertex. -/
lemma exists_normalize (f : K'.E) : ∃ p : c.V × c.V × G × G,
    K'.src (p.2.2.1 • f) = ψ.fV (c.vrep p.1) ∧
      K'.tgt (p.2.2.1 • f) = p.2.2.2 • ψ.fV (c.vrep p.2.1) := by
  obtain ⟨x, hx⟩ := ψ.bijV.2 (K'.src f)
  obtain ⟨v, a, ha⟩ := c.vrep_exists x
  obtain ⟨y, hy⟩ := ψ.bijV.2 (K'.tgt (a⁻¹ • f))
  obtain ⟨w, b, hb⟩ := c.vrep_exists y
  refine ⟨(v, w, a⁻¹, b), ?_, ?_⟩
  · change K'.src (a⁻¹ • f) = ψ.fV (c.vrep v)
    rw [K'.smul_src, ← hx, ← ψ.smul_V]
    exact congrArg ψ.fV ((congrArg (fun z : X.V => a⁻¹ • z) ha).trans (inv_smul_smul a _))
  · change K'.tgt (a⁻¹ • f) = b • ψ.fV (c.vrep w)
    exact hy.symm.trans ((congrArg ψ.fV hb).trans (ψ.smul_V b _))

/-- The normalization data of a free edge class. -/
noncomputable def extData (q : ExtIdx ψ) : c.V × c.V × G × G :=
  (exists_normalize ψ c q.1.out).choose

/-- The chosen representative edge of a free edge class. -/
noncomputable def extEdge (q : ExtIdx ψ) : K'.E := (extData ψ c q).2.2.1 • q.1.out

lemma extEdge_src (q : ExtIdx ψ) : K'.src (extEdge ψ c q) = ψ.fV (c.vrep (extData ψ c q).1) :=
  (exists_normalize ψ c q.1.out).choose_spec.1

lemma extEdge_tgt (q : ExtIdx ψ) :
    K'.tgt (extEdge ψ c q) = (extData ψ c q).2.2.2 • ψ.fV (c.vrep (extData ψ c q).2.1) :=
  (exists_normalize ψ c q.1.out).choose_spec.2

lemma mk_extEdge (q : ExtIdx ψ) :
    (Quotient.mk (orbitRel G K'.E) (extEdge ψ c q) : orbitRel.Quotient G K'.E) = q.1 :=
  (mk_eq_of_smul (extData ψ c q).2.2.1 rfl).symm.trans (Quotient.out_eq q.1)

lemma extEdge_not_mem (q : ExtIdx ψ) : extEdge ψ c q ∉ range ψ.fE := by
  rintro ⟨e, he⟩
  exact q.2 e (by rw [he, mk_extEdge])

/-- The image in `K'` of the representative of the `e`-th edge class of `X`. -/
def imEdge (e : c.E) : K'.E := ψ.fE (GV.edgeVal X (c.erep e))

lemma imEdge_src (e : c.E) : K'.src (imEdge ψ c e) = ψ.fV (c.vrep (c.src e)) := by
  rw [imEdge, ψ.src _ trivial]
  congr 1
  exact (GV.src_eq _).symm.trans (c.erep_src e)

lemma imEdge_tgt (e : c.E) : K'.tgt (imEdge ψ c e) = c.g e • ψ.fV (c.vrep (c.tgt e)) := by
  exact (ψ.tgt _ trivial).trans
    ((congrArg ψ.fV ((GV.tgt_eq _).symm.trans (c.erep_tgt e))).trans (ψ.smul_V _ _))

/-- The edge representatives of the extension, as edges of `K'`. -/
noncomputable def extErep : c.E ⊕ ExtIdx ψ → K'.E := Sum.elim (imEdge ψ c) (extEdge ψ c)

lemma extErep_mem_range_iff (e : c.E ⊕ ExtIdx ψ) :
    extErep ψ c e ∈ range ψ.fE ↔ e.isLeft := by
  rcases e with e | q
  · exact ⟨fun _ => rfl, fun _ => ⟨_, rfl⟩⟩
  · simp only [Sum.isLeft_inr, Bool.false_eq_true, iff_false]
    exact extEdge_not_mem ψ c q

lemma mk_extErep_inr_ne (e : c.E) (q : ExtIdx ψ) (a : G) :
    a • extErep ψ c (Sum.inl e) ≠ extErep ψ c (Sum.inr q) := by
  intro h
  have := extEdge_not_mem ψ c q
  rw [← show extErep ψ c (Sum.inr q) = extEdge ψ c q from rfl, ← h, ψ.smul_mem_range_iff] at this
  exact this ⟨_, rfl⟩

/-- **The extended choices**. -/
noncomputable def extChoices : Choices.{0, 0, 1, 0, 0} G K'.GV where
  V := c.V
  E := c.E ⊕ ExtIdx ψ
  vrep v := (ψ.fV (c.vrep v) : K'.V)
  erep e := GV.edgeOf K' (extErep ψ c e)
  src := Sum.elim c.src fun q => (extData ψ c q).1
  tgt := Sum.elim c.tgt fun q => (extData ψ c q).2.1
  g := Sum.elim c.g fun q => (extData ψ c q).2.2.2
  erep_src e := by
    rcases e with e | q
    · exact imEdge_src ψ c e
    · exact extEdge_src ψ c q
  erep_tgt e := by
    rcases e with e | q
    · exact imEdge_tgt ψ c e
    · exact extEdge_tgt ψ c q
  vrep_exists x := by
    obtain ⟨y, hy⟩ := ψ.bijV.2 x
    obtain ⟨v, a, ha⟩ := c.vrep_exists y
    refine ⟨v, a, ?_⟩
    subst hy ha
    exact ψ.smul_V a _
  vrep_unique v v' a h := by
    have h' : ψ.fV (a • (show X.V from c.vrep v)) = ψ.fV (c.vrep v') := by
      rw [ψ.smul_V]; exact h
    exact c.vrep_unique v v' a (ψ.bijV.1 h')
  erep_exists x := by
    set f := GV.edgeVal K' x
    have hx : x = GV.edgeOf K' f := (GV.edgeOf_edgeVal x).symm
    by_cases h : ∃ y : X.E, (Quotient.mk _ (ψ.fE y) : orbitRel.Quotient G K'.E) = Quotient.mk _ f
    · obtain ⟨y, hy⟩ := h
      obtain ⟨b, hb⟩ := Quotient.exact hy
      obtain ⟨i, a, ha⟩ := c.erep_exists (GV.edgeOf X y)
      have hy' : y = a • GV.edgeVal X (c.erep i) := by
        have := congrArg (GV.edgeVal X) ha
        rwa [GV.edgeVal_edgeOf, GV.edgeVal_smul] at this
      refine ⟨Sum.inl i, b⁻¹ * a, ?_⟩
      rw [hx, ← GV.edgeOf_smul]
      congr 1
      change f = (b⁻¹ * a) • ψ.fE (GV.edgeVal X (c.erep i))
      rw [mul_smul, ← ψ.fE_smul, ← hy', ← hb, inv_smul_smul]
    · push Not at h
      let q : ExtIdx ψ := ⟨Quotient.mk _ f, h⟩
      obtain ⟨b, hb⟩ := Quotient.exact (mk_extEdge ψ c q)
      refine ⟨Sum.inr q, b⁻¹, ?_⟩
      rw [hx, ← GV.edgeOf_smul]
      congr 1
      change f = b⁻¹ • extEdge ψ c q
      rw [← hb, inv_smul_smul]
  erep_unique i i' a h := by
    have h' : a • extErep ψ c i = extErep ψ c i' := by
      have := congrArg (GV.edgeVal K') h
      rwa [GV.edgeVal_smul, GV.edgeVal_edgeOf, GV.edgeVal_edgeOf] at this
    rcases i with e | q <;> rcases i' with e' | q'
    · have h2 : a • GV.edgeVal X (c.erep e) = GV.edgeVal X (c.erep e') := by
        apply ψ.fE_injective
        rw [ψ.fE_smul]
        exact h'
      have h3 : a • c.erep e = c.erep e' := by
        apply GV.edgeVal_injective
        rw [GV.edgeVal_smul]
        exact h2
      rw [c.erep_unique e e' a h3]
    · exact absurd h' (mk_extErep_inr_ne ψ c e q' a)
    · have h2 : a⁻¹ • extErep ψ c (Sum.inl e') = extErep ψ c (Sum.inr q) := by
        rw [← h', inv_smul_smul]
      exact absurd h2 (mk_extErep_inr_ne ψ c e' q a⁻¹)
    · have h2 := mk_eq_of_smul a h'
      change (Quotient.mk _ (extEdge ψ c q) : orbitRel.Quotient G K'.E) =
        Quotient.mk _ (extEdge ψ c q') at h2
      rw [mk_extEdge, mk_extEdge] at h2
      rw [Subtype.ext h2]
  root := c.root
  par v := (c.par v).map Sum.inl
  depth := c.depth
  par_root := by simp only [c.par_root, Option.map_none]
  par_isSome v hv := by simp only [Option.isSome_map]; exact c.par_isSome v hv
  par_tgt {v e} h := by
    obtain ⟨e₀, he₀, rfl⟩ := Option.map_eq_some_iff.mp h
    exact c.par_tgt he₀
  par_g {v e} h := by
    obtain ⟨e₀, he₀, rfl⟩ := Option.map_eq_some_iff.mp h
    exact c.par_g he₀
  depth_lt {v e} h := by
    obtain ⟨e₀, he₀, rfl⟩ := Option.map_eq_some_iff.mp h
    exact c.depth_lt he₀

/-! #### Basic API of `extChoices` -/

@[simp] lemma extChoices_V : (extChoices ψ c).V = c.V := rfl
@[simp] lemma extChoices_E : (extChoices ψ c).E = (c.E ⊕ ExtIdx ψ) := rfl

lemma extChoices_vrep (v : c.V) :
    ((extChoices ψ c).vrep v : K'.V) = ψ.fV (c.vrep v) := rfl

lemma extChoices_erep (e : (extChoices ψ c).E) :
    GV.edgeVal K' ((extChoices ψ c).erep e) = extErep ψ c e := rfl

lemma extChoices_erep_inl (e : c.E) :
    GV.edgeVal K' ((extChoices ψ c).erep (Sum.inl e)) = ψ.fE (GV.edgeVal X (c.erep e)) := rfl

lemma extChoices_src_inl (e : c.E) : (extChoices ψ c).src (Sum.inl e) = c.src e := rfl
lemma extChoices_tgt_inl (e : c.E) : (extChoices ψ c).tgt (Sum.inl e) = c.tgt e := rfl
lemma extChoices_g_inl (e : c.E) : (extChoices ψ c).g (Sum.inl e) = c.g e := rfl
lemma extChoices_root : (extChoices ψ c).root = c.root := rfl
lemma extChoices_par (v : c.V) : (extChoices ψ c).par v = (c.par v).map Sum.inl := rfl
lemma extChoices_depth (v : c.V) : (extChoices ψ c).depth v = c.depth v := rfl

lemma extChoices_Gv (v : c.V) : (extChoices ψ c).Gv v = c.Gv v :=
  ψ.stabilizer_fV (c.vrep v)

lemma extChoices_Ge_inl (e : c.E) : (extChoices ψ c).Ge (Sum.inl e) = c.Ge e := by
  change stabilizer G (GV.edgeOf K' (ψ.fE (GV.edgeVal X (c.erep e)))) = stabilizer G (c.erep e)
  rw [GV.stabilizer_edgeOf, ψ.stabilizer_fE, GV.stabilizer_edges]

lemma extChoices_Ge_inr (hfree : ∀ e : K'.E, e ∉ range ψ.fE → stabilizer G e = ⊥)
    (q : ExtIdx ψ) : (extChoices ψ c).Ge (Sum.inr q) = ⊥ := by
  change stabilizer G (GV.edgeOf K' (extEdge ψ c q)) = ⊥
  rw [GV.stabilizer_edgeOf]
  exact hfree _ (extEdge_not_mem ψ c q)

lemma extChoices_mem_range_iff (e : (extChoices ψ c).E) :
    GV.edgeVal K' ((extChoices ψ c).erep e) ∈ range ψ.fE ↔ e.isLeft :=
  extErep_mem_range_iff ψ c e

instance [Finite c.V] : Finite (extChoices ψ c).V := inferInstanceAs (Finite c.V)
instance [Finite c.E] [Finite K'.E] : Finite (extChoices ψ c).E :=
  inferInstanceAs (Finite (c.E ⊕ ExtIdx ψ))
instance [Fintype c.V] : Fintype (extChoices ψ c).V := inferInstanceAs (Fintype c.V)
noncomputable instance [Finite c.E] [Finite K'.E] : Fintype (extChoices ψ c).E :=
  Fintype.ofFinite _

/-- **Step data in the extension** (item 5): every edge of `K'` is a translate of a chosen
representative, and it lies in the image of `X` iff its index is a class of `X`. -/
lemma extChoices_exists_step (f : K'.E) : ∃ (e : (extChoices ψ c).E) (a : G),
    f = a • GV.edgeVal K' ((extChoices ψ c).erep e) ∧ (f ∈ range ψ.fE ↔ e.isLeft) := by
  obtain ⟨e, a, he⟩ := IsGGraph.Choices.exists_edge_step (extChoices ψ c) f
  refine ⟨e, a, he, ?_⟩
  rw [he, ψ.smul_mem_range_iff, extChoices_mem_range_iff]

/-- **Existence form of the extension**: downstream proofs use only these
properties. -/
theorem exists_extChoices (hfree : ∀ e : K'.E, e ∉ range ψ.fE → stabilizer G e = ⊥) :
    ∃ c' : Choices.{0, 0, 1, 0, 0} G K'.GV, ∃ (iv : c.V ≃ c'.V) (ie : c.E ↪ c'.E),
      c'.root = iv c.root ∧
      (∀ v, (c'.vrep (iv v) : K'.V) = ψ.fV (c.vrep v)) ∧
      (∀ v, c'.par (iv v) = (c.par v).map ie) ∧
      (∀ v, c'.depth (iv v) = c.depth v) ∧
      (∀ e, GV.edgeVal K' (c'.erep (ie e)) = ψ.fE (GV.edgeVal X (c.erep e))) ∧
      (∀ e, c'.src (ie e) = iv (c.src e)) ∧
      (∀ e, c'.tgt (ie e) = iv (c.tgt e)) ∧
      (∀ e, c'.g (ie e) = c.g e) ∧
      (∀ v, c'.Gv (iv v) = c.Gv v) ∧
      (∀ e, c'.Ge (ie e) = c.Ge e) ∧
      (∀ e', e' ∉ range ie → c'.Ge e' = ⊥) ∧
      (∀ e', e' ∈ range ie ↔ GV.edgeVal K' (c'.erep e') ∈ range ψ.fE) ∧
      (Finite c.V → Finite c'.V) ∧ (Finite c.E → Finite K'.E → Finite c'.E) := by
  refine ⟨extChoices ψ c, Equiv.refl _, ⟨Sum.inl, Sum.inl_injective⟩, rfl, fun _ => rfl,
    fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl,
    extChoices_Gv ψ c, extChoices_Ge_inl ψ c, ?_, ?_, fun h => inferInstanceAs (Finite c.V),
    fun h1 h2 => inferInstanceAs (Finite (c.E ⊕ ExtIdx ψ))⟩
  · rintro (e | q) he
    · exact absurd ⟨e, rfl⟩ he
    · exact extChoices_Ge_inr ψ c hfree q
  · intro e'
    rw [extChoices_mem_range_iff]
    rcases e' with e | q
    · simp only [Sum.isLeft_inl, iff_true]
      exact ⟨e, rfl⟩
    · simp only [Sum.isLeft_inr, Bool.false_eq_true, iff_false]
      rintro ⟨e, he⟩
      exact Sum.inl_ne_inr he

/-! #### Counting for `CombRepThm` (item 2) -/

include ψ in
/-- **Non-tree edge classes of choices for `K'` = 2-cell orbits**, under the hypotheses of
`CombRepThm` and `IsOSGraph X` (any choices `c'` for `K'`, in particular `extChoices ψ c`). -/
theorem card_nonTree_of_combRep [Finite K'.V] [Finite K'.E] (hX : IsOSGraph X)
    (hcount : (Nat.card (orbitRel.Quotient G K'.F) : ℤ) =
      Nat.card (orbitRel.Quotient G K'.E) - Nat.card (orbitRel.Quotient G X.E) + 1)
    (c' : Choices.{0, 0, 1, 0, 0} G K'.GV) :
    Nat.card {e : c'.E // ∀ v, c'.par v ≠ some e} = Nat.card (orbitRel.Quotient G K'.F) := by
  have h := c'.card_nonTree_orbits
  rw [← ψ.card_orbits_V, hX.orbits] at h
  have : (Nat.card {e : c'.E // ∀ v, c'.par v ≠ some e} : ℤ) =
      Nat.card (orbitRel.Quotient G K'.F) := by rw [h, hcount]
  exact_mod_cast this

/-- **Brown data for `K'`** (item 3). -/
theorem extChoices_isBrownDataFor : (extChoices ψ c).toBrownData.IsBrownDataFor K' :=
  (extChoices ψ c).isBrownDataFor

end CDCompact.Comb.CombComplex
