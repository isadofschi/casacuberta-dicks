/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/AStar/N1.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Abelianization.commutator_subset_ker` → `commutator_le_ker` (Mathlib rename).
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).

import CFSG.FeitThompson.OddOrderTheorem
public import CFSG.GroupTheory.PCore.Defs
import CFSG.LocalAnalysis.ZStar.AbstractStepV
import CFSG.LocalAnalysis.ZStar.BrauerBlockLift
import CFSG.LocalAnalysis.ZStar.BrauerCoefficientFormula
import CFSG.LocalAnalysis.ZStar.BrauerPrincipal
import CFSG.LocalAnalysis.ZStar.BrauerProjection
import CFSG.LocalAnalysis.ZStar.CentralizerInduction
import CFSG.LocalAnalysis.ZStar.ClassProductValue
import CFSG.LocalAnalysis.ZStar.ClassSums
import CFSG.LocalAnalysis.ZStar.ComponentFourierSpectral
import CFSG.LocalAnalysis.ZStar.ComponentIntegralLattice
import CFSG.LocalAnalysis.ZStar.ComponentResidueFourier
import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
import CFSG.LocalAnalysis.ZStar.Helpers
import CFSG.LocalAnalysis.ZStar.ModularBrauerQuotient
import CFSG.LocalAnalysis.ZStar.OddNormalBlock
import CFSG.LocalAnalysis.ZStar.OddRootResidue
import CFSG.LocalAnalysis.ZStar.PrincipalBlockCandidate
import CFSG.LocalAnalysis.ZStar.PrincipalBlockCharacterStability
import CFSG.LocalAnalysis.ZStar.PrincipalBlockFourierStability
import CFSG.LocalAnalysis.ZStar.PrincipalRegularPower
import CFSG.LocalAnalysis.ZStar.RegularBrauerQuotient
import CFSG.LocalAnalysis.ZStar.RegularIdempotent
import CFSG.LocalAnalysis.ZStar.TwoAdicStepVII
import CFSG.LocalAnalysis.ZStar.WedderburnCharacters
import CFSG.Milestones.LR_Glauberman_Z_star_central_Sylow_involution
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CoprimeHall
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Defs
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Associated
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.Submonoid.Units
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Chebyshev
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Fintype.Lattice
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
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
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeHom
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ComputeDegree
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG.Walter

open scoped IsMulCommutative commutatorElement

theorem oddCore_eq_bot_of_centralizer_eq_bot {W : Type*} [Group W] [Finite W] (L : Subgroup W)
    [L.Normal] [IsSimpleGroup L] (hLnonab : ∃ a b : L, a * b ≠ b * a)
    (hC : Subgroup.centralizer (L : Set W) = ⊥) : CFSG.oddCore W = ⊥ := by
  rw [CFSG.oddCore, sSup_eq_bot]
  rintro M ⟨hMn, hModd⟩
  have := hMn.subgroupOf L
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (M.subgroupOf L) with h | h
  · rw [Subgroup.subgroupOf_eq_bot] at h
    have hcomm : ⁅M, L⁆ = ⊥ :=
      le_bot_iff.mp ((Subgroup.commutator_le_inf M L).trans (disjoint_iff_inf_le.mp h))
    rw [← le_bot_iff, ← hC]
    exact Subgroup.commutator_eq_bot_iff_le_centralizer.mp hcomm
  · exfalso
    rw [Subgroup.subgroupOf_eq_top] at h
    have hLodd : Odd (Nat.card L) := Odd.of_dvd_nat hModd (Subgroup.card_dvd_of_le h)
    have hsolv := CFSG.FeitThompson.isSolvable_of_odd_natCard _ hLodd
    obtain ⟨a, b, hab⟩ := hLnonab
    exact hab (IsSimpleGroup.comm_iff_isSolvable.mpr hsolv a b)

theorem sylow_le_of_centralizer_eq_bot {W : Type} [Group W] [Finite W] (S : Sylow 2 W)
    (hS : IsMulCommutative (S : Subgroup W)) (L : Subgroup W) [L.Normal] [IsSimpleGroup L]
    (hLnonab : ∃ a b : L, a * b ≠ b * a) (hC : Subgroup.centralizer (L : Set W) = ⊥)
    (hgen : L ⊔ (S : Subgroup W) = ⊤) : (S : Subgroup W) ≤ L := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set Sg := (S : Subgroup W) with hSg
  have hcommS : ∀ a b : Sg, a * b = b * a := fun a b => hS.is_comm.comm a b
  have hWL : commutator W ≤ L := by
    have hmap : Sg.map (QuotientGroup.mk' L) = ⊤ := by
      have h := congrArg (Subgroup.map (QuotientGroup.mk' L)) hgen
      rw [Subgroup.map_sup, Subgroup.map_top_of_surjective _ (QuotientGroup.mk'_surjective L),
        (Subgroup.map_eq_bot_iff _).mpr (by rw [QuotientGroup.ker_mk']), bot_sup_eq] at h
      exact h
    have : IsMulCommutative (W ⧸ L) := by
      refine ⟨⟨fun a b => ?_⟩⟩
      have ha : a ∈ Sg.map (QuotientGroup.mk' L) := hmap ▸ Subgroup.mem_top a
      have hb : b ∈ Sg.map (QuotientGroup.mk' L) := hmap ▸ Subgroup.mem_top b
      obtain ⟨x, hx, rfl⟩ := ha
      obtain ⟨y, hy, rfl⟩ := hb
      rw [← map_mul, ← map_mul]
      congr 1
      exact congrArg Subtype.val (hcommS ⟨x, hx⟩ ⟨y, hy⟩)
    have h := Group.Abelianization.commutator_le_ker (QuotientGroup.mk' L)
    rwa [QuotientGroup.ker_mk'] at h
  set N := Subgroup.normalizer (Sg : Set W) with hN
  set φ : N →* MulAut Sg := Sg.normalizerMonoidHom with hφ
  set A : Subgroup (MulAut Sg) := φ.range with hA
  let : MulDistribMulAction A Sg := MulDistribMulAction.compHom Sg A.subtype
  have hφapp : ∀ (n : N) (x : Sg), ((φ n x : Sg) : W) = (n : W) * (x : W) * (n : W)⁻¹ :=
    fun _ _ => rfl
  have hAodd : ¬ 2 ∣ Nat.card A := by
    have hSN : Sg ≤ N := Subgroup.le_normalizer
    have hker : Sg.subgroupOf N ≤ φ.ker := by
      rw [hφ, Subgroup.normalizerMonoidHom_ker]
      intro x hx
      rw [Subgroup.mem_subgroupOf] at hx ⊢
      rw [Subgroup.mem_centralizer_iff]
      intro y hy
      exact congrArg Subtype.val (hcommS ⟨y, hy⟩ ⟨x, hx⟩)
    have h1 : φ.ker.index = Nat.card A := Subgroup.index_ker φ
    have h2 : φ.ker.index ∣ (Sg.subgroupOf N).index := Subgroup.index_dvd_of_le hker
    have h3 : (Sg.subgroupOf N).index ∣ Sg.index := Subgroup.relIndex_dvd_index_of_le hSN
    intro h
    rw [← h1] at h
    exact S.not_dvd_index (h.trans (h2.trans h3))
  have hcop : Nat.Coprime (Nat.card A) (Nat.card Sg) := by
    rw [S.card_eq_multiplicity]
    exact Nat.Coprime.pow_right _ ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr hAodd).symm
  have hcompl :=
    CFSG.isCompl_fixedPointSubgroup_commutatorAction_of_solvable_coprime_of_isMulCommutative
      (G := Sg) (A := A) (Group.isSolvable_of_comm hcommS) hcop hS
  have hcommL : CFSG.commutatorAction A Sg ≤ L.subgroupOf Sg := by
    rw [CFSG.commutatorAction, CFSG.commutatorSubgroup, Subgroup.closure_le]
    rintro _ ⟨a, h, -, rfl⟩
    obtain ⟨n, hn⟩ := a.2
    rw [SetLike.mem_coe, Subgroup.mem_subgroupOf, Subgroup.coe_mul]
    change ((h⁻¹ : Sg) : W) * (((a : MulAut Sg) h : Sg) : W) ∈ L
    rw [← hn, hφapp]
    apply hWL
    have : (h : W)⁻¹ * ((n : W) * (h : W) * (n : W)⁻¹) = ⁅(h : W)⁻¹, (n : W)⁆ := by
      rw [commutatorElement_def, inv_inv, ← mul_assoc, ← mul_assoc]
    rw [InvMemClass.coe_inv, this]
    exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
  by_contra hSL
  have hfix : CFSG.fixedPointSubgroup A Sg ≠ ⊥ := by
    intro hbot
    apply hSL
    have htop : CFSG.commutatorAction A Sg = ⊤ := by
      have := hcompl.sup_eq_top
      rwa [hbot, bot_sup_eq] at this
    intro x hx
    have := hcommL (htop ▸ Subgroup.mem_top (⟨x, hx⟩ : Sg))
    exact Subgroup.mem_subgroupOf.mp this
  set F := CFSG.fixedPointSubgroup A Sg with hF
  have h2F : 2 ∣ Nat.card F := by
    rcases (S.isPGroup.to_subgroup F).card_eq_or_dvd with h | h
    · exact absurd (Subgroup.card_eq_one.mp h) hfix
    · exact h
  obtain ⟨u, hu⟩ := exists_prime_orderOf_dvd_card' (G := F) 2 h2F
  set z : Sg := (u : Sg) with hz_def
  have hzord : orderOf z = 2 := by rw [hz_def, Subgroup.orderOf_coe, hu]
  have hzfix : ∀ n : N, (n : W) * (z : W) * (n : W)⁻¹ = z := by
    intro n
    rw [← hφapp]
    exact congrArg Subtype.val (u.2 ⟨φ n, n, rfl⟩)
  have hzZ : z ∈ Subgroup.center Sg := Subgroup.mem_center_iff.mpr fun y => hcommS y z
  have hwc : ∀ g : W, g⁻¹ * (z : W) * g ∈ Sg → g⁻¹ * (z : W) * g = z := by
    intro g hg
    have := hS
    obtain ⟨n, hn, heq⟩ := Sylow.conj_eq_normalizer_conj_of_mem S (z : W) g z.2 hg
    rw [heq]
    have := hzfix ⟨n⁻¹, inv_mem hn⟩
    rwa [inv_inv] at this
  obtain ⟨hfact, -⟩ :=
    CFSG.Milestones.glauberman_zStar_central_sylow_involution S z hzZ hzord hwc
  have hodd := oddCore_eq_bot_of_centralizer_eq_bot L hLnonab hC
  have hzC : (z : W) ∈ Subgroup.centralizer (L : Set W) := by
    rw [Subgroup.mem_centralizer_iff]
    intro l _
    obtain ⟨c, hc, k, hk, hlck⟩ := hfact l
    rw [hodd, Subgroup.mem_bot] at hk
    rw [hk, mul_one] at hlck
    rw [Subgroup.mem_centralizer_iff] at hc
    rw [hlck]
    exact (hc (z : W) rfl).symm
  rw [hC, Subgroup.mem_bot] at hzC
  have : orderOf z = 1 := by
    rw [orderOf_eq_one_iff]
    exact Subtype.ext hzC
  omega

theorem center_eq_bot_of_isSimpleGroup {G : Type*} [Group G] [IsSimpleGroup G]
    (hnonab : ∃ a b : G, a * b ≠ b * a) : Subgroup.center G = ⊥ := by
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (Subgroup.center G) with h | h
  · exact h
  · exfalso
    obtain ⟨a, b, hab⟩ := hnonab
    exact hab (Subgroup.mem_center_iff.mp (h ▸ Subgroup.mem_top b) a)

theorem exists_inner_of_sylow_le_normalizer {Y : Type} [Group Y] [Finite Y]
    (hY : HasAbelianSylowTwo Y) (K : Subgroup Y) [IsSimpleGroup K]
    (hKnonab : ∃ a b : K, a * b ≠ b * a) (S : Sylow 2 Y)
    (hSK : (S : Subgroup Y) ≤ Subgroup.normalizer (K : Set Y)) :
    ∀ s ∈ (S : Subgroup Y), ∃ k ∈ K, ∀ x ∈ K, s * x * s⁻¹ = k * x * k⁻¹ := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set H : Subgroup Y := K ⊔ (S : Subgroup Y) with hH
  have hKH : K ≤ H := le_sup_left
  have hSH : (S : Subgroup Y) ≤ H := le_sup_right
  have hHN : H ≤ Subgroup.normalizer (K : Set Y) := sup_le Subgroup.le_normalizer hSK
  set K' : Subgroup H := K.subgroupOf H with hK'
  have hK'n : K'.Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hKH).mpr hHN
  set S' : Sylow 2 H := S.subtype hSH with hS'
  set C : Subgroup H := Subgroup.centralizer (K' : Set H) with hC
  have : C.Normal := Subgroup.normal_centralizer
  set π : H →* H ⧸ C := QuotientGroup.mk' C with hπdef
  have hπ : Function.Surjective π := QuotientGroup.mk'_surjective C
  set SW : Sylow 2 (H ⧸ C) := S'.mapSurjective hπ with hSW
  set LW : Subgroup (H ⧸ C) := K'.map π with hLW
  let eK : K' ≃* K := Subgroup.subgroupOfEquivOfLe hKH
  have : IsSimpleGroup K' := eK.isSimpleGroup
  have hK'nonab : ∃ a b : K', a * b ≠ b * a := by
    obtain ⟨a, b, hab⟩ := hKnonab
    refine ⟨eK.symm a, eK.symm b, fun h => hab ?_⟩
    simpa using congrArg eK h
  have hKC : ∀ x : H, x ∈ K' → x ∈ C → x = 1 := by
    intro x hxK hxC
    have hmem : (⟨x, hxK⟩ : K') ∈ Subgroup.center K' := Subgroup.mem_center_iff.mpr fun y =>
      Subtype.ext ((Subgroup.mem_centralizer_iff.mp hxC) y y.2)
    rw [center_eq_bot_of_isSimpleGroup hK'nonab, Subgroup.mem_bot] at hmem
    exact congrArg Subtype.val hmem
  set ψ : K' →* H ⧸ C := π.comp K'.subtype with hψ
  have hψinj : Function.Injective ψ := by
    rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
    intro x hx
    rw [MonoidHom.mem_ker, hψ, MonoidHom.comp_apply, hπdef, QuotientGroup.mk'_apply,
      QuotientGroup.eq_one_iff] at hx
    exact Subtype.ext (hKC x x.2 hx)
  have hψrange : ψ.range = LW := by
    rw [hψ, MonoidHom.range_comp, Subgroup.range_subtype]
  let eL : LW ≃* K :=
    (MulEquiv.subgroupCongr hψrange).symm.trans ((MonoidHom.ofInjective hψinj).symm.trans eK)
  have : IsSimpleGroup LW := eL.isSimpleGroup
  have hLWnonab : ∃ a b : LW, a * b ≠ b * a := by
    obtain ⟨a, b, hab⟩ := hKnonab
    refine ⟨eL.symm a, eL.symm b, fun h => hab ?_⟩
    simpa using congrArg eL h
  have : LW.Normal := hK'n.map π hπ
  have hCW : Subgroup.centralizer (LW : Set (H ⧸ C)) = ⊥ := by
    rw [eq_bot_iff]
    intro w hw
    obtain ⟨h, rfl⟩ := hπ w
    rw [Subgroup.mem_bot, hπdef, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff,
      Subgroup.mem_centralizer_iff]
    intro k hk
    have h1 := (Subgroup.mem_centralizer_iff.mp hw) (π k) ⟨k, hk, rfl⟩
    have hc1 : h * k * h⁻¹ * k⁻¹ ∈ C := by
      rw [← QuotientGroup.eq_one_iff, ← QuotientGroup.mk'_apply, ← hπdef]
      simp only [map_mul, map_inv]
      rw [← h1]
      group
    have hc2 : h * k * h⁻¹ * k⁻¹ ∈ K' := K'.mul_mem (hK'n.conj_mem k hk h) (K'.inv_mem hk)
    have h2 := hKC _ hc2 hc1
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at h2
    exact h2.symm
  have hsup : LW ⊔ (SW : Subgroup (H ⧸ C)) = ⊤ := by
    rw [hSW, Sylow.coe_mapSurjective, hLW, ← Subgroup.map_sup, hS', Sylow.coe_subtype, hK',
      ← Subgroup.subgroupOf_sup hKH hSH, ← hH, Subgroup.subgroupOf_self,
      Subgroup.map_top_of_surjective _ hπ]
  have hSWab : IsMulCommutative (SW : Subgroup (H ⧸ C)) := by
    rw [hSW, Sylow.coe_mapSurjective]
    have : IsMulCommutative (S' : Subgroup H) := by
      rw [hS', Sylow.coe_subtype]
      have := hY S
      exact Subgroup.comap_injective_isMulCommutative (S : Subgroup Y) H.subtype_injective
    exact Subgroup.map_isMulCommutative _ _
  have hmain := sylow_le_of_centralizer_eq_bot SW hSWab LW hLWnonab hCW hsup
  intro s hs
  have hs' : (⟨s, hSH hs⟩ : H) ∈ (S' : Subgroup H) := by
    rw [hS', Sylow.coe_subtype, Subgroup.mem_subgroupOf]
    exact hs
  have hmem : π ⟨s, hSH hs⟩ ∈ LW := by
    apply hmain
    rw [hSW, Sylow.coe_mapSurjective]
    exact ⟨_, hs', rfl⟩
  obtain ⟨k', hk', hk'eq⟩ := hmem
  have hkc : k'⁻¹ * ⟨s, hSH hs⟩ ∈ C := QuotientGroup.eq.mp hk'eq
  refine ⟨(k' : Y), Subgroup.mem_subgroupOf.mp hk', ?_⟩
  intro x hx
  have h' := congrArg Subtype.val ((Subgroup.mem_centralizer_iff.mp hkc) ⟨x, hKH hx⟩
    (Subgroup.mem_subgroupOf.mpr hx))
  simp only [Subgroup.coe_mul, InvMemClass.coe_inv] at h'
  calc s * x * s⁻¹ = (k' : Y) * ((k' : Y)⁻¹ * s * x) * s⁻¹ := by group
    _ = (k' : Y) * (x * ((k' : Y)⁻¹ * s)) * s⁻¹ := by rw [h']
    _ = (k' : Y) * x * (k' : Y)⁻¹ := by group

end CFSG.Walter
