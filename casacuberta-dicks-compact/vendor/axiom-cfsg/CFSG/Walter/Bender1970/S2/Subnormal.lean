/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S2/Subnormal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

import CFSG.Adapters.GeneralizedFittingTop
import CFSG.Assembly.Defs
import CFSG.Assembly.Subnormal
public import CFSG.Foundations.FullStandardCore
import CFSG.Foundations.KCore
import CFSG.Foundations.MaxCardThompson
import CFSG.GroupTheory.LocalCores.Components
import CFSG.GroupTheory.LocalCores.Fitting
import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.GroupTheory.SubnormalJoin
import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
import CFSG.LocalAnalysis.ComponentClassification.Quasisimple
import CFSG.Open.Defs
import CFSG.Open.LocalVocabulary
import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_19
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.CommutatorSupLeOfCommutatorLeAndNormalize
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.InvolutionCentralizesNormalizedTwoSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.AStar.Subnormal
public import CFSG.Walter.Bender1970.S2.Components
public import CFSG.Walter.Bender1970.S2.Layer
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S2.Transport
public import CFSG.Walter.Defs
public import CFSG.Walter.JRFacts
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
public import Mathlib.Algebra.BigOperators.Ring.Nat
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
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Nontrivial.Defs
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
public import Mathlib.Data.Fintype.CardEmbedding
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
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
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
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Center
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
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
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Lattice.Nat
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
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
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
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Measurability.Init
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
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement

public section

namespace CFSG.Walter

open CFSG.GorensteinWalter
open scoped Pointwise commutatorElement

section Helpers

variable {G : Type*} [Group G]

theorem mem_normalizer_sSup {𝒦 : Set (Subgroup G)} {g : G}
    (h : ∀ K ∈ 𝒦, g ∈ Subgroup.normalizer (K : Set G)) :
    g ∈ Subgroup.normalizer ((sSup 𝒦 : Subgroup G) : Set G) := by
  have key : ∀ g : G, (∀ K ∈ 𝒦, g ∈ Subgroup.normalizer (K : Set G)) →
      (sSup 𝒦).map (MulAut.conj g).toMonoidHom ≤ sSup 𝒦 := by
    intro g hg
    rw [Subgroup.map_le_iff_le_comap]
    refine sSup_le fun K hK => ?_
    rw [← Subgroup.map_le_iff_le_comap]
    refine le_trans ?_ (le_sSup hK)
    rintro _ ⟨k, hk, rfl⟩
    exact (Subgroup.mem_normalizer_iff.mp (hg K hK) k).mp hk
  rw [Subgroup.mem_normalizer_iff]
  intro x
  refine ⟨fun hx => key g h ⟨x, hx, rfl⟩, fun hx => ?_⟩
  have h1 := key g⁻¹ (fun K hK => Subgroup.inv_mem _ (h K hK)) ⟨_, hx, rfl⟩
  simpa [mul_assoc] using h1

theorem mem_normalizer_sup {A B : Subgroup G} {g : G} (hA : g ∈ Subgroup.normalizer (A : Set G))
    (hB : g ∈ Subgroup.normalizer (B : Set G)) :
    g ∈ Subgroup.normalizer ((A ⊔ B : Subgroup G) : Set G) := by
  rw [← sSup_pair]
  refine mem_normalizer_sSup fun K hK => ?_
  rcases hK with rfl | rfl
  · exact hA
  · exact hB

theorem isSubnormal_subgroupOf_trans {A B C : Subgroup G} (hAB : A ≤ B)
    (hA : (A.subgroupOf B).IsSubnormal) (hB : (B.subgroupOf C).IsSubnormal) :
    (A.subgroupOf C).IsSubnormal := by
  let ψ : (B.subgroupOf C) →* B :=
    { toFun := fun x => ⟨((x : C) : G), x.2⟩, map_one' := rfl, map_mul' := fun _ _ => rfl }
  have hA' : ((A.subgroupOf C).subgroupOf (B.subgroupOf C)).IsSubnormal := by
    convert hA.comap ψ using 1
    ext x
    exact Iff.rfl
  exact Subgroup.IsSubnormal.trans (fun x hx => hAB hx) hA' hB

theorem isSubnormal_subgroupOf_of_le_normalizer {A B : Subgroup G} (hAB : A ≤ B)
    (hBA : B ≤ Subgroup.normalizer (A : Set G)) : (A.subgroupOf B).IsSubnormal :=
  ((Subgroup.normal_subgroupOf_iff_le_normalizer hAB).mpr hBA).isSubnormal

theorem mem_normalizer_sSup_of_map_mem {𝒦 : Set (Subgroup G)} {g : G}
    (h : ∀ K ∈ 𝒦, K.map (MulAut.conj g).toMonoidHom ∈ 𝒦)
    (h' : ∀ K ∈ 𝒦, K.map (MulAut.conj g⁻¹).toMonoidHom ∈ 𝒦) :
    g ∈ Subgroup.normalizer ((sSup 𝒦 : Subgroup G) : Set G) := by
  have key : ∀ g : G, (∀ K ∈ 𝒦, K.map (MulAut.conj g).toMonoidHom ∈ 𝒦) →
      (sSup 𝒦).map (MulAut.conj g).toMonoidHom ≤ sSup 𝒦 := by
    intro g hg
    rw [Subgroup.map_le_iff_le_comap]
    refine sSup_le fun K hK => ?_
    rw [← Subgroup.map_le_iff_le_comap]
    exact le_sSup (hg K hK)
  rw [Subgroup.mem_normalizer_iff]
  intro x
  refine ⟨fun hx => key g h ⟨x, hx, rfl⟩, fun hx => ?_⟩
  have h1 := key g⁻¹ h' ⟨_, hx, rfl⟩
  simpa [mul_assoc] using h1

variable [Finite G]

theorem isComponentOf_le_or_commutator_eq_bot {K A N : Subgroup G} (hK : IsComponentOf K A)
    (hNA : N ≤ A) (hAN : A ≤ Subgroup.normalizer (N : Set G)) : K ≤ N ∨ ⁅K, N⁆ = ⊥ := by
  have hNn : (N.subgroupOf A).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hNA).mpr hAN
  rcases CFSG.LocalCores.component_normal_subgroup (isComponent_subgroupOf_of_isComponentOf hK)
      hNn with h | h
  · exact Or.inl (CFSG.LocalCores.le_of_subgroupOf_le hK.1 h)
  · right
    have h1 := CFSG.LocalCores.commutator_inf_eq_bot_of_subgroupOf hK.1 h
    rwa [inf_of_le_left hNA] at h1

end Helpers

theorem bender1970_2_4
    {X : Type} [Group X] [Finite X] (hX : IsAStar X) {t : X}
    (ht : orderOf t = 2) {U : Subgroup X}
    (hUt : Subgroup.centralizer ({t} : Set X) ≤ Subgroup.normalizer (U : Set X))
    (hUF : generalizedFittingSubgroupOf U = U) :
    ⁅U, Subgroup.zpowers t⁆ ≤ generalizedFittingSubgroupOf (⊤ : Subgroup X) ∧
      (⁅U, Subgroup.zpowers t⁆.subgroupOf (generalizedFittingSubgroupOf ⊤)).IsSubnormal := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hY := hX.1
  set Fst := generalizedFittingSubgroupOf (⊤ : Subgroup X) with hFst
  set F := CFSG.fittingSubgroup X with hF
  set FU := CFSG.fittingSubgroupOf U with hFU
  set EU := componentLayerOf U with hEU
  have htC : t ∈ Subgroup.centralizer ({t} : Set X) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl
  have htU : t ∈ Subgroup.normalizer (U : Set X) := hUt htC
  have htinv : BenderSuzuki.PFAppendixIII.IsInvolution t := by
    refine ⟨fun h => ?_, ?_⟩
    · rw [h, orderOf_one] at ht
      omega
    · have h := pow_orderOf_eq_one t
      rwa [ht] at h
  have hcharN : ∀ (D : Subgroup U) [D.Characteristic], Subgroup.normalizer (U : Set X) ≤
      Subgroup.normalizer ((D.map U.subtype : Subgroup X) : Set X) := by
    intro D _ g hg
    rw [Subgroup.mem_normalizer_iff]
    intro x
    refine ⟨fun hx => conj_mem_map_of_characteristic hg hx, fun hx => ?_⟩
    have h1 := conj_mem_map_of_characteristic (Subgroup.inv_mem _ hg) hx
    simpa [mul_assoc] using h1
  have hFUU : FU ≤ U := Subgroup.map_subtype_le _
  have hFUN : Subgroup.normalizer (U : Set X) ≤ Subgroup.normalizer (FU : Set X) :=
    hcharN (CFSG.fittingSubgroup U)
  have hFUsolv : Group.IsSolvable FU := by
    have := CFSG.fittingSubgroupOf_isNilpotent U
    infer_instance
  have hEUFU : EU ≤ Subgroup.centralizer (FU : Set X) := by
    refine sSup_le fun K hK => ?_
    exact Subgroup.commutator_eq_bot_iff_le_centralizer.mp
      (isComponentOf_commutator_eq_bot_of_isSolvable hK hFUsolv hFUU
        (fun u hu => hFUN (Subgroup.le_normalizer hu)))
  have hFn : F.Normal := CFSG.fittingSubgroup_normal
  have hFUt : ⁅FU, Subgroup.zpowers t⁆ ≤ F := by
    rw [hFU, show _root_.CFSG.fittingSubgroupOf U = CFSG.GorensteinWalter.fittingSubgroupOf U from rfl,
      fittingSubgroupOf_eq_iSup_qCoreOf U, ← sSup_range]
    refine commutator_sSup_le _ _ _ (fun A hA => ?_)
      (fun A _ => (Subgroup.normalizer_eq_top_iff.mpr hFn).symm ▸ le_top)
    obtain ⟨q, rfl⟩ := hA
    set p : ℕ := (q : ℕ) with hpdef
    have hp : p.Prime := Nat.prime_of_mem_primeFactors q.1.2
    have : Fact p.Prime := ⟨hp⟩
    have hAp : IsPGroup p (qCoreOf U p) := qCoreOf_isPGroup U p
    have hAN : Subgroup.centralizer ({t} : Set X) ≤ Subgroup.normalizer (qCoreOf U p : Set X) :=
      hUt.trans (hcharN (pCore p U))
    by_cases hp2 : p = 2
    ·
      have hAC : qCoreOf U p ≤ Subgroup.centralizer ({t} : Set X) := by
        rw [hp2] at hAp hAN ⊢
        exact twoSubgroup_le_centralizer_involution_of_hasAbelianSylow _ hY hAp htinv (hAN htC)
      rw [Subgroup.commutator_eq_bot_iff_le_centralizer.mpr]
      · exact bot_le
      · rw [centralizer_zpowers_eq']
        exact hAC
    · refine (bender1970_2_4_pGroup hX ht hp hp2 hAp hAN).trans ?_
      exact CFSG.LocalCores.fitting_characteristic.2.2 _ inferInstance
        (pCore_isPGroup (p := p) (G := X)).isNilpotent
  set 𝒦 := {K : Subgroup X | IsComponentOf K U ∧ ¬ K ≤ Subgroup.centralizer ({t} : Set X)}
    with h𝒦
  set W := sSup 𝒦 with hW
  have hWU : W ≤ U := sSup_le fun K hK => hK.1.1
  have hKW : ∀ K ∈ 𝒦, IsComponentOf K W := by
    intro K hK
    refine ⟨le_sSup hK, ?_, hK.1.2.2⟩
    convert hK.1.2.1.comap (Subgroup.inclusion hWU) using 1
    ext x
    exact Iff.rfl
  have hWE : componentLayerOf W = W :=
    le_antisymm (sSup_le fun K hK => hK.1) (sSup_le fun K hK => le_sSup (hKW K hK))
  have hconj𝒦 : ∀ c ∈ Subgroup.centralizer ({t} : Set X), ∀ K ∈ 𝒦,
      K.map (MulAut.conj c).toMonoidHom ∈ 𝒦 := by
    intro c hc K hK
    refine ⟨isComponentOf_map_conj hK.1 (hUt hc), fun h => hK.2 fun k hk => ?_⟩
    have h1 := h ⟨k, hk, rfl⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at h1 ⊢
    have hct : c * t = t * c := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at h1
    have hct' : c⁻¹ * t * c = t := by
      rw [mul_assoc, ← hct, ← mul_assoc, inv_mul_cancel, one_mul]
    calc k * t = k * (c⁻¹ * t * c) := by rw [hct']
      _ = c⁻¹ * ((c * k * c⁻¹) * t) * c := by group
      _ = c⁻¹ * (t * (c * k * c⁻¹)) * c := by rw [h1]
      _ = (c⁻¹ * t * c) * k := by group
      _ = t * k := by rw [hct']
  have hWt : Subgroup.centralizer ({t} : Set X) ≤ Subgroup.normalizer (W : Set X) :=
    fun c hc => mem_normalizer_sSup_of_map_mem (hconj𝒦 c hc)
      (hconj𝒦 c⁻¹ (Subgroup.inv_mem _ hc))
  have hWcomm : ⁅W, Subgroup.zpowers t⁆ = W := by
    refine le_antisymm (commutator_zpowers_le_of_mem_normalizer (hWt htC)) ?_
    refine sSup_le fun K hK => ?_
    have hVW : ⁅W, Subgroup.zpowers t⁆ ≤ W := commutator_zpowers_le_of_mem_normalizer (hWt htC)
    rcases isComponentOf_le_or_commutator_eq_bot (hKW K hK) hVW
        (Subgroup.normalizer_commutator_ge_left W _) with h | h
    · exact h
    · exfalso
      apply hK.2
      rw [← centralizer_zpowers_eq', ← Subgroup.commutator_eq_bot_iff_le_centralizer]
      apply CFSG.LocalCores.perfect_double_commutator (Group.isPerfect_def.mpr hK.1.2.2.2.1)
      rw [← le_bot_iff, Subgroup.commutator_comm]
      calc ⁅K, ⁅K, Subgroup.zpowers t⁆⁆ ≤ ⁅K, ⁅W, Subgroup.zpowers t⁆⁆ :=
            Subgroup.commutator_mono le_rfl (Subgroup.commutator_mono (le_sSup hK) le_rfl)
        _ = ⊥ := h
  obtain ⟨hWX, hcomp⟩ := bender1970_2_4_layer hX ht hWt hWE hWcomm
  set J := ⁅FU, Subgroup.zpowers t⁆ ⊔ W with hJ
  have hUeq : FU ⊔ EU = U := hUF
  have hFUtFU : ⁅FU, Subgroup.zpowers t⁆ ≤ FU := commutator_zpowers_le_of_mem_normalizer (hFUN htU)
  have hEUW : EU ≤ Subgroup.normalizer (W : Set X) := fun e he =>
    mem_normalizer_sSup fun K hK => componentLayerOf_le_normalizer_of_isComponentOf hK.1 he
  have hFUW : FU ≤ Subgroup.normalizer (W : Set X) := by
    intro f hf
    apply mem_normalizer_of_mem_centralizer
    rw [Subgroup.mem_centralizer_iff]
    intro w hw
    have hwE : w ∈ EU := (sSup_le fun K hK => le_sSup hK.1 : W ≤ EU) hw
    exact (Subgroup.mem_centralizer_iff.mp (hEUFU hwE) f hf).symm
  have hUJ : U ≤ Subgroup.normalizer (J : Set X) := by
    rw [← hUeq]
    refine sup_le (fun f hf => mem_normalizer_sup ?_ (hFUW hf))
      (fun e he => mem_normalizer_sup ?_ (hEUW he))
    · exact Subgroup.normalizer_commutator_ge_left FU _ hf
    · apply mem_normalizer_of_mem_centralizer
      rw [Subgroup.mem_centralizer_iff]
      intro x hx
      exact Subgroup.mem_centralizer_iff.mp (hEUFU he) x (hFUtFU hx)
  have hFUJ : FU ≤ Subgroup.normalizer (J : Set X) := hFUU.trans hUJ
  have hEUU : EU ≤ U := (componentLayerOf_isNormalIn U).1
  have hEUJ : EU ≤ Subgroup.normalizer (J : Set X) := hEUU.trans hUJ
  have hUtJ : ⁅U, Subgroup.zpowers t⁆ ≤ J := by
    rw [← hUeq]
    refine commutator_sup_le_of_commutator_le_and_normalize FU EU _ J le_sup_left ?_ hFUJ hEUJ
    · refine commutator_sSup_le _ _ _ (fun K hK => ?_) (fun K hK => hK.1.trans hUJ)
      by_cases hKt : K ≤ Subgroup.centralizer ({t} : Set X)
      · rw [Subgroup.commutator_eq_bot_iff_le_centralizer.mpr]
        · exact bot_le
        · rw [centralizer_zpowers_eq']
          exact hKt
      · calc ⁅K, Subgroup.zpowers t⁆ ≤ ⁅W, Subgroup.zpowers t⁆ :=
            Subgroup.commutator_mono (le_sSup ⟨hK, hKt⟩) le_rfl
          _ = W := hWcomm
          _ ≤ J := le_sup_right
  have hFit : CFSG.fittingSubgroupOf (⊤ : Subgroup X) = F :=
    CFSG.Adapters.fittingSubgroupOf_top_eq_foundations X
  have hFFst : F ≤ Fst := hFit ▸ le_sup_left
  have hEFst : componentLayerOf (⊤ : Subgroup X) ≤ Fst := le_sup_right
  have hEn : (componentLayerOf (⊤ : Subgroup X)).Normal :=
    normal_of_isNormalIn_top' (componentLayerOf_isNormalIn ⊤)
  have hA1 : ⁅FU, Subgroup.zpowers t⁆ ≤ Fst := hFUt.trans hFFst
  have hW1 : W ≤ Fst := hWX.trans hEFst
  have hJF : J ≤ Fst := sup_le hA1 hW1
  have hAsn : (⁅FU, Subgroup.zpowers t⁆.subgroupOf Fst).IsSubnormal :=
    isSubnormal_subgroupOf_trans hFUt
      (isSubnormal_of_nilpotent CFSG.fittingSubgroup_nilpotent _ hFUt)
      (inferInstance : (F.subgroupOf Fst).Normal).isSubnormal
  have hWsn : (W.subgroupOf Fst).IsSubnormal := by
    refine isSubnormal_subgroupOf_trans hWX ?_
      (inferInstance : ((componentLayerOf (⊤ : Subgroup X)).subgroupOf Fst).Normal).isSubnormal
    refine isSubnormal_subgroupOf_of_le_normalizer hWX fun e he => ?_
    exact mem_normalizer_sSup fun K hK =>
      componentLayerOf_top_le_normalizer (hcomp K (hKW K hK)) he
  have hJsn : (J.subgroupOf Fst).IsSubnormal := by
    rw [hJ, Subgroup.subgroupOf_sup hA1 hW1]
    exact CFSG.GroupTheory.isSubnormal_sup hAsn hWsn
  have hJU : J ≤ U := sup_le (hFUtFU.trans hFUU) hWU
  refine ⟨hUtJ.trans hJF, isSubnormal_subgroupOf_trans hUtJ ?_ hJsn⟩
  exact isSubnormal_subgroupOf_of_le_normalizer hUtJ
    (hJU.trans (Subgroup.normalizer_commutator_ge_left U _))

theorem bender1970_2_4_subgroup
    {G : Type} [Group G] [Finite G] {H : Subgroup G}
    (hH : IsAStar H) {t : G} (htH : t ∈ H) (ht : orderOf t = 2) {U : Subgroup G}
    (hUH : U ≤ H)
    (hUt : H ⊓ Subgroup.centralizer ({t} : Set G) ≤ Subgroup.normalizer (U : Set G))
    (hUF : generalizedFittingSubgroupOf U = U) :
    ⁅U, Subgroup.zpowers t⁆ ≤ generalizedFittingSubgroupOf H ∧
      (⁅U, Subgroup.zpowers t⁆.subgroupOf (generalizedFittingSubgroupOf H)).IsSubnormal := by
  set t' : H := ⟨t, htH⟩ with ht'
  set U' := U.subgroupOf H with hU'
  have hU'F := generalizedFittingSubgroupOf_subgroupOf_eq_self hUH hUF
  have hU't : Subgroup.centralizer ({t'} : Set H) ≤ Subgroup.normalizer (U' : Set H) := by
    intro x hx
    rw [hU', ← Subgroup.subgroupOf_normalizer_eq hUH, Subgroup.mem_subgroupOf]
    apply hUt
    refine ⟨x.2, ?_⟩
    show (x : G) ∈ Subgroup.centralizer ({t} : Set G)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hx ⊢
    exact congrArg Subtype.val hx
  obtain ⟨h1, h2⟩ := bender1970_2_4 hH (t := t') (by rw [Subgroup.orderOf_mk]; exact ht) hU't hU'F
  set V' := ⁅U', Subgroup.zpowers t'⁆ with hV'
  set FH' := generalizedFittingSubgroupOf (⊤ : Subgroup H) with hFH'
  have hVmap : V'.map H.subtype = ⁅U, Subgroup.zpowers t⁆ := by
    rw [hV', Subgroup.map_commutator, MonoidHom.map_zpowers, hU', Subgroup.subgroupOf_map_subtype,
      inf_of_le_left hUH]
    rfl
  have hFmap : FH'.map H.subtype = generalizedFittingSubgroupOf H :=
    generalizedFittingSubgroupOf_subgroup_top_eq H
  refine ⟨?_, ?_⟩
  · rw [← hVmap, ← hFmap]
    exact Subgroup.map_mono h1
  · let e : FH' ≃* generalizedFittingSubgroupOf H :=
      (FH'.equivMapOfInjective H.subtype H.subtype_injective).trans (MulEquiv.subgroupCongr hFmap)
    have h3 := h2.map (f := e.toMonoidHom) e.surjective
    convert h3 using 1
    ext ⟨x, hx⟩
    rw [Subgroup.mem_subgroupOf]
    constructor
    · intro hxV
      rw [← hVmap] at hxV
      obtain ⟨y, hyV, rfl⟩ := hxV
      exact ⟨⟨y, h1 hyV⟩, hyV, rfl⟩
    · rintro ⟨⟨y, hyF⟩, hyV, hyx⟩
      have hyx' : (y : G) = x := congrArg Subtype.val hyx
      show x ∈ ⁅U, Subgroup.zpowers t⁆
      rw [← hVmap, ← hyx']
      exact ⟨y, hyV, rfl⟩

end CFSG.Walter
