/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.TensorFamily

/-!
# Tensor products of chain-level `G`-complexes: finiteness

Finiteness and boundedness of `A ⊗ B` and of the shift `C̃[1]`:
`finite_Pg`, `tensorC_isFin`, `tensorC_bounded`, `shiftC_isFin`, `shiftC_bounded`.
-/

open Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CategoryTheory

namespace CDCompact.Smith.PermComplex.Tensor

variable {G : Type} [Group G]

/-! ### Finiteness and boundedness -/

lemma finite_Pg (A B : PermComplex.{0} G ℤ) (hA : A.IsFin) (hB : B.IsFin) (n : ℕ) :
    Finite ↥(Pg A B n) := by
  match n with
  | 0 => exact inferInstanceAs (Finite ↥(∅ : Set (TT A B)))
  | 1 => exact inferInstanceAs (Finite ↥(∅ : Set (TT A B)))
  | k + 2 =>
    let U : Set (TT A B) := ⋃ p ∈ (Finset.HasAntidiagonal.antidiagonal k : Finset (ℕ × ℕ)),
        Set.range (fun x : A.S (p.1 + 2) × B.S (p.2 + 2) => (⟨p, x⟩ : TT A B))
    have : Finite ↥U := by
      refine Set.Finite.to_subtype (Set.Finite.biUnion (Finset.finite_toSet _) fun p _ => ?_)
      have := hA (p.1 + 2); have := hB (p.2 + 2)
      exact Set.finite_range _
    refine Finite.Set.subset U (fun c (hc : c.1.1 + c.1.2 = k) => ?_)

    exact Set.mem_iUnion₂.mpr ⟨c.1, Finset.HasAntidiagonal.mem_antidiagonal.mpr hc, c.2, rfl⟩

lemma tensorC_isFin (A B : PermComplex.{0} G ℤ) (hA : A.IsFin) (hB : B.IsFin) :
    (tensorC A B).IsFin := fun n => finite_Pg A B hA hB n

lemma tensorC_bounded (A B : PermComplex.{0} G ℤ) {NA NB : ℕ} (hA : A.Bounded NA)
    (hB : B.Bounded NB) : (tensorC A B).Bounded (NA + NB) := fun n hn => by
  refine ⟨fun c => ?_⟩
  obtain ⟨⟨⟨i, j⟩, a, b⟩, hc⟩ := c
  match n, hc with
  | 0, hc => exact hc
  | 1, hc => exact hc
  | k + 2, hc =>
    change i + j = k at hc
    by_cases hi : NA ≤ i + 2
    · exact (hA (i + 2) hi).false a
    · exact (hB (j + 2) (by omega)).false b

lemma shiftC_isFin (C : PermComplex.{0} G ℤ) (hC : C.IsFin) : (shiftC C).IsFin := fun n => by
  match n with
  | 0 => exact inferInstanceAs (Finite PEmpty)
  | n + 1 => exact hC n

lemma shiftC_bounded (C : PermComplex.{0} G ℤ) {N : ℕ} (hC : C.Bounded N) :
    (shiftC C).Bounded (N + 1) := fun n hn => by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  exact hC m (by omega)

end CDCompact.Smith.PermComplex.Tensor
