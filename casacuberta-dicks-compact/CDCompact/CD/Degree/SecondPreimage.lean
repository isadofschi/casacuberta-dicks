/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Manifold.Degree.Clauses

/-!
# [SC25, Thm. 11.1]: the second preimage of a degree-`0` map

The abstract manifold-theoretic core of [SC25, Thm. 11.1] (`goodRepresentationCore`): if a smooth
map `f : M → N` of degree `0` has a regular point `x`, then `f x` has a second preimage.

## Source

The manifold-theoretic step of [SC25, Thm. 11.1].
-/

open scoped Manifold ContDiff
open TauCeti TauCeti.Manifold.Orientation

namespace CDCompact

/-- **[SC25, Thm. 11.1], abstract core.** Let `f : M → N` be a smooth map of degree `0` (`M`
compact,
`N` connected, both boundaryless of the same dimension `n`, with orientations indexed by `Fin n`).
If `x` is a regular point of `f`, then there is `x' ≠ x` with `f x' = f x`. Proof: otherwise
`f⁻¹ {f x} = {x}`, so `f x` is a regular value, and `deg f = orientationSign … x = ±1` by
`Degree.degreeRegularValue`, contradicting `deg f = 0`. -/
theorem secondPreimageOfDegreeZero :
    ∀ (n : ℕ)
      (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      (M : Type) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
      [CompactSpace M] [BoundarylessManifold I M]
      (E' : Type) [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
      (H' : Type) [TopologicalSpace H'] (J : ModelWithCorners ℝ E' H')
      (N : Type) [TopologicalSpace N] [ChartedSpace H' N] [IsManifold J ∞ N] [T2Space N]
      [ConnectedSpace N] [BoundarylessManifold J N],
      Module.finrank ℝ E = n → Module.finrank ℝ E' = n →
      ∀ (o : Manifold.Orientation I M (Fin n)) (o' : Manifold.Orientation J N (Fin n))
        (f : M → N),
        ContMDiff I J ∞ f → mappingDegree o o' f = 0 →
        ∀ x, IsRegularPoint I J f x → ∃ x', x' ≠ x ∧ f x' = f x := by
  intro n E _ _ _ H _ I M _ _ _ _ _ _ E' _ _ _ H' _ J N _ _ _ _ _ _ hE hE' o o' f hf hdeg x hx
  by_contra hne
  push_neg at hne
  have hfib : f ⁻¹' {f x} = {x} := by
    ext z
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    exact ⟨fun hz => by_contra fun hzx => hne z hzx hz, fun hz => hz ▸ rfl⟩
  have hreg : IsRegularValue I J f (f x) := by
    intro z hz
    have : z = x := by
      have : z ∈ f ⁻¹' {f x} := hz
      rw [hfib] at this; exact this
    exact this ▸ hx
  have h1 := Degree.degreeRegularValue n E H I M E' H' J N hE hE' o o' f hf (f x) hreg
  rw [hdeg, degreeAtRegularValue, hfib, finsum_mem_singleton] at h1
  rcases Manifold.Orientation.orientationSign_eq_one_or_eq_neg_one_of_isRegularPoint
    (o := o) (o' := o') hx with h2 | h2 <;> rw [h2] at h1 <;> omega

end CDCompact
