/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/LargeReeExceptionalFullCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: TauCeti `Coxeter.Geometric` split into `Geometric.{Basic,Integral,RankTwo,Sign,Transport}`.
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.OrderReductions.ActionPrimeCore
public import CFSG.Assembly.OrderReductions.ClassTwoCubic
public import CFSG.Assembly.OrderReductions.ClassTwoPairing
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Assembly.OrderReductions.OddCore
public import CFSG.Assembly.OrderReductions.PrimeComplementCore
public import CFSG.Assembly.OrderReductions.PrimeCore
public import CFSG.Assembly.OrderReductions.StrongEmbedding
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.AdjointCenter
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.EvenF4AutomorphismNormalForm
public import CFSG.LieType.Chevalley.G2ThreeAutomorphismNormalForm
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedF4Canonical
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ExceptionalAutomorphismData
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.LargeReeCenterTrivial
public import CFSG.LieType.Ree.LargeReeFixedGroupOddCore
public import CFSG.LieType.Ree.ReeGenericPerfect
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Ree.SmallReeOuterThreeKernel
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogLargeReeNormalForm
public import CFSG.LocalAnalysis.ComponentInitial.BinaryBilinearExtension
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.FieldFiniteAutomorphism
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.SuzukiTwoA
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.VendorCompat.Exc.FrobBits
public import Mathlib
public import Mathlib.Algebra.AffineMonoid.Basic
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Algebra.ZMod
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.List.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Category.Grp.Injective
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DualNumber
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Ext
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.PUnit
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
public import Mathlib.Algebra.Group.Submonoid.Operations
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.AlgebraicGeometry.Group.Affine
public import Mathlib.AlgebraicGeometry.Group.Smooth
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Action.Concrete
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Bipartite
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Attr
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Notation
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Factorial
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.TranscendentalSeparable
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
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
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Basic
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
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
public import Mathlib.LinearAlgebra.BilinearForm.Properties
public import Mathlib.LinearAlgebra.BilinearMap
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Charpoly.ToMatrix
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
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.CardQuotient
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.IsDiag
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Projectivization.PSL.Stabilizer
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.Span.Defs
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LegendreSymbol.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticReciprocity
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.NumberField.House
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.AlgebraRepresentation.Basic
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Bialgebra.Quotient
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Etale.Kaehler
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.InvSubmonoid
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RingHom.Etale
public import Mathlib.RingTheory.RingHom.FaithfullyFlat
public import Mathlib.RingTheory.RingHom.Smooth
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.Smooth.Local
public import Mathlib.RingTheory.Spectrum.Prime.Chevalley
public import Mathlib.RingTheory.Spectrum.Prime.Jacobson
public import Mathlib.RingTheory.Spectrum.Prime.RingHom
public import Mathlib.RingTheory.Spectrum.Prime.Topology
public import Mathlib.RingTheory.TensorProduct.Finite
public import Mathlib.RingTheory.TensorProduct.Free
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeFree
public import Mathlib.RingTheory.TensorProduct.Nontrivial
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.Unramified.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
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
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Measurability.Init
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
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
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.JacobsonSpace
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Geometric.Basic
public import TauCeti.GroupTheory.Coxeter.Geometric.Integral
public import TauCeti.GroupTheory.Coxeter.Geometric.RankTwo
public import TauCeti.GroupTheory.Coxeter.Geometric.Sign
public import TauCeti.GroupTheory.Coxeter.Geometric.Transport
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.BilinearForm.Isometry
public import TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis
public import TauCeti.LinearAlgebra.CliffordAlgebra.PBW
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Kernel
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Bruhat
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.QuadraticForm.CartanDieudonne.Basic
public import TauCeti.LinearAlgebra.QuadraticForm.OrthogonalGroup.Basic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.RepresentationTheory.Spin.Structure
public import TauCeti.RingTheory.FiniteType.PointSeparation
public import TauCeti.RingTheory.TensorProduct.PointSeparation

public noncomputable section

namespace CFSG.LieType.Ree.ReeTag

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
open CFSG.ComponentClassification.UnbalancedCatalog
  (large_Ree_full_inner_field_automorphism_normal_form)

section General

variable {G H : Type*} [Group G] [Group H]

theorem mulAut_mul_conj_mul_inv (α : MulAut G) (g : G) :
    α * MulAut.conj g * α⁻¹ = MulAut.conj (α g) :=
  MulEquiv.ext fun x => by
    simp only [MulAut.mul_apply, MulAut.conj_apply, map_mul, map_inv, MulAut.apply_inv_self]

theorem conj_injective_of_center_eq_bot (h : Subgroup.center G = ⊥) :
    Function.Injective (MulAut.conj : G →* MulAut G) := by
  intro g g' e
  have hc : g'⁻¹ * g ∈ Subgroup.center G := Subgroup.mem_center_iff.2 fun x => by
    have h1 := congrArg (fun α : MulAut G => α x) e
    simp only [MulAut.conj_apply] at h1
    calc x * (g'⁻¹ * g) = g'⁻¹ * (g' * x * g'⁻¹) * g := by group
      _ = g'⁻¹ * (g * x * g⁻¹) * g := by rw [h1]
      _ = g'⁻¹ * g * x := by group
  rw [h, Subgroup.mem_bot, inv_mul_eq_one] at hc
  exact hc.symm

theorem oddCore_eq_bot_of_mulEquiv (e : G ≃* H) (h : CFSG.oddCore H = ⊥) :
    CFSG.oddCore G = ⊥ := by
  refine sSup_eq_bot.2 fun M hM => ?_
  have hn : (M.map e.toMonoidHom).Normal := hM.1.map _ e.surjective
  have hodd : Odd (Nat.card (M.map e.toMonoidHom)) := by
    rw [Subgroup.card_map_of_injective e.injective]
    exact hM.2
  have hle : M.map e.toMonoidHom ≤ CFSG.oddCore H := le_sSup ⟨hn, hodd⟩
  rw [h, le_bot_iff] at hle
  rw [← Subgroup.map_eq_bot_iff_of_injective (f := e.toMonoidHom) M e.injective]
  exact hle

end General

section Fixed

variable {K : Type} [Field K] [Finite K] [CharP K F4.prime] {m : ℕ}

theorem coe_finiteFrobeniusAut_pow
    {σ : K ≃+* K} (hσ : ∀ c, σ c = c ^ 2) (k : ℕ)
    (g : adjointGroup F4.tag K) :
    ((F4.finiteFrobeniusAut K ^ k) g : ModGL F4.tag K) =
      Units.map (entrywiseHom (σ ^ k).toRingHom) (g : ModGL F4.tag K) := by
  induction k with
  | zero =>
    refine Units.ext ?_
    simp only [pow_zero, MulAut.one_apply, Units.coe_map]
    exact (entrywise_id _).symm
  | succ k ih =>
    refine Units.ext ?_
    rw [pow_succ', MulAut.mul_apply, coe_finiteFrobeniusAut, entrywiseGL, Units.coe_map,
      ih, Units.coe_map, Units.coe_map]
    change entrywise (frobenius K F4.prime) (entrywise (σ ^ k).toRingHom _) =
      entrywise (σ ^ (k + 1)).toRingHom _
    rw [entrywise_entrywise]
    congr 1
    refine RingHom.ext fun c => ?_
    rw [pow_succ', RingHom.comp_apply]
    change (frobenius K F4.prime) ((σ ^ k) c) = σ ((σ ^ k) c)
    rw [hσ, frobenius_def]
    rfl

theorem finiteExceptionalAut_commute_frobenius :
    F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K =
      F4.finiteFrobeniusAut K * F4.finiteExceptionalAut K := by
  rw [← finiteExceptionalAut_mul_self F4, mul_assoc]

theorem fixed_phi_eq_frobenius
    (hK : Nat.card K = 2 ^ (2 * m + 1)) {x : adjointGroup F4.tag K}
    (hx : x ∈ F4.finiteReeFixedGroup K m) :
    F4.finiteExceptionalAut K x = (F4.finiteFrobeniusAut K ^ (m + 1)) x := by
  have hfix : (F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K ^ m) x = x := hx
  have hFr : F4.finiteFrobeniusAut K ^ (2 * m + 1) = 1 :=
    finiteFrobeniusAut_pow_card F4 hK
  have hcomm : ∀ k : ℕ, F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K ^ k =
      F4.finiteFrobeniusAut K ^ k * F4.finiteExceptionalAut K := fun k =>
    ((Commute.pow_right (finiteExceptionalAut_commute_frobenius (K := K)) k)).eq
  have hx' : (F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K ^ m)
      ((F4.finiteFrobeniusAut K ^ (m + 1)) x) = (F4.finiteFrobeniusAut K ^ (m + 1)) x := by
    rw [← MulAut.mul_apply, mul_assoc, ← pow_add, show m + (m + 1) = (m + 1) + m by ring, pow_add,
      ← mul_assoc, hcomm, mul_assoc, MulAut.mul_apply, hfix]
  calc F4.finiteExceptionalAut K x =
      F4.finiteExceptionalAut K ((F4.finiteFrobeniusAut K ^ (2 * m + 1)) x) := by
        rw [hFr, MulAut.one_apply]
    _ = (F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K ^ m)
        ((F4.finiteFrobeniusAut K ^ (m + 1)) x) := by
        rw [show 2 * m + 1 = m + (m + 1) by ring, pow_add, MulAut.mul_apply, MulAut.mul_apply]
    _ = (F4.finiteFrobeniusAut K ^ (m + 1)) x := hx'

theorem phi_mem_finiteReeFixedGroup
    {x : adjointGroup F4.tag K}
    (hx : x ∈ F4.finiteReeFixedGroup K m) :
    F4.finiteExceptionalAut K x ∈ F4.finiteReeFixedGroup K m := by
  have hcomm : F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K ^ m =
      F4.finiteFrobeniusAut K ^ m * F4.finiteExceptionalAut K :=
    ((Commute.pow_right (finiteExceptionalAut_commute_frobenius (K := K)) m)).eq
  have hfix : (F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K ^ m) x = x := hx
  change (F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K ^ m)
    (F4.finiteExceptionalAut K x) = F4.finiteExceptionalAut K x
  rw [show (F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K ^ m)
      (F4.finiteExceptionalAut K x) = ((F4.finiteExceptionalAut K * F4.finiteFrobeniusAut K ^ m) *
        F4.finiteExceptionalAut K) x from rfl, mul_assoc, ← hcomm, MulAut.mul_apply, hfix]

theorem fixed_phi_pow_eq_entrywise
    (hK : Nat.card K = 2 ^ (2 * m + 1)) {σ : K ≃+* K}
    (hσ : ∀ c, σ c = c ^ 2) (j : ℕ) {x : adjointGroup F4.tag K}
    (hx : x ∈ F4.finiteReeFixedGroup K m) :
    ((F4.finiteExceptionalAut K ^ j) x : ModGL F4.tag K) =
      Units.map (entrywiseHom (σ ^ ((m + 1) * j)).toRingHom) (x : ModGL F4.tag K) := by
  have key : ∀ j : ℕ, (F4.finiteExceptionalAut K ^ j) x =
      (F4.finiteFrobeniusAut K ^ ((m + 1) * j)) x ∧
      (F4.finiteExceptionalAut K ^ j) x ∈ F4.finiteReeFixedGroup K m := by
    intro j
    induction j with
    | zero => exact ⟨by simp, by simpa using hx⟩
    | succ j ih =>
      refine ⟨?_, ?_⟩
      · rw [pow_succ', MulAut.mul_apply, fixed_phi_eq_frobenius hK ih.2, ih.1, ← MulAut.mul_apply,
          ← pow_add, show m + 1 + (m + 1) * j = (m + 1) * (j + 1) by ring]
      · rw [pow_succ', MulAut.mul_apply]
        exact phi_mem_finiteReeFixedGroup ih.2
  rw [(key j).1, coe_finiteFrobeniusAut_pow hσ]

end Fixed

theorem even_F4_canonical_exceptional_full_centralizer
    (m : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K F4.prime] (hK : Nat.card K = 2 ^ (2 * m + 1)) :
    (∀ g : adjointGroup F4.tag K, (F4.finiteExceptionalAut K ^ (2 * m + 1)) g = g ↔
      g ∈ F4.finiteReeFixedGroup K m) ∧
    (F4.finiteReeFixedGroup K m).map (adjointGroup F4.tag K).subtype = F4.reeGamma K m ∧
    (∃ e : F4.finiteReeFixedGroup K m ≃* (F4.finiteReeFixedGroup K m).map
        (MulAut.conj : adjointGroup F4.tag K →* MulAut (adjointGroup F4.tag K)),
      ∀ g, (e g : MulAut (adjointGroup F4.tag K)) = MulAut.conj (g : adjointGroup F4.tag K)) ∧
    CFSG.oddCore ((F4.finiteReeFixedGroup K m).map
      (MulAut.conj : adjointGroup F4.tag K →* MulAut (adjointGroup F4.tag K))) = ⊥ ∧
    (∀ α ∈ Subgroup.centralizer {F4.finiteExceptionalAut K ^ (2 * m + 1)},
      ∃! gj : F4.finiteReeFixedGroup K m × Fin (2 * (2 * m + 1)),
        α = MulAut.conj (gj.1 : adjointGroup F4.tag K) * F4.finiteExceptionalAut K ^ (gj.2 : ℕ)) ∧
    (F4.finiteReeFixedGroup K m).map
        (MulAut.conj : adjointGroup F4.tag K →* MulAut (adjointGroup F4.tag K)) ≤
      Subgroup.centralizer {F4.finiteExceptionalAut K ^ (2 * m + 1)} ∧
    (((F4.finiteReeFixedGroup K m).map
        (MulAut.conj : adjointGroup F4.tag K →* MulAut (adjointGroup F4.tag K))).subgroupOf
      (Subgroup.centralizer {F4.finiteExceptionalAut K ^ (2 * m + 1)})).Normal ∧
    Subgroup.centralizer ((F4.finiteReeFixedGroup K m).map
        (MulAut.conj : adjointGroup F4.tag K →* MulAut (adjointGroup F4.tag K)) :
          Set (MulAut (adjointGroup F4.tag K))) ⊓
        Subgroup.centralizer {F4.finiteExceptionalAut K ^ (2 * m + 1)} =
      Subgroup.zpowers (F4.finiteExceptionalAut K ^ (2 * m + 1)) := by
  set C := adjointGroup F4.tag K
  set φ := F4.finiteExceptionalAut K
  set f := 2 * m + 1 with hf
  set η := φ ^ f with hη
  set Γ := F4.finiteReeFixedGroup K m
  set N := Γ.map (MulAut.conj : C →* MulAut C) with hN
  have hf1 : 1 ≤ f := by omega
  have hK' : Nat.card K = 2 ^ f := hK
  obtain ⟨hord, hNF, -, -, -, -, hodd⟩ :=
    CFSG.LieType.Chevalley.even_F4_exact_automorphism_normal_form hf1 K hK'
  obtain ⟨-, -, hfix⟩ := hodd m rfl
  have hmemΓ : ∀ g : C, η g = g ↔ g ∈ Γ := fun g => (hfix g).symm
  have hinj := conj_injective_of_center_eq_bot (center_adjointGroup_eq_bot (τ := F4.tag) (K := K))
  have hconj : ∀ (α : MulAut C) (g : C), α * MulAut.conj g * α⁻¹ = MulAut.conj (α g) :=
    mulAut_mul_conj_mul_inv
  let e : Γ ≃* N := (Γ.equivMapOfInjective _ hinj)
  have he : ∀ g, (e g : MulAut C) = MulAut.conj (g : C) := fun g => rfl
  have hΓΓ : (Γ.map C.subtype) = F4.reeGamma K m := rfl
  let e' : Γ ≃* F4.reeGamma K m :=
    (Γ.equivMapOfInjective C.subtype Subtype.val_injective).trans (MulEquiv.subgroupCongr hΓΓ)
  have hoddN : CFSG.oddCore N = ⊥ :=
    oddCore_eq_bot_of_mulEquiv (e.symm.trans e')
      (F4_Ree_fixed_group_odd_core_including_field_two m K hK).1
  have hcentη : ∀ (g : C) (k : ℕ), MulAut.conj g * φ ^ k ∈ Subgroup.centralizer {η} ↔ g ∈ Γ := by
    intro g k
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← hmemΓ]
    have hφη : φ ^ k * η = η * φ ^ k := by rw [hη, ← pow_add, ← pow_add, add_comm]
    constructor
    · intro h
      have h1 : MulAut.conj g * η = η * MulAut.conj g := by
        have h2 : MulAut.conj g * η * φ ^ k = η * MulAut.conj g * φ ^ k := by
          rw [mul_assoc, ← hφη, ← mul_assoc, h, mul_assoc]
        exact mul_right_cancel h2
      have h3 : η * MulAut.conj g * η⁻¹ = MulAut.conj g := by rw [← h1, mul_inv_cancel_right]
      rw [hconj] at h3
      exact hinj h3
    · intro h
      have h3 : η * MulAut.conj g * η⁻¹ = MulAut.conj g := by rw [hconj, h]
      have h1 : MulAut.conj g * η = η * MulAut.conj g := by
        calc MulAut.conj g * η = η * MulAut.conj g * η⁻¹ * η := by rw [h3]
          _ = η * MulAut.conj g := by group
      rw [mul_assoc, hφη, ← mul_assoc, h1, mul_assoc]
  have hexpr : ∀ α ∈ Subgroup.centralizer {η}, ∃! gj : Γ × Fin (2 * f),
      α = MulAut.conj (gj.1 : C) * φ ^ (gj.2 : ℕ) := by
    intro α hα
    obtain ⟨⟨g, k⟩, hgk, huniq⟩ := hNF α
    have hgΓ : g ∈ Γ := (hcentη g k).1 (hgk ▸ hα)
    refine ⟨(⟨g, hgΓ⟩, k), hgk, fun ⟨g', k'⟩ h' => ?_⟩
    have := huniq ((g' : C), k') h'
    simp only [Prod.mk.injEq] at this
    exact Prod.ext (Subtype.ext this.1) this.2
  have hNle : N ≤ Subgroup.centralizer {η} := by
    rintro _ ⟨g, hg, rfl⟩
    have := (hcentη g 0).2 hg
    rwa [pow_zero, mul_one] at this
  have hαΓ : ∀ α ∈ Subgroup.centralizer {η}, ∀ g ∈ Γ, α g ∈ Γ := by
    intro α hα g hg
    rw [← hmemΓ] at hg ⊢
    have h := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hα
    rw [← MulAut.mul_apply, ← h, MulAut.mul_apply, hg]
  have hNn : (N.subgroupOf (Subgroup.centralizer {η})).Normal := by
    refine ⟨fun n hn α => ?_⟩
    rw [Subgroup.mem_subgroupOf] at hn ⊢
    obtain ⟨g, hg, hgn⟩ := hn
    simp only [Subgroup.coe_mul, Subgroup.coe_inv]
    rw [← hgn, hconj]
    exact ⟨_, hαΓ α α.2 g hg, rfl⟩
  have hηN : η ∈ Subgroup.centralizer (N : Set (MulAut C)) := by
    rw [Subgroup.mem_centralizer_iff]
    rintro _ ⟨g, hg, rfl⟩
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 (hNle ⟨g, hg, rfl⟩)
  have hcent : Subgroup.centralizer (N : Set (MulAut C)) ⊓ Subgroup.centralizer {η} =
      Subgroup.zpowers η := by
    refine le_antisymm (fun α hα => ?_) ?_
    · obtain ⟨hαN, hαη⟩ := Subgroup.mem_inf.1 hα
      obtain ⟨⟨⟨g, hgΓ⟩, k⟩, hgk₀, -⟩ := hexpr α hαη
      obtain ⟨kk, hklt, hgk⟩ : ∃ kk : ℕ, kk < 2 * f ∧ α = MulAut.conj g * φ ^ kk :=
        ⟨k, k.2, hgk₀⟩
      clear hgk₀
      have hfixΓ : ∀ x ∈ Γ, α x = x := by
        intro x hx
        have h := Subgroup.mem_centralizer_iff.1 hαN (MulAut.conj x) ⟨x, hx, rfl⟩
        have h' : α * MulAut.conj x * α⁻¹ = MulAut.conj x := by rw [← h, mul_inv_cancel_right]
        rw [hconj] at h'
        exact hinj h'
      have key : g = 1 ∧ f ∣ kk := by
        rcases Nat.eq_zero_or_pos m with hm0 | hm
        ·
          refine ⟨?_, by rw [show f = 1 by omega]; exact one_dvd kk⟩
          have hφΓ : ∀ x ∈ Γ, φ x = x := fun x hx => by
            have := (hmemΓ x).2 hx
            rwa [hη, hf, hm0, pow_one] at this
          have hg' : ∀ x ∈ Γ, g * x * g⁻¹ = x := by
            intro x hx
            have h1 := hfixΓ x hx
            rw [hgk, MulAut.mul_apply, MulAut.conj_apply] at h1
            have hφk : (φ ^ kk) x = x := by
              clear h1 hklt hgk
              induction kk with
              | zero => rfl
              | succ n ih => rw [pow_succ', MulAut.mul_apply, ih, hφΓ x hx]
            rwa [hφk] at h1
          have hc : (⟨(g : ModGL F4.tag K), ⟨g, hgΓ, rfl⟩⟩ : F4.reeGamma K m) ∈
              Subgroup.center (F4.reeGamma K m) := by
            refine Subgroup.mem_center_iff.2 fun y => Subtype.ext ?_
            obtain ⟨x, hx, hxy⟩ := y.2
            have h1 := congrArg Subtype.val (hg' x hx)
            simp only [Subgroup.coe_mul, Subgroup.coe_inv] at h1
            change (y : ModGL F4.tag K) * g = g * y
            rw [← hxy, Subgroup.coe_subtype]
            calc (x : ModGL F4.tag K) * g = (g : ModGL F4.tag K) * x * (g : ModGL F4.tag K)⁻¹ * g :=
                  by rw [h1]
              _ = g * x := by group
          rw [large_Ree_fixed_group_center_trivial m K hK, Subgroup.mem_bot] at hc
          have hc' := congrArg Subtype.val hc
          exact Subtype.ext hc'
        ·
          obtain ⟨σ, hσ, hσord, -⟩ :=
            CFSG.LocalAnalysis.ComponentInitial.finite_field_automorphism_fixed_field_cardinality
              Nat.prime_two hf1 hK'
          set β : K ≃+* K := σ ^ ((m + 1) * kk) with hβ
          set ĝ : F4.reeGamma K m := ⟨(g : ModGL F4.tag K), ⟨g, hgΓ, rfl⟩⟩ with hĝ
          have hψ : MulAut.conj ĝ * F4.reeGammaFieldAut K m β = 1 := by
            refine MulEquiv.ext fun y => Subtype.ext ?_
            obtain ⟨x, hx, hxy⟩ := y.2
            have h1 := congrArg (Subtype.val : C → ModGL F4.tag K) (hfixΓ x hx)
            rw [hgk, MulAut.mul_apply, MulAut.conj_apply] at h1
            simp only [Subgroup.coe_mul, Subgroup.coe_inv] at h1
            rw [fixed_phi_pow_eq_entrywise hK hσ kk hx] at h1
            rw [MulAut.mul_apply, MulAut.conj_apply, MulAut.one_apply]
            simp only [Subgroup.coe_mul, Subgroup.coe_inv]
            rw [coe_reeGammaFieldAut, ← hxy]
            exact h1
          obtain ⟨-, hNFΓ, -⟩ := large_Ree_full_inner_field_automorphism_normal_form m hm K hK
          obtain ⟨p, -, hp⟩ := hNFΓ 1
          have h1 := hp (ĝ, β) hψ.symm
          have h2 := hp (1, 1) (by
            dsimp only
            rw [map_one, one_mul]
            exact ((F4.reeGammaFieldAutHom K m).map_one).symm)
          rw [← h2] at h1
          simp only [Prod.mk.injEq] at h1
          obtain ⟨hg1, hβ1⟩ := h1
          refine ⟨?_, ?_⟩
          · have := congrArg Subtype.val hg1
            exact Subtype.ext this
          · have hdvd : f ∣ (m + 1) * kk := by
              rw [← hσord]
              exact orderOf_dvd_of_pow_eq_one hβ1
            have hcop : Nat.Coprime f (m + 1) := by
              rw [Nat.coprime_iff_gcd_eq_one]
              have h1 : Nat.gcd f (m + 1) ∣ 2 * (m + 1) - f :=
                Nat.dvd_sub (dvd_mul_of_dvd_right (Nat.gcd_dvd_right _ _) 2)
                  (Nat.gcd_dvd_left _ _)
              rw [show 2 * (m + 1) - f = 1 by omega] at h1
              exact Nat.dvd_one.1 h1
            exact hcop.dvd_of_dvd_mul_left hdvd
      obtain ⟨hg1, hk⟩ := key
      rw [hgk, hg1, map_one, one_mul]
      have hk' : kk = 0 ∨ kk = f := by
        obtain ⟨d, hd⟩ := hk
        have : d < 2 := by
          by_contra hd2
          rw [not_lt] at hd2
          have : f * 2 ≤ f * d := Nat.mul_le_mul_left f hd2
          omega
        interval_cases d <;> simp [hd]
      rcases hk' with h0 | h0
      · rw [h0, pow_zero]
        exact one_mem _
      · rw [h0]
        exact Subgroup.mem_zpowers η
    · rw [Subgroup.zpowers_le]
      exact Subgroup.mem_inf.2 ⟨hηN, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 rfl⟩
  exact ⟨fun g => hmemΓ g, rfl, ⟨e, he⟩, hoddN, hexpr, hNle, hNn, hcent⟩

end CFSG.LieType.Ree.ReeTag
