/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Lattice/SteinbergBIE6EvenGen.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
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
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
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
public import CFSG.LieType.AlgebraicGroups.ToralTwistPinningFrobenius
public import CFSG.LieType.AlgebraicGroups.ToralTwistPinningGeneral
public import CFSG.LieType.AlgebraicGroups.ToralTwistSemilinearDatum
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.C2E6MinusSixDefs
public import CFSG.LieType.Chevalley.C2E6UnitaryFourCompound
public import CFSG.LieType.Chevalley.C2E6UnitaryFourDefs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.ExactNormalFormE
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitMaps
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
public import CFSG.LieType.Chevalley.OrthogonalUnionBruhat
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RationalToralSignDiagramOrbits
public import CFSG.LieType.Chevalley.Refined
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Check
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignKernelSimpleWeyl
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UniversalOrbitBlock
public import CFSG.LocalAnalysis.ComponentInitial.CentralSL2Semilinear
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Chevalley.EvenPinnedRootSL2
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenFixedRootData
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenRoots
public import CFSG.RankThree.Lattice.SteinbergBIE6QplusData
public import CFSG.RankThree.Lattice.SteinbergBIE6QplusFold
public import CFSG.RankThree.Lattice.SteinbergBIGenFixedRootData
public import CFSG.RankThree.Lattice.SteinbergBIListMatrix
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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

open _root_.Classical in
@[expose] def supportChar (S : Set (Fin Tag.E6.rank)) :
    Multiplicative (Fin Tag.E6.rank → ℤ) →* Multiplicative (Fin Tag.E6.rank → ℤ) where
  toFun x := Multiplicative.ofAdd fun i => if i ∈ S then 0 else Multiplicative.toAdd x i
  map_one' := by
    rw [ofAdd_eq_one]
    funext i
    split_ifs <;> rfl
  map_mul' x y := by
    rw [← ofAdd_add]
    congr 1
    funext i
    simp only [toAdd_mul, Pi.add_apply]
    split_ifs <;> simp

theorem supportChar_eq_one_iff (S : Set (Fin Tag.E6.rank)) (α : Fin Tag.E6.rank → ℤ) :
    supportChar S (Multiplicative.ofAdd α) = 1 ↔ ∀ i ∉ S, α i = 0 := by
  classical
  change Multiplicative.ofAdd _ = 1 ↔ _
  rw [ofAdd_eq_one, funext_iff]
  refine forall_congr' fun i => ?_
  by_cases hi : i ∈ S <;> simp [hi]

theorem kernelRoots_supportChar (S : Set (Fin Tag.E6.rank)) :
    kernelRoots (supportChar S) = parabolicRoots Tag.E6 S := by
  ext α
  exact and_congr_right' (supportChar_eq_one_iff S α)

theorem iform_single_left_eq (j : Fin Tag.E6.rank) (α : Fin Tag.E6.rank → ℤ) :
    iform (Pi.single j 1) α = ∑ k, Tag.E6.symmetrizedCartan j k * α k := by
  rw [iform, Finset.sum_eq_single j]
  · simp
  · intro b _ hb
    simp [hb]
  · simp

theorem iform_self_eq_sum (α : Fin Tag.E6.rank → ℤ) :
    iform α α = ∑ j, α j * iform (Pi.single j 1) α := by
  rw [iform]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [iform_single_left_eq, Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => by ring

theorem exists_iform_single_ne_zero {α : Fin Tag.E6.rank → ℤ} (hα : IsRoot Tag.E6 α) :
    ∃ j, α j ≠ 0 ∧ iform (Pi.single j 1) α ≠ 0 := by
  by_contra h
  push Not at h
  have e := iform_self_eq_sum α
  rw [iform_self_E6 hα, Finset.sum_eq_zero fun j _ => by
    by_cases hj : α j = 0
    · rw [hj, zero_mul]
    · rw [h j hj, mul_zero]] at e
  omega

namespace E6EvenFixedRootDatum

variable {Ω : Type} [Field Ω] [CharP Ω 2] [IsAlgClosed Ω] (D : E6EvenFixedRootDatum Ω)

@[expose] def chi :
    Multiplicative (Fin Tag.E6.rank → ℤ) →* Multiplicative (Fin Tag.E6.rank → ℤ) :=
  supportChar D.support

theorem kernelRoots_chi : kernelRoots D.chi = D.Ξ := by
  rw [chi, kernelRoots_supportChar, D.Ξ_eq_parabolicRoots]

@[expose] def deltaHom : (Fin Tag.E6.rank → ℤ) →+ (Fin Tag.E6.rank → ℤ) :=
  AddMonoidHom.mk' D.δ D.δ_add

@[expose] def theta : (Fin Tag.E6.rank → ℝ) →ₗ[ℝ] (Fin Tag.E6.rank → ℝ) :=
  latticeRealExt D.deltaHom

theorem theta_toReal (v : Fin Tag.E6.rank → ℤ) : D.theta (toReal v) = toReal (D.δ v) :=
  latticeRealExt_toReal _ v

theorem theta_pow_toReal (m : ℕ) (v : Fin Tag.E6.rank → ℤ) :
    (D.theta ^ m) (toReal v) = toReal (D.δ^[m] v) :=
  latticeRealExt_pow_toReal _ m v

theorem δ_injective : Function.Injective D.δ := fun x y h => by
  rw [← D.δ_δ x, h, D.δ_δ]

theorem iterate_δ (m : ℕ) (x : Fin Tag.E6.rank → ℤ) : D.δ^[m] x = x ∨ D.δ^[m] x = D.δ x := by
  induction m with
  | zero => exact Or.inl rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply']
    rcases ih with h | h
    · rw [h]
      exact Or.inr rfl
    · rw [h, D.δ_δ]
      exact Or.inl rfl

theorem thetaOrbit_eq_iterate (α : Fin Tag.E6.rank → ℤ) :
    thetaOrbit D.theta α = {β | ∃ k : ℕ, β = D.δ^[k] α} := by
  ext β
  simp only [thetaOrbit, Set.mem_ofPred_eq, D.theta_pow_toReal]
  exact exists_congr fun m => ⟨fun h => (toReal_injective h).symm, fun h => by rw [h]⟩

theorem thetaOrbit_eq (α : Fin Tag.E6.rank → ℤ) : thetaOrbit D.theta α = {α, D.δ α} := by
  rw [thetaOrbit_eq_iterate]
  ext β
  simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨m, rfl⟩
    exact D.iterate_δ m α
  · rintro (rfl | rfl)
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩

theorem simpleOrbit_eq_thetaOrbit (j : Fin Tag.E6.rank) :
    D.simpleOrbit j = thetaOrbit D.theta (Pi.single j 1) := by
  rw [thetaOrbit_eq_iterate]
  rfl

theorem image_δ_Ξ : D.δ '' D.Ξ = D.Ξ := by
  refine Set.Subset.antisymm ?_ fun α hα => ⟨D.δ α, D.δ_mem_Ξ hα, D.δ_δ α⟩
  rintro _ ⟨α, hα, rfl⟩
  exact D.δ_mem_Ξ hα

theorem single_mem_kernelRoots {j : Fin Tag.E6.rank} (hj : j ∈ D.support) :
    Pi.single j 1 ∈ kernelRoots D.chi := by
  rw [D.kernelRoots_chi]
  exact hj

theorem mem_support_of_ne_zero {α : Fin Tag.E6.rank → ℤ} (hα : α ∈ D.Ξ) {j : Fin Tag.E6.rank}
    (hj : α j ≠ 0) : j ∈ D.support := by
  rw [D.Ξ_eq_parabolicRoots] at hα
  by_contra h
  exact hj (hα.2 j h)

theorem mem_support_iff_component {j : Fin Tag.E6.rank} :
    j ∈ D.support ↔ j ∈ e6JComponent (e6QpSupport D.qpIndex) D.i₀ ∨
      j ∈ e6JComponent (e6QpSupport D.qpIndex) (e6QpPerm D.qpIndex D.i₀) := by
  change Pi.single j 1 ∈ D.Ξ ↔ _
  rw [D.Ξ_eq, e6Xi_eq D.qpIndex D.i₀_mem', Set.mem_union, single_mem_parabolicRoots_iff,
    single_mem_parabolicRoots_iff]

theorem mem_unionSimpleRoots_iff {β : Fin Tag.E6.rank → ℤ} :
    β ∈ unionSimpleRoots D.chi Set.univ ↔ ∃ j ∈ D.support, β = Pi.single j 1 := by
  constructor
  · rintro ⟨i, -, hβ⟩
    obtain ⟨hβr, ⟨⟨hβK, hβc⟩, hβpos⟩, hβmin⟩ := mem_simpleRoots.1 hβ
    by_cases h1 : height β = 1
    · obtain ⟨j, rfl⟩ := eq_single_of_height_eq_one hβr h1
      refine ⟨j, ?_, rfl⟩
      rw [mem_support_iff, ← D.kernelRoots_chi]
      exact hβK
    · exfalso
      obtain ⟨j, hγ⟩ := exists_root_sub_single hβr (by omega)
      set γ := β - Pi.single j 1 with hγdef
      have hβγ : β = γ + Pi.single j 1 := by rw [hγdef, sub_add_cancel]
      have hγpos : 0 < height γ := by
        rw [hγdef, height_sub, height_single]
        omega
      have hγj : iform γ (Pi.single j 1) = -1 := by
        have e := iform_self_E6 hβr
        rw [hβγ, iform_add_left, iform_add_right, iform_add_right, iform_self_E6 hγ,
          iform_comm (Pi.single j 1) γ, show iform (Pi.single j 1 : Fin Tag.E6.rank → ℤ)
            (Pi.single j 1) = 2 from iform_self_E6 (isRoot_single Tag.E6 j)] at e
        omega
      have hβΞ : β ∈ D.Ξ := D.kernelRoots_chi ▸ hβK
      have hjβ : β j ≠ 0 := by
        have e : β j = γ j + 1 := by rw [hβγ]; simp
        have hnn := (IsRoot.height_pos_iff hγ).1 hγpos j
        omega
      have hjS := D.mem_support_of_ne_zero hβΞ hjβ
      have hjK := D.single_mem_kernelRoots hjS
      have hγK : γ ∈ kernelRoots D.chi := by
        rw [D.kernelRoots_chi, D.Ξ_eq_parabolicRoots]
        refine ⟨hγ, fun i hi => ?_⟩
        have hij : i ≠ j := fun e => hi (e ▸ hjS)
        have hβi : β i = 0 := by
          rw [D.Ξ_eq_parabolicRoots] at hβΞ
          exact hβΞ.2 i hi
        rw [hγdef, Pi.sub_apply, hβi, Pi.single_apply,
          ite_eq_right_iff.2 (fun h => absurd h hij), sub_zero]
      have hγc : (⟦⟨γ, hγK⟩⟧ : KernelComponent D.chi) = i := by
        refine (mk_eq_of_iform_ne_zero (β := ⟨β, hβK⟩) ?_).trans hβc
        change iform γ β ≠ 0
        rw [hβγ, iform_add_right, iform_self_E6 hγ, hγj]
        omega
      have hjc : (⟦⟨Pi.single j 1, hjK⟩⟧ : KernelComponent D.chi) = i := by
        refine (mk_eq_of_iform_ne_zero (β := ⟨β, hβK⟩) ?_).trans hβc
        change iform (Pi.single j 1) β ≠ 0
        rw [hβγ, iform_add_right, iform_comm, hγj, show iform (Pi.single j 1 : Fin Tag.E6.rank → ℤ)
          (Pi.single j 1) = 2 from iform_self_E6 (isRoot_single Tag.E6 j)]
        omega
      exact hβmin γ ⟨⟨hγK, hγc⟩, hγpos⟩ (Pi.single j 1) ⟨⟨hjK, hjc⟩, by rw [height_single]; omega⟩
        hβγ
  · rintro ⟨j, hj, rfl⟩
    have hjK := D.single_mem_kernelRoots hj
    refine ⟨⟦⟨_, hjK⟩⟧, Set.mem_univ _, mem_simpleRoots.2 ⟨isRoot_single _ _,
      ⟨⟨hjK, rfl⟩, by rw [height_single]; omega⟩, ?_⟩⟩
    rintro γ ⟨-, hγ⟩ δ' ⟨-, hδ⟩ e
    have h := congrArg height e
    rw [height_add, height_single] at h
    omega

theorem image_δ_unionSimpleRoots :
    D.deltaHom '' unionSimpleRoots D.chi Set.univ = unionSimpleRoots D.chi Set.univ := by
  ext β
  simp only [Set.mem_image, D.mem_unionSimpleRoots_iff]
  constructor
  · rintro ⟨_, ⟨j, hj, rfl⟩, rfl⟩
    exact ⟨_, D.perm_mem_support hj, D.δ_single hj⟩
  · rintro ⟨j, hj, rfl⟩
    refine ⟨_, ⟨_, D.perm_mem_support hj, rfl⟩, ?_⟩
    change D.δ _ = _
    rw [← D.δ_single hj, D.δ_δ]

theorem exists_single_mk_eq {α : Fin Tag.E6.rank → ℤ} (hα : α ∈ kernelRoots D.chi) :
    ∃ j ∈ D.support, ∃ hj : Pi.single j 1 ∈ kernelRoots D.chi,
      (⟦⟨α, hα⟩⟧ : KernelComponent D.chi) = ⟦⟨Pi.single j 1, hj⟩⟧ := by
  obtain ⟨j, hj, hne⟩ := exists_iform_single_ne_zero hα.1
  have hjS := D.mem_support_of_ne_zero (D.kernelRoots_chi ▸ hα) hj
  exact ⟨j, hjS, D.single_mem_kernelRoots hjS, mk_eq_of_iform_ne_zero (by
    change iform α (Pi.single j 1) ≠ 0
    rw [iform_comm]
    exact hne)⟩

theorem mk_single_eq_of_reflTransGen {a b : Fin Tag.E6.rank}
    (hab : Relation.ReflTransGen (e6JAdj (e6QpSupport D.qpIndex)) a b)
    (hsub : ∀ c, Relation.ReflTransGen (e6JAdj (e6QpSupport D.qpIndex)) a c → c ∈ D.support)
    (ha : Pi.single a 1 ∈ kernelRoots D.chi) :
    ∀ hb : Pi.single b 1 ∈ kernelRoots D.chi,
      (⟦⟨Pi.single a 1, ha⟩⟧ : KernelComponent D.chi) = ⟦⟨Pi.single b 1, hb⟩⟧ := by
  induction hab with
  | refl => exact fun _ => rfl
  | tail hac hcd ih =>
    intro hd
    refine (ih (D.single_mem_kernelRoots (hsub _ hac))).trans (mk_eq_of_iform_ne_zero ?_)
    change iform (Pi.single _ 1) (Pi.single _ 1) ≠ 0
    rw [iform_single_single_E6']
    exact hcd.2.2.2

theorem isThetaOrbit_univ : ∃ i₀ : KernelComponent D.chi,
    (Set.univ : Set (KernelComponent D.chi)) = {i | ∃ m : ℕ, ∃ α ∈ componentRoots D.chi i₀,
      ∃ β ∈ componentRoots D.chi i, (D.theta ^ m) (toReal α) = toReal β} := by
  have hC : ∀ c, Relation.ReflTransGen (e6JAdj (e6QpSupport D.qpIndex)) D.i₀ c →
      c ∈ D.support := fun c h => D.mem_support_iff_component.2 (Or.inl h)
  have hC' : ∀ c, Relation.ReflTransGen (e6JAdj (e6QpSupport D.qpIndex))
      (e6QpPerm D.qpIndex D.i₀) c → c ∈ D.support :=
    fun c h => D.mem_support_iff_component.2 (Or.inr h)
  have hi₀S : D.i₀ ∈ D.support := hC _ Relation.ReflTransGen.refl
  have hπS : e6QpPerm D.qpIndex D.i₀ ∈ D.support := hC' _ Relation.ReflTransGen.refl
  have hi₀K := D.single_mem_kernelRoots hi₀S
  have hπK := D.single_mem_kernelRoots hπS
  refine ⟨⟦⟨_, hi₀K⟩⟧, (Set.eq_univ_of_forall fun i => ?_).symm⟩
  obtain ⟨⟨γ, hγ⟩, rfl⟩ := Quotient.exists_rep i
  obtain ⟨j, hjS, hjK, hγj⟩ := D.exists_single_mk_eq hγ
  rcases D.mem_support_iff_component.1 hjS with hj | hj
  · have e := (D.mk_single_eq_of_reflTransGen hj hC hi₀K hjK).trans hγj.symm
    exact ⟨0, _, ⟨hi₀K, rfl⟩, _, ⟨hi₀K, e⟩, by rw [pow_zero, Module.End.one_apply]⟩
  · have e := (D.mk_single_eq_of_reflTransGen hj hC' hπK hjK).trans hγj.symm
    exact ⟨1, _, ⟨hi₀K, rfl⟩, _, ⟨hπK, e⟩, by rw [pow_one, D.theta_toReal, D.δ_single hi₀S]⟩

theorem orbit_orthogonal' {α : Fin Tag.E6.rank → ℤ} (hα : α ∈ kernelRoots D.chi)
    {β γ : Fin Tag.E6.rank → ℤ} (hβ : β ∈ thetaOrbit D.theta α) (hγ : γ ∈ thetaOrbit D.theta α)
    (hne : β ≠ γ) : iform β γ = 0 := by
  have hαΞ : α ∈ D.Ξ := D.kernelRoots_chi ▸ hα
  rw [thetaOrbit_eq] at hβ hγ
  rcases hβ with rfl | rfl <;> rcases hγ with rfl | rfl
  · exact absurd rfl hne
  · exact D.iform_δ_eq_zero hαΞ (Ne.symm hne)
  · rw [iform_comm]
    exact D.iform_δ_eq_zero hαΞ hne
  · exact absurd rfl hne

theorem orbit_reflection' {α : Fin Tag.E6.rank → ℤ} (hα : α ∈ kernelRoots D.chi) :
    ∃ w ∈ Subgroup.closure ((fun β => setReflection (thetaOrbit D.theta β)) ''
      unionSimpleRoots D.chi Set.univ),
      ∃ β ∈ unionSimpleRoots D.chi Set.univ,
        (fun γ => w • γ) '' thetaOrbit D.theta α = thetaOrbit D.theta β := by
  have hαΞ : α ∈ e6Xi (e6QpSupport D.qpIndex) D.i₀ := by
    rw [← D.Ξ_eq, ← D.kernelRoots_chi]
    exact hα
  obtain ⟨w, hw, O, hO, hwO⟩ := exists_smul_e6Orbit_eq D.qpIndex D.i₀_mem' D.orth hαΞ
  obtain ⟨j, hj, rfl⟩ := hO
  have hjS : j ∈ D.support := by
    rw [mem_support_iff, D.Ξ_eq]
    exact hj
  have hjΔ : Pi.single j 1 ∈ unionSimpleRoots D.chi Set.univ :=
    D.mem_unionSimpleRoots_iff.2 ⟨j, hjS, rfl⟩
  have hsimple : ∀ i, Pi.single i 1 ∈ e6Xi (e6QpSupport D.qpIndex) D.i₀ →
      e6SimpleOrbit (e6QpSupport D.qpIndex) i = thetaOrbit D.theta (Pi.single i 1) := by
    intro i _
    rw [thetaOrbit_eq_iterate, D.δ_eq]
    rfl
  have hle : e6RelWeyl (e6QpSupport D.qpIndex) D.i₀ ≤ Subgroup.closure
      ((fun β => setReflection (thetaOrbit D.theta β)) '' unionSimpleRoots D.chi Set.univ) := by
    refine Subgroup.closure_mono ?_
    rintro _ ⟨_, ⟨i, hi, rfl⟩, rfl⟩
    have hiS : i ∈ D.support := by
      rw [mem_support_iff, D.Ξ_eq]
      exact hi
    exact ⟨Pi.single i 1, D.mem_unionSimpleRoots_iff.2 ⟨i, hiS, rfl⟩, by rw [hsimple i hi]⟩
  have hroot : e6RootOrbit (e6QpSupport D.qpIndex) α = thetaOrbit D.theta α := by
    rw [thetaOrbit_eq_iterate, D.δ_eq]
    rfl
  refine ⟨w⁻¹, hle (inv_mem hw), _, hjΔ, ?_⟩
  rw [← hroot, ← hwO, Set.image_image, ← hsimple j hj]
  simp only [inv_smul_smul, Set.image_id']

@[expose] def psiAut : MulAut (ModGL Tag.E6 Ω) :=
  (exactEntrywiseAut Tag.E6 (iterateFrobeniusEquiv Ω 2 D.f)).trans (MulAut.conj D.psiRep)

theorem psiAut_apply (g : ModGL Tag.E6 Ω) : D.psiAut g = D.psi g :=
  rfl

theorem psi_eq_frobTwistGL : D.psi = frobTwistGL Tag.E6 Ω 2 D.f D.psiRep :=
  rfl

theorem psiRep_mem_adjointGroup : D.psiRep ∈ adjointGroup Tag.E6 Ω :=
  mul_mem (canonicalRep_mem_adjointGroup _ Ω _) (canonicalRep_mem_adjointGroup _ Ω _)

theorem psiRep_mem_normalizer :
    D.psiRep ∈ Subgroup.normalizer (torusGroup Tag.E6 Ω : Set (ModGL Tag.E6 Ω)) :=
  mul_mem (mem_normalizer_torusGroup_of_mem_monomialSubgroup
    (canonicalRep_mem_monomialSubgroup Ω _))
    (mem_normalizer_torusGroup_of_mem_monomialSubgroup (canonicalRep_mem_monomialSubgroup Ω _))

theorem map_psiAut_adjointGroup :
    (adjointGroup Tag.E6 Ω).map D.psiAut.toMonoidHom = adjointGroup Tag.E6 Ω := by
  have e : D.psiAut.toMonoidHom = (MulAut.conj D.psiRep).toMonoidHom.comp
      (exactEntrywiseAut Tag.E6 (iterateFrobeniusEquiv Ω 2 D.f)).toMonoidHom := rfl
  rw [e, ← Subgroup.map_map, map_exactEntrywiseAut _ (Or.inl rfl),
    map_conj_eq_of_mem_normalizer (Subgroup.le_normalizer D.psiRep_mem_adjointGroup)]

@[expose] def psiC : MulAut (adjointGroup Tag.E6 Ω) :=
  ((adjointGroup Tag.E6 Ω).equivMapOfInjective D.psiAut.toMonoidHom D.psiAut.injective).trans
    (MulEquiv.subgroupCongr D.map_psiAut_adjointGroup)

theorem coe_psiC (x : adjointGroup Tag.E6 Ω) : (D.psiC x : ModGL Tag.E6 Ω) = D.psi x :=
  rfl

omit [IsAlgClosed Ω] in
theorem canonicalRep_conj_pinnedX (w : WeylGroup Tag.E6) {γ : Fin Tag.E6.rank → ℤ}
    (hγ : IsRoot Tag.E6 γ) (c : Ω) :
    canonicalRep (coxeterSystem Tag.E6) Ω w * pinnedX Tag.E6 Ω γ c *
        (canonicalRep (coxeterSystem Tag.E6) Ω w)⁻¹ = pinnedX Tag.E6 Ω (w • γ) c := by
  obtain ⟨ω, hω, rfl⟩ := (coxeterSystem Tag.E6).exists_isReduced w
  rw [canonicalRep_wordProd hω]
  exact CFSG.RankThree.Chevalley.list_prod_weylElt_conj_pinnedX_of_charTwo ω hγ c

theorem psiRep_conj_pinnedX {γ : Fin Tag.E6.rank → ℤ} (hγ : IsRoot Tag.E6 γ) (c : Ω) :
    D.psiRep * pinnedX Tag.E6 Ω γ c * D.psiRep⁻¹ = pinnedX Tag.E6 Ω (D.δ γ) c := by
  have h0 := canonicalRep_conj_pinnedX e6W0 hγ c
  have h1 := canonicalRep_conj_pinnedX D.wJ (IsRoot.smul hγ e6W0) c
  calc D.psiRep * pinnedX Tag.E6 Ω γ c * D.psiRep⁻¹
      = canonicalRep (coxeterSystem Tag.E6) Ω D.wJ * (canonicalRep (coxeterSystem Tag.E6) Ω e6W0 *
          pinnedX Tag.E6 Ω γ c * (canonicalRep (coxeterSystem Tag.E6) Ω e6W0)⁻¹) *
          (canonicalRep (coxeterSystem Tag.E6) Ω D.wJ)⁻¹ := by
        rw [psiRep, _root_.mul_inv_rev]
        group
    _ = pinnedX Tag.E6 Ω (D.wJ • e6W0 • γ) c := by rw [h0, h1]
    _ = pinnedX Tag.E6 Ω (D.δ γ) c := by
        rw [e6W0_smul, smul_neg]
        rfl

theorem isRoot_δ {γ : Fin Tag.E6.rank → ℤ} (hγ : IsRoot Tag.E6 γ) : IsRoot Tag.E6 (D.δ γ) :=
  isRoot_e6Delta D.J hγ

theorem psi_pinnedX {γ : Fin Tag.E6.rank → ℤ} (hγ : IsRoot Tag.E6 γ) (c : Ω) :
    D.psi (pinnedX Tag.E6 Ω γ c) = pinnedX Tag.E6 Ω (D.δ γ) (iterateFrobenius Ω 2 D.f c) := by
  rw [psi_eq_frobTwistGL, frobTwistGL_apply, entrywiseFrobGL_pinnedX, D.psiRep_conj_pinnedX hγ]

theorem psi_rootSL2 {β : Fin Tag.E6.rank → ℤ} (hβ : IsRoot Tag.E6 β) (A : SL2 Ω) :
    D.psi (rootSL2 Tag.E6 Ω β A) = rootSL2 Tag.E6 Ω (D.δ β)
      (Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 D.f) A) := by
  have hδβ := D.isRoot_δ hβ
  have h : D.psi.comp (rootSL2 Tag.E6 Ω β) = (rootSL2 Tag.E6 Ω (D.δ β)).comp
      (Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 D.f)) :=
    MonoidHom.eq_of_eqOn_dense CFSG.LocalAnalysis.ComponentInitial.sl2_closure_upper_lower
      fun g hg => by
      rcases hg with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · change D.psi (rootSL2 Tag.E6 Ω β (uSL c)) = rootSL2 Tag.E6 Ω (D.δ β)
          (Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 D.f) (uSL c))
        rw [CFSG.RankThree.Chevalley.rootSL2_uSL_of_charTwo hβ, map_uSL,
          CFSG.RankThree.Chevalley.rootSL2_uSL_of_charTwo hδβ, D.psi_pinnedX hβ]
      · change D.psi (rootSL2 Tag.E6 Ω β (vSL c)) = rootSL2 Tag.E6 Ω (D.δ β)
          (Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 D.f) (vSL c))
        rw [CFSG.RankThree.Chevalley.rootSL2_vSL_of_charTwo hβ, map_vSL,
          CFSG.RankThree.Chevalley.rootSL2_vSL_of_charTwo hδβ, D.psi_pinnedX (IsRoot.neg hβ),
          D.δ_neg]
  exact DFunLike.congr_fun h A

theorem map_torusGroup_psiC :
    ((torusGroup Tag.E6 Ω).subgroupOf (adjointGroup Tag.E6 Ω)).map D.psiC.toMonoidHom =
      (torusGroup Tag.E6 Ω).subgroupOf (adjointGroup Tag.E6 Ω) :=
  map_subgroupOf_adjointGroup D.coe_psiC torusGroup_le_adjointGroup
    (map_frobTwistGL_torusGroup 2 D.f D.psiRep_mem_normalizer)

theorem map_rootSubgroup_psiC {α : Fin Tag.E6.rank → ℤ} (hα : IsRoot Tag.E6 α) :
    ((rootSubgroup Tag.E6 Ω α).subgroupOf (adjointGroup Tag.E6 Ω)).map D.psiC.toMonoidHom =
      (rootSubgroup Tag.E6 Ω (D.δ α)).subgroupOf (adjointGroup Tag.E6 Ω) :=
  map_subgroupOf_adjointGroup D.coe_psiC (rootSubgroup_le_adjointGroup α)
    (map_frobTwistGL_rootSubgroup_of_conj 2 D.f
      (fun γ hγ => ⟨1, fun c => by rw [Units.val_one, one_mul, D.psiRep_conj_pinnedX hγ]⟩) hα)

@[expose] def gen : GenFixedRootDatum Tag.E6 2 Ω (Multiplicative (Fin Tag.E6.rank → ℤ)) where
  simplyLaced := Or.inr (Or.inl rfl)
  e := D.f
  one_le_e := by have := D.two_le_f; omega
  χ := D.chi
  θ := D.theta
  isometry := latticeRealExt_isometry _ D.iform_δ
  bijOn_kernelRoots := by
    rw [D.kernelRoots_chi]
    exact bijOn_latticeRealExt D.δ_injective D.image_δ_Ξ
  bijOn_simpleRoots := bijOn_latticeRealExt D.δ_injective D.image_δ_unionSimpleRoots
  orbit_orthogonal := fun _ hα _ hβ _ hγ hne => D.orbit_orthogonal' hα hβ hγ hne
  orbit_reflection := fun _ hα => D.orbit_reflection' hα
  F := D.psiC
  map_torusGroup := D.map_torusGroup_psiC
  map_rootSubgroup := fun α hα α' h => by
    have e : α' = D.δ α := toReal_injective (h.symm.trans (D.theta_toReal α))
    subst e
    exact D.map_rootSubgroup_psiC hα.1
  map_rootSL2 := fun β hβ β' h A x hx => by
    have e : β' = D.δ β := toReal_injective (h.symm.trans (D.theta_toReal β))
    subst e
    obtain ⟨j, -, rfl⟩ := D.mem_unionSimpleRoots_iff.1 hβ
    rw [D.coe_psiC, hx]
    exact D.psi_rootSL2 (isRoot_single _ _) A
  J := Set.univ
  isThetaOrbit := D.isThetaOrbit_univ

end E6EvenFixedRootDatum

end CFSG.RankThree.Lattice
