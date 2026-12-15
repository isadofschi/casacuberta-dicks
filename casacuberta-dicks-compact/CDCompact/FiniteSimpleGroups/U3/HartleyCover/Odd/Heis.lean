/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.HeisNonab

/-!
# (N) for `p = 3`, non-diagonal case

`listed_threeCycle` (used in `listed_threeCase`, `Odd/Main.lean`): `Ẽ ≤ g m3t g⁻¹` with a
non-diagonal `x₀ ∈ Ẽ`. The frame vector `w = g R e₀` gives the cyclic triple `w, x₀ w, x₀² w`
(`exists_trip`). If `Ẽ` centralizes `x₀`, `listed_of_centralizes` (M1/M2/M3); otherwise some `y ∈ Ẽ`
has `y x₀ = ζ x₀ y`, `ζ ≠ 1`, and `listed_of_heis` (M4E, `f = 1`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hF hk in
/-- **(N-c)**: `Ẽ` lies in `g m3t g⁻¹` and some element of `Ẽ` has a nontrivial frame permutation
(a 3-cycle); then `N(E)` is listed (abelian `Ẽ` gives `M3`, Heisenberg `Ẽ` gives `M4E`). -/
theorem listed_threeCycle (E : Subgroup (PSUJ K 2 k)) (g : SUJ K 2 k) (hEA : IsElemAbelian 3 E)
    (hE : E ≠ ⊥) (hm : ∀ x, proj K 2 k x ∈ E → g⁻¹ * x * g ∈ m3t K k hF)
    (hnd : ∃ x, proj K 2 k x ∈ E ∧ g⁻¹ * x * g ∉ d3t K k hF) :
    Listed hF hk (Subgroup.normalizer (E : Set (PSUJ K 2 k))) := by
  obtain ⟨x₀, hx₀, hnd⟩ := hnd
  obtain ⟨h00, h01, h02, h3⟩ := exists_trip hF hk hEA hx₀ hm hnd
  by_cases hc : ∀ y, proj K 2 k y ∈ E → mx y * mx x₀ = mx x₀ * mx y
  · exact listed_of_centralizes hF hk hE h00 h01 h02 h3 hc
  · push Not at hc
    obtain ⟨y, hy, hny⟩ := hc
    exact listed_of_heis hF hk hEA hx₀ hy h00 h01 h02 h3 hny

end CDCompact.HartleyCover
