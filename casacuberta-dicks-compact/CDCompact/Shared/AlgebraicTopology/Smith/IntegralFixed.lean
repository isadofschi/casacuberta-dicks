/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Integral

/-!
# Mod-`p` Smith theory for integral permutation complexes

Let `C` be an exact complex of permutation modules over `ℤ` (augmented, shifted indexing: degree
`0` empty, degree `1` the augmentation point, degree `n + 2` the `n`-cells), bounded above, and let
`P` be a `p`-group. The algebraic Smith theorem applied to the base change `C ⊗ 𝔽_p` (exact
because `C` is, `reduce_exact`) gives integral consequences:

* `exists_modp_fix`: every `P`-fixed `ℤ`-cycle is `d w + p z'` with `w` fixed and `z'` a fixed
  cycle;
* `exists_fixed_vertex`: `P` fixes a `0`-cell.

Also two exactness facts for levels with no cells above them (`exactAt_fix_of_isEmpty`,
`d_injective_of_isEmpty`).
-/

open Finsupp

namespace CDCompact.Smith

universe u v

namespace PermComplex

variable {G : Type v} [Group G] (C : PermComplex.{u} G ℤ)

section Lemmas

variable {k : Type*} [CommRing k] {D : PermComplex.{u} G k}

/-- Exactness at a level whose fillers live on an empty set of cells. -/
lemma exactAt_fix_of_isEmpty (hD : D.Exact) (K : Set G) {m : ℕ} (he : IsEmpty (D.S (m + 2))) :
    ExactAt D.d (fun n => supported k k (D.FixOf K n)) m := by
  intro z _ hz
  obtain ⟨w, -, hw⟩ := hD m z Submodule.mem_top hz
  refine ⟨0, zero_mem _, ?_⟩
  rw [← hw, show w = 0 from by ext s; exact isEmptyElim s]

/-- `d` is injective on the top chains. -/
lemma d_injective_of_isEmpty (hD : D.Exact) {t : ℕ} (he : IsEmpty (D.S (t + 3))) :
    Function.Injective (D.d (t + 1)) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro v hv
  obtain ⟨u, -, rfl⟩ := hD (t + 1) v Submodule.mem_top hv
  rw [show u = 0 from by ext s; exact isEmptyElim s, map_zero]

end Lemmas

variable {C}

section ModP

variable [Finite G] {p : ℕ} [hp : Fact p.Prime] (h0 : IsEmpty (C.S 0)) {N : ℕ}
  (hb : C.Bounded N) (hC : C.Exact) {P : Subgroup G} {m : ℕ} (hP : Nat.card P = p ^ m)
include h0 hb hC hP

/-- **Mod-`p` Smith input over `ℤ`.** A fixed integral cycle is a fixed boundary plus `p` times
a fixed cycle. -/
lemma exists_modp_fix (n : ℕ) {z : C.S (n + 1) →₀ ℤ}
    (hz : z ∈ supported ℤ ℤ (C.FixOf (P : Set G) (n + 1))) (hdz : C.d n z = 0) :
    ∃ w ∈ supported ℤ ℤ (C.FixOf (P : Set G) (n + 2)),
      ∃ z' ∈ supported ℤ ℤ (C.FixOf (P : Set G) (n + 1)),
        z = C.d (n + 1) w + (p : ℤ) • z' ∧ C.d n z' = 0 := by
  have hp' : p.Prime := hp.out
  have hfix : (C.reduce (ZMod p)).FixExact (P : Set G) :=
    fixExact_pGroup (C := C.reduce (ZMod p)) hp' hb (reduce_exact p hp'.ne_zero h0 hC) hP
  obtain ⟨wb, hwb, hdwb⟩ := hfix n (red (ZMod p) z) (red_supported hz)
    (by change C.reduceD (ZMod p) n (red (ZMod p) z) = 0; rw [reduceD_red, hdz, map_zero])
  let w : C.S (n + 2) →₀ ℤ := mapRange (fun c : ZMod p => (c.val : ℤ)) (by simp) wb
  have hw : w ∈ supported ℤ ℤ (C.FixOf (P : Set G) (n + 2)) := by
    rw [mem_supported'] at hwb ⊢
    intro s hs
    simp [w, hwb s hs]
  have hred : red (ZMod p) w = wb := by
    ext s; simp [red_apply, w]
  have hsub : red (ZMod p) (z - C.d (n + 1) w) = 0 := by
    rw [map_sub, ← reduceD_red, hred]
    change red (ZMod p) z - C.reduceD (ZMod p) (n + 1) wb = 0 at *
    rw [show C.reduceD (ZMod p) (n + 1) wb = red (ZMod p) z from hdwb, sub_self]
  obtain ⟨y, hy⟩ := eq_smul_of_red_eq_zero p hsub
  have hdw : C.d (n + 1) w ∈ supported ℤ ℤ (C.FixOf (P : Set G) (n + 1)) := d_mem_fixOf _ hw
  have hy' : y ∈ supported ℤ ℤ (C.FixOf (P : Set G) (n + 1)) := by
    rw [mem_supported'] at hz hdw ⊢
    intro s hs
    have h1 := congrArg (fun f => f s) hy
    simp only [Finsupp.sub_apply, hz s hs, hdw s hs, sub_zero, Finsupp.smul_apply,
      smul_eq_mul] at h1
    rcases mul_eq_zero.mp h1.symm with h | h
    · exact absurd h (by exact_mod_cast hp'.ne_zero)
    · exact h
  refine ⟨w, hw, y, hy', by rw [← hy]; abel, ?_⟩
  have h2 : (p : ℤ) • C.d n y = 0 := by
    rw [← map_zsmul, ← hy, map_sub, hdz, C.dd, sub_zero]
  rcases smul_eq_zero.mp h2 with h | h
  · exact absurd h (by exact_mod_cast hp'.ne_zero)
  · exact h

variable (e₀ : C.S 1) (he₀ : ∀ s, s = e₀)
include he₀

/-- There is a fixed `0`-cell. -/
lemma exists_fixed_vertex : ∃ u, u ∈ C.FixOf (P : Set G) 2 := by
  by_contra hne
  push Not at hne
  have hz : single e₀ (1 : ℤ) ∈ supported ℤ ℤ (C.FixOf (P : Set G) 1) := by
    rw [mem_supported']
    intro s hs
    exact absurd (fun h _ => by rw [he₀ (h • s), he₀ s]) hs
  obtain ⟨w, hw, z', -, hwz, -⟩ := exists_modp_fix h0 hb hC hP 0 hz
    (by ext s; exact isEmptyElim s)
  have hw0 : w = 0 := by
    ext s; exact (mem_supported' ℤ w).mp hw s (hne s)
  simp only [hw0, map_zero, zero_add] at hwz
  have h1 := congrArg (fun f => f e₀) hwz
  simp only [single_eq_same, Finsupp.smul_apply, smul_eq_mul] at h1
  exact (Nat.prime_iff_prime_int.mp hp.out).not_dvd_one ⟨_, h1⟩

end ModP

end PermComplex

end CDCompact.Smith
