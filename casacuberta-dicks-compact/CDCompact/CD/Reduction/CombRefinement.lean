/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.CD.Reduction.CombPushout
import CDCompact.CD.Reduction.CombLemma37
import CDCompact.Shared.AlgebraicTopology.Smith.Euler
import CDCompact.Shared.AlgebraicTopology.CombComplex.OrbitEuler
import CDCompact.Shared.AlgebraicTopology.Smith.FamilyOrbit
import CDCompact.Shared.GroupTheory.MaxSolvable
import CDCompact.OS.S3.OSGraph
import CDCompact.Shared.GroupTheory.GroupAction.Orbit

/-!
# [SC25, Thm 3.8] for combinatorial complexes: hypotheses and vertex identification

In this file the Oliver–Segev inputs are hypotheses:
* `FixSolvable G`: in a finite acyclic fixed-point-free combinatorial `G`-2-complex, every subgroup
  with a fixed vertex is solvable ([OS02, Lemma 1.2 + Prop 6.4]);
* `IsOSGraph X` (`OS/S3/OSGraph.lean`): `X` (a combinatorial `G`-complex without 2-cells) is an
  Oliver–Segev graph. Its vertex stabilizers parametrize the maximal solvable subgroups
  (`StabParam`), and `X^H` is a tree for every nontrivial solvable `H`.

The first step of the reduction collapses `G`-forests (`exists_reduced`). This file then proves
the vertex identification. In a reduced complex, the vertex
stabilizers parametrize the maximal solvable subgroups (`stabParam_of_reduced`, from `combLemma37`
and Segev). Hence the vertex set is equivariantly the vertex set of any OS graph
(`equiv_of_stabParam`).

## Source

[SC25, Thm. 3.8] (reduction to a complex containing an Oliver–Segev graph), combinatorial form.
The forest collapses and the vertex identification follow [SC25, §3].
-/

open MulAction Set Finsupp

namespace CDCompact.Comb

variable {G : Type} [Group G]

/-- **Stabilizer parametrizations are equivariantly unique.** -/
theorem equiv_of_stabParam {Y Z : Type*} [MulAction G Y] [MulAction G Z]
    (hY : StabParam (G := G) Y) (hZ : StabParam (G := G) Z) :
    ∃ φ : Y ≃ Z, (∀ y, stabilizer G (φ y) = stabilizer G y) ∧ ∀ (g : G) y, φ (g • y) = g • φ y := by
  choose f hf _ using fun y => hZ.existsUnique _ (hY.maxSolv y)
  have hinj : Function.Injective f := fun y y' h =>
    hY.eq_of_stab (by rw [← hf y, ← hf y', h])
  have hsurj : Function.Surjective f := fun z => by
    obtain ⟨y, hy, -⟩ := hY.existsUnique _ (hZ.maxSolv z)
    exact ⟨y, hZ.eq_of_stab (by rw [hf, hy])⟩
  refine ⟨Equiv.ofBijective f ⟨hinj, hsurj⟩, hf, fun g y => ?_⟩
  apply hZ.eq_of_stab
  show stabilizer G (f (g • y)) = stabilizer G (g • f y)
  rw [hf, stabilizer_smul_eq_stabilizer_map_conj, stabilizer_smul_eq_stabilizer_map_conj, hf]

/-- **[OS02] input**: subgroups with fixed vertices are solvable. -/
def FixSolvable (G : Type) [Group G] : Prop :=
  ∀ (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F], K.Acyclic →
    ¬ K.HasFixedVertex → ∀ H : Subgroup G, K.HasFixed H → Group.IsSolvable H

namespace CombComplex

/-- **Vertices of a reduced complex.** If the subgroups with fixed vertices are solvable, the
vertex stabilizers of a reduced acyclic complex parametrize the maximal solvable subgroups. -/
theorem stabParam_of_reduced [Finite G] {K : CombComplex G} (hK : K.Acyclic) (hR : K.IsReduced)
    (hFS : ∀ H : Subgroup G, K.HasFixed H → Group.IsSolvable H) : StabParam (G := G) K.V := by
  have hsolv : ∀ v : K.V, Group.IsSolvable (stabilizer G v) := fun v =>
    hFS _ ⟨v, fun g hg => hg⟩
  have hfix : ∀ S : Subgroup G, Group.IsSolvable S → ∃ w : K.V, S ≤ stabilizer G w := by
    intro S hS
    obtain ⟨w, hw⟩ := hasFixed_of_solvable hK S hS
    exact ⟨w, fun g hg => hw g hg⟩
  refine ⟨fun v => ⟨hsolv v, fun S hvS hS => ?_⟩, fun M hM => ?_⟩
  · obtain ⟨w, hw⟩ := hfix S hS
    have := combLemma37 hK hR v w (hvS.trans hw)
    subst this
    exact le_antisymm hw hvS
  · obtain ⟨w, hw⟩ := hfix M hM.1
    have hMw : stabilizer G w = M := hM.2 _ hw (hsolv w)
    refine ⟨w, hMw, fun y hy => combLemma37 hK hR y w (by rw [hy, hMw])⟩

/-! ### Embedding the OS graph by expansions -/

variable (X K : CombComplex G)

/-- A partial equivariant graph embedding of `X` into `K`, defined on the edges in `T`. -/
structure PartEmb (T : Set X.E) where
  fV : X.V → K.V
  fE : X.E → K.E
  smul_V : ∀ (g : G) v, fV (g • v) = g • fV v
  bijV : Function.Bijective fV
  smul_E : ∀ (g : G) e, e ∈ T → fE (g • e) = g • fE e
  src : ∀ e ∈ T, K.src (fE e) = fV (X.src e)
  tgt : ∀ e ∈ T, K.tgt (fE e) = fV (X.tgt e)
  injE : ∀ e ∈ T, ∀ e' ∈ T, fE e = fE e' → e = e'

variable {X K}

open Classical in
/-- **One expansion step**: extend a partial embedding by the orbit of `ε`. -/
lemma extend_partEmb [Finite G] (hK : K.Acyclic) {T : Set X.E}
    (hT : ∀ (g : G) e, e ∈ T → g • e ∈ T) (φ : PartEmb X K T) (ε : X.E) :
    ∃ (K' : CombComplex G) (_ : K'.V = K.V) (Y : K.ExpData (stabilizer G ε)),
      K' = Y.expansion ∧ ∃ ψ : PartEmb X Y.expansion (T ∪ orbit G ε), ψ.fV = φ.fV := by
  set H := stabilizer G ε
  have hx₀ : ∀ h ∈ H, h • φ.fV (X.src ε) = φ.fV (X.src ε) := fun h hh => by
    rw [← φ.smul_V, ← X.smul_src, mem_stabilizer_iff.mp hh]
  have hx₁ : ∀ h ∈ H, h • φ.fV (X.tgt ε) = φ.fV (X.tgt ε) := fun h hh => by
    rw [← φ.smul_V, ← X.smul_tgt, mem_stabilizer_iff.mp hh]
  obtain ⟨Y, hY₀, hY₁⟩ := exists_expData K H hK hx₀ hx₁
  refine ⟨Y.expansion, rfl, Y, rfl, ?_⟩
  -- the coset of an orbit element
  have hrep : ∀ e ∈ orbit G ε, ∃ g : G, g • ε = e := fun e he => he
  choose! gr hgr using hrep
  have hcoset : ∀ (g : G) e, e ∈ orbit G ε → g • ε = e →
      (QuotientGroup.mk g : G ⧸ H) = QuotientGroup.mk (gr e) := by
    intro g e he hg
    refine QuotientGroup.eq.mpr (mem_stabilizer_iff.mpr ?_)
    rw [mul_smul, hgr e he, ← hg, inv_smul_smul]
  let fE' : X.E → Y.expansion.E := fun e =>
    if e ∈ T then Sum.inl (φ.fE e) else Sum.inr (QuotientGroup.mk (gr e))
  have hTo : ∀ e ∈ orbit G ε, e ∈ T → ε ∈ T := fun e ⟨g, hg⟩ he => by
    simpa [← hg] using hT g⁻¹ _ he
  refine ⟨⟨φ.fV, fE', φ.smul_V, φ.bijV, ?_, ?_, ?_, ?_⟩, rfl⟩
  · rintro g e (he | he)
    · simp only [fE', ite_eq_left he, ite_eq_left (hT g e he), φ.smul_E g e he]; rfl
    · by_cases hεT : ε ∈ T
      · have heT : e ∈ T := by obtain ⟨k, rfl⟩ := he; exact hT k ε hεT
        simp only [fE', ite_eq_left heT, ite_eq_left (hT g e heT), φ.smul_E g e heT]; rfl
      · have heT : e ∉ T := fun h => hεT (hTo e he h)
        have hge : g • e ∈ orbit G ε := by obtain ⟨k, rfl⟩ := he; exact ⟨g * k, mul_smul _ _ _⟩
        have hgeT : g • e ∉ T := fun h => hεT (hTo _ hge h)
        simp only [fE', ite_eq_right heT, ite_eq_right hgeT]
        show Sum.inr _ = Sum.inr (g • _)
        congr 1
        rw [MulAction.Quotient.smul_mk, smul_eq_mul]
        exact (hcoset _ _ hge (by rw [mul_smul, hgr e he])).symm
  · rintro e (he | he)
    · simp only [fE', ite_eq_left he]; exact φ.src e he
    · by_cases heT : e ∈ T
      · simp only [fE', ite_eq_left heT]; exact φ.src e heT
      · simp only [fE', ite_eq_right heT]
        show Y.srcN _ = _
        rw [ExpData.srcN_mk, hY₀, ← φ.smul_V, ← X.smul_src, hgr e he]
  · rintro e (he | he)
    · simp only [fE', ite_eq_left he]; exact φ.tgt e he
    · by_cases heT : e ∈ T
      · simp only [fE', ite_eq_left heT]; exact φ.tgt e heT
      · simp only [fE', ite_eq_right heT]
        show Y.tgtN _ = _
        rw [ExpData.tgtN_mk, hY₁, ← φ.smul_V, ← X.smul_tgt, hgr e he]
  · intro e he e' he' h
    by_cases heT : e ∈ T <;> by_cases he'T : e' ∈ T
    · simp only [fE', ite_eq_left heT, ite_eq_left he'T, Sum.inl.injEq] at h
      exact φ.injE e heT e' he'T h
    · simp only [fE', ite_eq_left heT, ite_eq_right he'T] at h; exact (Sum.inl_ne_inr h).elim
    · simp only [fE', ite_eq_right heT, ite_eq_left he'T] at h; exact (Sum.inr_ne_inl h).elim
    · simp only [fE', ite_eq_right heT, ite_eq_right he'T, Sum.inr.injEq] at h
      have he1 : e ∈ orbit G ε := he.resolve_left heT
      have he1' : e' ∈ orbit G ε := he'.resolve_left he'T
      have := QuotientGroup.eq.mp h
      rw [mem_stabilizer_iff, mul_smul, hgr e' he1', inv_smul_eq_iff, hgr e he1] at this
      exact this.symm

/-- An acyclic fixed-point-free complex has an edge. -/
lemma nonempty_E_of_acyclic {K : CombComplex G} (hK : K.Acyclic) (h0 : ¬ K.HasFixedVertex) :
    Nonempty K.E := by
  by_contra hE
  rw [not_nonempty_iff] at hE
  obtain ⟨v, -⟩ := hasFixed_bot hK
  apply h0
  refine ⟨v, fun g => ?_⟩
  have key : ∀ a b : K.V, Graph.conn K.src K.tgt univ a b → a = b := by
    intro a b h
    induction h with
    | rel x y hxy => obtain ⟨e, -, -⟩ := hxy; exact isEmptyElim e
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  exact key _ _ (conn_of_acyclic hK (g • v) v)

/-- **Embedding the OS graph by expansions.** Starting from an equivariant vertex bijection, finitely
many equivariant expansions embed all edges of `X`. Acyclicity and fixed-point-freeness are
preserved, and `π₁` maps onto. -/
theorem exists_partEmb_univ [Finite G] [Finite X.E] :
    ∀ (n : ℕ) (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F] (T : Set X.E),
      (∀ (g : G) e, e ∈ T → g • e ∈ T) → Nat.card {e // e ∉ T} = n → K.Acyclic →
      ¬ K.HasFixedVertex → PartEmb X K T → ∀ v₀ : K.V,
      ∃ (K' : CombComplex G) (_ : Finite K'.V) (_ : Finite K'.E) (_ : Finite K'.F)
        (v₀' : K'.V) (f : pi1 K v₀ →* pi1 K' v₀') (_ : PartEmb X K' univ),
        K'.Acyclic ∧ ¬ K'.HasFixedVertex ∧ Function.Surjective f := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro K _ _ _ T hT hn hK h0 φ v₀
  by_cases hTu : T = univ
  · subst hTu
    exact ⟨K, inferInstance, inferInstance, inferInstance, v₀, MonoidHom.id _, φ, hK, h0,
      Function.surjective_id⟩
  obtain ⟨ε, hε⟩ : ∃ ε, ε ∉ T := by
    by_contra h; push Not at h; exact hTu (eq_univ_of_forall h)
  obtain ⟨K', -, Y, rfl, ψ, -⟩ := extend_partEmb hK hT φ ε
  have : Finite (G ⧸ stabilizer G ε) :=
    Finite.of_surjective QuotientGroup.mk QuotientGroup.mk_surjective
  have : Finite Y.expansion.V := (inferInstance : Finite K.V)
  have : Finite Y.expansion.E := (inferInstance : Finite (K.E ⊕ (G ⧸ stabilizer G ε)))
  have : Finite Y.expansion.F := (inferInstance : Finite (K.F ⊕ (G ⧸ stabilizer G ε)))
  have hT' : ∀ (g : G) e, e ∈ T ∪ orbit G ε → g • e ∈ T ∪ orbit G ε := by
    rintro g e (he | ⟨k, rfl⟩)
    · exact Or.inl (hT g e he)
    · exact Or.inr ⟨g * k, mul_smul _ _ _⟩
  have hlt : Nat.card {e // e ∉ T ∪ orbit G ε} < n := by
    rw [← hn]
    show Nat.card ((T ∪ orbit G ε)ᶜ : Set X.E) < Nat.card (Tᶜ : Set X.E)
    rw [Nat.card_coe_set_eq, Nat.card_coe_set_eq]
    refine Set.ncard_lt_ncard ⟨compl_subset_compl.mpr subset_union_left, fun h => ?_⟩
      (toFinite _)
    exact h hε (Or.inr (mem_orbit_self ε))
  obtain ⟨K'', h1, h2, h3, v₀', f, ψ', hK'', h0'', hf⟩ := ih _ hlt Y.expansion _ hT' rfl
    (Y.acyclic_expansion hK) h0 ψ (Y.incl.fV v₀)
  exact ⟨K'', h1, h2, h3, v₀', f.comp (Y.incl.pi1Hom (Y.respectsRels v₀)), ψ', hK'', h0'',
    hf.comp (Y.pi1_expansion_surjective hK v₀)⟩

/-! ### Pushouts by downward induction -/

/-- `L`-fixed edges lie in `A`, and no 2-cell is `L`-fixed. -/
def Clean (K : CombComplex G) (A : Set K.E) (L : Subgroup G) : Prop :=
  (∀ e : K.E, (∀ h ∈ L, h • e = e) → e ∈ A) ∧ ∀ σ : K.F, ¬ ∀ h ∈ L, h • σ = σ

lemma fixed_of_partEmb {K : CombComplex G} (ψ : PartEmb X K univ) {L : Subgroup G} {x : X.E}
    (h : ∀ l ∈ L, l • ψ.fE x = ψ.fE x) : ∀ l ∈ L, l • x = x := fun l hl =>
  ψ.injE _ trivial _ trivial (by rw [ψ.smul_E l x trivial, h l hl])

lemma fixedV_of_partEmb {K : CombComplex G} (ψ : PartEmb X K univ) {L : Subgroup G} {x : X.V}
    (h : ∀ l ∈ L, l • ψ.fV x = ψ.fV x) : ∀ l ∈ L, l • x = x := fun l hl =>
  ψ.bijV.1 (by rw [ψ.smul_V l x, h l hl])

/-- The pushout hypotheses from the OS graph. -/
lemma pushoutHyp_of {K : CombComplex G} (ψ : PartEmb X K univ) (hX : IsOSGraph X)
    {H : Subgroup G} (hH : H ≠ ⊥) (hs : Group.IsSolvable H)
    (hstab : ∀ e, e ∈ K.FE H → e ∉ range ψ.fE → stabilizer G e = H) :
    K.PushoutHyp H (range ψ.fE) := by
  have himg : range ψ.fE ∩ K.FE H = ψ.fE '' X.FE H := by
    ext e
    constructor
    · rintro ⟨⟨x, rfl⟩, hfix⟩
      exact ⟨x, fixed_of_partEmb ψ hfix, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, rfl⟩, fun h hh => by rw [← ψ.smul_E h x trivial, hx h hh]⟩
  refine ⟨?_, ?_, ?_, hstab⟩
  · rintro g e ⟨x, rfl⟩
    exact ⟨g • x, ψ.smul_E g x trivial⟩
  · intro c hc hbd
    rw [himg] at hc
    obtain ⟨c', hc', rfl⟩ := exists_mapDomain_of_mem ψ.fE hc
    rw [Graph.bd_mapDomain ψ.fV ψ.fE (fun e => ψ.src e trivial) (fun e => ψ.tgt e trivial)] at hbd
    have := hX.forest H hH hs c' hc' (mapDomain_injective ψ.bijV.1 (hbd.trans mapDomain_zero.symm))
    rw [this, mapDomain_zero]
  · intro v w hv hw
    obtain ⟨x, rfl⟩ := ψ.bijV.2 v
    obtain ⟨y, rfl⟩ := ψ.bijV.2 w
    exact Graph.conn_map ψ.fV (fun e he => ⟨ψ.fE e, by rw [himg]; exact ⟨e, he, rfl⟩,
      ψ.src e trivial, ψ.tgt e trivial⟩)
      (hX.conn H hH hs x y (fixedV_of_partEmb ψ hv) (fixedV_of_partEmb ψ hw))

/-- The embedding survives the pushout. -/
noncomputable def partEmbSubst {K : CombComplex G} (ψ : PartEmb X K univ) {H : Subgroup G}
    (P : K.PushoutHyp H (range ψ.fE)) : PartEmb X (substData P).subst univ where
  fV := ψ.fV
  fE x := ⟨ψ.fE x, notD_of_A P ⟨x, rfl⟩⟩
  smul_V := ψ.smul_V
  bijV := ψ.bijV
  smul_E g e _ := Subtype.ext (ψ.smul_E g e trivial)
  src e _ := ψ.src e trivial
  tgt e _ := ψ.tgt e trivial
  injE e _ e' _ h := ψ.injE e trivial e' trivial (congrArg Subtype.val h)

lemma mem_range_partEmbSubst {K : CombComplex G} (ψ : PartEmb X K univ) {H : Subgroup G}
    (P : K.PushoutHyp H (range ψ.fE)) (e : (substData P).SE) (he : e.1 ∈ range ψ.fE) :
    e ∈ range (partEmbSubst ψ P).fE := by
  obtain ⟨x, hx⟩ := he
  exact ⟨x, Subtype.ext hx⟩

lemma clean_subst {K : CombComplex G} (ψ : PartEmb X K univ) {H : Subgroup G}
    (P : K.PushoutHyp H (range ψ.fE)) {L : Subgroup G} (hL : Clean K (range ψ.fE) L) :
    Clean (substData P).subst (range (partEmbSubst ψ P).fE) L :=
  ⟨fun e he => mem_range_partEmbSubst ψ P e
      (hL.1 e.1 fun h hh => congrArg Subtype.val (he h hh)),
    fun σ hσ => hL.2 σ.1 fun h hh => congrArg Subtype.val (hσ h hh)⟩

lemma clean_subst_self {K : CombComplex G} (ψ : PartEmb X K univ) {H : Subgroup G}
    (P : K.PushoutHyp H (range ψ.fE)) :
    Clean (substData P).subst (range (partEmbSubst ψ P).fE) H :=
  ⟨fun e he => mem_range_partEmbSubst ψ P e (fixed_edge_subst P e he),
    fun σ hσ => no_fixed_face_subst P σ hσ⟩

/-- Clean for subgroups without fixed vertices. -/
lemma clean_of_not_hasFixed {K : CombComplex G} {A : Set K.E} {L : Subgroup G}
    (hL : ¬ K.HasFixed L) : Clean K A L :=
  ⟨fun e he => absurd ⟨K.src e, fun h hh => by rw [← K.smul_src, he h hh]⟩ hL,
    fun σ hσ => hL ⟨K.base σ, fun h hh => by rw [← K.smul_base, hσ h hh]⟩⟩

/-- **Pushouts by downward induction.** Process the subgroups in order of decreasing size. At the
end, every nontrivial subgroup is clean. -/
theorem exists_clean [Finite G] (hFS : FixSolvable G) (hX : IsOSGraph X) :
    ∀ (n : ℕ) (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F]
      (ψ : PartEmb X K univ) (S : Set (Subgroup G)), Nat.card {L // L ∉ S} = n →
      (∀ L ∈ S, L ≠ ⊥ → Clean K (range ψ.fE) L) → K.Acyclic → ¬ K.HasFixedVertex →
      ∀ v₀ : K.V, ∃ (K' : CombComplex G) (_ : Finite K'.V) (_ : Finite K'.E) (_ : Finite K'.F)
        (v₀' : K'.V) (f : pi1 K v₀ →* pi1 K' v₀') (ψ' : PartEmb X K' univ),
        (∀ L : Subgroup G, L ≠ ⊥ → Clean K' (range ψ'.fE) L) ∧ K'.Acyclic ∧
          ¬ K'.HasFixedVertex ∧ Function.Surjective f := by
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro K _ _ _ ψ S hn hS hK h0 v₀
  by_cases hall : ∀ L, L ∈ S
  · exact ⟨K, inferInstance, inferInstance, inferInstance, v₀, MonoidHom.id _, ψ,
      fun L hL => hS L (hall L) hL, hK, h0, Function.surjective_id⟩
  push Not at hall
  obtain ⟨H, hHU, hHmax⟩ := Set.Finite.exists_maximalFor (fun L : Subgroup G => Nat.card L)
    {L | L ∉ S} (toFinite _) hall
  have hlt : Nat.card {L // L ∉ insert H S} < n := by
    rw [← hn]
    show Nat.card ((insert H S)ᶜ : Set (Subgroup G)) < Nat.card (Sᶜ : Set (Subgroup G))
    rw [Nat.card_coe_set_eq, Nat.card_coe_set_eq]
    exact Set.ncard_lt_ncard ⟨compl_subset_compl.mpr (subset_insert _ _),
      fun h => h hHU (mem_insert _ _)⟩ (toFinite _)
  by_cases hgood : H ≠ ⊥ ∧ Group.IsSolvable H
  · -- a genuine pushout
    have hstab : ∀ e, e ∈ K.FE H → e ∉ range ψ.fE → stabilizer G e = H := by
      intro e he heA
      have hle : H ≤ stabilizer G e := fun h hh => he h hh
      by_contra hne
      have hHL : H < stabilizer G e := lt_of_le_of_ne hle (Ne.symm hne)
      have hLS : stabilizer G e ∈ S := by
        by_contra hLS
        have := hHmax hLS (le_of_lt (Subgroup.card_lt_of_lt hHL))
        exact absurd (Subgroup.card_lt_of_lt hHL) (not_lt.mpr this)
      have hLne : stabilizer G e ≠ ⊥ := ne_bot_of_gt hHL
      exact heA ((hS _ hLS hLne).1 e fun h hh => hh)
    have P := pushoutHyp_of ψ hX hgood.1 hgood.2 hstab
    have hpush := pushout hK P
    have : Finite (substData P).subst.V := (inferInstance : Finite K.V)
    have : Finite (substData P).subst.E := (inferInstance : Finite (substData P).SE)
    have : Finite (substData P).subst.F := (inferInstance : Finite (substData P).SF)
    obtain ⟨K', h1, h2, h3, v₀', f, ψ', hc, hK', h0', hf⟩ := ih _ hlt (substData P).subst
      (partEmbSubst ψ P) (insert H S) rfl
      (by
        rintro L (rfl | hL) hL0
        · exact clean_subst_self ψ P
        · exact clean_subst ψ P (hS L hL hL0))
      hpush.1 h0 ((substData P).gmap.fV v₀)
    exact ⟨K', h1, h2, h3, v₀', f.comp ((substData P).gmap.pi1Hom
      ((substData P).respectsRels (hDF P) v₀)), ψ', hc, hK', h0', hf.comp (hpush.2 v₀)⟩
  · -- nothing to do
    refine ih _ hlt K ψ (insert H S) rfl ?_ hK h0 v₀
    rintro L (rfl | hL) hL0
    · have hns : ¬ Group.IsSolvable L := fun hs => hgood ⟨hL0, hs⟩
      exact clean_of_not_hasFixed fun hfix => hns (hFS K hK h0 L hfix)
    · exact hS L hL hL0

end CombComplex

end CDCompact.Comb

namespace CDCompact.Comb

open CombComplex

/-- **Reduction to reduced `1`-skeleta** ([SC25, proof of Thm 3.8], first step). Finitely many
`G`-forest collapses turn a finite acyclic fixed-point-free complex into one with reduced
`1`-skeleton. Acyclicity and fixed-point-freeness are preserved, and the fundamental group maps
onto the new one. -/
theorem exists_reduced {G : Type} [Group G] :
    ∀ (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F], K.Acyclic →
      ¬ K.HasFixedVertex → ∀ v₀ : K.V,
      ∃ (K' : CombComplex G) (v₀' : K'.V) (f : pi1 K v₀ →* pi1 K' v₀'),
        Finite K'.V ∧ Finite K'.E ∧ Finite K'.F ∧ K'.Acyclic ∧ K'.IsReduced ∧
          ¬ K'.HasFixedVertex ∧ Function.Surjective f := by
  intro K
  induction hn : Nat.card K.E using Nat.strong_induction_on generalizing K with
  | _ n ih =>
  intro _ _ _ hK h0 v₀
  by_cases hR : K.IsReduced
  · exact ⟨K, v₀, MonoidHom.id _, inferInstance, inferInstance, inferInstance, hK, hR, h0,
      Function.surjective_id⟩
  simp only [CombComplex.IsReduced, not_forall, not_not] at hR
  obtain ⟨e, he⟩ := hR
  set T : Set K.E := MulAction.orbit G e
  have hT : ∀ (g : G) e', e' ∈ T → g • e' ∈ T := fun g e' ⟨k, hk⟩ => ⟨g * k, by
    rw [← hk]; exact mul_smul g k e⟩
  have hTf : IsForestSet T := he
  set K₁ := forestCollapse hT
  have : Finite K₁.V := (inferInstance : Finite (Quotient (K.tsetoid T)))
  have : Finite K₁.E := (inferInstance : Finite {e' : K.E // e' ∉ T})
  have : Finite K₁.F := (inferInstance : Finite {σ : K.F // σ ∉ (∅ : Set K.F)})
  have hlt : Nat.card K₁.E < n := by
    rw [← hn]
    exact Finite.card_subtype_lt (p := fun e' => e' ∉ T) (x := e) (by simp [T])
  obtain ⟨K', v₀', f, h1, h2, h3, hK', hR', h0', hf⟩ := ih _ hlt K₁ rfl
    (acyclic_forestCollapse hT hK hTf) (not_hasFixedVertex_forestCollapse hT hTf h0)
    ((forestData hT).q v₀)
  exact ⟨K', v₀', f.comp ((forestData hT).gmap.pi1Hom ((forestData hT).respectsRels v₀)),
    h1, h2, h3, hK', hR', h0', hf.comp (pi1_forestCollapse_surjective hT hK v₀)⟩

end CDCompact.Comb

namespace CDCompact.Comb

open CombComplex MulAction Set

variable {G : Type} [Group G]

/-- **[SC25, Thm 3.8], combinatorial form** (Oliver–Segev inputs as hypotheses). Let `G` be finite
with `FixSolvable G`, and let `X` be an Oliver–Segev graph for `G`. Every finite acyclic
fixed-point-free combinatorial `G`-2-complex `K` maps onto, on `π₁`, a finite acyclic
fixed-point-free complex `K'` with the following shape:
* `K'` contains `X` as an equivariant subgraph, bijective on vertices;
* the edges outside `X` and all 2-cells are free;
* there is one more orbit of 2-cells than of edges outside `X` (orbit Euler characteristic). -/
theorem combRefinement [Finite G] (hFS : FixSolvable G) (X : CombComplex G) [Finite X.V]
    [Finite X.E] (hX : IsOSGraph X) (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F]
    (hK : K.Acyclic) (h0 : ¬ K.HasFixedVertex) (v₀ : K.V) :
    ∃ (K' : CombComplex G) (_ : Finite K'.V) (_ : Finite K'.E) (_ : Finite K'.F) (v₀' : K'.V)
      (f : pi1 K v₀ →* pi1 K' v₀') (ψ : PartEmb X K' univ),
      Function.Surjective f ∧ K'.Acyclic ∧ ¬ K'.HasFixedVertex ∧
        (∀ e : K'.E, e ∉ range ψ.fE → stabilizer G e = ⊥) ∧
        (∀ σ : K'.F, stabilizer G σ = ⊥) ∧
        (Nat.card (orbitRel.Quotient G K'.F) : ℤ) =
          Nat.card (orbitRel.Quotient G K'.E) - Nat.card (orbitRel.Quotient G X.E) + 1 := by
  -- forest collapses
  obtain ⟨K₁, v₁, f₁, hV₁, hE₁, hF₁, hK₁, hR₁, h0₁, hf₁⟩ := exists_reduced K hK h0 v₀
  -- vertex identification
  obtain ⟨φ, -, hφ⟩ := equiv_of_stabParam hX.stabParam
    (stabParam_of_reduced hK₁ hR₁ (hFS K₁ hK₁ h0₁))
  have hne := nonempty_E_of_acyclic hK₁ h0₁
  let φ₀ : PartEmb X K₁ ∅ :=
    { fV := φ, fE := fun _ => Classical.arbitrary _, smul_V := hφ, bijV := φ.bijective,
      smul_E := fun _ _ h => absurd h (notMem_empty _),
      src := fun _ h => absurd h (notMem_empty _), tgt := fun _ h => absurd h (notMem_empty _),
      injE := fun _ h => absurd h (notMem_empty _) }
  -- expansions
  obtain ⟨K₂, hV₂, hE₂, hF₂, v₂, f₂, ψ₂, hK₂, h0₂, hf₂⟩ := exists_partEmb_univ _ K₁ ∅
    (fun _ _ h => absurd h (notMem_empty _)) rfl hK₁ h0₁ φ₀ v₁
  -- pushouts
  obtain ⟨K₃, hV₃, hE₃, hF₃, v₃, f₃, ψ₃, hclean, hK₃, h0₃, hf₃⟩ :=
    exists_clean hFS hX _ K₂ ψ₂ ∅ rfl (fun _ h => absurd h (notMem_empty _)) hK₂ h0₂ v₂
  refine ⟨K₃, hV₃, hE₃, hF₃, v₃, f₃.comp (f₂.comp f₁), ψ₃, hf₃.comp (hf₂.comp hf₁), hK₃, h0₃,
    fun e he => ?_, fun σ => ?_, ?_⟩
  · by_contra hne
    exact he ((hclean _ hne).1 e fun h hh => hh)
  · by_contra hne
    exact (hclean _ hne).2 σ fun h hh => hh
  · have hV := MulAction.card_orbits_eq_of_bijective ψ₃.fV ψ₃.bijV ψ₃.smul_V
    have he := hK₃.card_orbits_sub_add_eq_one
    have hXo := hX.orbits
    rw [hV, hXo] at he
    linarith

end CDCompact.Comb
