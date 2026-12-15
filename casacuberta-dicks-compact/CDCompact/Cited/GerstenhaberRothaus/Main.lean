/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.GerstenhaberRothaus.Unitary
import CDCompact.Cited.GerstenhaberRothaus.Surjective
import CDCompact.Cited.GerstenhaberRothaus.TopDegree

/-!
# Gerstenhaber–Rothaus for `U(m)`: assembly

The system map `T = (w_i)_i : U(m)ⁿ → U(m)ⁿ` is onto on rational cohomology (`Surjective.lean`),
hence onto (top-degree theorem on the compact connected group manifold `U(m)ⁿ`), so `1 ∈ range T`.
-/

open scoped CDCompact.UInst CDCompact.GR.UInst

namespace CDCompact

/-- **Gerstenhaber–Rothaus for `U(m)`** ([GR]): a system of `n` equations in `n`
unknowns over `U(m)` whose exponent-sum matrix is nonsingular has a solution. -/
theorem gerstenhaberRothausU :
    ∀ (m n : ℕ) (w : Fin n → Monoid.Coprod (U m) (FreeGroup (Fin n))),
      (Matrix.of fun i j => (exponentSum (w i) j : ℚ)).det ≠ 0 →
      ∃ x : Fin n → U m, ∀ i, evalWord x (w i) = 1 := by
  intro m n w hdet
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact ⟨fun i => i.elim0, fun i => i.elim0⟩
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · haveI := GR.subsingleton_U0
    exact ⟨fun _ => 1, fun i => Subsingleton.elim _ _⟩
  haveI : Nontrivial (U m) := GR.nontrivial_U hm
  haveI : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  have hdet' : (Matrix.of fun i j => (GR.exponentSum' (w i) j : ℚ)).det ≠ 0 := hdet
  have hf : ∀ d, 0 < d → Function.Surjective (GR.pb (TopCat.ofHom (GR.systemMap w)) d) :=
    fun d hd => GR.surjective_pb_systemMap (G := U m) (GR.finiteTypeQ_U m) w hdet' hd
  have hsurj := GR.surjective_of_surjective_pb_top (K := Fin n → U m)
    (E := UPiModel n m) (N := Module.finrank ℝ (UPiModel n m)) rfl (GR.systemMap w)
    hf
  obtain ⟨x, hx⟩ := hsurj (fun _ => 1)
  refine ⟨x, fun i => ?_⟩
  have := congrFun hx i
  exact this

end CDCompact
