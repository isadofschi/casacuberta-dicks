/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# The abstract Smith-sequence chase

This file is the homological core of Smith theory, stripped of all group actions. It is pure
algebra on a chain complex `d n : C (n+1) → C n` indexed by `ℕ`.

## Exactness and indexing

Exactness is elementwise. A family of submodules `P n ≤ C n` is *exact in degree `m+1`*
(`ExactAt d P m`) if every `d`-cycle of `P (m+1)` is the boundary of an element of `P (m+2)`.
Degree `0` is never tested. For augmented cellular chains, put the augmentation in degree `1`
and the zero module in degree `0`; then "exact in every degree `m+1`" is exactly acyclicity,
including the augmentation being onto.

## Hypotheses (`SmithPair`)

The data are:
* a subcomplex `A`, the chains in play;
* a subcomplex `T ≤ A`, the fixed chains;
* two endomorphisms `ρ`, `ρ'` commuting with `d`. In the application they are `τ = 1 - g` and
  `σ = 1 + g + ⋯ + g^{p-1}`, in either order.

The hypotheses on `ρ`, `ρ'` are:
* on `A`, the kernel of `ρ` is `ρ' A + T`;
* `ρ` kills `ρ' A` and `T`;
* `ρ' A ∩ T = 0`.

## Main results

* `CDCompact.Smith.exactAt_fixed`: if `A` is exact and bounded, then `T` is exact. This is
  Smith's theorem on fixed points.
* `CDCompact.Smith.exactAt_image`: `ρ A` is exact as well.
* `CDCompact.Smith.exact_quotient`: `A / ρ' A` is exact. With `ρ' = τ` this is the orbit-space
  half for a cyclic group.

The proof is the chase through the connecting map of `0 → ρ' A ⊕ T → A → ρ A → 0`, run by
downward induction on the degree. It is Bredon's argument ([Bredon, §III.3]) in elementwise
form.

## References

* [Bredon] G. E. Bredon, *Introduction to compact transformation groups*, Pure and Applied
  Mathematics 46, Academic Press, 1972.
-/

namespace CDCompact.Smith

variable {R : Type*} [Ring R] {C : ℕ → Type*} [∀ n, AddCommGroup (C n)] [∀ n, Module R (C n)]

/-- A family of submodules `P` is exact in degree `m + 1`: every `d`-cycle in `P (m+1)` is the
boundary of an element of `P (m+2)`. -/
def ExactAt (d : ∀ n, C (n + 1) →ₗ[R] C n) (P : ∀ n, Submodule R (C n)) (m : ℕ) : Prop :=
  ∀ z ∈ P (m + 1), d m z = 0 → ∃ w ∈ P (m + 2), d (m + 1) w = z

/-- The image family `ρ A`. -/
def img (ρ : ∀ n, C n →ₗ[R] C n) (A : ∀ n, Submodule R (C n)) (n : ℕ) : Submodule R (C n) :=
  (A n).map (ρ n)

/-- Standing hypotheses on the complex: `d ∘ d = 0`, `A` and `T ≤ A` are subcomplexes, and `A`
is exact. -/
structure Setting (d : ∀ n, C (n + 1) →ₗ[R] C n) (A T : ∀ n, Submodule R (C n)) : Prop where
  dd : ∀ n x, d n (d (n + 1) x) = 0
  le : ∀ n, T n ≤ A n
  dA : ∀ n x, x ∈ A (n + 1) → d n x ∈ A n
  dT : ∀ n x, x ∈ T (n + 1) → d n x ∈ T n
  exact : ∀ m, ExactAt d A m

/-- The hypotheses of one Smith sequence `0 → ρ' A ⊕ T → A → ρ A → 0`, for the endomorphism
pair `(ρ, ρ')` acting on `A` with fixed part `T`. -/
structure SmithPair (d : ∀ n, C (n + 1) →ₗ[R] C n) (A T : ∀ n, Submodule R (C n))
    (ρ ρ' : ∀ n, C n →ₗ[R] C n) : Prop where
  comm : ∀ n x, d n (ρ (n + 1) x) = ρ n (d n x)
  comm' : ∀ n x, d n (ρ' (n + 1) x) = ρ' n (d n x)
  mapsTo' : ∀ n x, x ∈ A n → ρ' n x ∈ A n
  /-- On `A`, the kernel of `ρ` is `ρ' A + T`. -/
  ker : ∀ n x, x ∈ A n → ρ n x = 0 → ∃ a ∈ A n, ∃ t ∈ T n, x = ρ' n a + t
  /-- `ρ ∘ ρ' = 0` on `A`. -/
  kill : ∀ n x, x ∈ A n → ρ n (ρ' n x) = 0
  /-- `ρ` kills the fixed chains. -/
  killT : ∀ n t, t ∈ T n → ρ n t = 0
  /-- `ρ' A ∩ T = 0`. -/
  disj : ∀ n a, a ∈ A n → ρ' n a ∈ T n → ρ' n a = 0

variable {d : ∀ n, C (n + 1) →ₗ[R] C n} {A T : ∀ n, Submodule R (C n)}
  {ρ ρ' : ∀ n, C n →ₗ[R] C n}

/-- **One step of the chase.** If `ρ A` is exact in degree `m + 2`, then every cycle
`ρ' a + t` in degree `m + 1` bounds, componentwise. This is the surjectivity of the
connecting map `H_{m+2}(ρ A) → H_{m+1}(ρ' A ⊕ T)` when `A` is exact. -/
theorem step (hS : Setting d A T) (h : SmithPair d A T ρ ρ') (m : ℕ)
    (hρ : ExactAt d (img ρ A) (m + 1)) :
    ∀ a ∈ A (m + 1), ∀ t ∈ T (m + 1), d m (ρ' (m + 1) a + t) = 0 →
      ∃ a' ∈ A (m + 2), ∃ t' ∈ T (m + 2),
        d (m + 1) (ρ' (m + 2) a') = ρ' (m + 1) a ∧ d (m + 1) t' = t := by
  intro a ha t ht hz
  have hzA : ρ' (m + 1) a + t ∈ A (m + 1) := (A _).add_mem (h.mapsTo' _ _ ha) (hS.le _ ht)
  obtain ⟨c, hcA, hc⟩ := hS.exact m _ hzA hz
  -- `ρ c` is a cycle of `ρ A`
  have hρz : ρ (m + 1) (ρ' (m + 1) a + t) = 0 := by
    rw [map_add, h.kill _ _ ha, h.killT _ _ ht, add_zero]
  have hcyc : d (m + 1) (ρ (m + 2) c) = 0 := by rw [h.comm, hc, hρz]
  obtain ⟨w, hw, hwd⟩ := hρ _ (Submodule.mem_map_of_mem hcA) hcyc
  obtain ⟨c', hc'A, rfl⟩ := Submodule.mem_map.mp hw
  -- `x = c - d c'` lies in `ker ρ`
  have hxA : c - d (m + 2) c' ∈ A (m + 2) := (A _).sub_mem hcA (hS.dA _ _ hc'A)
  have hρx : ρ (m + 2) (c - d (m + 2) c') = 0 := by
    rw [map_sub, ← h.comm, hwd, sub_self]
  obtain ⟨a', ha', t', ht', hx⟩ := h.ker _ _ hxA hρx
  have hdx : d (m + 1) (c - d (m + 2) c') = ρ' (m + 1) a + t := by
    rw [map_sub, hS.dd, sub_zero, hc]
  rw [hx, map_add, h.comm'] at hdx
  -- `ρ' (d a' - a) = t - d t'` lies in `ρ' A ∩ T`
  have hdiff : ρ' (m + 1) (d (m + 1) a' - a) = t - d (m + 1) t' := by
    rw [map_sub, sub_eq_sub_iff_add_eq_add, hdx]; exact add_comm _ _
  have hmemA : d (m + 1) a' - a ∈ A (m + 1) := (A _).sub_mem (hS.dA _ _ ha') ha
  have hmemT : ρ' (m + 1) (d (m + 1) a' - a) ∈ T (m + 1) := by
    rw [hdiff]; exact (T _).sub_mem ht (hS.dT _ _ ht')
  have h0 := h.disj _ _ hmemA hmemT
  refine ⟨a', ha', t', ht', ?_, ?_⟩
  · rw [h.comm']; rw [map_sub, sub_eq_zero] at h0; exact h0
  · rw [hdiff] at h0; exact (sub_eq_zero.mp h0).symm

theorem exactAt_T_of (hS : Setting d A T) (h : SmithPair d A T ρ ρ') (m : ℕ)
    (hρ : ExactAt d (img ρ A) (m + 1)) : ExactAt d T m := by
  intro z hz hdz
  obtain ⟨_, -, t', ht', -, h2⟩ := step hS h m hρ 0 (A _).zero_mem z hz (by simpa using hdz)
  exact ⟨t', ht', h2⟩

theorem exactAt_img'_of (hS : Setting d A T) (h : SmithPair d A T ρ ρ') (m : ℕ)
    (hρ : ExactAt d (img ρ A) (m + 1)) : ExactAt d (img ρ' A) m := by
  intro z hz hdz
  obtain ⟨a, ha, rfl⟩ := Submodule.mem_map.mp hz
  obtain ⟨a', ha', -, -, h1, -⟩ :=
    step hS h m hρ a ha 0 (T _).zero_mem (by simpa using hdz)
  exact ⟨_, Submodule.mem_map_of_mem ha', h1⟩

/-- `A` vanishes from degree `N` on. -/
def BoundedBy (A : ∀ n, Submodule R (C n)) (N : ℕ) : Prop := ∀ n, N ≤ n → ∀ x ∈ A n, x = 0

theorem exactAt_img_of_bounded {N : ℕ} (hN : BoundedBy A N) (m : ℕ) (hm : N ≤ m + 1) :
    ExactAt d (img ρ A) m := by
  intro z hz _
  obtain ⟨a, ha, rfl⟩ := Submodule.mem_map.mp hz
  rw [hN _ hm a ha, map_zero]
  exact ⟨0, (img ρ A _).zero_mem, map_zero _⟩

/-- Both images `ρ A` and `ρ' A` are exact in every degree. -/
theorem exactAt_images (hS : Setting d A T) (h : SmithPair d A T ρ ρ')
    (h' : SmithPair d A T ρ' ρ) {N : ℕ} (hN : BoundedBy A N) (m : ℕ) :
    ExactAt d (img ρ A) m ∧ ExactAt d (img ρ' A) m := by
  suffices H : ∀ k m, N ≤ m + 1 + k → ExactAt d (img ρ A) m ∧ ExactAt d (img ρ' A) m from
    H N m (by omega)
  intro k
  induction k with
  | zero => intro m hm; exact ⟨exactAt_img_of_bounded hN m hm, exactAt_img_of_bounded hN m hm⟩
  | succ k ih =>
    intro m hm
    by_cases hb : N ≤ m + 1
    · exact ⟨exactAt_img_of_bounded hN m hb, exactAt_img_of_bounded hN m hb⟩
    · obtain ⟨h1, h2⟩ := ih (m + 1) (by omega)
      exact ⟨exactAt_img'_of hS h' m h2, exactAt_img'_of hS h m h1⟩

/-- **Smith's fixed point theorem, abstract form.** -/
theorem exactAt_fixed (hS : Setting d A T) (h : SmithPair d A T ρ ρ')
    (h' : SmithPair d A T ρ' ρ) {N : ℕ} (hN : BoundedBy A N) (m : ℕ) : ExactAt d T m :=
  exactAt_T_of hS h m (exactAt_images hS h h' hN (m + 1)).1

theorem exactAt_image (hS : Setting d A T) (h : SmithPair d A T ρ ρ')
    (h' : SmithPair d A T ρ' ρ) {N : ℕ} (hN : BoundedBy A N) (m : ℕ) :
    ExactAt d (img ρ A) m :=
  (exactAt_images hS h h' hN m).1

/-- **Orbit half, abstract form.** The quotient complex `A / ρ' A` is exact: if `d x ∈ ρ' A`,
then `x ∈ d A + ρ' A`. Here `ρ` plays the role of the norm `σ` and `ρ'` of `τ = 1 - g`, so
that `A / ρ' A` is the complex of coinvariants. -/
theorem exact_quotient (hS : Setting d A T) (h : SmithPair d A T ρ ρ')
    (h' : SmithPair d A T ρ' ρ) {N : ℕ} (hN : BoundedBy A N) (m : ℕ) :
    ∀ x ∈ A (m + 1), ∀ y ∈ A m, d m x = ρ' m y →
      ∃ u ∈ A (m + 2), ∃ v ∈ A (m + 1), x = d (m + 1) u + ρ' (m + 1) v := by
  intro x hx y hy hxy
  have hcyc : d m (ρ (m + 1) x) = 0 := by rw [h.comm, hxy, h.kill _ _ hy]
  obtain ⟨w, hw, hwd⟩ :=
    exactAt_image hS h h' hN m _ (Submodule.mem_map_of_mem hx) hcyc
  obtain ⟨u, hu, rfl⟩ := Submodule.mem_map.mp hw
  have hxuA : x - d (m + 1) u ∈ A (m + 1) := (A _).sub_mem hx (hS.dA _ _ hu)
  have hρ0 : ρ (m + 1) (x - d (m + 1) u) = 0 := by rw [map_sub, ← h.comm, hwd, sub_self]
  obtain ⟨v, hv, t, ht, hxe⟩ := h.ker _ _ hxuA hρ0
  -- `d t = ρ' (y - d v)` lies in `ρ' A ∩ T`, hence vanishes
  have hdt : ρ' m (y - d m v) = d m t := by
    have := congrArg (d m) hxe
    rw [map_sub, hS.dd, sub_zero, map_add, h.comm'] at this
    rw [map_sub, ← hxy, this, add_sub_cancel_left]
  have hdt0 : d m t = 0 := by
    rw [← hdt]
    exact h.disj _ _ ((A _).sub_mem hy (hS.dA _ _ hv)) (by rw [hdt]; exact hS.dT _ _ ht)
  obtain ⟨s, hs, rfl⟩ := exactAt_fixed hS h h' hN m t ht hdt0
  refine ⟨u + s, (A _).add_mem hu (hS.le _ hs), v, hv, ?_⟩
  rw [sub_eq_iff_eq_add] at hxe; rw [hxe, map_add]; abel

end CDCompact.Smith
