/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.PermComplexBasic

/-!
# Chain-level `(G, F)`-complexes

The carrier for the chain-level forms of [OS02, §0–§1] is `Smith.PermComplex.{0} G ℤ`. Indexing is
shifted by two: `S 0` is empty, `S 1` is the augmentation point, `S (n + 2)` are the `n`-cells.
`C.FixOf H` is the `H`-fixed subcomplex, and `C.FixExact H` says that it is acyclic (exactness of
the augmented complex, so in particular it is nonempty).

* `IsAug`, `DimLE`, `IsFin`, `GraphLike`, `mem_fixOf_iff_le` (generic) are in
  `Shared/AlgebraicTopology/Smith/PermComplexBasic.lean`.
* `IsFCx F`: every cell has isotropy in `F` (a `(G, F)`-complex).
* `HUniv F`: an H-universal `(G, F)`-complex: `IsFCx F` and `X^H` acyclic for every `H ∈ F`.
* `InUPerm G F`: the chain-level form of OS's class `𝒰`: a finite, augmented, graph-like,
  `2`-dimensional H-universal `(G, F)`-complex exists.
-/

open Finsupp MulAction

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ)

/-- A `(G, F)`-complex: every cell has isotropy in `F`. -/
def IsFCx (F : Set (Subgroup G)) : Prop :=
  ∀ n (s : C.S (n + 2)), stabilizer G s ∈ F

/-- An H-universal `(G, F)`-complex (chain level). -/
def HUniv (F : Set (Subgroup G)) : Prop :=
  C.IsFCx F ∧ ∀ H ∈ F, C.FixExact (H : Set G)

variable {C}

lemma HUniv.isFCx {F : Set (Subgroup G)} (h : C.HUniv F) : C.IsFCx F := h.1

lemma HUniv.fixExact {F : Set (Subgroup G)} (h : C.HUniv F) {H : Subgroup G} (hH : H ∈ F) :
    C.FixExact (H : Set G) := h.2 H hH

end CDCompact.Smith.PermComplex

namespace CDCompact.OSChain

open Smith

/-- **Chain-level class `𝒰`.** A finite, augmented, graph-like, `2`-dimensional H-universal
`(G, F)`-complex exists. -/
def InUPerm (G : Type) [Group G] (F : Set (Subgroup G)) : Prop :=
  ∃ C : PermComplex.{0} G ℤ, C.IsAug ∧ C.IsFin ∧ C.GraphLike ∧ C.DimLE 2 ∧ C.HUniv F

/-- `H` is a maximal member of `F`. -/
def IsMaxIn {G : Type} [Group G] (F : Set (Subgroup G)) (H : Subgroup G) : Prop :=
  H ∈ F ∧ ∀ K ∈ F, H ≤ K → K = H

end CDCompact.OSChain
