/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BaerSuzuki/FinalTheorem.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import Mathlib.Tactic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.PStability
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.PStabilityReduction
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.BaerCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Baer–Suzuki theorem

This file pins the target statement of the Baer–Suzuki theorem in the exact
shape needed by Glauberman, *A Characteristic Subgroup of a p-Stable Group*,
Lemma 6.1 (see `refs/glauberman-p-stable.tex` L1599–L1613, and the pinned
statement `Glauberman.Lemma6_1.lemma6_1`):

> **Theorem (Baer–Suzuki).**  Let `x` be a `p`-element of a finite group `G`.
> If `x` and every conjugate `g * x * g⁻¹` generate a `p`-subgroup of `G`,
> then `x ∈ O_p(G)`.

Sources: R. Baer, *Engelsche Elemente Noetherscher Gruppen*, Math. Ann. 133
(1957), 256–270 (case `p = 2`; local copy `books/baer-engelsche.pdf` —
Satz L/R and Satz N give the Engel route: a finite group generated by its
Engel elements is nilpotent); M. Suzuki, *Finite groups in which the
centralizer of any element of order 2 is 2-closed*, Ann. of Math. (2) 82
(1965), 191–212 (general `p`).  Elementary proofs: Alperin–Lyons, *On
conjugacy classes of p-elements*, J. Algebra 19 (1971), 536–537; Huppert–
Blackburn, *Finite Groups III*, p. 298.  Suzuki's 1961 construction of the
weakly closed subgroup used in the proof is in *Finite groups with nilpotent
centralizers*, Trans. Amer. Math. Soc. 99 (1961), 425–470, Prop. 2
(local copies `books/suzuki-centralizer.pdf` and `books/suzuki-nilpotent.pdf`).

The classical conclusion is that the normal closure `⟨x^G⟩` is itself a
`p`-subgroup; the statement below is the equivalent `O_p`-membership form
that `Glauberman.Lemma6_1` consumes.  The `p`-element hypothesis is included
explicitly to match the pinned lemma; it is in fact derivable from the pair
hypothesis by taking `g = 1`.

## Proof route (minimal counterexample)

1. Reduce to `G = ⟨x^G⟩`: if the normal closure `X = ⟨x^G⟩` were not a
   `p`-group, choose `G` minimal with `X` not a `p`-group; the pair
   hypothesis passes to proper quotients, so `X/N` is a `p`-group for every
   minimal normal subgroup `N` of `X`.
2. Structure of the counterexample (Guralnick–Robinson, *Normal p-subgroups
   of finite groups*, J. London Math. Soc. (2) 8 (1974); Aschbacher, *Finite
   Group Theory*, §31): `G` has a unique minimal normal subgroup
   `M = S₁ × ⋯ × Sₙ` with the `Sᵢ` nonabelian simple, and `G/M` is a
   `p`-group.  Conjugation by `x` permutes the factors in cycles of
   `p`-power length.
3. Contradiction: choose a nontrivial `s ∈ S₁`; combining a conjugate of `s`
   lying in a different `x`-orbit factor with an appropriate conjugate of
   `x` produces a subgroup containing `s` and an element outside `M`, whose
   image in `G/M` is a nontrivial `q`-element for a prime `q ≠ p` — or
   directly a subgroup not of `p`-power order — contradicting the pair
   hypothesis.

The exact core lemmas will be extracted as helpers and recorded in
`tasks/baer-suzuki.md`.

## State

Proved by reduction to the repository's Alperin--Lyons theorem and wired into
`Glauberman.Lemma6_1`.
-/

namespace CFSG.BaerSuzuki

/-- **Baer–Suzuki theorem** (O_p form, as consumed by Glauberman Lemma 6.1).

If `x` is a `p`-element of the finite group `G` and, for every `g ∈ G`, the
subgroup generated by `x` and its conjugate `g * x * g⁻¹` is a `p`-group,
then `x ∈ O_p(G)` (`pCore p G`). -/
public theorem baer_suzuki {p : ℕ} [Fact p.Prime] {G : Type*} [Group G] [Finite G]
    (x : G) (hx : IsPGroup p (Subgroup.zpowers x))
    (hall : ∀ g : G, IsPGroup p (Subgroup.closure ({x, g * x * g⁻¹} : Set G))) :
    x ∈ pCore p G := by
  have hx_p : IsPElement (p := p) x := by
    rcases IsPGroup.iff_card.mp hx with ⟨n, hn⟩
    rw [Nat.card_zpowers] at hn
    exact ⟨n, hn⟩
  refine BenderSuzuki.gorenstein_3_8_2_conjugacy_class_le_pCore hx_p ?_ x ?_
  · intro y hy
    rcases hy with ⟨g, rfl⟩
    exact hall g
  · exact ⟨1, by simp⟩

end CFSG.BaerSuzuki
