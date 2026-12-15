/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.GroupTheory.Perm.Coxeter
import Mathlib.GroupTheory.NoncommCoprod
import Mathlib.GroupTheory.OrderOfElement

/-!
# Symmetric groups on induced paths of a Coxeter diagram, in any group

Let `s : ι → G` satisfy the Coxeter relations `(s i * s j) ^ M i j = 1` of a Coxeter matrix `M`
(`IsCoxeterFamily M s`). An induced path `p : Fin (m - 1) → ι` (its Coxeter entries are those of
type `A_{m-1}`, `IsPath M p`) gives `pathHom hs p hp : Perm (Fin m) →* G` sending the adjacent
transposition `i` to `s (p i)` (the Coxeter system `TauCeti.permCoxeterSystem m`). Images of two
paths with no edge between them commute (`commute_pathHom`), so products of symmetric groups map
to `G` by `MonoidHom.noncommCoprod`.

Also: the propagation step `eq_of_eq_of_cox` (`x = y`, `(x z)³ = 1`, `(y z)² = 1` give `x = z`),
and the Lagrange bound `range_ne_top_of_orderOf` (an element of order `n` is not in the image of a
finite group whose order `n` does not divide).

This is the generic part of the model-free Coxeter-parabolic four-subgroup families (`Fi₂₄′` in
`Fi24/`, which predates this file and keeps its own copy, and `B` in `B/`).
-/

namespace CDCompact.CoxeterFamily

open Equiv TauCeti TauCeti.BraidGroup

variable {G : Type*} [Group G] {ι : Type*}

/-- `s` satisfies the Coxeter relations of `M`. -/
def IsCoxeterFamily (M : CoxeterMatrix ι) (s : ι → G) : Prop :=
  ∀ i j, (s i * s j) ^ M i j = 1

variable {M : CoxeterMatrix ι} {s : ι → G}

theorem mul_self (hs : IsCoxeterFamily M s) (i : ι) : s i * s i = 1 := by
  simpa [M.diagonal] using hs i i

theorem inv_eq (hs : IsCoxeterFamily M s) (i : ι) : (s i)⁻¹ = s i :=
  inv_eq_of_mul_eq_one_right (mul_self hs i)

/-- Two generators that are not joined by an edge commute. -/
theorem commute_of_two (hs : IsCoxeterFamily M s) {x y : ι} (h : M x y = 2) :
    Commute (s x) (s y) := by
  have h2 := hs x y
  rw [h, pow_two] at h2
  have h3 : s x * s y = (s x * s y)⁻¹ := eq_inv_of_mul_eq_one_left h2
  rw [mul_inv_rev, inv_eq hs, inv_eq hs] at h3
  exact h3

/-- **Propagation**: `s x = s y`, `M x z = 3` and `M y z = 2` give `s x = s z`. -/
theorem eq_of_eq_of_cox (hs : IsCoxeterFamily M s) {x y z : ι} (hxy : s x = s y)
    (h3 : M x z = 3) (h2 : M y z = 2) : s x = s z := by
  have e3 := hs x z
  rw [h3] at e3
  have e2 := hs y z
  rw [h2, ← hxy] at e2
  have h1 : s x * s z = 1 := by
    have := pow_succ (s x * s z) 2
    rw [e3, e2, one_mul] at this
    exact this.symm
  calc s x = s x * (s z * s z) := by rw [mul_self hs, mul_one]
    _ = s z := by rw [← mul_assoc, h1, one_mul]

/-! ### Path homomorphisms -/

/-- `p` is an induced path: its Coxeter entries are those of type `A_{m-1}`. -/
def IsPath (M : CoxeterMatrix ι) {m : ℕ} (p : Fin (m - 1) → ι) : Prop :=
  ∀ i j, M (p i) (p j) = CoxeterMatrix.A (m - 1) i j

theorem isLiftable_path (hs : IsCoxeterFamily M s) {m : ℕ} {p : Fin (m - 1) → ι}
    (hp : IsPath M p) : (CoxeterMatrix.A (m - 1)).IsLiftable fun i => s (p i) := fun i j => by
  have h := hs (p i) (p j)
  rwa [hp i j] at h

/-- The homomorphism `Perm (Fin m) →* G` of an induced path. -/
noncomputable def pathHom (hs : IsCoxeterFamily M s) {m : ℕ} (p : Fin (m - 1) → ι)
    (hp : IsPath M p) : Perm (Fin m) →* G :=
  (permCoxeterSystem m).lift ⟨fun i => s (p i), isLiftable_path hs hp⟩

@[simp]
theorem pathHom_transposition (hs : IsCoxeterFamily M s) {m : ℕ} (p : Fin (m - 1) → ι)
    (hp : IsPath M p) (i : Fin (m - 1)) : pathHom hs p hp (transposition i) = s (p i) := by
  rw [← permCoxeterSystem_simple (n := m), pathHom, CoxeterSystem.lift_apply_simple]

/-- Images of two paths with no edge between them commute. -/
theorem commute_pathHom (hs : IsCoxeterFamily M s) {m m' : ℕ} (p : Fin (m - 1) → ι)
    (hp : IsPath M p) (q : Fin (m' - 1) → ι) (hq : IsPath M q) (h : ∀ i j, M (p i) (q j) = 2)
    (σ : Perm (Fin m)) (τ : Perm (Fin m')) :
    Commute (pathHom hs p hp σ) (pathHom hs q hq τ) := by
  refine (permCoxeterSystem m).simple_induction
    (p := fun σ => Commute (pathHom hs p hp σ) (pathHom hs q hq τ)) σ (fun i => ?_) (by simp)
    (fun w w' h1 h2 => by simp only [map_mul]; exact h1.mul_left h2)
  refine (permCoxeterSystem m').simple_induction
    (p := fun τ => Commute (pathHom hs p hp ((permCoxeterSystem m).simple i)) (pathHom hs q hq τ))
    τ (fun j => ?_) (by simp) (fun w w' h1 h2 => by simp only [map_mul]; exact h1.mul_right h2)
  simp only [permCoxeterSystem_simple, pathHom_transposition]
  exact commute_of_two hs (h i j)

/-! ### Lagrange -/

/-- If `orderOf g = n` and `n ∤ |P|`, then `g ∉ ψ(P)`, so `ψ(P) ≠ ⊤`. -/
theorem range_ne_top_of_orderOf {P : Type*} [Group P] [Fintype P] (ψ : P →* G) {g : G} {n : ℕ}
    (hg : orderOf g = n) (hcard : ¬ n ∣ Fintype.card P) : ψ.range ≠ ⊤ := by
  intro htop
  obtain ⟨x, hx⟩ : g ∈ ψ.range := htop ▸ Subgroup.mem_top _
  apply hcard
  rw [← hg, ← hx]
  exact (orderOf_map_dvd ψ x).trans orderOf_dvd_card

end CDCompact.CoxeterFamily
