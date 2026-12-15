/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Abstract

/-!
# Euler characteristic of an exact complex of finite free `ℤ`-modules

`euler_eq_zero`: an exact bounded complex of finite free `ℤ`-modules with nothing in degree `0` has
alternating rank sum `0` (rank–nullity, telescoping). Used for the orbit Euler characteristic in
`CD/Reduction/CombRefinement.lean` (and for Lefschetz numbers in
`Shared/AlgebraicTopology/Smith/Lefschetz.lean`).
-/

open Finsupp Set

namespace CDCompact.Smith

/-- **Euler characteristic of an exact bounded complex of finite free `ℤ`-modules.** -/
theorem euler_eq_zero {A : ℕ → Type} [∀ n, Finite (A n)]
    (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)) (hdd : ∀ n x, d n (d (n + 1) x) = 0)
    (hex : ∀ m, ExactAt (C := fun n => A n →₀ ℤ) d (fun _ => ⊤) m) (h0 : IsEmpty (A 0)) {N : ℕ}
    (hN : IsEmpty (A N)) :
    ∑ k ∈ Finset.range (N + 1), (-1 : ℤ) ^ k * (Nat.card (A k) : ℤ) = 0 := by
  classical
  have : ∀ n, Fintype (A n) := fun n => Fintype.ofFinite _
  -- cycles
  let z : ℕ → ℤ := fun k => match k with
    | 0 => 0
    | k + 1 => (Module.finrank ℤ (LinearMap.ker (d k)) : ℤ)
  have hcard : ∀ k, (Nat.card (A (k + 1)) : ℤ) = z (k + 1) + z k := by
    intro k
    have h := LinearMap.finrank_range_add_finrank_ker (d k)
    rw [Module.finrank_finsupp_self, ← Nat.card_eq_fintype_card] at h
    have hr : (Module.finrank ℤ (LinearMap.range (d k)) : ℤ) = z k := by
      match k with
      | 0 =>
        have : LinearMap.range (d 0) = ⊥ := by
          rw [eq_bot_iff]; intro x _; rw [Submodule.mem_bot]; ext a; exact h0.elim a
        rw [this, finrank_bot]; rfl
      | j + 1 =>
        have : LinearMap.range (d (j + 1)) = LinearMap.ker (d j) := by
          ext x
          constructor
          · rintro ⟨w, rfl⟩; exact hdd j w
          · intro hx
            obtain ⟨w, -, hw⟩ := hex j x Submodule.mem_top hx
            exact ⟨w, hw⟩
        rw [this]
    have hz : (Module.finrank ℤ (LinearMap.ker (d k)) : ℤ) = z (k + 1) := rfl
    rw [← h, Nat.cast_add, hr, hz]; ring
  -- telescoping
  have htel : ∀ M, ∑ k ∈ Finset.range (M + 1), (-1 : ℤ) ^ k * (Nat.card (A k) : ℤ) =
      (-1 : ℤ) ^ M * z M := by
    intro M
    induction M with
    | zero => simp [z, Nat.card_of_isEmpty]
    | succ M ih =>
      rw [Finset.sum_range_succ, ih, hcard, pow_succ]; ring
  rw [htel]
  match N, hN with
  | 0, _ => simp [z]
  | N + 1, hN =>
    have : LinearMap.ker (d N) = ⊥ := by
      rw [eq_bot_iff]; intro x _; rw [Submodule.mem_bot]; ext a; exact hN.elim a
    simp [z, this]

end CDCompact.Smith
