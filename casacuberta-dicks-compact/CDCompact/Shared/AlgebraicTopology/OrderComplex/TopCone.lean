/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Cones

/-!
# Cones with a top vertex

`exactAt_cone_top`: if `t ∈ P` is greatest in `P`, then `Δ(P)` is acyclic. The contraction is
`A_k = (-1)^(k+1) · (append t)` in shifted degree `k`, with `∂A + A∂ = id`
(`coneTop_identity`).
-/

open Finsupp CDCompact.Smith

namespace CDCompact.Nerve

variable {α : Type} [PartialOrder α] {t : α} {P : Set α}

variable (t) in
/-- Appending `t`, in shifted degrees. -/
noncomputable def appT : ∀ m, (oS α m →₀ ℤ) →ₗ[ℤ] (oS α (m + 1) →₀ ℤ)
  | 0 => 0
  | 1 => linearCombination ℤ (fun _ => single (vtx t) 1)
  | n + 2 => app t n

lemma app_single_neg {n : ℕ} (σ : Chain α n) (h : ¬ σ.1 (Fin.last n) < t) :
    app t n (single σ 1) = 0 := by
  classical
  simp only [app, linearCombination_single, one_smul, h, ↓reduceDIte]

lemma appT_mem (ht : t ∈ P) (m : ℕ) {x : oS α m →₀ ℤ} (hx : x ∈ supported ℤ ℤ (inP P m)) :
    appT t m x ∈ supported ℤ ℤ (inP P (m + 1)) := by
  classical
  match m with
  | 0 => rw [show appT t 0 x = 0 from rfl]; exact zero_mem _
  | 1 =>
    refine map_mem_of_supported _ _ (fun _ _ => ?_) x hx
    change linearCombination ℤ _ (single _ 1) ∈ _
    rw [linearCombination_single, one_smul]
    exact single_mem_supported ℤ (1 : ℤ) fun _ => ht
  | n + 2 =>
    refine map_mem_of_supported _ _ (fun σ hσ => ?_) x hx
    change app t n (single σ 1) ∈ _
    by_cases h : σ.1 (Fin.last n) < t
    · rw [app_single σ h]
      refine single_mem_supported ℤ 1 fun i => ?_
      refine Fin.lastCases ?_ (fun j => ?_) i
      · simpa [Chain.snoc] using ht
      · simpa [Chain.snoc] using hσ j
    · rw [app_single_neg σ h]; exact zero_mem _

lemma app_bdChain_of_last {n : ℕ} (σ : Chain α (n + 1)) (h : σ.1 (Fin.last (n + 1)) = t) :
    app t n (bdChain σ) = (-1 : ℤ) ^ (n + 1) • single σ 1 := by
  rw [bdChain, map_sum, Fin.sum_univ_castSucc]
  have hlast : (σ.face (Fin.last (n + 1))).1 (Fin.last n) < t := by
    rw [← h]
    exact σ.2 (show (Fin.last (n + 1)).succAbove (Fin.last n) < Fin.last (n + 1) by
      rw [Fin.succAbove_last]; exact Fin.castSucc_lt_last _)
  rw [map_zsmul, app_single _ hlast, snoc_face_last_eq σ h hlast, Fin.val_last]
  have : ∀ j : Fin (n + 1), app t n ((-1 : ℤ) ^ (j.castSucc : ℕ) •
      single (σ.face j.castSucc) 1) = 0 := by
    intro j
    rw [map_zsmul, app_single_neg, smul_zero]
    have : (σ.face j.castSucc).1 (Fin.last n) = σ.1 (Fin.last (n + 1)) := by
      change σ.1 (j.castSucc.succAbove (Fin.last n)) = _
      rw [Fin.succAbove_of_le_castSucc _ _ (Fin.castSucc_le_castSucc_iff.mpr (Fin.le_last j))]
      rfl
    rw [this, h]; exact lt_irrefl t
  rw [Finset.sum_eq_zero fun j _ => this j, zero_add]

/-- **The top-cone identity** `∂A + A∂ = id` on `Δ(P)`, `t` greatest in `P`,
`A_k = (-1)^(k+1) · appT_k`. -/
theorem coneTop_identity (hgreat : ∀ x ∈ P, x ≤ t) (m : ℕ)
    {x : oS α (m + 1) →₀ ℤ} (hx : x ∈ supported ℤ ℤ (inP P (m + 1))) :
    od α (m + 1) ((-1 : ℤ) ^ (m + 2) • appT t (m + 1) x) +
      (-1 : ℤ) ^ (m + 1) • appT t m (od α m x) = x := by
  classical
  let L : (oS α (m + 1) →₀ ℤ) →ₗ[ℤ] (oS α (m + 1) →₀ ℤ) :=
    (-1 : ℤ) ^ (m + 2) • (od α (m + 1) ∘ₗ appT t (m + 1)) +
      (-1 : ℤ) ^ (m + 1) • (appT t m ∘ₗ od α m) - LinearMap.id
  suffices hL : L x ∈ (⊥ : Submodule ℤ _) by
    have := (Submodule.mem_bot ℤ).mp hL
    simp only [L, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply,
      LinearMap.comp_apply, LinearMap.id_apply, sub_eq_zero] at this
    rw [map_zsmul]; exact this
  refine map_mem_of_supported L ⊥ (fun σ hσ => ?_) x hx
  rw [Submodule.mem_bot]
  simp only [L, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply,
    LinearMap.comp_apply, LinearMap.id_apply, sub_eq_zero]
  match m with
  | 0 =>
    change (-1 : ℤ) ^ 2 • od α 1 (linearCombination ℤ _ (single σ 1)) +
      (-1 : ℤ) ^ 1 • (0 : (oS α 0 →₀ ℤ) →ₗ[ℤ] _) (od α 0 (single σ 1)) = _
    rw [linearCombination_single, one_smul, od_one_single, LinearMap.zero_apply, smul_zero,
      add_zero]
    simp
  | 1 =>
    have hσP : σ.1 0 ∈ P := hσ 0
    change (-1 : ℤ) ^ 3 • od α 2 (app t 0 (single (σ : Chain α 0) 1)) +
      (-1 : ℤ) ^ 2 • linearCombination ℤ _ (od α 1 (single σ 1)) = _
    rw [od_one_single, linearCombination_single, one_smul]
    by_cases h : σ.1 (Fin.last 0) < t
    · rw [app_single σ h, od_two_single, one_smul, bdChain, Fin.sum_univ_two]
      have h0 : (Chain.snoc σ t h).face 0 = vtx t := by
        apply Subtype.ext; funext k
        have hk : k = 0 := Subsingleton.elim (α := Fin 1) k 0
        subst hk
        simp only [Chain.face, Chain.snoc, vtx, Function.comp_apply]
        exact Fin.snoc_last (α := fun _ => α) t σ.1
      have h1 : (Chain.snoc σ t h).face 1 = σ := by
        have := snoc_face_last σ t h
        exact this
      rw [h0, h1]
      simp
    · have heq : σ.1 0 = t := (hgreat _ hσP).eq_of_not_lt h
      rw [app_single_neg σ h, map_zero, smul_zero, zero_add]
      have : vtx t = σ := by
        apply Subtype.ext; funext k
        have hk : k = 0 := Subsingleton.elim (α := Fin 1) k 0
        subst hk
        exact heq.symm
      rw [this]; simp
  | n + 2 =>
    have hσP : σ.1 (Fin.last (n + 1)) ∈ P := hσ _
    change (-1 : ℤ) ^ (n + 4) • od α (n + 3) (app t (n + 1) (single (σ : Chain α (n + 1)) 1)) +
      (-1 : ℤ) ^ (n + 3) • app t n (od α (n + 2) (single σ 1)) = _
    rw [od_two_single, one_smul]
    by_cases h : σ.1 (Fin.last (n + 1)) < t
    · rw [app_single σ h, od_two_single, one_smul, bdChain_snoc σ h, smul_add, smul_smul,
        ← pow_add]
      have : (-1 : ℤ) ^ (n + 4 + (n + 2)) = 1 := by
        rw [show n + 4 + (n + 2) = 2 * (n + 3) by ring, pow_mul]; simp
      rw [this, one_smul]
      have : (-1 : ℤ) ^ (n + 4) = -(-1) ^ (n + 3) := by rw [pow_succ]; ring
      rw [this, neg_smul]; abel
    · have heq : σ.1 (Fin.last (n + 1)) = t := (hgreat _ hσP).eq_of_not_lt h
      rw [app_single_neg σ h, map_zero, smul_zero, zero_add, app_bdChain_of_last σ heq,
        smul_smul, ← pow_add]
      have : (-1 : ℤ) ^ (n + 3 + (n + 1)) = 1 := by
        rw [show n + 3 + (n + 1) = 2 * (n + 2) by ring, pow_mul]; simp
      rw [this, one_smul]

/-- **Cones with a top are acyclic.** -/
theorem exactAt_cone_top (ht : t ∈ P) (hgreat : ∀ x ∈ P, x ≤ t) (m : ℕ) :
    ExactAt (od α) (fun n => supported ℤ ℤ (inP P n)) m := by
  intro z hz hdz
  refine ⟨(-1 : ℤ) ^ (m + 2) • appT t (m + 1) z,
    Submodule.smul_mem _ _ (appT_mem ht (m + 1) hz), ?_⟩
  have := coneTop_identity hgreat m hz
  rwa [hdz, map_zero, smul_zero, add_zero] at this

end CDCompact.Nerve
