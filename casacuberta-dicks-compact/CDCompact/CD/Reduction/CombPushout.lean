/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Subst
import CDCompact.Shared.AlgebraicTopology.CombComplex.TreeWalk
import CDCompact.CD.Reduction.CombExpansion
import CDCompact.Shared.AlgebraicTopology.CombComplex.FixedEdges
import CDCompact.Shared.GroupTheory.GroupAction.Basic

/-!
# The pushout step of [SC25, Thm 3.8] for combinatorial complexes

Let `A` be a `G`-invariant set of edges (in [SC25], the edges of `XOS(G)`) and `H ≤ G` such that:
* `A^H` is a tree spanning the `H`-fixed vertices;
* every `H`-fixed edge outside `A` has stabilizer exactly `H`.

Deleting the orbits of `H`-fixed edges outside `A` and of `H`-fixed 2-cells, and replacing each
deleted edge by a tree path in `A^{gHg⁻¹}`, keeps `K` acyclic and is onto on `π₁` (`pushout`).

General tools:
* `exists_equivariant_section` and `walkAct` (in `CombComplex/ActWalk.lean`): equivariant choices;
* `exists_walk_of_conn`: walks from connectivity;
* `toKept`: a walk avoiding the deleted edges, read as a walk of kept edges.

## Source

The pushout step in the proof of [SC25, Thm. 3.8], combinatorial form.
-/

open CategoryTheory Finsupp Set MulAction

namespace CDCompact.Comb

namespace CombComplex

variable {G : Type} [Group G] {K : CombComplex G}

/-- A walk avoiding `D`, as a walk of kept edges. -/
def toKept {D : Set K.E} (l : List (K.E × Bool)) (h : ∀ p ∈ l, p.1 ∉ D) :
    List ({e : K.E // e ∉ D} × Bool) :=
  l.attach.map fun p => (⟨p.1.1, h p.1 p.2⟩, p.1.2)

lemma map_toKept {D : Set K.E} (l : List (K.E × Bool)) (h : ∀ p ∈ l, p.1 ∉ D) :
    (toKept l h).map (mapStep Subtype.val) = l := by
  simp only [toKept, List.map_map]
  conv_rhs => rw [← List.attach_map_subtype_val l]
  rfl

lemma map_injective_val {D : Set K.E} :
    Function.Injective (List.map (mapStep (Subtype.val : {e : K.E // e ∉ D} → K.E))) :=
  List.map_injective_iff.mpr fun a b h => Prod.ext_iff.mpr
    ⟨Subtype.ext (by simpa [mapStep] using congrArg Prod.fst h),
      by simpa [mapStep] using congrArg Prod.snd h⟩

lemma isWalk_toKept {D : Set K.E} (l : List (K.E × Bool)) (h : ∀ p ∈ l, p.1 ∉ D) (x : K.V) :
    IsWalk (fun e : {e : K.E // e ∉ D} => K.src e.1) (fun e => K.tgt e.1) x (toKept l h) ↔
      IsWalk K.src K.tgt x l := by
  rw [← isWalk_map (src' := K.src) (tgt' := K.tgt) id Subtype.val (fun _ => rfl) (fun _ => rfl)
    Function.injective_id x (toKept l h), map_toKept]
  rfl

lemma walkEnd_toKept {D : Set K.E} (l : List (K.E × Bool)) (h : ∀ p ∈ l, p.1 ∉ D) (x : K.V) :
    walkEnd (fun e : {e : K.E // e ∉ D} => K.src e.1) (fun e => K.tgt e.1) x (toKept l h) =
      walkEnd K.src K.tgt x l := by
  have := walkEnd_map (src' := K.src) (tgt' := K.tgt) (src := fun e : {e : K.E // e ∉ D} =>
    K.src e.1) (tgt := fun e => K.tgt e.1) id Subtype.val (fun _ => rfl) (fun _ => rfl) x
    (toKept l h)
  rw [map_toKept] at this
  exact this.symm

lemma walkChain_toKept {D : Set K.E} (l : List (K.E × Bool)) (h : ∀ p ∈ l, p.1 ∉ D) :
    mapDomain Subtype.val (walkChain (toKept l h)) = walkChain l := by
  rw [← walkChain_map', map_toKept]

/-! ### The pushout data -/

section Pushout

variable (K) (H : Subgroup G) (A : Set K.E)

/-- Hypotheses of the pushout step. -/
structure PushoutHyp : Prop where
  smul_A : ∀ (g : G) e, e ∈ A → g • e ∈ A
  forest : IsForestSet (A ∩ K.FE H)
  conn : ∀ v w : K.V, (∀ h ∈ H, h • v = v) → (∀ h ∈ H, h • w = w) →
    Graph.conn K.src K.tgt (A ∩ K.FE H) v w
  stab : ∀ e, e ∈ K.FE H → e ∉ A → stabilizer G e = H

/-- The deleted edges: translates of `H`-fixed edges outside `A`. -/
def pD : Set K.E := {e | ∃ (g : G) (e₀ : K.E), e₀ ∈ K.FE H ∧ e₀ ∉ A ∧ e = g • e₀}

/-- The deleted 2-cells: translates of `H`-fixed 2-cells. -/
def pDF : Set K.F := {σ | ∃ (g : G) (σ₀ : K.F), (∀ h ∈ H, h • σ₀ = σ₀) ∧ σ = g • σ₀}

variable {K H A}

lemma smul_pD (g : G) (e : K.E) (he : e ∈ K.pD H A) : g • e ∈ K.pD H A := by
  obtain ⟨g₀, e₀, h1, h2, rfl⟩ := he
  exact ⟨g * g₀, e₀, h1, h2, by rw [mul_smul]⟩

lemma smul_pDF (g : G) (σ : K.F) (hσ : σ ∈ K.pDF H) : g • σ ∈ K.pDF H := by
  obtain ⟨g₀, σ₀, h1, rfl⟩ := hσ
  exact ⟨g * g₀, σ₀, h1, by rw [mul_smul]⟩

variable (P : K.PushoutHyp H A)

include P in
lemma notD_of_A {e : K.E} (he : e ∈ A) : e ∉ K.pD H A := by
  rintro ⟨g, e₀, -, h0, rfl⟩
  exact h0 (by simpa using P.smul_A g⁻¹ _ he)

/-- The condition on a replacement walk: a walk in `A` from `src e` to `tgt e`, fixed by `G_e`. -/
def RepWalk (e : K.E) (l : List (K.E × Bool)) : Prop :=
  e ∈ K.pD H A → IsWalk K.src K.tgt (K.src e) l ∧ walkEnd K.src K.tgt (K.src e) l = K.tgt e ∧
    ∀ p ∈ l, p.1 ∈ A ∧ ∀ k ∈ stabilizer G e, k • p.1 = p.1

include P in
lemma exists_rep :
    ∃ ρ' : K.E → List (K.E × Bool), (∀ e, RepWalk (H := H) (A := A) e (ρ' e)) ∧
      ∀ (g : G) e, ρ' (g • e) = (ρ' e).map (mapStep (g • ·)) := by
  let _ := walkAct (K := K)
  refine exists_equivariant_section (G := G) (RepWalk (H := H) (A := A)) ?_ ?_
  · intro g e l hq hge
    have he : e ∈ K.pD H A := by simpa using smul_pD g⁻¹ _ hge
    obtain ⟨hw, hend, hed⟩ := hq he
    refine ⟨?_, ?_, ?_⟩
    · rw [K.smul_src]; exact isWalk_smul K g _ _ hw
    · show walkEnd K.src K.tgt (K.src (g • e)) (l.map (mapStep (g • ·))) = _
      rw [K.smul_src, walkEnd_smul, hend, K.smul_tgt]
    · intro p hp
      obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hp
      refine ⟨P.smul_A g _ (hed q hq).1, fun k hk => ?_⟩
      have := (hed q hq).2 _ ((MulAction.mem_stabilizer_smul_iff g k e).mp hk)
      simp only [mapStep]
      rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
      exact this
  · intro e
    by_cases he : e ∈ K.pD H A
    · obtain ⟨g, e₀, hfix, hnA, rfl⟩ := he
      have hs : ∀ h ∈ H, h • K.src e₀ = K.src e₀ := fun h hh => by
        rw [← K.smul_src, hfix h hh]
      have ht : ∀ h ∈ H, h • K.tgt e₀ = K.tgt e₀ := fun h hh => by
        rw [← K.smul_tgt, hfix h hh]
      obtain ⟨l₀, hl₀, hle₀, hlE₀⟩ := exists_walk_of_conn (P.conn _ _ hs ht)
      have hfixl : ∀ p ∈ l₀.map (mapStep (g • ·)), p.1 ∈ A ∧
          ∀ k ∈ stabilizer G (g • e₀), k • p.1 = p.1 := by
        intro p hp
        obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hp
        refine ⟨P.smul_A g _ (hlE₀ q hq).1, fun k hk => ?_⟩
        have hk' := (MulAction.mem_stabilizer_smul_iff g k e₀).mp hk
        rw [P.stab e₀ hfix hnA] at hk'
        have := (hlE₀ q hq).2 _ hk'
        simp only [mapStep]
        rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
        exact this
      refine ⟨l₀.map (mapStep (g • ·)), fun _ => ⟨?_, ?_, hfixl⟩, fun k hk => ?_⟩
      · rw [K.smul_src]; exact isWalk_smul K g _ _ hl₀
      · rw [K.smul_src, walkEnd_smul, hle₀, K.smul_tgt]
      · show (l₀.map (mapStep (g • ·))).map (mapStep (k • ·)) = _
        conv_rhs => rw [← List.map_id (l₀.map (mapStep (g • ·)))]
        exact List.map_congr_left fun p hp => by
          simp only [mapStep, id]
          rw [(hfixl p hp).2 k hk]
    · exact ⟨[], fun h => absurd h he, fun _ _ => rfl⟩

end Pushout

/-! ### The substitution -/

section PushoutSubst

variable {H : Subgroup G} {A : Set K.E} (P : K.PushoutHyp H A)

/-- The chosen equivariant tree paths. -/
noncomputable def ρ' : K.E → List (K.E × Bool) := (exists_rep P).choose

lemma ρ'_rep (e : K.E) : RepWalk (H := H) (A := A) e (ρ' P e) := (exists_rep P).choose_spec.1 e

lemma ρ'_smul (g : G) (e : K.E) : ρ' P (g • e) = (ρ' P e).map (mapStep (g • ·)) :=
  (exists_rep P).choose_spec.2 g e

lemma ρ'_notD {e : K.E} (he : e ∈ K.pD H A) : ∀ p ∈ ρ' P e, p.1 ∉ K.pD H A :=
  fun p hp => notD_of_A P ((ρ'_rep P e he).2.2 p hp).1

open Classical in
/-- The replacement walks as walks of kept edges. -/
noncomputable def pρ (e : K.E) : List ({e : K.E // e ∉ K.pD H A} × Bool) :=
  if h : e ∈ K.pD H A then toKept (ρ' P e) (ρ'_notD P h) else []

lemma pρ_of_mem {e : K.E} (h : e ∈ K.pD H A) : pρ P e = toKept (ρ' P e) (ρ'_notD P h) := by
  classical
  unfold pρ; rw [dite_eq_left h]

/-- **The pushout data.** -/
noncomputable def substData : K.SubstData where
  D := K.pD H A
  DF := K.pDF H
  smul_D := smul_pD
  smul_DF := smul_pDF
  ρ := pρ P
  ρ_walk e he := by rw [pρ_of_mem P he]; exact (isWalk_toKept _ _ _).mpr (ρ'_rep P e he).1
  ρ_end e he := by rw [pρ_of_mem P he, walkEnd_toKept]; exact (ρ'_rep P e he).2.1
  ρ_smul g e he := by
    apply map_injective_val
    rw [pρ_of_mem P (smul_pD g e he), map_toKept, ρ'_smul, pρ_of_mem P he, List.map_map]
    conv_lhs => rw [← map_toKept (ρ' P e) (ρ'_notD P he), List.map_map]
    rfl

/-! ### The translated trees -/

variable (g : G)

/-- Vertices fixed by `gHg⁻¹`. -/
def Vg : Set K.V := {v | ∀ h ∈ H, (g * h * g⁻¹) • v = v}
/-- Edges of `A` fixed by `gHg⁻¹`. -/
def Fg : Set K.E := {e | e ∈ A ∧ ∀ h ∈ H, (g * h * g⁻¹) • e = e}

include P in
lemma forest_Fg : IsForestSet (Fg (H := H) (A := A) g) := by
  intro c hc hbd
  set x := Smith.act ℤ g⁻¹ c
  have hx : x ∈ supported ℤ ℤ (A ∩ K.FE H) := by
    rw [mem_supported']
    intro e he
    rw [Smith.act_apply, inv_inv]
    refine (mem_supported' ℤ c).mp hc _ fun hge => he ⟨?_, ?_⟩
    · simpa using P.smul_A g⁻¹ _ hge.1
    · intro h hh
      have := ((MulAction.forall_conj_smul_eq_iff (H := H) g (g • e)).mp hge.2) h hh
      simpa using this
  have hdx : CDCompact.Tree.bd K.src K.tgt x = 0 := by
    have := K.perm.equivariant 2 g⁻¹ c
    change K.d 2 (Smith.act ℤ g⁻¹ c) = Smith.act ℤ g⁻¹ (K.d 2 c) at this
    change K.d 2 x = 0
    rw [this]
    change Smith.act ℤ g⁻¹ (CDCompact.Tree.bd K.src K.tgt c) = 0
    rw [hbd, map_zero]
  have hx0 := P.forest x hx hdx
  have : c = Smith.act ℤ g x := by
    simp only [x]; rw [← Smith.act_mul, mul_inv_cancel, Smith.act_one]
  rw [this, hx0, map_zero]

/-- The translated tree, as edges of the substituted complex. -/
def Eg : Set (substData P).SE := {e' | e'.1 ∈ Fg (H := H) (A := A) g}

lemma forest_Eg : IsForestSet (K := (substData P).subst) (Eg P g) := by
  intro c hc hbd
  have hl : mapDomain Subtype.val c ∈ supported ℤ ℤ (Fg (H := H) (A := A) g) := by
    exact Graph.mapDomain_mem_supported Subtype.val (fun e he => he) hc
  have hb : CDCompact.Tree.bd K.src K.tgt (mapDomain Subtype.val c) = 0 := by
    rw [Graph.bd_mapDomain (src := (substData P).ssrc) (tgt := (substData P).stgt) id
      Subtype.val (fun _ => rfl) (fun _ => rfl), mapDomain_id]
    exact hbd
  exact mapDomain_injective Subtype.val_injective
    ((forest_Fg P g _ hl hb).trans mapDomain_zero.symm)

lemma conn_Eg : ∀ v ∈ Vg (H := H) g, ∀ w ∈ Vg (H := H) g,
    Graph.conn (substData P).ssrc (substData P).stgt (Eg P g) v w := by
  intro v hv w hw
  have h := P.conn _ _ ((MulAction.forall_conj_smul_eq_iff (H := H) g v).mp hv)
    ((MulAction.forall_conj_smul_eq_iff (H := H) g w).mp hw)
  have := Graph.conn_map (src' := (substData P).ssrc) (tgt' := (substData P).stgt) (Es' := Eg P g)
    (fun u => g • u) (fun e (he : e ∈ A ∩ K.FE H) => ⟨⟨g • e, notD_of_A P (P.smul_A g e he.1)⟩,
      ⟨P.smul_A g e he.1, (MulAction.forall_conj_smul_eq_iff (H := H) g (g • e)).mpr
        (by have hfix : ∀ h ∈ H, h • e = e := he.2; simpa using hfix)⟩,
      K.smul_src g e, K.smul_tgt g e⟩) h
  simpa using this

lemma closed_Eg : ∀ e ∈ Eg P g, (substData P).ssrc e ∈ Vg (H := H) g ∧
    (substData P).stgt e ∈ Vg (H := H) g := by
  intro e he
  refine ⟨fun h hh => ?_, fun h hh => ?_⟩
  · show (g * h * g⁻¹) • K.src e.1 = K.src e.1
    rw [← K.smul_src, he.2 h hh]
  · show (g * h * g⁻¹) • K.tgt e.1 = K.tgt e.1
    rw [← K.smul_tgt, he.2 h hh]

lemma mem_toKept {D : Set K.E} {l : List (K.E × Bool)} {h : ∀ p ∈ l, p.1 ∉ D}
    {r : {e : K.E // e ∉ D} × Bool} (hr : r ∈ toKept l h) : (r.1.1, r.2) ∈ l := by
  have := List.mem_map_of_mem (f := mapStep Subtype.val) hr
  rwa [map_toKept] at this

/-- The substituted boundary of a deleted 2-cell lies in the translated tree. -/
lemma swalk_mem_Eg {σ₀ : K.F} (hσ₀ : ∀ h ∈ H, h • σ₀ = σ₀) :
    ∀ p ∈ (substData P).swalk (K.walk (g • σ₀)), p.1 ∈ Eg P g := by
  intro p hp
  simp only [SubstData.swalk, List.mem_flatMap] at hp
  obtain ⟨q, hq, hpq⟩ := hp
  have hqfix : ∀ h ∈ H, (g * h * g⁻¹) • q.1 = q.1 := fun h hh =>
    K.fixed_of_mem_walk (by simp [mul_smul, hσ₀ h hh]) hq
  by_cases hk : q.1 ∉ (substData P).D
  · rw [(substData P).sstep_of_mem hk, List.mem_singleton] at hpq
    subst hpq
    refine ⟨by_contra fun hA => hk ⟨g, g⁻¹ • q.1,
      (MulAction.forall_conj_smul_eq_iff (H := H) g q.1).mp hqfix,
      fun h => hA (by simpa using P.smul_A g _ h), by simp⟩, hqfix⟩
  · have hD : q.1 ∈ K.pD H A := not_not.mp hk
    have key : ∀ r ∈ pρ P q.1, r.1 ∈ Eg P g := by
      intro r hr
      rw [pρ_of_mem P hD] at hr
      have hm := (ρ'_rep P q.1 hD).2.2 _ (mem_toKept hr)
      exact ⟨hm.1, fun h hh => hm.2 _ (mem_stabilizer_iff.mpr (hqfix h hh))⟩
    rcases q with ⟨e, b⟩
    cases b
    · rw [(substData P).sstep_of_not_false hk] at hpq
      simp only [rev, List.mem_reverse, List.mem_map] at hpq
      obtain ⟨r, hr, rfl⟩ := hpq
      exact key r hr
    · rw [(substData P).sstep_of_not_true hk] at hpq
      exact key p hpq

lemma base_mem_Vg {σ₀ : K.F} (hσ₀ : ∀ h ∈ H, h • σ₀ = σ₀) :
    K.base (g • σ₀) ∈ Vg (H := H) g := fun h hh => by
  rw [← K.smul_base]; congr 1; simp [mul_smul, hσ₀ h hh]

variable [Finite K.V]

/-- **The deleted 2-cells become trivial on `π₁`.** -/
lemma hDF : ∀ σ ∈ (substData P).DF, (substData P).subst.wh (K.base σ)
    ((substData P).swalk (K.walk σ)) ((substData P).walk_swalk _ _ (K.isWalk σ)).1 (K.base σ)
      (by rw [((substData P).walk_swalk _ _ (K.isWalk σ)).2, K.closed]) = 𝟙 _ := by
  rintro σ ⟨g, σ₀, hσ₀, rfl⟩
  exact walkHom_tree_closed (K := (substData P).subst) (forest_Eg P g) (Set.toFinite _)
    (closed_Eg P g) (conn_Eg P g) (base_mem_Vg g hσ₀) _ _ (swalk_mem_Eg P g hσ₀)
    (by rw [((substData P).walk_swalk _ _ (K.isWalk _)).2, K.closed])

omit [Finite K.V] in
/-- **The deleted 2-cells have null boundary chains.** -/
lemma hDFc : ∀ σ ∈ (substData P).DF, walkChain ((substData P).swalk (K.walk σ)) = 0 := by
  rintro σ ⟨g, σ₀, hσ₀, rfl⟩
  have hw := (substData P).walk_swalk _ _ (K.isWalk (g • σ₀))
  refine forest_Eg P g _ (supported_mono (show {e | ∃ b, (e, b) ∈ (substData P).swalk
    (K.walk (g • σ₀))} ⊆ Eg P g from fun e ⟨b, hb⟩ => swalk_mem_Eg P g hσ₀ (e, b) hb)
    ((substData P).subst.mem_supported_walkChain _)) ?_
  rw [(substData P).subst.bd_walkChain _ _ hw.1, hw.2, K.closed, sub_self]

omit [Finite K.V] in
/-- **Each `e - ρ e` bounds a chain of deleted 2-cells** (Segev: `K^{G_e}` is acyclic). -/
lemma hfill [Finite G] (hK : K.Acyclic) : ∀ e ∈ (substData P).D,
    ∃ y ∈ supported ℤ ℤ (substData P).DF,
      K.d 3 y = single e 1 - (substData P).lift (walkChain ((substData P).ρ e)) := by
  intro e he
  have he' : e ∈ K.pD H A := he
  have hl : (substData P).lift (walkChain ((substData P).ρ e)) = walkChain (ρ' P e) := by
    show mapDomain Subtype.val (walkChain (pρ P e)) = _
    rw [pρ_of_mem P he', walkChain_toKept]
  rw [hl]
  obtain ⟨hw, hend, hed⟩ := ρ'_rep P e he'
  set S' := stabilizer G e
  have hex := fixExact_of_hasFixed hK S' ⟨K.src e, fun k hk => by
    rw [← K.smul_src, mem_stabilizer_iff.mp hk]⟩
  have hc : single e 1 - walkChain (ρ' P e) ∈
      supported ℤ ℤ (K.perm.FixOf (S' : Set G) 3) := by
    refine sub_mem (single_mem_supported ℤ 1 fun k hk => mem_stabilizer_iff.mp hk) ?_
    refine supported_mono ?_ (K.mem_supported_walkChain _)
    rintro e' ⟨b, hb⟩ k hk
    exact (hed _ hb).2 k hk
  have hd : K.d 2 (single e 1 - walkChain (ρ' P e)) = 0 := by
    change CDCompact.Tree.bd K.src K.tgt _ = 0
    rw [map_sub, CDCompact.Tree.bd_single, K.bd_walkChain _ _ hw, hend, one_smul, sub_self]
  obtain ⟨y, hy, hdy⟩ := hex 2 _ hc hd
  refine ⟨y, supported_mono ?_ hy, hdy⟩
  intro σ hσ
  obtain ⟨g, e₀, hfix, hnA, rfl⟩ := he'
  refine ⟨g, g⁻¹ • σ, ?_, by simp⟩
  rw [← MulAction.forall_conj_smul_eq_iff (H := H) g σ]
  intro h hh
  refine hσ _ ?_
  rw [SetLike.mem_coe, MulAction.mem_stabilizer_smul_iff, P.stab e₀ hfix hnA]
  simpa [mul_assoc] using hh

end PushoutSubst

/-- After the pushout, every `H`-fixed edge lies in `A`. -/
lemma fixed_edge_subst {H : Subgroup G} {A : Set K.E} (P : K.PushoutHyp H A)
    (e : (substData P).SE) (he : ∀ h ∈ H, h • e = e) : e.1 ∈ A := by
  by_contra hA
  exact e.2 ⟨1, e.1, fun h hh => congrArg Subtype.val (he h hh), hA, by simp⟩

/-- After the pushout, no 2-cell is `H`-fixed. -/
lemma no_fixed_face_subst {H : Subgroup G} {A : Set K.E} (P : K.PushoutHyp H A)
    (σ : (substData P).SF) (hσ : ∀ h ∈ H, h • σ = σ) : False :=
  σ.2 ⟨1, σ.1, fun h hh => congrArg Subtype.val (hσ h hh), by simp⟩

/-- Stabilizers of the remaining cells are unchanged. -/
lemma stabilizer_subst_edge {H : Subgroup G} {A : Set K.E} (P : K.PushoutHyp H A)
    (e : (substData P).SE) : stabilizer G e = stabilizer G e.1 := by
  ext g; simp only [mem_stabilizer_iff]; exact Subtype.ext_iff

open CombComplex in
/-- **The pushout step of [SC25, Thm 3.8].** Under `PushoutHyp`, deleting the orbits of
`H`-fixed cells outside `A` and substituting tree paths keeps `K` acyclic, and `π₁` maps onto. -/
theorem pushout {G : Type} [Group G] [Finite G] {K : CombComplex G} [Finite K.V]
    (hK : K.Acyclic) {H : Subgroup G} {A : Set K.E} (P : K.PushoutHyp H A) :
    (substData P).subst.Acyclic ∧ ∀ v₀ : K.V,
      Function.Surjective ((substData P).gmap.pi1Hom ((substData P).respectsRels (hDF P) v₀)) :=
  ⟨(substData P).acyclic_subst hK (hDFc P) (hfill P hK),
    fun v₀ => (substData P).pi1_surjective (hDF P) hK v₀⟩


end CombComplex

end CDCompact.Comb
