/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.Reorient
import CDCompact.OS.Defs
import CDCompact.OS.S1.Defs
import Mathlib.Topology.CWComplex.Classical.Finite

/-!
# Oliver–Segev §2: numbers of cells

Cells of a `G`-complex are permuted by `G` through `Smith.cellAction` (the cell onto which `g`
carries an open cell). Euler characteristics are cellular, i.e. alternating cell counts, and
the Euler characteristic of `X/G` is the alternating count of cell orbits (these are the cells
of `X/G`). For a subcomplex `X' ⊆ X` with index sets `I n`, `χ(X) - χ(X')` and
`χ(X/G) - χ(X'/G)` are counted directly on the cells outside `I`.

| [OS02] | here |
|---|---|
| Lemma 2.2 | `osLemma22` (`OS/S2/Lemma22.lean`) |
| Lemma 2.3 | `osLemma23` (`OS/S2/Lemma23.lean`) |
| Lemma 2.4 | `osLemma24` (`OS/S2/Lemma23.lean`; cellular form, via `cellsOff`) |

[OS02, Def. 2.1] defines `i_F(H)` only for `H ∈ F`; Lemma 2.3 is stated for `H ∈ F`. For
`H ∉ F` the right-hand side is `0` (no isotropy group is conjugate to `H`), while
`eulerIndex F H = 1/[N(H):H]` since `F_{>H} = ∅`.
-/

open Set Topology Topology.RelCWComplex MulAction

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G]

/-- `K` is conjugate to `H`. -/
def IsConjSubgroup (K H : Subgroup G) : Prop := ∃ g : G, K.map (MulAut.conj g).toMonoidHom = H

variable {C : Set X} [CWComplex C]

/-- `χ(X) - χ(X')`, counted on the cells outside the index sets `I n` of `X'`. -/
noncomputable def relCellEuler (I : ∀ n, Set (cell C n)) : ℤ :=
  ∑ᶠ n : ℕ, (-1) ^ n * (Nat.card {i : cell C n // i ∉ I n} : ℤ)

/-- The cellular Euler characteristic `χ(X)`. -/
noncomputable def cellEuler (C : Set X) [CWComplex C] : ℤ := relCellEuler (C := C) fun _ => ∅

variable [MulAction G C]

/-- The orbits of `n`-cells disjoint from `I n`. -/
def orbitsOff (hadm : IsAdmissibleAction G C) (I : ∀ n, Set (cell C n)) (n : ℕ) :=
  letI := Smith.cellAction hadm n
  {ω : orbitRel.Quotient G (cell C n) //
    ∀ i : cell C n, (Quotient.mk _ i : orbitRel.Quotient G (cell C n)) = ω → i ∉ I n}

/-- `χ(X/G) - χ(X'/G)`, counted on the orbits of cells outside `I`. -/
noncomputable def relOrbitEuler (hadm : IsAdmissibleAction G C) (I : ∀ n, Set (cell C n)) : ℤ :=
  ∑ᶠ n : ℕ, (-1) ^ n * (Nat.card (orbitsOff hadm I n) : ℤ)

/-- The cellular Euler characteristic `χ(X/G)` of the orbit space. -/
noncomputable def orbitEuler (hadm : IsAdmissibleAction G C) : ℤ :=
  relOrbitEuler hadm fun _ => ∅

/-- `c_n(H)`: the number of orbits of `n`-cells of type `G/H` (isotropy conjugate to `H`). -/
noncomputable def orbitTypeCount (hadm : IsAdmissibleAction G C) (H : Subgroup G) (n : ℕ) : ℕ :=
  letI := Smith.cellAction hadm n
  Nat.card {ω : orbitRel.Quotient G (cell C n) //
    ∃ i : cell C n, (Quotient.mk _ i : orbitRel.Quotient G (cell C n)) = ω ∧
      IsConjSubgroup (stabilizer G i) H}

/-- The index sets `{i | G_i ∉ 𝓗}`. The cells *outside* them are the cells of `X^𝓗` when `𝓗` is
upward closed in a family containing every isotropy group. -/
def cellsOff (hadm : IsAdmissibleAction G C) (𝓗 : Set (Subgroup G)) (n : ℕ) : Set (cell C n) :=
  letI := Smith.cellAction hadm n
  {i | stabilizer G i ∉ 𝓗}

end CDCompact
