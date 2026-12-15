/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.HomotopyAPI
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Cells
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Interval
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.EdgeLift
import CDCompact.CD.OSGraph.Defs
import TauCeti.Topology.CWComplex.Classical.Quotient
import TauCeti.Topology.CWComplex.Classical.Subcomplex
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic

/-!
# Extending equivariant maps and homotopies over free `1`-cells

Let `h : IsOSGraphPlus G C A J`: the cells of `C` outside the invariant subcomplex `A` are free
`1`-cells, and the vertices of `C` lie in `A`. Fix a *transversal* of the free cells
(`Transversal`): a family `rep i` of free `1`-cells meeting every `G`-orbit of free cells exactly
once. Then every point `x ∉ A` is `g • y` for a unique pair `(i, g)` with `y` in the open cell
`rep i` (`Transversal.exists_decomp`, `Transversal.decomp_unique`).

Consequently a `G`-map on `Z × C` (`Z` locally compact, with trivial action) is the same as a
`G`-map on `Z × A` together with, for each `i`, a map `Z × I → Y` along the edge path of `rep i`
with the right values at the endpoints (`extFun`). Continuity comes from the weak topology of `C`
relative to `A` (`TauCeti.continuous_prod_complex_iff` applied to
`Subcomplex.relCWComplex A`); since characteristic maps are not assumed equivariant, a closed
cell `g • rep i` is handled by translating it back to `rep i`, whose closed cell is a quotient of
the unit interval by the edge path (loops allowed).

Main declarations:

* `Transversal h ι`, `Transversal.ofOrbits` (from the orbit quotient in `IsOSGraphPlus`),
  `Transversal.reindex`;
* `Transversal.funext_of_isGMap`: equivariant maps agreeing on `A` and on the representative
  edges agree;
* `extMap`: extension of a `G`-map `A → Y` over the free cells, given paths along the
  representative edges;
* `extHomotopy`: a `G`-homotopy `F₀ ≃ F₁` from one on `A` and squares along the representative
  edges.

## Source

Extension lemmas for the proof of [SC25, Prop. 3.4].
-/

open Set Metric Topology Topology.RelCWComplex unitInterval

namespace CDCompact.Equivariant

/-! ### Transversals of the free cells -/

variable {G : Type} [Group G] {J : Type} {X : Type} [TopologicalSpace X] [T2Space X]
  {C : Set X} [CWComplex C] [MulAction G C] {A : CWComplex.Subcomplex C}

/-- A transversal of the orbits of free `1`-cells of an `XOS^{+J}`: one representative in every
orbit of cells outside `A`. -/
structure Transversal (h : IsOSGraphPlus G C A J) (ι : Type) where
  /-- The representative cells. -/
  rep : ι → cell C 1
  rep_notMem : ∀ i, rep i ∉ A.I 1
  exists_smul : ∀ j : cell C 1, j ∉ A.I 1 → ∃ i, ∃ g : G, Smith.cellSmul h.adm g (rep i) = j
  eq_of_smul : ∀ i i' (g : G), Smith.cellSmul h.adm g (rep i) = rep i' → i = i'

section Points

variable (h : IsOSGraphPlus G C A J)
include h

lemma notMem_smul {x : C} (hx : (x : X) ∉ (A : Set X)) (g : G) :
    ((g • x : C) : X) ∉ (A : Set X) := fun hgx => hx (by
  have := h.invariant g⁻¹ _ hgx
  rwa [inv_smul_smul] at this)

lemma eq_one_of_smul_eq {x : C} (hx : (x : X) ∉ (A : Set X)) {g : G} (hg : g • x = x) : g = 1 := by
  have hmem : g ∈ MulAction.stabilizer G x := hg
  rw [h.free x hx] at hmem
  exact hmem

lemma ept0_mem (j : cell C 1) : ept0 j ∈ (A : Set X) := by
  obtain ⟨i, hi⟩ := ept0_zeroCell j
  exact h.vertices i (by rw [hi]; exact Set.mem_singleton _)

lemma ept1_mem (j : cell C 1) : ept1 j ∈ (A : Set X) := by
  obtain ⟨i, hi⟩ := ept1_zeroCell j
  exact h.vertices i (by rw [hi]; exact Set.mem_singleton _)

lemma edgePath_zero_mem (j : cell C 1) : edgePath j 0 ∈ (A : Set X) := by
  rw [edgePath_zero]; exact ept0_mem h j

lemma edgePath_one_mem (j : cell C 1) : edgePath j 1 ∈ (A : Set X) := by
  rw [edgePath_one]; exact ept1_mem h j

/-- A point of a closed `1`-cell outside its open cell lies in `A`. -/
lemma mem_of_mem_closedCell {j : cell C 1} {x : X} (hx : x ∈ closedCell 1 j)
    (hxo : x ∉ openCell 1 j) : x ∈ (A : Set X) := by
  rcases eq_edgePath_of_mem_closedCell j hx hxo with rfl | rfl
  · exact edgePath_zero_mem h j
  · exact edgePath_one_mem h j

/-- A point outside `A` lies in an open `1`-cell. -/
lemma exists_openCell_one (x : C) (hx : (x : X) ∉ (A : Set X)) :
    ∃ j : cell C 1, (x : X) ∈ openCell 1 j := by
  have hx' : (x : X) ∈ ⋃ (n : ℕ) (j : cell C n), openCell n j := by
    rw [CWComplex.iUnion_openCell_eq_complex (C := C)]; exact x.2
  simp only [mem_iUnion] at hx'
  obtain ⟨n, j, hj⟩ := hx'
  match n, j, hj with
  | 0, j, hj => exact absurd (h.vertices j hj) hx
  | 1, j, hj => exact ⟨j, hj⟩
  | n + 2, j, _ => exact ((h.dim (n + 2) (by omega)).false j).elim

end Points

namespace Transversal

variable {h : IsOSGraphPlus G C A J} {ι : Type} (T : Transversal h ι)

lemma exists_decomp (x : C) (hx : (x : X) ∉ (A : Set X)) :
    ∃ p : ι × G, ((p.2⁻¹ • x : C) : X) ∈ openCell 1 (T.rep p.1) := by
  obtain ⟨j, hj⟩ := exists_openCell_one h x hx
  have hjA : j ∉ A.I 1 := fun hjA => hx (CWComplex.Subcomplex.openCell_subset_of_mem A hjA hj)
  obtain ⟨i, g, hg⟩ := T.exists_smul j hjA
  refine ⟨(i, g), ?_⟩
  have := Smith.cellSmul_spec h.adm g⁻¹ j x hj
  rw [Smith.cellSmul_inv_eq h.adm hg] at this
  exact this

lemma decomp_unique {x : C} (hx : (x : X) ∉ (A : Set X)) {i i' : ι} {g g' : G}
    (h1 : ((g⁻¹ • x : C) : X) ∈ openCell 1 (T.rep i))
    (h2 : ((g'⁻¹ • x : C) : X) ∈ openCell 1 (T.rep i')) : i = i' ∧ g = g' := by
  have hk : (g'⁻¹ * g) • (g⁻¹ • x) = g'⁻¹ • x := by
    rw [mul_smul, smul_inv_smul]
  have h3 := Smith.cellSmul_spec h.adm (g'⁻¹ * g) (T.rep i) _ h1
  have h3' : ((g'⁻¹ • x : C) : X) ∈ openCell 1 (Smith.cellSmul h.adm (g'⁻¹ * g) (T.rep i)) := by
    rw [← hk]; exact h3
  have hc : Smith.cellSmul h.adm (g'⁻¹ * g) (T.rep i) = T.rep i' := eq_of_mem_openCell h3' h2
  have hii := T.eq_of_smul _ _ _ hc
  subst hii
  refine ⟨rfl, ?_⟩
  have hfix : (g'⁻¹ * g) • (g⁻¹ • x) = g⁻¹ • x :=
    h.adm.fix_of_smul_openCell _ 1 (T.rep i) _ h1 (by rw [hk]; exact h2)
  exact (inv_mul_eq_one.mp (eq_one_of_smul_eq h (notMem_smul h hx g⁻¹) hfix)).symm

lemma rep_mem_A_or (i : ι) {x : C} (hx : (x : X) ∈ openCell 1 (T.rep i)) :
    (x : X) ∉ (A : Set X) := Set.disjoint_left.mp
      (CWComplex.Subcomplex.disjoint_openCell_subcomplex_of_notMem A (T.rep_notMem i)) hx

/-- Equivariant maps agreeing on `A` and on the representative edges agree. -/
theorem funext_of_isGMap {Y : Type*} [MulAction G Y] {F₁ F₂ : C → Y}
    (h1 : ∀ (g : G) x, F₁ (g • x) = g • F₁ x) (h2 : ∀ (g : G) x, F₂ (g • x) = g • F₂ x)
    (hA : ∀ x : C, (x : X) ∈ (A : Set X) → F₁ x = F₂ x)
    (hE : ∀ i t, F₁ (edgePt (T.rep i) t) = F₂ (edgePt (T.rep i) t)) : F₁ = F₂ := by
  funext x
  by_cases hx : (x : X) ∈ (A : Set X)
  · exact hA x hx
  obtain ⟨⟨i, g⟩, hd⟩ := T.exists_decomp x hx
  have hcl : ((g⁻¹ • x : C) : X) ∈ closedCell 1 (T.rep i) := openCell_subset_closedCell _ _ hd
  rw [← range_edgePath] at hcl
  obtain ⟨t, ht⟩ := hcl
  have ht' : edgePt (T.rep i) t = g⁻¹ • x := Subtype.ext ht
  calc F₁ x = F₁ (g • g⁻¹ • x) := by rw [smul_inv_smul]
    _ = g • F₁ (g⁻¹ • x) := h1 _ _
    _ = g • F₂ (g⁻¹ • x) := by rw [← ht', hE]
    _ = F₂ (g • g⁻¹ • x) := (h2 _ _).symm
    _ = F₂ x := by rw [smul_inv_smul]

end Transversal

/-! ### Transversals from the orbit quotient -/

section OfOrbits

variable (h : IsOSGraphPlus G C A J)

/-- The orbit quotient of the free `1`-cells, as in `IsOSGraphPlus.orbits`. -/
abbrev FreeOrbits : Type :=
  Quot (fun j j' : {j : cell C 1 // j ∉ A.I 1} => ∃ g : G, Smith.cellSmul h.adm g j.1 = j'.1)

lemma exists_smul_of_eqvGen {a b : {j : cell C 1 // j ∉ A.I 1}}
    (hab : Relation.EqvGen
      (fun j j' : {j : cell C 1 // j ∉ A.I 1} => ∃ g : G, Smith.cellSmul h.adm g j.1 = j'.1) a b) :
    ∃ g : G, Smith.cellSmul h.adm g a.1 = b.1 := by
  induction hab with
  | rel _ _ hr => exact hr
  | refl a => exact ⟨1, Smith.cellSmul_one h.adm _⟩
  | symm _ _ _ ih =>
    obtain ⟨g, hg⟩ := ih
    exact ⟨g⁻¹, Smith.cellSmul_inv_eq h.adm hg⟩
  | trans _ _ _ _ _ ih1 ih2 =>
    obtain ⟨g₁, hg₁⟩ := ih1
    obtain ⟨g₂, hg₂⟩ := ih2
    exact ⟨g₂ * g₁, by rw [Smith.cellSmul_mul, hg₁, hg₂]⟩

/-- The transversal given by representatives of the orbit quotient. -/
noncomputable def Transversal.ofOrbits : Transversal h (FreeOrbits h) where
  rep q := (Quot.out q).1
  rep_notMem q := (Quot.out q).2
  exists_smul j hj := by
    refine ⟨Quot.mk _ ⟨j, hj⟩, ?_⟩
    exact exists_smul_of_eqvGen h (Quot.eqvGen_exact (Quot.out_eq (Quot.mk _ ⟨j, hj⟩)))
  eq_of_smul i i' g hg := by
    rw [← Quot.out_eq i, ← Quot.out_eq i']
    exact Quot.sound ⟨g, hg⟩

end OfOrbits

/-- Reindex a transversal along an equivalence. -/
def Transversal.reindex {h : IsOSGraphPlus G C A J} {ι ι' : Type} (T : Transversal h ι)
    (e : ι' ≃ ι) : Transversal h ι' where
  rep i := T.rep (e i)
  rep_notMem i := T.rep_notMem _
  exists_smul j hj := by
    obtain ⟨i, g, hg⟩ := T.exists_smul j hj
    exact ⟨e.symm i, g, by simpa using hg⟩
  eq_of_smul i i' g hg := e.injective (T.eq_of_smul _ _ g hg)

/-! ### The extension -/

section Extension

variable {h : IsOSGraphPlus G C A J} {ι : Type} (T : Transversal h ι)
  [MulAction G (A : Set X)]
  {Z Y : Type*} [TopologicalSpace Z] [TopologicalSpace Y] [MulAction G Y]

open Classical in
/-- The extension of `f : Z × A → Y` over the free cells, given `S i : Z × I → Y` along the
representative edges: `x = g • y` with `y` in the open cell `rep i` goes to
`g • S i (z, t)` where `y` is the point `t` of the edge path. -/
noncomputable def extFun (f : Z × (A : Set X) → Y) (S : ι → Z × I → Y) (p : Z × C) : Y :=
  if hx : (p.2 : X) ∈ (A : Set X) then f (p.1, ⟨p.2, hx⟩)
  else (T.exists_decomp p.2 hx).choose.2 •
    liftEdge (T.rep (T.exists_decomp p.2 hx).choose.1) (S (T.exists_decomp p.2 hx).choose.1)
      (p.1, (((T.exists_decomp p.2 hx).choose.2⁻¹ • p.2 : C) : X))

variable (f : Z × (A : Set X) → Y) (S : ι → Z × I → Y)

lemma extFun_of_mem {z : Z} {x : C} (hx : (x : X) ∈ (A : Set X)) :
    extFun T f S (z, x) = f (z, ⟨x, hx⟩) := dif_pos hx

lemma extFun_sub (z : Z) (a : (A : Set X)) : extFun T f S (z, subToC A a) = f (z, a) :=
  extFun_of_mem T f S a.2

lemma extFun_of_decomp {z : Z} {x : C} (hx : (x : X) ∉ (A : Set X)) {i : ι} {g : G}
    (hd : ((g⁻¹ • x : C) : X) ∈ openCell 1 (T.rep i)) :
    extFun T f S (z, x) = g • liftEdge (T.rep i) (S i) (z, ((g⁻¹ • x : C) : X)) := by
  have hs := (T.exists_decomp x hx).choose_spec
  obtain ⟨h1, h2⟩ := T.decomp_unique hx hs hd
  simp only [extFun, dif_neg hx]
  rw [h1, h2]

variable (hAct : ∀ (g : G) (a : (A : Set X)), subToC A (g • a) = g • subToC A a)
  (hf : ∀ (z : Z) (g : G) (a : (A : Set X)), f (z, g • a) = g • f (z, a))
  (hSa : ∀ i z (a : (A : Set X)), (a : X) = edgePath (T.rep i) 0 → S i (z, 0) = f (z, a))
  (hSb : ∀ i z (a : (A : Set X)), (a : X) = edgePath (T.rep i) 1 → S i (z, 1) = f (z, a))

include hSa hSb in
lemma S_ends (i : ι) (z : Z) (he : edgePath (T.rep i) 0 = edgePath (T.rep i) 1) :
    S i (z, 0) = S i (z, 1) := by
  rw [hSa i z ⟨_, edgePath_zero_mem h (T.rep i)⟩ rfl,
    hSb i z ⟨_, edgePath_one_mem h (T.rep i)⟩ rfl]
  congr 2
  exact Subtype.ext he

include hAct hf hSa hSb in
/-- On the closed cell `j = g • rep i`, the extension is `g • (S i)` read through `g⁻¹`. -/
lemma extFun_closedCell {j : cell C 1} {i : ι} {g : G}
    (hj : Smith.cellSmul h.adm g (T.rep i) = j) (z : Z) (x : C)
    (hx : (x : X) ∈ closedCell 1 j) :
    extFun T f S (z, x) = g • liftEdge (T.rep i) (S i) (z, ((g⁻¹ • x : C) : X)) := by
  have hj' := Smith.cellSmul_inv_eq h.adm hj
  by_cases hxo : (x : X) ∈ openCell 1 j
  · have hd : ((g⁻¹ • x : C) : X) ∈ openCell 1 (T.rep i) := by
      have := Smith.cellSmul_spec h.adm g⁻¹ j x hxo
      rw [hj'] at this; exact this
    have hxA : (x : X) ∉ (A : Set X) := by
      intro hxA
      exact T.rep_mem_A_or i hd (h.invariant g⁻¹ x hxA)
    exact extFun_of_decomp T f S hxA hd
  · have hxA : (x : X) ∈ (A : Set X) := mem_of_mem_closedCell h hx hxo
    have hy : ((g⁻¹ • x : C) : X) ∈ closedCell 1 (T.rep i) := by
      have := Smith.smul_mem_ccell h.adm (g := g⁻¹) (x := x) hx
      rw [hj'] at this; exact this
    have hyA : ((g⁻¹ • x : C) : X) ∈ (A : Set X) := h.invariant g⁻¹ x hxA
    have hyo : ((g⁻¹ • x : C) : X) ∉ openCell 1 (T.rep i) := fun ho => T.rep_mem_A_or i ho hyA
    have hga : g • (⟨_, hyA⟩ : (A : Set X)) = ⟨x, hxA⟩ := by
      apply Subtype.ext
      have := congrArg Subtype.val (hAct g ⟨_, hyA⟩)
      simp only [coe_subToC] at this
      rw [this]
      show ((g • g⁻¹ • x : C) : X) = x
      rw [smul_inv_smul]
    rw [extFun_of_mem T f S hxA, ← hga, hf]
    congr 1
    rcases eq_edgePath_of_mem_closedCell (T.rep i) hy hyo with he | he
    · have e1 : liftEdge (T.rep i) (S i) (z, ((g⁻¹ • x : C) : X)) = S i (z, 0) := by
        rw [he, liftEdge_edgePath _ _ (fun z => S_ends T f S hSa hSb i z) z 0]
      rw [e1]
      exact (hSa i z _ he).symm
    · have e1 : liftEdge (T.rep i) (S i) (z, ((g⁻¹ • x : C) : X)) = S i (z, 1) := by
        rw [he, liftEdge_edgePath _ _ (fun z => S_ends T f S hSa hSb i z) z 1]
      rw [e1]
      exact (hSb i z _ he).symm

include hAct hf hSa hSb in
lemma extFun_edge (z : Z) (i : ι) (t : I) :
    extFun T f S (z, edgePt (T.rep i) t) = S i (z, t) := by
  rw [extFun_closedCell T f S hAct hf hSa hSb (Smith.cellSmul_one h.adm (T.rep i)) z _
    (edgePath_mem_closedCell _ t), inv_one, one_smul, one_smul]
  exact liftEdge_edgePath _ _ (fun z => S_ends T f S hSa hSb i z) z t

include hAct hf in
lemma extFun_smul (z : Z) (g : G) (x : C) : extFun T f S (z, g • x) = g • extFun T f S (z, x) := by
  by_cases hx : (x : X) ∈ (A : Set X)
  · have hgx : ((g • x : C) : X) ∈ (A : Set X) := h.invariant g x hx
    rw [extFun_of_mem T f S hgx, extFun_of_mem T f S hx, ← hf]
    congr 2
    apply Subtype.ext
    exact (congrArg Subtype.val (hAct g ⟨x, hx⟩)).symm
  · obtain ⟨⟨i, k⟩, hd⟩ := T.exists_decomp x hx
    have hgx := notMem_smul h hx g
    have e : (g * k)⁻¹ • (g • x) = k⁻¹ • x := by rw [mul_inv_rev, mul_smul, inv_smul_smul]
    have hd' : (((g * k)⁻¹ • (g • x) : C) : X) ∈ openCell 1 (T.rep i) := by rw [e]; exact hd
    rw [extFun_of_decomp T f S hgx hd', extFun_of_decomp T f S hx hd, e, mul_smul]

include hAct hf hSa hSb in
theorem continuous_extFun [LocallyCompactSpace Z] (hY : ∀ g : G, Continuous fun y : Y => g • y)
    (hfc : Continuous f) (hSc : ∀ i, Continuous (S i)) : Continuous (extFun T f S) := by
  rw [@TauCeti.continuous_prod_complex_iff X _ _ C (A : Set X)
    (Topology.RelCWComplex.Subcomplex.relCWComplex A) Z Y _ _ _ (extFun T f S)]
  refine ⟨fun n j => ?_, ?_⟩
  · match n, j with
    | 0, j =>
      exfalso
      obtain ⟨x, hx⟩ : (openCell 0 j.1).Nonempty := ⟨_, map_zero_mem_openCell 0 j.1⟩
      exact Set.disjoint_left.mp
        (CWComplex.Subcomplex.disjoint_openCell_subcomplex_of_notMem A j.2) hx
        (h.vertices j.1 hx)
    | 1, j =>
      obtain ⟨i, g, hg⟩ := T.exists_smul j.1 j.2
      let pt : Z × closedBall (0 : Fin 1 → ℝ) 1 → C := fun p =>
        ⟨map 1 j.1 p.2, Smith.map_mem_complex j.1 p.2.2⟩
      have hpt : Continuous pt :=
        ((continuousOn_map_one j.1).comp_continuous (continuous_subtype_val.comp continuous_snd)
          (fun p => p.2.2)).subtype_mk _
      have hmem : ∀ p, ((g⁻¹ • pt p : C) : X) ∈ closedCell 1 (T.rep i) := fun p => by
        have := Smith.smul_mem_ccell h.adm (g := g⁻¹) (x := pt p) (i := j.1) ⟨p.2, p.2.2, rfl⟩
        rw [Smith.cellSmul_inv_eq h.adm hg] at this; exact this
      have key : ∀ p : Z × closedBall (0 : Fin 1 → ℝ) 1, extFun T f S (p.1, pt p) =
          g • liftEdge (T.rep i) (S i) (p.1, ((g⁻¹ • pt p : C) : X)) := fun p =>
        extFun_closedCell T f S hAct hf hSa hSb hg p.1 (pt p) ⟨p.2, p.2.2, rfl⟩
      have hc : Continuous fun p : Z × closedBall (0 : Fin 1 → ℝ) 1 =>
          g • liftEdge (T.rep i) (S i) (p.1, ((g⁻¹ • pt p : C) : X)) := by
        have h1 : Continuous fun p : Z × closedBall (0 : Fin 1 → ℝ) 1 =>
            ((p.1, ⟨((g⁻¹ • pt p : C) : X), hmem p⟩) : Z × closedCell 1 (T.rep i)) :=
          continuous_fst.prodMk ((continuous_subtype_val.comp
            ((h.adm.continuous_smul g⁻¹).comp hpt)).subtype_mk _)
        exact (hY g).comp ((continuous_liftEdge (T.rep i) (S i) (hSc i)
          (fun z => S_ends T f S hSa hSb i z)).comp h1)
      exact (hc.congr fun p => (key p).symm :)
    | n + 2, j => exact ((h.dim (n + 2) (by omega)).false j.1).elim
  · refine hfc.congr fun p => ?_
    exact (extFun_of_mem T f S (z := p.1) (x := ⟨(p.2 : X), A.subset_complex p.2.2⟩) p.2.2).symm

end Extension

/-! ### Bundled extensions: maps and homotopies -/

section Bundled

variable {h : IsOSGraphPlus G C A J} {ι : Type} (T : Transversal h ι)
  [MulAction G (A : Set X)] (hAct : ∀ (g : G) (a : (A : Set X)), subToC A (g • a) = g • subToC A a)
  {Y : Type*} [TopologicalSpace Y] [MulAction G Y] (hY : ∀ g : G, Continuous fun y : Y => g • y)

/-- **Extension of a `G`-map over the free cells.** Given a `G`-map `f : A → Y` and paths `P i`
along the representative edges with the right endpoints, the `G`-map `C → Y` extending `f` and
sending the edge path of `rep i` to `P i`. -/
noncomputable def extMap (f : C((A : Set X), Y)) (hf : ∀ (g : G) a, f (g • a) = g • f a)
    (P : ι → C(I, Y))
    (hPa : ∀ i (a : (A : Set X)), (a : X) = edgePath (T.rep i) 0 → P i 0 = f a)
    (hPb : ∀ i (a : (A : Set X)), (a : X) = edgePath (T.rep i) 1 → P i 1 = f a) : C(C, Y) where
  toFun x := extFun T (fun p : Unit × (A : Set X) => f p.2) (fun i p => P i p.2) ((), x)
  continuous_toFun :=
    (continuous_extFun T _ _ hAct (fun _ g a => hf g a) (fun i _ a ha => hPa i a ha)
      (fun i _ a ha => hPb i a ha) hY (f.continuous.comp continuous_snd)
      (fun i => (P i).continuous.comp continuous_snd)).comp
      (continuous_const.prodMk continuous_id)

variable (f : C((A : Set X), Y)) (hf : ∀ (g : G) a, f (g • a) = g • f a) (P : ι → C(I, Y))
  (hPa : ∀ i (a : (A : Set X)), (a : X) = edgePath (T.rep i) 0 → P i 0 = f a)
  (hPb : ∀ i (a : (A : Set X)), (a : X) = edgePath (T.rep i) 1 → P i 1 = f a)

lemma extMap_apply (x : C) : extMap T hAct hY f hf P hPa hPb x =
    extFun T (fun p : Unit × (A : Set X) => f p.2) (fun i (p : Unit × I) => P i p.2) ((), x) :=
  rfl

lemma extMap_sub (a : (A : Set X)) : extMap T hAct hY f hf P hPa hPb (subToC A a) = f a := by
  rw [extMap_apply]
  exact extFun_sub T (fun p : Unit × (A : Set X) => f p.2) (fun i (p : Unit × I) => P i p.2) () a

lemma extMap_edge (i : ι) (t : I) :
    extMap T hAct hY f hf P hPa hPb (edgePt (T.rep i) t) = P i t := by
  rw [extMap_apply]
  exact extFun_edge T (fun p : Unit × (A : Set X) => f p.2) (fun i (p : Unit × I) => P i p.2)
    hAct (fun _ g a => hf g a) (fun i _ a ha => hPa i a ha) (fun i _ a ha => hPb i a ha) () i t

lemma isGMap_extMap : IsGMap G (extMap T hAct hY f hf P hPa hPb) := fun g x => by
  rw [extMap_apply, extMap_apply]
  exact extFun_smul T (fun p : Unit × (A : Set X) => f p.2) (fun i (p : Unit × I) => P i p.2)
    hAct (fun _ g a => hf g a) () g x

/-- **Extension of a `G`-homotopy over the free cells.** Given `G`-maps `F₀, F₁ : C → Y`, a
`G`-homotopy `f` between their restrictions to `A`, and squares `S i` along the representative
edges (homotopy time first, edge parameter second) with the right sides, a `G`-homotopy
`F₀ ≃ F₁`. -/
noncomputable def extHomotopy (F₀ F₁ : C(C, Y)) (hF₀ : IsGMap G F₀) (hF₁ : IsGMap G F₁)
    (f : I × (A : Set X) → Y) (hfc : Continuous f)
    (hf : ∀ (z : I) (g : G) (a : (A : Set X)), f (z, g • a) = g • f (z, a))
    (hf0 : ∀ a, f (0, a) = F₀ (subToC A a)) (hf1 : ∀ a, f (1, a) = F₁ (subToC A a))
    (S : ι → I × I → Y) (hSc : ∀ i, Continuous (S i))
    (hSa : ∀ i z (a : (A : Set X)), (a : X) = edgePath (T.rep i) 0 → S i (z, 0) = f (z, a))
    (hSb : ∀ i z (a : (A : Set X)), (a : X) = edgePath (T.rep i) 1 → S i (z, 1) = f (z, a))
    (hS0 : ∀ i t, S i (0, t) = F₀ (edgePt (T.rep i) t))
    (hS1 : ∀ i t, S i (1, t) = F₁ (edgePt (T.rep i) t)) : GHomotopy G F₀ F₁ :=
  GHomotopy.mk'
    { toFun := extFun T f S
      continuous_toFun := continuous_extFun T f S hAct hf hSa hSb hY hfc hSc
      map_zero_left := fun x => by
        have := T.funext_of_isGMap (F₁ := fun x => extFun T f S (0, x)) (F₂ := F₀)
          (fun g x => extFun_smul T f S hAct hf 0 g x) hF₀
          (fun x hx => by rw [extFun_of_mem T f S hx, hf0]; rfl)
          (fun i t => by rw [extFun_edge T f S hAct hf hSa hSb, hS0])
        exact congrFun this x
      map_one_left := fun x => by
        have := T.funext_of_isGMap (F₁ := fun x => extFun T f S (1, x)) (F₂ := F₁)
          (fun g x => extFun_smul T f S hAct hf 1 g x) hF₁
          (fun x hx => by rw [extFun_of_mem T f S hx, hf1]; rfl)
          (fun i t => by rw [extFun_edge T f S hAct hf hSa hSb, hS1])
        exact congrFun this x }
    (fun t g x => extFun_smul T f S hAct hf t g x)

end Bundled

end CDCompact.Equivariant
