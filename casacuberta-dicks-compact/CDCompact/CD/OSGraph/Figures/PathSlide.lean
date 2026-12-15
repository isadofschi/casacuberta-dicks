/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.Figures.Pattern

/-!
# Leaf lemma and path-slide lemma

* `leafLemma`: under (L1)–(L3), every `H`-fixed vertex of type `τ` is a leaf of `X^H`,
  and `X^H` minus the type-`τ` vertices (`leafRest K H τ`) is connected.
* `Rewire K`: new endpoints and attaching walks on the cells of `K` (same `V, E, F` and actions);
  `Rewire.cx` is the resulting complex. Slides (`Rewire.ofSlide`) and reorientations
  (`Rewire.ofReorient`) of a rewired complex are again rewirings of `K`, so iterated slides stay
  on the cells of `K` and patterns can be compared (`Rewire.pattern_of_agree`).
* `pattern_slide_of_ne`, `pattern_slide_self`, `pattern_reorient`: how one slide / reorientation
  changes patterns.
* `pathSlide`: slide the moving end of `e'` (`G_{e'} = H`) along an `H`-fixed path
  avoiding `G e'`; the result is an `OSCx` rewiring of `K` in which `e'` has endpoints `{p, t}`
  and all other edges are unchanged.

## Source

The repeated use of [SC25, Lemma 3.9] in the proof of [SC25, Prop. 3.10], made precise (leaf lemma,
path slide).
-/

open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-- `X^H` minus the vertices of type `τ` (as an edge set). -/
def leafRest (K : CombComplex G) (H : Subgroup G) (τ : orbitRel.Quotient G K.V) : Set K.E :=
  {e | e ∈ K.FE H ∧ K.vtype (K.src e) ≠ τ ∧ K.vtype (K.tgt e) ≠ τ}

/-! ### Rewirings -/

/-- **New endpoints and attaching walks on the cells of `K`.** -/
structure Rewire (K : CombComplex G) where
  src : K.E → K.V
  tgt : K.E → K.V
  smul_src : ∀ (g : G) (e : K.E), src (g • e) = g • src e
  smul_tgt : ∀ (g : G) (e : K.E), tgt (g • e) = g • tgt e
  base : K.F → K.V
  walk : K.F → List (K.E × Bool)
  isWalk : ∀ σ, IsWalk src tgt (base σ) (walk σ)
  closed : ∀ σ, walkEnd src tgt (base σ) (walk σ) = base σ
  smul_base : ∀ (g : G) (σ : K.F), base (g • σ) = g • base σ
  smul_walk : ∀ (g : G) (σ : K.F), walk (g • σ) = (walk σ).map fun p => (g • p.1, p.2)

namespace Rewire

variable {K : CombComplex G}

/-- The rewired complex: cells and actions of `K`. -/
@[reducible] def cx (R : Rewire K) : CombComplex G where
  V := K.V
  E := K.E
  F := K.F
  actV := K.actV
  actE := K.actE
  actF := K.actF
  src := R.src
  tgt := R.tgt
  smul_src := R.smul_src
  smul_tgt := R.smul_tgt
  base := R.base
  walk := R.walk
  isWalk := R.isWalk
  closed := R.closed
  smul_base := R.smul_base
  smul_walk := R.smul_walk

variable (K) in
/-- `K` itself. -/
def refl : Rewire K :=
  ⟨K.src, K.tgt, K.smul_src, K.smul_tgt, K.base, K.walk, K.isWalk, K.closed, K.smul_base,
    K.smul_walk⟩

/-- A rewiring of a rewiring of `K` is a rewiring of `K`. -/
def flat {R : Rewire K} (R' : Rewire R.cx) : Rewire K :=
  ⟨R'.src, R'.tgt, R'.smul_src, R'.smul_tgt, R'.base, R'.walk, R'.isWalk, R'.closed,
    R'.smul_base, R'.smul_walk⟩

/-- A slide of a rewiring, as a rewiring of `K` (`(R.ofSlide D).cx` is `D.slide`). -/
noncomputable def ofSlide (R : Rewire K) (D : R.cx.SlideData) : Rewire K :=
  ⟨D.slide.src, D.slide.tgt, D.slide.smul_src, D.slide.smul_tgt, D.slide.base, D.slide.walk,
    D.slide.isWalk, D.slide.closed, D.slide.smul_base, D.slide.smul_walk⟩

/-- A reorientation of a rewiring, as a rewiring of `K`. -/
noncomputable def ofReorient (R : Rewire K) (D : R.cx.ReorientData) : Rewire K :=
  ⟨D.reorient.src, D.reorient.tgt, D.reorient.smul_src, D.reorient.smul_tgt, D.reorient.base,
    D.reorient.walk, D.reorient.isWalk, D.reorient.closed, D.reorient.smul_base,
    D.reorient.smul_walk⟩

/-- Patterns of a rewiring agreeing with `K` off the orbit of `e'`. -/
lemma pattern_of_agree (R : Rewire K) {e' : K.E}
    (hag : ∀ y : K.E, (∀ g : G, g • e' ≠ y) → R.src y = K.src y ∧ R.tgt y = K.tgt y)
    (j : orbitRel.Quotient G K.E) (hj : j ≠ K.eorb e') : R.cx.pattern j = K.pattern j := by
  induction j using Quotient.inductionOn with
  | h e =>
    change R.cx.pattern (R.cx.eorb e) = K.pattern (K.eorb e)
    have hy : ∀ g : G, g • e' ≠ e := fun g hg => hj (by
      change K.eorb e = K.eorb e'
      rw [← hg, K.eorb_smul])
    rw [pattern_eorb, pattern_eorb]
    change s(K.vtype (R.src e), K.vtype (R.tgt e)) = _
    rw [(hag e hy).1, (hag e hy).2]

lemma pattern_self (R : Rewire K) (e : K.E) :
    R.cx.pattern (K.eorb e) = s(K.vtype (R.src e), K.vtype (R.tgt e)) := rfl

end Rewire

/-! ### Patterns under one slide / reorientation -/

lemma SlideData.not_inO_iff {K : CombComplex G} (D : K.SlideData) {y : K.E} :
    ¬ D.InO y ↔ ∀ g : G, g • D.e ≠ y :=
  ⟨fun h g hg => h ⟨g, hg⟩, fun h ⟨g, hg⟩ => h g hg⟩

/-- A slide changes only the pattern of the slid orbit. -/
lemma pattern_slide_of_ne {K : CombComplex G} (D : K.SlideData) (j : orbitRel.Quotient G K.E)
    (hj : j ≠ K.eorb D.e) : D.slide.pattern j = K.pattern j := by
  induction j using Quotient.inductionOn with
  | h e =>
    change D.slide.pattern (D.slide.eorb e) = K.pattern (K.eorb e)
    have hy : ¬ D.InO e := fun ⟨g, hg⟩ => hj (by
      change K.eorb e = K.eorb D.e
      rw [← hg, K.eorb_smul])
    rw [pattern_eorb, pattern_eorb, D.slide_src_of_not hy]
    rfl

/-- **The slid orbit**: `e : v → w` slid along `s : u → v` has pattern `{type u, type w}`. -/
lemma pattern_slide_self {K : CombComplex G} (D : K.SlideData) :
    D.slide.pattern (K.eorb D.e) =
      s(K.vtype (stStart K.src K.tgt D.s), K.vtype (K.tgt D.e)) := by
  change D.slide.pattern (D.slide.eorb D.e) = _
  rw [pattern_eorb]
  have := D.slide_src_smul_e 1
  rw [one_smul, one_smul] at this
  rw [this]
  rfl

/-- Reorientation does not change patterns. -/
lemma pattern_reorient {K : CombComplex G} (R : K.ReorientData) (j : orbitRel.Quotient G K.E) :
    R.reorient.pattern j = K.pattern j := by
  induction j using Quotient.inductionOn with
  | h e =>
    change R.reorient.pattern (R.reorient.eorb e) = K.pattern (K.eorb e)
    rw [pattern_eorb, pattern_eorb]
    change s(K.vtype (R.src' e), K.vtype (R.tgt' e)) = _
    by_cases h : R.P e
    · rw [R.src'_of h, R.tgt'_of h, Sym2.eq_swap]
    · rw [R.src'_of_not h, R.tgt'_of_not h]

end CDCompact.Comb.CombComplex

namespace CDCompact.OSExamples

open CDCompact.Comb.CombComplex

variable {G : Type} [Group G] [Finite G] {K : CombComplex G}

lemma xor_of_pattern {α : Type*} {a b τ τ' : α} (hne : τ ≠ τ') (h : s(a, b) = s(τ, τ')) :
    Xor (a = τ) (b = τ) := by
  rw [Sym2.eq_iff] at h
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨h1, fun h => hne (h2 ▸ h).symm⟩
  · exact Or.inr ⟨h2, fun h => hne (h1 ▸ h).symm⟩

/-- **Leaf lemma**. Let `G_{e₀} = H`, `pattern (G e₀) = {τ, τ'}` with `τ ≠ τ'`, and
* (L1) `G_x ⊓ N(H) ≤ H` for every `H`-fixed vertex `x` of type `τ`;
* (L2) every `H`-fixed edge with an endpoint of type `τ` lies in `G e₀`;
* (L3) `X^H` has a vertex of type `≠ τ`.

Then every `H`-fixed vertex of type `τ` lies on exactly one `H`-fixed edge, and `X^H` minus the
type-`τ` vertices is connected. -/
theorem leafLemma (hK : OSCx K) {H : Subgroup G} {e₀ : K.E} (he₀ : stabilizer G e₀ = H)
    {τ τ' : orbitRel.Quotient G K.V} (hττ' : τ ≠ τ') (hpat : K.pattern (K.eorb e₀) = s(τ, τ'))
    (L1 : ∀ x : K.V, (∀ h ∈ H, h • x = x) → K.vtype x = τ → stabilizer G x ⊓ Subgroup.normalizer (H : Set G) ≤ H)
    (L2 : ∀ e ∈ K.FE H, (K.vtype (K.src e) = τ ∨ K.vtype (K.tgt e) = τ) →
      K.eorb e = K.eorb e₀)
    (L3 : ∃ w : K.V, (∀ h ∈ H, h • w = w) ∧ K.vtype w ≠ τ) :
    (∀ x : K.V, (∀ h ∈ H, h • x = x) → K.vtype x = τ →
      ∃! e : K.E, e ∈ K.FE H ∧ (K.src e = x ∨ K.tgt e = x)) ∧
    ∀ v w : K.V, (∀ h ∈ H, h • v = v) → (∀ h ∈ H, h • w = w) → K.vtype v ≠ τ →
      K.vtype w ≠ τ → Graph.conn K.src K.tgt (K.leafRest H τ) v w := by
  classical
  have hH : H ≠ ⊥ := he₀ ▸ hK.stab_edge_ne_bot e₀
  have hs : Group.IsSolvable H := he₀ ▸ hK.stab_edge_solvable e₀
  have hnot2 : ∀ e ∈ K.FE H, ¬ (K.vtype (K.src e) = τ ∧ K.vtype (K.tgt e) = τ) := by
    rintro e he ⟨h1, h2⟩
    have hpe := hpat
    rw [← L2 e he (Or.inl h1), pattern_eorb] at hpe
    rcases xor_of_pattern hττ' hpe with ⟨-, h⟩ | ⟨-, h⟩
    · exact h h2
    · exact h h1
  have uniq : ∀ x : K.V, K.vtype x = τ → ∀ e₁ e₂ : K.E, e₁ ∈ K.FE H →
      (K.src e₁ = x ∨ K.tgt e₁ = x) → e₂ ∈ K.FE H → (K.src e₂ = x ∨ K.tgt e₂ = x) →
      (∀ h ∈ H, h • x = x) → e₁ = e₂ := by
    intro x hxτ e₁ e₂ h₁ hx₁ h₂ hx₂ hx
    have hτ : ∀ e : K.E, (K.src e = x ∨ K.tgt e = x) →
        (K.vtype (K.src e) = τ ∨ K.vtype (K.tgt e) = τ) := by
      rintro e (h | h)
      · exact Or.inl (by rw [h]; exact hxτ)
      · exact Or.inr (by rw [h]; exact hxτ)
    have ho₁ := K.mem_orbit_of_eorb (L2 e₁ h₁ (hτ e₁ hx₁))
    have ho₂ := K.mem_orbit_of_eorb (L2 e₂ h₂ (hτ e₂ hx₂))
    obtain ⟨n, hn, hne⟩ := MulAction.exists_normalizer_smul_eq_of_fixed ho₁ ho₂ he₀ h₁ h₂
    have hs₂ : K.src e₂ = n • K.src e₁ := by rw [← hne, K.smul_src]
    have ht₂ : K.tgt e₂ = n • K.tgt e₁ := by rw [← hne, K.smul_tgt]
    have hn2 := hnot2 e₂ h₂
    have hnx : n • x = x := by
      rcases hx₁ with h1 | h1 <;> rcases hx₂ with h2 | h2
      · rw [← h1, ← hs₂, h2, h1]
      · exact (hn2 ⟨by rw [hs₂, K.vtype_smul, h1, hxτ], by rw [h2, hxτ]⟩).elim
      · exact (hn2 ⟨by rw [h2, hxτ], by rw [ht₂, K.vtype_smul, h1, hxτ]⟩).elim
      · rw [← h1, ← ht₂, h2, h1]
    have hnH : n ∈ H := L1 x hx hxτ ⟨mem_stabilizer_iff.mpr hnx, hn⟩
    rw [← hne, h₁ n hnH]
  have exist : ∀ x : K.V, (∀ h ∈ H, h • x = x) → K.vtype x = τ →
      ∃ e ∈ K.FE H, (K.src e = x ∨ K.tgt e = x) := by
    intro x hx hxτ
    obtain ⟨w, hw, hwτ⟩ := L3
    have hxw : w ∉ ({x} : Set K.V) := fun h =>
      hwτ (by rw [Set.mem_singleton_iff.mp h]; exact hxτ)
    obtain ⟨e, he, hxor⟩ :=
      Graph.cut_of_conn {x} (hK.conn hH hs x w hx hw) (Set.mem_singleton x) hxw
    refine ⟨e, he, ?_⟩
    rcases hxor with ⟨h, -⟩ | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr h
  refine ⟨fun x hx hxτ => ?_, ?_⟩
  · obtain ⟨e, he, hex⟩ := exist x hx hxτ
    exact ⟨e, ⟨he, hex⟩, fun e' ⟨he', hex'⟩ => uniq x hxτ e' e he' hex' he hex hx⟩
  -- connectivity: retract each type-`τ` vertex to its unique neighbour
  let other : K.E → K.V → K.V := fun e y => if K.src e = y then K.tgt e else K.src e
  let r : K.V → K.V := fun y =>
    if h : (∀ hh ∈ H, hh • y = y) ∧ K.vtype y = τ then other (exist y h.1 h.2).choose y else y
  have r_of_not : ∀ y, K.vtype y ≠ τ → r y = y := fun y hy => dite_eq_right fun h => hy h.2
  have r_of : ∀ (y : K.V) (e : K.E), (∀ hh ∈ H, hh • y = y) → K.vtype y = τ → e ∈ K.FE H →
      (K.src e = y ∨ K.tgt e = y) → r y = other e y := by
    intro y e hy hyτ he hey
    have hc := (exist y hy hyτ).choose_spec
    have hce : (exist y hy hyτ).choose = e := uniq y hyτ _ _ hc.1 hc.2 he hey hy
    show (if h : (∀ hh ∈ H, hh • y = y) ∧ K.vtype y = τ then
      other (exist y h.1 h.2).choose y else y) = _
    rw [dite_eq_left ⟨hy, hyτ⟩, hce]
  have key : ∀ e ∈ K.FE H,
      Graph.conn K.src K.tgt (K.leafRest H τ) (r (K.src e)) (r (K.tgt e)) := by
    intro e he
    have hne := hK.src_ne_tgt e
    by_cases ha : K.vtype (K.src e) = τ
    · have hb : K.vtype (K.tgt e) ≠ τ := fun hb => hnot2 e he ⟨ha, hb⟩
      rw [r_of _ e (fixedFE_src he) ha he (Or.inl rfl), r_of_not _ hb]
      have : other e (K.src e) = K.tgt e := ite_eq_left rfl
      rw [this]
      exact Graph.conn_refl _ _
    · by_cases hb : K.vtype (K.tgt e) = τ
      · rw [r_of_not _ ha, r_of _ e (fixedFE_tgt he) hb he (Or.inr rfl)]
        have : other e (K.tgt e) = K.src e := ite_eq_right hne
        rw [this]
        exact Graph.conn_refl _ _
      · rw [r_of_not _ ha, r_of_not _ hb]
        exact Graph.conn_edge ⟨he, ha, hb⟩
  have main : ∀ a b : K.V, Graph.conn K.src K.tgt (K.FE H) a b →
      Graph.conn K.src K.tgt (K.leafRest H τ) (r a) (r b) := by
    intro a b hab
    induction hab with
    | rel x y hxy =>
      obtain ⟨e, he, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ := hxy
      · exact key e he
      · exact Graph.conn_symm (key e he)
    | refl => exact Graph.conn_refl _ _
    | symm _ _ _ ih => exact Graph.conn_symm ih
    | trans _ _ _ _ _ ih1 ih2 => exact Graph.conn_trans ih1 ih2
  intro v w hv hw hvτ hwτ
  have := main v w (hK.conn hH hs v w hv hw)
  rwa [r_of_not v hvτ, r_of_not w hwτ] at this

/-! ### Path-slide lemma -/

/-- `R` agrees with `K` off the orbit of `e'`. -/
def Agree (R : Rewire K) (e' : K.E) : Prop :=
  ∀ y : K.E, (∀ g : G, g • e' ≠ y) → R.src y = K.src y ∧ R.tgt y = K.tgt y

omit [Finite G] in
lemma stEnd_agree {R : Rewire K} {e' : K.E} (hag : Agree R e') {s : K.E × Bool}
    (hs : ∀ g : G, g • e' ≠ s.1) : stEnd R.src R.tgt s = stEnd K.src K.tgt s := by
  rcases s with ⟨f, b⟩
  obtain ⟨h1, h2⟩ := hag f hs
  cases b <;> simp [stEnd, h1, h2]

omit [Finite G] in
lemma stStart_agree {R : Rewire K} {e' : K.E} (hag : Agree R e') {s : K.E × Bool}
    (hs : ∀ g : G, g • e' ≠ s.1) : stStart R.src R.tgt s = stStart K.src K.tgt s := by
  rcases s with ⟨f, b⟩
  obtain ⟨h1, h2⟩ := hag f hs
  cases b <;> simp [stStart, h1, h2]

/-- One slide step: move the source of `e'` from `y` to `z` along a signed `H`-fixed edge
`s : z → y` outside `G e'`. -/
lemma slide_step {e' : K.E} {H : Subgroup G} (hH : stabilizer G e' = H) {p y z : K.V}
    (R : Rewire K) (hR : OSCx R.cx) (hag : Agree R e') (hy : R.src e' = y) (hp : R.tgt e' = p)
    (s : K.E × Bool) (hsH : s.1 ∈ K.FE H) (hso : ∀ g : G, g • e' ≠ s.1)
    (hend : stEnd K.src K.tgt s = y) (hstart : stStart K.src K.tgt s = z) :
    ∃ R' : Rewire K, OSCx R'.cx ∧ Agree R' e' ∧ R'.src e' = z ∧ R'.tgt e' = p := by
  let D : R.cx.SlideData :=
    { e := e'
      s := s
      hs := by
        show stEnd R.src R.tgt s = R.src e'
        rw [stEnd_agree hag hso, hend, hy]
      stab_le := fun h hh => by
        rw [hH] at hh
        exact mem_stabilizer_iff.mpr (hsH h hh)
      not_orbit := hso }
  refine ⟨R.ofSlide D, hR.slide D, fun y' hy' => ?_, ?_, hp⟩
  · have hn : ¬ D.InO y' := (D.not_inO_iff).mpr hy'
    exact ⟨(D.slide_src_of_not hn).trans (hag y' hy').1, (hag y' hy').2⟩
  · have := D.slide_src_smul_e 1
    rw [one_smul, one_smul] at this
    refine this.trans ?_
    show stStart R.src R.tgt s = z
    rw [stStart_agree hag hso, hstart]

/-- **Path-slide lemma**. Let `G_{e'} = H` and let `e'` have endpoints `{p, x}`. If
`x` is joined to `t` by `H`-fixed edges outside `G e'`, then successive slides (after possibly
reorienting `G e'`) give an `OSCx` rewiring `R` of `K` in which `e'` has endpoints `{p, t}` and
every edge outside `G e'` keeps its endpoints. Hence the pattern of `G e'` becomes
`{type p, type t}` and all other patterns are unchanged. -/
theorem pathSlide (hK : OSCx K) {e' : K.E} {H : Subgroup G} (hH : stabilizer G e' = H)
    {p x t : K.V} (hends : s(K.src e', K.tgt e') = s(p, x))
    (hpath : Graph.conn K.src K.tgt {f | f ∈ K.FE H ∧ ∀ g : G, g • e' ≠ f} x t) :
    ∃ R : Rewire K, OSCx R.cx ∧ Agree R e' ∧ s(R.src e', R.tgt e') = s(p, t) ∧
      (∀ j, j ≠ K.eorb e' → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb e') = s(K.vtype p, K.vtype t) := by
  have step0 : ∃ R : Rewire K, OSCx R.cx ∧ Agree R e' ∧ R.src e' = x ∧ R.tgt e' = p := by
    rw [Sym2.eq_iff] at hends
    rcases hends with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · let D : K.ReorientData :=
        { P := fun y => ∃ g : G, g • e' = y
          smul_iff := fun g y => ⟨fun ⟨k, hk⟩ => ⟨g⁻¹ * k, by rw [mul_smul, hk, inv_smul_smul]⟩,
            fun ⟨k, hk⟩ => ⟨g * k, by rw [mul_smul, hk]⟩⟩ }
      have hD : D.P e' := ⟨1, one_smul G e'⟩
      refine ⟨(Rewire.refl K).ofReorient D, hK.reorient D, fun y hy => ?_, ?_, ?_⟩
      · have hn : ¬ D.P y := fun ⟨g, hg⟩ => hy g hg
        exact ⟨D.src'_of_not hn, D.tgt'_of_not hn⟩
      · exact (D.src'_of hD).trans h2
      · exact (D.tgt'_of hD).trans h1
    · exact ⟨Rewire.refl K, hK, fun _ _ => ⟨rfl, rfl⟩, h1, h2⟩
  have main : ∀ y, Relation.ReflTransGen (Graph.adj K.src K.tgt
      {f | f ∈ K.FE H ∧ ∀ g : G, g • e' ≠ f}) x y →
      ∃ R : Rewire K, OSCx R.cx ∧ Agree R e' ∧ R.src e' = y ∧ R.tgt e' = p := by
    intro y hy
    induction hy with
    | refl => exact step0
    | tail _ hyz ih =>
      obtain ⟨R, hR, hag, hs, hp⟩ := ih
      obtain ⟨f, ⟨hfH, hfo⟩, hf⟩ := hyz
      rcases hf with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact slide_step hH R hR hag hs hp (f, false) hfH hfo h1 h2
      · exact slide_step hH R hR hag hs hp (f, true) hfH hfo h2 h1
  obtain ⟨R, hR, hag, hs, hp⟩ := main t (Graph.reflTransGen_of_conn hpath)
  refine ⟨R, hR, hag, by rw [hs, hp, Sym2.eq_swap], fun j hj => R.pattern_of_agree hag j hj, ?_⟩
  rw [R.pattern_self, hs, hp, Sym2.eq_swap]

end CDCompact.OSExamples
