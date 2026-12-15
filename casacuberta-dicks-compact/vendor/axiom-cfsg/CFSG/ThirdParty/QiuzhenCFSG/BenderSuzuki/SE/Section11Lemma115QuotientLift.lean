/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section11Lemma115QuotientLift.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.ConjugateAction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Lemma83
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.PermutationQuotient
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma101
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma115Kernel
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma115QuotientCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma115QuotientMembership
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingFusion
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Section 11, Lemma 11.5: the quotient Sylow lift

This module specializes the generic quotient-lift algebra to the faithful
rank-one quotient from Lemma 10.3.  The package stops at the structural facts
used by Lemma 11.5 and does not include any later conclusion about `B` or
`B₁`.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1
open scoped Pointwise

universe u

/-- The image of `tu` in the faithful quotient inverts under `u`. -/
public theorem lemma115_qbar_inverted
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (d83 : Lemma83Data M t)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (d103 : Lemma103Conclusion M d.choice.P d83.u) :
    ∀ q : lemma103NBar M d.choice.P, q ∈ d103.Qbar →
      rightConjugateElem q d103.uBar = q⁻¹ := by
  classical
  let P : Subgroup X := d.choice.P
  let Nstar : Subgroup X := lemma103NStar P
  let core : Subgroup Nstar := lemma103NZeroStar M P
  let Nbar := Nstar ⧸ core
  let Omega : Type u := lemma103OmegaP M P
  let : Finite Omega := by
    dsimp [Omega, lemma103OmegaP]
    infer_instance
  let : MulAction Nstar Omega := lemma103NormalizerAction M P
  let hcoreNormal : (pointStabilizerCore Nstar Omega).Normal :=
    pointStabilizerCore_normal
  let : (pointStabilizerCore Nstar Omega).Normal := hcoreNormal
  let : core.Normal := by
    dsimp [core, Nstar, P]
    infer_instance
  let : MulAction Nbar Omega := lemma103QuotientAction M P
  let : FaithfulSMul Nbar Omega := lemma103QuotientAction_faithful M P
  let alpha : Omega :=
    ⟨QuotientGroup.mk 1,
      theorem4b_baseCoset_mem_fixedPoints
        (d.choice.P_le_V.trans (inf_le_left.trans inf_le_left))⟩
  have huBaseAmbient : d83.u •
      (QuotientGroup.mk 1 : conjugateCosetSpace M) =
        QuotientGroup.mk 1 := by
    apply MulAction.mem_stabilizer_iff.mp
    simpa [baseCoset_stabilizer] using d83.u_mem_M
  have huAlpha : d103.uBar • alpha = alpha := by
    have hrepresentative : d103.uBar • alpha = d103.uStar • alpha := by
      rw [d103.uBar_eq]
      have hmk := @pointStabilizerCoreQuotientAction_mk_smul
        Nstar Omega _ (lemma103NormalizerAction M P) hcoreNormal
        d103.uStar alpha
      change @SMul.smul Nbar Omega
          (@pointStabilizerCoreQuotientAction Nstar Omega _
            (lemma103NormalizerAction M P) hcoreNormal).toSMul
          (QuotientGroup.mk d103.uStar) alpha = d103.uStar • alpha
      exact hmk
    rw [hrepresentative]
    apply Subtype.ext
    change (d103.uStar : X) • alpha.val = alpha.val
    rw [d103.uStar_eq]
    simpa [alpha] using huBaseAmbient
  obtain ⟨gamma, hgamma, hgammaUnique⟩ :=
    hM.involution_fixed_coset_unique d83.u_involution
  have huBaseUnique : ∀ omega : conjugateCosetSpace M,
      d83.u • omega = omega → omega = QuotientGroup.mk 1 := by
    intro omega homega
    exact (hgammaUnique omega homega).trans
      (hgammaUnique (QuotientGroup.mk 1) huBaseAmbient).symm
  have huUnique : ∀ omega : Omega,
      d103.uBar • omega = omega → omega = alpha := by
    intro omega homega
    have hrepresentative : d103.uBar • omega = d103.uStar • omega := by
      rw [d103.uBar_eq]
      have hmk := @pointStabilizerCoreQuotientAction_mk_smul
        Nstar Omega _ (lemma103NormalizerAction M P) hcoreNormal
        d103.uStar omega
      change @SMul.smul Nbar Omega
          (@pointStabilizerCoreQuotientAction Nstar Omega _
            (lemma103NormalizerAction M P) hcoreNormal).toSMul
          (QuotientGroup.mk d103.uStar) omega = d103.uStar • omega
      exact hmk
    have homegaStar : d103.uStar • omega = omega :=
      hrepresentative.symm.trans homega
    have hval := congrArg Subtype.val homegaStar
    change (d103.uStar : X) • omega.val = omega.val at hval
    rw [d103.uStar_eq] at hval
    apply Subtype.ext
    exact huBaseUnique omega.val hval
  let : Fact d103.q.Prime := ⟨d103.q_prime⟩
  let : IsElementaryAbelian d103.q d103.Qbar :=
    d103.Qbar_elementaryAbelian
  have hQcomm : IsMulCommutative d103.Qbar := inferInstance
  exact lemma115_regular_normal_inverted_by_unique_fixed_involution
    d103.Qbar d103.Qbar_normal hQcomm d103.Qbar_regular
      d103.uBar_involution alpha huAlpha huUnique

/-- The structural conclusions of the quotient/Sylow part of Lemma 11.5. -/
public structure Lemma115QuotientLiftConclusion
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (d83 : Lemma83Data M t)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (d103 : Lemma103Conclusion M d.choice.P d83.u)
    (f : ℕ) where
  Q : Subgroup (lemma103NStar d.choice.P)
  Q_normal : Q.Normal
  Q_factorization :
    Q ⊔ Subgroup.centralizer
      ({d103.uStar} : Set (lemma103NStar d.choice.P)) = ⊤
  Q_sylow : theorem4bIsSylowSubgroupOf f Q
    (d103.Qbar.comap
      (QuotientGroup.mk' (lemma103NZeroStar M d.choice.P)))
  Q_map : Q.map (QuotientGroup.mk' (lemma103NZeroStar M d.choice.P)) = d103.Qbar
  Q_isPGroup : IsPGroup f Q
  Q_odd : Odd (Nat.card Q)
  Q_disjoint_core : Disjoint Q (lemma103NZeroStar M d.choice.P)
  Q_inverted : ∀ q : Q, rightConjugateElem (q : lemma103NStar d.choice.P)
      d103.uStar = (q : lemma103NStar d.choice.P)⁻¹
  tuStar : lemma103NStar d.choice.P
  tuStar_eq : (tuStar : X) = t * d83.u
  tuStar_mem_Q : tuStar ∈ Q
  commutator_eq :
    ⁅(lemma103NZeroStar M d.choice.P) ⊔ Q,
      Subgroup.zpowers d103.uStar⁆ = Q

/-- The quotient Sylow lift package used in Lemma 11.5. -/
public theorem lemma115_quotient_lift
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (ht : IsInvolution t) (htM : t ∉ M)
    (d83 : Lemma83Data M t)
    (h84 : Proposition84Statement M t d83.u)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (d103 : Lemma103Conclusion M d.choice.P d83.u)
    (hpf : d.choice.p ≠ orderOf (t * d83.u))
    (hfsmall : orderOf (t * d83.u) = 3 ∨
      orderOf (t * d83.u) = 5) :
    Nonempty (Lemma115QuotientLiftConclusion d83 d d103
      (orderOf (t * d83.u))) := by
  classical
  let P : Subgroup X := d.choice.P
  let Nstar : Subgroup X := lemma103NStar P
  let core : Subgroup Nstar := lemma103NZeroStar M P
  let Nbar := Nstar ⧸ core
  let a : X := t * d83.u
  let f : ℕ := orderOf a
  have hfprime : f.Prime := by
    rcases hfsmall with hf3 | hf5
    · simpa [f, a, hf3] using (by decide : Nat.Prime 3)
    · simpa [f, a, hf5] using (by decide : Nat.Prime 5)
  have hfodd : Odd f := by
    rcases hfsmall with hf3 | hf5
    · simpa [f, a, hf3] using (by decide : Odd 3)
    · simpa [f, a, hf5] using (by decide : Odd 5)
  have hPcentt : P ≤ Subgroup.centralizer ({t} : Set X) := by
    intro x hx
    exact (d.choice.P_le_V hx).2
  have hPcentu : P ≤ Subgroup.centralizer ({d83.u} : Set X) := by
    intro x hx
    have hxV := d.choice.P_le_V hx
    change x ∈ (M ⊓ rightConjugate M t) ⊓
      Subgroup.centralizer ({t} : Set X) at hxV
    rw [d83.centralizer_eq] at hxV
    exact hxV.2
  have haCentP : a ∈ Subgroup.centralizer (P : Set X) := by
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    have hxt : x * t = t * x :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hPcentt hx)
    have hxu : x * d83.u = d83.u * x :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hPcentu hx)
    dsimp [a]
    calc
      x * (t * d83.u) = (x * t) * d83.u := by group
      _ = (t * x) * d83.u := by rw [hxt]
      _ = t * (x * d83.u) := by group
      _ = t * (d83.u * x) := by rw [hxu]
      _ = (t * d83.u) * x := by group
  have haNstar : a ∈ Nstar := centralizer_le_normalizer P haCentP
  let aStar : Nstar := ⟨a, haNstar⟩
  have haStarOrder : orderOf aStar = f := by
    calc
      orderOf aStar = orderOf (aStar : X) :=
        (Subgroup.orderOf_coe aStar).symm
      _ = f := rfl
  have hkernelEq : core.map Nstar.subtype = P := by
    simpa [core, Nstar, P] using
      lemma115_actionKernel_image_eq_P hM ht htM d83 h84 d
  have haStarNotCore : aStar ∉ core := by
    intro haCore
    have haP : a ∈ P := by
      rw [← hkernelEq]
      exact Subgroup.mem_map.mpr ⟨aStar, haCore, rfl⟩
    have hfdvdP : orderOf a ∣ Nat.card P :=
      Subgroup.orderOf_dvd_natCard P haP
    have hfdvdp : f ∣ d.choice.p := by
      rw [show Nat.card P = d.choice.p by simpa [P] using d.P_card] at hfdvdP
      simpa [f, a] using hfdvdP
    have hfeq : f = d.choice.p :=
      (Nat.prime_dvd_prime_iff_eq hfprime d.choice.p_prime).mp hfdvdp
    exact hpf (by simpa [f, a] using hfeq.symm)
  let aBar : Nbar := QuotientGroup.mk' core aStar
  have haBarOrder : orderOf aBar = f := by
    exact lemma115_orderOf_quotient_eq_prime_of_not_mem
      core hfprime haStarOrder haStarNotCore
  have haStarInv : rightConjugateElem aStar d103.uStar = aStar⁻¹ := by
    apply Subtype.ext
    change (d103.uStar : X)⁻¹ * a * (d103.uStar : X) = a⁻¹
    rw [d103.uStar_eq]
    dsimp [a]
    rw [d83.u_involution.inv_eq_self]
    have huu : d83.u * d83.u = 1 := by
      simpa [pow_two] using d83.u_involution.sq_eq_one
    calc
      d83.u * (t * d83.u) * d83.u =
          d83.u * t * (d83.u * d83.u) := by group
      _ = d83.u * t := by rw [huu, mul_one]
      _ = (t * d83.u)⁻¹ := by
        simp [mul_inv_rev, ht.inv_eq_self, d83.u_involution.inv_eq_self]
  have haBarInv : rightConjugateElem aBar d103.uBar = aBar⁻¹ := by
    rw [d103.uBar_eq]
    simpa [aBar, rightConjugateElem] using
      congrArg (QuotientGroup.mk' core) haStarInv
  have haBarOdd : Odd (orderOf aBar) := by
    rw [haBarOrder]
    exact hfodd
  let : d103.Qbar.Normal := d103.Qbar_normal
  have haBarQ : aBar ∈ d103.Qbar :=
    lemma115_inverted_odd_order_mem_normal_factor d103.Qbar
      d103.factorization haBarOdd haBarInv
  have haBarNe : aBar ≠ 1 := by
    intro h
    have horderOne : orderOf aBar = 1 := orderOf_eq_one_iff.mpr h
    rw [haBarOrder] at horderOne
    exact hfprime.ne_one horderOne
  let : Fact d103.q.Prime := ⟨d103.q_prime⟩
  let : IsElementaryAbelian d103.q d103.Qbar :=
    d103.Qbar_elementaryAbelian
  have haBarPow : aBar ^ d103.q = 1 :=
    elemPow_eq_one_of_isElementaryAbelian aBar haBarQ
  have haBarOrderQ : orderOf aBar = d103.q :=
    orderOf_eq_prime haBarPow haBarNe
  have hqf : d103.q = f := by
    rw [haBarOrder] at haBarOrderQ
    exact haBarOrderQ.symm
  have hQbarf : IsPGroup f d103.Qbar := by
    rw [← hqf]
    exact IsElementaryAbelian.isPGroup d103.q d103.Qbar
  have hcoreOdd : Odd (Nat.card core) := by
    simpa [core, Nstar, P] using d.actionKernel_odd hM ht htM
  have hcoreCard : Nat.card core = d.choice.p := by
    calc
      Nat.card core = Nat.card (core.map Nstar.subtype) := by
        symm
        exact Subgroup.card_map_of_injective Nstar.subtype_injective
      _ = Nat.card P := by rw [hkernelEq]
      _ = d.choice.p := d.P_card
  have hcorep : IsPGroup d.choice.p core := by
    apply IsPGroup.of_card (n := 1)
    simp [hcoreCard]
  have hcoreCentU : core ≤
      Subgroup.centralizer ({d103.uStar} : Set Nstar) := by
    intro z hz
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    apply Subtype.ext
    change (z : X) * (d103.uStar : X) =
      (d103.uStar : X) * (z : X)
    rw [d103.uStar_eq]
    have hzP : (z : X) ∈ P := by
      rw [← hkernelEq]
      exact Subgroup.mem_map.mpr ⟨z, hz, rfl⟩
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hPcentu hzP)
  have huStarMem : d83.u ∈ Nstar :=
    centralizer_le_normalizer P (by
      rw [Subgroup.mem_centralizer_iff]
      intro x hx
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hPcentu hx))
  have huStar : IsInvolution d103.uStar := by
    let uStar' : Nstar := ⟨d83.u, huStarMem⟩
    have huStar' : IsInvolution uStar' :=
      IsInvolution.subtype d83.u_involution huStarMem
    have heq : uStar' = d103.uStar := by
      apply Subtype.ext
      exact d103.uStar_eq.symm
    rw [← heq]
    exact huStar'
  let : core.Normal := by
    dsimp [core, Nstar, P]
    infer_instance
  obtain ⟨Q, hQsyl, hQmap, _huNormQ, hdisj, hQinv⟩ :=
    lemma115_exists_invariant_inverted_sylow_lift core hcoreOdd
      d.choice.p_prime hfprime (by simpa [f, a] using hpf)
      hcorep huStar d103.Qbar d103.Qbar_normal
      d103.Qbar_card_odd hQbarf (by
        simpa [Nbar, core, Nstar, P, d103.uBar_eq] using
          lemma115_qbar_inverted hM d83 d d103)
  let H : Subgroup Nstar :=
    d103.Qbar.comap (QuotientGroup.mk' core)
  have hQH : Q ≤ H := by
    rcases hQsyl with ⟨S, rfl⟩
    exact Subgroup.map_subtype_le (S : Subgroup H)
  have hHodd : Odd (Nat.card H) := by
    rw [show Nat.card H = Nat.card core * Nat.card d103.Qbar by
      simpa [H] using lemma115_card_quotient_subgroup_comap core d103.Qbar]
    exact hcoreOdd.mul d103.Qbar_card_odd
  have hQodd : Odd (Nat.card Q) :=
    hHodd.of_dvd_nat (Subgroup.card_dvd_of_le hQH)
  have hQf : IsPGroup f Q := by
    rcases hQsyl with ⟨S, rfl⟩
    exact S.isPGroup.map H.subtype
  obtain ⟨hQnormal, hQfactor, hanti⟩ :=
    lemma115_odd_lift_normal_factorization core Q hcoreOdd
      d103.Qbar d103.Qbar_normal huStar hcoreCentU hQmap hQodd hQinv
      (by simpa [Nbar, core, Nstar, P, d103.uBar_eq] using
        d103.factorization)
  have haStarH : aStar ∈ H := by
    change QuotientGroup.mk' core aStar ∈ d103.Qbar
    simpa [aBar] using haBarQ
  have haStarQ : aStar ∈ Q :=
    (hanti aStar haStarH).mp haStarInv
  have hcomm : ⁅core ⊔ Q, Subgroup.zpowers d103.uStar⁆ = Q := by
    let : Q.Normal := hQnormal
    exact lemma115_commutator_odd_lift_eq core Q hQodd huStar hcoreCentU hQinv
  let tuStar : Nstar := aStar
  refine ⟨{
    Q := Q
    Q_normal := hQnormal
    Q_factorization := hQfactor
    Q_sylow := hQsyl
    Q_map := hQmap
    Q_isPGroup := hQf
    Q_odd := hQodd
    Q_disjoint_core := hdisj
    Q_inverted := by
      intro q
      exact hQinv (q : Nstar) q.property
    tuStar := tuStar
    tuStar_eq := rfl
    tuStar_mem_Q := haStarQ
    commutator_eq := hcomm }⟩

end CFSG.BenderSuzuki
