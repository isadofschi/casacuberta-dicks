/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallIndexCases.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section1
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Mackey
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection10.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection11.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection12.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_b
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_c
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardH
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCharacterDecomposition
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCharacterRelations
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallDefs
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallDegreeArithmetic
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallHall
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallIndexProductArithmetic
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallInducedCharacters
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallLinearCharacters
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallPairCountCharacterFormula
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallPairCountPairings
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallSignedDegree
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallTransferredCharacters
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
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
public import Mathlib.Algebra.Field.ULift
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
public import Mathlib.Algebra.Ring.Int.Parity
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
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# The two index cases in the Brauer--Suzuki--Wall argument

This module performs Bender's character comparison from
`refs/bender-bsw.tex`, lines 129--212.  The direct pair-count pairings and
Suzuki's irreducible expansion determine the character values at the
distinguished involution and then the two possible values of `|G : H|`.
-/

namespace CFSG.GorensteinWalter

noncomputable section

universe u

open Theory.Character
open BenderGlauberman

attribute [local instance] Fintype.ofFinite

/-- If `4 < |K|`, Bender's character calculation forces the two possible
values of the index of the involution centralizer. -/
public theorem BrauerSuzukiWallHypotheses.index_cases
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (hk : 4 < Nat.card h.K) :
    h.H.index =
        (2 * Nat.card h.K + 1) * (Nat.card h.K + 1) ∨
      h.H.index =
        (2 * Nat.card h.K - 1) * (Nat.card h.K - 1) := by
  classical
  obtain ⟨rhoHom, sigmaHom, hrho, hsigma, hrhoT, hsigmaT,
      hrhoSq, hsigmaSq⟩ := h.exists_linearCharacters_of_four_lt_card_K hk
  let rho : ClassFunction h.K := LambdaChar rhoHom
  let sigma : ClassFunction h.K := LambdaChar sigmaHom
  change IsLinearCharacter rho at hrho
  change IsLinearCharacter sigma at hsigma
  change rho ⟨h.t, h.t_mem_K⟩ = 1 at hrhoT
  change sigma ⟨h.t, h.t_mem_K⟩ = -1 at hsigmaT
  have hnotFixed (chi : h.K →* ℂˣ) (hchiSq : chi ^ 2 ≠ 1) :
      ¬ ∀ x : h.K, LambdaChar chi x⁻¹ = LambdaChar chi x := by
    intro hfix
    apply hchiSq
    apply MonoidHom.ext
    intro x
    have hunit : chi x⁻¹ = chi x := Units.ext (hfix x)
    have hxmul : chi x * chi x = 1 := by
      nth_rw 1 [← hunit]
      rw [map_inv]
      exact inv_mul_cancel (chi x)
    simpa [pow_two] using hxmul
  have hrhoNot : ¬ ∀ x : h.K, rho x⁻¹ = rho x := by
    simpa [rho] using hnotFixed rhoHom hrhoSq
  have hsigmaNot : ¬ ∀ x : h.K, sigma x⁻¹ = sigma x := by
    simpa [sigma] using hnotFixed sigmaHom hsigmaSq
  let hKleH : h.K ≤ h.H := by
    rw [h.H_eq_join]
    exact le_sup_left
  let alpha : ClassFunction h.H :=
    inducedFromSub hKleH ((1 : ClassFunction h.K) - rho)
  let beta : ClassFunction h.H :=
    inducedFromSub hKleH (rho - sigma)
  let alphaStar : ClassFunction G := Section1.inducedCF h.H alpha
  let betaStar : ClassFunction G := Section1.inducedCF h.H beta
  have htrans := h.transferred_character_relations
    hrho hsigma hrhoNot hsigmaNot hrhoT hsigmaT
  change IsVirtualCharacter alphaStar ∧
      IsVirtualCharacter betaStar ∧
      (∀ (x : G) (hx : x ∈ h.K), x ≠ 1 →
        alphaStar x = alpha ⟨x, hKleH hx⟩ ∧
          betaStar x = beta ⟨x, hKleH hx⟩) ∧
      alphaStar 1 = 0 ∧ betaStar 1 = 0 ∧
      alphaStar h.t = 0 ∧ betaStar h.t = 4 ∧
      Section1.scalarProduct G alphaStar alphaStar = 3 ∧
      Section1.scalarProduct G betaStar betaStar = 2 ∧
      Section1.scalarProduct G alphaStar betaStar = -1 ∧
      Section1.scalarProduct G alphaStar
          (Section1.principalCharacter G) = 1 ∧
      Section1.scalarProduct G betaStar
          (Section1.principalCharacter G) = 0 at htrans
  rcases htrans with
    ⟨halphaVirtual, hbetaVirtual, _hvalues,
      halphaOne, hbetaOne, halphaT, hbetaT,
      halphaNorm, hbetaNorm, halphaBeta,
      halphaPrincipal, hbetaPrincipal⟩
  obtain ⟨gamma, lambda, phi,
      hgammaSigned, hlambdaSigned, hphiSigned,
      _hgammaPrincipal, _hlambdaPrincipal, _hphiPrincipal,
      _hgammaLambda, _hgammaPhi, _hlambdaPhi,
      halphaDecomp, hbetaDecomp⟩ :=
    brauerSuzukiWall_character_decomposition
      halphaVirtual hbetaVirtual halphaNorm hbetaNorm halphaBeta
      halphaPrincipal hbetaPrincipal
  have hpairs := h.pairCount_pairings
    hrho hsigma hrhoNot hsigmaNot hrhoT hsigmaT
  change Section1.scalarProduct G alphaStar (bswPairCountClassFunction G) =
        (Nat.card h.K : ℂ) ∧
      Section1.scalarProduct G betaStar (bswPairCountClassFunction G) = 0
    at hpairs
  rcases hpairs with ⟨halphaPair, hbetaPair⟩
  let factor : ℂ :=
    (Nat.card G : ℂ) / (Nat.card h.H : ℂ) ^ 2
  have hGcardNe : (Nat.card G : ℂ) ≠ 0 := by
    exact_mod_cast (Nat.card_pos (α := G)).ne'
  have hHcardNe : (Nat.card h.H : ℂ) ≠ 0 := by
    exact_mod_cast (Nat.card_pos (α := h.H)).ne'
  have hfactorNe : factor ≠ 0 := by
    exact div_ne_zero hGcardNe (pow_ne_zero 2 hHcardNe)
  have hformula := (h.pairCount_character_formula).2
  have hformulaGamma :
      Section1.scalarProduct G gamma (bswPairCountClassFunction G) =
        factor * (gamma h.t ^ 2 / gamma 1) := by
    simpa [factor] using hformula gamma hgammaSigned
  have hformulaLambda :
      Section1.scalarProduct G lambda (bswPairCountClassFunction G) =
        factor * (lambda h.t ^ 2 / lambda 1) := by
    simpa [factor] using hformula lambda hlambdaSigned
  have hformulaPhi :
      Section1.scalarProduct G phi (bswPairCountClassFunction G) =
        factor * (phi h.t ^ 2 / phi 1) := by
    simpa [factor] using hformula phi hphiSigned
  have hprincipalSigned :
      Section3.IsSignedIrreducibleCharacter
        (Section1.principalCharacter G) := by
    refine ⟨1, Or.inl rfl, Section1.principalCharacter G,
      Section3.principalCharacter_isIrreducibleCharacterOnGroup, ?_⟩
    simp
  have hformulaPrincipal :
      Section1.scalarProduct G (Section1.principalCharacter G)
          (bswPairCountClassFunction G) = factor := by
    have hp := hformula (Section1.principalCharacter G) hprincipalSigned
    simpa [factor, Section1.principalCharacter_apply] using hp
  have hbetaPairEq :
      Section1.scalarProduct G phi (bswPairCountClassFunction G) =
        Section1.scalarProduct G gamma (bswPairCountClassFunction G) := by
    rw [hbetaDecomp, Section5.scalarProduct_sub_left] at hbetaPair
    exact sub_eq_zero.mp hbetaPair
  rw [hformulaPhi, hformulaGamma] at hbetaPairEq
  have hratio : phi h.t ^ 2 / phi 1 = gamma h.t ^ 2 / gamma 1 :=
    mul_left_cancel₀ hfactorNe hbetaPairEq
  obtain ⟨gammaDegree, hgammaDegreeNe, hgammaOne⟩ :=
    signedIrreducibleCharacter_degree_int hgammaSigned
  obtain ⟨lambdaDegree, hlambdaDegreeNe, hlambdaOne⟩ :=
    signedIrreducibleCharacter_degree_int hlambdaSigned
  have hgammaOneNe : gamma 1 ≠ 0 := by
    rw [hgammaOne]
    exact_mod_cast hgammaDegreeNe
  obtain ⟨_hphiT, hgammaT, hlambdaT⟩ :=
    brauerSuzukiWall_character_values_of_square_ratio
      halphaT hbetaOne hbetaT halphaDecomp hbetaDecomp
      hgammaOneNe hratio
  have halphaComparison :
      (Nat.card h.K : ℂ) =
        factor *
          (1 + gamma h.t ^ 2 / gamma 1 -
            lambda h.t ^ 2 / lambda 1) := by
    calc
      (Nat.card h.K : ℂ) =
          Section1.scalarProduct G alphaStar
            (bswPairCountClassFunction G) := halphaPair.symm
      _ = Section1.scalarProduct G
          (Section1.principalCharacter G + gamma - lambda)
          (bswPairCountClassFunction G) := by rw [halphaDecomp]
      _ = Section1.scalarProduct G (Section1.principalCharacter G)
            (bswPairCountClassFunction G) +
          Section1.scalarProduct G gamma (bswPairCountClassFunction G) -
          Section1.scalarProduct G lambda
            (bswPairCountClassFunction G) := by
        rw [Section5.scalarProduct_sub_left,
          Section1.scalarProduct_add_left]
      _ = factor *
          (1 + gamma h.t ^ 2 / gamma 1 -
            lambda h.t ^ 2 / lambda 1) := by
        rw [hformulaPrincipal, hformulaGamma, hformulaLambda]
        ring
  have hGroupCardCast :
      (Nat.card G : ℂ) =
        (Nat.card h.H : ℂ) * (h.H.index : ℂ) := by
    exact_mod_cast h.H.card_mul_index.symm
  have hkCNe : (Nat.card h.K : ℂ) ≠ 0 := by
    exact_mod_cast (Nat.card_pos (α := h.K)).ne'
  have hHCardCast :
      (Nat.card h.H : ℂ) = 2 * (Nat.card h.K : ℂ) := by
    exact_mod_cast h.card_H
  have hfactorEq :
      factor = (h.H.index : ℂ) / (2 * (Nat.card h.K : ℂ)) := by
    dsimp [factor]
    rw [hGroupCardCast, hHCardCast]
    field_simp [hkCNe]
  rw [hfactorEq, hgammaT, hlambdaT, hgammaOne, hlambdaOne] at halphaComparison
  norm_num at halphaComparison
  rw [← Nat.card_eq_fintype_card] at halphaComparison
  have hgammaDegreeCNe : (gammaDegree : ℂ) ≠ 0 := by
    exact_mod_cast hgammaDegreeNe
  have hlambdaDegreeCNe : (lambdaDegree : ℂ) ≠ 0 := by
    exact_mod_cast hlambdaDegreeNe
  have hmainC :
      2 * (Nat.card h.K : ℂ) ^ 2 * (gammaDegree : ℂ) *
          (lambdaDegree : ℂ) =
        (h.H.index : ℂ) *
          ((gammaDegree : ℂ) * (lambdaDegree : ℂ) +
            4 * (lambdaDegree : ℂ) - (gammaDegree : ℂ)) := by
    field_simp [hkCNe, hgammaDegreeCNe, hlambdaDegreeCNe] at halphaComparison
    ring_nf at halphaComparison ⊢
    exact halphaComparison
  have hdegreeC :
      (1 : ℂ) + (gammaDegree : ℂ) - (lambdaDegree : ℂ) = 0 := by
    have heval := congrFun halphaDecomp (1 : G)
    rw [halphaOne] at heval
    simp only [Pi.add_apply, Pi.sub_apply,
      Section1.principalCharacter_apply] at heval
    rw [hgammaOne, hlambdaOne] at heval
    exact heval.symm
  have hdegreeInt : 1 + gammaDegree - lambdaDegree = 0 := by
    exact_mod_cast hdegreeC
  have hmainInt :
      2 * (Nat.card h.K : ℤ) ^ 2 * gammaDegree * lambdaDegree =
        (h.H.index : ℤ) *
          (gammaDegree * lambdaDegree + 4 * lambdaDegree - gammaDegree) := by
    exact_mod_cast hmainC
  let tK : h.K := ⟨h.t, h.t_mem_K⟩
  have htKne : tK ≠ 1 := by
    intro htKone
    exact h.t_involution.1 (congrArg Subtype.val htKone)
  have htKsq : tK ^ 2 = 1 := by
    apply Subtype.ext
    exact h.t_involution.2
  have htKorder : orderOf tK = 2 :=
    orderOf_eq_prime htKsq htKne
  have hKeven : Even (Nat.card h.K) := by
    rw [even_iff_two_dvd, ← htKorder]
    exact orderOf_dvd_natCard tK
  have hindexPos : 0 < h.H.index :=
    Nat.pos_of_ne_zero (Subgroup.index_ne_zero_of_finite (H := h.H))
  have hcop := h.hall_H
  rw [h.card_H] at hcop
  have hindexProduct :
      2 * (h.H.index : ℤ) = gammaDegree * lambdaDegree :=
    brauerSuzukiWall_index_product_of_degree_equation
      (Nat.card h.K) h.H.index gammaDegree lambdaDegree
      hKeven hindexPos hcop hgammaDegreeNe hlambdaDegreeNe
      hdegreeInt hmainInt
  exact brauerSuzukiWall_index_cases_of_degree_equations
    (Nat.card h.K) h.H.index gammaDegree lambdaDegree
    hk hindexPos hdegreeInt hindexProduct hmainInt

end

end CFSG.GorensteinWalter
