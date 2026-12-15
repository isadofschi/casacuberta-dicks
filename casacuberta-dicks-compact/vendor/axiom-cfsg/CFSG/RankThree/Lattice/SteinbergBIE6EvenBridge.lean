/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Lattice/SteinbergBIE6EvenBridge.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `RingHom.mapMatrix_apply` dropped from a `rw` (`map_apply_coe` states `A.map f` now).
-- VENDOR: TauCeti `Coxeter.Geometric` split into `Geometric.{Basic,Integral,RankTwo,Sign,Transport}`.

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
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
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.C2E6MinusSixDefs
public import CFSG.LieType.Chevalley.C2E6UnitaryFourCompound
public import CFSG.LieType.Chevalley.C2E6UnitaryFourDefs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitMaps
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitRankOne
public import CFSG.LieType.Chevalley.OrthogonalFoldedWeyl
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedCells
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RationalToralSignDiagramDefs
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreUnipotent
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedE6.Defs
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.RootData
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenFixedRootData
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenGen
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenRoots
public import CFSG.RankThree.Lattice.SteinbergBIGenCells
public import CFSG.RankThree.Lattice.SteinbergBIGenFixedRootData
public import CFSG.RankThree.Lattice.SteinbergBIGenFoldedWeyl
public import CFSG.RankThree.Lattice.SteinbergBIGenOrbitMaps
public import CFSG.RankThree.Lattice.SteinbergBIGenOrbitRankOne
public import CFSG.RankThree.Lattice.SteinbergBIListMatrix
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Ext
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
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
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Fixed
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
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
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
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
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Projectivization.PSL.Stabilizer
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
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
public import Mathlib.RingTheory.Bialgebra.Quotient
public import Mathlib.RingTheory.Etale.Kaehler
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.InvSubmonoid
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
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
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.Smooth.Local
public import Mathlib.RingTheory.Spectrum.Prime.Chevalley
public import Mathlib.RingTheory.Spectrum.Prime.Jacobson
public import Mathlib.RingTheory.Spectrum.Prime.RingHom
public import Mathlib.RingTheory.Spectrum.Prime.Topology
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
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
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
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.JacobsonSpace
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Geometric.Basic
public import TauCeti.GroupTheory.Coxeter.Geometric.Integral
public import TauCeti.GroupTheory.Coxeter.Geometric.RankTwo
public import TauCeti.GroupTheory.Coxeter.Geometric.Sign
public import TauCeti.GroupTheory.Coxeter.Geometric.Transport
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.RingTheory.FiniteType.PointSeparation
public import TauCeti.RingTheory.TensorProduct.PointSeparation

public noncomputable section

namespace CFSG.RankThree.Lattice

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint
open CFSG.RankThree.E6 CFSG.LieType.AlgebraicGroups
open scoped Pointwise

theorem exists_list_map_eq_of_forall_mem_image {α β : Type*} {f : α → β} {S : Set α} :
    ∀ {l : List β}, (∀ x ∈ l, x ∈ f '' S) → ∃ l' : List α, (∀ y ∈ l', y ∈ S) ∧ l'.map f = l
  | [], _ => ⟨[], fun _ h => absurd h List.not_mem_nil, rfl⟩
  | x :: l, h => by
    obtain ⟨a, ha, rfl⟩ := h _ List.mem_cons_self
    obtain ⟨l', hl', e⟩ :=
      exists_list_map_eq_of_forall_mem_image fun y hy => h y (List.mem_cons_of_mem _ hy)
    exact ⟨a :: l', List.forall_mem_cons.2 ⟨ha, hl'⟩, by rw [List.map_cons, e]⟩

theorem e6RootSpan_le_adjointGroup {Ω : Type} [Field Ω] (S : Set (Fin Tag.E6.rank → ℤ)) :
    rootSpan Tag.E6 Ω S ≤ adjointGroup Tag.E6 Ω :=
  iSup₂_le fun α _ => rootSubgroup_le_adjointGroup α

namespace E6EvenFixedRootDatum

variable {Ω : Type} [Field Ω] [CharP Ω 2] [IsAlgClosed Ω] (D : E6EvenFixedRootDatum Ω)

@[expose] def rootOrbit (α : Fin Tag.E6.rank → ℤ) : Set (Fin Tag.E6.rank → ℤ) :=
  {β | ∃ k : ℕ, β = D.δ^[k] α}

@[expose] def fixedRootGroup (S : Set (Fin Tag.E6.rank → ℤ)) : Subgroup (ModGL Tag.E6 Ω) :=
  rootSpan Tag.E6 Ω S ⊓ D.psi.eqLocus (MonoidHom.id _)

@[expose] def fixedTorus : Subgroup (ModGL Tag.E6 Ω) :=
  D.torus ⊓ D.psi.eqLocus (MonoidHom.id _)

@[expose] def inversionRoots (w : WeylGroup Tag.E6) : Set (Fin Tag.E6.rank → ℤ) :=
  {α | α ∈ D.posRoots ∧ -(w • α) ∈ D.posRoots}

@[expose] def IsOrbitLift (n : ModGL Tag.E6 Ω) (w : WeylGroup Tag.E6) : Prop :=
  ∃ l : List (Set (Fin Tag.E6.rank → ℤ)), (∀ O ∈ l, O ∈ D.orbits) ∧
    (l.map orbitReflection).prod = w ∧ n = (l.map D.orbitN).prod

@[expose] def cell (n : ModGL Tag.E6 Ω) : Set (ModGL Tag.E6 Ω) :=
  D.orbitBorel * {n} * D.orbitBorel

@[expose] def fixedNegUnipotent : Subgroup (ModGL Tag.E6 Ω) :=
  D.fixedRootGroup {α | -α ∈ D.posRoots}

@[expose] def orbitNegBorel : Set (ModGL Tag.E6 Ω) :=
  {g | ∃ t ∈ D.orbitTorus, ∃ u ∈ D.fixedNegUnipotent, g = t * u}

theorem gen_chi : D.gen.χ = D.chi :=
  rfl

theorem gen_theta : D.gen.θ = D.theta :=
  rfl

theorem gen_e : D.gen.e = D.f :=
  rfl

theorem coe_gen_F (x : adjointGroup Tag.E6 Ω) : (D.gen.F x : ModGL Tag.E6 Ω) = D.psi x :=
  rfl

theorem gen_roots : D.gen.roots = D.Ξ := by
  ext α
  constructor
  · rintro ⟨h, -⟩
    have h' : α ∈ kernelRoots D.chi := h
    rwa [D.kernelRoots_chi] at h'
  · intro h
    have h' : α ∈ kernelRoots D.chi := by rwa [D.kernelRoots_chi]
    exact ⟨h', Set.mem_univ _⟩

theorem gen_rootSpanJ : D.gen.rootSpanJ = D.rootGroup := by
  show rootSpan Tag.E6 Ω D.gen.roots = rootSpan Tag.E6 Ω D.Ξ
  rw [D.gen_roots]

theorem gen_posRootsJ : D.gen.posRootsJ = D.posRoots := by
  show CFSG.LieType.Chevalley.posRoots D.gen.roots = D.posRoots
  rw [D.gen_roots]
  rfl

theorem gen_unipotentJ : D.gen.unipotentJ = D.unipotent := by
  show rootSpan Tag.E6 Ω D.gen.posRootsJ = rootSpan Tag.E6 Ω D.posRoots
  rw [D.gen_posRootsJ]

theorem gen_torusJ : D.gen.torusJ = D.torus := by
  show D.gen.rootSpanJ ⊓ torusGroup Tag.E6 Ω = D.rootGroup ⊓ torusGroup Tag.E6 Ω
  rw [D.gen_rootSpanJ]

theorem gen_inversionRootsJ (w : WeylGroup Tag.E6) :
    D.gen.inversionRootsJ w = D.inversionRoots w := by
  ext α
  show α ∈ D.gen.posRootsJ ∧ -(w • α) ∈ CFSG.LieType.Chevalley.posRoots D.gen.roots ↔ _
  rw [show CFSG.LieType.Chevalley.posRoots D.gen.roots = D.gen.posRootsJ from rfl,
    D.gen_posRootsJ]
  rfl

theorem mem_gen_simpleRootsJ {β : Fin Tag.E6.rank → ℤ} :
    β ∈ D.gen.simpleRootsJ ↔ ∃ j ∈ D.support, β = Pi.single j 1 := by
  constructor
  · rintro ⟨hβ, -⟩
    exact D.mem_unionSimpleRoots_iff.1 hβ
  · rintro ⟨j, hj, rfl⟩
    refine ⟨D.mem_unionSimpleRoots_iff.2 ⟨j, hj, rfl⟩, ?_⟩
    rw [D.gen_roots]
    exact hj

theorem gen_orbits : D.gen.orbits = D.orbits := by
  ext O
  constructor
  · rintro ⟨β, hβ, rfl⟩
    obtain ⟨j, hj, rfl⟩ := D.mem_gen_simpleRootsJ.1 hβ
    exact ⟨j, hj, (D.simpleOrbit_eq_thetaOrbit j).symm⟩
  · rintro ⟨j, hj, rfl⟩
    exact ⟨Pi.single j 1, D.mem_gen_simpleRootsJ.2 ⟨j, hj, rfl⟩, D.simpleOrbit_eq_thetaOrbit j⟩

theorem mem_gen_orbits {O : Set (Fin Tag.E6.rank → ℤ)} : O ∈ D.gen.orbits ↔ O ∈ D.orbits := by
  rw [D.gen_orbits]

theorem gen_orbitField (O : Set (Fin Tag.E6.rank → ℤ)) : D.gen.orbitField O = D.orbitField O :=
  rfl

theorem rootOrbit_eq_thetaOrbit (α : Fin Tag.E6.rank → ℤ) :
    D.rootOrbit α = thetaOrbit D.gen.θ α :=
  (D.thetaOrbit_eq_iterate α).symm

theorem orbitRoot_mem {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits) :
    orbitRoot O ∈ O := by
  classical
  obtain ⟨j, -, rfl⟩ := hO
  have h : ∃ i : Fin Tag.E6.rank, Pi.single i 1 ∈ D.simpleOrbit j := ⟨j, ⟨0, rfl⟩⟩
  unfold orbitRoot orbitIndex
  split_ifs
  exact (Finset.mem_filter.1 (Finset.min'_mem (Finset.univ.filter fun i : Fin Tag.E6.rank =>
    Pi.single i 1 ∈ D.simpleOrbit j) _)).2

theorem eq_pair_of_mem_orbits {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits)
    {β : Fin Tag.E6.rank → ℤ} (hβ : β ∈ O) : O = {β, D.δ β} := by
  obtain ⟨j, -, rfl⟩ := hO
  rw [D.simpleOrbit_eq_thetaOrbit, D.thetaOrbit_eq] at hβ ⊢
  rcases hβ with rfl | rfl
  · rfl
  · rw [D.δ_δ, Set.pair_comm]

theorem mem_Ξ_of_mem_orbits {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits)
    {β : Fin Tag.E6.rank → ℤ} (hβ : β ∈ O) : β ∈ D.Ξ := by
  obtain ⟨j, hj, rfl⟩ := hO
  rw [D.simpleOrbit_eq_thetaOrbit, D.thetaOrbit_eq] at hβ
  rcases hβ with rfl | rfl
  · exact hj
  · exact D.δ_mem_Ξ hj

theorem gen_orbitVec (O : Set (Fin Tag.E6.rank → ℤ)) (j : ℕ) :
    D.gen.orbitVec O j = D.δ^[j] (GenFixedRootDatum.orbitRoot O) :=
  thetaPowVec_eq (D.theta_pow_toReal j _).symm

@[expose] def orbitFrob (O : Set (Fin Tag.E6.rank → ℤ)) : D.orbitField O →+* D.orbitField O :=
  (iterateFrobenius Ω 2 D.f).restrict (D.orbitField O) (D.orbitField O) fun x hx => by
    rw [D.mem_orbitField] at hx ⊢
    rw [iterateFrobenius_def, ← pow_mul, mul_comm, pow_mul, hx]

theorem coe_orbitFrob (O : Set (Fin Tag.E6.rank → ℤ)) (c : D.orbitField O) :
    (D.orbitFrob O c : Ω) = iterateFrobenius Ω 2 D.f c :=
  rfl

theorem orbitFrob_orbitFrob {O : Set (Fin Tag.E6.rank → ℤ)} (h2 : orbitCard O = 2)
    (c : D.orbitField O) : D.orbitFrob O (D.orbitFrob O c) = c := by
  apply Subtype.ext
  have hc := D.mem_orbitField.1 c.2
  rw [h2, sq, pow_mul] at hc
  rw [coe_orbitFrob, coe_orbitFrob, iterateFrobenius_def, iterateFrobenius_def]
  exact hc

theorem map_iterateFrobenius_mul_zero (B : SL2 Ω) :
    Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 (D.f * 0)) B = B := by
  ext i i'
  simp [Matrix.SpecialLinearGroup.map_apply_coe]

theorem map_subtype_map_orbitFrob (O : Set (Fin Tag.E6.rank → ℤ)) (A : SL2 (D.orbitField O)) :
    Matrix.SpecialLinearGroup.map (D.orbitField O).subtype
        (Matrix.SpecialLinearGroup.map (D.orbitFrob O) A) =
      Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 D.f)
        (Matrix.SpecialLinearGroup.map (D.orbitField O).subtype A) := by
  ext i i'
  simp only [Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply, Matrix.map_apply]
  rfl

theorem map_iterateFrobenius_map_of_card_two {O : Set (Fin Tag.E6.rank → ℤ)}
    (h2 : orbitCard O = 2) (A : SL2 (D.orbitField O)) :
    Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 D.f)
        (Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 D.f)
          (Matrix.SpecialLinearGroup.map (D.orbitField O).subtype A)) =
      Matrix.SpecialLinearGroup.map (D.orbitField O).subtype A := by
  ext i i'
  simp only [Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply, Matrix.map_apply,
    iterateFrobenius_def]
  have hc := D.mem_orbitField.1 ((A : Matrix (Fin 2) (Fin 2) (D.orbitField O)) i i').2
  rw [h2, sq, pow_mul] at hc
  exact hc

theorem prod_range_two (β : Fin Tag.E6.rank → ℤ) (B : SL2 Ω) :
    ((List.range 2).map fun j => rootSL2 Tag.E6 Ω (D.δ^[j] β)
        (Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 (D.f * j)) B)).prod =
      rootSL2 Tag.E6 Ω β B *
        rootSL2 Tag.E6 Ω (D.δ β) (Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 D.f) B) := by
  rw [show List.range 2 = [0, 1] from rfl, List.map_cons, List.map_cons, List.map_nil,
    List.prod_cons, List.prod_cons, List.prod_nil, mul_one, D.map_iterateFrobenius_mul_zero,
    Nat.mul_one]
  rfl

theorem exists_orbitMap_eq_gen {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits) :
    ∃ σ : D.orbitField O →+* D.orbitField O, Function.Bijective σ ∧
      ∀ A, D.orbitMap O A = D.gen.orbitMap O (Matrix.SpecialLinearGroup.map σ A) := by
  have hO' : O ∈ D.gen.orbits := D.mem_gen_orbits.2 hO
  set α₀ := orbitRoot O with hα₀def
  set β₀ := GenFixedRootDatum.orbitRoot O with hβ₀def
  have hα₀ : α₀ ∈ O := D.orbitRoot_mem hO
  have hβ₀ : β₀ ∈ O := D.gen.orbitRoot_mem hO'
  have hOα := D.eq_pair_of_mem_orbits hO hα₀
  have hgen : ∀ A : SL2 (D.orbitField O), D.gen.orbitMap O A =
      ((List.range (orbitCard O)).map fun j => rootSL2 Tag.E6 Ω (D.δ^[j] β₀)
        (Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 (D.f * j))
          (Matrix.SpecialLinearGroup.map (D.orbitField O).subtype A))).prod := by
    intro A
    refine (D.gen.orbitMap_eq_prod O A).trans ?_
    congr 1
    refine List.map_congr_left fun j _ => ?_
    refine (D.gen.orbitFactor_apply O j A).trans ?_
    rw [D.gen_orbitVec]
    rfl
  by_cases hβα : β₀ = α₀
  · refine ⟨RingHom.id _, Function.bijective_id, fun A => ?_⟩
    have hA : Matrix.SpecialLinearGroup.map (RingHom.id (D.orbitField O)) A = A := by
      ext i i'
      simp [Matrix.SpecialLinearGroup.map_apply_coe]
    rw [hA, hgen, hβα]
    rfl
  · have hβ₀' : β₀ = D.δ α₀ := by
      rw [hOα] at hβ₀
      rcases hβ₀ with h | h
      · exact absurd h hβα
      · exact h
    have hne : α₀ ≠ D.δ α₀ := fun h => hβα (hβ₀'.trans h.symm)
    have h2 : orbitCard O = 2 := by
      rw [orbitCard, hOα]
      exact Set.ncard_pair hne
    have hinv := D.orbitFrob_orbitFrob h2
    refine ⟨D.orbitFrob O, Function.Involutive.bijective hinv, fun A => ?_⟩
    have h2' : GenFixedRootDatum.orbitCard O = 2 := h2
    rw [hgen, D.map_subtype_map_orbitFrob, orbitMap, h2, D.prod_range_two, D.prod_range_two,
      D.map_iterateFrobenius_map_of_card_two h2, hβ₀', D.δ_δ]
    have hc := D.gen.commute_rootRankOneGroup_orbitVec hO' (i := 0) (j := 1) (by omega)
      (by omega) (by omega)
    rw [D.gen_orbitVec, D.gen_orbitVec, Function.iterate_zero, id, Function.iterate_one,
      ← hβ₀def, hβ₀', D.δ_δ] at hc
    exact (hc _ ⟨_, rfl⟩ _ ⟨_, rfl⟩).symm

theorem orbitSwap_eq (O : Set (Fin Tag.E6.rank → ℤ)) (σ : D.orbitField O →+* D.orbitField O) :
    Matrix.SpecialLinearGroup.map σ (D.orbitSwap O) = WSL := by
  ext i i'
  rw [Matrix.SpecialLinearGroup.map_apply_coe, coe_WSL,
    Matrix.map_apply]
  fin_cases i <;> fin_cases i' <;>
    simp [orbitSwap, D.neg_one_eq_one_orbitField O]

theorem exists_orbitX_eq_gen {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits) :
    ∃ σ : D.orbitField O →+* D.orbitField O, Function.Bijective σ ∧
      (∀ A, D.orbitMap O A = D.gen.orbitMap O (Matrix.SpecialLinearGroup.map σ A)) ∧
      (∀ c, D.orbitX O c = D.gen.orbitX O (σ c)) ∧ (∀ c, D.orbitY O c = D.gen.orbitY O (σ c)) ∧
      D.orbitN O = D.gen.orbitN O := by
  obtain ⟨σ, hσ, h⟩ := D.exists_orbitMap_eq_gen hO
  refine ⟨σ, hσ, h, fun c => ?_, fun c => ?_, ?_⟩
  · rw [orbitX, h, map_uSL]
    rfl
  · rw [orbitY, h, map_vSL]
    rfl
  · rw [orbitN, h, D.orbitSwap_eq]
    rfl

theorem gen_orbitN {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits) :
    D.gen.orbitN O = D.orbitN O :=
  (D.exists_orbitX_eq_gen hO).choose_spec.2.2.2.2.symm

theorem gen_orbitGroup : D.gen.orbitGroup = D.orbitGroup := by
  show Subgroup.closure _ = Subgroup.closure _
  congr 1
  ext g
  constructor
  · rintro ⟨O, hO, c, hc⟩
    have hO' := D.mem_gen_orbits.1 hO
    obtain ⟨σ, hσ, -, hX, hY, -⟩ := D.exists_orbitX_eq_gen hO'
    obtain ⟨c', rfl⟩ := hσ.2 c
    exact ⟨O, hO', c', by rw [hX, hY]; exact hc⟩
  · rintro ⟨O, hO, c, hc⟩
    obtain ⟨σ, -, -, hX, hY, -⟩ := D.exists_orbitX_eq_gen hO
    exact ⟨O, D.mem_gen_orbits.2 hO, σ c, by rw [← hX, ← hY]; exact hc⟩

theorem orbitGroup_le_rootGroup : D.orbitGroup ≤ D.rootGroup := by
  rw [← D.gen_orbitGroup, ← D.gen_rootSpanJ]
  exact D.gen.orbitGroup_le_rootSpanJ

theorem gen_orbitTorus : D.gen.orbitTorus = D.orbitTorus := by
  show D.gen.orbitGroup ⊓ torusGroup Tag.E6 Ω = D.orbitGroup ⊓ (D.rootGroup ⊓ _)
  rw [D.gen_orbitGroup, ← inf_assoc, inf_of_le_left D.orbitGroup_le_rootGroup]

theorem map_subtype_fixed {H : Subgroup (ModGL Tag.E6 Ω)} (hH : H ≤ adjointGroup Tag.E6 Ω) :
    (H.subgroupOf (adjointGroup Tag.E6 Ω) ⊓ D.gen.F.toMonoidHom.eqLocus (MonoidHom.id _)).map
        (adjointGroup Tag.E6 Ω).subtype = H ⊓ D.psi.eqLocus (MonoidHom.id _) := by
  ext g
  constructor
  · rintro ⟨x, ⟨hxH, hxF⟩, rfl⟩
    exact ⟨Subgroup.mem_subgroupOf.1 hxH, congrArg Subtype.val hxF⟩
  · rintro ⟨hgH, hgF⟩
    exact ⟨⟨g, hH hgH⟩, ⟨Subgroup.mem_subgroupOf.2 hgH, Subtype.ext hgF⟩, rfl⟩

theorem gen_fixedGroup :
    D.gen.fixedGroup.map (adjointGroup Tag.E6 Ω).subtype = D.fixedGroup := by
  rw [GenFixedRootDatum.fixedGroup, D.gen_rootSpanJ]
  exact D.map_subtype_fixed (e6RootSpan_le_adjointGroup _)

theorem gen_fixedUnipotentM : D.gen.fixedUnipotentM = D.fixedUnipotent := by
  rw [GenFixedRootDatum.fixedUnipotentM, GenFixedRootDatum.fixedUnipotent, D.gen_unipotentJ]
  exact D.map_subtype_fixed (e6RootSpan_le_adjointGroup _)

theorem torus_le_adjointGroup : D.torus ≤ adjointGroup Tag.E6 Ω :=
  inf_le_left.trans (e6RootSpan_le_adjointGroup _)

theorem gen_fixedTorus :
    D.gen.fixedTorus.map (adjointGroup Tag.E6 Ω).subtype = D.fixedTorus := by
  rw [GenFixedRootDatum.fixedTorus, D.gen_torusJ]
  exact D.map_subtype_fixed D.torus_le_adjointGroup

theorem gen_fixedRootSpan (S : Set (Fin Tag.E6.rank → ℤ)) :
    (D.gen.fixedRootSpan S).map (adjointGroup Tag.E6 Ω).subtype = D.fixedRootGroup S :=
  D.map_subtype_fixed (e6RootSpan_le_adjointGroup _)

theorem coe_gen_fixedRootSpan (S : Set (Fin Tag.E6.rank → ℤ)) :
    Subtype.val '' (D.gen.fixedRootSpan S : Set (adjointGroup Tag.E6 Ω)) =
      (D.fixedRootGroup S : Set (ModGL Tag.E6 Ω)) := by
  rw [← D.gen_fixedRootSpan, Subgroup.coe_map]
  rfl

theorem gen_orbitBorel : (D.gen.orbitBorel : Set (ModGL Tag.E6 Ω)) = D.orbitBorel := by
  rw [D.gen.coe_orbitBorel_eq_mul, D.gen_orbitTorus, D.gen_fixedUnipotentM]
  ext g
  constructor
  · rintro ⟨t, ht, u, hu, rfl⟩
    exact ⟨t, ht, u, hu, rfl⟩
  · rintro ⟨t, ht, u, hu, rfl⟩
    exact ⟨t, ht, u, hu, rfl⟩

theorem gen_fixedCell (n : ModGL Tag.E6 Ω) : D.gen.fixedCell n = D.cell n := by
  rw [GenFixedRootDatum.fixedCell, cell, D.gen_orbitBorel]

theorem gen_fixedWeyl : D.gen.fixedWeyl = D.relWeyl := by
  rw [D.gen.fixedWeyl_eq_closure, D.gen_orbits]
  rfl

theorem gen_foldedLength (w : WeylGroup Tag.E6) : D.gen.foldedLength w = D.relLength w := by
  rw [GenFixedRootDatum.foldedLength, relLength]
  congr 1
  ext n
  constructor
  · rintro ⟨l, hl, rfl, e⟩
    refine ⟨l.map setReflection, List.length_map _, fun x hx => ?_, e⟩
    obtain ⟨O, hO, rfl⟩ := List.mem_map.1 hx
    exact ⟨O, D.mem_gen_orbits.1 (hl O hO), rfl⟩
  · rintro ⟨l, rfl, hl, e⟩
    obtain ⟨l', hl', rfl⟩ := exists_list_map_eq_of_forall_mem_image hl
    exact ⟨l', fun O hO => D.mem_gen_orbits.2 (hl' O hO), (List.length_map _).symm, e⟩

theorem isOrbitLift_iff {n : ModGL Tag.E6 Ω} {w : WeylGroup Tag.E6} :
    D.IsOrbitLift n w ↔ D.gen.IsOrbitLift n w := by
  constructor
  · rintro ⟨l, hl, e, rfl⟩
    refine ⟨l, fun O hO => D.mem_gen_orbits.2 (hl O hO), e, ?_⟩
    exact congrArg List.prod (List.map_congr_left fun O hO => (D.gen_orbitN (hl O hO)).symm)
  · rintro ⟨l, hl, e, rfl⟩
    refine ⟨l, fun O hO => D.mem_gen_orbits.1 (hl O hO), e, ?_⟩
    exact congrArg List.prod
      (List.map_congr_left fun O hO => D.gen_orbitN (D.mem_gen_orbits.1 (hl O hO)))

end E6EvenFixedRootDatum

end CFSG.RankThree.Lattice
