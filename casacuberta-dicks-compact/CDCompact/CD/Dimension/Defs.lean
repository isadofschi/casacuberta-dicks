/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Lie.DefsCentralizer

/-!
# The dimension of the moduli ([SC25, §8]): definitions

Character sums over acyclic combinatorial `G`-complexes `Comb.CombComplex` (acyclic = augmented
cellular chains over `ℤ` exact), with orbit representatives taken as `Quotient.out` of Mathlib's
orbit spaces. Stabilizers of different representatives are conjugate, and every quantity below is
conjugation invariant. The results are proved in `CD/Dimension/`.

| [SC25] | theorem | shape |
|---|---|---|
| Lemma 8.1 (Piterman) | `pitermanIdentity` | one class function `f` (the paper: `f = φ ψ̄`) |
| Cor. 8.2 | `fixedDimAlternating`, `centralizerDimAlternating` | general: any representation; any Lie group |
| Prop. 8.3 | `dimModuliGauge`, `dimModuliGeneric` | `dim M − dim ℋ` for any acyclic complex and any `ρ₀` |

**Cor. 8.2 for any Lie group.** [SC25] applies Lemma 8.1 with `φ = ψ = χ_ρ` and Lemma 7.5
(`dim C_{U(n)}(ρ(H)) = ⟨χ, χ⟩_H`). Applied instead to the character of `Ad ∘ ρ₀`, which on `H`
averages to `dim 𝔤^H`, and combined with Bourbaki (`lieAlgebraOfCentralizer`,
`dim C_𝔾(ρ₀(H)) = dim 𝔤^H`), the same alternating sum vanishes for **every** Lie group `𝔾`. That is
`centralizerDimAlternating`. It makes Lemma 7.5 unnecessary for the dimension count; 7.5 is still
proved, as `dimCommutant`.

## Source

[SC25, §8]. Lemma 8.1 is due to K. I. Piterman (as credited in [SC25]). The Lean statements of
Cor. 8.2 and Prop. 8.3 hold for any acyclic complex and any Lie group. In particular 2-cells need
not be free: in [PSC25, §5] the 2-cell stabilizers are `Z(Ĝ)`.
-/

namespace CDCompact.Comb

noncomputable section

variable {G : Type} [Group G]

/-- The average `|H|⁻¹ ∑_{h ∈ H} f(h)` of a function over a (finite) subgroup. -/
def avgOn (H : Subgroup G) (f : G → ℂ) : ℂ := (Nat.card H : ℂ)⁻¹ * ∑ᶠ h : H, f h

/-- The fixed vectors `V^H` of a subgroup under a representation. -/
def fixedSub {k V : Type} [CommRing k] [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) (H : Subgroup G) : Submodule k V :=
  ⨅ h : H, LinearMap.ker (ρ h - LinearMap.id)

end

end CDCompact.Comb
