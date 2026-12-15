/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection8/PFsection8_2_c.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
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

@[expose] public def theorem_8_2_c_statement
    {G : Type u} [Group G] [Finite G]
    (M MF U U1 U0 : Subgroup G)
    (θ : Section1.ClassFunction MF) : Prop :=
  typeFData M MF U U1 U0 →
    Section1.IsIrreducibleCharacterOnGroup θ →
      θ ≠ Section1.principalCharacter MF →
        inertiaIntersectionInComplement M MF U U1 θ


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

private theorem typeFData_complement_coprime_card
    {G : Type u} [Group G] [Finite G]
    {M MF U : Subgroup G}
    (hMF : section16MFSubgroup M MF)
    (hcomp : section12ComplementIn M MF U) :
    Nat.Coprime (Nat.card U) (Nat.card MF) := by
  rcases hMF with ⟨⟨hMFM, hMFNormal, _hMFNil, hMFHall⟩, _hmax⟩
  let : (MF.subgroupOf M).Normal := hMFNormal
  have hcomp' : (U.subgroupOf M).IsComplement' (MF.subgroupOf M) :=
    section12ComplementIn_isComplement'_subgroupOf (M := M) (MF := MF) (U := U) hcomp
  have hcop : Nat.Coprime (Nat.card (MF.subgroupOf M)) (MF.subgroupOf M).index :=
    hMFHall.card_coprime_index
  have hidx : (MF.subgroupOf M).index = Nat.card (U.subgroupOf M) :=
    hcomp'.index_eq_card
  have hcardMF : Nat.card (MF.subgroupOf M) = Nat.card MF :=
    natCard_subgroupOf_eq MF M hMFM
  have hcardU : Nat.card (U.subgroupOf M) = Nat.card U :=
    natCard_subgroupOf_eq U M hcomp.2.1
  simpa [hcardMF, hidx, hcardU] using hcop.symm

private theorem isIrreducibleCharacterOnGroup_classFunctionOnSubgroupOf
    {G : Type u} [Group G] [Finite G]
    {M MF : Subgroup G} (hMFM : MF ≤ M)
    {θ : Section1.ClassFunction MF}
    (hθ : Section1.IsIrreducibleCharacterOnGroup θ) :
    Section1.IsIrreducibleCharacterOnGroup (classFunctionOnSubgroupOf M MF θ) := by
  rcases hθ with ⟨n, ρ, hρirr, hθeq⟩
  let e : (MF.subgroupOf M) ≃* MF := Subgroup.subgroupOfEquivOfLe hMFM
  let ρsub : Representation ℂ (MF.subgroupOf M) (Fin n → ℂ) := ρ.comp e.toMonoidHom
  refine ⟨n, ρsub, ?_, ?_⟩
  · exact Theory.Representation.RepEquiv.irreducible_of_group_iso
      (ρ := ρ) (σ := ρsub) e.symm (by
        intro g v
        simp [ρsub, e]) hρirr
  · ext h
    rw [hθeq]
    rfl

private theorem classFunctionOnSubgroupOf_ne_principal
    {G : Type u} [Group G] [Finite G]
    {M MF : Subgroup G} (hMFM : MF ≤ M)
    {θ : Section1.ClassFunction MF}
    (hθne : θ ≠ Section1.principalCharacter MF) :
    classFunctionOnSubgroupOf M MF θ ≠
      Section1.principalCharacter (MF.subgroupOf M) := by
  intro hθM
  apply hθne
  ext a
  let aM : MF.subgroupOf M := ⟨⟨a, hMFM a.2⟩, a.2⟩
  have h := congrFun hθM aM
  simpa [aM, classFunctionOnSubgroupOf, Section1.principalCharacter] using h

private theorem centralizerIn_subgroupOf_subsingleton_of_not_mem_U1
    {G : Type u} [Group G] [Finite G]
    {M MF U U1 : Subgroup G}
    (hcent : ∀ x : G, x ∈ MF → x ≠ 1 → elementCentralizerIn U x ≤ U1)
    {m : M}
    (hmU : (m : G) ∈ U)
    (hmnotU1 : (m : G) ∉ U1) :
    Subsingleton (Section2.centralizerIn (MF.subgroupOf M) m) := by
  refine ⟨fun c d => ?_⟩
  have hc_one : c = 1 := by
    apply Subtype.ext
    by_cases hcG : ((c : M) : G) = 1
    · exact Subtype.ext hcG
    · exfalso
      have hcMFsub : (c : M) ∈ MF.subgroupOf M := (Subgroup.mem_inf.mp c.property).1
      have hcMF : ((c : M) : G) ∈ MF := by
        simpa [Subgroup.mem_subgroupOf] using hcMFsub
      have hcCent : (c : M) ∈ Section2.elementCentralizer m :=
        (Subgroup.mem_inf.mp c.property).2
      have hcommM : m * (c : M) = (c : M) * m := by
        unfold Section2.elementCentralizer at hcCent
        rw [Subgroup.mem_centralizer_iff] at hcCent
        exact hcCent m (by simp)
      have hcommG : (m : G) * ((c : M) : G) = ((c : M) : G) * (m : G) :=
        congrArg M.subtype hcommM
      have hmCentral : (m : G) ∈ elementCentralizerIn U ((c : M) : G) := by
        refine Subgroup.mem_inf.mpr ⟨hmU, ?_⟩
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        rw [Set.mem_singleton_iff] at hy
        subst y
        exact hcommG.symm
      exact hmnotU1 (hcent ((c : M) : G) hcMF hcG hmCentral)
  have hd_one : d = 1 := by
    apply Subtype.ext
    by_cases hdG : ((d : M) : G) = 1
    · exact Subtype.ext hdG
    · exfalso
      have hdMFsub : (d : M) ∈ MF.subgroupOf M := (Subgroup.mem_inf.mp d.property).1
      have hdMF : ((d : M) : G) ∈ MF := by
        simpa [Subgroup.mem_subgroupOf] using hdMFsub
      have hdCent : (d : M) ∈ Section2.elementCentralizer m :=
        (Subgroup.mem_inf.mp d.property).2
      have hcommM : m * (d : M) = (d : M) * m := by
        unfold Section2.elementCentralizer at hdCent
        rw [Subgroup.mem_centralizer_iff] at hdCent
        exact hdCent m (by simp)
      have hcommG : (m : G) * ((d : M) : G) = ((d : M) : G) * (m : G) :=
        congrArg M.subtype hcommM
      have hmCentral : (m : G) ∈ elementCentralizerIn U ((d : M) : G) := by
        refine Subgroup.mem_inf.mpr ⟨hmU, ?_⟩
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        rw [Set.mem_singleton_iff] at hy
        subst y
        exact hcommG.symm
      exact hmnotU1 (hcent ((d : M) : G) hdMF hdG hmCentral)
  rw [hc_one, hd_one]

public theorem theorem_8_2_c
    {G : Type u} [Group G] [Finite G]
    (M MF U U1 U0 : Subgroup G)
    (θ : Section1.ClassFunction MF) :
    theorem_8_2_c_statement M MF U U1 U0 θ := by
  intro hF hθirr hθne hMFNormal
  let : (MF.subgroupOf M).Normal := hMFNormal
  change
    ((Section1.inertiaSubgroup (MF.subgroupOf M)
      (classFunctionOnSubgroupOf M MF θ)).map M.subtype ⊓ U) ≤ U1
  intro g hg
  rcases hF with
    ⟨hsolvM, hoddM, hMF, hMFne, hMFM, hUne, hcomp, hU1leU, hU1comm,
      hU1norm, hcent, hU0leU, hexpU0U, hFrob⟩
  by_contra hgnotU1
  have hgMap :
      g ∈ Subgroup.map M.subtype
        (Section1.inertiaSubgroup (MF.subgroupOf M) (classFunctionOnSubgroupOf M MF θ)) :=
    (Subgroup.mem_inf.mp hg).1
  have hgU : g ∈ U := (Subgroup.mem_inf.mp hg).2
  rcases hgMap with ⟨m, hmI, hmg⟩
  have hmG : (m : G) = g := hmg
  have hmU : (m : G) ∈ U := by simpa [hmG] using hgU
  have hmnotU1 : (m : G) ∉ U1 := by simpa [hmG] using hgnotU1
  have hcopUMF : Nat.Coprime (Nat.card U) (Nat.card MF) :=
    typeFData_complement_coprime_card (M := M) (MF := MF) (U := U) hMF hcomp
  have hcopOrderMF :
      Nat.Coprime (orderOf m) (Nat.card (MF.subgroupOf M)) := by
    have horder_dvd_U : orderOf (m : G) ∣ Nat.card U :=
      Subgroup.orderOf_dvd_natCard U hmU
    have hcardMF : Nat.card (MF.subgroupOf M) = Nat.card MF :=
      natCard_subgroupOf_eq MF M hcomp.1
    have hcop : Nat.Coprime (orderOf (m : G)) (Nat.card MF) :=
      Nat.Coprime.of_dvd_left horder_dvd_U hcopUMF
    simpa [hcardMF] using hcop
  have hcentSubsingleton :
      Subsingleton (Section2.centralizerIn (MF.subgroupOf M) m) :=
    centralizerIn_subgroupOf_subsingleton_of_not_mem_U1
      (M := M) (MF := MF) (U := U) (U1 := U1) hcent hmU hmnotU1
  have hcentCardLe :
      Nat.card (Section2.centralizerIn (MF.subgroupOf M) m) ≤ 1 := by
    have hcard :=
      (Finite.card_le_one_iff_subsingleton
        (α := Section2.centralizerIn (MF.subgroupOf M) m)).2 hcentSubsingleton
    exact hcard
  let θM : Section1.ClassFunction (MF.subgroupOf M) :=
    classFunctionOnSubgroupOf M MF θ
  let fixedSet : Set (Section1.ClassFunction (MF.subgroupOf M)) :=
    {X | Section1.IsIrreducibleCharacterOnGroup X ∧
      Section1.conjugateOnNormal (MF.subgroupOf M) X m = X}
  have hfixed_le_cent :
      Nat.card fixedSet ≤ Nat.card (Section2.centralizerIn (MF.subgroupOf M) m) := by
    simpa [fixedSet] using
      Section4Scratch.fixed_irreducible_card_le_centralizerIn_of_coprime_pf45
        (K := MF.subgroupOf M) (g := (m : M)) hcopOrderMF
  have hfixed_le_one : Nat.card fixedSet ≤ 1 :=
    le_trans hfixed_le_cent hcentCardLe
  have : Subsingleton fixedSet :=
    Section4Scratch.fixed_irreducible_subsingleton_of_card_le_one_pf45
      (K := MF.subgroupOf M) (g := (m : M)) (by simpa [fixedSet] using hfixed_le_one)
  have hθM_irr : Section1.IsIrreducibleCharacterOnGroup θM :=
    isIrreducibleCharacterOnGroup_classFunctionOnSubgroupOf
      (M := M) (MF := MF) hcomp.1 hθirr
  have hθM_fix : Section1.conjugateOnNormal (MF.subgroupOf M) θM m = θM := by
    change Section1.conjugateOnNormal (MF.subgroupOf M)
      (classFunctionOnSubgroupOf M MF θ) m = classFunctionOnSubgroupOf M MF θ
    change Section1.conjugateOnNormal (MF.subgroupOf M)
      (classFunctionOnSubgroupOf M MF θ) m = classFunctionOnSubgroupOf M MF θ at hmI
    exact hmI
  have hprincipal_fix :
      Section1.conjugateOnNormal (MF.subgroupOf M)
          (Section1.principalCharacter (MF.subgroupOf M)) m =
        Section1.principalCharacter (MF.subgroupOf M) := by
    ext a
    simp [Section1.conjugateOnNormal, Section1.principalCharacter]
  let θM_fixed : fixedSet := ⟨θM, hθM_irr, hθM_fix⟩
  let principal_fixed : fixedSet :=
    ⟨Section1.principalCharacter (MF.subgroupOf M),
      Section3.principalCharacter_isIrreducibleCharacterOnGroup,
      hprincipal_fix⟩
  have hθM_principal : θM = Section1.principalCharacter (MF.subgroupOf M) := by
    exact congrArg Subtype.val (Subsingleton.elim θM_fixed principal_fixed)
  have hθM_ne_principal :
      θM ≠ Section1.principalCharacter (MF.subgroupOf M) :=
    classFunctionOnSubgroupOf_ne_principal (M := M) (MF := MF) hcomp.1 hθne
  exact hθM_ne_principal hθM_principal

end CFSG.Section8
