/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Lattice/SteinbergBIE6EvenCommutant.lean`.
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
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Blueprint.ChevalleyWeyl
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
public import CFSG.LieType.Chevalley.BorelWeylIntersection
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.C2E6MinusSixDefs
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatCells
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatDefs
public import CFSG.LieType.Chevalley.C2E6UnitaryFourCompound
public import CFSG.LieType.Chevalley.C2E6UnitaryFourDefs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.E7SupportedBruhat
public import CFSG.LieType.Chevalley.E7SupportedBruhatTorus
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitMaps
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.ParabolicWeylStabilizer
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.StandardParabolicCells
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylExchange
public import CFSG.LieType.Chevalley.WeylInversion
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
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
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedE6.Defs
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
public import CFSG.RankThree.Chevalley.EvenPinnedRootSL2
public import CFSG.RankThree.Chevalley.SteinbergBIE6Commutant
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenBridge
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenFixedRootData
public import CFSG.RankThree.Lattice.SteinbergBIE6EvenGen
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
open scoped Pointwise

section Pair

variable {Ω : Type} [Field Ω] {M : Type*} [Ring M] [Algebra Ω M]

theorem pair_expand (A₁ B₁ A₂ B₂ : M) (a b : Ω) :
    (1 + a • A₁ + a ^ 2 • B₁) * (1 + b • A₂ + b ^ 2 • B₂) =
      ∑ t : Fin 3 × Fin 3, (a ^ (t.1 : ℕ) * b ^ (t.2 : ℕ)) •
        (quadCoeff A₁ B₁ t.1 * quadCoeff A₂ B₂ t.2) := by
  simp_rw [one_add_eq_sum, Finset.sum_mul, Finset.mul_sum, smul_mul_smul_comm,
    Fintype.sum_prod_type]

theorem commute_sum_smul_iff {ι : Type*} [Fintype ι] {X : M} (c : ι → Ω) (C : ι → M) :
    Commute X (∑ i, c i • C i) ↔ ∑ i, c i • (X * C i - C i * X) = 0 := by
  rw [Commute, SemiconjBy, ← sub_eq_zero, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib]
  simp only [mul_smul_comm, smul_mul_assoc, smul_sub]

theorem commute_of_pair_card {X A₁ B₁ A₂ B₂ : M} {q : ℕ} (hq : 3 ≤ q) {F : Finset Ω}
    (hF : F.card = q ^ 2)
    (h : ∀ a ∈ F, Commute X ((1 + a • A₁ + a ^ 2 • B₁) * (1 + a ^ q • A₂ + (a ^ q) ^ 2 • B₂))) :
    Commute X A₁ ∧ Commute X B₁ ∧ Commute X A₂ ∧ Commute X B₂ := by
  set n : Fin 3 × Fin 3 → ℕ := fun t => (t.1 : ℕ) + q * (t.2 : ℕ) with hn
  have hinj : Function.Injective n := by
    rintro ⟨s, t⟩ ⟨s', t'⟩ e
    simp only [hn] at e
    have hs := s.2
    have hs' := s'.2
    have ht := t.2
    have ht' := t'.2
    have h1 : (s : ℕ) = s' := by
      have := congrArg (· % q) e
      simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega : (s : ℕ) < q),
        Nat.mod_eq_of_lt (by omega : (s' : ℕ) < q)] at this
      exact this
    have h2 : (t : ℕ) = t' := by
      rw [h1] at e
      have := Nat.add_left_cancel e
      exact Nat.eq_of_mul_eq_mul_left (by omega) this
    exact Prod.ext (Fin.ext h1) (Fin.ext h2)
  have hlt : ∀ t, n t < F.card := by
    rintro ⟨s, t⟩
    rw [hF]
    have hs := s.2
    have ht := t.2
    simp only [hn]
    have h3 : 3 * q ≤ q * q := Nat.mul_le_mul_right q hq
    nlinarith
  have key := eq_zero_of_forall_sum_pow_smul hinj hlt
    (c := fun t => X * (quadCoeff A₁ B₁ t.1 * quadCoeff A₂ B₂ t.2) -
      (quadCoeff A₁ B₁ t.1 * quadCoeff A₂ B₂ t.2) * X) fun a ha => by
    have h1 := (commute_sum_smul_iff (M := M) (X := X)
      (fun t : Fin 3 × Fin 3 => a ^ (t.1 : ℕ) * (a ^ q) ^ (t.2 : ℕ))
      (fun t => quadCoeff A₁ B₁ t.1 * quadCoeff A₂ B₂ t.2)).1 (by rw [← pair_expand]; exact h a ha)
    rw [← h1]
    refine Finset.sum_congr rfl fun t _ => ?_
    rw [hn, pow_add, pow_mul]
  have e : ∀ s t, X * (quadCoeff A₁ B₁ s * quadCoeff A₂ B₂ t) =
      (quadCoeff A₁ B₁ s * quadCoeff A₂ B₂ t) * X := fun s t => sub_eq_zero.1 (key (s, t))
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (by simpa [quadCoeff] using e 1 0 : X * A₁ = A₁ * X)
  · exact (by simpa [quadCoeff] using e 2 0 : X * B₁ = B₁ * X)
  · exact (by simpa [quadCoeff] using e 0 1 : X * A₂ = A₂ * X)
  · exact (by simpa [quadCoeff] using e 0 2 : X * B₂ = B₂ * X)

end Pair

section Toral

variable {τ : Tag} {K : Type} [Field K]

theorem mem_torusGroup_of_commute_subsystemGroup {S : Set (Fin τ.rank)} {h z : ModGL τ K}
    (hh : h ∈ torusGroup τ K) (hz : z ∈ subsystemGroup τ K S)
    (hc : ∀ x ∈ subsystemGroup τ K S, h * z * x = x * (h * z)) : h * z ∈ torusGroup τ K := by
  obtain ⟨v, hv, hzv⟩ := mem_subsystemCells.1 (subsystemGroup_subset_subsystemCells hz)
  rw [subsystemCell_eq_mul hv] at hzv
  obtain ⟨_, ⟨b, hb, _, rfl, rfl⟩, u, hu, hbu⟩ := hzv
  beta_reduce at hbu
  have hv1 : v = 1 := by
    by_contra hne
    obtain ⟨i, hi⟩ := (weyl_exchange_condition τ).2.2.2 v hne
    have hiS : i ∈ S := by
      by_contra hiS
      have h1 := (IsRoot.height_neg_iff hi.1).1 hi.2 i
      rw [smul_apply_of_mem_parabolicWeylGroup hv _ hiS, Pi.single_eq_same] at h1
      omega
    have hI : (Pi.single i 1 : Fin τ.rank → ℤ) ∈ inversionSet v :=
      ⟨isRoot_single τ i, by rw [height_single]; exact one_pos, hi⟩
    have hx : xUnit τ K i 1 ∈ rootSpan τ K (inversionSet v) := by
      rw [← pinnedX_single]
      exact pinnedX_mem_rootSpan hI 1
    have hconj := conj_pinnedX_of_mem_torusGroup (inv_mem hh) (isRoot_single τ i) 1
    rw [inv_inv, pinnedX_single, pinnedX_single] at hconj
    set x' := xUnit τ K i (torusRootChar h⁻¹ (Pi.single i 1) * 1) with hx'def
    have hcz := hc _ (xUnit_mem_subsystemGroup hiS 1)
    have hzx : z * xUnit τ K i 1 = x' * z := by
      rw [← hconj]
      calc z * xUnit τ K i 1 = h⁻¹ * (h * z * xUnit τ K i 1) := by group
        _ = h⁻¹ * (xUnit τ K i 1 * (h * z)) := by rw [hcz]
        _ = h⁻¹ * xUnit τ K i 1 * h * z := by group
    rw [← hbu] at hzx
    have h1 := (bijOn_subsystemCell (K := K) hv).injOn (x₁ := (x' * b, u))
      (x₂ := (b, u * xUnit τ K i 1)) ⟨mul_mem (xUnit_mem_subsystemBorel hiS _) hb, hu⟩
      ⟨hb, mul_mem hu hx⟩ (by
        simp only [mul_assoc] at hzx ⊢
        exact hzx.symm)
    have h2 : xUnit τ K i 1 = 1 := by
      have h3 := (Prod.ext_iff.1 h1).2
      simpa using h3
    have h4 : pinnedX τ K (Pi.single i 1) 1 = pinnedX τ K (Pi.single i 1) 0 := by
      rw [pinnedX_single, pinnedX_zero, h2]
    exact one_ne_zero (pinnedX_injective τ K _ h4)
  subst hv1
  have hu1 : u = 1 := by
    rw [inversionSet_one] at hu
    simpa [rootSpan] using hu
  have hzB : z ∈ subsystemBorel τ K S := by
    rw [← hbu, hu1, canonicalRep_one, mul_one, mul_one]
    exact hb
  rw [← SetLike.mem_coe, coe_subsystemBorel] at hzB
  obtain ⟨t, ht, w', hw', htw⟩ := hzB
  obtain ⟨wS, ⟨hwS, hwSΦ⟩, -⟩ := (parabolic_Weyl_coordinate_stabilizer τ S).2.2.2
  set n := canonicalRep (coxeterSystem τ) K wS
  have hht : h * t ∈ torusGroup τ K := mul_mem hh (subsystemTorus_le_torusGroup ht)
  have hconj : n * (h * z) * n⁻¹ = h * z := by
    rw [← hc n (canonicalRep_mem_subsystemGroup hwS), mul_inv_cancel_right]
  have hnt : n * (h * t) * n⁻¹ ∈ torusGroup τ K := by
    have hN := mem_normalizer_torusGroup_of_mem_monomialSubgroup
      (canonicalRep_mem_monomialSubgroup K wS)
    exact (Subgroup.mem_normalizer_iff.1 hN _).1 hht
  have hnw : n * w' * n⁻¹ ∈ negUnipotent τ K := by
    have h1 := canonicalRep_conj_mem_rootSpan (w := wS) (S := parabolicPosRoots τ S)
      (fun α hα => hα.2.1) hw'
    rw [hwSΦ] at h1
    refine rootSpan_le_negUnipotent ?_ h1
    rintro _ ⟨α, hα, rfl⟩
    exact ⟨IsRoot.neg hα.2.1, by rw [height_neg]; linarith [hα.2.2]⟩
  have hhz : h * z = h * t * w' := by rw [← htw, mul_assoc]
  have hmem : (n * (h * t) * n⁻¹)⁻¹ * (h * z) ∈ borelGroup τ K ⊓ negUnipotent τ K := by
    refine Subgroup.mem_inf.2 ⟨mul_mem (torusGroup_le_borelGroup (inv_mem hnt)) ?_, ?_⟩
    · rw [hhz]
      exact mul_mem (torusGroup_le_borelGroup hht)
        (Subgroup.mem_sup_right (parabolicLeviUnipotent_le_posUnipotent S hw'))
    · have e : n * (h * z) * n⁻¹ = n * (h * t) * n⁻¹ * (n * w' * n⁻¹) := by
        rw [hhz]
        group
      rw [← hconj, e, inv_mul_cancel_left]
      exact hnw
  rw [borelGroup_inf_negUnipotent, Subgroup.mem_bot] at hmem
  rw [← inv_mul_eq_one.1 hmem]
  exact hnt

theorem rootSpan_le_centralizer {S : Set (Fin τ.rank → ℤ)} {g : ModGL τ K}
    (h : ∀ α ∈ S, ∀ c : K, pinnedX τ K α c * g = g * pinnedX τ K α c) :
    rootSpan τ K S ≤ Subgroup.centralizer {g} := by
  refine iSup₂_le fun α hα => (Subgroup.closure_le _).2 ?_
  rintro _ ⟨c, rfl⟩
  rw [SetLike.mem_coe, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  exact h α hα c

end Toral

theorem GenFixedRootDatum.exists_finset_orbitField {τ : Tag} {p₀ : ℕ}
    [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k] {M : Type} [CommGroup M]
    (D : GenFixedRootDatum τ p₀ k M) {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) :
    ∃ F : Finset k, F.card = D.q ^ GenFixedRootDatum.orbitCard O ∧
      ∀ a, a ∈ F ↔ a ∈ D.orbitField O := by
  have h := D.card_orbitField hO
  have hpos : 0 < D.q ^ GenFixedRootDatum.orbitCard O :=
    pow_pos (pow_pos (Fact.out : p₀.Prime).pos _) _
  have hfin : ((D.orbitField O : Subfield k) : Set k).Finite := by
    have : Finite (D.orbitField O) := Nat.finite_of_card_ne_zero (by rw [h]; exact hpos.ne')
    exact Set.toFinite _
  refine ⟨hfin.toFinset, ?_, fun a => hfin.mem_toFinset⟩
  rw [← Nat.card_eq_card_finite_toFinset hfin]
  exact h

namespace E6EvenFixedRootDatum

variable {Ω : Type} [Field Ω] [CharP Ω 2] [IsAlgClosed Ω] (D : E6EvenFixedRootDatum Ω)

theorem rootGroup_eq_subsystemGroup : D.rootGroup = subsystemGroup Tag.E6 Ω D.support := by
  rw [rootGroup, D.Ξ_eq_parabolicRoots, subsystemGroup_eq_rootSpan]

theorem map_uSL_frobenius (O : Set (Fin Tag.E6.rank → ℤ)) (k : ℕ) (a : D.orbitField O) :
    Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 (D.f * k))
        (Matrix.SpecialLinearGroup.map (D.orbitField O).subtype (uSL a)) =
      uSL ((a : Ω) ^ D.q ^ k) := by
  rw [map_uSL, map_uSL, iterateFrobenius_def, pow_mul]
  rfl

theorem map_vSL_frobenius (O : Set (Fin Tag.E6.rank → ℤ)) (k : ℕ) (a : D.orbitField O) :
    Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 (D.f * k))
        (Matrix.SpecialLinearGroup.map (D.orbitField O).subtype (vSL a)) =
      vSL ((a : Ω) ^ D.q ^ k) := by
  rw [map_vSL, map_vSL, iterateFrobenius_def, pow_mul]
  rfl

theorem orbitX_eq_prod {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits) (a : D.orbitField O) :
    D.orbitX O a = ((List.range (orbitCard O)).map fun k =>
      pinnedX Tag.E6 Ω (D.δ^[k] (orbitRoot O)) ((a : Ω) ^ D.q ^ k)).prod := by
  rw [orbitX, orbitMap]
  congr 1
  refine List.map_congr_left fun k _ => ?_
  have hr : IsRoot Tag.E6 (D.δ^[k] (orbitRoot O)) := by
    rcases D.iterate_δ k (orbitRoot O) with e | e <;> rw [e]
    · exact D.isRoot_of_mem_Ξ (D.mem_Ξ_of_mem_orbits hO (D.orbitRoot_mem hO))
    · exact D.isRoot_δ (D.isRoot_of_mem_Ξ (D.mem_Ξ_of_mem_orbits hO (D.orbitRoot_mem hO)))
  rw [D.map_uSL_frobenius, CFSG.RankThree.Chevalley.rootSL2_uSL_of_charTwo hr]

theorem orbitY_eq_prod {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits) (a : D.orbitField O) :
    D.orbitY O a = ((List.range (orbitCard O)).map fun k =>
      pinnedX Tag.E6 Ω (-D.δ^[k] (orbitRoot O)) ((a : Ω) ^ D.q ^ k)).prod := by
  rw [orbitY, orbitMap]
  congr 1
  refine List.map_congr_left fun k _ => ?_
  have hr : IsRoot Tag.E6 (D.δ^[k] (orbitRoot O)) := by
    rcases D.iterate_δ k (orbitRoot O) with e | e <;> rw [e]
    · exact D.isRoot_of_mem_Ξ (D.mem_Ξ_of_mem_orbits hO (D.orbitRoot_mem hO))
    · exact D.isRoot_δ (D.isRoot_of_mem_Ξ (D.mem_Ξ_of_mem_orbits hO (D.orbitRoot_mem hO)))
  rw [D.map_vSL_frobenius, CFSG.RankThree.Chevalley.rootSL2_vSL_of_charTwo hr]

theorem exists_finset_orbitField {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits) :
    ∃ F : Finset Ω, F.card = D.q ^ orbitCard O ∧ ∀ a, a ∈ F ↔ a ∈ D.orbitField O :=
  D.gen.exists_finset_orbitField (D.mem_gen_orbits.2 hO)

theorem four_le_q : 4 ≤ D.q :=
  calc 4 = 2 ^ 2 := by norm_num
    _ ≤ 2 ^ D.f := Nat.pow_le_pow_right (by norm_num) D.two_le_f

theorem commute_xOp_yOp_of_mem_e6Commutant {X : Module.End Ω (RootModule Tag.E6 Ω)}
    (hX : X ∈ e6Commutant (D.orbitGroup : Set (ModGL Tag.E6 Ω))) {j : Fin Tag.E6.rank}
    (hj : j ∈ D.support) (c : Ω) :
    Commute X (xOp Tag.E6 Ω j c) ∧ Commute X (yOp Tag.E6 Ω j c) := by
  set O := D.simpleOrbit j with hOdef
  have hO : O ∈ D.orbits := ⟨j, hj, rfl⟩
  have hα₀ := D.orbitRoot_mem hO
  have hOα := D.eq_pair_of_mem_orbits hO hα₀
  set α₀ := orbitRoot O with hα₀def
  have hjO : (Pi.single j 1 : Fin Tag.E6.rank → ℤ) ∈ O := ⟨0, rfl⟩
  set i := orbitIndex O with hidef
  have hα₀i : α₀ = Pi.single i 1 := rfl
  have hiS : i ∈ D.support := by
    rw [mem_support_iff, ← hα₀i]
    exact D.mem_Ξ_of_mem_orbits hO hα₀
  have hδα₀ : D.δ α₀ = Pi.single (e6QpPerm D.qpIndex i) 1 := by rw [hα₀i, D.δ_single hiS]
  have hX' : ∀ a : D.orbitField O, Commute X (D.orbitX O a : Module.End Ω (RootModule Tag.E6 Ω)) ∧
      Commute X (D.orbitY O a : Module.End Ω (RootModule Tag.E6 Ω)) := fun a =>
    ⟨hX _ (D.orbitX_mem_orbitGroup hO a), hX _ (D.orbitY_mem_orbitGroup hO a)⟩
  obtain ⟨F, hFcard, hF⟩ := D.exists_finset_orbitField hO
  have hq := D.four_le_q
  by_cases hfix : D.δ α₀ = α₀
  ·
    have h1 : orbitCard O = 1 := by
      rw [orbitCard, hOα, hfix, Set.pair_eq_singleton, Set.ncard_singleton]
    have hji : j = i := by
      rw [hOα, hfix, Set.pair_eq_singleton, Set.mem_singleton_iff, hα₀i] at hjO
      exact single_one_inj hjO
    have hXO : ∀ a : D.orbitField O, D.orbitX O a = xUnit Tag.E6 Ω i a := fun a => by
      rw [D.orbitX_eq_prod hO, h1, List.range_one, List.map_singleton, List.prod_singleton,
        Function.iterate_zero, id, pow_zero, pow_one, ← hα₀def, hα₀i, pinnedX_single]
    have hYO : ∀ a : D.orbitField O, D.orbitY O a = yUnit Tag.E6 Ω i a := fun a => by
      rw [D.orbitY_eq_prod hO, h1, List.range_one, List.map_singleton, List.prod_singleton,
        Function.iterate_zero, id, pow_zero, pow_one, ← hα₀def, hα₀i, pinnedX_neg_single]
    have hF3 : 3 ≤ F.card := by rw [hFcard, h1, pow_one]; omega
    rw [hji]
    refine ⟨commute_xOp_of_three_le_card hF3 (fun a ha => ?_) c,
      commute_yOp_of_three_le_card hF3 (fun a ha => ?_) c⟩
    · have := (hX' ⟨a, (hF a).1 ha⟩).1
      rwa [hXO, coe_xUnit] at this
    · have := (hX' ⟨a, (hF a).1 ha⟩).2
      rwa [hYO, coe_yUnit] at this
  ·
    have hne : α₀ ≠ D.δ α₀ := fun e => hfix e.symm
    have h2 : orbitCard O = 2 := by
      rw [orbitCard, hOα]
      exact Set.ncard_pair hne
    set i' := e6QpPerm D.qpIndex i
    have hXO : ∀ a : D.orbitField O, (D.orbitX O a : Module.End Ω (RootModule Tag.E6 Ω)) =
        xOp Tag.E6 Ω i a * xOp Tag.E6 Ω i' ((a : Ω) ^ D.q) := fun a => by
      rw [D.orbitX_eq_prod hO, h2, show List.range 2 = [0, 1] from rfl]
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
        Function.iterate_zero, id, Function.iterate_one, pow_zero, pow_one]
      rw [← hα₀def, hδα₀, hα₀i, pinnedX_single, pinnedX_single, Units.val_mul, coe_xUnit,
        coe_xUnit]
    have hYO : ∀ a : D.orbitField O, (D.orbitY O a : Module.End Ω (RootModule Tag.E6 Ω)) =
        yOp Tag.E6 Ω i a * yOp Tag.E6 Ω i' ((a : Ω) ^ D.q) := fun a => by
      rw [D.orbitY_eq_prod hO, h2, show List.range 2 = [0, 1] from rfl]
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
        Function.iterate_zero, id, Function.iterate_one, pow_zero, pow_one]
      rw [← hα₀def, hδα₀, hα₀i, pinnedX_neg_single, pinnedX_neg_single, Units.val_mul,
        coe_yUnit, coe_yUnit]
    have hFc : F.card = D.q ^ 2 := by rw [hFcard, h2]
    obtain ⟨hA₁, hB₁, hA₂, hB₂⟩ := commute_of_pair_card (by omega) hFc (X := X)
      (A₁ := xCoeff Tag.E6 Ω i 1) (B₁ := xCoeff Tag.E6 Ω i 2)
      (A₂ := xCoeff Tag.E6 Ω i' 1) (B₂ := xCoeff Tag.E6 Ω i' 2) fun a ha => by
        have := (hX' ⟨a, (hF a).1 ha⟩).1
        rwa [hXO, xOp_E6_eq, xOp_E6_eq] at this
    obtain ⟨hC₁, hD₁, hC₂, hD₂⟩ := commute_of_pair_card (by omega) hFc (X := X)
      (A₁ := yCoeff Tag.E6 Ω i 1) (B₁ := yCoeff Tag.E6 Ω i 2)
      (A₂ := yCoeff Tag.E6 Ω i' 1) (B₂ := yCoeff Tag.E6 Ω i' 2) fun a ha => by
        have := (hX' ⟨a, (hF a).1 ha⟩).2
        rwa [hYO, yOp_E6_eq, yOp_E6_eq] at this
    have hji : j = i ∨ j = i' := by
      rw [hOα, hδα₀, hα₀i] at hjO
      rcases hjO with e | e
      · exact Or.inl (single_one_inj e)
      · exact Or.inr (single_one_inj e)
    rcases hji with e | e <;> rw [e]
    · rw [xOp_E6_eq, yOp_E6_eq]
      exact ⟨commute_one_add_of_commute hA₁ hB₁ c, commute_one_add_of_commute hC₁ hD₁ c⟩
    · rw [xOp_E6_eq, yOp_E6_eq]
      exact ⟨commute_one_add_of_commute hA₂ hB₂ c, commute_one_add_of_commute hC₂ hD₂ c⟩

theorem e6Commutant_orbitGroup :
    e6Commutant (D.orbitGroup : Set (ModGL Tag.E6 Ω)) =
      e6Commutant (D.rootGroup : Set (ModGL Tag.E6 Ω)) := by
  refine Set.Subset.antisymm (fun X hX => ?_) (e6Commutant_anti D.orbitGroup_le_rootGroup)
  rw [D.rootGroup_eq_subsystemGroup]
  exact mem_e6Commutant_subsystemGroup
    (fun j hj c => (D.commute_xOp_yOp_of_mem_e6Commutant hX hj c).1)
    (fun j hj c => (D.commute_xOp_yOp_of_mem_e6Commutant hX hj c).2)

end E6EvenFixedRootDatum

end CFSG.RankThree.Lattice
