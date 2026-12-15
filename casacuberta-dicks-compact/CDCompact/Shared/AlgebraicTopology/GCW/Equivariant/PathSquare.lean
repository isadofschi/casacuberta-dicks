/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# Filling squares in a topological space

Pure homotopy theory used to build `G`-homotopies cell by cell on free `1`-cells.
A *square* in `Y` is a map `F : C(I × I, Y)` together with its four sides; the first coordinate
`s` runs along the edge, the second `u` is the homotopy time:
`F (s, 0) = b s`, `F (s, 1) = t s`, `F (0, u) = l u`, `F (1, u) = r u` (`IsSquare F b t l r`).

* `isSquare_of_homotopy`, `exists_isSquare_of_homotopic`, `exists_isSquare_of_homotopic'`:
  a square with prescribed sides exists as soon as the boundary loop is null-homotopic
  (`l·t ≃ b·r`, equivalently `b ≃ (l·t)·r⁻¹`). The filler is obtained by descending a path
  homotopy along the quotient map `I × I → I × I` which collapses the two ends to the corners
  `(0,0)` and `(1,1)` (`squareMap`).
* `homotopic_of_isSquare`: the converse.
* `homotopic_map_trans_evalAt`: naturality square of a homotopy along a path (Mathlib's
  `Path.Homotopic.map_trans_evalAt`), and `isSquare_homotopyPathSquare`: the square
  `(s, u) ↦ H (u, p s)` itself.
* `homotopic_of_range_subset`: two paths with the same endpoints whose ranges lie in a simply
  connected subspace are homotopic.
-/

noncomputable section

open unitInterval Topology

namespace CDCompact.Equivariant

variable {Y : Type*} [TopologicalSpace Y]

/-- `F` is a square with bottom `b`, top `t`, left side `l` and right side `r`. -/
def IsSquare {x₀ x₁ y₀ y₁ : Y} (F : C(I × I, Y)) (b : Path x₀ x₁) (t : Path y₀ y₁)
    (l : Path x₀ y₀) (r : Path x₁ y₁) : Prop :=
  (∀ s, F (s, 0) = b s) ∧ (∀ s, F (s, 1) = t s) ∧ (∀ u, F (0, u) = l u) ∧ (∀ u, F (1, u) = r u)

/-! ### The collapsing map of the square -/

/-- First coordinate of `squareMap`, as a real number. -/
def squareAux (p : I × I) : ℝ :=
  max 0 (2 * (p.2 : ℝ) - 1) + (p.1 : ℝ) * min (2 * (p.2 : ℝ)) (2 - 2 * (p.2 : ℝ))

theorem continuous_squareAux : Continuous squareAux := by
  unfold squareAux; fun_prop

theorem squareAux_mem (p : I × I) :
    0 ≤ squareAux p ∧ squareAux p ≤ 1 ∧ 0 ≤ 2 * (p.2 : ℝ) - squareAux p ∧
      2 * (p.2 : ℝ) - squareAux p ≤ 1 := by
  obtain ⟨⟨c, hc0, hc1⟩, ⟨a, ha0, ha1⟩⟩ := p
  simp only [squareAux]
  rcases le_total a (1 / 2) with h | h
  · rw [max_eq_left (by linarith), min_eq_left (by linarith)]
    refine ⟨by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩
  · rw [max_eq_right (by linarith), min_eq_right (by linarith)]
    refine ⟨by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩

/-- The map `I × I → I × I`, `(τ, σ) ↦ (s, u)` with `s + u = 2σ`, sending the segment `τ = 0`
to the left-then-top path, `τ = 1` to the bottom-then-right path, and collapsing `σ = 0`
(resp. `σ = 1`) to the corner `(0, 0)` (resp. `(1, 1)`). -/
def squareMap : C(I × I, I × I) where
  toFun p := (⟨squareAux p, (squareAux_mem p).1, (squareAux_mem p).2.1⟩,
    ⟨2 * (p.2 : ℝ) - squareAux p, (squareAux_mem p).2.2.1, (squareAux_mem p).2.2.2⟩)
  continuous_toFun := by
    refine Continuous.prodMk ?_ ?_
    · exact continuous_squareAux.subtype_mk _
    · exact ((continuous_const.mul (continuous_subtype_val.comp continuous_snd)).sub
        continuous_squareAux).subtype_mk _

theorem squareMap_fst (p : I × I) : ((squareMap p).1 : ℝ) = squareAux p := rfl

theorem squareMap_snd (p : I × I) :
    ((squareMap p).2 : ℝ) = 2 * (p.2 : ℝ) - squareAux p := rfl

theorem squareMap_surjective : Function.Surjective squareMap := by
  rintro ⟨⟨s, hs0, hs1⟩, ⟨u, hu0, hu1⟩⟩
  have hσ : (s + u) / 2 ∈ I := ⟨by linarith, by linarith⟩
  -- find `τ` with `max 0 (s + u - 1) + τ * min (s + u) (2 - (s + u)) = s`
  obtain ⟨c, hc, hceq⟩ : ∃ c : ℝ, c ∈ I ∧
      max 0 (2 * ((s + u) / 2) - 1) + c * min (2 * ((s + u) / 2)) (2 - 2 * ((s + u) / 2)) = s := by
    have e : 2 * ((s + u) / 2) = s + u := by ring
    rw [e]
    rcases le_total (s + u) 1 with h | h
    · rw [max_eq_left (by linarith), min_eq_left (by linarith)]
      rcases eq_or_lt_of_le (add_nonneg hs0 hu0) with h0 | h0
      · exact ⟨0, ⟨le_rfl, zero_le_one⟩, by rw [← h0]; linarith⟩
      · refine ⟨s / (s + u), ⟨div_nonneg hs0 h0.le, (div_le_one h0).2 (by linarith)⟩, ?_⟩
        field_simp; ring
    · rw [max_eq_right (by linarith), min_eq_right (by linarith)]
      rcases eq_or_lt_of_le (show 0 ≤ 2 - (s + u) by linarith) with h0 | h0
      · exact ⟨0, ⟨le_rfl, zero_le_one⟩, by linarith⟩
      · refine ⟨(1 - u) / (2 - (s + u)),
          ⟨div_nonneg (by linarith) h0.le, (div_le_one h0).2 (by linarith)⟩, ?_⟩
        field_simp; ring
  refine ⟨(⟨c, hc⟩, ⟨(s + u) / 2, hσ⟩), ?_⟩
  refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
  · exact hceq
  · simp only [squareMap_snd, squareAux]
    rw [hceq]; ring

theorem squareMap_eq {p q : I × I} (h : squareMap p = squareMap q) :
    p.2 = q.2 ∧ (p.1 = q.1 ∨ (p.2 : ℝ) = 0 ∨ (p.2 : ℝ) = 1) := by
  have h1 := congrArg (fun z => ((z.1 : I) : ℝ)) h
  have h2 := congrArg (fun z => ((z.2 : I) : ℝ)) h
  simp only [squareMap_fst, squareMap_snd] at h1 h2
  have hσ : (p.2 : ℝ) = q.2 := by linarith
  refine ⟨Subtype.ext hσ, ?_⟩
  simp only [squareAux, hσ] at h1
  have hm : ((p.1 : ℝ) - q.1) * min (2 * (q.2 : ℝ)) (2 - 2 * (q.2 : ℝ)) = 0 := by linarith
  rcases mul_eq_zero.1 hm with h0 | h0
  · exact Or.inl (Subtype.ext (by linarith))
  · right
    rw [hσ]
    rcases min_choice (2 * (q.2 : ℝ)) (2 - 2 * (q.2 : ℝ)) with h3 | h3 <;> rw [h3] at h0
    · left; linarith
    · right; linarith

theorem isQuotientMap_squareMap : IsQuotientMap squareMap :=
  IsQuotientMap.of_surjective_continuous squareMap_surjective squareMap.continuous

/-! ### Squares from null-homotopic boundaries -/

/-- A homotopy rel endpoints `l·t ≃ b·r` yields a square with sides `b, t, l, r`. -/
theorem isSquare_of_homotopy {x₀ x₁ y₀ y₁ : Y} {b : Path x₀ x₁} {t : Path y₀ y₁}
    {l : Path x₀ y₀} {r : Path x₁ y₁} (H : (l.trans t).Homotopy (b.trans r)) :
    ∃ F : C(I × I, Y), IsSquare F b t l r := by
  let K : C(I × I, Y) := ⟨fun p => H p, map_continuous H⟩
  have hfib : Function.FactorsThrough K squareMap := by
    intro p q hpq
    obtain ⟨h2, h | h | h⟩ := squareMap_eq hpq
    · exact congrArg K (Prod.ext h h2)
    · have e : p.2 = 0 := Subtype.ext h
      have e' : q.2 = 0 := h2 ▸ e
      change H (p.1, p.2) = H (q.1, q.2)
      rw [e, e', H.source, H.source]
    · have e : p.2 = 1 := Subtype.ext h
      have e' : q.2 = 1 := h2 ▸ e
      change H (p.1, p.2) = H (q.1, q.2)
      rw [e, e', H.target, H.target]
  let F := isQuotientMap_squareMap.lift K hfib
  have key : ∀ p, F (squareMap p) = H p := fun p =>
    DFunLike.congr_fun (isQuotientMap_squareMap.lift_comp K hfib) p
  have hpt : ∀ (τ v : I) (z : I × I), squareAux (τ, v) = z.1 →
      2 * (v : ℝ) - squareAux (τ, v) = z.2 → F z = H (τ, v) := by
    intro τ v z h1 h2
    rw [← key]
    congr 1
    exact Prod.ext (Subtype.ext h1.symm) (Subtype.ext h2.symm)
  have z0 : ((0 : I) : ℝ) = 0 := rfl
  have z1 : ((1 : I) : ℝ) = 1 := rfl
  refine ⟨F, ?_, ?_, ?_, ?_⟩
  · intro s
    have hm : (s : ℝ) / 2 ∈ I := ⟨by linarith [s.2.1], by linarith [s.2.2]⟩
    have h1 : squareAux (1, ⟨_, hm⟩) = s := by
      simp only [squareAux, z1, one_mul]
      rw [max_eq_left (by linarith [s.2.2]), min_eq_left (by linarith [s.2.2])]; ring
    rw [hpt 1 ⟨_, hm⟩ (s, 0) h1 (by rw [h1, z0]; ring), H.apply_one]
    change (b.trans r) ⟨_, hm⟩ = b s
    have hle : ((⟨_, hm⟩ : I) : ℝ) ≤ 1 / 2 := by change (s : ℝ) / 2 ≤ 1 / 2; linarith [s.2.2]
    rw [Path.trans_apply, dite_eq_left_of_eq_true (eq_true hle)]
    congr 1; ext; simp only; ring
  · intro s
    have hm : (1 + (s : ℝ)) / 2 ∈ I := ⟨by linarith [s.2.1], by linarith [s.2.2]⟩
    have h1 : squareAux (0, ⟨_, hm⟩) = s := by
      simp only [squareAux, z0, zero_mul, add_zero]
      rw [max_eq_right (by linarith [s.2.1])]; ring
    rw [hpt 0 ⟨_, hm⟩ (s, 1) h1 (by rw [h1, z1]; ring), H.apply_zero]
    change (l.trans t) ⟨_, hm⟩ = t s
    rw [Path.trans_apply]
    split_ifs with h
    · have hs : (s : ℝ) = 0 := by
        have : (1 + (s : ℝ)) / 2 ≤ 1 / 2 := h
        linarith [s.2.1]
      have : s = 0 := Subtype.ext hs
      subst this
      simp only [t.source]
      convert l.target using 2
      ext; simp
    · congr 1; ext; simp only; ring
  · intro u
    have hm : (u : ℝ) / 2 ∈ I := ⟨by linarith [u.2.1], by linarith [u.2.2]⟩
    have h1 : squareAux (0, ⟨_, hm⟩) = (0 : I) := by
      simp only [squareAux, z0, zero_mul, add_zero]
      rw [max_eq_left (by linarith [u.2.2])]
    rw [hpt 0 ⟨_, hm⟩ (0, u) h1 (by rw [h1, z0]; ring), H.apply_zero]
    change (l.trans t) ⟨_, hm⟩ = l u
    have hle : ((⟨_, hm⟩ : I) : ℝ) ≤ 1 / 2 := by change (u : ℝ) / 2 ≤ 1 / 2; linarith [u.2.2]
    rw [Path.trans_apply, dite_eq_left_of_eq_true (eq_true hle)]
    congr 1; ext; simp only; ring
  · intro u
    have hm : (1 + (u : ℝ)) / 2 ∈ I := ⟨by linarith [u.2.1], by linarith [u.2.2]⟩
    have h1 : squareAux (1, ⟨_, hm⟩) = (1 : I) := by
      simp only [squareAux, z1, one_mul]
      rw [max_eq_right (by linarith [u.2.1]), min_eq_right (by linarith [u.2.1])]; ring
    rw [hpt 1 ⟨_, hm⟩ (1, u) h1 (by rw [h1, z1]; ring), H.apply_one]
    change (b.trans r) ⟨_, hm⟩ = r u
    rw [Path.trans_apply]
    split_ifs with h
    · have hs : (u : ℝ) = 0 := by
        have : (1 + (u : ℝ)) / 2 ≤ 1 / 2 := h
        linarith [u.2.1]
      have : u = 0 := Subtype.ext hs
      subst this
      simp only [r.source]
      convert b.target using 2
      ext; simp
    · congr 1; ext; simp only; ring

/-- **Square lemma**, `l·t ≃ b·r` form. -/
theorem exists_isSquare_of_homotopic' {x₀ x₁ y₀ y₁ : Y} {b : Path x₀ x₁} {t : Path y₀ y₁}
    {l : Path x₀ y₀} {r : Path x₁ y₁} (h : (l.trans t).Homotopic (b.trans r)) :
    ∃ F : C(I × I, Y), IsSquare F b t l r :=
  let ⟨H⟩ := h
  isSquare_of_homotopy H

/-- **Square lemma**: if the bottom `b` is homotopic rel endpoints to `l·t·r⁻¹`, there is a
square with bottom `b`, top `t`, left side `l` and right side `r`. -/
theorem exists_isSquare_of_homotopic {x₀ x₁ y₀ y₁ : Y} {b : Path x₀ x₁} {t : Path y₀ y₁}
    {l : Path x₀ y₀} {r : Path x₁ y₁} (h : b.Homotopic ((l.trans t).trans r.symm)) :
    ∃ F : C(I × I, Y), IsSquare F b t l r := by
  refine exists_isSquare_of_homotopic' ?_
  have h1 : (b.trans r).Homotopic ((((l.trans t).trans r.symm)).trans r) :=
    h.hcomp (Path.Homotopic.refl r)
  have h2 : ((((l.trans t).trans r.symm)).trans r).Homotopic (l.trans t) :=
    ((Path.Homotopic.trans_assoc _ _ _).trans
      ((Path.Homotopic.refl _).hcomp (Path.Homotopic.symm_trans r))).trans
      (Path.Homotopic.trans_refl _)
  exact (h1.trans h2).symm

/-! ### Homotopies along paths -/

/-- **Naturality square** of a homotopy along a path:
`f₀ ∘ p · H(-, b) ≃ H(-, a) · f₁ ∘ p`. -/
theorem homotopic_map_trans_evalAt {X : Type*} [TopologicalSpace X] {f₀ f₁ : C(X, Y)}
    (H : ContinuousMap.Homotopy f₀ f₁) {a b : X} (p : Path a b) :
    ((p.map f₀.continuous).trans (H.evalAt b)).Homotopic
      ((H.evalAt a).trans (p.map f₁.continuous)) :=
  Path.Homotopic.map_trans_evalAt H p

/-- The square `(s, u) ↦ H (u, p s)` traced by a homotopy along a path. -/
def homotopyPathSquare {X : Type*} [TopologicalSpace X] {f₀ f₁ : C(X, Y)}
    (H : ContinuousMap.Homotopy f₀ f₁) {a b : X} (p : Path a b) : C(I × I, Y) :=
  H.toContinuousMap.comp (ContinuousMap.snd.prodMk (p.toContinuousMap.comp ContinuousMap.fst))

@[simp]
theorem homotopyPathSquare_apply {X : Type*} [TopologicalSpace X] {f₀ f₁ : C(X, Y)}
    (H : ContinuousMap.Homotopy f₀ f₁) {a b : X} (p : Path a b) (z : I × I) :
    homotopyPathSquare H p z = H (z.2, p z.1) := rfl

theorem isSquare_homotopyPathSquare {X : Type*} [TopologicalSpace X] {f₀ f₁ : C(X, Y)}
    (H : ContinuousMap.Homotopy f₀ f₁) {a b : X} (p : Path a b) :
    IsSquare (homotopyPathSquare H p) (p.map f₀.continuous) (p.map f₁.continuous)
      (H.evalAt a) (H.evalAt b) := by
  refine ⟨fun s => ?_, fun s => ?_, fun u => ?_, fun u => ?_⟩ <;>
    simp [homotopyPathSquare_apply]

/-! ### The converse of the square lemma -/

/-- A square yields the homotopy `l·t ≃ b·r` of its boundary (precompose with `squareMap`). -/
theorem homotopic_of_isSquare {x₀ x₁ y₀ y₁ : Y} {F : C(I × I, Y)} {b : Path x₀ x₁}
    {t : Path y₀ y₁} {l : Path x₀ y₀} {r : Path x₁ y₁} (hF : IsSquare F b t l r) :
    (l.trans t).Homotopic (b.trans r) := by
  obtain ⟨hb, ht, hl, hr⟩ := hF
  have e0 : ∀ v : I, F (squareMap (0, v)) = (l.trans t) v := by
    intro v
    rw [Path.trans_apply]
    split_ifs with h
    · rw [← hl]; congr 1
      refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_) <;>
        simp only [squareMap_fst, squareMap_snd, squareAux, Set.Icc.coe_zero, zero_mul,
          add_zero] <;> rw [max_eq_left (by linarith)]; ring
    · rw [← ht]; congr 1
      refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_) <;>
        simp only [squareMap_fst, squareMap_snd, squareAux, Set.Icc.coe_zero, zero_mul,
          add_zero, Set.Icc.coe_one] <;> rw [max_eq_right (by push Not at h; linarith)]; ring
  have e1 : ∀ v : I, F (squareMap (1, v)) = (b.trans r) v := by
    intro v
    rw [Path.trans_apply]
    split_ifs with h
    · rw [← hb]; congr 1
      refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_) <;>
        simp only [squareMap_fst, squareMap_snd, squareAux, Set.Icc.coe_one, one_mul,
          Set.Icc.coe_zero] <;>
        rw [max_eq_left (by linarith), min_eq_left (by linarith)] <;> ring
    · rw [← hr]; congr 1
      push Not at h
      refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_) <;>
        simp only [squareMap_fst, squareMap_snd, squareAux, Set.Icc.coe_one, one_mul] <;>
        rw [max_eq_right (by linarith), min_eq_right (by linarith)] <;> ring
  have c0 : ∀ τ : I, squareMap (τ, 0) = (0, 0) := fun τ =>
    Prod.ext (Subtype.ext (by simp [squareMap_fst, squareAux]))
      (Subtype.ext (by simp [squareMap_snd, squareAux]))
  have c1 : ∀ τ : I, squareMap (τ, 1) = (1, 1) := fun τ =>
    Prod.ext (Subtype.ext (by norm_num [squareMap_fst, squareAux]))
      (Subtype.ext (by norm_num [squareMap_snd, squareAux]))
  refine ⟨{ toContinuousMap := F.comp squareMap
            map_zero_left := e0
            map_one_left := e1
            prop' := ?_ }⟩
  intro τ v hv
  rcases hv with hv | hv
  · subst hv
    change F (squareMap (τ, 0)) = (l.trans t) 0
    rw [c0, hl]; simp
  · rw [Set.mem_singleton_iff] at hv; subst hv
    change F (squareMap (τ, 1)) = (l.trans t) 1
    rw [c1, ht]; simp

/-! ### Simply connected subspaces -/

/-- Two paths with the same endpoints whose ranges lie in a simply connected subspace `Y'` are
homotopic (in `Y`). -/
theorem homotopic_of_range_subset {Y' : Set Y} [SimplyConnectedSpace Y'] {x y : Y}
    (p q : Path x y) (hp : ∀ s, p s ∈ Y') (hq : ∀ s, q s ∈ Y') : p.Homotopic q := by
  let p' : Path (⟨x, by simpa using hp 0⟩ : Y') ⟨y, by simpa using hp 1⟩ :=
    { toFun := fun s => ⟨p s, hp s⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  let q' : Path (⟨x, by simpa using hp 0⟩ : Y') ⟨y, by simpa using hp 1⟩ :=
    { toFun := fun s => ⟨q s, hq s⟩
      continuous_toFun := q.continuous.subtype_mk _
      source' := Subtype.ext q.source
      target' := Subtype.ext q.target }
  have h := (SimplyConnectedSpace.paths_homotopic p' q').map
    (⟨Subtype.val, continuous_subtype_val⟩ : C(Y', Y))
  have ep : p'.map continuous_subtype_val = p := by ext; rfl
  have eq : q'.map continuous_subtype_val = q := by ext; rfl
  rw [← ep, ← eq]
  exact h

end CDCompact.Equivariant
