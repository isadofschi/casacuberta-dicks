/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Theorem6.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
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
# The normal-complement core of Theorem 6

The source proof chooses a subgroup `W` normal in `M`, minimal subject to
`W ⊔ D = M`, and then spends Sections 9--11 proving `W ⊓ D = ⊥`.  This
file records that decomposition explicitly: the minimal supplement exists by
finiteness, and disjointness of every such minimal supplement is exactly the
remaining hard input needed for a normal complement.
-/

noncomputable section

namespace CFSG.BenderSuzuki

universe u

/-- `W` is a subgroup of `M`, normal in `M`, whose join with `D` is all of
`M`. -/
public structure IsNormalSupplement {X : Type u} [Group X]
    (M D W : Subgroup X) : Prop where
  le_M : W ≤ M
  normal_in_M : (W.subgroupOf M).Normal
  sup_eq : W ⊔ D = M

/-- `W` is inclusion-minimal among normal supplements of `D` in `M`. -/
public def IsMinimalNormalSupplement {X : Type u} [Group X]
    (M D W : Subgroup X) : Prop :=
  Minimal (IsNormalSupplement M D) W

namespace IsMinimalNormalSupplement

/-- The supplement fields carried by a minimal normal supplement. -/
public theorem prop
    {X : Type u} [Group X] {M D W : Subgroup X}
    (hW : IsMinimalNormalSupplement M D W) :
    IsNormalSupplement M D W := by
  exact hW.1

/-- Minimality of a normal supplement is available as an explicit
order-theoretic eliminator to downstream Section 9 modules. -/
public theorem eq_of_le
    {X : Type u} [Group X] {M D W Q : Subgroup X}
    (hW : IsMinimalNormalSupplement M D W)
    (hQ : IsNormalSupplement M D Q)
    (hQW : Q ≤ W) :
    Q = W := by
  exact le_antisymm hQW (hW.2 hQ hQW)

end IsMinimalNormalSupplement

/-- `Q` is a normal complement to `D` inside `M`. -/
public structure IsNormalComplementIn {X : Type u} [Group X]
    (M D Q : Subgroup X) : Prop extends IsNormalSupplement M D Q where
  disjoint_D : Disjoint Q D

/-- Every subgroup `D ≤ M` has an inclusion-minimal normal supplement in
the finite ambient group. -/
public theorem exists_isMinimalNormalSupplement
    {X : Type u} [Group X] [Finite X] {M D : Subgroup X}
    (hDle : D ≤ M) :
    ∃ W : Subgroup X, IsMinimalNormalSupplement M D W := by
  classical
  have hM : IsNormalSupplement M D M := by
    refine ⟨le_rfl, ?_, sup_eq_left.mpr hDle⟩
    rw [Subgroup.subgroupOf_self]
    infer_instance
  obtain ⟨W, _, hWmin⟩ :=
    Finite.exists_le_minimal (p := IsNormalSupplement M D) hM
  exact ⟨W, hWmin⟩

/-- Every normal supplement contains an inclusion-minimal normal supplement.
This is the change-of-choice form used in Lemma 9.7. -/
public theorem exists_isMinimalNormalSupplement_le
    {X : Type u} [Group X] [Finite X] {M D Q : Subgroup X}
    (hQ : IsNormalSupplement M D Q) :
    ∃ W : Subgroup X, W ≤ Q ∧ IsMinimalNormalSupplement M D W := by
  classical
  obtain ⟨W, hWQ, hWmin⟩ :=
    Finite.exists_le_minimal (p := IsNormalSupplement M D) hQ
  exact ⟨W, hWQ, hWmin⟩

/-- To obtain a normal complement, it is enough to prove that every minimal
normal supplement is disjoint from `D`. -/
public theorem exists_isNormalComplementIn_of_minimal_disjoint
    {X : Type u} [Group X] [Finite X] {M D : Subgroup X}
    (hDle : D ≤ M)
    (hcore : ∀ {W : Subgroup X},
      IsMinimalNormalSupplement M D W → Disjoint W D) :
    ∃ Q : Subgroup X, IsNormalComplementIn M D Q := by
  obtain ⟨Q, hQmin⟩ := exists_isMinimalNormalSupplement hDle
  exact ⟨Q,
    { le_M := hQmin.prop.le_M
      normal_in_M := hQmin.prop.normal_in_M
      sup_eq := hQmin.prop.sup_eq
      disjoint_D := hcore hQmin }⟩

end CFSG.BenderSuzuki
