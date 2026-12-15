/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops
import CDCompact.OS.S4.Thm41.IntegralDimTwo

/-!
# [OS02, Theorem 4.1] (Segev) for combinatorial complexes: algebraic inputs

Inputs to [OS02]'s proof of Theorem 4.1 (the statement is Segev's [S1, Theorem 3.4]).

* `PermComplex.fixExact_high_of_gen` ([OS02, Lemma 1.6], `m = 2`, on chains). Let `C` be exact with
  nothing above degree `4` (2-dimensional). If subgroups `H_i` generate `G` and every `C^{H_i}` is
  exact, then `C^G` has `H̃_q = 0` for `q ≥ 1`. All fillers of a fixed 1-cycle are one 2-chain,
  because `∂` is injective on 2-chains.
* `CombComplex.fixExact_pGroup`: the `p`-group case of Segev for combinatorial complexes
  (`fixExact_int_of_dimTwo`).
-/

open Finsupp Set CDCompact.Smith

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ)

/-- **[OS02, Lemma 1.6], `m = 2`, on chains.** -/
theorem fixExact_high_of_gen (hC : C.Exact) (hb : C.Bounded 5) {ι : Type*} [Nonempty ι]
    (H : ι → Subgroup G) (hgen : ⨆ i, H i = ⊤) (hH : ∀ i, C.FixExact (H i : Set G)) (q : ℕ) :
    ExactAt C.d (fun n => supported ℤ ℤ (C.FixOf ((⊤ : Subgroup G) : Set G) n)) (q + 2) := by
  classical
  have hinj := d_injective_of_isEmpty (t := 2) hC (hb 5 le_rfl)
  match q with
  | 0 =>
    intro z hz hdz
    have hzi : ∀ i, z ∈ supported ℤ ℤ (C.FixOf (H i : Set G) 3) := fun i =>
      supported_mono (show C.FixOf ((⊤ : Subgroup G) : Set G) 3 ⊆ C.FixOf (H i : Set G) 3 from
        fun s hs h _ => hs h trivial) hz
    obtain ⟨i₀⟩ := ‹Nonempty ι›
    obtain ⟨w, hw, hdw⟩ := hH i₀ 2 z (hzi i₀) hdz
    refine ⟨w, ?_, hdw⟩
    have hwi : ∀ i, w ∈ supported ℤ ℤ (C.FixOf (H i : Set G) 4) := by
      intro i
      obtain ⟨w', hw', hdw'⟩ := hH i 2 z (hzi i) hdz
      rwa [hinj (hdw.trans hdw'.symm)]
    have hwi' := fun i => (mem_supported ℤ w).mp (hwi i)
    show w ∈ supported ℤ ℤ (C.FixOf ((⊤ : Subgroup G) : Set G) 4)
    rw [mem_supported]
    intro s hs g _
    have hle : (⊤ : Subgroup G) ≤ MulAction.stabilizer G s := by
      rw [← hgen]
      exact iSup_le fun i h hh => MulAction.mem_stabilizer_iff.mpr (hwi' i hs h hh)
    exact MulAction.mem_stabilizer_iff.mp (hle trivial)
  | 1 =>
    intro z _ hdz
    exact ⟨0, zero_mem _, by rw [map_zero]; exact (hinj (hdz.trans (map_zero _).symm)).symm⟩
  | k + 2 =>
    intro z _ _
    have : IsEmpty (C.S (k + 2 + 2 + 1)) := hb _ (by omega)
    refine ⟨0, zero_mem _, ?_⟩
    rw [map_zero]; ext s; exact isEmptyElim s

end CDCompact.Smith.PermComplex

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-- **Segev for `p`-groups, combinatorial form**: `K^G` is acyclic. -/
theorem fixExact_pGroup [Finite G] {p : ℕ} [Fact p.Prime] {m : ℕ} (hcard : Nat.card G = p ^ m)
    (hK : K.Acyclic) : K.perm.FixExact ((⊤ : Subgroup G) : Set G) :=
  Smith.PermComplex.fixExact_int_of_dimTwo K.perm_h0 K.perm_bounded hK
    (P := ⊤) (by rw [Subgroup.card_top, hcard]) PUnit.unit (fun _ => rfl) K.perm_haug
    K.perm_hedge K.perm_bounded

end CDCompact.Comb.CombComplex
