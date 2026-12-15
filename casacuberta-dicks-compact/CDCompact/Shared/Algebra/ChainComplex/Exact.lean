/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops

/-!
# Exactness of chain complexes of `ℤ`-modules

Mostly for complexes `d n : ℤ[A (n + 1)] → ℤ[A n]` (`Smith.ExactAt` is exactness at a degree):
* `exactAt_of_injective_of_range`: if a cellular chain map `f` is injective on cells and the
  target is exact on the chains supported on the image of `f`, the source is exact;
* `exactAt_iff_of_inverse`: exactness transfers along a chain isomorphism preserving the families;
* `torsion_of_euler`: a finite complex with vanishing Euler characteristic, exact except in degree
  `j + 1`, has torsion homology there (every cycle has a nonzero multiple that bounds).
-/

open Finsupp Set CDCompact.Smith

namespace CDCompact.ChainComplex

section Transfer

variable {A B : ℕ → Type} {d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)}
  {e : ∀ n, (B (n + 1) →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ)}

/-- **Exactness pulls back along an injective cellular chain map** whose image is exact. -/
lemma exactAt_of_injective_of_range (f : ∀ n, A n → B n) (hf : ∀ n, Function.Injective (f n))
    (hc : ∀ n x, e n (mapDomain (f (n + 1)) x) = mapDomain (f n) (d n x))
    {Y : ∀ n, Set (B n)} (hY : ∀ n, Y n = range (f n)) {m : ℕ}
    (h : ExactAt e (fun n => supported ℤ ℤ (Y n)) m) :
    ExactAt (C := fun n => A n →₀ ℤ) d (fun _ => ⊤) m := by
  have := (Comb.exactAt_iff_of_injective f hf hc (fun _ => univ) m).mpr
    (by simpa only [image_univ, ← hY] using h)
  simpa only [supported_univ] using this

end Transfer

/-- **Exactness transfers along a chain isomorphism `φ` (inverse `ψ`) mapping `PA` into `PB` and
`ψ` mapping `PB` into `PA`.** -/
lemma exactAt_iff_of_inverse {A B : ℕ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, Module ℤ (A n)]
    [∀ n, AddCommGroup (B n)] [∀ n, Module ℤ (B n)]
    {dA : ∀ n, A (n + 1) →ₗ[ℤ] A n} {dB : ∀ n, B (n + 1) →ₗ[ℤ] B n}
    (φ : ∀ n, A n →ₗ[ℤ] B n) (ψ : ∀ n, B n →ₗ[ℤ] A n)
    (h1 : ∀ n x, ψ n (φ n x) = x) (h2 : ∀ n y, φ n (ψ n y) = y)
    (hc : ∀ n x, dB n (φ (n + 1) x) = φ n (dA n x))
    {PA : ∀ n, Submodule ℤ (A n)} {PB : ∀ n, Submodule ℤ (B n)}
    (hφ : ∀ n x, x ∈ PA n → φ n x ∈ PB n) (hψ : ∀ n y, y ∈ PB n → ψ n y ∈ PA n) (m : ℕ) :
    ExactAt dA PA m ↔ ExactAt dB PB m := by
  have hc' : ∀ n y, dA n (ψ (n + 1) y) = ψ n (dB n y) := fun n y => by
    conv_lhs => rw [← h1 n (dA n (ψ (n + 1) y))]
    rw [← hc, h2]
  constructor
  · intro h z hz hdz
    obtain ⟨w, hw, hwz⟩ := h (ψ (m + 1) z) (hψ _ _ hz) (by rw [hc', hdz, map_zero])
    exact ⟨φ (m + 2) w, hφ _ _ hw, (hc (m + 1) w).trans (by rw [hwz, h2])⟩
  · intro h z hz hdz
    obtain ⟨w, hw, hwz⟩ := h (φ (m + 1) z) (hφ _ _ hz) (by rw [hc, hdz, map_zero])
    exact ⟨ψ (m + 2) w, hψ _ _ hw, (hc' (m + 1) w).trans (by rw [hwz, h1])⟩

/-- **Vanishing Euler characteristic and exactness off one degree give torsion homology.** Let
`d` be a complex of finitely generated free `ℤ`-modules `ℤ[A n]`, with `A 0` and `A N` empty,
exact except in degree `j + 1` (`j < N`), with `∑ (-1)^k |A k| = 0`. Then every cycle `z` in degree
`j + 1` has a nonzero multiple that is a boundary. -/
theorem torsion_of_euler {A : ℕ → Type} [∀ n, Finite (A n)]
    (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)) (h0 : IsEmpty (A 0)) {N : ℕ}
    (hN : IsEmpty (A N)) (hdd : ∀ n x, d n (d (n + 1) x) = 0) (j : ℕ) (hj : j < N)
    (hex : ∀ m, m ≠ j → ExactAt (C := fun n => A n →₀ ℤ) d (fun _ => ⊤) m)
    (hχ : ∑ k ∈ Finset.range (N + 1), (-1 : ℤ) ^ k * (Nat.card (A k) : ℤ) = 0)
    (z : A (j + 1) →₀ ℤ) (hz : d j z = 0) : ∃ a : ℤ, a ≠ 0 ∧ ∃ w, d (j + 1) w = a • z := by
  classical
  have : ∀ n, Fintype (A n) := fun n => Fintype.ofFinite _
  let rk : ℕ → ℤ := fun k => (Module.finrank ℤ (LinearMap.range (d k)) : ℤ)
  let zk : ℕ → ℤ := fun k => (Module.finrank ℤ (LinearMap.ker (d k)) : ℤ)
  have hcard : ∀ k, (Nat.card (A (k + 1)) : ℤ) = rk k + zk k := by
    intro k
    have h := LinearMap.finrank_range_add_finrank_ker (d k)
    rw [Module.finrank_finsupp_self, ← Nat.card_eq_fintype_card] at h
    rw [← h, Nat.cast_add]
  have hrk_empty : ∀ k, IsEmpty (A k) → rk k = 0 := by
    intro k hk
    have : LinearMap.range (d k) = ⊥ := by
      rw [eq_bot_iff]; intro x _; rw [Submodule.mem_bot]; ext a; exact hk.elim a
    show ((Module.finrank ℤ (LinearMap.range (d k)) : ℕ) : ℤ) = 0
    rw [this, finrank_bot, Nat.cast_zero]
  have hrange : ∀ m, m ≠ j → LinearMap.range (d (m + 1)) = LinearMap.ker (d m) := by
    intro m hm
    ext x
    constructor
    · rintro ⟨w, rfl⟩; exact hdd m w
    · intro hx
      obtain ⟨w, -, hw⟩ := hex m hm x Submodule.mem_top hx
      exact ⟨w, hw⟩
  have htel : ∀ M, ∑ k ∈ Finset.range (M + 1), (-1 : ℤ) ^ k * (Nat.card (A k) : ℤ) =
      ∑ k ∈ Finset.range M, (-1 : ℤ) ^ (k + 1) * (zk k - rk (k + 1)) + (-1) ^ M * rk M := by
    intro M
    induction M with
    | zero =>
      simp [hrk_empty 0 h0]
    | succ M ih =>
      rw [Finset.sum_range_succ, ih, hcard, Finset.sum_range_succ]
      ring
  have h := htel N
  rw [hχ, hrk_empty N hN, mul_zero, add_zero,
    Finset.sum_eq_single j (fun k _ hk => by
      show (-1 : ℤ) ^ (k + 1) * ((Module.finrank ℤ (LinearMap.ker (d k)) : ℤ) -
        (Module.finrank ℤ (LinearMap.range (d (k + 1))) : ℤ)) = 0
      rw [hrange k hk, sub_self, mul_zero]) (fun hj' => absurd (Finset.mem_range.mpr hj) hj')] at h
  have hzr : zk j = rk (j + 1) := by
    have : (-1 : ℤ) ^ (j + 1) ≠ 0 := pow_ne_zero _ (by norm_num)
    have := (mul_eq_zero.mp h.symm).resolve_left this
    linarith
  -- the quotient `ker / range` has rank `0`
  set K := LinearMap.ker (d j)
  have hle : LinearMap.range (d (j + 1)) ≤ K := by
    rintro _ ⟨w, rfl⟩; exact hdd j w
  set B := (LinearMap.range (d (j + 1))).comap K.subtype
  have hB : Module.finrank ℤ B = Module.finrank ℤ (LinearMap.range (d (j + 1))) :=
    (Submodule.comapSubtypeEquivOfLe hle).finrank_eq
  have hq := Submodule.finrank_quotient_add_finrank B
  have hq0 : Module.finrank ℤ (K ⧸ B) = 0 := by
    have : (Module.finrank ℤ K : ℤ) = Module.finrank ℤ (LinearMap.range (d (j + 1))) := hzr
    omega
  obtain ⟨a, ha, hax⟩ := Module.finrank_eq_zero_iff.mp hq0 (Submodule.Quotient.mk ⟨z, hz⟩)
  refine ⟨a, ha, ?_⟩
  rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero] at hax
  obtain ⟨w, hw⟩ := hax
  exact ⟨w, hw⟩

end CDCompact.ChainComplex
