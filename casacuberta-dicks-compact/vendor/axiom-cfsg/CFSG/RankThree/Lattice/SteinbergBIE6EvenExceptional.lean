/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Lattice/SteinbergBIE6EvenExceptional.lean`.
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
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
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
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.C2E6MinusSixDefs
public import CFSG.LieType.Chevalley.C2E6RootOperators
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatDefs
public import CFSG.LieType.Chevalley.C2E6UnitaryFourCompound
public import CFSG.LieType.Chevalley.C2E6UnitaryFourDefs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.E7SupportedBruhat
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RootCommutator
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.Poly
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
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
public import CFSG.LieType.Steinberg.TwistedE6.Roots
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
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Chevalley.SteinbergBIE6Commutant
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenCommutant
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenFixedRootData
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenGen
public import CFSG.RankThree.Lattice.SteinbergBIE6QplusData
public import CFSG.RankThree.Lattice.SteinbergBIE6QplusFold
public import CFSG.RankThree.Lattice.SteinbergBIGenFixedRootData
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
open CFSG.RankThree.E6 CFSG.LieType.AlgebraicGroups CFSG.RankThree.Chevalley
open CFSG.LieType.Chevalley.C2E6Std
open scoped Pointwise commutatorElement

section Psi

variable (Ω : Type) [Field Ω] [CharP Ω 2]

@[expose] def e6PsiRep (J : Set (Fin Tag.E6.rank)) : ModGL Tag.E6 Ω :=
  canonicalRep (coxeterSystem Tag.E6) Ω (e6Longest J) * canonicalRep (coxeterSystem Tag.E6) Ω e6W0

@[expose] def e6Psi (J : Set (Fin Tag.E6.rank)) (f : ℕ) : ModGL Tag.E6 Ω →* ModGL Tag.E6 Ω :=
  (MulAut.conj (e6PsiRep Ω J)).toMonoidHom.comp
    (Units.map (entrywiseHom (iterateFrobenius Ω 2 f)))

variable {Ω}

theorem E6EvenFixedRootDatum.psi_eq_e6Psi [IsAlgClosed Ω] (D : E6EvenFixedRootDatum Ω) :
    D.psi = e6Psi Ω D.J D.f :=
  rfl

theorem e6PsiRep_conj_pinnedX (J : Set (Fin Tag.E6.rank)) {γ : Fin Tag.E6.rank → ℤ}
    (hγ : IsRoot Tag.E6 γ) (c : Ω) :
    e6PsiRep Ω J * pinnedX Tag.E6 Ω γ c * (e6PsiRep Ω J)⁻¹ =
      pinnedX Tag.E6 Ω (e6Delta J γ) c := by
  have h0 := E6EvenFixedRootDatum.canonicalRep_conj_pinnedX e6W0 hγ c
  have h1 := E6EvenFixedRootDatum.canonicalRep_conj_pinnedX (e6Longest J)
    (IsRoot.smul hγ e6W0) c
  calc e6PsiRep Ω J * pinnedX Tag.E6 Ω γ c * (e6PsiRep Ω J)⁻¹
      = canonicalRep (coxeterSystem Tag.E6) Ω (e6Longest J) *
          (canonicalRep (coxeterSystem Tag.E6) Ω e6W0 * pinnedX Tag.E6 Ω γ c *
            (canonicalRep (coxeterSystem Tag.E6) Ω e6W0)⁻¹) *
          (canonicalRep (coxeterSystem Tag.E6) Ω (e6Longest J))⁻¹ := by
        rw [e6PsiRep, _root_.mul_inv_rev]
        group
    _ = pinnedX Tag.E6 Ω (e6Longest J • e6W0 • γ) c := by rw [h0, h1]
    _ = pinnedX Tag.E6 Ω (e6Delta J γ) c := by
        rw [e6W0_smul, smul_neg]
        rfl

theorem e6Psi_pinnedX (J : Set (Fin Tag.E6.rank)) (f : ℕ) {γ : Fin Tag.E6.rank → ℤ}
    (hγ : IsRoot Tag.E6 γ) (c : Ω) :
    e6Psi Ω J f (pinnedX Tag.E6 Ω γ c) = pinnedX Tag.E6 Ω (e6Delta J γ) (c ^ 2 ^ f) := by
  change e6PsiRep Ω J * entrywiseFrobGL Tag.E6 Ω 2 f (pinnedX Tag.E6 Ω γ c) *
    (e6PsiRep Ω J)⁻¹ = _
  rw [entrywiseFrobGL_pinnedX, e6PsiRep_conj_pinnedX J hγ, iterateFrobenius_def]

end Psi

section Quad

variable {Ω : Type} [Field Ω]

theorem pinnedCoeff_E6_three (α : Fin Tag.E6.rank → ℤ) : pinnedCoeff Tag.E6 Ω α 3 = 0 := by
  simp [pinnedCoeff, xCoeff_E6_three]

theorem pinnedX_E6_eq (α : Fin Tag.E6.rank → ℤ) (c : Ω) :
    (pinnedX Tag.E6 Ω α c : Module.End Ω (RootModule Tag.E6 Ω)) =
      1 + c • pinnedCoeff Tag.E6 Ω α 1 + c ^ 2 • pinnedCoeff Tag.E6 Ω α 2 := by
  rw [pinnedX_eq_sum, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_one, pinnedCoeff_zero, pinnedCoeff_E6_three, pow_zero, one_smul, pow_one,
    smul_zero, add_zero]

theorem commute_pinnedX_of_three_le_card {X : Module.End Ω (RootModule Tag.E6 Ω)}
    {α : Fin Tag.E6.rank → ℤ} {F : Finset Ω} (hF : 3 ≤ F.card)
    (h : ∀ c ∈ F, Commute X (pinnedX Tag.E6 Ω α c : Module.End Ω (RootModule Tag.E6 Ω)))
    (c : Ω) : Commute X (pinnedX Tag.E6 Ω α c : Module.End Ω (RootModule Tag.E6 Ω)) := by
  obtain ⟨hA, hB⟩ := commute_of_three_le_card hF fun c hc => by
    rw [← pinnedX_E6_eq]
    exact h c hc
  rw [pinnedX_E6_eq]
  exact commute_one_add_of_commute hA hB c

theorem exists_pow_sub_add_eq_zero [IsAlgClosed Ω] {q : ℕ} (hq : 2 ≤ q) (b : Ω) :
    ∃ c : Ω, c ^ q - c + b = 0 := by
  have hdeg : (Polynomial.X ^ q - Polynomial.X + Polynomial.C b : Polynomial Ω).natDegree = q := by
    compute_degree!
    · have h1 : (1 : ℕ) ≠ q := by omega
      have h0 : q ≠ 0 := by omega
      simp [h1, h0]
    · omega
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_root
    (Polynomial.X ^ q - Polynomial.X + Polynomial.C b : Polynomial Ω) (by
      rw [Polynomial.degree_eq_natDegree (by intro h; rw [h] at hdeg; simp at hdeg; omega), hdeg]
      exact_mod_cast (by omega : q ≠ 0))
  refine ⟨c, ?_⟩
  simpa using hc

theorem exists_finset_frobeniusFixed [CharP Ω 2] [IsAlgClosed Ω] {n : ℕ} (hn : 0 < n) :
    ∃ F : Finset Ω, F.card = 2 ^ n ∧ ∀ a, a ∈ F ↔ a ^ 2 ^ n = a := by
  have h := card_frobeniusFixedField (k := Ω) (p := 2) hn
  have hfin : ((frobeniusFixedField Ω 2 n : Subfield Ω) : Set Ω).Finite := by
    have : Finite (frobeniusFixedField Ω 2 n) := Nat.finite_of_card_ne_zero (by
      rw [h]
      positivity)
    exact Set.toFinite _
  refine ⟨hfin.toFinset, ?_, fun a => ?_⟩
  · rw [← Nat.card_eq_card_finite_toFinset hfin]
    exact h
  · rw [hfin.mem_toFinset, SetLike.mem_coe, mem_frobeniusFixedField]

end Quad

section Factor

abbrev e6Supp24 : Set (Fin Tag.E6.rank) :=
  e6QpSupport 12

@[expose] def e6Q24 (Ω : Type) [Field Ω] : Subgroup (ModGL Tag.E6 Ω) :=
  rootSpan Tag.E6 Ω (parabolicRoots Tag.E6 e6Supp24)

@[expose] def e6P24 (Ω : Type) [Field Ω] [CharP Ω 2] (J : Set (Fin Tag.E6.rank)) (f : ℕ) :
    Subgroup (ModGL Tag.E6 Ω) :=
  e6Q24 Ω ⊓ (e6Psi Ω J f).eqLocus (MonoidHom.id _)

abbrev e6ε : Fin Tag.E6.rank → ℤ :=
  Pi.single 1 1

abbrev e6ε' : Fin Tag.E6.rank → ℤ :=
  Pi.single 3 1

theorem e6Q24_eq_subsystemGroup (Ω : Type) [Field Ω] :
    e6Q24 Ω = subsystemGroup Tag.E6 Ω e6Supp24 :=
  (subsystemGroup_eq_rootSpan _).symm

theorem one_mem_e6Supp24 : (1 : Fin Tag.E6.rank) ∈ e6Supp24 := by
  show (1 : Fin Tag.E6.rank) ∈ e6QpSupportList 12
  decide

theorem three_mem_e6Supp24 : (3 : Fin Tag.E6.rank) ∈ e6Supp24 := by
  show (3 : Fin Tag.E6.rank) ∈ e6QpSupportList 12
  decide

theorem mem_e6Supp24_iff {j : Fin Tag.E6.rank} : j ∈ e6Supp24 ↔ j = 1 ∨ j = 3 := by
  show j ∈ e6QpSupportList 12 ↔ _
  fin_cases j <;> decide

theorem isRoot_e6ε_add : IsRoot Tag.E6 (e6ε + e6ε') := by
  obtain ⟨k, hk⟩ : ∃ k : Fin 72, e6Root k = e6ε + e6ε' := by decide
  rw [← hk]
  exact isRoot_e6Root k

theorem not_isRoot_add_e6ε : ¬ IsRoot Tag.E6 (e6ε + e6ε' + e6ε) := by
  intro h
  obtain ⟨k, hk⟩ := exists_e6Root_eq h
  revert k
  decide

theorem not_isRoot_add_e6ε' : ¬ IsRoot Tag.E6 (e6ε + e6ε' + e6ε') := by
  intro h
  obtain ⟨k, hk⟩ := exists_e6Root_eq h
  revert k
  decide

theorem not_isRoot_neg_add_e6ε : ¬ IsRoot Tag.E6 (-(e6ε + e6ε') + -e6ε) := by
  intro h
  obtain ⟨k, hk⟩ := exists_e6Root_eq h
  revert k
  decide

theorem not_isRoot_neg_add_e6ε' : ¬ IsRoot Tag.E6 (-(e6ε + e6ε') + -e6ε') := by
  intro h
  obtain ⟨k, hk⟩ := exists_e6Root_eq h
  revert k
  decide

theorem e6ε_add_mem : e6ε + e6ε' ∈ parabolicRoots Tag.E6 e6Supp24 := by
  refine ⟨isRoot_e6ε_add, fun i hi => ?_⟩
  rw [mem_e6Supp24_iff, not_or] at hi
  simp [hi.1, hi.2]

theorem e6ε_mem : e6ε ∈ parabolicRoots Tag.E6 e6Supp24 :=
  single_mem_parabolicRoots one_mem_e6Supp24

theorem e6ε'_mem : e6ε' ∈ parabolicRoots Tag.E6 e6Supp24 :=
  single_mem_parabolicRoots three_mem_e6Supp24

variable {J : Set (Fin Tag.E6.rank)}

theorem e6Delta_e6ε (hJ : J = e6QpSupport 12 ∨ J = e6QpSupport 13) : e6Delta J e6ε = e6ε' := by
  rcases hJ with rfl | rfl
  · exact e6Delta_qp_single 12 (by show (1 : Fin Tag.E6.rank) ∈ e6QpSupportList 12; decide)
  · exact e6Delta_qp_single 13 (by show (1 : Fin Tag.E6.rank) ∈ e6QpSupportList 13; decide)

theorem e6Delta_e6ε' (hJ : J = e6QpSupport 12 ∨ J = e6QpSupport 13) : e6Delta J e6ε' = e6ε := by
  rcases hJ with rfl | rfl
  · exact e6Delta_qp_single 12 (by show (3 : Fin Tag.E6.rank) ∈ e6QpSupportList 12; decide)
  · exact e6Delta_qp_single 13 (by show (3 : Fin Tag.E6.rank) ∈ e6QpSupportList 13; decide)

theorem e6Delta_neg' (hJ : J = e6QpSupport 12 ∨ J = e6QpSupport 13) (x : Fin Tag.E6.rank → ℤ) :
    e6Delta J (-x) = -e6Delta J x := by
  rcases hJ with rfl | rfl
  · exact e6Delta_qp_neg 12 x
  · exact e6Delta_qp_neg 13 x

theorem e6Delta_γ₀ (hJ : J = e6QpSupport 12 ∨ J = e6QpSupport 13) :
    e6Delta J (e6ε + e6ε') = e6ε + e6ε' := by
  have hadd : e6Delta J (e6ε + e6ε') = e6Delta J e6ε + e6Delta J e6ε' := by
    rcases hJ with rfl | rfl
    · exact e6Delta_qp_add 12 _ _
    · exact e6Delta_qp_add 13 _ _
  rw [hadd, e6Delta_e6ε hJ, e6Delta_e6ε' hJ, add_comm]

variable {Ω : Type} [Field Ω] [CharP Ω 2] [IsAlgClosed Ω]

omit [IsAlgClosed Ω] in
theorem intCast_eq_one_of_charTwo {ε : ℤ} (h : ε = 1 ∨ ε = -1) : (ε : Ω) = 1 := by
  rcases h with rfl | rfl
  · exact Int.cast_one
  · rw [Int.cast_neg, Int.cast_one]
    exact CharTwo.neg_eq 1

omit [IsAlgClosed Ω] in
theorem pinnedX_e6ε'_mul_pinnedX_e6ε (s t : Ω) :
    pinnedX Tag.E6 Ω e6ε' s * pinnedX Tag.E6 Ω e6ε t =
      pinnedX Tag.E6 Ω (e6ε + e6ε') (s * t) *
        (pinnedX Tag.E6 Ω e6ε t * pinnedX Tag.E6 Ω e6ε' s) := by
  have hroot : IsRoot Tag.E6 (e6ε' + e6ε) := by rw [add_comm]; exact isRoot_e6ε_add
  obtain ⟨hε, hc⟩ := (simply_laced_root_commutator_unit Tag.E6 (Or.inr (Or.inl rfl))
    (isRoot_single _ 3) (isRoot_single _ 1) (by decide) (by decide)).1 hroot
  have h := hc Ω s t
  rw [commutatorElement_def, intCast_eq_one_of_charTwo hε, one_mul, add_comm] at h
  rw [← h]
  group

omit [IsAlgClosed Ω] in
theorem pinnedX_neg_e6ε'_mul_pinnedX_neg_e6ε (s t : Ω) :
    pinnedX Tag.E6 Ω (-e6ε') s * pinnedX Tag.E6 Ω (-e6ε) t =
      pinnedX Tag.E6 Ω (-(e6ε + e6ε')) (s * t) *
        (pinnedX Tag.E6 Ω (-e6ε) t * pinnedX Tag.E6 Ω (-e6ε') s) := by
  have hroot : IsRoot Tag.E6 (-e6ε' + -e6ε) := by
    rw [← neg_add, add_comm]
    exact IsRoot.neg isRoot_e6ε_add
  obtain ⟨hε, hc⟩ := (simply_laced_root_commutator_unit Tag.E6 (Or.inr (Or.inl rfl))
    (IsRoot.neg (isRoot_single _ 3)) (IsRoot.neg (isRoot_single _ 1)) (by decide)
    (by decide)).1 hroot
  have h := hc Ω s t
  rw [commutatorElement_def, intCast_eq_one_of_charTwo hε, one_mul, ← neg_add, add_comm e6ε'] at h
  rw [← h]
  group

omit [CharP Ω 2] [IsAlgClosed Ω] in
theorem commute_pinnedX_γ₀ {β : Fin Tag.E6.rank → ℤ} (hβ : β = e6ε ∨ β = e6ε') (u t : Ω) :
    Commute (pinnedX Tag.E6 Ω (e6ε + e6ε') u) (pinnedX Tag.E6 Ω β t) := by
  have hnot : ¬ IsRoot Tag.E6 (e6ε + e6ε' + β) := by
    rcases hβ with rfl | rfl
    · exact not_isRoot_add_e6ε
    · exact not_isRoot_add_e6ε'
  have hβr : IsRoot Tag.E6 β := by rcases hβ with rfl | rfl <;> exact isRoot_single _ _
  have hne : e6ε + e6ε' ≠ β := by rcases hβ with rfl | rfl <;> decide
  have hne' : e6ε + e6ε' ≠ -β := by rcases hβ with rfl | rfl <;> decide
  exact (simply_laced_root_commutator_unit Tag.E6 (Or.inr (Or.inl rfl)) isRoot_e6ε_add hβr hne
    hne').2 hnot Ω _ (Subgroup.subset_closure ⟨u, rfl⟩) _ (Subgroup.subset_closure ⟨t, rfl⟩)

omit [CharP Ω 2] [IsAlgClosed Ω] in
theorem commute_pinnedX_neg_γ₀ {β : Fin Tag.E6.rank → ℤ} (hβ : β = e6ε ∨ β = e6ε') (u t : Ω) :
    Commute (pinnedX Tag.E6 Ω (-(e6ε + e6ε')) u) (pinnedX Tag.E6 Ω (-β) t) := by
  have hnot : ¬ IsRoot Tag.E6 (-(e6ε + e6ε') + -β) := by
    rcases hβ with rfl | rfl
    · exact not_isRoot_neg_add_e6ε
    · exact not_isRoot_neg_add_e6ε'
  have hβr : IsRoot Tag.E6 (-β) := by
    rcases hβ with rfl | rfl <;> exact IsRoot.neg (isRoot_single _ _)
  have hne : -(e6ε + e6ε') ≠ -β := by rcases hβ with rfl | rfl <;> decide
  have hne' : -(e6ε + e6ε') ≠ -(-β) := by rcases hβ with rfl | rfl <;> decide
  exact (simply_laced_root_commutator_unit Tag.E6 (Or.inr (Or.inl rfl))
    (IsRoot.neg isRoot_e6ε_add) hβr hne hne').2 hnot Ω _ (Subgroup.subset_closure ⟨u, rfl⟩) _
    (Subgroup.subset_closure ⟨t, rfl⟩)

variable (hJ : J = e6QpSupport 12 ∨ J = e6QpSupport 13) (f : ℕ)
include hJ

omit [IsAlgClosed Ω] in
theorem pinnedX_γ₀_mem_e6P24 {u : Ω} (hu : u ^ 2 ^ f = u) :
    pinnedX Tag.E6 Ω (e6ε + e6ε') u ∈ e6P24 Ω J f :=
  ⟨pinnedX_mem_rootSpan e6ε_add_mem u, by
    change e6Psi Ω J f _ = _
    rw [e6Psi_pinnedX J f isRoot_e6ε_add, e6Delta_γ₀ hJ, hu]
    rfl⟩

omit [IsAlgClosed Ω] in
theorem pinnedX_neg_γ₀_mem_e6P24 {u : Ω} (hu : u ^ 2 ^ f = u) :
    pinnedX Tag.E6 Ω (-(e6ε + e6ε')) u ∈ e6P24 Ω J f :=
  ⟨pinnedX_mem_rootSpan (neg_mem_parabolicRoots e6ε_add_mem) u, by
    change e6Psi Ω J f _ = _
    rw [e6Psi_pinnedX J f (IsRoot.neg isRoot_e6ε_add), e6Delta_neg' hJ, e6Delta_γ₀ hJ, hu]
    rfl⟩

theorem exists_mem_e6P24 (hf : 1 ≤ f) {a : Ω} (ha : a ^ (2 ^ f) ^ 2 = a) :
    ∃ c : Ω, pinnedX Tag.E6 Ω e6ε a * pinnedX Tag.E6 Ω e6ε' (a ^ 2 ^ f) *
      pinnedX Tag.E6 Ω (e6ε + e6ε') c ∈ e6P24 Ω J f := by
  have hq : 2 ≤ 2 ^ f := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
  obtain ⟨c, hc⟩ := exists_pow_sub_add_eq_zero hq (a ^ 2 ^ f * a)
  refine ⟨c, mul_mem (mul_mem (pinnedX_mem_rootSpan e6ε_mem a)
    (pinnedX_mem_rootSpan e6ε'_mem _)) (pinnedX_mem_rootSpan e6ε_add_mem c), ?_⟩
  change e6Psi Ω J f _ = _
  rw [map_mul, map_mul, e6Psi_pinnedX J f (isRoot_single _ 1),
    e6Psi_pinnedX J f (isRoot_single _ 3), e6Psi_pinnedX J f isRoot_e6ε_add,
    show (Pi.single 1 1 : Fin Tag.E6.rank → ℤ) = e6ε from rfl,
    show (Pi.single 3 1 : Fin Tag.E6.rank → ℤ) = e6ε' from rfl, e6Delta_e6ε hJ, e6Delta_e6ε' hJ,
    e6Delta_γ₀ hJ, ← pow_mul, ← sq, ha, pinnedX_e6ε'_mul_pinnedX_e6ε]
  have hcq : a ^ 2 ^ f * a + c ^ 2 ^ f = c := by linear_combination hc
  set P := pinnedX Tag.E6 Ω (e6ε + e6ε') (a ^ 2 ^ f * a)
  set Q := pinnedX Tag.E6 Ω (e6ε + e6ε') (c ^ 2 ^ f)
  set A := pinnedX Tag.E6 Ω e6ε a
  set B := pinnedX Tag.E6 Ω e6ε' (a ^ 2 ^ f)
  have h1 : P * A = A * P := (commute_pinnedX_γ₀ (Ω := Ω) (Or.inl rfl) _ _).eq
  have h2 : P * B = B * P := (commute_pinnedX_γ₀ (Ω := Ω) (Or.inr rfl) _ _).eq
  calc P * (A * B) * Q = P * A * B * Q := by simp only [mul_assoc]
    _ = A * (P * B) * Q := by rw [h1]; simp only [mul_assoc]
    _ = A * B * (P * Q) := by rw [h2]; simp only [mul_assoc]
    _ = A * B * pinnedX Tag.E6 Ω (e6ε + e6ε') c := by rw [← pinnedX_add, hcq]

theorem exists_neg_mem_e6P24 (hf : 1 ≤ f) {a : Ω} (ha : a ^ (2 ^ f) ^ 2 = a) :
    ∃ c : Ω, pinnedX Tag.E6 Ω (-e6ε) a * pinnedX Tag.E6 Ω (-e6ε') (a ^ 2 ^ f) *
      pinnedX Tag.E6 Ω (-(e6ε + e6ε')) c ∈ e6P24 Ω J f := by
  have hq : 2 ≤ 2 ^ f := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
  obtain ⟨c, hc⟩ := exists_pow_sub_add_eq_zero hq (a ^ 2 ^ f * a)
  refine ⟨c, mul_mem (mul_mem (pinnedX_mem_rootSpan (neg_mem_parabolicRoots e6ε_mem) a)
    (pinnedX_mem_rootSpan (neg_mem_parabolicRoots e6ε'_mem) _))
    (pinnedX_mem_rootSpan (neg_mem_parabolicRoots e6ε_add_mem) c), ?_⟩
  change e6Psi Ω J f _ = _
  rw [map_mul, map_mul, e6Psi_pinnedX J f (IsRoot.neg (isRoot_single _ 1)),
    e6Psi_pinnedX J f (IsRoot.neg (isRoot_single _ 3)),
    e6Psi_pinnedX J f (IsRoot.neg isRoot_e6ε_add), e6Delta_neg' hJ, e6Delta_neg' hJ,
    e6Delta_neg' hJ,
    show (Pi.single 1 1 : Fin Tag.E6.rank → ℤ) = e6ε from rfl,
    show (Pi.single 3 1 : Fin Tag.E6.rank → ℤ) = e6ε' from rfl, e6Delta_e6ε hJ, e6Delta_e6ε' hJ,
    e6Delta_γ₀ hJ, ← pow_mul, ← sq, ha, pinnedX_neg_e6ε'_mul_pinnedX_neg_e6ε]
  have hcq : a ^ 2 ^ f * a + c ^ 2 ^ f = c := by linear_combination hc
  set P := pinnedX Tag.E6 Ω (-(e6ε + e6ε')) (a ^ 2 ^ f * a)
  set Q := pinnedX Tag.E6 Ω (-(e6ε + e6ε')) (c ^ 2 ^ f)
  set A := pinnedX Tag.E6 Ω (-e6ε) a
  set B := pinnedX Tag.E6 Ω (-e6ε') (a ^ 2 ^ f)
  have h1 : P * A = A * P := (commute_pinnedX_neg_γ₀ (Ω := Ω) (Or.inl rfl) _ _).eq
  have h2 : P * B = B * P := (commute_pinnedX_neg_γ₀ (Ω := Ω) (Or.inr rfl) _ _).eq
  calc P * (A * B) * Q = P * A * B * Q := by simp only [mul_assoc]
    _ = A * (P * B) * Q := by rw [h1]; simp only [mul_assoc]
    _ = A * B * (P * Q) := by rw [h2]; simp only [mul_assoc]
    _ = A * B * pinnedX Tag.E6 Ω (-(e6ε + e6ε')) c := by rw [← pinnedX_add, hcq]

omit hJ [IsAlgClosed Ω] in
theorem e6P24_le_e6Q24 : e6P24 Ω J f ≤ e6Q24 Ω :=
  inf_le_left

theorem e6Commutant_e6P24 (hf : 2 ≤ f) :
    e6Commutant (e6P24 Ω J f : Set (ModGL Tag.E6 Ω)) =
      e6Commutant (e6Q24 Ω : Set (ModGL Tag.E6 Ω)) := by
  refine Set.Subset.antisymm (fun X hX => ?_) (e6Commutant_anti (e6P24_le_e6Q24 f))
  have hq : 4 ≤ 2 ^ f := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
  obtain ⟨F₁, hF₁, hF₁'⟩ := exists_finset_frobeniusFixed (Ω := Ω) (n := f) (by omega)
  obtain ⟨F₂, hF₂, hF₂'⟩ := exists_finset_frobeniusFixed (Ω := Ω) (n := f * 2) (by omega)
  have hF₂c : F₂.card = (2 ^ f) ^ 2 := by rw [hF₂, pow_mul]
  have hγ : ∀ t : Ω, Commute X (pinnedX Tag.E6 Ω (e6ε + e6ε') t :
      Module.End Ω (RootModule Tag.E6 Ω)) :=
    commute_pinnedX_of_three_le_card (F := F₁) (by omega) fun u hu =>
      hX _ (pinnedX_γ₀_mem_e6P24 hJ f ((hF₁' u).1 hu))
  have hγ' : ∀ t : Ω, Commute X (pinnedX Tag.E6 Ω (-(e6ε + e6ε')) t :
      Module.End Ω (RootModule Tag.E6 Ω)) :=
    commute_pinnedX_of_three_le_card (F := F₁) (by omega) fun u hu =>
      hX _ (pinnedX_neg_γ₀_mem_e6P24 hJ f ((hF₁' u).1 hu))
  have hpos : ∀ a ∈ F₂, Commute X ((pinnedX Tag.E6 Ω e6ε a * pinnedX Tag.E6 Ω e6ε' (a ^ 2 ^ f) :
      ModGL Tag.E6 Ω) : Module.End Ω (RootModule Tag.E6 Ω)) := by
    intro a ha
    have ha' : a ^ (2 ^ f) ^ 2 = a := by rw [← pow_mul, ← hF₂'] ; exact ha
    obtain ⟨c, hc⟩ := exists_mem_e6P24 hJ f (by omega) ha'
    have h1 := hX _ hc
    have h2 := (hγ (-c))
    rw [← pinnedX_neg] at h2
    have h3 := h1.mul_right ((Commute.units_inv_right (hγ c)))
    rw [← Units.val_mul, mul_inv_cancel_right] at h3
    exact h3
  have hneg : ∀ a ∈ F₂, Commute X ((pinnedX Tag.E6 Ω (-e6ε) a *
      pinnedX Tag.E6 Ω (-e6ε') (a ^ 2 ^ f) : ModGL Tag.E6 Ω) :
        Module.End Ω (RootModule Tag.E6 Ω)) := by
    intro a ha
    have ha' : a ^ (2 ^ f) ^ 2 = a := by rw [← pow_mul, ← hF₂'] ; exact ha
    obtain ⟨c, hc⟩ := exists_neg_mem_e6P24 hJ f (by omega) ha'
    have h1 := hX _ hc
    have h3 := h1.mul_right ((Commute.units_inv_right (hγ' c)))
    rw [← Units.val_mul, mul_inv_cancel_right] at h3
    exact h3
  obtain ⟨hA₁, hB₁, hA₂, hB₂⟩ := commute_of_pair_card (by omega) hF₂c (X := X)
    (A₁ := xCoeff Tag.E6 Ω 1 1) (B₁ := xCoeff Tag.E6 Ω 1 2)
    (A₂ := xCoeff Tag.E6 Ω 3 1) (B₂ := xCoeff Tag.E6 Ω 3 2) fun a ha => by
      have := hpos a ha
      rwa [Units.val_mul, pinnedX_single, pinnedX_single, coe_xUnit, coe_xUnit, xOp_E6_eq,
        xOp_E6_eq] at this
  obtain ⟨hC₁, hD₁, hC₂, hD₂⟩ := commute_of_pair_card (by omega) hF₂c (X := X)
    (A₁ := yCoeff Tag.E6 Ω 1 1) (B₁ := yCoeff Tag.E6 Ω 1 2)
    (A₂ := yCoeff Tag.E6 Ω 3 1) (B₂ := yCoeff Tag.E6 Ω 3 2) fun a ha => by
      have := hneg a ha
      rwa [Units.val_mul, pinnedX_neg_single, pinnedX_neg_single, coe_yUnit, coe_yUnit,
        yOp_E6_eq, yOp_E6_eq] at this
  rw [e6Q24_eq_subsystemGroup]
  refine mem_e6Commutant_subsystemGroup (fun j hj c => ?_) (fun j hj c => ?_)
  · rcases mem_e6Supp24_iff.1 hj with rfl | rfl
    · rw [xOp_E6_eq]
      exact commute_one_add_of_commute hA₁ hB₁ c
    · rw [xOp_E6_eq]
      exact commute_one_add_of_commute hA₂ hB₂ c
  · rcases mem_e6Supp24_iff.1 hj with rfl | rfl
    · rw [yOp_E6_eq]
      exact commute_one_add_of_commute hC₁ hD₁ c
    · rw [yOp_E6_eq]
      exact commute_one_add_of_commute hC₂ hD₂ c

end Factor

end CFSG.RankThree.Lattice
