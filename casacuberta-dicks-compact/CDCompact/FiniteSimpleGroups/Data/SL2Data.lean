/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.OSListData
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.FiniteSimpleGroups.Data.Groups

/-!
# Group data for `Ĝ = SL₂(q)` over `G = PSL₂(q)`, `q ≡ 5 mod 8` ([PSC25, §3, Prop. 4.1])

For Theorem C one lets `Ĝ = SL₂(q)` act on `X₁^{OS}(G)` through `π : Ĝ ↠ G`. The stabilizers are
the preimages `H.comap π` of those of `G` (`PSL2OddData`). `SL2Data D` records, over a given
`D : PSL2OddData G p q`:

* `π` surjective with kernel `⟨z⟩`, `z` of order `2` and the **unique** involution of `Ĝ`;
* `2D_{q+1}`: the preimage of `D.Dp` (a dihedral group of order `q + 1` with odd `(q + 1)/2`) is
  `Cp ∪ {elements of order 4}`, with `Cp` of order `q + 1` (the preimage of the rotation subgroup,
  the non-split torus; [PSC25, proof of Prop. 4.1 (iv)]).

The orders of the preimages (`|H.comap π| = 2|H|`) and the fact that the preimage of an involution
has order `4` ([PSC25, Prop. 4.1 (iii)]) are derived (`CD/Representations/SuitableRepC.lean`).

`sl2DataExt` (`SL2/Data/Main.lean`): for every `Ĝ ≅ SL₂(pᵏ)`, `G ≅ PSL₂(pᵏ)`, `pᵏ ≡ 5 mod 8`,
`pᵏ > 5`, and every `D : PSL2OddData G p pᵏ` such data exist. True: `π` = composite of the
isomorphisms with the projection; `z = −1`; `g² = 1` in `SL₂(q)`, `q` odd, forces `g = ±1`; every
subgroup of `PSL₂(q)` of order `q + 1` (`q ≡ 5 mod 8`) is dihedral (Dickson: no Borel, `A₄`,
`S₄`, `A₅` or subfield subgroup has that order), and the preimage of its rotation subgroup is
cyclic of order `q + 1`, while every other element maps to an involution and so has square `−1`.
-/

namespace CDCompact.OSExamples

/-- **Lift of `PSL2OddData` to `Ĝ = SL₂(q)`** (`q ≡ 5 mod 8`; [PSC25, §3, Prop. 4.1]). -/
structure SL2Data (Ĝ : Type) [Group Ĝ] {G : Type} [Group G] {p q : ℕ} (D : PSL2OddData G p q) where
  π : Ĝ →* G
  surj : Function.Surjective π
  z : Ĝ
  order_z : orderOf z = 2
  ker_eq : π.ker = Subgroup.zpowers z
  /-- `z = −1` is the unique involution of `SL₂(q)` -/
  inv_unique : ∀ g : Ĝ, orderOf g = 2 → g = z
  /-- the non-split torus inside `2D_{q+1}` -/
  Cp : Subgroup Ĝ
  Cp_le : Cp ≤ D.Dp.comap π
  card_Cp : Nat.card Cp = q + 1
  /-- the non-split torus is cyclic -/
  Cp_cyclic : IsCyclic Cp
  /-- the elements of `2D_{q+1}` off the torus have order `4` -/
  Dp_four : ∀ g ∈ D.Dp.comap π, g ∉ Cp → orderOf g = 4

end CDCompact.OSExamples
