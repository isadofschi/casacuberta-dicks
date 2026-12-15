/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Tower.Z0.Construction
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Comp

/-!
# The complex `Z₀`, the cell map `f₀ : Z₀ → X` and the embedding `j : Y → Z₀`

`Z D` is the complex; `fMap D hiY` the equivariant cell map `f₀` to `X` (it collapses exactly the
fill cells); `jMap D` the equivariant embedding of `Y`. `IsComp iY j f₀` holds by `rfl`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Tower.Z0

open CDCompact.Comb

variable {G : Type} [Group G] {X Y : CombComplex G} {iY : CellMap Y X} (D : Data iY)

/-! ### The complex -/

lemma ZE.src_smul (h : G) (e : ZE D) : ZE.src D (h • e) = h • ZE.src D e := by
  cases e with
  | old e => simp [ZE.src, Y.smul_src]
  | new g t k =>
    simp only [ZE.smul_new, ZE.src]
    split_ifs <;> exact pos_smul D h g t _

lemma ZE.tgt_smul (h : G) (e : ZE D) : ZE.tgt D (h • e) = h • ZE.tgt D e := by
  cases e with
  | old e => simp [ZE.tgt, Y.smul_tgt]
  | new g t k =>
    simp only [ZE.smul_new, ZE.tgt]
    split_ifs <;> exact pos_smul D h g t _

lemma ZF.base_smul (h : G) (σ : ZF D) : ZF.base D (h • σ) = h • ZF.base D σ := by
  cases σ with
  | old σ => simp [ZF.base, Y.smul_base]
  | rel g t => exact pos_smul D h g t _
  | fill g i => simp [ZF.base, mul_smul]

lemma ZF.isWalk_base (σ : ZF D) :
    IsWalk (ZE.src D) (ZE.tgt D) (ZF.base D σ) (ZF.walk D σ) ∧
      walkEnd (ZE.src D) (ZE.tgt D) (ZF.base D σ) (ZF.walk D σ) = ZF.base D σ := by
  cases σ with
  | old σ =>
    refine ⟨isWalk_map_of (src := Y.src) (tgt := Y.tgt) (src' := ZE.src D) (tgt' := ZE.tgt D)
      ZV.old ZE.old (fun _ => rfl) (fun _ => rfl) _ _ (Y.isWalk σ), ?_⟩
    show walkEnd (ZE.src D) (ZE.tgt D) (ZV.old (Y.base σ)) ((Y.walk σ).map (mapStep ZE.old)) = _
    rw [walkEnd_map (src := Y.src) (tgt := Y.tgt) (src' := ZE.src D) (tgt' := ZE.tgt D)
      ZV.old ZE.old (fun _ => rfl) (fun _ => rfl), Y.closed]
    rfl
  | rel g t => exact walk_R D g t
  | fill g i => exact walk_fill D g i

/-- **The complex `Z₀`.** -/
abbrev Z : CombComplex G where
  V := ZV D
  E := ZE D
  F := ZF D
  src := ZE.src D
  tgt := ZE.tgt D
  smul_src := ZE.src_smul D
  smul_tgt := ZE.tgt_smul D
  base := ZF.base D
  walk := ZF.walk D
  isWalk σ := (ZF.isWalk_base D σ).1
  closed σ := (ZF.isWalk_base D σ).2
  smul_base := ZF.base_smul D
  smul_walk h σ := ZF.walk_smul D h σ

/-! ### Positions in `X` -/

/-- The vertex of `X` at position `m` of the gadget walk. -/
def Data.xpos (t : D.T) (m : ℕ) : X.V := walkEnd X.src X.tgt (iY.fV D.y₀) ((D.W t).take m)

lemma W_walk (t : D.T) : IsWalk X.src X.tgt (iY.fV D.y₀) (D.W t) ∧
    walkEnd X.src X.tgt (iY.fV D.y₀) (D.W t) = X.base (D.spec t).σ := by
  have h1 := (D.spec t).hw
  have h2 := (D.spec t).hend
  unfold Data.W
  exact ⟨(isWalk_append _ _ _).mpr ⟨h1, by rw [h2]; exact X.isWalk _⟩,
    by rw [walkEnd_append, h2, X.closed]⟩

lemma xpos_zero (t : D.T) : D.xpos t 0 = iY.fV D.y₀ := by simp [Data.xpos, walkEnd]

lemma xpos_a (t : D.T) : D.xpos t (D.a t) = X.base (D.spec t).σ := by
  have h2 := (D.spec t).hend
  simp only [Data.xpos, Data.W, Data.a, List.take_left']
  simpa using h2

lemma xpos_n (t : D.T) : D.xpos t (D.n t) = X.base (D.spec t).σ := by
  simp only [Data.xpos, Data.n, List.take_length]
  exact (W_walk D t).2

lemma stepX_pos (t : D.T) (k : Fin (D.n t)) :
    stStart X.src X.tgt (D.stepX t k) = D.xpos t k ∧
      stEnd X.src X.tgt (D.stepX t k) = D.xpos t (k + 1) :=
  stStart_getElem _ _ (W_walk D t).1 k.1 k.2

/-! ### The map `f : Z₀ → X` -/

/-- Vertex map. -/
def fV₀ : ZV D → X.V
  | .old v => iY.fV v
  | .new g t k => g • D.xpos t (k + 1)

/-- Edge map. -/
def fE₀ : ZE D → X.E
  | .old e => iY.fE e
  | .new g t k => g • (D.stepX t k).1

/-- 2-cell map: fill cells are collapsed. -/
def fF₀ : ZF D → Option X.F
  | .old σ => iY.fF σ
  | .rel g t => some (g • (D.spec t).σ)
  | .fill _ _ => none

variable {D}

lemma fV_pos (hiY : iY.Equivariant) (g : G) (t : D.T) (m : ℕ) (hm : m ≤ D.n t) :
    fV₀ D (pos D g t m) = g • D.xpos t m := by
  have ha := D.a_lt t
  unfold pos
  split_ifs with h
  · simp only [fV₀]
    have e : D.norm t m - 1 + 1 = D.norm t m := by omega
    rw [e]
    congr 1
    unfold Data.norm
    split_ifs with hmn
    · rw [hmn, xpos_a, xpos_n]
    · rfl
  · simp only [fV₀]
    rw [hiY.fV]
    congr 1
    unfold Data.norm at h
    split_ifs at h with hmn
    · have e : D.a t = 0 := by omega
      rw [hmn, xpos_n, ← xpos_a, e, xpos_zero]
    · have e : m = 0 := by omega
      rw [e, xpos_zero]

lemma src_fE₀ (hiY : iY.Equivariant) (e : ZE D) : X.src (fE₀ D e) = fV₀ D (ZE.src D e) := by
  cases e with
  | old e => exact iY.src_fE e
  | new g t k =>
    obtain ⟨h1, h2⟩ := stepX_pos D t k
    have hk0 := fV_pos hiY g t k (by omega)
    have hk1 := fV_pos hiY g t (k + 1) (by omega)
    simp only [fE₀, ZE.src, X.smul_src]
    rcases hp : D.stepX t k with ⟨e, s⟩
    rw [hp] at h1 h2
    cases s <;> simp_all [stStart, stEnd]

lemma tgt_fE₀ (hiY : iY.Equivariant) (e : ZE D) : X.tgt (fE₀ D e) = fV₀ D (ZE.tgt D e) := by
  cases e with
  | old e => exact iY.tgt_fE e
  | new g t k =>
    obtain ⟨h1, h2⟩ := stepX_pos D t k
    have hk0 := fV_pos hiY g t k (by omega)
    have hk1 := fV_pos hiY g t (k + 1) (by omega)
    simp only [fE₀, ZE.tgt, X.smul_tgt]
    rcases hp : D.stepX t k with ⟨e, s⟩
    rw [hp] at h1 h2
    cases s <;> simp_all [stStart, stEnd]

variable (D)

lemma C_map_f (g : G) (t : D.T) :
    (C D g t).map (mapStep (fE₀ D)) = (D.W t).map (mapStep (g • ·)) := by
  refine List.ext_getElem (by simp [C]) fun k h1 h2 => ?_
  simp [C, zstep, mapStep, fE₀, Data.stepX]

lemma S_map_f (g : G) (t : D.T) :
    (S D g t).map (mapStep (fE₀ D)) = (D.spec t).w.map (mapStep (g • ·)) := by
  rw [S, List.map_take, C_map_f, Data.W, List.map_append]
  simp

lemma R_map_f (g : G) (t : D.T) :
    (R D g t).map (mapStep (fE₀ D)) = (X.walk (D.spec t).σ).map (mapStep (g • ·)) := by
  rw [R, List.map_drop, C_map_f, Data.W, List.map_append]
  simp

lemma termZ_map_f (g : G) (t : D.T) :
    (termZ D g t).map (mapStep (fE₀ D)) = (D.spec t).walk.map (mapStep (g • ·)) := by
  unfold termZ Lolli.walk Lolli.r
  cases hε : (D.spec t).ε <;> simp [map_rev, S_map_f, R_map_f]

variable {D}

lemma fillW_map_f (hiY : iY.Equivariant) (g : G) (i : D.ι) :
    (fillW D g i).map (mapStep (fE₀ D)) =
      ((D.γ i).map (mapStep iY.fE) ++ rev ((D.L i).map Lolli.walk).flatten).map
        (mapStep (g • ·)) := by
  unfold fillW
  rw [List.map_append, List.map_append, List.map_map, List.map_map, map_rev, map_rev,
    List.map_flatten, List.map_flatten, List.map_map, List.map_map]
  congr 1
  · refine List.map_congr_left fun p _ => ?_
    simp [mapStep, fE₀, hiY.fE]
  · congr 1
    refine congrArg List.flatten (List.ext_getElem (by simp) fun k h1 h2 => ?_)
    simp [termZ_map_f, Data.spec]

lemma base_fF₀ (hiY : iY.Equivariant) (σ : ZF D) (τ : X.F) (h : fF₀ D σ = some τ) :
    X.base τ = fV₀ D (ZF.base D σ) := by
  cases σ with
  | old σ => exact iY.base_fF σ τ h
  | rel g t =>
    obtain rfl := Option.some.inj h
    rw [X.smul_base, ZF.base, fV_pos hiY g t _ (D.a_lt t).le, xpos_a]
  | fill g i => exact absurd h (by simp [fF₀])

lemma walk_fF₀ (σ : ZF D) (τ : X.F) (h : fF₀ D σ = some τ) :
    X.walk τ = (ZF.walk D σ).map (mapStep (fE₀ D)) := by
  cases σ with
  | old σ =>
    rw [iY.walk_fF σ τ h, ZF.walk, List.map_map]
    rfl
  | rel g t =>
    obtain rfl := Option.some.inj h
    rw [X.smul_walk, ZF.walk, R_map_f]
    rfl
  | fill g i => exact absurd h (by simp [fF₀])

lemma collapse_fF₀ (hiY : iY.Equivariant) (σ : ZF D) (h : fF₀ D σ = none) :
    FreeGroup.Red ((ZF.walk D σ).map (mapStep (fE₀ D))) [] := by
  cases σ with
  | old σ =>
    rw [ZF.walk, List.map_map]
    exact iY.collapse σ h
  | rel g t => exact absurd h (by simp [fF₀])
  | fill g i =>
    rw [ZF.walk, fillW_map_f hiY]
    simpa using red_map_mapStep (g • ·) (D.red i)

/-! ### The cell maps -/

variable (D)

/-- **The cell map `f : Z₀ → X`.** -/
def fMap (hiY : iY.Equivariant) : CellMap (Z D) X where
  fV := fV₀ D
  fE := fE₀ D
  fF := fF₀ D
  src_fE := src_fE₀ hiY
  tgt_fE := tgt_fE₀ hiY
  base_fF := base_fF₀ hiY
  walk_fF := walk_fF₀
  collapse := collapse_fF₀ hiY

/-- **The embedding `j : Y → Z₀`.** -/
abbrev jMap : CellMap Y (Z D) where
  fV := ZV.old
  fE := ZE.old
  fF σ := some (ZF.old σ)
  src_fE _ := rfl
  tgt_fE _ := rfl
  base_fF σ τ h := by
    obtain rfl := Option.some.inj h
    rfl
  walk_fF σ τ h := by
    obtain rfl := Option.some.inj h
    rfl
  collapse σ h := absurd h (Option.some_ne_none _)

variable {D}

lemma fMap_equivariant (hiY : iY.Equivariant) : (fMap D hiY).Equivariant where
  fV g v := by
    cases v with
    | old v => exact hiY.fV g v
    | new h t k => show (g * h) • _ = g • h • _; rw [mul_smul]
  fE g e := by
    cases e with
    | old e => exact hiY.fE g e
    | new h t k => show (g * h) • _ = g • h • _; rw [mul_smul]
  fF g σ := by
    cases σ with
    | old σ => exact hiY.fF g σ
    | rel h t => show some ((g * h) • _) = some (g • h • _); rw [mul_smul]
    | fill h i => rfl

lemma jMap_equivariant : (jMap D).Equivariant where
  fV _ _ := rfl
  fE _ _ := rfl
  fF _ _ := rfl

lemma jMap_isEmbedding : (jMap D).IsEmbedding where
  injV a b h := by injection h
  injE a b h := by injection h
  injF a b h := by
    have h' : ZF.old a = (ZF.old b : ZF D) := Option.some.inj h
    injection h'
  noCollapse _ := Option.some_ne_none _

lemma isComp (hiY : iY.Equivariant) : CellMap.IsComp iY (jMap D) (fMap D hiY) where
  fV _ := rfl
  fE _ := rfl
  fF _ := rfl

lemma Z_isFinite (hY : IsFinite Y) [Finite G] : IsFinite (Z D) := by
  haveI := D.finι
  obtain ⟨hV, hE, hF⟩ := hY
  refine ⟨?_, ?_, ?_⟩
  · let φ : ZV D → Y.V ⊕ (G × Σ t : D.T, Fin (D.n t - 1)) := fun
      | .old v => .inl v
      | .new g t k => .inr (g, ⟨t, k⟩)
    let ψ : Y.V ⊕ (G × Σ t : D.T, Fin (D.n t - 1)) → ZV D := fun
      | .inl v => .old v
      | .inr (g, ⟨t, k⟩) => .new g t k
    exact Finite.of_injective φ (Function.LeftInverse.injective (g := ψ)
      (fun x => by cases x <;> rfl))
  · let φ : ZE D → Y.E ⊕ (G × Σ t : D.T, Fin (D.n t)) := fun
      | .old e => .inl e
      | .new g t k => .inr (g, ⟨t, k⟩)
    let ψ : Y.E ⊕ (G × Σ t : D.T, Fin (D.n t)) → ZE D := fun
      | .inl e => .old e
      | .inr (g, ⟨t, k⟩) => .new g t k
    exact Finite.of_injective φ (Function.LeftInverse.injective (g := ψ)
      (fun x => by cases x <;> rfl))
  · let φ : ZF D → Y.F ⊕ (G × D.T) ⊕ (G × D.ι) := fun
      | .old σ => .inl σ
      | .rel g t => .inr (.inl (g, t))
      | .fill g i => .inr (.inr (g, i))
    let ψ : Y.F ⊕ (G × D.T) ⊕ (G × D.ι) → ZF D := fun
      | .inl σ => .old σ
      | .inr (.inl (g, t)) => .rel g t
      | .inr (.inr (g, i)) => .fill g i
    exact Finite.of_injective φ (Function.LeftInverse.injective (g := ψ)
      (fun x => by cases x <;> rfl))

end CasacubertaDicks.Tower.Z0
