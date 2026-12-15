/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.FiniteSimpleGroups.PSL2.Basic
import TauCeti.LinearAlgebra.Projectivization.PSL.Simple

/-!
# `L₂(7)` acting on the `28` unordered pairs of points of `P¹(𝔽₇)`

`SL(2, 7)` acts on `P¹(𝔽₇) = Fin 8` (`i < 7 ↦ ⟨i, 1⟩`, `7 ↦ ⟨1, 0⟩`) by Möbius maps, hence on
the `28` unordered pairs (`Pairs`). The kernel is the centre `{±1}` (via the simplicity of
`PSL(2, 7)`), so `PSL(2, 7) ≅ range rhoL ≤ Perm (Fin 28)` (`pslEquivRange`).
-/

open Matrix
open scoped MatrixGroups

namespace CDCompact.U3OddConcrete.L27

abbrev F7 := ZMod 7

instance : Fact (Nat.Prime 7) := ⟨by norm_num⟩

/-- The representatives of `P¹(𝔽₇)`. -/
def p1rep (i : Fin 8) : Fin 2 → F7 := if (i : ℕ) < 7 then ![(i : ℕ), 1] else ![1, 0]

/-- The point of a vector (garbage on `0`). -/
def p1idx (v : Fin 2 → F7) : Fin 8 :=
  if v 1 = 0 then 7 else ⟨(v 0 * (v 1)⁻¹).val,
    Nat.lt_of_lt_of_le (ZMod.val_lt _) (by norm_num)⟩

theorem p1idx_rep (i : Fin 8) : p1idx (p1rep i) = i := by revert i; decide +kernel

theorem p1idx_smul : ∀ (c : F7) (v : Fin 2 → F7), c ≠ 0 → p1idx (c • v) = p1idx v := by
  intro c v hc
  have key : ∀ c : F7, c ≠ 0 → ∀ x y : F7, p1idx (c • ![x, y]) = p1idx ![x, y] := by decide +kernel
  have hv : v = ![v 0, v 1] := by ext i; fin_cases i <;> rfl
  rw [hv]; exact key c hc _ _

theorem rep_idx : ∀ v : Fin 2 → F7, v ≠ 0 → ∃ c : F7, c ≠ 0 ∧ p1rep (p1idx v) = c • v := by
  intro v hv
  have key : ∀ x y : F7, ![x, y] ≠ 0 → ∃ c : F7, c ≠ 0 ∧ p1rep (p1idx ![x, y]) = c • ![x, y] := by
    decide +kernel
  have h : v = ![v 0, v 1] := by ext i; fin_cases i <;> rfl
  rw [h] at hv ⊢; exact key _ _ hv

theorem p1rep_ne_zero (i : Fin 8) : p1rep i ≠ 0 := by revert i; decide +kernel

/-- The Möbius action on indices. -/
def act (A : SL(2, F7)) (i : Fin 8) : Fin 8 := p1idx ((A : Matrix (Fin 2) (Fin 2) F7) *ᵥ p1rep i)

theorem mulVec_ne_zero (A : SL(2, F7)) {v : Fin 2 → F7} (hv : v ≠ 0) :
    (A : Matrix (Fin 2) (Fin 2) F7) *ᵥ v ≠ 0 := fun h =>
  hv (Matrix.eq_zero_of_mulVec_eq_zero (by rw [A.2]; exact one_ne_zero) h)

theorem act_one (i : Fin 8) : act 1 i = i := by
  show p1idx ((1 : Matrix (Fin 2) (Fin 2) F7) *ᵥ p1rep i) = i
  rw [one_mulVec]; exact p1idx_rep i

theorem act_mul (A B : SL(2, F7)) (i : Fin 8) : act (A * B) i = act A (act B i) := by
  obtain ⟨c, hc, h⟩ := rep_idx _ (mulVec_ne_zero B (p1rep_ne_zero i))
  rw [act, act, act, h, mulVec_smul, p1idx_smul c _ hc, mulVec_mulVec]
  rfl

theorem act_injective (A : SL(2, F7)) : Function.Injective (act A) := by
  intro i j h
  have := congrArg (act A⁻¹) h
  rwa [← act_mul, ← act_mul, inv_mul_cancel, act_one, act_one] at this

/-- The `28` unordered pairs `{i < j}`. -/
def pairList : Fin 28 → Fin 8 × Fin 8 :=
  ![(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(2,3),(2,4),
    (2,5),(2,6),(2,7),(3,4),(3,5),(3,6),(3,7),(4,5),(4,6),(4,7),(5,6),(5,7),(6,7)]

/-- The index of an unordered pair (garbage on the diagonal). -/
def pidx (i j : Fin 8) : Fin 28 :=
  let a := min (i : ℕ) j
  let b := max (i : ℕ) j
  ⟨(a * (15 - a) / 2 + (b - a - 1)) % 28, Nat.mod_lt _ (by norm_num)⟩

theorem pidx_comm : ∀ i j : Fin 8, pidx i j = pidx j i := by decide +kernel

theorem pairList_pidx : ∀ i j : Fin 8, i ≠ j →
    pairList (pidx i j) = (i, j) ∨ pairList (pidx i j) = (j, i) := by decide +kernel

theorem pidx_pairList : ∀ k : Fin 28, pidx (pairList k).1 (pairList k).2 = k := by decide +kernel

theorem pairList_ne : ∀ k : Fin 28, (pairList k).1 ≠ (pairList k).2 := by decide +kernel

/-- Unordered pairs as a type synonym carrying the induced action. -/
def Pairs := Fin 28

theorem pidx_map (f : Fin 8 → Fin 8) (i j : Fin 8) (hij : i ≠ j) :
    pidx (f (pairList (pidx i j)).1) (f (pairList (pidx i j)).2) = pidx (f i) (f j) := by
  rcases pairList_pidx i j hij with h | h <;> rw [h]
  exact pidx_comm _ _

/-- The action on pairs. -/
def actPair (A : SL(2, F7)) (k : Fin 28) : Fin 28 :=
  pidx (act A (pairList k).1) (act A (pairList k).2)

instance : MulAction SL(2, F7) Pairs where
  smul := actPair
  one_smul k := by
    change pidx (act 1 (pairList k).1) (act 1 (pairList k).2) = k
    rw [act_one, act_one]; exact pidx_pairList k
  mul_smul A B k := by
    change pidx (act (A * B) (pairList k).1) (act (A * B) (pairList k).2) =
      pidx (act A (pairList (actPair B k)).1) (act A (pairList (actPair B k)).2)
    rw [show actPair B k = pidx (act B (pairList k).1) (act B (pairList k).2) from rfl,
      pidx_map (act A) _ _ ((act_injective B).ne (pairList_ne k)), act_mul, act_mul]

/-- The permutation representation on pairs. -/
noncomputable def rhoL : SL(2, F7) →* Equiv.Perm (Fin 28) := MulAction.toPermHom SL(2, F7) Pairs

theorem rhoL_apply (A : SL(2, F7)) (k : Fin 28) : rhoL A k = actPair A k := rfl

/-- Scalars act trivially. -/
theorem center_le_ker : Subgroup.center SL(2, F7) ≤ rhoL.ker := by
  intro A hA
  rw [Matrix.SpecialLinearGroup.mem_center_iff] at hA
  obtain ⟨r, hr2, hr⟩ := hA
  rw [MonoidHom.mem_ker]
  ext k
  have hr0 : r ≠ 0 := by
    rintro rfl
    simp at hr2
  have hact : ∀ i, act A i = i := by
    intro i
    have hm : (A : Matrix (Fin 2) (Fin 2) F7) *ᵥ p1rep i = r • p1rep i := by
      rw [← hr]; ext j; simp [Matrix.scalar_apply, Matrix.mulVec_diagonal]
    rw [act, hm, p1idx_smul r _ hr0, p1idx_rep]
  simp [rhoL_apply, actPair, hact, pidx_pairList]

/-! ### `PSL(2, 7) ≅ range rhoL` -/

/-- The induced representation of `PSL(2, 7)`. -/
noncomputable def rhoPSL : PSL(2, F7) →* Equiv.Perm (Fin 28) :=
  QuotientGroup.lift _ rhoL center_le_ker

/-- `z ↦ z + 1`. -/
def tMat : SL(2, F7) := ⟨!![1, 1; 0, 1], by decide⟩

theorem rhoL_tMat : rhoL tMat 0 ≠ 0 := by
  rw [rhoL_apply]; decide +kernel

theorem rhoPSL_injective : Function.Injective rhoPSL := by
  have : IsSimpleGroup PSL(2, F7) :=
    Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard
      (by rw [Nat.card_zmod]; norm_num)
  rw [← MonoidHom.ker_eq_bot_iff]
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal rhoPSL.ker with h | h
  · exact h
  · exfalso
    have hm : (QuotientGroup.mk tMat : PSL(2, F7)) ∈ rhoPSL.ker := h ▸ Subgroup.mem_top _
    rw [MonoidHom.mem_ker, rhoPSL, QuotientGroup.lift_mk] at hm
    exact rhoL_tMat (by rw [hm]; rfl)

theorem range_rhoPSL : rhoPSL.range = rhoL.range := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    obtain ⟨z, rfl⟩ := QuotientGroup.mk_surjective y
    exact ⟨z, rfl⟩
  · rintro ⟨z, rfl⟩
    exact ⟨QuotientGroup.mk z, rfl⟩

/-- `PSL(2, 7) ≅ range rhoL`. -/
noncomputable def pslEquivRange : PSL(2, F7) ≃* rhoL.range :=
  (MonoidHom.ofInjective rhoPSL_injective).trans (MulEquiv.subgroupCongr range_rhoPSL)

theorem card_range_rhoL : Nat.card rhoL.range = 168 := by
  rw [← Nat.card_congr pslEquivRange.toEquiv]
  have h := PSL2.card_PSL (F := F7)
  rw [ZMod.card] at h
  have e1 : Nat.gcd 2 (7 - 1) = 2 := by norm_num
  have e2 : 7 * (7 ^ 2 - 1) = 336 := by norm_num
  rw [e1, e2] at h
  omega

/-! ### `PSL(2, 7)` over `GaloisField 7 1` -/

theorem map_center_eq {G H : Type*} [Group G] [Group H] (e : G ≃* H) :
    (Subgroup.center G).map e.toMonoidHom = Subgroup.center H := by
  ext x
  rw [Subgroup.mem_map_equiv, Subgroup.mem_center_iff, Subgroup.mem_center_iff]
  constructor
  · intro h g
    apply e.symm.injective
    rw [map_mul, map_mul, h (e.symm g)]
  · intro h g
    apply e.injective
    rw [map_mul, map_mul, MulEquiv.apply_symm_apply, h (e g)]

/-- `𝔽₇ ≅ GaloisField 7 1`. -/
noncomputable def ringE : F7 ≃+* GaloisField 7 1 := (GaloisField.equivZmodP 7).toRingEquiv.symm

/-- `SL(2, 𝔽₇) ≅ SL(2, GaloisField 7 1)`. -/
noncomputable def slE : SL(2, F7) ≃* SL(2, GaloisField 7 1) where
  toFun := SpecialLinearGroup.map ringE.toRingHom
  invFun := SpecialLinearGroup.map ringE.symm.toRingHom
  left_inv A := by ext i j; simp [SpecialLinearGroup.map]
  right_inv A := by ext i j; simp [SpecialLinearGroup.map]
  map_mul' := map_mul _

/-- `PSL(2, 𝔽₇) ≅ PSL(2, GaloisField 7 1)`. -/
noncomputable def pslE : PSL(2, F7) ≃* PSL(2, GaloisField 7 1) :=
  QuotientGroup.congr _ _ slE (map_center_eq slE)

end CDCompact.U3OddConcrete.L27
