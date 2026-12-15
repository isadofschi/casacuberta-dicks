/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Defs
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1Map
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkOps

/-!
# Basic facts on the combinatorial `π₁`

Shared helpers on the free groupoid of a complex and on `pi1 = graphPi1 / rels`, used across the
project.

* Groupoid identities: `ginv_ginv`, `gpd_inv_comp_cancel`, `gpd_conj_eq`, `gpd_conj_mul`, `gpd_conj_back`
  (`ginv_comp`, `ginv_eqToHom` are in `CDCompact.Comb.Pi1Map`).
* `toGraphPi1`: a loop as an element of `graphPi1` (explicit, to pick the `IsGGraph.EndHom` group
  and not Mathlib's `Groupoid.vertexGroup`).
* Relations: `conj_mem_relSet` (`relSet` is conjugation-closed), `rels_le_of_relSet_subset`,
  `rels_le_closure`, `mem_rels_transport`, `killed_of_mem_rels`, `mem_rels_of_killed`.
* Change of base point: `conjHom`, `mem_rels_of_conj`, `rels_eq_top_transport`,
  `subsingleton_pi1_of`, `simplyConnected_of_rels_eq_top`.
* Connectivity: `prop_of_hom` (a vertex property invariant along edges is invariant along
  morphisms of the free groupoid), `Reach` (edge-walk reachability), `reach_of_connected`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.Comb

/-! ### Groupoid identities -/

section Gpd

variable {C : Type*} [Groupoid C]

lemma ginv_ginv {a b : C} (f : a ⟶ b) : Groupoid.inv (Groupoid.inv f) = f := by
  simp [Groupoid.inv_eq_inv]

lemma gpd_inv_comp_cancel {a b d : C} (p : a ⟶ b) (q : b ⟶ d) :
    Groupoid.inv p ≫ p ≫ q = q := by
  rw [← Category.assoc, Groupoid.inv_comp, Category.id_comp]

lemma gpd_conj_eq {a b : C} (c : a ⟶ a) (p : a ⟶ b) (l : b ⟶ b) :
    Groupoid.inv c ≫ (p ≫ l ≫ Groupoid.inv p) ≫ c =
      (Groupoid.inv c ≫ p) ≫ l ≫ Groupoid.inv (Groupoid.inv c ≫ p) := by
  simp [Groupoid.inv_eq_inv]

lemma gpd_conj_mul {a b : C} (u : a ⟶ b) (g h : a ⟶ a) :
    Groupoid.inv u ≫ (h ≫ g) ≫ u = (Groupoid.inv u ≫ h ≫ u) ≫ (Groupoid.inv u ≫ g ≫ u) := by
  simp [Groupoid.inv_eq_inv]

lemma gpd_conj_back {a b : C} (p : a ⟶ b) (y : b ⟶ b) :
    Groupoid.inv p ≫ (p ≫ y ≫ Groupoid.inv p) ≫ p = y := by
  simp [Groupoid.inv_eq_inv]

end Gpd

/-! ### Relations -/

variable {G : Type} [Group G]

/-- A loop at `v₀`, as an element of `graphPi1`. -/
def toGraphPi1 (Y : CombComplex G) (v₀ : Y.V) (f : vtx Y v₀ ⟶ vtx Y v₀) : graphPi1 Y v₀ := f

section Rels

variable {L : CombComplex G}

/-- `relSet` is closed under conjugation. -/
lemma conj_mem_relSet {x : L.V} {a : graphPi1 L x} (ha : a ∈ relSet L x) (c : graphPi1 L x) :
    c * a * c⁻¹ ∈ relSet L x := by
  obtain ⟨σ, p, rfl⟩ := ha
  refine ⟨σ, Groupoid.inv (c : vtx L x ⟶ vtx L x) ≫ p, ?_⟩
  change Groupoid.inv (c : vtx L x ⟶ vtx L x) ≫ ((p ≫ loop L σ ≫ Groupoid.inv p) ≫
    (c : vtx L x ⟶ vtx L x)) = _
  exact gpd_conj_eq _ _ _

/-- The normal closure of `relSet` is below any subgroup containing `relSet`. -/
lemma rels_le_of_relSet_subset {x : L.V} {M : Subgroup (graphPi1 L x)}
    (h : relSet L x ⊆ M) : rels L x ≤ M := by
  show Subgroup.closure (Group.conjugatesOfSet (relSet L x)) ≤ M
  rw [Subgroup.closure_le]
  intro g hg
  rw [Group.mem_conjugatesOfSet_iff] at hg
  obtain ⟨a, ha, hc⟩ := hg
  obtain ⟨c, rfl⟩ := isConj_iff.mp hc
  exact h (conj_mem_relSet ha c)

/-- The normal closure of `relSet` is its closure. -/
lemma rels_le_closure (x₀ : L.V) : rels L x₀ ≤ Subgroup.closure (relSet L x₀) :=
  rels_le_of_relSet_subset Subgroup.subset_closure

lemma mem_rels_transport (L : CombComplex G) {a b : L.V} (h : a = b)
    (m : vtx L a ⟶ vtx L a) (hm : toGraphPi1 L a m ∈ rels L a) :
    toGraphPi1 L b (eqToHom (congrArg (vtx L) h.symm) ≫ m ≫ eqToHom (congrArg (vtx L) h)) ∈
      rels L b := by
  subst h; simpa [toGraphPi1] using hm

/-- Conjugation of vertex groups along a path, as a homomorphism. -/
def conjHom {x w : L.V} (a : vtx L x ⟶ vtx L w) : graphPi1 L x →* graphPi1 L w where
  toFun g := (Groupoid.inv a ≫ (g : vtx L x ⟶ vtx L x) ≫ a : vtx L w ⟶ vtx L w)
  map_one' := by
    change Groupoid.inv a ≫ 𝟙 _ ≫ a = 𝟙 _
    simp [Groupoid.inv_eq_inv]
  map_mul' g h := by
    change Groupoid.inv a ≫ ((h : vtx L x ⟶ vtx L x) ≫ g) ≫ a =
      (Groupoid.inv a ≫ (h : vtx L x ⟶ vtx L x) ≫ a) ≫ (Groupoid.inv a ≫ g ≫ a)
    exact gpd_conj_mul _ _ _

lemma conjHom_surjective {x w : L.V} (a : vtx L x ⟶ vtx L w) :
    Function.Surjective (conjHom a) := fun y =>
  ⟨(a ≫ (y : vtx L w ⟶ vtx L w) ≫ Groupoid.inv a : vtx L x ⟶ vtx L x),
    gpd_conj_back a (y : vtx L w ⟶ vtx L w)⟩

/-- **Change of base point** for relators. -/
lemma mem_rels_of_conj {x w : L.V} (a : vtx L x ⟶ vtx L w) (ℓ : vtx L w ⟶ vtx L w)
    (h : toEnd (a ≫ ℓ ≫ Groupoid.inv a) ∈ rels L x) : toEnd ℓ ∈ rels L w := by
  have hle : rels L x ≤ (rels L w).comap (conjHom a) := by
    refine Subgroup.normalClosure_le_normal ?_
    rintro r ⟨σ, p, rfl⟩
    refine Subgroup.subset_normalClosure ⟨σ, Groupoid.inv a ≫ p, ?_⟩
    change Groupoid.inv a ≫ (p ≫ loop L σ ≫ Groupoid.inv p) ≫ a = _
    simp [Groupoid.inv_eq_inv]
  have := hle h
  rw [Subgroup.mem_comap] at this
  convert this using 1
  change ℓ = Groupoid.inv a ≫ (a ≫ ℓ ≫ Groupoid.inv a) ≫ a
  simp [Groupoid.inv_eq_inv]

/-- A loop in the relations at its own base point dies seen from any base point. -/
lemma killed_of_mem_rels {w₀ b : L.V} {ℓ : vtx L b ⟶ vtx L b}
    (h : toGraphPi1 L b ℓ ∈ rels L b) : Killed L w₀ ℓ := by
  intro p
  have h' : toEnd (Groupoid.inv p ≫ (p ≫ ℓ ≫ Groupoid.inv p) ≫
      Groupoid.inv (Groupoid.inv p)) ∈ rels L b := by
    convert h using 1
    change Groupoid.inv p ≫ (p ≫ ℓ ≫ Groupoid.inv p) ≫ Groupoid.inv (Groupoid.inv p) = ℓ
    simp [Groupoid.inv_eq_inv]
  exact mem_rels_of_conj (Groupoid.inv p) _ h'

/-- A loop dying from its own base point lies in the relations. -/
lemma mem_rels_of_killed {b : L.V} {ℓ : vtx L b ⟶ vtx L b} (h : Killed L b ℓ) :
    toGraphPi1 L b ℓ ∈ rels L b := by
  have e : tether L b (𝟙 _) ℓ = toGraphPi1 L b ℓ := by
    show 𝟙 _ ≫ ℓ ≫ Groupoid.inv (𝟙 _) = ℓ
    simp [Groupoid.inv_eq_inv]
  rw [← e]; exact h _

/-- `π₁` is trivial when every loop is a relator. -/
lemma subsingleton_pi1_of {w : L.V} (h : ∀ g : graphPi1 L w, g ∈ rels L w) :
    Subsingleton (pi1 L w) := by
  refine ⟨fun a b => ?_⟩
  induction a using QuotientGroup.induction_on
  induction b using QuotientGroup.induction_on
  exact QuotientGroup.eq.mpr (h _)

end Rels

variable (K : CombComplex G)

/-- Triviality of `π₁` does not depend on the base point. -/
lemma rels_eq_top_transport {v₀ v : K.V} (p : vtx K v₀ ⟶ vtx K v) (h : rels K v₀ = ⊤) :
    rels K v = ⊤ := by
  rw [eq_top_iff]
  intro x _
  refine mem_rels_of_conj p (x : vtx K v ⟶ vtx K v) ?_
  rw [h]; exact Subgroup.mem_top _

/-- `π₁` is trivial at every base point, and the complex is connected. -/
lemma simplyConnected_of_rels_eq_top (v₀ : K.V) (c : ∀ v : K.V, vtx K v₀ ⟶ vtx K v)
    (h : rels K v₀ = ⊤) : SimplyConnected K :=
  ⟨⟨⟨v₀⟩, fun v w => ⟨Groupoid.inv (c v) ≫ c w⟩⟩, fun v =>
    subsingleton_pi1_of fun g => (rels_eq_top_transport K (c v) h).symm ▸ Subgroup.mem_top g⟩

/-! ### Connectivity -/

variable {K}

/-- A property of vertices that is invariant along every edge is invariant along every morphism of
the free groupoid. -/
lemma prop_of_hom (P : K.V → Prop) (hP : ∀ e : K.E, P (K.src e) ↔ P (K.tgt e)) {x y : K.V}
    (f : vtx K x ⟶ vtx K y) (hx : P x) : P y := by
  let φ : Prefunctor K.V (Discrete Prop) :=
    { obj := fun x => Discrete.mk (P x)
      map := fun {x y} e => by
        obtain ⟨e, hx, hy⟩ := e
        subst hx; subst hy
        exact eqToHom (congrArg Discrete.mk (propext (hP e))) }
  have h3 : P x = P y :=
    Discrete.eq_of_hom (X := Discrete.mk (P x)) (Y := Discrete.mk (P y))
      ((Quiver.FreeGroupoid.lift φ).map f)
  exact h3 ▸ hx

section Reach

variable {V E : Type} (src tgt : E → V)

/-- `z` is reachable from `x` by an edge walk. -/
def Reach (x z : V) : Prop := ∃ l, IsWalk src tgt x l ∧ walkEnd src tgt x l = z

lemma reach_step (e : E) (x : V) : Reach src tgt x (src e) ↔ Reach src tgt x (tgt e) := by
  constructor
  · rintro ⟨l, h1, h2⟩
    refine ⟨l ++ [(e, true)], (isWalk_append _ _ _).2 ⟨h1, ?_⟩, ?_⟩
    · simp [IsWalk, h2, stStart]
    · rw [walkEnd_append, h2]; simp [walkEnd, stEnd]
  · rintro ⟨l, h1, h2⟩
    refine ⟨l ++ [(e, false)], (isWalk_append _ _ _).2 ⟨h1, ?_⟩, ?_⟩
    · simp [IsWalk, h2, stStart]
    · rw [walkEnd_append, h2]; simp [walkEnd, stEnd]

end Reach

/-- In a connected complex, every vertex is reachable by an edge walk. -/
lemma reach_of_connected (hK : Connected K) (a y : K.V) : Reach K.src K.tgt a y := by
  obtain ⟨f⟩ := hK.2 a y
  exact prop_of_hom (Reach K.src K.tgt a) (fun e => reach_step K.src K.tgt e a) f
    ⟨[], trivial, rfl⟩

end CDCompact.Comb
