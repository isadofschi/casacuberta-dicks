/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection8/PFsection8_5_a.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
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
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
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
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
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
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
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
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

noncomputable section

namespace CFSG.Section8

universe v
universe w
universe u

@[expose] public def theorem_8_5_a_statement
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 : Subgroup G) : Prop :=
  typePDefinitionData M MF U W1 W2 →
    section8FittingSubgroup M = MF ⊔ subgroupCentralizerIn U MF

/-- Peterfalvi `(8.5)(b)`. -/


private theorem section12ComplementIn_isComplement'_subgroupOf
    {G : Type u} [Group G] [Finite G]
    {M MF U : Subgroup G}
    (hcomp : section12ComplementIn M MF U)
    [hMFNormal : (MF.subgroupOf M).Normal] :
    (U.subgroupOf M).IsComplement' (MF.subgroupOf M) := by
  rcases hcomp with ⟨hMFM, hUM, hsup, hdisj⟩
  have hsup_local : U.subgroupOf M ⊔ MF.subgroupOf M = ⊤ := by
    calc
      U.subgroupOf M ⊔ MF.subgroupOf M = (U ⊔ MF).subgroupOf M := by
        symm
        exact Subgroup.subgroupOf_sup (A := U) (A' := MF) (B := M) hUM hMFM
      _ = ⊤ := by
        rw [sup_comm, hsup]
        simp
  refine Subgroup.isComplement'_of_disjoint_and_mul_eq_univ ?_ ?_
  · rw [Subgroup.disjoint_def]
    intro x hxU hxMF
    apply Subtype.ext
    exact hdisj.le_bot ⟨by simpa [Subgroup.mem_subgroupOf] using hxMF,
      by simpa [Subgroup.mem_subgroupOf] using hxU⟩
  · simpa [hsup_local] using
      (Subgroup.mul_normal (U.subgroupOf M) (MF.subgroupOf M)).symm

private theorem typeP_mf_hallSubgroup_in_intermediate
    {G : Type u} [Group G] [Finite G]
    {M MF D : Subgroup G}
    (hMF : section16MFSubgroup M MF)
    (hMFleD : MF ≤ D) (hDleM : D ≤ M) :
    IsHallSubgroup (subgroupPrimeSet MF) (MF.subgroupOf D) := by
  classical
  rcases hMF.1 with ⟨hMFM, _hMFnormM, _hMFnil, hMFHallM⟩
  let Dsub : Subgroup M := D.subgroupOf M
  have hMFcardM : Nat.card (MF.subgroupOf M) = Nat.card MF :=
    natCard_subgroupOf_eq MF M hMFM
  have hMFcardD : Nat.card (MF.subgroupOf D) = Nat.card MF :=
    natCard_subgroupOf_eq MF D hMFleD
  have hMFsub_le_Dsub : MF.subgroupOf M ≤ Dsub := by
    intro x hx
    exact hMFleD hx
  refine isHallSubgroup_of (G := D) (π := subgroupPrimeSet MF)
    (H := MF.subgroupOf D) ?_ ?_
  · intro p hp
    exact hMFHallM.p_in_pi_of_p_dvd_card p
      (by simpa [hMFcardM, hMFcardD] using hp)
  · intro p hpπ hpidx
    have hrel_eq :
        (MF.subgroupOf D).index = (MF.subgroupOf M).relIndex Dsub := by
      have hsub :=
        Subgroup.relIndex_subgroupOf (H := MF) (K := D) (L := M) hDleM
      simpa [Dsub, Subgroup.relIndex] using hsub.symm
    have hidx_dvd :
        (MF.subgroupOf D).index ∣ (MF.subgroupOf M).index := by
      have hrel_dvd :
          (MF.subgroupOf M).relIndex Dsub ∣ (MF.subgroupOf M).index :=
        Subgroup.relIndex_dvd_index_of_le hMFsub_le_Dsub
      simpa [hrel_eq] using hrel_dvd
    exact (hMFHallM.p_in_pi_of_p_dvd_index p (hpidx.trans hidx_dvd)) hpπ

private theorem typeP_complement_coprime_card
    {G : Type u} [Group G] [Finite G]
    {M MF D U : Subgroup G}
    (hMF : section16MFSubgroup M MF)
    (hDleM : D ≤ M)
    (hcomp : section12ComplementIn D MF U) :
    Nat.Coprime (Nat.card U) (Nat.card MF) := by
  classical
  rcases hMF.1 with ⟨hMFM, hMFNormalM, _hMFNil, _hMFHallM⟩
  have hMFNormalD : (MF.subgroupOf D).Normal := by
    have hM_le_norm_MF : M ≤ Subgroup.normalizer (MF : Set G) :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer hMFM).1 hMFNormalM
    exact (Subgroup.normal_subgroupOf_iff_le_normalizer hcomp.1).2 (hDleM.trans hM_le_norm_MF)
  let : (MF.subgroupOf D).Normal := hMFNormalD
  have hcomp' : (U.subgroupOf D).IsComplement' (MF.subgroupOf D) :=
    section12ComplementIn_isComplement'_subgroupOf (M := D) (MF := MF) (U := U) hcomp
  have hMFHallD : IsHallSubgroup (subgroupPrimeSet MF) (MF.subgroupOf D) :=
    typeP_mf_hallSubgroup_in_intermediate (M := M) (MF := MF) (D := D) hMF hcomp.1 hDleM
  have hcop : Nat.Coprime (Nat.card (MF.subgroupOf D)) (MF.subgroupOf D).index :=
    hMFHallD.card_coprime_index
  have hidx : (MF.subgroupOf D).index = Nat.card (U.subgroupOf D) :=
    hcomp'.index_eq_card
  have hcardMF : Nat.card (MF.subgroupOf D) = Nat.card MF :=
    natCard_subgroupOf_eq MF D hcomp.1
  have hcardU : Nat.card (U.subgroupOf D) = Nat.card U :=
    natCard_subgroupOf_eq U D hcomp.2.1
  simpa [hcardMF, hidx, hcardU] using hcop.symm

private theorem subgroupCentralizerIn_subgroupOf_normal
    {G : Type u} [Group G] [Finite G]
    {M MF : Subgroup G}
    (hMFM : MF ≤ M) [hMFnormM : (MF.subgroupOf M).Normal] :
    ((subgroupCentralizerIn M MF).subgroupOf M).Normal := by
  classical
  have hCsub_eq :
      (subgroupCentralizerIn M MF).subgroupOf M =
        Subgroup.centralizer ((MF.subgroupOf M : Subgroup M) : Set M) := by
    rw [← subgroupCentralizerIn_subgroupOf_eq (S := M) (H := M) (R := MF) hMFM]
    ext x
    simp [subgroupCentralizerIn]
  rw [hCsub_eq]
  infer_instance

private theorem subgroupCentralizerIn_le_sup_centralizerIn_complement
    {G : Type u} [Group G] [Finite G]
    {M MF D U : Subgroup G}
    (hMF : section16MFSubgroup M MF)
    (hDleM : D ≤ M)
    (hcomp : section12ComplementIn D MF U)
    (hFitEq : MF ⊔ subgroupCentralizerIn M MF = section8FittingSubgroup M)
    (hFitLeD : section8FittingSubgroup M ≤ D) :
    subgroupCentralizerIn M MF ≤ MF ⊔ subgroupCentralizerIn U MF := by
  classical
  rcases hMF.1 with ⟨hMFM, hMFNormalM, _hMFNil, _hMFHallM⟩
  have hUM : U ≤ M := hcomp.2.1.trans hDleM
  have hM_le_norm_MF : M ≤ Subgroup.normalizer (MF : Set G) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hMFM).1 hMFNormalM
  have hMFNormalD : (MF.subgroupOf D).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hcomp.1).2 (hDleM.trans hM_le_norm_MF)
  have hcopUMF : Nat.Coprime (Nat.card U) (Nat.card MF) :=
    typeP_complement_coprime_card (M := M) (MF := MF) (D := D) (U := U)
      hMF hDleM hcomp
  have hCsubNormal : ((subgroupCentralizerIn M MF).subgroupOf M).Normal := by
    let : (MF.subgroupOf M).Normal := hMFNormalM
    exact subgroupCentralizerIn_subgroupOf_normal (M := M) (MF := MF) hMFM
  intro g hgC
  let C : Subgroup G := subgroupCentralizerIn M MF
  have hgD : g ∈ D := by
    apply hFitLeD
    rw [← hFitEq]
    exact Subgroup.mem_sup_right hgC
  let gD : D := ⟨g, hgD⟩
  have hsup_local : MF.subgroupOf D ⊔ U.subgroupOf D = ⊤ := by
    calc
      MF.subgroupOf D ⊔ U.subgroupOf D = (MF ⊔ U).subgroupOf D := by
        symm
        exact Subgroup.subgroupOf_sup (A := MF) (A' := U) (B := D) hcomp.1 hcomp.2.1
      _ = ⊤ := by
        rw [hcomp.2.2.1]
        simp
  have hgSupD : gD ∈ MF.subgroupOf D ⊔ U.subgroupOf D := by
    rw [hsup_local]
    exact Subgroup.mem_top gD
  let : (MF.subgroupOf D).Normal := hMFNormalD
  rcases (Subgroup.mem_sup_of_normal_left (s := MF.subgroupOf D) (t := U.subgroupOf D)
      (x := gD)).1 hgSupD with ⟨hD, hhMFsubD, uD, huUsubD, hmulD⟩
  let h : G := hD
  let u : G := uD
  have hhMF : h ∈ MF := by
    simpa [h, Subgroup.mem_subgroupOf] using hhMFsubD
  have huU : u ∈ U := by
    simpa [u, Subgroup.mem_subgroupOf] using huUsubD
  have hmul : h * u = g := by
    simpa [h, u, gD] using congrArg Subtype.val hmulD
  let Csub : Subgroup M := C.subgroupOf M
  let q : M →* M ⧸ Csub := QuotientGroup.mk' Csub
  have : Csub.Normal := by simpa [C, Csub] using hCsubNormal
  let hM : M := ⟨h, hMFM hhMF⟩
  let uM : M := ⟨u, hUM huU⟩
  let gM : M := ⟨g, hgC.1⟩
  have hmulM : hM * uM = gM := by
    apply Subtype.ext
    exact hmul
  have hgM_one : q gM = 1 := by
    exact (QuotientGroup.eq_one_iff (N := Csub) gM).mpr (by
      simpa [C, Csub, Subgroup.mem_subgroupOf] using hgC)
  have hq_mul : q hM * q uM = 1 := by
    rw [← map_mul, hmulM]
    exact hgM_one
  have hq_h_eq_inv : q hM = (q uM)⁻¹ := eq_inv_of_mul_eq_one_left hq_mul
  let Usub : Subgroup M := U.subgroupOf M
  let usub : Usub := ⟨uM, by simpa [Usub, uM, Subgroup.mem_subgroupOf] using huU⟩
  have horderU : orderOf (q uM) ∣ Nat.card U := by
    have hmap : orderOf ((q.comp Usub.subtype) usub) ∣ orderOf usub :=
      orderOf_map_dvd (q.comp Usub.subtype) usub
    have hsub : orderOf usub ∣ Nat.card Usub := orderOf_dvd_natCard usub
    have hcard : Nat.card Usub = Nat.card U := natCard_subgroupOf_eq U M hUM
    simpa [Usub, usub, uM, hcard] using hmap.trans hsub
  let MFsub : Subgroup M := MF.subgroupOf M
  let hsub : MFsub := ⟨hM, by simpa [MFsub, hM, Subgroup.mem_subgroupOf] using hhMF⟩
  have horderH : orderOf (q hM) ∣ Nat.card MF := by
    have hmap : orderOf ((q.comp MFsub.subtype) hsub) ∣ orderOf hsub :=
      orderOf_map_dvd (q.comp MFsub.subtype) hsub
    have hsubdiv : orderOf hsub ∣ Nat.card MFsub := orderOf_dvd_natCard hsub
    have hcard : Nat.card MFsub = Nat.card MF := natCard_subgroupOf_eq MF M hMFM
    simpa [MFsub, hsub, hM, hcard] using hmap.trans hsubdiv
  have horderH_eq : orderOf (q uM) = orderOf (q hM) := by
    rw [hq_h_eq_inv, orderOf_inv]
  have horderH' : orderOf (q uM) ∣ Nat.card MF := by
    simpa [horderH_eq] using horderH
  have horder_one : orderOf (q uM) = 1 :=
    Nat.eq_one_of_dvd_coprimes hcopUMF horderU horderH'
  have hqu_one : q uM = 1 := orderOf_eq_one_iff.mp horder_one
  have huCsub : uM ∈ Csub :=
    (QuotientGroup.eq_one_iff (N := Csub) uM).mp hqu_one
  have huC : u ∈ subgroupCentralizerIn M MF := by
    simpa [C, Csub, uM, Subgroup.mem_subgroupOf] using huCsub
  have huCU : u ∈ subgroupCentralizerIn U MF := ⟨huU, huC.2⟩
  rw [← hmul]
  exact Subgroup.mul_mem_sup hhMF huCU

public theorem theorem_8_5_a
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 : Subgroup G) :
    theorem_8_5_a_statement M MF U W1 W2 := by
  intro hP
  rcases hP with
    ⟨hMF, _hW1cyc, _hW1ne, _hW1hall, _hcompMW1, _hUleD, _hUnil, _hW1normU,
      hcompDU, _hMFnotcyc, _hM2le, hFitEq, hFitLeD, _hW2le, _hW2cyc, _hW2ne,
      _hcentW1, _hnormX⟩
  have hDleM : ambientDerivedSubgroup M ≤ M :=
    section12_ambientDerivedSubgroup_le (G := G) (E := M)
  have hCM_le : subgroupCentralizerIn M MF ≤ MF ⊔ subgroupCentralizerIn U MF :=
    subgroupCentralizerIn_le_sup_centralizerIn_complement
      (M := M) (MF := MF) (D := ambientDerivedSubgroup M) (U := U)
      hMF hDleM hcompDU hFitEq hFitLeD
  apply le_antisymm
  · rw [← hFitEq]
    exact sup_le le_sup_left hCM_le
  · rw [← hFitEq]
    have hCU_le_CM : subgroupCentralizerIn U MF ≤ subgroupCentralizerIn M MF := by
      intro x hx
      exact ⟨hcompDU.2.1.trans hDleM hx.1, hx.2⟩
    exact sup_le le_sup_left (hCU_le_CM.trans le_sup_right)

end CFSG.Section8
