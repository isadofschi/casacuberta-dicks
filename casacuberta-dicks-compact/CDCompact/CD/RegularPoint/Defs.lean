/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.Defs
import CDCompact.CD.Dimension.Defs
import CDCompact.Shared.Geometry.Manifold.Degree.Statement

/-!
# The differential of `W̄` at `𝟙̄` ([SC25, §9]): definitions

The results are proved in `CD/RegularPoint/`, for general Brown data, with the Oliver–Segev-specific
input stripped out. For each group they are applied to `XOS_k(G)` and the
representation of [SC25, Prop. 7.10].

| [SC25] | theorem | what is general |
|---|---|---|
| Lemma 9.1 | `linearCombinationFixedPoints`, `fixedPointDecomposition` | edges, not representatives |
| Prop. 9.2 (k = 0) | `IsGGraph.Choices.regularPointOfSteps` | any closed edge word with a fixed-point combination |
| Prop. 9.3 | `regularPointWW` | any `x_j ∈ ⟪w⟫[N, N]` |
| Cor. 9.4 | `regularPointWWbar` | descent along the submersion `M → M̄` |

**Not generalized.** In [SC25, Prop. 9.2] the case `k > 0` uses the special free edges `η'ᵢ` of
`XOS_k(G)`. Several free orbits of 2-cells are handled by `LinCombMulti.lean` and
`RegularPointMulti.lean`.

## Source

[SC25, §9]. The main theorem uses the general forms of `RegularPoint/LinCombMulti.lean` and
`RegularPoint/RegularPointMulti.lean`, which replace [SC25, Lemma 9.1, Props. 9.2–9.3] and
[PSC25, Lemmas 6.1, 6.3].
-/

namespace CDCompact.Comb

noncomputable section

variable {G : Type} [Group G]

/-- The norm element `N(H) = ∑_{h ∈ H} h ∈ ℤ[G]`. -/
def normElt (H : Subgroup G) : MonoidAlgebra ℤ G := ∑ᶠ h : H, MonoidAlgebra.of ℤ G h

/-- The sign `ε` of a step `(e, b)` of an attaching walk: `+1` forwards, `-1` backwards. -/
def stepSign (b : Bool) : ℤ := if b then 1 else -1

end

end CDCompact.Comb
