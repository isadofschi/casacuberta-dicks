/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/DGroupQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

/-!
# D-group quotient vocabulary (`IsDGroupQuotient`, odd `PSL₂`/`PGL₂` iso)

The quotient clause of the paper's `D`-group definition (GW Part I, p. 118)
and its `PSL₂`/`PGL₂`-isomorphism vocabulary, moved DOWN from the
`GorensteinWalter.GW1965` wrapper so that the per-theorem GW1965-cleanup
modules can state their theorems without importing the wrapper (no landing
import cycle).

namespace CFSG
end CFSG
open CFSG
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- `H ≅ PSL₂(K)` with `|K|` an odd prime power, for the explicit field `K`.
This is the paper's "isomorphic to `PSL(2,q)`, `q` odd" with `q = |K|`
(e.g. Prop 9, p. 219).  The existential form is `IsIsoToPSL2OddExists`. -/
@[expose] public def IsIsoToPSL2Odd (K : Type u) [Field K] [Finite K]
    {G : Type u} [Group G] [Finite G] (H : Subgroup G) : Prop :=
  IsOddPrimePower (Nat.card K) ∧ Nonempty (H ≃* PSL2 K)

/-- `H ≅ PSL(2,q)` with `q` an odd prime power: there is a finite field `K`
whose cardinality is an odd prime power and an isomorphism `H ≅ PSL₂(K)`.
The field is an explicit parameter of `IsIsoToPSL2Odd` (a `∃`-binder over a
`Field` instance makes the witness construction time out at `whnf`); the
statement-level quantification is packaged here. -/
@[expose] public def IsIsoToPSL2OddExists {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) : Prop :=
  ∃ (K : Type u) (instK : Field K) (_ : Finite K),
    letI : Field K := instK
    IsIsoToPSL2Odd K H

/-- `H ≅ PGL₂(K)` with `|K|` an odd prime power, for the explicit field `K`:
the `PGL(2,q)` analogue of `IsIsoToPSL2Odd`.  The existential form is
`IsIsoToPGL2OddExists`. -/
@[expose] public def IsIsoToPGL2Odd (K : Type u) [Field K] [Finite K]
    {G : Type u} [Group G] [Finite G] (H : Subgroup G) : Prop :=
  IsOddPrimePower (Nat.card K) ∧ Nonempty (H ≃* PGL2 K)

/-- `H ≅ PGL(2,q)` with `q` an odd prime power: the existential form of
`IsIsoToPGL2Odd`. -/
@[expose] public def IsIsoToPGL2OddExists {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) : Prop :=
  ∃ (K : Type u) (instK : Field K) (_ : Finite K),
    letI : Field K := instK
    IsIsoToPGL2Odd K H

/-- The quotient clause of the paper's `D`-group definition (Part I, p. 118):
`G/O(G)` is isomorphic to `A₇` or to a subgroup of `PΓL(2,q)` containing
`PSL(2,q)`, `q` odd.  The repository vocabulary has no `PΓL(2,q)`; the
`PSL(2,q)`/`PGL(2,q)` normal-subgroup clause of `IsDGroup` is used instead.
This is the paper's condition (ii) alone — unlike `IsDGroup` it does not
include the `2`-group quotient case, so e.g. a dihedral `2`-group is not a
"`D`-group" here.

**Deviations from the paper's clause (recorded per the translation review
`node_graph/review-gw1965-lean.md`):** (1) the `Odd L.index` hypothesis is
added — the paper's clause has no parity condition on the subgroup; (2) the
`PΓL(2,q)`-embeddability ("containing `PSL(2,q)`, but not `PGL(2,q)`") is
not expressible in the repository vocabulary and is dropped; (3) the
`PGL(2,q)`-isomorphic alternative is added as a substitute.  The drift is
inert in every application here (dihedral-Sylow + `O(G) = 1` + `C_G(H) = 1`
context), but the statement is strictly weaker than the paper's clause in
isolation. -/
@[expose] public def IsDGroupQuotient (G : Type u) [Group G] [Finite G] : Prop :=
  Nonempty (G ⧸ pPrimeCore 2 G ≃* alternatingGroup (Fin 7)) ∨
    ∃ L : Subgroup (G ⧸ pPrimeCore 2 G),
      L.Normal ∧ Odd L.index ∧
        (IsIsoToPSL2OddExists (G := G ⧸ pPrimeCore 2 G) L ∨
          IsIsoToPGL2OddExists (G := G ⧸ pPrimeCore 2 G) L)

end CFSG.GorensteinWalter
