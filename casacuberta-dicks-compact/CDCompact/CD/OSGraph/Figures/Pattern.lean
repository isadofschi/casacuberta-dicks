/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.Figures.CombReorient
import CDCompact.FiniteSimpleGroups.Data.OSListData
import CDCompact.OS.S3.OSGraph
import CDCompact.Shared.GroupTheory.GroupAction.Basic
import CDCompact.Shared.Data.Sym2.Lemmas

/-!
# Vertex types, edge patterns, and the pattern / two-orbit / leaf lemmas

* `OSCx K`: the hypotheses of `isOSGraph_oneSkel` bundled (`¬` solvable `G`, finite cells,
  `HUniv (SLV G)`, cell types `R32s`, one vertex orbit per maximal solvable class, one free
  `2`-cell orbit). `OSCx.isOSGraph`; preserved by slides (`OSCx.slide`) and reorientations
  (`OSCx.reorient`).
* `vtype v` (the vertex orbit; under `OSCx` the orbit is determined by the conjugacy class of the
  stabilizer, `OSCx.vtype_eq_iff_conj`), `eorb e` (edge orbit) and `pattern : edge orbits →
  Sym2 (vertex orbits)`, `pattern (eorb e) = s(vtype (src e), vtype (tgt e))`.
* `CombComplex.stab_le_src`, `CombComplex.stab_le_tgt`; for a general `G`-set,
  `MulAction.forall_smul_smul_eq_iff_le_conjugateBy`, `MulAction.exists_mem_orbit_fixed_iff`,
  `MulAction.fixed_mem_orbit_stabilizer_eq`.
* (T1)/(T2): `OSCx.src_ne_tgt` (via `src_ne_tgt_of_forest`), `OSCx.exists_cut` (via
  `Graph.cut_of_conn`).
* `patternLemma`, `twoOrbitLemma`; `leafLemma`.

Types are vertex orbits (not indices into a list of representatives `M_i`); a type `τ` contains an
`H`-fixed vertex iff `H ≤ conjugateBy g G_v` for a representative `v` of `τ`
(`MulAction.exists_mem_orbit_fixed_iff`).

## Source

Tools for the proof of [SC25, Prop. 3.10] (pattern, two-orbit and leaf lemmas).
-/

open Subgroup (conjugateBy conjugateBy_eq_of_le_conjugateBy mem_normalizer_of_conjugateBy_eq)
open Subgroup (IsMaxSolvable)
open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain

/-! ### Endpoints, types and patterns -/

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

variable (K : CombComplex G)

/-- The **type** of a vertex: its orbit. -/
def vtype (v : K.V) : orbitRel.Quotient G K.V := Quotient.mk _ v

/-- The orbit of an edge. -/
def eorb (e : K.E) : orbitRel.Quotient G K.E := Quotient.mk _ e

lemma vtype_eq_iff {v w : K.V} : K.vtype v = K.vtype w ↔ ∃ g : G, g • w = v := by
  unfold vtype
  rw [Quotient.eq]
  exact mem_orbit_iff

lemma eorb_eq_iff {e f : K.E} : K.eorb e = K.eorb f ↔ ∃ g : G, g • f = e := by
  unfold eorb
  rw [Quotient.eq]
  exact mem_orbit_iff

lemma mem_orbit_of_eorb {e f : K.E} (h : K.eorb e = K.eorb f) : e ∈ orbit G f :=
  mem_orbit_iff.mpr ((K.eorb_eq_iff).mp h)

@[simp] lemma vtype_smul (g : G) (v : K.V) : K.vtype (g • v) = K.vtype v :=
  (K.vtype_eq_iff).mpr ⟨g, rfl⟩

@[simp] lemma eorb_smul (g : G) (e : K.E) : K.eorb (g • e) = K.eorb e :=
  (K.eorb_eq_iff).mpr ⟨g, rfl⟩

/-- The pattern of an edge: the unordered pair of the types of its endpoints. -/
def epat (e : K.E) : Sym2 (orbitRel.Quotient G K.V) := s(K.vtype (K.src e), K.vtype (K.tgt e))

lemma epat_smul (g : G) (e : K.E) : K.epat (g • e) = K.epat e := by
  simp [epat, K.smul_src, K.smul_tgt]

/-- **The pattern of an edge orbit**. -/
def pattern : orbitRel.Quotient G K.E → Sym2 (orbitRel.Quotient G K.V) :=
  Quotient.lift K.epat fun a b hab => by
    obtain ⟨g, rfl⟩ := hab
    exact K.epat_smul g b

@[simp] lemma pattern_eorb (e : K.E) :
    K.pattern (K.eorb e) = s(K.vtype (K.src e), K.vtype (K.tgt e)) := rfl

end CDCompact.Comb.CombComplex

/-! ### `OSCx`: the hypotheses of `isOSGraph_oneSkel` -/

namespace CDCompact.OSExamples

open CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-- **An OS complex**: the hypotheses of `isOSGraph_oneSkel`. All of them are
preserved by slides (`OSCx.slide`) and reorientations (`OSCx.reorient`). -/
structure OSCx (K : CombComplex G) : Prop where
  notSolv : ¬ Group.IsSolvable G
  finV : Finite K.V
  finE : Finite K.E
  finF : Finite K.F
  hUniv : K.perm.HUniv (SLV G)
  allStab : AllStabD K (R32s (SLV G))
  oneMax : ∀ M, IsMaxIn (SLV G) M → orbTypeCount K.perm M 0 = 1
  oneFace : orbTypeCount K.perm ⊥ 2 = 1

namespace OSCx

variable {K : CombComplex G} (hK : OSCx K)
include hK

/-- Slides preserve `OSCx`. -/
theorem slide [Finite G] (D : K.SlideData) : OSCx D.slide := by
  have := hK.finV; have := hK.finE; have := hK.finF
  obtain ⟨h1, h2, h3, h4, -⟩ :=
    isOSGraph_oneSkel_slide hK.notSolv K D hK.hUniv hK.allStab hK.oneMax hK.oneFace
  exact ⟨hK.notSolv, hK.finV, hK.finE, hK.finF, h1, h2, h3, h4⟩

/-- Reorientations preserve `OSCx`. -/
theorem reorient (R : K.ReorientData) : OSCx R.reorient :=
  ⟨hK.notSolv, hK.finV, hK.finE, hK.finF, (R.hUniv_reorient_iff _).mpr hK.hUniv,
    (R.allStabD_reorient_iff _).mpr hK.allStab,
    fun M h => (R.orbTypeCount_reorient M 0).trans (hK.oneMax M h),
    (R.orbTypeCount_reorient ⊥ 2).trans hK.oneFace⟩

variable [Finite G]

/-- The `1`-skeleton is an OS graph. -/
theorem isOSGraph : IsOSGraph (oneSkel K) := by
  have := hK.finV; have := hK.finE; have := hK.finF
  exact isOSGraph_oneSkel hK.notSolv K hK.hUniv hK.allStab hK.oneMax hK.oneFace

lemma stabParam : StabParam (G := G) K.V := hK.isOSGraph.stabParam

omit [Finite G] in
lemma stab_edge_ne_bot (e : K.E) : stabilizer G e ≠ ⊥ := (hK.allStab 1 e).2

omit [Finite G] in
lemma stab_edge_solvable (e : K.E) : Group.IsSolvable (stabilizer G e) := hK.hUniv.1 1 e

lemma maxSolv_vertex (v : K.V) : IsMaxSolvable (stabilizer G v) := hK.stabParam.maxSolv v

/-- `X^H` is connected (`H ≠ 1` solvable). -/
lemma conn {H : Subgroup G} (hH : H ≠ ⊥) (hs : Group.IsSolvable H) (v w : K.V)
    (hv : ∀ h ∈ H, h • v = v) (hw : ∀ h ∈ H, h • w = w) :
    Graph.conn K.src K.tgt (K.FE H) v w :=
  hK.isOSGraph.conn H hH hs v w hv hw

/-- `X^H` is a forest (`H ≠ 1` solvable). -/
lemma forest {H : Subgroup G} (hH : H ≠ ⊥) (hs : Group.IsSolvable H) :
    IsForestSet (K := K) (K.FE H) :=
  hK.isOSGraph.forest H hH hs

/-- **(T1)** No edge is a loop. -/
lemma src_ne_tgt (e : K.E) : K.src e ≠ K.tgt e :=
  src_ne_tgt_of_forest (hK.forest (hK.stab_edge_ne_bot e) (hK.stab_edge_solvable e))
    (fun _ hh => hh)

/-- Types are conjugacy classes of stabilizers. -/
lemma vtype_eq_iff_conj {v w : K.V} :
    K.vtype v = K.vtype w ↔ ∃ g : G, stabilizer G v = conjugateBy g (stabilizer G w) := by
  rw [K.vtype_eq_iff]
  constructor
  · rintro ⟨g, rfl⟩
    exact ⟨g, stabilizer_smul_eq_stabilizer_map_conj g w⟩
  · rintro ⟨g, hg⟩
    refine ⟨g, hK.stabParam.eq_of_stab ?_⟩
    rw [stabilizer_smul_eq_stabilizer_map_conj, hg]

/-- **(T2) in `X^H`**: if `X^H` has vertices of type `τ` and of another type, some `H`-fixed edge
has exactly one endpoint of type `τ`. -/
theorem exists_cut {H : Subgroup G} (hH : H ≠ ⊥) (hs : Group.IsSolvable H)
    (τ : orbitRel.Quotient G K.V)
    (ha : ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v = τ)
    (hb : ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v ≠ τ) :
    ∃ e ∈ K.FE H, Xor (K.vtype (K.src e) = τ) (K.vtype (K.tgt e) = τ) := by
  obtain ⟨v, hv, rfl⟩ := ha
  obtain ⟨w, hw, hwτ⟩ := hb
  exact Graph.cut_of_conn {u | K.vtype u = K.vtype v} (hK.conn hH hs v w hv hw)
    (show K.vtype v = K.vtype v from rfl) hwτ

/-! ### Pattern lemma and two-orbit lemma -/

/-- **(PL) Pattern lemma**. If `X^H` has vertices of type `τ` and of another type, and
every `H`-fixed edge with exactly one endpoint of type `τ` lies in the orbit `j₀`, then
`pattern j₀ = {τ, τ'}` with `τ' ≠ τ` a type with an `H`-fixed vertex. -/
theorem patternLemma {H : Subgroup G} (hH : H ≠ ⊥) (hs : Group.IsSolvable H)
    {j₀ : orbitRel.Quotient G K.E} {τ : orbitRel.Quotient G K.V}
    (ha : ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v = τ)
    (hb : ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v ≠ τ)
    (hc : ∀ e ∈ K.FE H, Xor (K.vtype (K.src e) = τ) (K.vtype (K.tgt e) = τ) → K.eorb e = j₀) :
    ∃ e ∈ K.FE H, K.eorb e = j₀ ∧ ∃ τ', τ' ≠ τ ∧ K.pattern j₀ = s(τ, τ') ∧
      ∃ w : K.V, (∀ h ∈ H, h • w = w) ∧ K.vtype w = τ' := by
  obtain ⟨e, he, hx⟩ := hK.exists_cut hH hs τ ha hb
  have heo := hc e he hx
  refine ⟨e, he, heo, ?_⟩
  rw [← heo, pattern_eorb]
  rcases hx with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨_, fun h => h2 h, by rw [h1], K.tgt e, fixedFE_tgt he, rfl⟩
  · exact ⟨_, fun h => h2 h, by rw [h1, Sym2.eq_swap], K.src e, fixedFE_src he, rfl⟩

omit hK [Finite G] in
/-- Members of the pattern of an orbit with an `H`-fixed edge are types of `H`-fixed vertices. -/
lemma mem_pattern_fixed {H : Subgroup G} {e : K.E} (he : e ∈ K.FE H)
    {t : orbitRel.Quotient G K.V} (ht : t ∈ K.pattern (K.eorb e)) :
    ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v = t := by
  rw [pattern_eorb, Sym2.mem_iff] at ht
  rcases ht with rfl | rfl
  · exact ⟨_, fixedFE_src he, rfl⟩
  · exact ⟨_, fixedFE_tgt he, rfl⟩

/-- Every type `τ` of `X^H` (with another type present) lies in a mixed pattern of an orbit
containing `H`-fixed edges. -/
lemma cover {H : Subgroup G} (hH : H ≠ ⊥) (hs : Group.IsSolvable H)
    (τ : orbitRel.Quotient G K.V)
    (ha : ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v = τ)
    (hb : ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v ≠ τ) :
    ∃ e ∈ K.FE H, τ ∈ K.pattern (K.eorb e) ∧ ¬ (K.pattern (K.eorb e)).IsDiag := by
  obtain ⟨e, he, hx⟩ := hK.exists_cut hH hs τ ha hb
  refine ⟨e, he, ?_⟩
  rw [pattern_eorb, Sym2.mk_isDiag_iff, Sym2.mem_iff]
  rcases hx with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨Or.inl h1.symm, fun h => h2 (h ▸ h1)⟩
  · exact ⟨Or.inr h1.symm, fun h => h2 (h.symm ▸ h1)⟩

/-- **Two-orbit lemma**. If the `H`-fixed edges lie in two orbits `j₁ ≠ j₂`, each with
an `H`-fixed edge, and the types of `H`-fixed vertices are exactly the distinct `t₁, t₂, t₃`, then
the patterns of `j₁, j₂` are two distinct `2`-element subsets of `{t₁, t₂, t₃}`. -/
theorem twoOrbitLemma {H : Subgroup G} (hH : H ≠ ⊥) (hs : Group.IsSolvable H)
    {j₁ j₂ : orbitRel.Quotient G K.E}
    (h₁ : ∃ e ∈ K.FE H, K.eorb e = j₁) (h₂ : ∃ e ∈ K.FE H, K.eorb e = j₂)
    (hall : ∀ e ∈ K.FE H, K.eorb e = j₁ ∨ K.eorb e = j₂)
    {t₁ t₂ t₃ : orbitRel.Quotient G K.V} (h12 : t₁ ≠ t₂) (h13 : t₁ ≠ t₃) (h23 : t₂ ≠ t₃)
    (htypes : ∀ v : K.V, (∀ h ∈ H, h • v = v) →
      K.vtype v = t₁ ∨ K.vtype v = t₂ ∨ K.vtype v = t₃)
    (hex₁ : ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v = t₁)
    (hex₂ : ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v = t₂)
    (hex₃ : ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v = t₃) :
    K.pattern j₁ ≠ K.pattern j₂ ∧
      (K.pattern j₁ = s(t₁, t₂) ∨ K.pattern j₁ = s(t₁, t₃) ∨ K.pattern j₁ = s(t₂, t₃)) ∧
      (K.pattern j₂ = s(t₁, t₂) ∨ K.pattern j₂ = s(t₁, t₃) ∨ K.pattern j₂ = s(t₂, t₃)) := by
  -- members of the two patterns are among `t₁, t₂, t₃`
  have hmem : ∀ j, (∃ e ∈ K.FE H, K.eorb e = j) →
      ∀ t ∈ K.pattern j, t = t₁ ∨ t = t₂ ∨ t = t₃ := by
    rintro j ⟨e, he, rfl⟩ t ht
    obtain ⟨v, hv, rfl⟩ := mem_pattern_fixed he ht
    exact htypes v hv
  -- each `t_b` lies in a mixed pattern among the two
  have hcov : ∀ τ, (∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v = τ) →
      (∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v ≠ τ) →
      (τ ∈ K.pattern j₁ ∧ ¬ (K.pattern j₁).IsDiag) ∨
        (τ ∈ K.pattern j₂ ∧ ¬ (K.pattern j₂).IsDiag) := by
    intro τ ha hb
    obtain ⟨e, he, hm, hd⟩ := hK.cover hH hs τ ha hb
    rcases hall e he with h | h <;> rw [h] at hm hd
    · exact Or.inl ⟨hm, hd⟩
    · exact Or.inr ⟨hm, hd⟩
  have ne_of : ∀ {a b}, (∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v = a) → a ≠ b →
      ∃ v : K.V, (∀ h ∈ H, h • v = v) ∧ K.vtype v ≠ b := by
    rintro a b ⟨v, hv, rfl⟩ hab
    exact ⟨v, hv, hab⟩
  have c1 := hcov t₁ hex₁ (ne_of hex₂ h12.symm)
  have c2 := hcov t₂ hex₂ (ne_of hex₁ h12)
  have c3 := hcov t₃ hex₃ (ne_of hex₁ h13)
  have hd₁ : ¬ (K.pattern j₁).IsDiag := by
    intro hd
    simp only [hd, not_true, and_false, false_or] at c1 c2 c3
    exact Sym2.false_of_three_mem h12 h13 h23 _ c1.1 c2.1 c3.1
  have hd₂ : ¬ (K.pattern j₂).IsDiag := by
    intro hd
    simp only [hd, not_true, and_false, or_false] at c1 c2 c3
    exact Sym2.false_of_three_mem h12 h13 h23 _ c1.1 c2.1 c3.1
  refine ⟨fun heq => ?_, Sym2.eq_or_eq_or_eq_of_forall_mem h12 h13 h23 _ hd₁ (hmem _ h₁),
    Sym2.eq_or_eq_or_eq_of_forall_mem h12 h13 h23 _ hd₂ (hmem _ h₂)⟩
  rw [← heq] at c1 c2 c3
  exact Sym2.false_of_three_mem h12 h13 h23 _ (c1.elim And.left And.left) (c2.elim And.left And.left)
    (c3.elim And.left And.left)

end OSCx

end CDCompact.OSExamples
