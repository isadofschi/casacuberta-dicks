/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.Walks
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.GMap

/-!
# The complex `Z₀`: construction

The proof in [SC26] attaches to `Y`, for each `g ∈ G` and each generator `γᵢ` of `π₁(Y)`, a copy
`{g} × Dᵢ` of a disc diagram `Dᵢ → X` bounded by `γᵢ`. The Lean construction replaces disc
diagrams by lollipops: in the simply connected `X`, the image of `γᵢ` freely reduces to a product
of lollipops `w · ∂σ^{±1} · w⁻¹` (`CDCompact.Comb.exists_lollis_red`). Each lollipop becomes a
gadget (a stick and a circle bounding a 2-cell mapped to `σ`), and one more 2-cell, the fill cell,
is attached along `γᵢ` times the inverse of the product of the lollipop loops. The fill cell is
collapsed by the map to `X`, since its boundary freely reduces to the empty word there.

Data (`Z0.Data iY`): a base vertex `y₀` of `Y`, finitely many closed walks `γ i` at `y₀`, and for
each `i` a list of lollipops `L i` of `X` at `x₀ = iY y₀` such that `iY(γ i) · (∏ lollipops)⁻¹`
freely reduces to the empty word.

`Z₀ = Y ⊔ ⋃_{g, t} (lollipop gadget) ⊔ fill cells`:
* for each `g : G` and each lollipop `t = (i, k)` (walk `W t = w ++ ∂σ` of length `n`, stick
  length `a < n`), new vertices at positions `1, …, n-1` (`ZV.new g t`), new edges at positions
  `0, …, n-1` (`ZE.new g t`); position `0` is `g • y₀` in `Y`, position `n` is position `a`;
* a 2-cell `ZF.rel g t` along the circle (positions `a … n`), mapped to `g • σ`;
* a 2-cell `ZF.fill g i` along `g γ_i · (∏ₖ lollipop_{g,(i,k)})⁻¹`, **collapsed** by `f`.

`G` acts on the index `g` by left multiplication.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Tower.Z0

open CDCompact.Comb

variable {G : Type} [Group G] {X Y : CombComplex G}

/-- The data of the construction. -/
structure Data (iY : CellMap Y X) where
  y₀ : Y.V
  ι : Type
  [finι : Finite ι]
  γ : ι → List (Y.E × Bool)
  hγ : ∀ i, IsWalk Y.src Y.tgt y₀ (γ i)
  hγc : ∀ i, walkEnd Y.src Y.tgt y₀ (γ i) = y₀
  L : ι → List (Lolli X (iY.fV y₀))
  red : ∀ i, FreeGroup.Red ((γ i).map (mapStep iY.fE) ++ rev ((L i).map Lolli.walk).flatten) []

variable {iY : CellMap Y X} (D : Data iY)

namespace Data

/-- Index of the gadgets (for each `g`). -/
abbrev T := Σ i : D.ι, Fin (D.L i).length

/-- The lollipop of a gadget. -/
def spec (t : D.T) : Lolli X (iY.fV D.y₀) := (D.L t.1)[t.2]

/-- The walk `stick ++ circle` of a gadget, in `X`. -/
def W (t : D.T) : List (X.E × Bool) := (D.spec t).w ++ X.walk (D.spec t).σ

/-- Its length. -/
abbrev n (t : D.T) : ℕ := (D.W t).length

/-- The stick length. -/
abbrev a (t : D.T) : ℕ := (D.spec t).w.length

lemma n_eq (t : D.T) : D.n t = D.a t + (X.walk (D.spec t).σ).length := by
  show (D.W t).length = _
  rw [W, List.length_append]

lemma a_lt (t : D.T) : D.a t < D.n t := by
  have := (D.spec t).hne
  have h : 0 < (X.walk (D.spec t).σ).length := List.length_pos_iff.mpr this
  rw [n_eq]; omega

/-- Position normalization: position `n` is position `a`. -/
def norm (t : D.T) (k : ℕ) : ℕ := if k = D.n t then D.a t else k

/-- The `k`-th step of the gadget walk, in `X`. -/
def stepX (t : D.T) (k : Fin (D.n t)) : X.E × Bool := (D.W t)[k.1]

end Data

/-- Vertices of `Z₀`. -/
inductive ZV
  | old (v : Y.V)
  | new (g : G) (t : D.T) (k : Fin (D.n t - 1))

/-- Edges of `Z₀`. -/
inductive ZE
  | old (e : Y.E)
  | new (g : G) (t : D.T) (k : Fin (D.n t))

/-- 2-cells of `Z₀`. -/
inductive ZF
  | old (σ : Y.F)
  | rel (g : G) (t : D.T)
  | fill (g : G) (i : D.ι)

namespace ZV

/-- The action. -/
def smul (h : G) : ZV D → ZV D
  | .old v => .old (h • v)
  | .new g t k => .new (h * g) t k

instance : MulAction G (ZV D) where
  smul := smul D
  one_smul x := by cases x <;> (change smul D _ _ = _; simp [smul])
  mul_smul a b x := by cases x <;> (change smul D _ _ = smul D _ (smul D _ _); simp [smul, mul_smul, mul_assoc])

@[simp] lemma smul_old (h : G) (v : Y.V) : h • (ZV.old v : ZV D) = .old (h • v) := rfl
@[simp] lemma smul_new (h g : G) (t : D.T) (k) : h • (ZV.new g t k : ZV D) = .new (h * g) t k := rfl

end ZV

namespace ZE

/-- The action. -/
def smul (h : G) : ZE D → ZE D
  | .old e => .old (h • e)
  | .new g t k => .new (h * g) t k

instance : MulAction G (ZE D) where
  smul := smul D
  one_smul x := by cases x <;> (change smul D _ _ = _; simp [smul])
  mul_smul a b x := by cases x <;> (change smul D _ _ = smul D _ (smul D _ _); simp [smul, mul_smul, mul_assoc])

@[simp] lemma smul_old (h : G) (e : Y.E) : h • (ZE.old e : ZE D) = .old (h • e) := rfl
@[simp] lemma smul_new (h g : G) (t : D.T) (k) : h • (ZE.new g t k : ZE D) = .new (h * g) t k := rfl

end ZE

namespace ZF

/-- The action. -/
def smul (h : G) : ZF D → ZF D
  | .old σ => .old (h • σ)
  | .rel g t => .rel (h * g) t
  | .fill g i => .fill (h * g) i

instance : MulAction G (ZF D) where
  smul := smul D
  one_smul x := by cases x <;> (change smul D _ _ = _; simp [smul])
  mul_smul a b x := by cases x <;> (change smul D _ _ = smul D _ (smul D _ _); simp [smul, mul_smul, mul_assoc])

@[simp] lemma smul_old (h : G) (σ : Y.F) : h • (ZF.old σ : ZF D) = .old (h • σ) := rfl
@[simp] lemma smul_rel (h g : G) (t : D.T) : h • (ZF.rel g t : ZF D) = .rel (h * g) t := rfl
@[simp] lemma smul_fill (h g : G) (i : D.ι) : h • (ZF.fill g i : ZF D) = .fill (h * g) i := rfl

end ZF

/-! ### Positions and edges -/

/-- The vertex at position `k` of gadget `(g, t)`. -/
def pos (g : G) (t : D.T) (k : ℕ) : ZV D :=
  if h : D.norm t k ≠ 0 ∧ D.norm t k - 1 < D.n t - 1 then .new g t ⟨D.norm t k - 1, h.2⟩
  else .old (g • D.y₀)

lemma pos_smul (h g : G) (t : D.T) (k : ℕ) : pos D (h * g) t k = h • pos D g t k := by
  unfold pos
  split_ifs <;> simp [mul_smul]

lemma pos_zero (g : G) (t : D.T) : pos D g t 0 = .old (g • D.y₀) := by
  have := D.a_lt t
  unfold pos Data.norm
  rw [dif_neg]
  rw [if_neg (by omega)]
  omega

lemma pos_n (g : G) (t : D.T) : pos D g t (D.n t) = pos D g t (D.a t) := by
  unfold pos Data.norm
  simp only [if_true, ite_self]

/-- Source of an edge. -/
def ZE.src : ZE D → ZV D
  | .old e => .old (Y.src e)
  | .new g t k => if (D.stepX t k).2 then pos D g t k else pos D g t (k + 1)

/-- Target of an edge. -/
def ZE.tgt : ZE D → ZV D
  | .old e => .old (Y.tgt e)
  | .new g t k => if (D.stepX t k).2 then pos D g t (k + 1) else pos D g t k

/-- The `k`-th step of the copy of the gadget walk. -/
def zstep (g : G) (t : D.T) (k : Fin (D.n t)) : ZE D × Bool := (.new g t k, (D.stepX t k).2)

/-- The copy of the gadget walk. -/
def C (g : G) (t : D.T) : List (ZE D × Bool) := (List.finRange (D.n t)).map (zstep D g t)

/-- The stick. -/
def S (g : G) (t : D.T) : List (ZE D × Bool) := (C D g t).take (D.a t)

/-- The circle. -/
def R (g : G) (t : D.T) : List (ZE D × Bool) := (C D g t).drop (D.a t)

/-- The lollipop loop of a gadget (circle traversed according to the sign). -/
def termZ (g : G) (t : D.T) : List (ZE D × Bool) :=
  S D g t ++ (if (D.spec t).ε then R D g t else rev (R D g t)) ++ rev (S D g t)

/-- The walk of a fill cell. -/
def fillW (g : G) (i : D.ι) : List (ZE D × Bool) :=
  (D.γ i).map (mapStep fun e => ZE.old (g • e)) ++
    rev ((List.finRange (D.L i).length).map fun k => termZ D g ⟨i, k⟩).flatten

/-- Base of a 2-cell. -/
def ZF.base : ZF D → ZV D
  | .old σ => .old (Y.base σ)
  | .rel g t => pos D g t (D.a t)
  | .fill g _ => .old (g • D.y₀)

/-- Attaching walk of a 2-cell. -/
def ZF.walk : ZF D → List (ZE D × Bool)
  | .old σ => (Y.walk σ).map (mapStep ZE.old)
  | .rel g t => R D g t
  | .fill g i => fillW D g i

/-! ### Walk lemmas -/

lemma length_C (g : G) (t : D.T) : (C D g t).length = D.n t := by simp [C]

lemma getElem_C (g : G) (t : D.T) (k : ℕ) (hk : k < (C D g t).length) :
    (C D g t)[k] = zstep D g t ⟨k, by simpa [length_C] using hk⟩ := by
  simp [C]

lemma hpos (g : G) (t : D.T) : ∀ k (hk : k < (C D g t).length),
    stStart (ZE.src D) (ZE.tgt D) (C D g t)[k] = pos D g t k ∧
      stEnd (ZE.src D) (ZE.tgt D) (C D g t)[k] = pos D g t (k + 1) := by
  intro k hk
  rw [getElem_C]
  unfold zstep
  cases hs : (D.stepX t ⟨k, by simpa [length_C] using hk⟩).2 <;>
    simp [stStart, stEnd, ZE.src, ZE.tgt, hs]

lemma walk_S (g : G) (t : D.T) :
    IsWalk (ZE.src D) (ZE.tgt D) (pos D g t 0) (S D g t) ∧
      walkEnd (ZE.src D) (ZE.tgt D) (pos D g t 0) (S D g t) = pos D g t (D.a t) :=
  isWalk_take_of_pos _ _ (hpos D g t) _ (by rw [length_C]; exact (D.a_lt t).le)

lemma walk_R (g : G) (t : D.T) :
    IsWalk (ZE.src D) (ZE.tgt D) (pos D g t (D.a t)) (R D g t) ∧
      walkEnd (ZE.src D) (ZE.tgt D) (pos D g t (D.a t)) (R D g t) = pos D g t (D.a t) := by
  have := isWalk_drop_of_pos _ _ (hpos D g t) (D.a t) (by rw [length_C]; exact (D.a_lt t).le)
  rw [length_C, pos_n] at this
  exact this

lemma walk_termZ (g : G) (t : D.T) :
    IsWalk (ZE.src D) (ZE.tgt D) (.old (g • D.y₀)) (termZ D g t) ∧
      walkEnd (ZE.src D) (ZE.tgt D) (.old (g • D.y₀)) (termZ D g t) = .old (g • D.y₀) := by
  rw [← pos_zero D g t]
  obtain ⟨hSw, hSe⟩ := walk_S D g t
  obtain ⟨hRw, hRe⟩ := walk_R D g t
  have hM : IsWalk (ZE.src D) (ZE.tgt D) (pos D g t (D.a t))
      (if (D.spec t).ε then R D g t else rev (R D g t)) ∧
      walkEnd (ZE.src D) (ZE.tgt D) (pos D g t (D.a t))
        (if (D.spec t).ε then R D g t else rev (R D g t)) = pos D g t (D.a t) := by
    split
    · exact ⟨hRw, hRe⟩
    · have := isWalk_rev _ _ hRw
      rw [hRe] at this
      exact this
  have hrev := isWalk_rev _ _ hSw
  rw [hSe] at hrev
  unfold termZ
  refine ⟨(isWalk_append _ _ _).mpr ⟨(isWalk_append _ _ _).mpr ⟨hSw, ?_⟩, ?_⟩, ?_⟩
  · rw [hSe]; exact hM.1
  · rw [walkEnd_append, hSe, hM.2]; exact hrev.1
  · rw [walkEnd_append, walkEnd_append, hSe, hM.2]; exact hrev.2

lemma walk_γ (g : G) (i : D.ι) :
    IsWalk (ZE.src D) (ZE.tgt D) (.old (g • D.y₀)) ((D.γ i).map (mapStep fun e => ZE.old (g • e))) ∧
      walkEnd (ZE.src D) (ZE.tgt D) (.old (g • D.y₀))
        ((D.γ i).map (mapStep fun e => ZE.old (g • e))) = .old (g • D.y₀) := by
  have hs : ∀ e, ZE.src D (ZE.old (g • e)) = ZV.old (g • Y.src e) := fun e => by
    simp [ZE.src, Y.smul_src]
  have ht : ∀ e, ZE.tgt D (ZE.old (g • e)) = ZV.old (g • Y.tgt e) := fun e => by
    simp [ZE.tgt, Y.smul_tgt]
  refine ⟨isWalk_map_of (fun v => ZV.old (g • v)) (fun e => ZE.old (g • e)) hs ht _ _ (D.hγ i), ?_⟩
  rw [walkEnd_map (fun v => (ZV.old (g • v) : ZV D)) (fun e => ZE.old (g • e)) hs ht, D.hγc i]

lemma walk_fill (g : G) (i : D.ι) :
    IsWalk (ZE.src D) (ZE.tgt D) (.old (g • D.y₀)) (fillW D g i) ∧
      walkEnd (ZE.src D) (ZE.tgt D) (.old (g • D.y₀)) (fillW D g i) = .old (g • D.y₀) := by
  obtain ⟨h1, h2⟩ := walk_γ D g i
  obtain ⟨h3, h4⟩ := isWalk_flatten (src := ZE.src D) (tgt := ZE.tgt D) (ZV.old (g • D.y₀))
    ((List.finRange (D.L i).length).map fun k => termZ D g ⟨i, k⟩) (by
      intro l hl
      obtain ⟨k, -, rfl⟩ := List.mem_map.mp hl
      exact walk_termZ D g ⟨i, k⟩)
  have hrev := isWalk_rev _ _ h3
  rw [h4] at hrev
  unfold fillW
  refine ⟨(isWalk_append _ _ _).mpr ⟨h1, ?_⟩, ?_⟩
  · rw [h2]; exact hrev.1
  · rw [walkEnd_append, h2]; exact hrev.2

/-! ### Equivariance of the cells -/

lemma map_C (h g : G) (t : D.T) : (C D g t).map (mapStep (h • ·)) = C D (h * g) t := by
  simp [C, zstep, mapStep, Function.comp_def]

lemma map_S (h g : G) (t : D.T) : (S D g t).map (mapStep (h • ·)) = S D (h * g) t := by
  rw [S, List.map_take, map_C]; rfl

lemma map_R (h g : G) (t : D.T) : (R D g t).map (mapStep (h • ·)) = R D (h * g) t := by
  rw [R, List.map_drop, map_C]; rfl

lemma map_termZ (h g : G) (t : D.T) : (termZ D g t).map (mapStep (h • ·)) = termZ D (h * g) t := by
  unfold termZ
  split <;> simp [map_S, map_R, map_rev]

lemma map_fillW (h g : G) (i : D.ι) :
    (fillW D g i).map (mapStep (h • ·)) = fillW D (h * g) i := by
  unfold fillW
  rw [List.map_append, map_rev, List.map_map, List.map_flatten, List.map_map]
  congr 2
  · congr 1
    funext p
    simp [mapStep, mul_smul]
  · refine congrArg List.flatten (List.map_congr_left fun k _ => ?_)
    simp [map_termZ]

lemma ZF.walk_smul (h : G) (σ : ZF D) :
    ZF.walk D (h • σ) = (ZF.walk D σ).map (mapStep (h • ·)) := by
  cases σ with
  | old σ =>
    simp only [ZF.smul_old, ZF.walk, Y.smul_walk, List.map_map]
    congr 1
  | rel g t => exact (map_R D h g t).symm
  | fill g i => exact (map_fillW D h g i).symm

end CasacubertaDicks.Tower.Z0
