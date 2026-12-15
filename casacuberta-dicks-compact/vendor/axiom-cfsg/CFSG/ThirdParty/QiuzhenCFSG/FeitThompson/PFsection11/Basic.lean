/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection11/Basic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.LinearAlgebra.BlockElementaryMap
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection10.Basic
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

/-!
# Peterfalvi, Section 11: basic notation

This file records book-facing vocabulary for Peterfalvi, Section 11,
`Maximal Subgroups of Types III and IV`.
-/

noncomputable section

open scoped BigOperators

attribute [local instance] Fintype.ofFinite

namespace CFSG.Section11

universe u

/-- PF Hypothesis `(11.2)`. -/
@[expose] public def hypothesis_11_2_data
    {G : Type u} [Group G] [Finite G]
    (M MF H U C H0 W1 W2 : Subgroup G)
    (S : Finset (Section1.ClassFunction M))
    (τ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G)
    (p q : ℕ) : Prop :=
  Section10.hypothesis_10_1_supported_data
      M MF W1 W2 (section16HatW W1 W2) S τ ∧
    H = MF ∧
    (section16TypeIII M MF ∨ section16TypeIV M MF) ∧
    H ≤ ambientDerivedSubgroup M ∧
    U ≤ ambientDerivedSubgroup M ∧
    C = subgroupCentralizerIn U H ∧
    H0 ≤ H ∧
    section10NormalIn H0 M ∧
    Nat.Prime p ∧
    (∃ hH0H : (H0.subgroupOf H).Normal,
      letI : (H0.subgroupOf H).Normal := hH0H
      Nontrivial (H ⧸ H0.subgroupOf H) ∧
        IsElementaryAbelian p (H ⧸ H0.subgroupOf H)) ∧
    IsChiefFactor (H0.subgroupOf M) (H.subgroupOf M) ∧
    ¬ ⁅U, H⁆ ≤ H0 ∧
    p = Nat.card W2 ∧
    q = Nat.card W1 ∧
    Section8.typePDefinitionData M MF U W1 W2 ∧
    Odd (Nat.card M) ∧
    Section9.hypothesis_9_2_statement M MF U W1 W2 q

/-- The book subfamily `S(X)`. -/
@[expose] public def section11Subfamily
    {G : Type u} [Group G] [Finite G]
    {M : Subgroup G}
    (X : Subgroup G)
    (S SX : Finset (Section1.ClassFunction M)) : Prop :=
  X ≤ M ∧
    ∀ χ : Section1.ClassFunction M,
      χ ∈ SX ↔ χ ∈ S ∧ Section1.subgroupInKernel' χ (X.subgroupOf M)

/-- The coherent normal-subgroup situation of PF `(11.4)`. -/
@[expose] public def coherentNormalSubgroupData
    {G : Type u} [Group G] [Finite G]
    (M H1 : Subgroup G)
    (S S1 : Finset (Section1.ClassFunction M))
    (τ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G) : Prop :=
  section10NormalIn H1 M ∧
    H1 < ambientDerivedSubgroup M ∧
    section11Subfamily H1 S S1 ∧
    Section6.coherentFamily S1 τ

/-- The case `(9.7)(b)` information as reused in Section 11. -/
@[expose] public def case_9_7_b_for_section11
    {G : Type u} [Group G] [Finite G]
    (M MF U W1 W2 H0 C : Subgroup G)
    (p q u : ℕ) : Prop :=
  Section9.case_9_7_b_data M MF U W1 W2 H0 C p q u

/-- A finite family is the image of a character family under a linear map. -/
@[expose] public def transformedSubfamily
    {G : Type u} [Group G] [Finite G]
    {M : Subgroup G}
    (S : Finset (Section1.ClassFunction M))
    (Sτ : Finset (Section1.ClassFunction G))
    (τ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G) : Prop :=
  ∀ ψ : Section1.ClassFunction G,
    ψ ∈ Sτ ↔ ∃ χ : Section1.ClassFunction M, χ ∈ S ∧ ψ = τ χ

/-- The image `(Irr W)^σ` used in PF `(11.8)` and `(11.9)`. -/
@[expose] public def transformedIrreducibleFamily
    {G L : Type u} [Group G] [Finite G] [Group L] [Finite L]
    (R : Finset (Section1.ClassFunction G))
    (σ : Section1.ClassFunction L →ₗ[ℂ] Section1.ClassFunction G) : Prop :=
  ∀ ψ : Section1.ClassFunction G,
    ψ ∈ R ↔
      ∃ ω : Section1.ClassFunction L,
        Section1.IsIrreducibleCharacterOnGroup ω ∧ ψ = σ ω

/-- The non-orthogonality assertion in PF `(11.8)`. -/
@[expose] public def theorem_11_8_nonorthogonality
    {G : Type u} [Group G] [Finite G]
    {I : Type*} [Fintype I]
    {M : Subgroup G}
    (R : Finset (Section1.ClassFunction G))
    (τ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G)
    (ζ μ0 : Section1.ClassFunction M)
    (ω0 : I → Section1.ClassFunction G) : Prop :=
  ¬ Section5.orthogonalToFinset R
      (τ (μ0 - ζ) - Finset.sum Finset.univ fun i : I => ω0 i)

/--
The character-counting facts used in PF `(11.8.1)`: PF `(9.8)` and `(9.9)`
give a non-base column of degree `q * u`, and the Frobenius action on `U/C`
gives `|S(HC)| = (u - 1) / q`.
-/
@[expose] public def theorem_11_8_1_characterCountData
    {G : Type u} [Group G] [Finite G]
    {I J : Type*} [Fintype I]
    {M : Subgroup G}
    (S1 : Finset (Section1.ClassFunction M))
    (j0 : J)
    (μ : I → J → Section1.ClassFunction M)
    (q u : ℕ) : Prop :=
  (∃ j : J, j ≠ j0 ∧
    Section1.degree (Section10.muColumn μ j) = (q * u : ℂ)) ∧
    u = S1.card * q + 1 ∧
    S1.card = (u - 1) / q

/-- The expansion alternative in PF `(11.8.2)`. -/
@[expose] public def theorem_11_8_2_expansionData
    {G : Type u} [Group G] [Finite G]
    {M : Subgroup G}
    (S1τ : Finset (Section1.ClassFunction G))
    (τ τ₁ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G)
    (α ζ : Section1.ClassFunction M)
    (X : Section1.ClassFunction G)
    (ωij ωi0 : Section1.ClassFunction G)
    (a n : ℕ) : Prop :=
  τ α =
      X - (n : ℂ) • τ₁ ζ +
        (a : ℂ) • (Finset.sum S1τ (fun psi => psi)) ∧
    Section5.orthogonalToFinset S1τ X ∧
    Theory.Character.IsVirtualCharacter X ∧
    (a = 0 ∨ a = 1 ∨ a = 2) ∧
    ((a = 0 ∨ a = 2) → X = ωij - ωi0)

/--
The projection and norm-bound data used in PF `(11.8.2)`.  The source proof
constructs `X` and an integer coefficient `a`, proves orthogonality and
virtuality, then uses the `(11.8.1)` arithmetic to obtain `a ≤ 2`.
-/
@[expose] public def theorem_11_8_2_projectionData
    {G : Type u} [Group G] [Finite G]
    {M : Subgroup G}
    (S1τ : Finset (Section1.ClassFunction G))
    (τ τ₁ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G)
    (α ζ : Section1.ClassFunction M)
    (X : Section1.ClassFunction G)
    (ωij ωi0 : Section1.ClassFunction G)
    (a n : ℕ) : Prop :=
  τ α =
      X - (n : ℂ) • τ₁ ζ +
        (a : ℂ) • (Finset.sum S1τ (fun psi => psi)) ∧
    Section5.orthogonalToFinset S1τ X ∧
    Theory.Character.IsVirtualCharacter X ∧
    a ≤ 2 ∧
    ((a = 0 ∨ a = 2) → X = ωij - ωi0)

/-- The real, index-independent function in PF `(11.8.3)`. -/
@[expose] public def theorem_11_8_3_betaData
    {G : Type u} [Group G] [Finite G]
    {M : Subgroup G}
    {I J : Type*} [Fintype I] [Fintype J]
    (τ τ₁ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G)
    (α : I → J → Section1.ClassFunction M)
    (ω : I → J → Section1.ClassFunction G)
    (ω0 : I → Section1.ClassFunction G)
    (ζ : Section1.ClassFunction M)
    (n : ℕ)
    (j0 : J)
    (β : I → J → Section1.ClassFunction G) : Prop :=
    (∀ i j, j ≠ j0 →
    β i j = τ (α i j) - (ω i j - ω0 i) + (n : ℂ) • τ₁ ζ) ∧
    (∃ β0 : Section1.ClassFunction G, ∀ i j, j ≠ j0 → β i j = β0) ∧
    ∀ i j, j ≠ j0 → Section1.conjugateCharacter (β i j) = β i j

/--
The conjugacy/reality input in PF `(11.8.3)`, after the index-independence
part has identified the canonical expression for `β`.  The TeX proof derives
this from `(3.9.a)`, `(4.3.b)`, and `(5.9)`.
-/
@[expose] public def theorem_11_8_3_realityData
    {G : Type u} [Group G] [Finite G]
    {M : Subgroup G}
    {I J : Type*}
    (τ τ₁ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G)
    (μ : I → J → Section1.ClassFunction M)
    (ω : I → J → Section1.ClassFunction G)
    (ω0 : I → Section1.ClassFunction G)
    (ζ : Section1.ClassFunction M)
    (n : ℕ)
    (δ : ℤ)
    (j0 : J) : Prop :=
  ∀ i j, j ≠ j0 →
    Section1.conjugateCharacter
        (τ (Section10.alphaChar μ ζ n δ j0 i j) -
          (ω i j - ω0 i) + (n : ℂ) • τ₁ ζ) =
      τ (Section10.alphaChar μ ζ n δ j0 i j) -
        (ω i j - ω0 i) + (n : ℂ) • τ₁ ζ

/--
The norm-one replacement step in PF `(11.8.4)`.  After writing
`(μ₀ - ζ)^τ` as the base-column sum minus a residual `χ`, the source proof
shows that `χ` is either the current image `ζ^{τ₁}` or can be made that image
after replacing the coherent extension on `S₁`.
-/
@[expose] public def theorem_11_8_4_replacementData
    {G : Type u} [Group G] [Finite G]
    {M : Subgroup G}
    {I : Type*} [Fintype I]
    (S1 : Finset (Section1.ClassFunction M))
    (τ τ₁ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G)
    (ζ μ0 : Section1.ClassFunction M)
    (ω0 : I → Section1.ClassFunction G) : Prop :=
  ∃ χ : Section1.ClassFunction G,
    τ (μ0 - ζ) = Finset.sum Finset.univ (fun i : I => ω0 i) - χ ∧
      (χ = τ₁ ζ ∨
        ∃ τ₁' : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G,
          Section7.isCoherentExtension S1 τ τ₁' ∧ χ = τ₁' ζ)

/--
The scalar-product facts used in PF `(11.8.5)`: the source computation makes
`a` even, and PF `(5.3.b)` rules out the remaining nonzero even alternative.
-/
@[expose] public def theorem_11_8_5_scalarData (a : ℕ) : Prop :=
  Even a ∧ a ≠ 2

/-- The contradiction data assembled in the final step of PF `(11.8)`. -/
@[expose] public def theorem_11_8_6_contradictionData
    {G : Type u} [Group G] [Finite G]
    {W : Type u} [Group W] [Finite W]
    {M : Subgroup G}
    {I J : Type*} [Fintype I]
    (S1 S2 SC : Finset (Section1.ClassFunction M))
    (S1τ S2τ : Finset (Section1.ClassFunction G))
    (σ : Section1.ClassFunction W →ₗ[ℂ] Section1.ClassFunction G)
    (τ τ₁ τ₂ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G)
    (ζ : Section1.ClassFunction M)
    (j0 : J)
    (μ : I → J → Section1.ClassFunction M)
    (ω : I → J → Section1.ClassFunction W)
    (d : ℕ) : Prop :=
  (∀ χ : Section1.ClassFunction M, χ ∈ S2 ↔ χ ∈ SC ∧ χ ∉ S1) ∧
    SC = S1 ∪ S2 ∧
    transformedSubfamily S1 S1τ τ₁ ∧
    transformedSubfamily S2 S2τ τ₂ ∧
    Section5.orthogonalFinsets S1τ S2τ ∧
    Section6.coherentFamily S2 τ ∧
    ∀ j : J, j ≠ j0 →
      Section10.muColumn μ j ∈ S2 ∧
        τ (Section10.muColumn μ j - (d : ℂ) • ζ) =
            τ₂ (Section10.muColumn μ j) - (d : ℂ) • τ₁ ζ ∧
          τ₂ (Section10.muColumn μ j) = Finset.sum Finset.univ fun i : I => σ (ω i j)

end CFSG.Section11
