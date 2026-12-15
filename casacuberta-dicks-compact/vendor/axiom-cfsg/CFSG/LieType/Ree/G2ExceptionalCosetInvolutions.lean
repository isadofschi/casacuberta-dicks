/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/G2ExceptionalCosetInvolutions.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.Basic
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
public import CFSG.LieType.AlgebraicGroups.RootCoordinateLang
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.EvenQuadraticGraphFieldDescent
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangActualInvolutionReduction
public import CFSG.LieType.Chevalley.LangG2ClosureExceptional
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddF4CosetDescent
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
public import CFSG.LieType.Ree.G2ExceptionalFieldInvolutionComponents
public import CFSG.LieType.Ree.Intertwiner
public import CFSG.LieType.Ree.ReeGenericPerfect
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LocalComponents
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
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

namespace CFSG.LieType.Ree

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.AlgebraicGroups
open CFSG.LocalAnalysis.ComponentInitial

theorem coe_pow_apply_of_entrywise_frobenius {τ : Tag} {L : Type} [Field L] (p : ℕ) [ExpChar L p]
    (Fr : MulAut (adjointGroup τ L))
    (hFr : ∀ g, (Fr g : ModGL τ L) =
      Units.map (entrywiseHom (iterateFrobenius L p 1)) (g : ModGL τ L))
    (n : ℕ) (g : adjointGroup τ L) :
    ((Fr ^ n) g : ModGL τ L) =
      Units.map (entrywiseHom (iterateFrobenius L p n)) (g : ModGL τ L) := by
  induction n generalizing g with
  | zero =>
    rw [pow_zero, MulAut.one_apply, iterateFrobenius_zero]
    ext1
    exact (entrywise_id (R := L) _).symm
  | succ n ih =>
    rw [pow_succ, MulAut.mul_apply, ih, hFr]
    ext1
    simp only [Units.coe_map]
    refine (entrywise_entrywise (R := L) _ _ _).trans ?_
    congr 1
    refine RingHom.ext fun c => ?_
    rw [RingHom.comp_apply, iterateFrobenius_def, iterateFrobenius_def, iterateFrobenius_def,
      ← pow_mul, pow_one, ← pow_succ']

theorem G2_exceptional_coset_involution_conj
    (a : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K ReeTag.G2.prime] (hK : Nat.card K = 3 ^ (2 * a + 1))
    (g : adjointGroup ReeTag.G2.tag K)
    (hα : (MulAut.conj g * ReeTag.G2.finiteReeAut K a) ^ 2 = 1) :
    ∃ ψ : MulAut (adjointGroup ReeTag.G2.tag K),
      ψ * (MulAut.conj g * ReeTag.G2.finiteReeAut K a) * ψ⁻¹ = ReeTag.G2.finiteReeAut K a := by
  classical
  have : CharP K 3 := ‹CharP K ReeTag.G2.prime›
  let : Algebra (ZMod 3) K := ZMod.algebra K 3
  let L := AlgebraicClosure K
  have : IsAlgClosure (ZMod 3) L := IsAlgClosure.ofAlgebraic (ZMod 3) K L
  have : CharP L 3 := charP_of_injective_algebraMap (algebraMap K L).injective 3
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  let φK : MulAut (adjointGroup Tag.G2 K) := ReeTag.G2.finiteExceptionalAut K
  let FrK : MulAut (adjointGroup Tag.G2 K) := ReeTag.G2.finiteFrobeniusAut K
  let FK : MulAut (adjointGroup Tag.G2 K) := ReeTag.G2.finiteReeAut K a
  let g' : adjointGroup Tag.G2 K := g
  have hp0 : ReeTag.G2.perm ⟨0, by decide⟩ = ⟨1, by decide⟩ := by decide
  have hp1 : ReeTag.G2.perm ⟨1, by decide⟩ = ⟨0, by decide⟩ := by decide
  have he0 : ReeTag.G2.exponent ⟨0, by decide⟩ = 1 := by decide
  have he1 : ReeTag.G2.exponent ⟨1, by decide⟩ = 3 := by decide
  have hφx0 : ∀ c : K, φK (xElement ⟨0, by decide⟩ c) = xElement ⟨1, by decide⟩ c := fun c => by
    have h := ReeTag.finiteExceptionalAut_xElement (t := ReeTag.G2) (K := K) ⟨0, by decide⟩ c
    rw [hp0, he0, pow_one] at h
    exact h
  have hφx1 : ∀ c : K, φK (xElement ⟨1, by decide⟩ c) = xElement ⟨0, by decide⟩ (c ^ 3) :=
    fun c => by
    have h := ReeTag.finiteExceptionalAut_xElement (t := ReeTag.G2) (K := K) ⟨1, by decide⟩ c
    rw [hp1, he1] at h
    exact h
  have hφy0 : ∀ c : K, φK (yElement ⟨0, by decide⟩ c) = yElement ⟨1, by decide⟩ c := fun c => by
    have h := ReeTag.finiteExceptionalAut_yElement (t := ReeTag.G2) (K := K) ⟨0, by decide⟩ c
    rw [hp0, he0, pow_one] at h
    exact h
  have hφy1 : ∀ c : K, φK (yElement ⟨1, by decide⟩ c) = yElement ⟨0, by decide⟩ (c ^ 3) :=
    fun c => by
    have h := ReeTag.finiteExceptionalAut_yElement (t := ReeTag.G2) (K := K) ⟨1, by decide⟩ c
    rw [hp1, he1] at h
    exact h
  have hFrKc : ∀ u : adjointGroup Tag.G2 K, (FrK u : ModGL Tag.G2 K) =
      Units.map (entrywiseHom (frobenius K ReeTag.G2.prime)) (u : ModGL Tag.G2 K) := fun _ => rfl
  have hFK : ∀ u, FK u = φK ((FrK ^ a) u) := fun _ => rfl
  obtain ⟨Φ, hΦ, -, hΦFr, -⟩ := exceptional_Lang_G2_closure_exceptional_map (L := L)
  obtain ⟨⟨Fr, hFr⟩, -⟩ := (exceptional_Lang_root_coordinate_surjectivity 3 L).1 Tag.G2 1 le_rfl
  have hLang := (exceptional_Lang_root_coordinate_surjectivity 3 L).2.2 rfl Φ hΦ Fr hFr a
  obtain ⟨hsq, hcomm⟩ := hΦFr (iterateFrobenius L 3 1) fun c => by
    rw [iterateFrobenius_def, pow_one]
  have hFrtw : ∀ x, Fr x = frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) x := fun x =>
    Subtype.ext (hFr x)
  have hΦΦ : Φ * Φ = Fr := MulEquiv.ext fun x => by
    rw [MulAut.mul_apply, hFrtw]
    exact DFunLike.congr_fun hsq x
  have hΦFr' : Commute Φ Fr := MulEquiv.ext fun x => by
    rw [MulAut.mul_apply, MulAut.mul_apply, hFrtw, hFrtw]
    exact DFunLike.congr_fun hcomm x
  set S := Φ * Fr ^ a with hSdef
  have hSS : S * S = Fr ^ (2 * a + 1) := by
    have hc : Fr ^ a * Φ = Φ * Fr ^ a := ((hΦFr'.pow_right a).eq).symm
    calc S * S = Φ * (Fr ^ a * Φ) * Fr ^ a := by rw [hSdef]; group
      _ = Φ * Φ * (Fr ^ a * Fr ^ a) := by rw [hc]; group
      _ = Fr ^ (2 * a + 1) := by rw [hΦΦ, ← pow_add, ← pow_succ']; ring_nf
  set Frq := iterateFrobenius L 3 (2 * a + 1) with hFrq
  have hFrqc : ∀ c, Frq c = c ^ Nat.card K := fun c => by rw [hFrq, iterateFrobenius_def, hK]
  have hS2 : ∀ x : adjointGroup Tag.G2 L,
      ((S (S x) : adjointGroup Tag.G2 L) : ModGL Tag.G2 L) =
        Units.map (entrywiseHom Frq) (x : ModGL Tag.G2 L) := fun x => by
    rw [← MulAut.mul_apply, hSS]
    exact coe_pow_apply_of_entrywise_frobenius 3 Fr hFr _ x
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
  have hFrι : ∀ u : adjointGroup Tag.G2 K, Fr (ι u) = ι (FrK u) := fun u => by
    refine Subtype.ext ?_
    rw [hFr]
    change Units.map (entrywiseHom (iterateFrobenius L 3 1))
        (baseChangeGL (algebraMap K L) (u : ModGL Tag.G2 K)) =
      baseChangeGL (algebraMap K L) (FrK u : ModGL Tag.G2 K)
    have hσ : (iterateFrobenius L 3 1).comp (algebraMap K L) =
        (algebraMap K L).comp (frobenius K ReeTag.G2.prime) := RingHom.ext fun c => by
      simp only [RingHom.comp_apply, iterateFrobenius_def, frobenius_def, pow_one, map_pow]
      rfl
    rw [hFrKc, units_map_entrywiseHom_eq_baseChangeGL, units_map_entrywiseHom_eq_baseChangeGL,
      baseChangeGL_baseChangeGL, baseChangeGL_baseChangeGL, hσ]
  have hFrnι : ∀ (n : ℕ) (u : adjointGroup Tag.G2 K), (Fr ^ n) (ι u) = ι ((FrK ^ n) u) := by
    intro n
    induction n with
    | zero => intro u; rfl
    | succ n ih =>
      intro u
      rw [pow_succ, MulAut.mul_apply, pow_succ, MulAut.mul_apply]
      exact (congrArg (Fr ^ n) (hFrι u)).trans (ih _)
  have hSι : ∀ u : adjointGroup Tag.G2 K, S (ι u) = ι (FK u) := fun u => by
    rw [hSdef, MulAut.mul_apply, hFK]
    exact (congrArg Φ (hFrnι a u)).trans (hΦι _)
  have hrange : ι.range = langRationalImage Tag.G2 K L := by
    ext y
    rw [MonoidHom.mem_range, mem_langRationalImage]
    constructor
    · rintro ⟨u, rfl⟩
      exact ⟨u, u.2, rfl⟩
    · rintro ⟨u, hu, huy⟩
      exact ⟨⟨u, hu⟩, Subtype.ext huy⟩
  obtain ⟨e, he⟩ : ∃ e : adjointGroup Tag.G2 K ≃* langRationalImage Tag.G2 K L,
      ∀ u, (e u : adjointGroup Tag.G2 L) = ι u :=
    ⟨(MonoidHom.ofInjective (adjointBaseChangeHom_injective Tag.G2 (algebraMap K L))).trans
      (MulEquiv.subgroupCongr hrange), fun _ => rfl⟩
  have hcongr : ∀ (β : MulAut (adjointGroup Tag.G2 K)) (v : adjointGroup Tag.G2 K),
      MulAut.congr e β (e v) = e (β v) := fun β v => by
    rw [MulAut.congr_apply, MulEquiv.trans_apply, MulEquiv.trans_apply, MulEquiv.symm_apply_apply]
  have hSH : (langRationalImage Tag.G2 K L).map S.toMonoidHom = langRationalImage Tag.G2 K L := by
    rw [← hrange, MonoidHom.map_range]
    have hcomp : S.toMonoidHom.comp ι = ι.comp FK.toMonoidHom := MonoidHom.ext hSι
    rw [hcomp, MonoidHom.range_comp, MonoidHom.range_eq_top.2 (MulEquiv.surjective _),
      ← MonoidHom.range_eq_map]
  have hx : ι g' ∈ Subgroup.normalizer
      (langRationalImage Tag.G2 K L : Set (adjointGroup Tag.G2 L)) :=
    Subgroup.le_normalizer (hrange ▸ ⟨g', rfl⟩)
  have hodd : Odd (Nat.card K) := hK ▸ Odd.pow (by decide)
  obtain ⟨-, hred⟩ := exceptional_Lang_actual_involution_conjugacy_reduction hodd Frq hFrqc S hSH
    hS2 hLang (ι g') hx
  let α : MulAut (adjointGroup Tag.G2 K) := MulAut.conj g' * FK
  have hα1 : α * α = 1 := by
    rw [← sq]
    exact hα
  have hα' : ∀ u, ((MulAut.congr e α) u : adjointGroup Tag.G2 L) = ι g' * S u * (ι g')⁻¹ := by
    intro u
    obtain ⟨v, rfl⟩ := e.surjective u
    rw [hcongr, he, he, hSι]
    change ι (g' * FK v * g'⁻¹) = _
    rw [map_mul, map_mul, map_inv]
  have hα'2 : MulAut.congr e α * MulAut.congr e α = 1 := by
    rw [← map_mul, hα1, map_one]
  obtain ⟨h, -, ψ', -, hψ', -⟩ := hred (MulAut.congr e α) hα' hα'2
  have hψF : ψ' * MulAut.congr e α * ψ'⁻¹ = MulAut.congr e FK := by
    refine MulEquiv.ext fun u => Subtype.ext ?_
    rw [hψ' u]
    obtain ⟨v, rfl⟩ := e.surjective u
    rw [hcongr, he, he, hSι]
  have hfin : (MulAut.congr e).symm ψ' * α * ((MulAut.congr e).symm ψ')⁻¹ = FK := by
    refine (MulAut.congr e).injective ?_
    rw [map_mul, map_mul, map_inv, MulEquiv.apply_symm_apply]
    exact hψF
  exact ⟨(MulAut.congr e).symm ψ', hfin⟩

theorem G2_exceptional_coset_involution_fixed_p_components
    (a : ℕ) (K : Type) [Field K]
    [Finite K] [CharP K ReeTag.G2.prime] (hK : Nat.card K = 3 ^ (2 * a + 1))
    (g : adjointGroup ReeTag.G2.tag K)
    (hα : (MulAut.conj g * ReeTag.G2.finiteReeAut K a) ^ 2 = 1) :
    (∃ ψ : MulAut (adjointGroup ReeTag.G2.tag K),
      ψ * (MulAut.conj g * ReeTag.G2.finiteReeAut K a) * ψ⁻¹ = ReeTag.G2.finiteReeAut K a) ∧
    (∀ p : ℕ, p.Prime → ∀ L : Subgroup
        ((MulAut.conj g * ReeTag.G2.finiteReeAut K a).toMonoidHom.eqLocus (MonoidHom.id _)),
      CFSG.IsPComponent p L → CFSG.IsQuasisimple L) ∧
    (a = 0 → Nat.card ((MulAut.conj g * ReeTag.G2.finiteReeAut K a).toMonoidHom.eqLocus
      (MonoidHom.id _)) = 1512) := by
  classical
  obtain ⟨ψ, hψ⟩ := G2_exceptional_coset_involution_conj a K hK g hα
  obtain ⟨-, ⟨e, -⟩, -, -⟩ := fixed_centralizer_of_conj_eq hψ
  obtain ⟨-, -, -, -, hcomp, hzero⟩ := G2_exceptional_field_involution_fixed_p_components a K hK
  refine ⟨⟨ψ, hψ⟩, fun p hp L hL => ?_, fun ha => ?_⟩
  · have : Fact p.Prime := ⟨hp⟩
    have : Finite (ModGL ReeTag.G2.tag K) := finite_modGL
    have : Finite ((MulAut.conj g * ReeTag.G2.finiteReeAut K a).toMonoidHom.eqLocus
      (MonoidHom.id _)) := Subtype.finite
    have : Finite ((ReeTag.G2.finiteReeAut K a).toMonoidHom.eqLocus (MonoidHom.id _)) :=
      Subtype.finite
    have hL' := (p_component_isomorphism_transport p hp e).1 L |>.1 hL
    exact (isQuasisimple_congr (Subgroup.equivMapOfInjective L e.toMonoidHom e.injective)).2
      (hcomp p hp _ hL')
  · rw [Nat.card_congr e.toEquiv]
    exact (hzero ha).1

end CFSG.LieType.Ree
