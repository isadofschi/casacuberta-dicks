/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.IntegralFixed

/-!
# Integral Smith theorem in dimension `≤ 2`, on chains ([OS02, Thm. 4.1], `p`-group step)

Let `C` be an exact complex of permutation modules over `ℤ` (augmented, shifted indexing: degree
`0` empty, degree `1` the augmentation point, degree `n + 2` the `n`-cells) with no cells of
dimension `> 2`, and let `P` be a `p`-group. Assume the boundary of every `1`-cell is a difference
of two `0`-cells (true for CW complexes, `TauCeti.cellularIncidence_zero`). Then the `P`-fixed
subcomplex is exact **over `ℤ`** (`PermComplex.fixExact_int_of_dimTwo`).

This is the step "`X^P` is `ℤ/p`-acyclic by Smith theory and homologically `1`-dimensional by
[OS02, Lemma 1.6], hence `ℤ`-acyclic" in the proof of [OS02, Thm. 4.1], proved on chains from the
mod-`p` input `exists_modp_fix`:

* Degree of `2`-cells: the cycles are zero, since `d` is injective on `2`-chains.
* Degree of `1`-cells ([OS02, Lemma 1.6]): if `z = d v`, then `v` is `p`-adically divisible off
  the fixed cells, hence supported on them (`exactAt_fix_top`).
* Reduced degree `0`: the fixed `1`-cells connect all fixed `0`-cells. A disconnection gives an
  integral functional `φ` vanishing on fixed boundaries with `φ(u - v) = 1`, against
  `u - v ∈ d w + p(…)` (`joined_of_fixed`).
-/

open Finsupp

namespace CDCompact.Smith

universe u v

namespace PermComplex

variable {G : Type v} [Group G] {C : PermComplex.{u} G ℤ}

section ModP

variable [Finite G] {p : ℕ} [hp : Fact p.Prime] (h0 : IsEmpty (C.S 0)) {N : ℕ}
  (hb : C.Bounded N) (hC : C.Exact) {P : Subgroup G} {m : ℕ} (hP : Nat.card P = p ^ m)
include h0 hb hC hP

/-- `p`-adic divisibility in the top degree. -/
lemma pow_dvd_top {t : ℕ} (he : IsEmpty (C.S (t + 3))) (k : ℕ) :
    ∀ z ∈ supported ℤ ℤ (C.FixOf (P : Set G) (t + 1)), C.d t z = 0 →
      ∀ v, C.d (t + 1) v = z → ∀ s ∉ C.FixOf (P : Set G) (t + 2), (p : ℤ) ^ k ∣ v s := by
  induction k with
  | zero => intros; exact one_dvd _
  | succ k ih =>
    intro z hz hdz v hv s hs
    obtain ⟨w, hw, z', hz', rfl, hdz'⟩ := exists_modp_fix h0 hb hC hP t hz hdz
    obtain ⟨v', -, hv'⟩ := hC t z' Submodule.mem_top hdz'
    have hveq : v = w + (p : ℤ) • v' :=
      d_injective_of_isEmpty hC he (by rw [hv, map_add, map_zsmul, hv'])
    have hws : w s = 0 := (mem_supported' ℤ w).mp hw s hs
    rw [hveq, Finsupp.add_apply, Finsupp.smul_apply, hws, zero_add, smul_eq_mul, pow_succ']
    exact mul_dvd_mul_left _ (ih z' hz' hdz' v' hv' s hs)

/-- **Top degree** ([OS02, Lemma 1.6]): fixed cycles bound fixed chains. -/
lemma exactAt_fix_top {t : ℕ} (he : IsEmpty (C.S (t + 3))) :
    ExactAt C.d (fun n => supported ℤ ℤ (C.FixOf (P : Set G) n)) t := by
  intro z hz hdz
  obtain ⟨v, -, hv⟩ := hC t z Submodule.mem_top hdz
  refine ⟨v, ?_, hv⟩
  rw [mem_supported']
  intro s hs
  by_contra hne
  refine (FiniteMultiplicity.not_iff_forall.mpr
    fun k => pow_dvd_top h0 hb hC hP he k z hz hdz v hv s hs)
    (Int.finiteMultiplicity_iff.mpr ⟨?_, hne⟩)
  rw [Int.natAbs_natCast]
  exact hp.out.one_lt.ne'

variable (e₀ : C.S 1) (he₀ : ∀ s, s = e₀) (haug : ∀ v, C.d 1 (single v 1) = single e₀ 1)
include he₀

include haug in
/-- Exactness at the augmentation. -/
lemma exactAt_fix_zero : ExactAt C.d (fun n => supported ℤ ℤ (C.FixOf (P : Set G) n)) 0 := by
  intro z _ _
  obtain ⟨u, hu⟩ := exists_fixed_vertex h0 hb hC hP e₀ he₀
  refine ⟨single u (z e₀), ?_, ?_⟩
  · classical
    rw [mem_supported']
    intro s hs
    rw [single_apply, ite_eq_right_iff]
    rintro rfl
    exact absurd hu hs
  · rw [← smul_single_one, map_zsmul, haug, smul_single_one]
    ext s
    rw [he₀ s, single_eq_same]

variable (P) in
/-- Two `0`-cells are joined by a fixed `1`-chain. -/
def Joined' (D : PermComplex.{u} G ℤ) (u w : D.S 2) : Prop :=
  ∃ c ∈ supported ℤ ℤ (D.FixOf (P : Set G) 3), D.d 2 c = single u 1 - single w 1

omit [Finite G] hp h0 hb hC hP he₀ in
lemma joined_refl (u : C.S 2) : Joined' P C u u := ⟨0, zero_mem _, by simp⟩

omit [Finite G] hp h0 hb hC hP he₀ in
lemma joined_symm {u w : C.S 2} (h : Joined' P C u w) : Joined' P C w u := by
  obtain ⟨c, hc, hd⟩ := h
  exact ⟨-c, neg_mem hc, by rw [map_neg, hd, neg_sub]⟩

omit [Finite G] hp h0 hb hC hP he₀ in
lemma joined_trans {u w x : C.S 2} (h1 : Joined' P C u w) (h2 : Joined' P C w x) :
    Joined' P C u x := by
  obtain ⟨c, hc, hd⟩ := h1
  obtain ⟨c', hc', hd'⟩ := h2
  exact ⟨c + c', add_mem hc hc', by rw [map_add, hd, hd']; abel⟩

variable (hedge : ∀ e : C.S 3, ∃ a b, C.d 2 (single e 1) = single a 1 - single b 1)
include haug hedge

omit he₀ in
/-- **The fixed `1`-cells connect all fixed `0`-cells.** -/
lemma joined_of_fixed {u w : C.S 2} (hu : u ∈ C.FixOf (P : Set G) 2)
    (hw : w ∈ C.FixOf (P : Set G) 2) : Joined' P C u w := by
  classical
  by_contra hne
  let φ : (C.S 2 →₀ ℤ) →ₗ[ℤ] ℤ :=
    linearCombination ℤ (fun t => if Joined' P C u t then 1 else 0)
  have hφd : supported ℤ ℤ (C.FixOf (P : Set G) 3) ≤ LinearMap.ker (φ ∘ₗ C.d 2) := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨e, he, rfl⟩
    obtain ⟨a, b, hab⟩ := hedge e
    have hj : Joined' P C a b := ⟨single e 1, single_mem_supported ℤ 1 he, hab⟩
    have hiff : Joined' P C u a ↔ Joined' P C u b :=
      ⟨fun h => joined_trans h hj, fun h => joined_trans h (joined_symm hj)⟩
    simp only [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.comp_apply, hab, map_sub, φ,
      linearCombination_single, one_smul]
    by_cases h : Joined' P C u a
    · simp [h, hiff.mp h]
    · have h' : ¬Joined' P C u b := fun hb => h (hiff.mpr hb)
      simp [h, h']
  have hz : single u (1 : ℤ) - single w 1 ∈ supported ℤ ℤ (C.FixOf (P : Set G) 2) :=
    sub_mem (single_mem_supported ℤ 1 hu) (single_mem_supported ℤ 1 hw)
  obtain ⟨c, hc, z', -, hcz, -⟩ := exists_modp_fix h0 hb hC hP 1 hz
    (by rw [map_sub, haug, haug, sub_self])
  have h1 := congrArg φ hcz
  have h2 : φ (C.d 2 c) = 0 := hφd hc
  simp only [map_sub, map_add, map_zsmul, h2, φ, linearCombination_single,
    joined_refl u, hne, ite_true, ite_false, zero_add, smul_eq_mul] at h1
  exact (Nat.prime_iff_prime_int.mp hp.out).not_dvd_one ⟨_, h1⟩

/-- **Reduced degree `0`**: fixed reduced `0`-cycles bound fixed `1`-chains. -/
lemma exactAt_fix_one : ExactAt C.d (fun n => supported ℤ ℤ (C.FixOf (P : Set G) n)) 1 := by
  obtain ⟨u, hu⟩ := exists_fixed_vertex h0 hb hC hP e₀ he₀
  let σ : (C.S 2 →₀ ℤ) →ₗ[ℤ] ℤ := linearCombination ℤ (fun _ => 1)
  have key : ∀ z ∈ supported ℤ ℤ (C.FixOf (P : Set G) 2),
      ∃ c ∈ supported ℤ ℤ (C.FixOf (P : Set G) 3), C.d 2 c = z - σ z • single u 1 := by
    intro z hz
    rw [supported_eq_span_single] at hz
    induction hz using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨t, ht, rfl⟩ := hx
      obtain ⟨c, hc, hd⟩ := joined_of_fixed h0 hb hC hP e₀ haug hedge ht hu
      exact ⟨c, hc, by simp [σ, hd]⟩
    | zero => exact ⟨0, zero_mem _, by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨c, hc, hd⟩ := hx
      obtain ⟨c', hc', hd'⟩ := hy
      exact ⟨c + c', add_mem hc hc', by rw [map_add, hd, hd', map_add, add_smul]; abel⟩
    | smul a x _ hx =>
      obtain ⟨c, hc, hd⟩ := hx
      exact ⟨a • c, Submodule.smul_mem _ a hc, by
        rw [map_zsmul, hd, map_zsmul, smul_sub, smul_eq_mul, mul_smul]⟩
  intro z hz hdz
  have hd1 : ∀ y : C.S 2 →₀ ℤ, C.d 1 y = σ y • single e₀ 1 := by
    intro y
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, hx, hy, map_add, add_smul]
    | single t c => rw [← smul_single_one, map_zsmul, haug, map_zsmul]; simp [σ]
  have hσ : σ z = 0 := by
    have := congrArg (fun f => f e₀) (hd1 z)
    simpa [hdz] using this.symm
  obtain ⟨c, hc, hd⟩ := key z hz
  exact ⟨c, hc, by rw [hd, hσ, zero_smul, sub_zero]⟩

/-- **Integral Smith theorem in dimension `≤ 2`.** -/
theorem fixExact_int_of_dimTwo (hb5 : C.Bounded 5) : C.FixExact (P : Set G) := by
  intro n
  match n with
  | 0 => exact exactAt_fix_zero h0 hb hC hP e₀ he₀ haug
  | 1 => exact exactAt_fix_one h0 hb hC hP e₀ he₀ haug hedge
  | 2 => exact exactAt_fix_top h0 hb hC hP (t := 2) (hb5 5 le_rfl)
  | n + 3 => exact exactAt_fix_of_isEmpty hC _ (hb5 (n + 5) (by omega))

end ModP

end PermComplex

end CDCompact.Smith
