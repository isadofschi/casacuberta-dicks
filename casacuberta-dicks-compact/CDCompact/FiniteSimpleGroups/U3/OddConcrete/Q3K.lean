/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q3Main
import CDCompact.FiniteSimpleGroups.Data.RankOneData

/-!
# `U₃(3)`: the data `U3Case3` on `SU₃(3)`

`KK = ⟨g 4, g 5⟩ ≅ S₄` and `KK' = ⟨g 6, g 7⟩ = ghat KK ghat⁻¹`, both of order `24` (counted on
the `28` points, `card_KK`), not conjugate in `X` (`not_conj`: a conjugating element of `X` acts
on the `28` points as some `y ∈ SL(2, 7)`; `decide` over `SL(2, 7)`).
-/

open Subgroup (conjugateBy)
open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix CFSG.Open
open scoped MatrixGroups

namespace CDCompact.U3OddConcrete.Q3

open CDCompact.RankOne

/-- Codes of elements: the permutation of the `28` points as a list. -/
noncomputable def code (x : SUid σ9 3) : List (Fin 28) := List.ofFn (rhoM x)

theorem code_injective : Function.Injective code := fun x y h =>
  rhoM_injective (Equiv.ext fun i => congrFun (List.ofFn_injective h) i)

theorem code_one : code 1 = List.ofFn id := by
  rw [code, map_one]; rfl

theorem code_mul (x y : SUid σ9 3) : code (x * y) = (code y).map (rhoM x) := by
  rw [code, code, List.map_ofFn, map_mul]; rfl

theorem getD_code (x : SUid σ9 3) (j : Fin 28) : (code x).getD j 0 = rhoM x j := by
  rw [code, List.getD_eq_getElem _ _ (by simp), List.getElem_ofFn]

/-- The two `S₄`. -/
noncomputable def gK : Fin 2 → SUid σ9 3 := ![g 4, g 5]
noncomputable def gK' : Fin 2 → SUid σ9 3 := ![g 6, g 7]
def pK : Fin 2 → Fin 28 → Fin 28 := ![perm 4, perm 5]
def pK' : Fin 2 → Fin 28 → Fin 28 := ![perm 6, perm 7]

noncomputable def KK : Subgroup (SUid σ9 3) := Subgroup.closure (Set.range gK)
noncomputable def KK' : Subgroup (SUid σ9 3) := Subgroup.closure (Set.range gK')

theorem rhoM_gK (k : Fin 2) : ⇑(rhoM (gK k)) = pK k := by
  funext i; fin_cases k <;> exact rhoM_g _ i

theorem rhoM_gK' (k : Fin 2) : ⇑(rhoM (gK' k)) = pK' k := by
  funext i; fin_cases k <;> exact rhoM_g _ i

/- The enumerations (notations, not definitions: the equation lemmas of a definition with this
body run into the recursion limit). -/
local notation "RK" => reach (fun (k : Fin 2) (L : List (Fin 28)) => List.map (pK k) L)
  ({List.ofFn id} : Finset (List (Fin 28))) 8
local notation "RK'" => reach (fun (k : Fin 2) (L : List (Fin 28)) => List.map (pK' k) L)
  ({List.ofFn id} : Finset (List (Fin 28))) 8

set_option maxRecDepth 100000 in
theorem RK_ok : (∀ k, ∀ b ∈ RK, b.map (pK k) ∈ RK) ∧ (RK).card = 24 := by decide +kernel
set_option maxRecDepth 100000 in
theorem RK'_ok : (∀ k, ∀ b ∈ RK', b.map (pK' k) ∈ RK') ∧ (RK').card = 24 := by decide +kernel

set_option maxRecDepth 100000 in
theorem KK_enum : Nat.card KK = 24 ∧ ∀ x ∈ KK, code x ∈ RK := by
  have := card_closure_eq' code code_injective gK (fun k (L : List (Fin 28)) => L.map (pK k))
    (fun k x => by rw [code_mul, rhoM_gK]) (List.ofFn id) code_one 8 RK_ok.1
  exact ⟨this.1.trans RK_ok.2, this.2⟩

set_option maxRecDepth 100000 in
theorem KK'_enum : Nat.card KK' = 24 ∧ ∀ x ∈ KK', code x ∈ RK' := by
  have := card_closure_eq' code code_injective gK' (fun k (L : List (Fin 28)) => L.map (pK' k))
    (fun k x => by rw [code_mul, rhoM_gK']) (List.ofFn id) code_one 8 RK'_ok.1
  exact ⟨this.1.trans RK'_ok.2, this.2⟩

theorem KK_le : KK ≤ X := by
  rw [KK, Subgroup.closure_le]
  rintro _ ⟨k, rfl⟩
  fin_cases k
  · exact g_mem 4
  · exact g_mem 5

theorem KK'_le : KK' ≤ X := by
  rw [KK', Subgroup.closure_le]
  rintro _ ⟨k, rfl⟩
  fin_cases k
  · exact g_mem 6
  · exact g_mem 7

/-! ### Conjugacy in `SU₃(3)` -/

theorem ghat_det : ghat.det = 1 := by rw [Matrix.det_fin_three]; decide +kernel
theorem ghat_unit : (ghat.map cj9)ᵀ * ghat = 1 := by decide +kernel

noncomputable def gh : SUid σ9 3 := toSU ghat ghat_det ghat_unit

theorem ghat_conj : ghat * gens 4 = gens 6 * ghat ∧ ghat * gens 5 = gens 7 * ghat := by
  decide +kernel

theorem gh_conj (k : Fin 2) : MulAut.conj gh (gK k) = gK' k := by
  have h : gh * gK k = gK' k * gh := by
    apply val_injective
    simp only [val_mul]
    fin_cases k
    · exact ghat_conj.1
    · exact ghat_conj.2
  show gh * gK k * gh⁻¹ = gK' k
  rw [h, mul_inv_cancel_right]

theorem conj_KK : conjugateBy gh KK = KK' := by
  rw [conjugateBy, KK, MonoidHom.map_closure, KK']
  congr 1
  ext x
  constructor
  · rintro ⟨_, ⟨k, rfl⟩, rfl⟩
    exact ⟨k, (gh_conj k).symm⟩
  · rintro ⟨k, rfl⟩
    exact ⟨gK k, ⟨k, rfl⟩, gh_conj k⟩

/-! ### Non-conjugacy in `X` -/

/-- The Möbius action on raw matrices. -/
def actM (A : Matrix (Fin 2) (Fin 2) (ZMod 7)) (i : Fin 8) : Fin 8 :=
  L27.p1idx (A *ᵥ L27.p1rep i)

def actPairM (A : Matrix (Fin 2) (Fin 2) (ZMod 7)) (k : Fin 28) : Fin 28 :=
  L27.pidx (actM A (L27.pairList k).1) (actM A (L27.pairList k).2)

set_option maxRecDepth 100000 in
theorem noconj : ∀ a b c d : ZMod 7, a * d - b * c = 1 →
    ¬ ((∃ L ∈ RK', ∀ i, L.getD (actPairM !![a, b; c, d] i) 0 = actPairM !![a, b; c, d] (perm 4 i)) ∧
      (∃ L ∈ RK', ∀ i, L.getD (actPairM !![a, b; c, d] i) 0 =
        actPairM !![a, b; c, d] (perm 5 i))) := by
  decide +kernel

set_option maxRecDepth 100000 in
theorem not_conj : ¬ ∃ m ∈ X, conjugateBy m KK = KK' := by
  rintro ⟨m, hm, h⟩
  have hr : rhoM m ∈ L27.rhoL.range := map_X_eq ▸ ⟨m, hm, rfl⟩
  obtain ⟨y, hy⟩ := hr
  set A : Matrix (Fin 2) (Fin 2) (ZMod 7) := y.1
  have hyA : ∀ i, rhoM m i = actPairM A i := fun i => by rw [← hy]; rfl
  have key : ∀ k : Fin 2, ∃ L ∈ RK', ∀ i, L.getD (actPairM A i) 0 = actPairM A (pK k i) := by
    intro k
    have hmem : m * gK k * m⁻¹ ∈ KK' := by
      rw [← h]
      exact ⟨gK k, Subgroup.subset_closure ⟨k, rfl⟩, rfl⟩
    refine ⟨code (m * gK k * m⁻¹), KK'_enum.2 _ hmem, fun i => ?_⟩
    rw [← hyA, ← hyA, getD_code]
    show rhoM (m * gK k * m⁻¹) (rhoM m i) = rhoM m (pK k i)
    rw [map_mul, map_mul, map_inv, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply,
      Equiv.Perm.inv_def, Equiv.symm_apply_apply, rhoM_gK]
  have hdet : A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1 := by
    have := y.2; rwa [Matrix.det_fin_two] at this
  have hA : A = !![A 0 0, A 0 1; A 1 0, A 1 1] := Matrix.eta_fin_two A
  apply noconj (A 0 0) (A 0 1) (A 1 0) (A 1 1) hdet
  rw [← hA]
  exact ⟨key 0, key 1⟩

/-! ### The data -/

theorem max_of_card {G : Type*} [Group G] [Finite G] {K M : Subgroup G} (_hKM : K ≤ M)
    (h : Nat.card M = 7 * Nat.card K) : ∀ H : Subgroup G, K < H → H ≤ M → H = M := by
  intro H hKH hHM
  obtain ⟨a, ha⟩ := Subgroup.card_dvd_of_le hKH.le
  obtain ⟨b, hb⟩ := Subgroup.card_dvd_of_le hHM
  have hK0 : 0 < Nat.card K := Nat.card_pos
  have hab : a * b = 7 := by
    have : Nat.card K * (a * b) = Nat.card K * 7 := by rw [← mul_assoc, ← ha, ← hb, h, mul_comm]
    exact Nat.eq_of_mul_eq_mul_left hK0 this
  have ha7 : a = 1 ∨ a = 7 := by
    have : a ∣ 7 := ⟨b, hab.symm⟩
    exact (Nat.dvd_prime (by norm_num)).mp this
  rcases ha7 with rfl | rfl
  · exact absurd (Subgroup.eq_of_le_of_card_ge hKH.le (by rw [ha, mul_one])).symm
      (ne_of_gt hKH)
  · exact Subgroup.eq_of_le_of_card_ge hHM (by rw [h, ha, mul_comm])

/-- **`U3Case3` on `SU₃(3)`.** -/
noncomputable def u3Case3SU : U3Case3 (SUid σ9 3) where
  M := X
  K := KK
  K' := KK'
  M_coatom := isCoatom_X
  M_iso := ⟨X_equiv⟩
  K_lt := lt_of_le_of_ne KK_le fun h => by
    have := KK_enum.1; rw [h, card_X] at this; omega
  K'_lt := lt_of_le_of_ne KK'_le fun h => by
    have := KK'_enum.1; rw [h, card_X] at this; omega
  K_max := max_of_card KK_le (by rw [card_X, KK_enum.1])
  K'_max := max_of_card KK'_le (by rw [card_X, KK'_enum.1])
  conj_G := ⟨gh, conj_KK⟩
  not_conj_M := not_conj

end CDCompact.U3OddConcrete.Q3
