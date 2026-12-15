/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.Basic
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkRep
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1Map
import CDCompact.Shared.AlgebraicTopology.CombComplex.ActWalk

/-!
# Walks, free reduction and the normal closure of the attaching loops

* List level: `rev_rev`, `rev_append`, `map_rev`; walks given by a position function
  (`isWalk_take_of_pos`, `isWalk_drop_of_pos`); positions along a walk (`stStart_getElem`);
  concatenations of closed walks (`isWalk_flatten`).
* **The free group functor** `fgF K : FreeGroupoid K.V ⥤ SingleObj (FreeGroup K.E)`, sending an
  edge `e` to `(of e)⁻¹`. The morphism of a walk `l` goes to `(mk l)⁻¹` (`fgm_wh`). On the vertex
  group this is a homomorphism `fgHom K x₀ : graphPi1 K x₀ →* FreeGroup K.E`. This is how
  equalities in the free groupoid give free reductions of walks.
* `rels_le_closure` (in `Pi1/Basic.lean`) is used for the lollipop decomposition.
* **Lollipops** `Lolli K x₀`: a walk `w` from `x₀` to the base of a 2-cell `σ` with nonempty
  attaching walk, and a sign. Its walk is `w · (∂σ)^{±1} · w⁻¹`.
* `exists_lollis_red`: a closed walk `γ` at `x₀` that dies in `π₁(K, x₀)` is, up to free
  reduction, a product of lollipop walks: `FreeGroup.Red (γ ++ rev (⋃ lollipops)) []`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.Comb

/-! ### Lists -/

section ListWalk

variable {V E : Type} {src tgt : E → V}

lemma rev_rev (l : List (E × Bool)) : rev (rev l) = l := by
  simp [rev, flipStep, List.map_reverse, Function.comp_def]

lemma rev_append (l₁ l₂ : List (E × Bool)) : rev (l₁ ++ l₂) = rev l₂ ++ rev l₁ := by
  simp [rev]

lemma map_rev {E' : Type} (f : E → E') (l : List (E × Bool)) :
    (rev l).map (mapStep f) = rev (l.map (mapStep f)) := by
  simp only [rev, List.map_reverse, List.map_map]
  rfl

lemma rev_eq_invRev (l : List (E × Bool)) : rev l = FreeGroup.invRev l := rfl

lemma mk_rev (l : List (E × Bool)) : FreeGroup.mk (rev l) = (FreeGroup.mk l)⁻¹ := by
  rw [FreeGroup.inv_mk]; rfl

lemma rev_flatten (ls : List (List (E × Bool))) :
    rev ls.flatten = (ls.reverse.map rev).flatten := by
  induction ls with
  | nil => rfl
  | cons l ls ih => simp [rev_append, ih]

lemma mk_flatten (ls : List (List (E × Bool))) :
    FreeGroup.mk ls.flatten = (ls.map FreeGroup.mk).prod := by
  induction ls with
  | nil => rfl
  | cons l ls ih => simp [← FreeGroup.mul_mk, ih]

lemma red_nil_of_mk_eq_one {L : List (E × Bool)} (h : FreeGroup.mk L = 1) :
    FreeGroup.Red L [] := by
  rw [FreeGroup.one_eq_mk] at h
  obtain ⟨c, h1, h2⟩ := FreeGroup.Red.exact.mp h
  rw [FreeGroup.Red.nil_iff.mp h2] at h1
  exact h1

/-- A list whose `k`-th step goes from `pos k` to `pos (k+1)`: its prefixes are walks from
`pos 0` to `pos m`. -/
lemma isWalk_take_of_pos (l : List (E × Bool)) (pos : ℕ → V)
    (hpos : ∀ k (hk : k < l.length), stStart src tgt l[k] = pos k ∧
      stEnd src tgt l[k] = pos (k + 1)) :
    ∀ m, m ≤ l.length → IsWalk src tgt (pos 0) (l.take m) ∧
      walkEnd src tgt (pos 0) (l.take m) = pos m := by
  intro m
  induction m with
  | zero => intro _; exact ⟨by simp [IsWalk], by simp [walkEnd]⟩
  | succ m ih =>
    intro hm
    obtain ⟨h1, h2⟩ := ih (by omega)
    have hk : m < l.length := by omega
    rw [List.take_succ, List.getElem?_eq_getElem hk, Option.toList_some]
    refine ⟨(isWalk_append _ _ _).mpr ⟨h1, ?_⟩, ?_⟩
    · rw [h2]; exact ⟨(hpos m hk).1, trivial⟩
    · rw [walkEnd_append, h2]; exact (hpos m hk).2

/-- Suffixes of a positional walk. -/
lemma isWalk_drop_of_pos (l : List (E × Bool)) (pos : ℕ → V)
    (hpos : ∀ k (hk : k < l.length), stStart src tgt l[k] = pos k ∧
      stEnd src tgt l[k] = pos (k + 1)) :
    ∀ m, m ≤ l.length → IsWalk src tgt (pos m) (l.drop m) ∧
      walkEnd src tgt (pos m) (l.drop m) = pos l.length := by
  intro m hm
  obtain ⟨d, hd⟩ : ∃ d, l.length - m = d := ⟨_, rfl⟩
  induction d generalizing m with
  | zero =>
    have : m = l.length := by omega
    rw [this, List.drop_length]
    exact ⟨trivial, rfl⟩
  | succ d ih =>
    have hk : m < l.length := by omega
    rw [List.drop_eq_getElem_cons hk]
    obtain ⟨h1, h2⟩ := ih (m + 1) (by omega) (by omega)
    refine ⟨⟨(hpos m hk).1, ?_⟩, ?_⟩
    · rw [(hpos m hk).2]; exact h1
    · show walkEnd src tgt (stEnd src tgt l[m]) (l.drop (m + 1)) = _
      rw [(hpos m hk).2]; exact h2

/-- Positions along a walk. -/
lemma stStart_getElem : ∀ (x : V) (l : List (E × Bool)), IsWalk src tgt x l →
    ∀ k (hk : k < l.length), stStart src tgt l[k] = walkEnd src tgt x (l.take k) ∧
      stEnd src tgt l[k] = walkEnd src tgt x (l.take (k + 1))
  | _, [], _, k, hk => absurd hk (by simp)
  | x, p :: l, h, 0, _ => ⟨by simpa [walkEnd] using h.1, by simp [walkEnd]⟩
  | x, p :: l, h, k + 1, hk => by
    have := stStart_getElem _ l h.2 k (by simpa using hk)
    simpa [walkEnd] using this

/-- A concatenation of closed walks at `x` is a closed walk at `x`. -/
lemma isWalk_flatten (x : V) : ∀ ls : List (List (E × Bool)),
    (∀ l ∈ ls, IsWalk src tgt x l ∧ walkEnd src tgt x l = x) →
    IsWalk src tgt x ls.flatten ∧ walkEnd src tgt x ls.flatten = x
  | [], _ => ⟨trivial, rfl⟩
  | l :: ls, h => by
    obtain ⟨h1, h2⟩ := h l (by simp)
    obtain ⟨h3, h4⟩ := isWalk_flatten x ls (fun l' hl' => h l' (by simp [hl']))
    rw [List.flatten_cons]
    exact ⟨(isWalk_append _ _ _).mpr ⟨h1, by rw [h2]; exact h3⟩, by rw [walkEnd_append, h2, h4]⟩

end ListWalk

/-! ### The free group functor -/

section FreeGroupFunctor

variable {G : Type} [Group G] (K : CombComplex G)

/-- Edges go to inverses of generators (so that walks go to inverses of their words). -/
noncomputable def fgPre : K.V ⥤q SingleObj (FreeGroup K.E) where
  obj _ := SingleObj.star _
  map f := ((FreeGroup.of f.1)⁻¹ : FreeGroup K.E)

/-- **The free group functor.** -/
noncomputable def fgF : Quiver.FreeGroupoid K.V ⥤ SingleObj (FreeGroup K.E) :=
  Quiver.FreeGroupoid.lift (fgPre K)

variable {K}

/-- The image of a morphism under the free group functor, as an element of the free group. -/
noncomputable def fgm {a b : Quiver.FreeGroupoid K.V} (f : a ⟶ b) : FreeGroup K.E :=
  (fgF K).map f

lemma fgm_edge (e : K.E) : fgm (edgeHom K e) = (FreeGroup.of e)⁻¹ :=
  Prefunctor.congr_hom (Quiver.FreeGroupoid.lift_spec (fgPre K))
    (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)

lemma fgm_comp {a b c : Quiver.FreeGroupoid K.V} (f : a ⟶ b) (g : b ⟶ c) :
    fgm (f ≫ g) = fgm g * fgm f := by
  show (fgF K).map (f ≫ g) = _
  rw [CategoryTheory.Functor.map_comp]; rfl

lemma fgm_id (a : Quiver.FreeGroupoid K.V) : fgm (𝟙 a) = 1 := by
  show (fgF K).map (𝟙 a) = _
  rw [CategoryTheory.Functor.map_id]; rfl

lemma fgm_eqToHom {a b : Quiver.FreeGroupoid K.V} (h : a = b) : fgm (eqToHom h) = 1 := by
  subst h; rw [eqToHom_refl, fgm_id]

lemma fgm_ginv {a b : Quiver.FreeGroupoid K.V} (f : a ⟶ b) :
    fgm (Groupoid.inv f) = (fgm f)⁻¹ := by
  show (fgF K).map (Groupoid.inv f) = _
  rw [map_ginv]; rfl

lemma fgm_step (p : K.E × Bool) : fgm (stepHom K p) = (FreeGroup.mk [p])⁻¹ := by
  rcases p with ⟨e, b⟩
  cases b
  · show fgm (Groupoid.inv (edgeHom K e)) = _
    rw [fgm_ginv, fgm_edge, FreeGroup.inv_mk]
    rfl
  · exact fgm_edge e

/-- **Walks go to (inverses of) their words.** -/
lemma fgm_wh : ∀ (l : List (K.E × Bool)) (x : K.V) (h : IsWalk K.src K.tgt x l) (y : K.V)
    (hy : walkEnd K.src K.tgt x l = y), fgm (K.wh x l h y hy) = (FreeGroup.mk l)⁻¹
  | [], x, h, y, hy => by
    show fgm (𝟙 (vtx K x) ≫ eqToHom (congrArg (vtx K) hy)) = _
    rw [fgm_comp, fgm_eqToHom, fgm_id, ← FreeGroup.one_eq_mk, inv_one, mul_one]
  | p :: l, x, h, y, hy => by
    rw [wh_cons' p l x h.1 h y hy, fgm_comp, fgm_comp, fgm_eqToHom, fgm_wh l _ h.2 y hy,
      fgm_step, mul_one, ← mul_inv_rev, FreeGroup.mul_mk]
    rfl

/-- The free group functor on the vertex group. -/
noncomputable def fgHom (x₀ : K.V) : graphPi1 K x₀ →* FreeGroup K.E where
  toFun ℓ := fgm (ℓ : vtx K x₀ ⟶ vtx K x₀)
  map_one' := fgm_id _
  map_mul' a b := fgm_comp (b : vtx K x₀ ⟶ vtx K x₀) a

lemma fgHom_apply (x₀ : K.V) (ℓ : vtx K x₀ ⟶ vtx K x₀) :
    fgHom x₀ (ℓ : graphPi1 K x₀) = fgm ℓ := rfl

end FreeGroupFunctor
/-! ### Lollipops -/

section Lolli

variable {G : Type} [Group G] (K : CombComplex G)

/-- A lollipop at `x₀`: a stick `w` from `x₀` to the base of `σ`, and a sign `ε`. -/
structure Lolli (x₀ : K.V) where
  σ : K.F
  ε : Bool
  w : List (K.E × Bool)
  hw : IsWalk K.src K.tgt x₀ w
  hend : walkEnd K.src K.tgt x₀ w = K.base σ
  hne : K.walk σ ≠ []

variable {K} {x₀ : K.V}

/-- The loop of a lollipop: the attaching walk, or its reverse. -/
def Lolli.r (s : Lolli K x₀) : List (K.E × Bool) := if s.ε then K.walk s.σ else rev (K.walk s.σ)

/-- The walk of a lollipop: `w · r · w⁻¹`. -/
def Lolli.walk (s : Lolli K x₀) : List (K.E × Bool) := s.w ++ s.r ++ rev s.w

/-- The same lollipop, traversed backwards. -/
def Lolli.flip (s : Lolli K x₀) : Lolli K x₀ := { s with ε := !s.ε }

lemma Lolli.walk_flip (s : Lolli K x₀) : s.flip.walk = rev s.walk := by
  rcases s with ⟨σ, ε, w, hw, hend, hne⟩
  cases ε <;> simp [Lolli.walk, Lolli.flip, Lolli.r, rev_append, rev_rev]

lemma Lolli.isWalk_r (s : Lolli K x₀) :
    IsWalk K.src K.tgt (K.base s.σ) s.r ∧ walkEnd K.src K.tgt (K.base s.σ) s.r = K.base s.σ := by
  unfold Lolli.r
  split
  · exact ⟨K.isWalk s.σ, K.closed s.σ⟩
  · have h := isWalk_rev _ _ (K.isWalk s.σ)
    rw [K.closed] at h
    exact h

lemma Lolli.isWalk_walk (s : Lolli K x₀) :
    IsWalk K.src K.tgt x₀ s.walk ∧ walkEnd K.src K.tgt x₀ s.walk = x₀ := by
  have hr := s.isWalk_r
  have hrev := isWalk_rev _ _ s.hw
  rw [s.hend] at hrev
  unfold Lolli.walk
  refine ⟨(isWalk_append _ _ _).mpr ⟨(isWalk_append _ _ _).mpr ⟨s.hw, ?_⟩, ?_⟩, ?_⟩
  · rw [s.hend]; exact hr.1
  · rw [walkEnd_append, s.hend, hr.2]; exact hrev.1
  · rw [walkEnd_append, walkEnd_append, s.hend, hr.2]; exact hrev.2

/-- The image under `fgHom` of a tethered attaching loop. -/
lemma fgHom_relSet_mem (r : graphPi1 K x₀) (hr : r ∈ relSet K x₀) :
    fgHom x₀ r ∈ Subgroup.closure (Set.range fun s : Lolli K x₀ => FreeGroup.mk s.walk) := by
  obtain ⟨σ, p, rfl⟩ := hr
  obtain ⟨x, y, hx, hy, l, hl, hend, -, hp⟩ := walkRep_univ (K := K) p
  obtain rfl : x = x₀ := vtx_injective hx.symm
  obtain rfl : y = K.base σ := vtx_injective hy
  subst hp
  rw [fgHom_apply]
  have e1 : loop K σ = K.wh _ _ (K.isWalk σ) _ (K.closed σ) := rfl
  rw [e1]
  simp only [fgm_comp, fgm_ginv, fgm_eqToHom, fgm_wh, one_mul, mul_one]
  by_cases hne : K.walk σ = []
  · rw [hne, ← FreeGroup.one_eq_mk, inv_one, mul_one, inv_inv, mul_inv_cancel]
    exact one_mem _
  · let s : Lolli K x := ⟨σ, true, l, hl, hend, hne⟩
    have : (FreeGroup.mk s.walk) =
        FreeGroup.mk l * FreeGroup.mk (K.walk σ) * (FreeGroup.mk l)⁻¹ := by
      simp only [s, Lolli.walk, Lolli.r, ite_true, ← FreeGroup.mul_mk, mk_rev]
    have hmem : (FreeGroup.mk s.walk)⁻¹ ∈ Subgroup.closure (Set.range fun s : Lolli K x =>
        FreeGroup.mk s.walk) := inv_mem (Subgroup.subset_closure ⟨s, rfl⟩)
    rw [this] at hmem
    convert hmem using 1
    group

/-- Elements of the closure of the lollipop words are words of concatenated lollipops. -/
lemma exists_of_mem_closure (z : FreeGroup K.E)
    (hz : z ∈ Subgroup.closure (Set.range fun s : Lolli K x₀ => FreeGroup.mk s.walk)) :
    ∃ L : List (Lolli K x₀), z = FreeGroup.mk (L.map Lolli.walk).flatten := by
  induction hz using Subgroup.closure_induction with
  | mem z hz =>
    obtain ⟨s, rfl⟩ := hz
    exact ⟨[s], by simp⟩
  | one => exact ⟨[], rfl⟩
  | mul a b _ _ ha hb =>
    obtain ⟨La, rfl⟩ := ha
    obtain ⟨Lb, rfl⟩ := hb
    exact ⟨La ++ Lb, by simp [FreeGroup.mul_mk]⟩
  | inv a _ ha =>
    obtain ⟨La, rfl⟩ := ha
    refine ⟨(La.map Lolli.flip).reverse, ?_⟩
    rw [← mk_rev, rev_flatten]
    congr 1
    simp [List.map_reverse, Function.comp_def, Lolli.walk_flip]

/-- **Lollipop decomposition.** A closed walk at `x₀` whose loop lies in the relations is, up to
free reduction, a concatenation of lollipop walks. -/
theorem exists_lollis_red (γ : List (K.E × Bool)) (hγ : IsWalk K.src K.tgt x₀ γ)
    (hc : walkEnd K.src K.tgt x₀ γ = x₀)
    (hk : (K.wh x₀ γ hγ x₀ hc : graphPi1 K x₀) ∈ rels K x₀) :
    ∃ L : List (Lolli K x₀), FreeGroup.Red (γ ++ rev (L.map Lolli.walk).flatten) [] := by
  have h1 : fgHom x₀ (K.wh x₀ γ hγ x₀ hc : graphPi1 K x₀) ∈
      Subgroup.closure (Set.range fun s : Lolli K x₀ => FreeGroup.mk s.walk) := by
    have := rels_le_closure x₀ hk
    have hle : Subgroup.closure (relSet K x₀) ≤ (Subgroup.closure (Set.range fun s : Lolli K x₀ =>
        FreeGroup.mk s.walk)).comap (fgHom x₀) :=
      (Subgroup.closure_le _).mpr fun r hr => fgHom_relSet_mem r hr
    exact hle this
  rw [fgHom_apply, fgm_wh] at h1
  obtain ⟨L, hL⟩ := exists_of_mem_closure _ (inv_mem h1)
  rw [inv_inv] at hL
  refine ⟨L, red_nil_of_mk_eq_one ?_⟩
  rw [← FreeGroup.mul_mk, mk_rev, ← hL, mul_inv_cancel]

end Lolli

end CDCompact.Comb
