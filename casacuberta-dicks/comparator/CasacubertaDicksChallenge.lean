/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Topology.CWComplex.Classical.Finite
import Mathlib.Topology.Homotopy.Contractible
import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

/-!
# Comparator challenge

The main theorem of `CasacubertaDicks`, written against Mathlib and TauCeti only. Every definition
below is a verbatim copy of the one used by the project (they belong to `CDCompact`, hence the
namespace); the comparator checks that the project's constants are the same, and that the project
proves the theorem with no axioms beyond `propext`, `Quot.sound`, `Classical.choice`.

`TauCeti.ClassificationStatement` is the classification of finite simple groups. It is the only
hypothesis.

A `G`-CW complex is a CW complex `C ⊆ X` (Mathlib's classical CW complexes), with any number of
cells, and an *admissible* action of `G` on the subtype `↥C`.
-/

open Set Topology Topology.RelCWComplex CategoryTheory

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

/-- An admissible action: each `g` acts continuously, carries every open `n`-cell onto an open
`n`-cell, and an element mapping an open cell to itself fixes it pointwise. -/
structure IsAdmissibleAction (G : Type*) [Group G] (C : Set X) [MulAction G C] [CWComplex C] :
    Prop where
  continuous_smul : ∀ g : G, Continuous fun x : C => g • x
  smul_openCell : ∀ (g : G) (n : ℕ) (i : cell C n), ∃ j : cell C n,
    ∀ x : C, (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n j
  fix_of_smul_openCell : ∀ (g : G) (n : ℕ) (i : cell C n) (x : C),
    (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n i → g • x = x

/-- The CW complex `C` has dimension at most `d`: there are no cells of dimension `> d`. -/
def DimLE (C : Set X) [CWComplex C] (d : ℕ) : Prop :=
  ∀ n, d < n → IsEmpty (cell C n)

/-- Some point of `C` is fixed by the whole group. -/
def HasFixedPoint (G : Type*) [Group G] (C : Set X) [MulAction G C] : Prop :=
  ∃ x : C, ∀ g : G, g • x = x

end CDCompact

namespace CasacubertaDicks

open CDCompact

/-- **The Casacuberta–Dicks conjecture.** Every admissible action of a finite group on a
contractible CW complex of dimension `≤ 2` has a fixed point. -/
theorem casacubertaDicks (hCFSG : TauCeti.ClassificationStatement.{0})
    (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
    [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C)
    (hdim : DimLE C 2) [ContractibleSpace C] : HasFixedPoint G C := by
  sorry

end CasacubertaDicks
