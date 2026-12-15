/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection9/PFsection9_8/Core.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Cardinalities
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.MinCE
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Mackey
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.PFsection9_6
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
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Algebra.Module.Projective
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
public import Mathlib.Analysis.SpecialFunctions.Sqrt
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
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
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
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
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
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.StdBasis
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
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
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
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

noncomputable section

open scoped IsMulCommutative commutatorElement

namespace CFSG.Section9

universe u v w

@[expose] public noncomputable def reducibleCharacterFilter_sec9

    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G)
    (S : Finset (Section1.ClassFunction M)) : Finset (Section1.ClassFunction M) := by
  classical
  exact S.filter fun χ => ¬ Section1.IsIrreducibleCharacterOnGroup χ

@[expose] public noncomputable def linearHCCharacterFilter_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF C : Subgroup G)
    (S : Finset (Section1.ClassFunction M)) : Finset (Section1.ClassFunction M) := by
  classical
  exact S.filter fun χ => inducedFromLinearCharacterOfHC M MF C χ


@[expose] public noncomputable def quotientSubgroupOfMapToAmbientQuotientOfInf_sec9
    {G : Type u} [Group G] [Finite G]
    {M MF H0 K : Subgroup G}
    (hMF_M : MF ≤ M)
    [hNMF : (H0.subgroupOf MF).Normal]
    [hKM : (K.subgroupOf M).Normal]
    (hH0K : H0 ≤ K) :
    (MF ⧸ H0.subgroupOf MF) →* (M ⧸ K.subgroupOf M) := by
  refine QuotientGroup.lift (H0.subgroupOf MF)
    ((QuotientGroup.mk' (K.subgroupOf M)).comp (Subgroup.inclusion hMF_M)) ?_
  intro x hx
  change QuotientGroup.mk' (K.subgroupOf M) (Subgroup.inclusion hMF_M x) = 1
  apply (QuotientGroup.eq_one_iff (N := K.subgroupOf M)
    (x := Subgroup.inclusion hMF_M x)).2
  exact hH0K (by simpa [Subgroup.mem_subgroupOf] using hx)

public theorem quotientSubgroupOfMapToAmbientQuotientOfInf_injective_sec9
    {G : Type u} [Group G] [Finite G]
    {M MF H0 K : Subgroup G}
    (hMF_M : MF ≤ M)
    [hNMF : (H0.subgroupOf MF).Normal]
    [hKM : (K.subgroupOf M).Normal]
    (hH0K : H0 ≤ K)
    (hKinf : K ⊓ MF = H0) :
    Function.Injective
      (quotientSubgroupOfMapToAmbientQuotientOfInf_sec9 (M := M) (MF := MF)
        (H0 := H0) (K := K) hMF_M hH0K) := by
  let f := quotientSubgroupOfMapToAmbientQuotientOfInf_sec9 (M := M) (MF := MF)
    (H0 := H0) (K := K) hMF_M hH0K
  rw [← (MonoidHom.ker_eq_bot_iff f)]
  ext x
  constructor
  · intro hx
    rcases QuotientGroup.mk'_surjective (H0.subgroupOf MF) x with ⟨y, rfl⟩
    have hfy : f (QuotientGroup.mk' (H0.subgroupOf MF) y) = 1 := hx
    have hqK :
        QuotientGroup.mk' (K.subgroupOf M) (Subgroup.inclusion hMF_M y) = 1 := by
      simpa [f, quotientSubgroupOfMapToAmbientQuotientOfInf_sec9] using hfy
    have hyKM : Subgroup.inclusion hMF_M y ∈ K.subgroupOf M :=
      (QuotientGroup.eq_one_iff (N := K.subgroupOf M)
        (x := Subgroup.inclusion hMF_M y)).1 hqK
    have hyK : (y : G) ∈ K := by
      simpa [Subgroup.mem_subgroupOf] using hyKM
    have hyInf : (y : G) ∈ K ⊓ MF := ⟨hyK, y.property⟩
    have hyH0 : (y : G) ∈ H0 := by
      simpa [hKinf] using hyInf
    have hyH0MF : y ∈ H0.subgroupOf MF := by
      simpa [Subgroup.mem_subgroupOf] using hyH0
    exact (QuotientGroup.eq_one_iff (N := H0.subgroupOf MF) (x := y)).2 hyH0MF
  · intro hx
    have hx1 : x = 1 := by simpa using hx
    simp [hx1]

public theorem quotientSubgroupOfMapToAmbientQuotientOfInf_map_subgroup_eq_sec9
    {G : Type u} [Group G] [Finite G]
    {M MF H0 K L : Subgroup G}
    (hL_MF : L ≤ MF) (hMF_M : MF ≤ M)
    [hNMF : (H0.subgroupOf MF).Normal]
    [hKM : (K.subgroupOf M).Normal]
    (hH0K : H0 ≤ K) :
    let f := quotientSubgroupOfMapToAmbientQuotientOfInf_sec9 (M := M) (MF := MF)
      (H0 := H0) (K := K) hMF_M hH0K
    ((L.subgroupOf MF).map (QuotientGroup.mk' (H0.subgroupOf MF))).map f =
      (L.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M)) := by
  intro f
  ext x
  constructor
  · intro hx
    rcases hx with ⟨ybar, hybar, rfl⟩
    rcases hybar with ⟨y, hyL, rfl⟩
    refine ⟨Subgroup.inclusion hMF_M y, ?_, ?_⟩
    · simpa [Subgroup.mem_subgroupOf] using hyL
    · simp [f, quotientSubgroupOfMapToAmbientQuotientOfInf_sec9]
  · intro hx
    rcases hx with ⟨y, hyL, rfl⟩
    let yMF : MF := ⟨(y : G),
      hL_MF (by simpa [Subgroup.mem_subgroupOf] using hyL)⟩
    have hyIncl : Subgroup.inclusion hMF_M yMF = y := by
      ext
      rfl
    refine ⟨QuotientGroup.mk' (H0.subgroupOf MF) yMF, ?_, ?_⟩
    · exact ⟨yMF, by simpa [yMF, Subgroup.mem_subgroupOf] using hyL, rfl⟩
    · simp [f, quotientSubgroupOfMapToAmbientQuotientOfInf_sec9, hyIncl]

public theorem quotientSubgroupOfMapToAmbientQuotientOfInf_map_subgroup_card_eq_sec9
    {G : Type u} [Group G] [Finite G]
    {M MF H0 K L : Subgroup G}
    (hL_MF : L ≤ MF) (hMF_M : MF ≤ M)
    [hNMF : (H0.subgroupOf MF).Normal]
    [hKM : (K.subgroupOf M).Normal]
    (hH0K : H0 ≤ K)
    (hKinf : K ⊓ MF = H0) :
    Nat.card ((L.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M))) =
      Nat.card ((L.subgroupOf MF).map (QuotientGroup.mk' (H0.subgroupOf MF))) := by
  let f := quotientSubgroupOfMapToAmbientQuotientOfInf_sec9 (M := M) (MF := MF)
    (H0 := H0) (K := K) hMF_M hH0K
  have hf : Function.Injective f :=
    quotientSubgroupOfMapToAmbientQuotientOfInf_injective_sec9
      (M := M) (MF := MF) (H0 := H0) (K := K) hMF_M hH0K hKinf
  have hmap :
      ((L.subgroupOf MF).map (QuotientGroup.mk' (H0.subgroupOf MF))).map f =
        (L.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M)) :=
    quotientSubgroupOfMapToAmbientQuotientOfInf_map_subgroup_eq_sec9
      (M := M) (MF := MF) (H0 := H0) (K := K) (L := L)
      hL_MF hMF_M hH0K
  calc
    Nat.card ((L.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M))) =
        Nat.card (((L.subgroupOf MF).map (QuotientGroup.mk' (H0.subgroupOf MF))).map f) := by
          rw [hmap]
    _ = Nat.card ((L.subgroupOf MF).map (QuotientGroup.mk' (H0.subgroupOf MF))) :=
        Subgroup.card_map_of_injective hf

public theorem theorem_9_nb_redM_W2_map_mk_H0_MF_card_eq_of_source_sec9
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF U W1 W2 H0 : Subgroup G}
    {p q : ℕ}
    [hH0normalMF : (H0.subgroupOf MF).Normal] :
    hypothesis_9_2_statement M MF U W1 W2 q →
      (∃ hp : Nat.Primes,
        hp.val = p ∧
          hoReductionData M MF U W2 H0 hp ∧
            quotientChiefFactorData_9_6 M MF H0 W1 hp) →
        Nat.card ((W2.subgroupOf MF).map (QuotientGroup.mk' (H0.subgroupOf MF))) = p := by
  intro h92 hpData
  rcases hpData with ⟨hp, hp_eq, hho, h96⟩
  rcases hho with
    ⟨_hH0_le_MF, hMF_le_M, hH0_normal_M, _hH0_normal_MF, _hH0lt,
      _helem, _htypeIIIIV⟩
  rcases h96 with
    ⟨_hH0_le_MF96, _hMF_le_M96, _hnormal96, _hchief, hWbar, _hcard⟩
  rcases h92.mf.1 with ⟨hMF_le_M92, hMF_normal_M, _hMFnil, _hMFhall⟩
  rcases h92.typePDefinitionData with
    ⟨_hMFsource, _hW1cyc, _hW1ne, ⟨hW1_le_M, _hW1hall⟩,
      _hcompMW1, _hUleD, _hUnil, _hW1normU, _hcompDU, _hMFnotcyc,
      _hsecond, _hfitEq, _hfitLeD, _hW2le, _hW2cyc, _hW2ne,
      _hcentW1, _hnormX⟩
  have hM_norm_MF : M ≤ Subgroup.normalizer (MF : Set G) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hMF_le_M92).1 hMF_normal_M
  have hW1_norm_MF : W1 ≤ Subgroup.normalizer (MF : Set G) :=
    hW1_le_M.trans hM_norm_MF
  let : Subgroup.Normalizes W1 MF := ⟨hW1_norm_MF⟩
  have hH0_inv_W1 : IsInvariant W1 MF (H0.subgroupOf MF) :=
    subgroupOf_MF_isInvariant_of_subgroupOf_M_normal_sec9 M MF W1 H0
      hMF_le_M hW1_le_M hH0_normal_M hW1_norm_MF
  rcases hWbar with ⟨_hnormalSrc, hsourceCard⟩
  have hsourceCard' :
      Nat.card {x : MF ⧸ H0.subgroupOf MF //
        ∀ h : MF, QuotientGroup.mk' (H0.subgroupOf MF) h = x →
          ∀ w : G, w ∈ W1 → ⁅w, (h : G)⁆ ∈ H0} = p := by
    simpa [hp_eq] using hsourceCard
  have hsource_eq_fixed :
      Nat.card {x : MF ⧸ H0.subgroupOf MF //
        ∀ h : MF, QuotientGroup.mk' (H0.subgroupOf MF) h = x →
          ∀ w : G, w ∈ W1 → ⁅w, (h : G)⁆ ∈ H0} =
        Nat.card (fixedPointSubgroup W1 (MF ⧸ H0.subgroupOf MF)) := by
    simpa using
      quotient_W1_fixedPointSubgroup_card_eq_barW2_subtype_sec9
        MF W1 H0 hH0_inv_W1 hH0normalMF
  have hfixed_card :
      Nat.card (fixedPointSubgroup W1 (MF ⧸ H0.subgroupOf MF)) = p :=
    hsource_eq_fixed.symm.trans hsourceCard'
  have hfixed_eq :
      fixedPointSubgroup W1 (MF ⧸ H0.subgroupOf MF) =
        (W2.subgroupOf MF).map (QuotientGroup.mk' (H0.subgroupOf MF)) :=
    quotient_W1_fixedPointSubgroup_eq_W2_map_of_hypothesis_9_2_sec9
      M MF U W1 W2 H0 q h92 hH0normalMF hH0_inv_W1
  simpa [hfixed_eq] using hfixed_card

public theorem theorem_9_nb_redM_W2_map_mk_K_card_eq_source_core_sec9
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    (M MF U W1 W2 H0 K : Subgroup G)
    (p q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      H0 ≤ MF →
        Nat.Prime p →
          (∃ hp : Nat.Primes,
            hp.val = p ∧
              hoReductionData M MF U W2 H0 hp ∧
                quotientChiefFactorData_9_6 M MF H0 W1 hp) →
            (hKnormal : (K.subgroupOf M).Normal) →
              K ≤ ambientDerivedSubgroup M →
                K ⊓ MF = H0 →
                  letI : (K.subgroupOf M).Normal := hKnormal
                  Nat.card ((W2.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M))) = p := by
  intro h92 _hH0MF _hpprime hpData hKnormal _hKD hKinf
  let : (K.subgroupOf M).Normal := hKnormal
  have hpDataFull := hpData
  rcases hpData with ⟨_hp, _hp_eq, hho, _h96⟩
  rcases hho with
    ⟨_hH0_le_MF, hMF_le_M, _hH0_normal_M, hH0normalMF, _hH0lt,
      _helem, _htypeIIIIV⟩
  let : (H0.subgroupOf MF).Normal := hH0normalMF
  have hW2MF : W2 ≤ MF := by
    rcases h92.typePDefinitionData with
      ⟨_hMFsource, _hW1cyc, _hW1ne, _hW1hall, _hcompMW1, _hUleD,
        _hUnil, _hW1normU, _hcompDU, _hMFnotcyc, _hSecondLe, _hFittingEq,
        _hFittingLeD, hW2le, _hW2cyc, _hW2ne, _hCent, _hHatW⟩
    exact hW2le.trans inf_le_left
  have hH0K : H0 ≤ K := by
    intro x hx
    have hxInf : x ∈ K ⊓ MF := by
      simpa [hKinf] using hx
    exact hxInf.1
  have hcard_eq :
      Nat.card ((W2.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M))) =
        Nat.card ((W2.subgroupOf MF).map (QuotientGroup.mk' (H0.subgroupOf MF))) :=
    quotientSubgroupOfMapToAmbientQuotientOfInf_map_subgroup_card_eq_sec9
      (M := M) (MF := MF) (H0 := H0) (K := K) (L := W2)
      hW2MF hMF_le_M hH0K hKinf
  have hcard_H0 :
      Nat.card ((W2.subgroupOf MF).map (QuotientGroup.mk' (H0.subgroupOf MF))) = p :=
    theorem_9_nb_redM_W2_map_mk_H0_MF_card_eq_of_source_sec9
      (M := M) (MF := MF) (U := U) (W1 := W1) (W2 := W2) (H0 := H0)
      (p := p) (q := q) h92 hpDataFull
  exact hcard_eq.trans hcard_H0

public theorem theorem_9_nb_redM_W2_map_mk_K_isCyclic_source_core_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 _H0 K : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      (hKnormal : (K.subgroupOf M).Normal) →
        letI : (K.subgroupOf M).Normal := hKnormal
        let qM : M →* M ⧸ K.subgroupOf M :=
          QuotientGroup.mk' (K.subgroupOf M)
        IsCyclic ((W2.subgroupOf M).map qM) := by
  intro h92 hKnormal
  let : (K.subgroupOf M).Normal := hKnormal
  let qM : M →* M ⧸ K.subgroupOf M := QuotientGroup.mk' (K.subgroupOf M)
  change IsCyclic ((W2.subgroupOf M).map qM)
  have hW2cyc : IsCyclic W2 := by
    rcases h92.typePDefinitionData with
      ⟨_hMFsource, _hW1cyc, _hW1ne, _hW1hall, _hcompMW1, _hUleD,
        _hUnil, _hW1normU, _hcompDU, _hMFnotcyc, _hSecondLe, _hFittingEq,
        _hFittingLeD, _hW2le, hW2cyc, _hW2ne, _hCent, _hHatW⟩
    exact hW2cyc
  have hW2M : W2 ≤ M :=
    W2_le_M_of_hypothesis_9_2_sec9 M MF U W1 W2 q h92
  have hW2sub_cyclic : IsCyclic (W2.subgroupOf M) :=
    (Subgroup.subgroupOfEquivOfLe (H := W2) (K := M) hW2M).isCyclic.mpr hW2cyc
  let : IsCyclic (W2.subgroupOf M) := hW2sub_cyclic
  exact isCyclic_of_surjective
    (f := qM.subgroupMap (W2.subgroupOf M))
    (MonoidHom.subgroupMap_surjective qM (W2.subgroupOf M))

public theorem natCard_ne_one_of_eq_prime_sec9
    {α : Type u} [Finite α] {p : ℕ}
    (hp : Nat.Prime p) :
    Nat.card α = p → Nat.card α ≠ 1 := by
  intro hcard hone
  exact hp.ne_one (by
    rw [← hcard]
    exact hone)

public theorem theorem_9_nb_redM_W2_le_ambientDerived_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      W2 ≤ ambientDerivedSubgroup M := by
  intro h92
  rcases h92.typePDefinitionData with
    ⟨_hMFsource, _hW1cyc, _hW1ne, _hW1hall, _hcompMW1, _hUleD,
      _hUnil, _hW1normU, _hcompDU, _hMFnotCyc, _hSecondLe, _hFittingEq,
      _hFittingLeD, hW2le, _hW2cyc, _hW2ne, _hCent, _hHatW⟩
  intro x hx
  have hSecond_le_D :
      section16SecondDerivedSubgroup M ≤ ambientDerivedSubgroup M := by
    simpa [section16SecondDerivedSubgroup] using
      (section12_ambientDerivedSubgroup_le (G := G)
        (E := ambientDerivedSubgroup M))
  exact hSecond_le_D (hW2le hx).2

public theorem theorem_9_nb_redM_W1_inf_W2_eq_bot_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      W1 ⊓ W2 = ⊥ := by
  intro h92
  rcases h92.typePDefinitionData with
    ⟨_hMFsource, _hW1cyc, _hW1ne, _hW1hall, hcompMW1, _hUleD,
      _hUnil, _hW1normU, _hcompDU, _hMFnotCyc, _hSecondLe, _hFittingEq,
      _hFittingLeD, _hW2le, _hW2cyc, _hW2ne, _hCent, _hHatW⟩
  apply le_antisymm
  · intro x hx
    have hxD : x ∈ ambientDerivedSubgroup M :=
      theorem_9_nb_redM_W2_le_ambientDerived_sec9 M MF U W1 W2 q h92 hx.2
    have hxInf : x ∈ ambientDerivedSubgroup M ⊓ W1 := ⟨hxD, hx.1⟩
    simpa using hcompMW1.2.2.2.le_bot hxInf
  · exact bot_le

public theorem theorem_9_nb_redM_W2_le_centralizer_W1_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      W2 ≤ Subgroup.centralizer (W1 : Set G) := by
  intro h92
  rcases h92.typePDefinitionData with
    ⟨_hMFsource, _hW1cyc, _hW1ne, _hW1hall, _hcompMW1, _hUleD,
      _hUnil, _hW1normU, _hcompDU, _hMFnotCyc, _hSecondLe, _hFittingEq,
      _hFittingLeD, _hW2le, _hW2cyc, _hW2ne, hCent, _hHatW⟩
  intro y hy
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  by_cases hx1 : x = 1
  · simp [hx1]
  · have hyCent : y ∈ elementCentralizerIn (ambientDerivedSubgroup M) x := by
      simpa [hCent x hx hx1] using hy
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyCent.2).symm

public theorem theorem_9_nb_redM_W_internalDirectProduct_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      Section2.IsInternalDirectProduct
        ((W1 ⊔ W2).subgroupOf M) (W1.subgroupOf M) (W2.subgroupOf M) := by
  classical
  intro h92
  have hW2centW1 : W2 ≤ Subgroup.centralizer (W1 : Set G) :=
    theorem_9_nb_redM_W2_le_centralizer_W1_sec9 M MF U W1 W2 q h92
  have hW1infW2 : W1 ⊓ W2 = ⊥ :=
    theorem_9_nb_redM_W1_inf_W2_eq_bot_sec9 M MF U W1 W2 q h92
  rcases h92.typePDefinitionData with
    ⟨_hMFsource, _hW1cyc, _hW1ne, hW1hall, _hcompMW1, _hUleD,
      _hUnil, _hW1normU, _hcompDU, _hMFnotCyc, _hSecondLe, _hFittingEq,
      _hFittingLeD, _hW2le, _hW2cyc, _hW2ne, _hCent, _hHatW⟩
  rcases hW1hall with ⟨hW1M, _hW1HallSub⟩
  have hW2M : W2 ≤ M :=
    W2_le_M_of_hypothesis_9_2_sec9 M MF U W1 W2 q h92
  have hW1_norm_W2 : W1 ≤ Subgroup.normalizer (W2 : Set G) := by
    intro a ha
    rw [Subgroup.mem_normalizer_iff]
    intro y
    constructor
    · intro hy
      have hcomm : a * y = y * a :=
        Subgroup.mem_centralizer_iff.mp (hW2centW1 hy) a ha
      have hconj : a * y * a⁻¹ = y := by
        calc
          a * y * a⁻¹ = y * a * a⁻¹ := by rw [hcomm]
          _ = y := by simp [mul_assoc]
      simpa [hconj] using hy
    · intro hy
      let y' : G := a * y * a⁻¹
      have hy'W2 : y' ∈ W2 := by simpa [y'] using hy
      have hcomm' : a * y' = y' * a :=
        Subgroup.mem_centralizer_iff.mp (hW2centW1 hy'W2) a ha
      have hconj : a⁻¹ * y' * a = y' := by
        have h := congrArg (fun t : G => a⁻¹ * t) hcomm'
        simpa [mul_assoc] using h.symm
      have hy_eq : y = y' := by
        calc
          y = a⁻¹ * y' * a := by simp [y', mul_assoc]
          _ = y' := hconj
      simpa [hy_eq] using hy'W2
  let W : Subgroup G := W1 ⊔ W2
  let W1W : Subgroup W := W1.subgroupOf W
  let W2W : Subgroup W := W2.subgroupOf W
  have : W2W.Normal := by
    simpa [W, W2W] using
      (Subgroup.normal_subgroupOf_sup_of_le_normalizer
        (H := W1) (N := W2) hW1_norm_W2)
  have hW1W_W2W_top : W1W ⊔ W2W = ⊤ := by
    calc
      W1W ⊔ W2W = W.subgroupOf W := by
        symm
        exact Subgroup.subgroupOf_sup
          (A := W1) (A' := W2) (B := W)
          (by simp [W])
          (by simp [W])
      _ = ⊤ := by simp
  refine
    { left_le := ?_
      right_le := ?_
      commute := ?_
      inf_eq_bot := ?_
      mul_surjective := ?_ }
  · intro x hx
    have hxW1 : ((x : M) : G) ∈ W1 := by
      simpa [Subgroup.mem_subgroupOf] using hx
    simpa [Subgroup.mem_subgroupOf] using
      ((le_sup_left : W1 ≤ W1 ⊔ W2) hxW1)
  · intro x hx
    have hxW2 : ((x : M) : G) ∈ W2 := by
      simpa [Subgroup.mem_subgroupOf] using hx
    simpa [Subgroup.mem_subgroupOf] using
      ((le_sup_right : W2 ≤ W1 ⊔ W2) hxW2)
  · intro h hh k hk
    have hhW1 : ((h : M) : G) ∈ W1 := by
      simpa [Subgroup.mem_subgroupOf] using hh
    have hkW2 : ((k : M) : G) ∈ W2 := by
      simpa [Subgroup.mem_subgroupOf] using hk
    apply Subtype.ext
    exact Subgroup.mem_centralizer_iff.mp (hW2centW1 hkW2) ((h : M) : G) hhW1
  · apply le_antisymm
    · intro x hx
      have hxAmb : ((x : M) : G) ∈ W1 ⊓ W2 := by
        constructor
        · simpa [Subgroup.mem_subgroupOf] using hx.1
        · simpa [Subgroup.mem_subgroupOf] using hx.2
      have hxBotG : ((x : M) : G) ∈ (⊥ : Subgroup G) := by
        simpa [hW1infW2] using hxAmb
      ext
      simpa using hxBotG
    · exact bot_le
  · intro c hc
    let cW : W := ⟨((c : M) : G), by simpa [W, Subgroup.mem_subgroupOf] using hc⟩
    have hcSup : cW ∈ W1W ⊔ W2W := by
      rw [hW1W_W2W_top]
      simp
    rcases (Subgroup.mem_sup_of_normal_right (s := W1W) (t := W2W) (x := cW)).1
        hcSup with
      ⟨aW, haW, bW, hbW, hab⟩
    have haW1 : (aW : G) ∈ W1 := by
      simpa [W1W, Subgroup.mem_subgroupOf] using haW
    have hbW2 : (bW : G) ∈ W2 := by
      simpa [W2W, Subgroup.mem_subgroupOf] using hbW
    let aM : M := ⟨(aW : G), hW1M haW1⟩
    let bM : M := ⟨(bW : G), hW2M hbW2⟩
    refine ⟨aM, ?_, bM, ?_, ?_⟩
    · simpa [aM, Subgroup.mem_subgroupOf] using haW1
    · simpa [bM, Subgroup.mem_subgroupOf] using hbW2
    · apply Subtype.ext
      have hval := congrArg (fun z : W => (z : G)) hab
      simpa [aM, bM, cW] using hval.symm

public theorem theorem_9_nb_redM_M_mod_K_quotient_semidirect_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 K : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      (hKnormal : (K.subgroupOf M).Normal) →
        K ≤ ambientDerivedSubgroup M →
          letI : (K.subgroupOf M).Normal := hKnormal
          let qM : M →* M ⧸ K.subgroupOf M :=
            QuotientGroup.mk' (K.subgroupOf M)
          Section2.IsInternalSemidirectProduct
            (⊤ : Subgroup (M ⧸ K.subgroupOf M))
            (((ambientDerivedSubgroup M).subgroupOf M).map qM)
            ((W1.subgroupOf M).map qM) := by
  intro h92 hKnormal hKD
  let : (K.subgroupOf M).Normal := hKnormal
  let qM : M →* M ⧸ K.subgroupOf M := QuotientGroup.mk' (K.subgroupOf M)
  change Section2.IsInternalSemidirectProduct
    (⊤ : Subgroup (M ⧸ K.subgroupOf M))
    (((ambientDerivedSubgroup M).subgroupOf M).map qM)
    ((W1.subgroupOf M).map qM)
  have hNleD : K.subgroupOf M ≤ (ambientDerivedSubgroup M).subgroupOf M := by
    intro x hx
    have hxK : (x : G) ∈ K := by
      simpa [Subgroup.mem_subgroupOf] using hx
    exact hKD hxK
  have hcomp :
      ((ambientDerivedSubgroup M).subgroupOf M).IsComplement' (W1.subgroupOf M) :=
    ambientDerived_W1_isComplement'_subgroupOf_M_of_hypothesis_9_2_sec9
      M MF U W1 W2 q h92
  have hcompQuot :
      (((ambientDerivedSubgroup M).subgroupOf M).map qM).IsComplement'
        ((W1.subgroupOf M).map qM) :=
    isComplement'_map_mk'_of_le_isComplement'
      ((ambientDerivedSubgroup M).subgroupOf M) (W1.subgroupOf M)
      (K.subgroupOf M) hNleD hcomp
  have hDnormal : ((ambientDerivedSubgroup M).subgroupOf M).Normal := by
    simpa using (section12_normalIn_ambientDerivedSubgroup (G := G) (E := M)).2
  let : ((ambientDerivedSubgroup M).subgroupOf M).Normal := hDnormal
  have hDmapNormal :
      (((ambientDerivedSubgroup M).subgroupOf M).map qM).Normal :=
    hDnormal.map qM (QuotientGroup.mk'_surjective (K.subgroupOf M))
  let : (((ambientDerivedSubgroup M).subgroupOf M).map qM).Normal := hDmapNormal
  exact internalSemidirectProduct_top_of_normal_isComplement'_sec9 hcompQuot

public theorem theorem_9_nb_redM_W1_map_mk_K_card_eq_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 K : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      (hKnormal : (K.subgroupOf M).Normal) →
        K ≤ ambientDerivedSubgroup M →
          letI : (K.subgroupOf M).Normal := hKnormal
          Nat.card ((W1.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M))) =
            Nat.card W1 := by
  intro h92 hKnormal hKD
  let : (K.subgroupOf M).Normal := hKnormal
  have hNleD : K.subgroupOf M ≤ (ambientDerivedSubgroup M).subgroupOf M := by
    intro x hx
    have hxK : (x : G) ∈ K := by
      simpa [Subgroup.mem_subgroupOf] using hx
    exact hKD hxK
  have hcomp :
      ((ambientDerivedSubgroup M).subgroupOf M).IsComplement' (W1.subgroupOf M) :=
    ambientDerived_W1_isComplement'_subgroupOf_M_of_hypothesis_9_2_sec9
      M MF U W1 W2 q h92
  have hW1M : W1 ≤ M :=
    W1_le_M_of_hypothesis_9_2_sec9 M MF U W1 W2 q h92
  calc
    Nat.card ((W1.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M)))
        = Nat.card (W1.subgroupOf M) :=
          natCard_map_mk'_eq_of_le_isComplement'
            ((ambientDerivedSubgroup M).subgroupOf M) (W1.subgroupOf M)
            (K.subgroupOf M) hNleD hcomp
    _ = Nat.card W1 := natCard_subgroupOf_eq W1 M hW1M

public theorem theorem_9_nb_redM_W1_map_mk_K_card_ne_one_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 K : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      (hKnormal : (K.subgroupOf M).Normal) →
        K ≤ ambientDerivedSubgroup M →
          letI : (K.subgroupOf M).Normal := hKnormal
          Nat.card ((W1.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M))) ≠ 1 := by
  intro h92 hKnormal hKD
  let : (K.subgroupOf M).Normal := hKnormal
  have hcard :
      Nat.card ((W1.subgroupOf M).map (QuotientGroup.mk' (K.subgroupOf M))) =
        Nat.card W1 :=
    theorem_9_nb_redM_W1_map_mk_K_card_eq_sec9
      M MF U W1 W2 K q h92 hKnormal hKD
  have h92W1 : hypothesis_9_2_statement M MF U W1 W2 (Nat.card W1) :=
    hypothesis_9_2_with_card_W1_sec9 h92
  have hW1prime : Nat.Prime (Nat.card W1) :=
    nat_card_W1_prime_of_hypothesis_9_2_sec9 M MF U W1 W2 h92W1
  intro hcard1
  exact hW1prime.ne_one (by
    rw [← hcard]
    exact hcard1)

public theorem theorem_9_nb_redM_W1_map_mk_K_isCyclic_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 K : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      (hKnormal : (K.subgroupOf M).Normal) →
        letI : (K.subgroupOf M).Normal := hKnormal
        let qM : M →* M ⧸ K.subgroupOf M :=
          QuotientGroup.mk' (K.subgroupOf M)
        IsCyclic ((W1.subgroupOf M).map qM) := by
  intro h92 hKnormal
  let : (K.subgroupOf M).Normal := hKnormal
  let qM : M →* M ⧸ K.subgroupOf M := QuotientGroup.mk' (K.subgroupOf M)
  change IsCyclic ((W1.subgroupOf M).map qM)
  have hW1cyc : IsCyclic W1 := by
    rcases h92.typePDefinitionData with
      ⟨_hMFsource, hW1cyc, _hW1ne, _hW1hall, _hrest⟩
    exact hW1cyc
  have hW1M : W1 ≤ M :=
    W1_le_M_of_hypothesis_9_2_sec9 M MF U W1 W2 q h92
  have hW1sub_cyclic : IsCyclic (W1.subgroupOf M) :=
    (Subgroup.subgroupOfEquivOfLe (H := W1) (K := M) hW1M).isCyclic.mpr hW1cyc
  let : IsCyclic (W1.subgroupOf M) := hW1sub_cyclic
  exact isCyclic_of_surjective
    (f := qM.subgroupMap (W1.subgroupOf M))
    (MonoidHom.subgroupMap_surjective qM (W1.subgroupOf M))

public theorem theorem_9_nb_redM_W1_map_mk_K_isHall_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 K : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      (hKnormal : (K.subgroupOf M).Normal) →
        letI : (K.subgroupOf M).Normal := hKnormal
        let qM : M →* M ⧸ K.subgroupOf M :=
          QuotientGroup.mk' (K.subgroupOf M)
        ∃ π : Set Nat.Primes,
          IsHallSubgroup π ((W1.subgroupOf M).map qM) := by
  intro h92 hKnormal
  let : (K.subgroupOf M).Normal := hKnormal
  let qM : M →* M ⧸ K.subgroupOf M := QuotientGroup.mk' (K.subgroupOf M)
  change ∃ π : Set Nat.Primes, IsHallSubgroup π ((W1.subgroupOf M).map qM)
  rcases h92.typePDefinitionData with
    ⟨_hMFsource, _hW1cyc, _hW1ne, hW1hall, _hcompMW1, _hrest⟩
  rcases hW1hall with ⟨_hW1M, hHall⟩
  exact ⟨subgroupPrimeSet W1,
    isHallSubgroup_map_of_surjective_sec9 hHall qM
      (QuotientGroup.mk'_surjective (K.subgroupOf M))⟩

public theorem theorem_9_nb_redM_M_mod_K_quotient_internalDirectProduct_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 K : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      (hKnormal : (K.subgroupOf M).Normal) →
        K ≤ ambientDerivedSubgroup M →
          letI : (K.subgroupOf M).Normal := hKnormal
          let qM : M →* M ⧸ K.subgroupOf M :=
            QuotientGroup.mk' (K.subgroupOf M)
          Section2.IsInternalDirectProduct
            (((W1 ⊔ W2).subgroupOf M).map qM)
            ((W1.subgroupOf M).map qM)
            ((W2.subgroupOf M).map qM) := by
  classical
  intro h92 hKnormal hKD
  let : (K.subgroupOf M).Normal := hKnormal
  let qM : M →* M ⧸ K.subgroupOf M := QuotientGroup.mk' (K.subgroupOf M)
  change Section2.IsInternalDirectProduct
    (((W1 ⊔ W2).subgroupOf M).map qM)
    ((W1.subgroupOf M).map qM)
    ((W2.subgroupOf M).map qM)
  let Wq : Subgroup (M ⧸ K.subgroupOf M) :=
    ((W1 ⊔ W2).subgroupOf M).map qM
  let W1q : Subgroup (M ⧸ K.subgroupOf M) :=
    (W1.subgroupOf M).map qM
  let W2q : Subgroup (M ⧸ K.subgroupOf M) :=
    (W2.subgroupOf M).map qM
  let Dq : Subgroup (M ⧸ K.subgroupOf M) :=
    ((ambientDerivedSubgroup M).subgroupOf M).map qM
  have hWprod :
      Section2.IsInternalDirectProduct
        ((W1 ⊔ W2).subgroupOf M) (W1.subgroupOf M) (W2.subgroupOf M) :=
    theorem_9_nb_redM_W_internalDirectProduct_sec9 M MF U W1 W2 q h92
  have hsemi :
      Section2.IsInternalSemidirectProduct
        (⊤ : Subgroup (M ⧸ K.subgroupOf M)) Dq W1q := by
    simpa [Dq, W1q, qM] using
      (theorem_9_nb_redM_M_mod_K_quotient_semidirect_sec9
        M MF U W1 W2 K q h92 hKnormal hKD)
  have hW2Dsub :
      W2.subgroupOf M ≤ (ambientDerivedSubgroup M).subgroupOf M := by
    intro x hx
    have hxW2 : ((x : M) : G) ∈ W2 := by
      simpa [Subgroup.mem_subgroupOf] using hx
    have hxD : ((x : M) : G) ∈ ambientDerivedSubgroup M :=
      theorem_9_nb_redM_W2_le_ambientDerived_sec9 M MF U W1 W2 q h92 hxW2
    simpa [Subgroup.mem_subgroupOf] using hxD
  have hW2q_le_Dq : W2q ≤ Dq := by
    intro x hx
    rcases hx with ⟨y, hyW2, hxy⟩
    exact ⟨y, hW2Dsub hyW2, hxy⟩
  refine
    { left_le := ?_
      right_le := ?_
      commute := ?_
      inf_eq_bot := ?_
      mul_surjective := ?_ }
  · intro x hx
    rcases hx with ⟨y, hyW1, hxy⟩
    exact ⟨y, hWprod.left_le hyW1, hxy⟩
  · intro x hx
    rcases hx with ⟨y, hyW2, hxy⟩
    exact ⟨y, hWprod.right_le hyW2, hxy⟩
  · intro h hh k hk
    rcases hh with ⟨h0, hh0, hqh⟩
    rcases hk with ⟨k0, hk0, hqk⟩
    have hcomm : h0 * k0 = k0 * h0 :=
      hWprod.commute h0 hh0 k0 hk0
    calc
      h * k = qM h0 * qM k0 := by rw [← hqh, ← hqk]
      _ = qM (h0 * k0) := by rw [map_mul]
      _ = qM (k0 * h0) := by rw [hcomm]
      _ = qM k0 * qM h0 := by rw [map_mul]
      _ = k * h := by rw [← hqh, ← hqk]
  · apply le_antisymm
    · intro x hx
      have hxDq : x ∈ Dq := hW2q_le_Dq hx.2
      have hxInf : x ∈ Dq ⊓ W1q := ⟨hxDq, hx.1⟩
      have hxBot : x ∈ (⊥ : Subgroup (M ⧸ K.subgroupOf M)) := by
        simpa [hsemi.inf_eq_bot] using hxInf
      simpa using hxBot
    · exact bot_le
  · intro c hc
    rcases hc with ⟨c0, hc0, hqc⟩
    rcases hWprod.mul_surjective c0 hc0 with
      ⟨h0, hh0, k0, hk0, hc0eq⟩
    refine ⟨qM h0, ⟨h0, hh0, rfl⟩, qM k0, ⟨k0, hk0, rfl⟩, ?_⟩
    calc
      c = qM c0 := hqc.symm
      _ = qM (h0 * k0) := by rw [hc0eq]
      _ = qM h0 * qM k0 := by rw [map_mul]

public theorem theorem_9_nb_redM_M_mod_K_quotient_W_odd_sec9
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    (M W1 W2 K : Subgroup G)
    (hKnormal : (K.subgroupOf M).Normal) :
    letI : (K.subgroupOf M).Normal := hKnormal
    let qM : M →* M ⧸ K.subgroupOf M :=
      QuotientGroup.mk' (K.subgroupOf M)
    Odd (Nat.card (((W1 ⊔ W2).subgroupOf M).map qM)) := by
  intro
  let qM : M →* M ⧸ K.subgroupOf M := QuotientGroup.mk' (K.subgroupOf M)
  change Odd (Nat.card (((W1 ⊔ W2).subgroupOf M).map qM))
  have hWq_dvd_quot :
      Nat.card (((W1 ⊔ W2).subgroupOf M).map qM) ∣
        Nat.card (M ⧸ K.subgroupOf M) :=
    Subgroup.card_subgroup_dvd_card (((W1 ⊔ W2).subgroupOf M).map qM)
  have hquot_dvd_M :
      Nat.card (M ⧸ K.subgroupOf M) ∣ Nat.card M :=
    Subgroup.card_quotient_dvd_card (K.subgroupOf M)
  have hM_dvd_G : Nat.card M ∣ Nat.card G :=
    Subgroup.card_subgroup_dvd_card M
  exact Odd.of_dvd_nat IsMinCE.odd_order
    (hWq_dvd_quot.trans (hquot_dvd_M.trans hM_dvd_G))

public theorem theorem_9_nb_redM_centralizerIn_ambientDerived_subgroupOf_M_eq_W2_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      ∀ x : W1.subgroupOf M, x ≠ 1 →
        Section2.centralizerIn ((ambientDerivedSubgroup M).subgroupOf M) (x : M) =
          W2.subgroupOf M := by
  intro h92 x hx
  rcases h92.typePDefinitionData with
    ⟨_hMFsource, _hW1cyc, _hW1ne, _hW1hall, _hcompMW1, _hUleD,
      _hUnil, _hW1normU, _hcompDU, _hMFnotCyc, _hSecondLe, _hFittingEq,
      _hFittingLeD, _hW2le, _hW2cyc, _hW2ne, hCent, _hHatW⟩
  have hxW1 : ((x : M) : G) ∈ W1 :=
    Subgroup.mem_subgroupOf.mp x.property
  have hxGne : ((x : M) : G) ≠ 1 := by
    intro hxG
    have hxM : (x : M) = 1 := Subtype.ext hxG
    exact hx (Subtype.ext hxM)
  ext y
  constructor
  · intro hy
    have hyDG : ((y : M) : G) ∈ ambientDerivedSubgroup M := by
      simpa [Subgroup.mem_subgroupOf] using hy.1
    have hyCommM : y * (x : M) = (x : M) * y :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2
    have hyCommG :
        ((y : M) : G) * ((x : M) : G) =
          ((x : M) : G) * ((y : M) : G) :=
      congrArg Subtype.val hyCommM
    have hyCentG :
        ((y : M) : G) ∈
          elementCentralizerIn (ambientDerivedSubgroup M) ((x : M) : G) :=
      ⟨hyDG, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hyCommG⟩
    have hyW2G : ((y : M) : G) ∈ W2 := by
      simpa [hCent ((x : M) : G) hxW1 hxGne] using hyCentG
    simpa [Subgroup.mem_subgroupOf] using hyW2G
  · intro hy
    have hyW2G : ((y : M) : G) ∈ W2 := by
      simpa [Subgroup.mem_subgroupOf] using hy
    have hyCentG :
        ((y : M) : G) ∈
          elementCentralizerIn (ambientDerivedSubgroup M) ((x : M) : G) := by
      simpa [hCent ((x : M) : G) hxW1 hxGne] using hyW2G
    constructor
    · simpa [Subgroup.mem_subgroupOf] using hyCentG.1
    · have hyCommG :
          ((y : M) : G) * ((x : M) : G) =
            ((x : M) : G) * ((y : M) : G) :=
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyCentG.2
      have hyCommM : y * (x : M) = (x : M) * y := by
        apply Subtype.ext
        exact hyCommG
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hyCommM

public theorem theorem_9_nb_redM_M_mod_K_quotient_centralizer_sec9
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 K : Subgroup G)
    (q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      (hKnormal : (K.subgroupOf M).Normal) →
        K ≤ ambientDerivedSubgroup M →
          letI : (K.subgroupOf M).Normal := hKnormal
          let qM : M →* M ⧸ K.subgroupOf M :=
            QuotientGroup.mk' (K.subgroupOf M)
          ∀ x : (W1.subgroupOf M).map qM, x ≠ 1 →
            Section2.centralizerIn
              (((ambientDerivedSubgroup M).subgroupOf M).map qM)
              (x : M ⧸ K.subgroupOf M) =
              (W2.subgroupOf M).map qM := by
  classical
  intro h92 hKnormal hKD
  let : (K.subgroupOf M).Normal := hKnormal
  let qM : M →* M ⧸ K.subgroupOf M := QuotientGroup.mk' (K.subgroupOf M)
  change ∀ x : (W1.subgroupOf M).map qM, x ≠ 1 →
    Section2.centralizerIn
      (((ambientDerivedSubgroup M).subgroupOf M).map qM)
      (x : M ⧸ K.subgroupOf M) =
      (W2.subgroupOf M).map qM
  have hP : Section8.typePDefinitionData M MF U W1 W2 := h92.typePDefinitionData
  have hDleM : ambientDerivedSubgroup M ≤ M := section12_ambientDerivedSubgroup_le
  have hDnormal : ((ambientDerivedSubgroup M).subgroupOf M).Normal := by
    simpa using (section12_normalIn_ambientDerivedSubgroup (G := G) (E := M)).2
  let : ((ambientDerivedSubgroup M).subgroupOf M).Normal := hDnormal
  have hsolvD : Group.IsSolvable (ambientDerivedSubgroup M) :=
    typePDefinitionData_ambientDerived_solvable_sec9 hP
  have hsolvDsub : Group.IsSolvable ((ambientDerivedSubgroup M).subgroupOf M) := by
    let e := Subgroup.subgroupOfEquivOfLe (H := ambientDerivedSubgroup M)
      (K := M) hDleM
    let : Group.IsSolvable (ambientDerivedSubgroup M) := hsolvD
    exact Group.isSolvable_of_isSolvable_injective
      (f := e.toMonoidHom) e.injective
  have hDcard :
      Nat.card ((ambientDerivedSubgroup M).subgroupOf M) =
        Nat.card (ambientDerivedSubgroup M) :=
    natCard_subgroupOf_eq (ambientDerivedSubgroup M) M hDleM
  have hW1M : W1 ≤ M :=
    W1_le_M_of_hypothesis_9_2_sec9 M MF U W1 W2 q h92
  have hW1card : Nat.card (W1.subgroupOf M) = Nat.card W1 :=
    natCard_subgroupOf_eq W1 M hW1M
  have hcopW1D :
      Nat.Coprime (Nat.card W1) (Nat.card (ambientDerivedSubgroup M)) :=
    typePDefinitionData_W1_card_coprime_ambientDerived_sec9 hP
  have hcopD_W1sub :
      Nat.Coprime (Nat.card ((ambientDerivedSubgroup M).subgroupOf M))
        (Nat.card (W1.subgroupOf M)) := by
    rw [hDcard, hW1card]
    exact hcopW1D.symm
  have hcentW1 :
      ∀ x : W1.subgroupOf M, x ≠ 1 →
        Section2.centralizerIn ((ambientDerivedSubgroup M).subgroupOf M) (x : M) =
          W2.subgroupOf M :=
    theorem_9_nb_redM_centralizerIn_ambientDerived_subgroupOf_M_eq_W2_sec9
      M MF U W1 W2 q h92
  intro r hr
  apply le_antisymm
  · intro y hy
    have hyElem :
        y ∈ elementCentralizerIn
          (((ambientDerivedSubgroup M).subgroupOf M).map qM)
          (r : M ⧸ K.subgroupOf M) := by
      simpa [Section2.centralizerIn, Section2.elementCentralizer,
        elementCentralizerIn] using hy
    rcases r.property with ⟨w, hwW1, hwq⟩
    have hw_sub_ne : (⟨w, hwW1⟩ : W1.subgroupOf M) ≠ 1 := by
      intro hwone
      apply hr
      apply Subtype.ext
      calc
        (r : M ⧸ K.subgroupOf M) = qM w := hwq.symm
        _ = 1 := by
          have hwoneM : w = 1 := congrArg Subtype.val hwone
          simp [qM, hwoneM]
    let R0 : Subgroup M := Subgroup.zpowers w
    have hR0_le_W1 : R0 ≤ W1.subgroupOf M :=
      (Subgroup.zpowers_le).2 hwW1
    have hR0normD :
        R0 ≤ Subgroup.normalizer (((ambientDerivedSubgroup M).subgroupOf M) : Set M) := by
      exact hR0_le_W1.trans
        (Subgroup.le_normalizer_of_normal
          (H := (ambientDerivedSubgroup M).subgroupOf M))
    have hR0card_dvd_W1 : Nat.card R0 ∣ Nat.card (W1.subgroupOf M) := by
      rw [← natCard_subgroupOf_eq R0 (W1.subgroupOf M) hR0_le_W1]
      exact Subgroup.card_subgroup_dvd_card (R0.subgroupOf (W1.subgroupOf M))
    have hcopDR0 :
        Nat.Coprime (Nat.card ((ambientDerivedSubgroup M).subgroupOf M))
          (Nat.card R0) :=
      Nat.Coprime.of_dvd_right hR0card_dvd_W1 hcopD_W1sub
    have hKinv : ∀ r0 : R0, ∀ x ∈ K.subgroupOf M,
        (r0 : M) * x * (r0 : M)⁻¹ ∈ K.subgroupOf M := by
      intro r0 x hx
      exact (inferInstance : (K.subgroupOf M).Normal).conj_mem x hx (r0 : M)
    have hcentSubQuot :
        subgroupCentralizerIn
            (((ambientDerivedSubgroup M).subgroupOf M).map qM) (R0.map qM) =
          (subgroupCentralizerIn ((ambientDerivedSubgroup M).subgroupOf M) R0).map qM :=
      subgroupCentralizerIn_map_mk'_eq_map_of_solvable_coprime
        ((ambientDerivedSubgroup M).subgroupOf M) R0 (K.subgroupOf M)
        hR0normD hsolvDsub hcopDR0 hKinv
    have hySub :
        y ∈ subgroupCentralizerIn
          (((ambientDerivedSubgroup M).subgroupOf M).map qM) (R0.map qM) := by
      refine ⟨hyElem.1, ?_⟩
      change y ∈ Subgroup.centralizer
        ((R0.map qM : Subgroup (M ⧸ K.subgroupOf M)) :
          Set (M ⧸ K.subgroupOf M))
      rw [Subgroup.mem_centralizer_iff]
      intro z hz
      rcases hz with ⟨b, hbR0, hbz⟩
      rcases Subgroup.mem_zpowers_iff.mp hbR0 with ⟨n, hn⟩
      have hcomm_r :
          y * (r : M ⧸ K.subgroupOf M) =
            (r : M ⧸ K.subgroupOf M) * y :=
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyElem.2
      have hcomm_qw : Commute y (qM w) := by
        change y * qM w = qM w * y
        rw [hwq]
        exact hcomm_r
      have hcomm_qb : Commute y (qM b) := by
        rw [← hn]
        simpa [qM] using hcomm_qw.zpow_right n
      calc
        z * y = qM b * y := by rw [hbz]
        _ = y * qM b := hcomm_qb.eq.symm
        _ = y * z := by rw [hbz]
    have hymap :
        y ∈ (subgroupCentralizerIn ((ambientDerivedSubgroup M).subgroupOf M) R0).map qM := by
      simpa [hcentSubQuot] using hySub
    rcases hymap with ⟨z, hzcent, hzy⟩
    have hcent_w :
        elementCentralizerIn ((ambientDerivedSubgroup M).subgroupOf M) w =
          W2.subgroupOf M := by
      simpa [Section2.centralizerIn, Section2.elementCentralizer,
        elementCentralizerIn] using hcentW1 ⟨w, hwW1⟩ hw_sub_ne
    have hzElem :
        z ∈ elementCentralizerIn ((ambientDerivedSubgroup M).subgroupOf M) w := by
      refine ⟨hzcent.1, ?_⟩
      apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
      have hcomm : w * z = z * w :=
        Subgroup.mem_centralizer_iff.mp hzcent.2 w (Subgroup.mem_zpowers w)
      exact hcomm.symm
    have hzW2 : z ∈ W2.subgroupOf M := by
      simpa [hcent_w] using hzElem
    exact ⟨z, hzW2, hzy⟩
  · intro y hy
    rcases r.property with ⟨w, hwW1, hwq⟩
    rcases hy with ⟨z, hzW2, hzy⟩
    have hw_sub_ne : (⟨w, hwW1⟩ : W1.subgroupOf M) ≠ 1 := by
      intro hwone
      apply hr
      apply Subtype.ext
      calc
        (r : M ⧸ K.subgroupOf M) = qM w := hwq.symm
        _ = 1 := by
          have hwoneM : w = 1 := congrArg Subtype.val hwone
          simp [qM, hwoneM]
    have hcent_w :
        elementCentralizerIn ((ambientDerivedSubgroup M).subgroupOf M) w =
          W2.subgroupOf M := by
      simpa [Section2.centralizerIn, Section2.elementCentralizer,
        elementCentralizerIn] using hcentW1 ⟨w, hwW1⟩ hw_sub_ne
    have hzElem :
        z ∈ elementCentralizerIn ((ambientDerivedSubgroup M).subgroupOf M) w := by
      simpa [hcent_w] using hzW2
    have hyD : y ∈ (((ambientDerivedSubgroup M).subgroupOf M).map qM) :=
      ⟨z, hzElem.1, hzy⟩
    have hcomm_zw : z * w = w * z :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hzElem.2
    have hycomm :
        y * (r : M ⧸ K.subgroupOf M) =
          (r : M ⧸ K.subgroupOf M) * y := by
      calc
        y * (r : M ⧸ K.subgroupOf M) = qM z * qM w := by rw [hzy, hwq]
        _ = qM (z * w) := by rw [map_mul]
        _ = qM (w * z) := by rw [hcomm_zw]
        _ = qM w * qM z := by rw [map_mul]
        _ = (r : M ⧸ K.subgroupOf M) * y := by rw [hzy, hwq]
    refine ⟨hyD, ?_⟩
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hycomm

public theorem theorem_9_nb_redM_M_mod_K_hypothesis_4_2_sec9
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    (M MF U W1 W2 H0 K : Subgroup G)
    (p q : ℕ) :
    hypothesis_9_2_statement M MF U W1 W2 q →
      H0 ≤ MF →
        Nat.Prime p →
          (∃ hp : Nat.Primes,
            hp.val = p ∧
              hoReductionData M MF U W2 H0 hp ∧
                quotientChiefFactorData_9_6 M MF H0 W1 hp) →
            (hKnormal : (K.subgroupOf M).Normal) →
              K ≤ ambientDerivedSubgroup M →
                K ⊓ MF = H0 →
                  letI : (K.subgroupOf M).Normal := hKnormal
                  let qM : M →* M ⧸ K.subgroupOf M :=
                    QuotientGroup.mk' (K.subgroupOf M)
                  Section4.hypothesis_4_2_statement
                    (((ambientDerivedSubgroup M).subgroupOf M).map qM)
                    ((W1.subgroupOf M).map qM)
                    ((W2.subgroupOf M).map qM)
                    (((W1 ⊔ W2).subgroupOf M).map qM) := by
  intro h92 hH0MF hpprime hpData hKnormal hKD hKinf
  let : (K.subgroupOf M).Normal := hKnormal
  let qM : M →* M ⧸ K.subgroupOf M := QuotientGroup.mk' (K.subgroupOf M)
  change Section4.hypothesis_4_2_statement
    (((ambientDerivedSubgroup M).subgroupOf M).map qM)
    ((W1.subgroupOf M).map qM)
    ((W2.subgroupOf M).map qM)
    (((W1 ⊔ W2).subgroupOf M).map qM)
  have hdirect :
      Section2.IsInternalDirectProduct
        (((W1 ⊔ W2).subgroupOf M).map qM)
        ((W1.subgroupOf M).map qM)
        ((W2.subgroupOf M).map qM) :=
    theorem_9_nb_redM_M_mod_K_quotient_internalDirectProduct_sec9
      M MF U W1 W2 K q h92 hKnormal hKD
  exact
    ⟨theorem_9_nb_redM_M_mod_K_quotient_semidirect_sec9
        M MF U W1 W2 K q h92 hKnormal hKD,
      theorem_9_nb_redM_W1_map_mk_K_isHall_sec9
        M MF U W1 W2 K q h92 hKnormal,
      theorem_9_nb_redM_W1_map_mk_K_isCyclic_sec9
        M MF U W1 W2 K q h92 hKnormal,
      theorem_9_nb_redM_W1_map_mk_K_card_ne_one_sec9
        M MF U W1 W2 K q h92 hKnormal hKD,
      theorem_9_nb_redM_W2_map_mk_K_isCyclic_source_core_sec9
        M MF U W1 W2 H0 K q h92 hKnormal,
      natCard_ne_one_of_eq_prime_sec9 hpprime
        (theorem_9_nb_redM_W2_map_mk_K_card_eq_source_core_sec9
          M MF U W1 W2 H0 K p q h92 hH0MF hpprime hpData hKnormal hKD hKinf),
      theorem_9_nb_redM_M_mod_K_quotient_centralizer_sec9
        M MF U W1 W2 K q h92 hKnormal hKD,
      hdirect.left_le,
      hdirect.right_le,
      hdirect,
      theorem_9_nb_redM_M_mod_K_quotient_W_odd_sec9
        M W1 W2 K hKnormal⟩



end CFSG.Section9
