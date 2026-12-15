/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/SteinbergR3ESmallReeCosetDescent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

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
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.LangNormOneDescent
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
public import CFSG.LieType.AlgebraicGroups.RootCoordinateLang
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleyFrobeniusFixedNormalizer
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.EvenCartanRootDiagonals
public import CFSG.LieType.Chevalley.EvenQuadraticGraphFieldDescent
public import CFSG.LieType.Chevalley.G2ThreeAutomorphismNormalForm
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedF4GroupDescent
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.IntrinsicSimplePairs
public import CFSG.LieType.Chevalley.LangG2ClosureExceptional
public import CFSG.LieType.Chevalley.LangRootArithmeticDet
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddF4CosetDescent
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ExceptionalAutomorphismData
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.G2ExceptionalCosetInvolutions
public import CFSG.LieType.Ree.Intertwiner
public import CFSG.LieType.Ree.ReeGenericPerfect
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Ree.SmallReeCenterTrivial
public import CFSG.LieType.Ree.SmallReeOuterThreeKernel
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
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
public import CFSG.LieType.Steinberg.TwistedE6.Generation
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.FieldFiniteAutomorphism
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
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
public import CFSG.Walter.ReeOrder.JT.Defs
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.List.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DualNumber
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Ext
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.PUnit
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Submonoid.Operations
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.AlgebraicGeometry.Group.Affine
public import Mathlib.AlgebraicGeometry.Group.Smooth
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Attr
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.TranscendentalSeparable
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.House
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.AlgebraRepresentation.Basic
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Bialgebra.Quotient
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Etale.Kaehler
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.InvSubmonoid
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RingHom.Etale
public import Mathlib.RingTheory.RingHom.FaithfullyFlat
public import Mathlib.RingTheory.RingHom.Smooth
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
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
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
public import TauCeti.GroupTheory.Coxeter.Dihedral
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

namespace CFSG.RankThree

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LieType.AlgebraicGroups CFSG.ComponentClassification
open CFSG.ComponentClassification.OuterAutomorphisms
open CFSG.LocalAnalysis.ComponentInitial CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
open CFSG.GroupTheory

theorem fixed_torusGroup_eq_map_of_det_one {τ : Tag} (hdet : τ.cartan.transpose.det = 1)
    {K : Type} [Field K] (σ : K ≃+* K) :
    torusGroup τ K ⊓ (Units.map (entrywiseHom σ.toRingHom)).eqLocus (MonoidHom.id _) =
      (torusGroup τ (fixSubfield σ)).map (baseChangeGL (fixSubfield σ).subtype) := by
  set k := fixSubfield σ
  set ι := k.subtype
  refine le_antisymm ?_ ?_
  · rintro h ⟨hh, hfix⟩
    obtain ⟨a, rfl⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup hh
    have hσa : ∀ i, σ (a i : K) = a i := by
      have hF : Units.map (entrywiseHom σ.toRingHom) (rootDiagUnit τ a) = rootDiagUnit τ a := hfix
      have h0 : Units.map (entrywiseHom σ.toRingHom) (rootDiagUnit τ a) =
          rootDiagUnit τ (fun i => Units.map σ.toRingHom.toMonoidHom (a i)) :=
        Units.ext (entrywise_rootDiag σ.toRingHom a)
      have h1 := rootDiagUnit_injective (h0.symm.trans hF)
      intro i
      exact congrArg Units.val (congrFun h1 i)
    set a' : Fin τ.rank → kˣ := fun i =>
      Units.mk0 ⟨a i, hσa i⟩ fun h => (a i).ne_zero (congrArg Subtype.val h)
    have ha' : ∀ i, Units.map ι.toMonoidHom (a' i) = a i := fun i => Units.ext rfl
    refine ⟨((List.finRange τ.rank).map fun j =>
      torusElt τ k j (∏ i, a' i ^ τ.cartan.transpose.adjugate j i)).prod,
      list_prod_torusElt_mem_torusGroup _, ?_⟩
    rw [map_list_prod, List.map_map]
    rw [rootDiagUnit_eq_list_prod_torusElt_adjugate
      (u := fun i => Units.map ι.toMonoidHom (a' i)) fun i => by rw [hdet, zpow_one, ha']]
    refine congrArg List.prod (List.map_congr_left fun j _ => ?_)
    rw [Function.comp_apply, baseChangeGL_torusElt, map_prod]
    simp only [map_zpow]
  · have hle : torusGroup τ k ≤ (torusGroup τ K).comap (baseChangeGL ι) := by
      refine (Subgroup.closure_le _).2 ?_
      rintro _ ⟨⟨i, s⟩, rfl⟩
      rw [SetLike.mem_coe, Subgroup.mem_comap, baseChangeGL_torusElt]
      exact torusElt_mem_torusGroup i _
    rintro _ ⟨g, hg, rfl⟩
    refine ⟨hle hg, ?_⟩
    change baseChangeGL σ.toRingHom (baseChangeGL ι g) = baseChangeGL ι g
    rw [baseChangeGL_baseChangeGL,
      show σ.toRingHom.comp ι = ι from RingHom.ext fun c => (mem_fixSubfield σ).1 c.2]

theorem entrywiseFixedGroup_eq_fixedFieldImage_of_det_one {τ : Tag}
    (hdet : τ.cartan.transpose.det = 1) {K : Type} [Field K] [Finite K] (σ : K ≃+* K) :
    entrywiseFixedGroup τ σ = fixedFieldImage τ σ := by
  obtain ⟨-, -, -, hJΓ, hΓ, -⟩ := Chevalley_coordinate_field_fixed_normal_subgroup τ K σ
  refine le_antisymm (fun g hg => ?_) hJΓ
  have hg' : g ∈ (entrywiseFixedGroup τ σ : Set (ModGL τ K)) := hg
  rw [hΓ] at hg'
  obtain ⟨h, hh, j, hj, rfl⟩ := Set.mem_mul.1 hg'
  refine mul_mem ?_ hj
  have hh' : h ∈ torusGroup τ K ⊓
      (Units.map (entrywiseHom σ.toRingHom)).eqLocus (MonoidHom.id _) := ⟨hh.1, hh.2.2⟩
  rw [fixed_torusGroup_eq_map_of_det_one hdet σ] at hh'
  obtain ⟨t, ht, rfl⟩ := hh'
  have hle : torusGroup τ (fixSubfield σ) ≤ adjointGroup τ (fixSubfield σ) :=
    (Subgroup.closure_le _).2 fun _ ⟨q, hq⟩ => hq ▸ torusElt_mem_adjointGroup q.1 q.2
  exact ⟨t, hle ht, rfl⟩

theorem det_transpose_cartan_G2 : Tag.G2.cartan.transpose.det = 1 := by
  rw [Matrix.det_transpose, det_cartan_G2]

section BaseChange

variable {k K : Type} [Field k] [Finite k] [CharP k ReeTag.G2.prime] [Field K] [Finite K]
  [CharP K ReeTag.G2.prime]

theorem adjointBaseChangeHom_finiteExceptionalAut (ι₀ : k →+* K)
    (u : adjointGroup ReeTag.G2.tag k) :
    adjointBaseChangeHom ReeTag.G2.tag ι₀ (ReeTag.G2.finiteExceptionalAut k u) =
      ReeTag.G2.finiteExceptionalAut K (adjointBaseChangeHom ReeTag.G2.tag ι₀ u) := by
  have hx : ∀ (i : Fin ReeTag.G2.tag.rank) (c : k),
      adjointBaseChangeHom ReeTag.G2.tag ι₀ (xElement i c) = xElement i (ι₀ c) :=
    fun i c => Subtype.ext (baseChangeGL_xUnit _ i c)
  have hy : ∀ (i : Fin ReeTag.G2.tag.rank) (c : k),
      adjointBaseChangeHom ReeTag.G2.tag ι₀ (yElement i c) = yElement i (ι₀ c) :=
    fun i c => Subtype.ext (baseChangeGL_yUnit _ i c)
  have h := adjointGroup_hom_ext
    (f := (adjointBaseChangeHom ReeTag.G2.tag ι₀).comp
      (ReeTag.G2.finiteExceptionalAut k).toMonoidHom)
    (g := (ReeTag.G2.finiteExceptionalAut K).toMonoidHom.comp
      (adjointBaseChangeHom ReeTag.G2.tag ι₀))
    (fun i c => by
      simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
      rw [ReeTag.finiteExceptionalAut_xElement, hx, hx, ReeTag.finiteExceptionalAut_xElement,
        map_pow])
    (fun i c => by
      simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
      rw [ReeTag.finiteExceptionalAut_yElement, hy, hy, ReeTag.finiteExceptionalAut_yElement,
        map_pow])
  exact DFunLike.congr_fun h u

theorem adjointBaseChangeHom_finiteFrobeniusAut (ι₀ : k →+* K)
    (u : adjointGroup ReeTag.G2.tag k) :
    adjointBaseChangeHom ReeTag.G2.tag ι₀ (ReeTag.G2.finiteFrobeniusAut k u) =
      ReeTag.G2.finiteFrobeniusAut K (adjointBaseChangeHom ReeTag.G2.tag ι₀ u) := by
  refine Subtype.ext ?_
  rw [coe_adjointBaseChangeHom, ReeTag.coe_finiteFrobeniusAut, ReeTag.coe_finiteFrobeniusAut,
    coe_adjointBaseChangeHom]
  change baseChangeGL ι₀ (Units.map (entrywiseHom (frobenius k ReeTag.G2.prime))
      (u : ModGL ReeTag.G2.tag k)) =
    Units.map (entrywiseHom (frobenius K ReeTag.G2.prime)) (baseChangeGL ι₀ (u : ModGL _ k))
  have hc : (frobenius K ReeTag.G2.prime).comp ι₀ = ι₀.comp (frobenius k ReeTag.G2.prime) :=
    RingHom.ext fun c => by simp only [RingHom.comp_apply, frobenius_def, map_pow]
  rw [units_map_entrywiseHom_eq_baseChangeGL, units_map_entrywiseHom_eq_baseChangeGL,
    baseChangeGL_baseChangeGL, baseChangeGL_baseChangeGL, hc]

theorem adjointBaseChangeHom_finiteFrobeniusAut_pow (ι₀ : k →+* K) (n : ℕ)
    (u : adjointGroup ReeTag.G2.tag k) :
    adjointBaseChangeHom ReeTag.G2.tag ι₀ ((ReeTag.G2.finiteFrobeniusAut k ^ n) u) =
      (ReeTag.G2.finiteFrobeniusAut K ^ n) (adjointBaseChangeHom ReeTag.G2.tag ι₀ u) := by
  induction n generalizing u with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ, MulAut.mul_apply, pow_succ, MulAut.mul_apply, ih,
      adjointBaseChangeHom_finiteFrobeniusAut]

theorem adjointBaseChangeHom_finiteReeAut (ι₀ : k →+* K) (a : ℕ)
    (u : adjointGroup ReeTag.G2.tag k) :
    adjointBaseChangeHom ReeTag.G2.tag ι₀ (ReeTag.G2.finiteReeAut k a u) =
      ReeTag.G2.finiteReeAut K a (adjointBaseChangeHom ReeTag.G2.tag ι₀ u) := by
  change adjointBaseChangeHom ReeTag.G2.tag ι₀
      ((ReeTag.G2.finiteExceptionalAut k * ReeTag.G2.finiteFrobeniusAut k ^ a) u) =
    (ReeTag.G2.finiteExceptionalAut K * ReeTag.G2.finiteFrobeniusAut K ^ a)
      (adjointBaseChangeHom ReeTag.G2.tag ι₀ u)
  rw [MulAut.mul_apply, MulAut.mul_apply, adjointBaseChangeHom_finiteExceptionalAut,
    adjointBaseChangeHom_finiteFrobeniusAut_pow]

theorem finiteFrobeniusAut_pow_eq_one {d : ℕ} (hk : Nat.card k = 3 ^ d) :
    ReeTag.G2.finiteFrobeniusAut k ^ d = 1 := by
  have hexp : ExpChar k 3 := by
    have : CharP k 3 := ‹CharP k ReeTag.G2.prime›
    exact ExpChar.prime Nat.prime_three
  have : Fintype k := Fintype.ofFinite k
  refine MulEquiv.ext fun u => Subtype.ext ?_
  rw [coe_pow_apply_of_entrywise_frobenius 3 (ReeTag.G2.finiteFrobeniusAut k)
    (fun g => by rw [ReeTag.coe_finiteFrobeniusAut, iterateFrobenius_one]; rfl) d u]
  have hid : iterateFrobenius k 3 d = RingHom.id k := RingHom.ext fun c => by
    rw [iterateFrobenius_def, RingHom.id_apply, ← hk, Nat.card_eq_fintype_card,
      FiniteField.pow_card]
  rw [hid, MulAut.one_apply]
  exact Units.ext (entrywise_id _)

theorem finiteReeAut_eq_of_modEq {a b d m : ℕ} (hk : Nat.card k = 3 ^ d) (hab : a = b + d * m) :
    ReeTag.G2.finiteReeAut k a = ReeTag.G2.finiteReeAut k b := by
  change ReeTag.G2.finiteExceptionalAut k * ReeTag.G2.finiteFrobeniusAut k ^ a =
    ReeTag.G2.finiteExceptionalAut k * ReeTag.G2.finiteFrobeniusAut k ^ b
  rw [hab, pow_add, pow_mul, finiteFrobeniusAut_pow_eq_one hk, one_pow, mul_one]

end BaseChange

theorem fixed_reeGamma_eq_map {K : Type} [Field K] [Finite K] [CharP K ReeTag.G2.prime]
    {a b d m : ℕ} (σ : K ≃+* K) (hk : Nat.card (fixSubfield σ) = 3 ^ d) (hab : a = b + d * m) :
    ((ReeTag.G2.reeGammaFieldAut K a σ).toMonoidHom.eqLocus (MonoidHom.id _)).map
        (ReeTag.G2.reeGamma K a).subtype =
      (ReeTag.G2.reeGamma (fixSubfield σ) b).map (baseChangeGL (fixSubfield σ).subtype) := by
  set k := fixSubfield σ
  set ι := adjointBaseChangeHom ReeTag.G2.tag k.subtype with hι
  have hFab := finiteReeAut_eq_of_modEq (k := k) hk hab
  have hJ := entrywiseFixedGroup_eq_fixedFieldImage_of_det_one (τ := ReeTag.G2.tag)
    det_transpose_cartan_G2 σ
  ext g
  constructor
  · rintro ⟨x, hx, rfl⟩
    have hx' : ReeTag.G2.reeGammaFieldAut K a σ x = x := hx
    obtain ⟨hgC, hgF⟩ := ReeTag.mem_reeGamma.1 x.2
    have hfix : (x : ModGL ReeTag.G2.tag K) ∈ entrywiseFixedGroup ReeTag.G2.tag σ := by
      refine ⟨hgC, ?_⟩
      have h := congrArg (fun y : ReeTag.G2.reeGamma K a => (y : ModGL ReeTag.G2.tag K)) hx'
      simp only [ReeTag.coe_reeGammaFieldAut] at h
      exact h
    rw [hJ] at hfix
    obtain ⟨v, hv, hvx⟩ := hfix
    refine ⟨v, ReeTag.mem_reeGamma.2 ⟨hv, ?_⟩, hvx⟩
    apply adjointBaseChangeHom_injective ReeTag.G2.tag k.subtype
    rw [← hFab, adjointBaseChangeHom_finiteReeAut]
    have hιv : ι ⟨v, hv⟩ = ⟨(x : ModGL ReeTag.G2.tag K), hgC⟩ := Subtype.ext hvx
    rw [hιv]
    exact hgF
  · rintro ⟨v, hv, rfl⟩
    obtain ⟨hvC, hvF⟩ := ReeTag.mem_reeGamma.1 hv
    have hgC : baseChangeGL k.subtype v ∈ adjointGroup ReeTag.G2.tag K :=
      baseChangeGL_mem_adjointGroup _ hvC
    have hgΓ : baseChangeGL k.subtype v ∈ ReeTag.G2.reeGamma K a := by
      refine ReeTag.mem_reeGamma.2 ⟨hgC, ?_⟩
      have h := adjointBaseChangeHom_finiteReeAut k.subtype a ⟨v, hvC⟩
      rw [hFab, hvF] at h
      exact h.symm
    refine ⟨⟨_, hgΓ⟩, ?_, rfl⟩
    change ReeTag.G2.reeGammaFieldAut K a σ ⟨_, hgΓ⟩ = ⟨_, hgΓ⟩
    refine Subtype.ext ?_
    rw [ReeTag.coe_reeGammaFieldAut]
    change Units.map (entrywiseHom σ.toRingHom) (baseChangeGL k.subtype v) =
      baseChangeGL k.subtype v
    rw [units_map_entrywiseHom_eq_baseChangeGL, baseChangeGL_baseChangeGL,
      show σ.toRingHom.comp k.subtype = k.subtype from RingHom.ext fun c => c.2]

theorem exists_conj_eq_section_of_ker_isPGroup {O A : Type*} [Group O] [Finite O] [Group A]
    (hA : ∀ u v : A, u * v = v * u)
    (χ : O →* A) {q p : ℕ} [Fact q.Prime] (hp : p.Prime) (hpq : p ≠ q) (hR : IsPGroup q χ.ker)
    (s : A →* O) (hs : ∀ σ, χ (s σ) = σ) (x : O) (hx : orderOf x = p) :
    orderOf (χ x) = p ∧ ∃ o : O, o * x * o⁻¹ = s (χ x) := by
  classical
  have : Fact p.Prime := ⟨hp⟩
  set σ := χ x with hσdef
  have hσp : orderOf σ = p := by
    have h1 : orderOf σ ∣ p := by
      rw [← hx]
      exact orderOf_map_dvd χ x
    rcases (Nat.dvd_prime hp).1 h1 with h | h
    · exfalso
      have hxk : x ∈ χ.ker := by
        rw [MonoidHom.mem_ker]
        exact orderOf_eq_one_iff.1 h
      obtain ⟨n, hn⟩ := hR ⟨x, hxk⟩
      have hdvd : p ∣ q ^ n := by
        rw [← hx]
        exact orderOf_dvd_of_pow_eq_one (congrArg Subtype.val hn)
      exact hpq ((Nat.prime_dvd_prime_iff_eq hp (Fact.out)).1 (hp.dvd_of_dvd_pow hdvd))
    · exact h
  refine ⟨hσp, ?_⟩
  set H := (Subgroup.zpowers σ).comap χ with hHdef
  have hxH : x ∈ H := Subgroup.mem_zpowers σ
  have hsH : s σ ∈ H := by
    change χ (s σ) ∈ Subgroup.zpowers σ
    rw [hs]
    exact Subgroup.mem_zpowers σ
  have hkerH : χ.ker ≤ H := fun y hy => by
    change χ y ∈ Subgroup.zpowers σ
    rw [MonoidHom.mem_ker.1 hy]
    exact Subgroup.one_mem _
  set χH : H →* A := χ.comp H.subtype
  have hker : χH.ker = χ.ker.subgroupOf H := by
    ext y
    rfl
  have hrange : χH.range = Subgroup.zpowers σ := by
    apply le_antisymm
    · rintro _ ⟨y, rfl⟩
      exact y.2
    · rw [Subgroup.zpowers_le]
      exact ⟨⟨x, hxH⟩, rfl⟩
  have hHcard : Nat.card H = Nat.card χ.ker * p := by
    rw [Subgroup.card_eq_card_quotient_mul_card_subgroup χH.ker,
      Nat.card_congr (QuotientGroup.quotientKerEquivRange χH).toEquiv, hrange,
      Nat.card_zpowers, hσp, hker, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hkerH).toEquiv,
      mul_comm]
  obtain ⟨m, hm⟩ := IsPGroup.iff_card.1 hR
  have hfact : (Nat.card H).factorization p = 1 := by
    have hq : q.Prime := Fact.out
    rw [hHcard, hm, Nat.factorization_mul (pow_ne_zero _ hq.ne_zero) hp.ne_zero,
      Finsupp.add_apply, Nat.factorization_pow, Finsupp.smul_apply,
      Nat.factorization_eq_zero_of_not_dvd (fun h => hpq ((Nat.prime_dvd_prime_iff_eq hp hq).1 h)),
      smul_zero, zero_add, hp.factorization_self]
  have hcard1 : Nat.card ((Subgroup.zpowers x).subgroupOf H) =
      p ^ (Nat.card H).factorization p := by
    rw [hfact, pow_one, Nat.card_congr (Subgroup.subgroupOfEquivOfLe
      ((Subgroup.zpowers_le).2 hxH)).toEquiv, Nat.card_zpowers, hx]
  have hsp : orderOf (s σ) = p := by
    have h1 : orderOf (s σ) ∣ p := orderOf_dvd_of_pow_eq_one (by
      rw [← map_pow, ← hσp, pow_orderOf_eq_one, map_one])
    rcases (Nat.dvd_prime hp).1 h1 with h | h
    · exfalso
      have : σ = 1 := by
        rw [← hs σ, orderOf_eq_one_iff.1 h, map_one]
      rw [this, orderOf_one] at hσp
      exact hp.one_lt.ne hσp
    · exact h
  have hcard2 : Nat.card ((Subgroup.zpowers (s σ)).subgroupOf H) =
      p ^ (Nat.card H).factorization p := by
    rw [hfact, pow_one, Nat.card_congr (Subgroup.subgroupOfEquivOfLe
      ((Subgroup.zpowers_le).2 hsH)).toEquiv, Nat.card_zpowers, hsp]
  let P₁ := Sylow.ofCard _ hcard1
  let P₂ := Sylow.ofCard _ hcard2
  obtain ⟨h, hh⟩ := MulAction.exists_smul_eq H P₁ P₂
  have hmem : h * ⟨x, hxH⟩ * h⁻¹ ∈ (P₂ : Subgroup H) := by
    rw [← hh, Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem]
    have : (MulAut.conj h)⁻¹ • (h * ⟨x, hxH⟩ * h⁻¹) = ⟨x, hxH⟩ := by
      rw [← map_inv, MulAut.smul_def, MulAut.conj_apply]
      group
    rw [this]
    exact Subgroup.mem_subgroupOf.2 (Subgroup.mem_zpowers x)
  have hmem' : (h : O) * x * (h : O)⁻¹ ∈ Subgroup.zpowers (s σ) := Subgroup.mem_subgroupOf.1 hmem
  obtain ⟨j, hj⟩ := hmem'
  have hj' : s σ ^ j = (h : O) * x * (h : O)⁻¹ := hj
  refine ⟨h, ?_⟩
  have hχ : σ ^ j = σ := by
    have := congrArg χ hj'
    rw [map_zpow, hs, map_mul, map_mul, map_inv, hA (χ h) (χ x), mul_inv_cancel_right] at this
    exact this
  rw [← hj', ← map_zpow, hχ]

theorem finiteReeAut_eq_pow {K : Type} [Field K] [Finite K] [CharP K ReeTag.G2.prime] (n : ℕ) :
    ReeTag.G2.finiteReeAut K n = ReeTag.G2.finiteExceptionalAut K ^ (2 * n + 1) := by
  change ReeTag.G2.finiteExceptionalAut K * ReeTag.G2.finiteFrobeniusAut K ^ n = _
  rw [← finiteExceptionalAut_mul_self ReeTag.G2, ← sq, ← pow_mul, ← pow_succ']

theorem exists_conj_eq_of_lang {Γ M : Type*} [Group Γ] [Group M] (hZ : Subgroup.center Γ = ⊥)
    (F₀ : MulAut Γ) {p : ℕ} (hp : 1 ≤ p) (hF₀p : F₀ ^ p = 1) (S₀ : MulAut M)
    (hLang : ∀ m : M, ∃ h, m = h⁻¹ * S₀ h) (e : Γ →* M) (he : Function.Injective e)
    (heF₀ : ∀ g, e (F₀ g) = S₀ (e g))
    (hnorm : ∀ h : M, (S₀ ^ p) h = h → h ∈ Subgroup.normalizer (e.range : Set M))
    (x : Γ) (hβ : (MulAut.conj x * F₀) ^ p = 1) :
    ∃ δ : MulAut Γ, δ * (MulAut.conj x * F₀) * δ⁻¹ = F₀ := by
  classical
  have hβ' := hβ
  rw [conj_mul_pow, hF₀p, mul_one] at hβ'
  generalize hNdef : ((List.range p).map fun i => (F₀ ^ i) x).prod = N at hβ'
  have hN1 : N = 1 := by
    have hc : N ∈ Subgroup.center Γ := by
      refine Subgroup.mem_center_iff.2 fun g => ?_
      have h1 : N * g * N⁻¹ = g := by
        have := congrArg (fun φ : MulAut Γ => φ g) hβ'
        simpa only [MulAut.conj_apply, MulAut.one_apply] using this
      calc g * N = N * g * N⁻¹ * N := by rw [h1]
        _ = N * g := by group
    rw [hZ] at hc
    exact Subgroup.mem_bot.1 hc
  have hS₀iter : ∀ (i : ℕ) (g : Γ), (⇑S₀.toMonoidHom)^[i] (e g) = e ((F₀ ^ i) g) := by
    intro i
    induction i with
    | zero => intro g; rfl
    | succ i ih =>
      intro g
      rw [Function.iterate_succ_apply', ih, MulEquiv.coe_toMonoidHom, ← heF₀,
        ← MulAut.mul_apply, ← pow_succ']
  have hnormx : ((List.range p).map fun i => (⇑S₀.toMonoidHom)^[i] (e x)).prod = 1 := by
    have h1 : ((List.range p).map fun i => (⇑S₀.toMonoidHom)^[i] (e x)) =
        ((List.range p).map fun i => (F₀ ^ i) x).map e := by
      rw [List.map_map]
      exact List.map_congr_left fun i _ => hS₀iter i x
    rw [h1, ← map_list_prod, hNdef, hN1, map_one]
  obtain ⟨h, hR, hxh, -⟩ :=
    exceptional_Lang_norm_one_descent S₀.toMonoidHom hp hLang (e x) hnormx
  have hS₀iterate : ∀ (n : ℕ) (y : M), (⇑S₀.toMonoidHom)^[n] y = (S₀ ^ n) y := by
    intro n
    induction n with
    | zero => intro y; rfl
    | succ n ih =>
      intro y
      rw [Function.iterate_succ_apply', ih, pow_succ', MulAut.mul_apply]
      rfl
  have hhS : (S₀ ^ p) h = h := by
    rw [← hS₀iterate]
    exact mem_iterateFixedSubgroup.1 hR
  have hmap : e.range.map (MulAut.conj h).toMonoidHom = e.range :=
    map_conj_eq_of_mem_normalizer (hnorm h hhS)
  let eΓ : Γ ≃* e.range := MonoidHom.ofInjective he
  have heΓ : ∀ g, (eΓ g : M) = e g := fun _ => rfl
  let δ : MulAut Γ := eΓ.trans ((mulAutRestrict _ (MulAut.conj h) hmap).trans eΓ.symm)
  have hδ : ∀ g, e (δ g) = h * e g * h⁻¹ := by
    intro g
    rw [← heΓ, ← heΓ]
    change ((eΓ (eΓ.symm (mulAutRestrict _ (MulAut.conj h) hmap (eΓ g))) : e.range) : M) = _
    rw [MulEquiv.apply_symm_apply, coe_mulAutRestrict, MulAut.conj_apply]
  have hδinv : ∀ g, e (δ⁻¹ g) = h⁻¹ * e g * h := by
    intro g
    have h1 := hδ (δ⁻¹ g)
    rw [MulAut.apply_inv_self] at h1
    rw [h1]
    group
  refine ⟨δ, MulEquiv.ext fun u => he ?_⟩
  have hxh' : e x = h⁻¹ * S₀ h := hxh
  rw [MulAut.mul_apply, MulAut.mul_apply, MulAut.mul_apply, hδ, MulAut.conj_apply, map_mul,
    map_mul, map_inv, hxh', heF₀, hδinv, heF₀, map_mul, map_mul, map_inv]
  group

theorem exceptional_G2_lang_data {K : Type} [Field K] [Finite K] [CharP K ReeTag.G2.prime]
    (L : Type) [Field L] [Algebra K L] [IsAlgClosure K L] {a b p : ℕ}
    (hK : Nat.card K = 3 ^ (2 * a + 1)) (hbp : (2 * b + 1) * p = 2 * a + 1)
    (φK : MulAut (adjointGroup Tag.G2 K))
    (hφx0 : ∀ c : K, φK (xElement ⟨0, by decide⟩ c) = xElement ⟨1, by decide⟩ c)
    (hφx1 : ∀ c : K, φK (xElement ⟨1, by decide⟩ c) = xElement ⟨0, by decide⟩ (c ^ 3))
    (hφy0 : ∀ c : K, φK (yElement ⟨0, by decide⟩ c) = yElement ⟨1, by decide⟩ c)
    (hφy1 : ∀ c : K, φK (yElement ⟨1, by decide⟩ c) = yElement ⟨0, by decide⟩ (c ^ 3)) :
    ∃ S₀ : MulAut (adjointGroup Tag.G2 L),
      (∀ m, ∃ h, m = h⁻¹ * S₀ h) ∧
      (∀ u, S₀ (adjointBaseChangeHom Tag.G2 (algebraMap K L) u) =
        adjointBaseChangeHom Tag.G2 (algebraMap K L) ((φK ^ (2 * b + 1)) u)) ∧
      (∀ u, (S₀ ^ p) (adjointBaseChangeHom Tag.G2 (algebraMap K L) u) =
        adjointBaseChangeHom Tag.G2 (algebraMap K L) ((φK ^ (2 * a + 1)) u)) ∧
      ∃ Frq : L →+* L, (∀ c, Frq c = c ^ Nat.card K) ∧
        ∀ y, (((S₀ ^ p) ((S₀ ^ p) y) : adjointGroup Tag.G2 L) : ModGL Tag.G2 L) =
          Units.map (entrywiseHom Frq) (y : ModGL Tag.G2 L) := by
  classical
  have : CharP K 3 := ‹CharP K ReeTag.G2.prime›
  have : IsAlgClosed L := IsAlgClosure.isAlgClosed K
  have : CharP L 3 := charP_of_injective_algebraMap (algebraMap K L).injective 3
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  let : Algebra (ZMod 3) L := ZMod.algebra L 3
  have : Algebra.IsAlgebraic (ZMod 3) L := by
    have : Algebra.IsAlgebraic K L := IsAlgClosure.isAlgebraic
    let : Algebra (ZMod 3) K := ZMod.algebra K 3
    have : IsScalarTower (ZMod 3) K L := IsScalarTower.of_algebraMap_eq fun c =>
      (RingHom.ext_zmod (algebraMap (ZMod 3) L) ((algebraMap K L).comp
        (algebraMap (ZMod 3) K))) ▸ rfl
    have : Algebra.IsAlgebraic (ZMod 3) K := Algebra.IsAlgebraic.of_finite (ZMod 3) K
    exact Algebra.IsAlgebraic.trans (ZMod 3) K L
  have : IsAlgClosure (ZMod 3) L := ⟨inferInstance, inferInstance⟩
  obtain ⟨Φ, hΦ, -, hΦFr, -⟩ := exceptional_Lang_G2_closure_exceptional_map (L := L)
  obtain ⟨⟨Fr, hFr⟩, -⟩ := (exceptional_Lang_root_coordinate_surjectivity 3 L).1 Tag.G2 1 le_rfl
  have hLang := (exceptional_Lang_root_coordinate_surjectivity 3 L).2.2 rfl Φ hΦ Fr hFr b
  obtain ⟨hsq, -⟩ := hΦFr (iterateFrobenius L 3 1) fun c => by
    rw [iterateFrobenius_def, pow_one]
  have hFrtw : ∀ y, Fr y = frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) y := fun y =>
    Subtype.ext (hFr y)
  have hΦΦ : Φ * Φ = Fr := MulEquiv.ext fun y => by
    rw [MulAut.mul_apply, hFrtw]
    exact DFunLike.congr_fun hsq y
  have hS₀pow : Φ * Fr ^ b = Φ ^ (2 * b + 1) := by
    rw [← hΦΦ, ← sq, ← pow_mul, ← pow_succ']
  have hS₀p : (Φ * Fr ^ b) ^ p = Φ ^ (2 * a + 1) := by rw [hS₀pow, ← pow_mul, hbp]
  set ι := adjointBaseChangeHom Tag.G2 (algebraMap K L) with hιdef
  have hιx : ∀ (i : Fin Tag.G2.rank) (c : K), ι (xElement i c) = xElement i (algebraMap K L c) :=
    fun i c => Subtype.ext (baseChangeGL_xUnit _ i c)
  have hιy : ∀ (i : Fin Tag.G2.rank) (c : K), ι (yElement i c) = yElement i (algebraMap K L c) :=
    fun i c => Subtype.ext (baseChangeGL_yUnit _ i c)
  have hΦι : ∀ u : adjointGroup Tag.G2 K, Φ (ι u) = ι (φK u) := by
    have h := adjointGroup_hom_ext (f := Φ.toMonoidHom.comp ι) (g := ι.comp φK.toMonoidHom)
      (fun i c => by
        fin_cases i
        · exact ((congrArg Φ (hιx _ c)).trans (hΦ _).1).trans
            ((hιx _ c).symm.trans (congrArg ι (hφx0 c).symm))
        · exact ((congrArg Φ (hιx _ c)).trans (hΦ _).2.2.1).trans
            (((hιx _ (c ^ 3)).trans (by rw [map_pow])).symm.trans (congrArg ι (hφx1 c).symm)))
      (fun i c => by
        fin_cases i
        · exact ((congrArg Φ (hιy _ c)).trans (hΦ _).2.1).trans
            ((hιy _ c).symm.trans (congrArg ι (hφy0 c).symm))
        · exact ((congrArg Φ (hιy _ c)).trans (hΦ _).2.2.2).trans
            (((hιy _ (c ^ 3)).trans (by rw [map_pow])).symm.trans (congrArg ι (hφy1 c).symm)))
    exact fun u => DFunLike.congr_fun h u
  have hΦnι : ∀ (n : ℕ) (u : adjointGroup Tag.G2 K), (Φ ^ n) (ι u) = ι ((φK ^ n) u) := by
    intro n
    induction n with
    | zero => intro u; rfl
    | succ n ih =>
      intro u
      rw [pow_succ', MulAut.mul_apply, ih, hΦι, pow_succ', MulAut.mul_apply]
  refine ⟨Φ * Fr ^ b, hLang, fun u => by rw [hS₀pow, hΦnι], fun u => by rw [hS₀p, hΦnι],
    iterateFrobenius L 3 (2 * a + 1), fun c => by rw [iterateFrobenius_def, hK], fun y => ?_⟩
  rw [← MulAut.mul_apply, hS₀p, ← pow_add, show 2 * a + 1 + (2 * a + 1) = 2 * (2 * a + 1) by
    ring, pow_mul, sq, hΦΦ]
  exact coe_pow_apply_of_entrywise_frobenius 3 Fr hFr _ y

section Descent

variable {K : Type} [Field K] [Finite K] [CharP K ReeTag.G2.prime]

theorem finiteExceptionalAut_G2_formulas :
    (∀ c : K, ReeTag.G2.finiteExceptionalAut K (xElement ⟨0, by decide⟩ c) =
      xElement ⟨1, by decide⟩ c) ∧
    (∀ c : K, ReeTag.G2.finiteExceptionalAut K (xElement ⟨1, by decide⟩ c) =
      xElement ⟨0, by decide⟩ (c ^ 3)) ∧
    (∀ c : K, ReeTag.G2.finiteExceptionalAut K (yElement ⟨0, by decide⟩ c) =
      yElement ⟨1, by decide⟩ c) ∧
    ∀ c : K, ReeTag.G2.finiteExceptionalAut K (yElement ⟨1, by decide⟩ c) =
      yElement ⟨0, by decide⟩ (c ^ 3) := by
  have hp0 : ReeTag.G2.perm ⟨0, by decide⟩ = ⟨1, by decide⟩ := by decide
  have hp1 : ReeTag.G2.perm ⟨1, by decide⟩ = ⟨0, by decide⟩ := by decide
  have he0 : ReeTag.G2.exponent ⟨0, by decide⟩ = 1 := by decide
  have he1 : ReeTag.G2.exponent ⟨1, by decide⟩ = 3 := by decide
  refine ⟨fun c => ?_, fun c => ?_, fun c => ?_, fun c => ?_⟩
  · have h := ReeTag.finiteExceptionalAut_xElement (t := ReeTag.G2) (K := K) ⟨0, by decide⟩ c
    rw [hp0, he0, pow_one] at h
    exact h
  · have h := ReeTag.finiteExceptionalAut_xElement (t := ReeTag.G2) (K := K) ⟨1, by decide⟩ c
    rw [hp1, he1] at h
    exact h
  · have h := ReeTag.finiteExceptionalAut_yElement (t := ReeTag.G2) (K := K) ⟨0, by decide⟩ c
    rw [hp0, he0, pow_one] at h
    exact h
  · have h := ReeTag.finiteExceptionalAut_yElement (t := ReeTag.G2) (K := K) ⟨1, by decide⟩ c
    rw [hp1, he1] at h
    exact h

@[expose] def reeGammaToAdjoint (a : ℕ) :
    ReeTag.G2.reeGamma K a →* adjointGroup ReeTag.G2.tag K where
  toFun g := ⟨g, (ReeTag.mem_reeGamma.1 g.2).1⟩
  map_one' := rfl
  map_mul' _ _ := rfl

theorem reeGammaToAdjoint_injective (a : ℕ) :
    Function.Injective (reeGammaToAdjoint (K := K) a) := fun g₁ g₂ h => by
  have h' := congrArg (fun y : adjointGroup ReeTag.G2.tag K => (y : ModGL ReeTag.G2.tag K)) h
  exact Subtype.ext h'

theorem finiteReeAut_reeGammaToAdjoint (a : ℕ) (g : ReeTag.G2.reeGamma K a) :
    ReeTag.G2.finiteReeAut K a (reeGammaToAdjoint a g) = reeGammaToAdjoint a g :=
  (ReeTag.mem_reeGamma.1 g.2).2

theorem exists_conj_eq_of_finiteReeAut {a b p : ℕ} (hK : Nat.card K = 3 ^ (2 * a + 1))
    (hp : 1 ≤ p) (hbp : (2 * b + 1) * p = 2 * a + 1) (F₀ : MulAut (ReeTag.G2.reeGamma K a))
    (hF₀ : ∀ g, reeGammaToAdjoint a (F₀ g) = ReeTag.G2.finiteReeAut K b (reeGammaToAdjoint a g))
    (x : ReeTag.G2.reeGamma K a) (hβ : (MulAut.conj x * F₀) ^ p = 1) :
    ∃ δ : MulAut (ReeTag.G2.reeGamma K a), δ * (MulAut.conj x * F₀) * δ⁻¹ = F₀ := by
  classical
  set j := reeGammaToAdjoint (K := K) a with hj
  let L := AlgebraicClosure K
  obtain ⟨hφx0, hφx1, hφy0, hφy1⟩ := finiteExceptionalAut_G2_formulas (K := K)
  obtain ⟨S₀, hLang, hS₀ι, hSι, Frq, hFrqc, hS₀pp⟩ :=
    exceptional_G2_lang_data L hK hbp (ReeTag.G2.finiteExceptionalAut K) hφx0 hφx1 hφy0 hφy1
  set ι := adjointBaseChangeHom Tag.G2 (algebraMap K L) with hιdef
  set e := ι.comp j with hedef
  have he : Function.Injective e :=
    (adjointBaseChangeHom_injective Tag.G2 (algebraMap K L)).comp (reeGammaToAdjoint_injective a)
  have hF₀n : ∀ (n : ℕ) (g : ReeTag.G2.reeGamma K a),
      j ((F₀ ^ n) g) = (ReeTag.G2.finiteReeAut K b ^ n) (j g) := by
    intro n
    induction n with
    | zero => intro g; rfl
    | succ n ih =>
      intro g
      rw [pow_succ', MulAut.mul_apply, hF₀, ih, pow_succ' (ReeTag.G2.finiteReeAut K b),
        MulAut.mul_apply]
  have hF₀p : F₀ ^ p = 1 := by
    refine MulEquiv.ext fun g => reeGammaToAdjoint_injective a ?_
    rw [hF₀n, finiteReeAut_eq_pow, ← pow_mul, hbp, ← finiteReeAut_eq_pow,
      finiteReeAut_reeGammaToAdjoint, MulAut.one_apply]
  have heF₀ : ∀ g, e (F₀ g) = S₀ (e g) := by
    intro g
    change ι (j (F₀ g)) = S₀ (ι (j g))
    rw [hF₀, finiteReeAut_eq_pow]
    exact (hS₀ι (j g)).symm
  have hmemĜ : ∀ y : adjointGroup Tag.G2 L, y ∈ e.range ↔
      (y : ModGL Tag.G2 L) ∈ (adjointGroup Tag.G2 K).map (baseChangeGL (algebraMap K L)) ∧
        (S₀ ^ p) y = y := by
    intro y
    constructor
    · rintro ⟨g, rfl⟩
      refine ⟨⟨(j g).1, (j g).2, rfl⟩, ?_⟩
      change (S₀ ^ p) (ι (j g)) = ι (j g)
      refine (hSι (j g)).trans ?_
      have h1 := finiteReeAut_reeGammaToAdjoint a g
      rw [finiteReeAut_eq_pow] at h1
      exact congrArg ι h1
    · rintro ⟨⟨u, hu, huy⟩, hy⟩
      have hyι : y = ι ⟨u, hu⟩ := Subtype.ext huy.symm
      rw [hyι] at hy
      have hy' := (hSι ⟨u, hu⟩).symm.trans hy
      have hF : ReeTag.G2.finiteReeAut K a ⟨u, hu⟩ = ⟨u, hu⟩ := by
        have h1 := adjointBaseChangeHom_injective Tag.G2 (algebraMap K L) hy'
        rw [finiteReeAut_eq_pow]
        exact h1
      exact ⟨⟨u, ReeTag.mem_reeGamma.2 ⟨hu, hF⟩⟩, hyι.symm⟩
  obtain ⟨-, -, hnorml⟩ := Chevalley_Frobenius_fixed_ambient_normalizer Tag.G2 K L Frq hFrqc
  have hconjmem : ∀ (h' : adjointGroup Tag.G2 L), (S₀ ^ p) h' = h' →
      ∀ y ∈ e.range, h' * y * h'⁻¹ ∈ e.range := by
    intro h' hS' y hy
    have hN' : (h' : ModGL Tag.G2 L) ∈ Subgroup.normalizer
        ((adjointGroup Tag.G2 K).map (baseChangeGL (algebraMap K L)) : Set (ModGL Tag.G2 L)) := by
      refine hnorml ⟨h'.2, ?_⟩
      change Units.map (entrywiseHom Frq) (h' : ModGL Tag.G2 L) = h'
      rw [← hS₀pp h', hS', hS']
    rw [hmemĜ] at hy ⊢
    obtain ⟨hy1, hy2⟩ := hy
    refine ⟨?_, ?_⟩
    · exact (Subgroup.mem_normalizer_iff.1 hN' _).1 hy1
    · rw [map_mul, map_mul, map_inv, hS', hy2]
  have hnorm : ∀ h : adjointGroup Tag.G2 L, (S₀ ^ p) h = h →
      h ∈ Subgroup.normalizer (e.range : Set (adjointGroup Tag.G2 L)) := by
    intro h hhS
    rw [Subgroup.mem_normalizer_iff]
    intro y
    refine ⟨hconjmem h hhS y, fun hy => ?_⟩
    have h2 := hconjmem h⁻¹ (by rw [map_inv, hhS]) _ hy
    have e2 : h⁻¹ * (h * y * h⁻¹) * h⁻¹⁻¹ = y := by group
    rwa [e2] at h2
  exact exists_conj_eq_of_lang (small_Ree_fixed_group_center_trivial a K hK).1 F₀ hp hF₀p S₀
    hLang e he heF₀ hnorm x hβ

end Descent

private theorem small_Ree_coset_descent_data {a : ℕ}
    (ha : 1 ≤ a) {K : Type} [Field K] [Finite K]
    [CharP K ReeTag.G2.prime] (hK : Nat.card K = 3 ^ (2 * a + 1)) {p : ℕ} (hp : p.Prime)
    (hp2 : p ≠ 2) (σ : K ≃+* K) (hσp : orderOf σ = p) (x : ReeTag.G2.reeGamma K a)
    (hβ₁p : (MulAut.conj x * ReeTag.G2.reeGammaFieldAut K a σ) ^ p = 1) :
    ∃ δ : MulAut (ReeTag.G2.reeGamma K a),
      δ * (MulAut.conj x * ReeTag.G2.reeGammaFieldAut K a σ) * δ⁻¹ =
        ReeTag.G2.reeGammaFieldAut K a σ ∧
      Nat.card (fixSubfield σ) = 3 ^ ((2 * a + 1) / p) ∧
      ((ReeTag.G2.reeGammaFieldAut K a σ).toMonoidHom.eqLocus (MonoidHom.id _)).map
          (ReeTag.G2.reeGamma K a).subtype =
        (ReeTag.G2.reeGamma (fixSubfield σ) (((2 * a + 1) / p - 1) / 2)).map
          (baseChangeGL (fixSubfield σ).subtype) := by
  classical
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have : Finite (ModGL ReeTag.G2.tag K) := finite_modGL
  obtain ⟨σ₁, hσ₁, hσ₁ord, hσ₁top, hcardAut, hfix⟩ :=
    finite_field_automorphism_fixed_field_cardinality (F := K) Nat.prime_three (by omega) hK
  have hcyc : IsCyclic (K ≃+* K) := isCyclic_iff_exists_zpowers_eq_top.2 ⟨σ₁, hσ₁top⟩
  have : Finite (K ≃+* K) := Nat.finite_of_card_ne_zero (by rw [hcardAut]; omega)
  have hpf : p ∣ 2 * a + 1 := by
    rw [← hσp, ← hcardAut]
    exact orderOf_dvd_natCard σ
  obtain ⟨d, hd⟩ := hpf
  have hpodd : Odd p := hp.odd_of_ne_two hp2
  obtain ⟨m, hm⟩ := hpodd
  have hdodd : Odd d := by
    have h1 : Odd (p * d) := hd ▸ odd_two_mul_add_one a
    exact (Nat.odd_mul.1 h1).2
  obtain ⟨b, hb⟩ := hdodd
  have hbp : (2 * b + 1) * p = 2 * a + 1 := by rw [← hb, hd, mul_comm]
  set σh := ReeTag.G2.reeGammaFieldAut K a σ with hσh
  have hσ₁pow : ∀ (n : ℕ) (c : K), (σ₁ ^ n) c = c ^ (3 ^ n) := by
    intro n
    induction n with
    | zero => intro c; simp
    | succ n ih =>
      intro c
      rw [pow_succ, RingAut.mul_apply, hσ₁, ih, ← pow_mul, ← pow_succ']
  set e₀ := d * (m + 1) with he₀
  set τ₀ := σ₁ ^ e₀ with hτ₀def
  have hτ₀ord : orderOf τ₀ = p := by
    have hd0 : 0 < d := by
      rcases Nat.eq_zero_or_pos d with h | h
      · rw [h, mul_zero] at hd
        omega
      · exact h
    have hp2le := hp.two_le
    have hcop : Nat.Coprime p (m + 1) := Nat.coprime_of_lt_prime (by omega) (by omega) hp
    have hg : Nat.gcd (p * d) (d * (m + 1)) = d := by
      rw [mul_comm p d, Nat.gcd_mul_left, hcop.gcd_eq_one, mul_one]
    rw [hτ₀def, orderOf_pow' _ (by positivity), hσ₁ord, hd, hg, Nat.mul_div_cancel _ hd0]
  have hzz : Subgroup.zpowers τ₀ = Subgroup.zpowers σ :=
    (IsCyclic.subgroup_eq_iff_card_eq).2 (by rw [Nat.card_zpowers, Nat.card_zpowers, hτ₀ord, hσp])
  obtain ⟨r, hr⟩ : ∃ r : ℕ, σ ^ r = τ₀ := by
    have h : τ₀ ∈ Subgroup.zpowers σ := hzz ▸ Subgroup.mem_zpowers τ₀
    rw [← mem_powers_iff_mem_zpowers] at h
    exact h
  obtain ⟨r', hr'⟩ : ∃ r' : ℕ, τ₀ ^ r' = σ := by
    have h : σ ∈ Subgroup.zpowers τ₀ := hzz ▸ Subgroup.mem_zpowers σ
    rw [← mem_powers_iff_mem_zpowers] at h
    exact h
  set τh := ReeTag.G2.reeGammaFieldAut K a τ₀ with hτh
  set x' := ((List.range r).map fun i => (σh ^ i) x).prod with hx'
  have hβ₂ : (MulAut.conj x * σh) ^ r = MulAut.conj x' * τh := by
    rw [conj_mul_pow, hτh, ← hr]
    congr 1
    exact (map_pow (ReeTag.G2.reeGammaFieldAutHom K a) σ r).symm
  have hβ₂p : (MulAut.conj x' * τh) ^ p = 1 := by
    rw [← hβ₂, ← pow_mul, mul_comm, pow_mul, hβ₁p, one_pow]
  have hexp : ExpChar K 3 := by
    have : CharP K 3 := ‹CharP K ReeTag.G2.prime›
    exact ExpChar.prime Nat.prime_three
  have hFr : ∀ g : adjointGroup ReeTag.G2.tag K,
      ((ReeTag.G2.finiteFrobeniusAut K g : adjointGroup ReeTag.G2.tag K) :
        ModGL ReeTag.G2.tag K) =
        Units.map (entrywiseHom (iterateFrobenius K 3 1)) (g : ModGL ReeTag.G2.tag K) := by
    intro g
    rw [ReeTag.coe_finiteFrobeniusAut]
    congr 2
  have hτ₀ring : τ₀.toRingHom = iterateFrobenius K 3 e₀ := RingHom.ext fun c => by
    rw [iterateFrobenius_def]
    exact hσ₁pow e₀ c
  have hF₀ : ∀ g, reeGammaToAdjoint a (τh g) =
      ReeTag.G2.finiteReeAut K b (reeGammaToAdjoint a g) := by
    intro g
    have hfixg := finiteReeAut_reeGammaToAdjoint a g
    rw [finiteReeAut_eq_pow] at hfixg
    refine Subtype.ext ?_
    change Units.map (entrywiseHom τ₀.toRingHom) (g : ModGL ReeTag.G2.tag K) = _
    have e1 : p * d = 2 * (d * m) + d := by rw [hm]; ring
    have e2 : d * (m + 1) = d * m + d := by ring
    rw [finiteReeAut_eq_pow, ← hfixg, ← MulAut.mul_apply, ← pow_add,
      show 2 * b + 1 + (2 * a + 1) = 2 * e₀ by rw [he₀, e2]; omega, pow_mul, sq,
      finiteExceptionalAut_mul_self ReeTag.G2, hτ₀ring]
    exact (coe_pow_apply_of_entrywise_frobenius 3 (ReeTag.G2.finiteFrobeniusAut K) hFr e₀
      (reeGammaToAdjoint a g)).symm
  obtain ⟨δ₂, hδ₂⟩ := exists_conj_eq_of_finiteReeAut hK hp.one_lt.le hbp τh hF₀ x' hβ₂p
  have hrr : (MulAut.conj x * σh) ^ (r * r') = MulAut.conj x * σh := by
    have hσrr : σ ^ (r * r') = σ ^ 1 := by rw [pow_mul, hr, hr', pow_one]
    rw [pow_eq_pow_iff_modEq, hσp] at hσrr
    have hdvd : orderOf (MulAut.conj x * σh) ∣ p := orderOf_dvd_of_pow_eq_one hβ₁p
    have h2 := Nat.ModEq.of_dvd hdvd hσrr
    rw [← pow_eq_pow_iff_modEq, pow_one] at h2
    exact h2
  have hfin : δ₂ * (MulAut.conj x * σh) * δ₂⁻¹ = σh := by
    rw [← hrr, pow_mul, hβ₂, ← conj_pow, hδ₂, hτh]
    have h1 : ReeTag.G2.reeGammaFieldAut K a τ₀ ^ r' =
        ReeTag.G2.reeGammaFieldAut K a (τ₀ ^ r') :=
      (map_pow (ReeTag.G2.reeGammaFieldAutHom K a) τ₀ r').symm
    rw [h1, hr']
  have hd' : (2 * a + 1) / p = d := by rw [hd, Nat.mul_div_cancel_left _ hp.pos]
  have hbd : ((2 * a + 1) / p - 1) / 2 = b := by rw [hd', hb]; omega
  have hab : a = b + d * m := by
    have e1 : p * d = 2 * (d * m) + d := by rw [hm]; ring
    omega
  obtain ⟨-, S, hS, hScard⟩ := hfix (Subgroup.zpowers σ)
  rw [Nat.card_zpowers, hσp] at hScard
  have hSk : S = fixSubfield σ := by
    refine SetLike.coe_injective (Set.ext fun c => ?_)
    rw [hS]
    constructor
    · intro hc
      exact hc σ (Subgroup.mem_zpowers σ)
    · intro hc τ hτ
      have hle : Subgroup.zpowers σ ≤ MulAction.stabilizer (K ≃+* K) c :=
        Subgroup.zpowers_le.2 (MulAction.mem_stabilizer_iff.2 hc)
      exact MulAction.mem_stabilizer_iff.1 (hle hτ)
  have hk : Nat.card (fixSubfield σ) = 3 ^ d := by rw [← hSk, hScard, hd']
  exact ⟨δ₂, hfin, by rw [hd']; exact hk, by rw [hbd]; exact fixed_reeGamma_eq_map σ hk hab⟩


theorem small_Ree_large_prime_field_coset_descent (a : ℕ) (ha : 1 ≤ a) (K : Type) [Field K]
    [Finite K] [CharP K ReeTag.G2.prime] (hK : Nat.card K = 3 ^ (2 * a + 1)) {p : ℕ}
    (hp : p.Prime) (hp3 : 3 < p) (α : MulAut (ReeTag.G2.reeGamma K a)) (hα : orderOf α = p)
    (hαout : α ∉ OuterAutomorphisms.inner (ReeTag.G2.reeGamma K a)) :
    p ∣ 2 * a + 1 ∧
    ∃ (δ : MulAut (ReeTag.G2.reeGamma K a)) (σ : K ≃+* K), orderOf σ = p ∧
      δ * α * δ⁻¹ = ReeTag.G2.reeGammaFieldAut K a σ ∧
      Nat.card (fixSubfield σ) = 3 ^ ((2 * a + 1) / p) ∧
      ((ReeTag.G2.reeGammaFieldAut K a σ).toMonoidHom.eqLocus (MonoidHom.id _)).map
          (ReeTag.G2.reeGamma K a).subtype =
        (ReeTag.G2.reeGamma (fixSubfield σ) (((2 * a + 1) / p - 1) / 2)).map
          (baseChangeGL (fixSubfield σ).subtype) := by
  classical
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have : Finite (ModGL ReeTag.G2.tag K) := finite_modGL
  obtain ⟨σ₁, hσ₁, hσ₁ord, hσ₁top, hcardAut, hfix⟩ :=
    finite_field_automorphism_fixed_field_cardinality (F := K) Nat.prime_three (by omega) hK
  have hcomm : ∀ u v : K ≃+* K, u * v = v * u := by
    intro u v
    have hu : u ∈ Subgroup.zpowers σ₁ := hσ₁top ▸ Subgroup.mem_top u
    have hv : v ∈ Subgroup.zpowers σ₁ := hσ₁top ▸ Subgroup.mem_top v
    obtain ⟨k, rfl⟩ := hu
    obtain ⟨l, rfl⟩ := hv
    exact zpow_mul_comm σ₁ k l
  have hcyc : IsCyclic (K ≃+* K) := isCyclic_iff_exists_zpowers_eq_top.2 ⟨σ₁, hσ₁top⟩
  have : Finite (K ≃+* K) := Nat.finite_of_card_ne_zero (by rw [hcardAut]; omega)
  obtain ⟨-, -, -, ⟨R, χ, hker, hsec, -, hR3, -⟩, -, -⟩ :=
    small_Ree_outer_three_kernel_field_complement a ha K hK
  set s : (K ≃+* K) →* Outer (ReeTag.G2.reeGamma K a) :=
    (QuotientGroup.mk' (OuterAutomorphisms.inner (ReeTag.G2.reeGamma K a))).comp
      (ReeTag.G2.reeGammaFieldAutHom K a) with hsdef
  have hs : ∀ σ, χ (s σ) = σ := fun σ => hsec σ
  have hmkα : orderOf (QuotientGroup.mk (s := OuterAutomorphisms.inner
      (ReeTag.G2.reeGamma K a)) α) = p := by
    have h1 : orderOf (QuotientGroup.mk (s := OuterAutomorphisms.inner
        (ReeTag.G2.reeGamma K a)) α) ∣ p := by
      rw [← hα]
      exact orderOf_map_dvd (QuotientGroup.mk' (OuterAutomorphisms.inner _)) α
    rcases (Nat.dvd_prime hp).1 h1 with h | h
    · exfalso
      rw [orderOf_eq_one_iff, QuotientGroup.eq_one_iff] at h
      exact hαout h
    · exact h
  have hR : IsPGroup 3 χ.ker := hker ▸ hR3
  obtain ⟨hσp, o, ho⟩ := exists_conj_eq_section_of_ker_isPGroup hcomm χ hp (by omega) hR s hs
    (QuotientGroup.mk α) hmkα
  set σ := χ (QuotientGroup.mk (s := OuterAutomorphisms.inner (ReeTag.G2.reeGamma K a)) α)
    with hσdef
  have hpf : p ∣ 2 * a + 1 := by
    rw [← hσp, ← hcardAut]
    exact orderOf_dvd_natCard σ
  refine ⟨hpf, ?_⟩
  obtain ⟨δ₁, rfl⟩ := QuotientGroup.mk_surjective o
  set σh := ReeTag.G2.reeGammaFieldAut K a σ with hσh
  have hmk : (QuotientGroup.mk (s := OuterAutomorphisms.inner (ReeTag.G2.reeGamma K a))
      (δ₁ * α * δ₁⁻¹)) = QuotientGroup.mk σh := by
    rw [QuotientGroup.mk_mul, QuotientGroup.mk_mul, QuotientGroup.mk_inv]
    exact ho
  have hin : δ₁ * α * δ₁⁻¹ * σh⁻¹ ∈ OuterAutomorphisms.inner (ReeTag.G2.reeGamma K a) := by
    have h1 := QuotientGroup.eq.1 hmk.symm
    have h2 := (innerNormal (ReeTag.G2.reeGamma K a)).conj_mem _ h1 σh
    have e : σh * (σh⁻¹ * (δ₁ * α * δ₁⁻¹)) * σh⁻¹ = δ₁ * α * δ₁⁻¹ * σh⁻¹ := by group
    rwa [e] at h2
  obtain ⟨x, hx⟩ := hin
  have hβ₁ : δ₁ * α * δ₁⁻¹ = MulAut.conj x * σh := by
    rw [hx]
    group
  have hβ₁p : (MulAut.conj x * σh) ^ p = 1 := by
    rw [← hβ₁, conj_pow, ← hα, pow_orderOf_eq_one, mul_one, mul_inv_cancel]
  obtain ⟨δ₂, hfin, hk, hfixed⟩ :=
    small_Ree_coset_descent_data ha hK hp (by omega) σ hσp x hβ₁p
  refine ⟨δ₂ * δ₁, σ, hσp, ?_, hk, hfixed⟩
  rw [show δ₂ * δ₁ * α * (δ₂ * δ₁)⁻¹ = δ₂ * (δ₁ * α * δ₁⁻¹) * δ₂⁻¹ by group, hβ₁, hfin]

end CFSG.RankThree
