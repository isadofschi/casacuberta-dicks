/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/SuzukiBridge.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_1_b
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.ConjugateAction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingIntersections
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.theorem_5_3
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
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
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
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ULift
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
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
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
# From a strong-embedding complement to Suzuki's hypotheses

This file isolates the checked interface between the normal-complement output
of Theorem 6 and Peterfalvi's `HypothesisA`.  The difficult existence of the
complement remains separate; once its data are supplied, the coset-action and
parity fields are discharged here.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1

universe u

namespace IsStronglyEmbedded

/-- A normal complement to a distinct-conjugate intersection has even order:
the strongly embedded subgroup is even, while the complemented intersection
is odd. -/
public theorem normal_complement_even
    {X : Type u} [Group X] [Finite X] {M Q : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M) (htM : t ∉ M)
    (hQ : IsNormalComplementIn M (M ⊓ rightConjugate M t) Q) :
    Even (Nat.card Q) := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  have hQle : Q ≤ M := hQ.le_M
  have hDle : D ≤ M := by
    exact inf_le_left
  let QM : Subgroup M := Q.subgroupOf M
  let DM : Subgroup M := D.subgroupOf M
  have : QM.Normal := by
    simpa [QM] using hQ.normal_in_M
  have hdisjointM : Disjoint QM DM := by
    rw [Subgroup.disjoint_def]
    intro x hxQ hxD
    apply Subtype.ext
    exact (Subgroup.disjoint_def.mp hQ.disjoint_D) hxQ hxD
  have hsupM : QM ⊔ DM = ⊤ := by
    calc
      QM ⊔ DM = (Q ⊔ D).subgroupOf M := by
        simpa [QM, DM] using
          (Subgroup.subgroupOf_sup (A := Q) (A' := D) (B := M)
            hQle hDle).symm
      _ = M.subgroupOf M := by
        simpa [D] using congrArg (Subgroup.subgroupOf · M) hQ.sup_eq
      _ = ⊤ := Subgroup.subgroupOf_self M
  have hcomp : QM.IsComplement' DM :=
    isComplement'_of_disjoint_sup_eq_top_of_normal QM DM hdisjointM hsupM
  have hcard : Nat.card Q * Nat.card D = Nat.card M := by
    simpa [QM, DM, natCard_subgroupOf_eq Q M hQle,
      natCard_subgroupOf_eq D M hDle] using hcomp.card_mul_card
  have hprodEven : Even (Nat.card Q * Nat.card D) :=
    hcard.symm ▸ hM.card_even
  exact (Nat.even_mul.mp hprodEven).resolve_right
    (Nat.not_even_iff_odd.mpr (by
      simpa [D] using hM.inf_rightConjugate_card_odd htM))

/-- Normal-complement data for a distinct conjugate produce Peterfalvi's
standing hypothesis `(A1)` for the conjugate-coset action. -/
public theorem hypothesisA1_of_normal_complement
    {X : Type u} [Group X] [Finite X] {M Q : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (h2trans :
      MulAction.IsMultiplyPretransitive X (conjugateCosetSpace M) 2)
    (ht : IsInvolution t) (htM : t ∉ M)
    (hQ : IsNormalComplementIn M (M ⊓ rightConjugate M t) Q) :
    HypothesisA1 X (conjugateCosetSpace M)
      M (M ⊓ rightConjugate M t) Q t := by
  exact
    { two_transitive := h2trans
      point_stabilizer :=
        ⟨QuotientGroup.mk 1, (baseCoset_stabilizer M).symm⟩
      involution_t := ht
      t_not_mem_H := htM
      D_eq := rfl
      Q_le_H := hQ.le_M
      D_le_H := inf_le_left
      Q_normal_in_H := hQ.normal_in_M
      Q_disjoint_D := hQ.disjoint_D
      Q_sup_D := hQ.sup_eq
      Q_even := hM.normal_complement_even htM hQ
      D_odd := hM.inf_rightConjugate_card_odd htM }

/-- Adding faithfulness and ambient `2`-rank to the normal-complement data
produces the full hypothesis consumed by Suzuki recognition. -/
public theorem hypothesisA_of_normal_complement
    {X : Type u} [Group X] [Finite X] {M Q : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (h2trans :
      MulAction.IsMultiplyPretransitive X (conjugateCosetSpace M) 2)
    (hfaithful : FaithfulSMul X (conjugateCosetSpace M))
    (hrank : TwoRankAtLeastTwo X)
    (ht : IsInvolution t) (htM : t ∉ M)
    (hQ : IsNormalComplementIn M (M ⊓ rightConjugate M t) Q) :
    HypothesisA X (conjugateCosetSpace M)
      M (M ⊓ rightConjugate M t) Q t := by
  exact
    { A1 := hM.hypothesisA1_of_normal_complement
        h2trans ht htM hQ
      A2 := hfaithful
      A3 := hrank }

/-- The supplied complement is nilpotent by the checked Peterfalvi Section 1
theorem once the full Suzuki hypotheses have been assembled. -/
public theorem normal_complement_nilpotent
    {X : Type u} [Group X] [Finite X] {M Q : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (h2trans :
      MulAction.IsMultiplyPretransitive X (conjugateCosetSpace M) 2)
    (hfaithful : FaithfulSMul X (conjugateCosetSpace M))
    (hrank : TwoRankAtLeastTwo X)
    (ht : IsInvolution t) (htM : t ∉ M)
    (hQ : IsNormalComplementIn M (M ⊓ rightConjugate M t) Q) :
    Group.IsNilpotent Q := by
  exact PFchapter1section2.proposition_1_b_of_hA
    M (M ⊓ rightConjugate M t) Q t
    (hM.hypothesisA_of_normal_complement
      h2trans hfaithful hrank ht htM hQ)

end IsStronglyEmbedded
end CFSG.BenderSuzuki
