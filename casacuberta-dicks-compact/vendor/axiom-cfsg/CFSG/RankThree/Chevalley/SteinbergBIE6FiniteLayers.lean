/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/SteinbergBIE6FiniteLayers.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.C2E6MinusSixDefs
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatDefs
public import CFSG.LieType.Chevalley.C2E6UnitaryFourCompound
public import CFSG.LieType.Chevalley.C2E6UnitaryFourDefs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.EvenTrialityTorusCoordinates
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.TrialityAllCharTorusCoordinates
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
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
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LinearAlgebra.LinearGroups.Elementary
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.FixedCentralPreimage
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.BasicFacts
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Chevalley.SteinbergBID4Restrict
public import CFSG.RankThree.Chevalley.SteinbergBID4TrialityDescent
public import CFSG.RankThree.Chevalley.SteinbergBIE6A2Cert
public import CFSG.RankThree.Chevalley.SteinbergBIE6A2Layers
public import CFSG.RankThree.Chevalley.SteinbergBIE6Commutant
public import CFSG.RankThree.Chevalley.SteinbergBIE6D4Layers
public import CFSG.RankThree.Classical2.SLnSemilinearRigidity
public import CFSG.RankThree.E6.NativeTwoA2
public import CFSG.RankThree.E6.RootLatticeTools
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
public import CFSG.Timmesfeld.Orders.ExceptionalTwistedWeyl
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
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
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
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
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.RankThree.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.RankThree.E6 CFSG.RankThree.Classical2
  Matrix
open scoped MatrixGroups Pointwise

variable (Ω : Type) [Field Ω]

@[expose] def a2Inv₁ : SL(3, Ω) →* ModGL Tag.E6 Ω :=
  (subsystemGroup Tag.E6 Ω support13).subtype.comp (a2Equiv₁ Ω).symm.toMonoidHom

@[expose] def a2Inv₂ : SL(3, Ω) →* ModGL Tag.E6 Ω :=
  (subsystemGroup Tag.E6 Ω support56).subtype.comp (a2Equiv₂ Ω).symm.toMonoidHom

variable {Ω}

theorem a2Inv₁_eq_iff {X : SL(3, Ω)} {g : ModGL Tag.E6 Ω}
    (hg : g ∈ subsystemGroup Tag.E6 Ω support13) :
    a2Inv₁ Ω X = g ↔ (X : Matrix (Fin 3) (Fin 3) Ω) = a2Mat₁ g := by
  constructor
  · rintro rfl
    change _ = a2Mat₁ (((a2Equiv₁ Ω).symm X : subsystemGroup Tag.E6 Ω support13) : ModGL Tag.E6 Ω)
    rw [← coe_a2Rep₁]
    exact congrArg Subtype.val ((a2Equiv₁ Ω).apply_symm_apply X).symm
  · intro h
    have e : (a2Equiv₁ Ω).symm X = ⟨g, hg⟩ := by
      rw [MulEquiv.symm_apply_eq]
      exact Subtype.ext h
    change (((a2Equiv₁ Ω).symm X : subsystemGroup Tag.E6 Ω support13) : ModGL Tag.E6 Ω) = g
    rw [e]

theorem a2Inv₂_eq_iff {X : SL(3, Ω)} {g : ModGL Tag.E6 Ω}
    (hg : g ∈ subsystemGroup Tag.E6 Ω support56) :
    a2Inv₂ Ω X = g ↔ (X : Matrix (Fin 3) (Fin 3) Ω) = a2Mat₂ g := by
  constructor
  · rintro rfl
    change _ = a2Mat₂ (((a2Equiv₂ Ω).symm X : subsystemGroup Tag.E6 Ω support56) : ModGL Tag.E6 Ω)
    rw [← coe_a2Rep₂]
    exact congrArg Subtype.val ((a2Equiv₂ Ω).apply_symm_apply X).symm
  · intro h
    have e : (a2Equiv₂ Ω).symm X = ⟨g, hg⟩ := by
      rw [MulEquiv.symm_apply_eq]
      exact Subtype.ext h
    change (((a2Equiv₂ Ω).symm X : subsystemGroup Tag.E6 Ω support56) : ModGL Tag.E6 Ω) = g
    rw [e]

theorem coe_transvection {a b : Fin 3} (hab : a ≠ b) (t : Ω) :
    ((SpecialLinearGroup.transvection hab t : SL(3, Ω)) : Matrix (Fin 3) (Fin 3) Ω) =
      1 + single a b t :=
  rfl

theorem range_a2Inv₁ : (a2Inv₁ Ω).range = subsystemGroup Tag.E6 Ω support13 := by
  ext g
  constructor
  · rintro ⟨X, rfl⟩
    exact ((a2Equiv₁ Ω).symm X).2
  · intro hg
    exact ⟨a2Equiv₁ Ω ⟨g, hg⟩, by
      change (((a2Equiv₁ Ω).symm (a2Equiv₁ Ω ⟨g, hg⟩) : subsystemGroup Tag.E6 Ω support13) :
        ModGL Tag.E6 Ω) = g
      rw [MulEquiv.symm_apply_apply]⟩

theorem range_a2Inv₂ : (a2Inv₂ Ω).range = subsystemGroup Tag.E6 Ω support56 := by
  ext g
  constructor
  · rintro ⟨X, rfl⟩
    exact ((a2Equiv₂ Ω).symm X).2
  · intro hg
    exact ⟨a2Equiv₂ Ω ⟨g, hg⟩, by
      change (((a2Equiv₂ Ω).symm (a2Equiv₂ Ω ⟨g, hg⟩) : subsystemGroup Tag.E6 Ω support56) :
        ModGL Tag.E6 Ω) = g
      rw [MulEquiv.symm_apply_apply]⟩

theorem isA2Layer_a2Inv₁ : IsA2Layer (a2Inv₁ Ω) support13 (e6Index 0) (e6Index 2) where
  injective := Subtype.val_injective.comp (a2Equiv₁ Ω).symm.injective
  range_eq := range_a2Inv₁
  mem_iff := mem_support13
  x_i t := (a2Inv₁_eq_iff (xUnit_mem_subsystemGroup e6Index_0_mem_support13 t)).2
    (by rw [coe_transvection, a2Mat₁_x1])
  x_j t := (a2Inv₁_eq_iff (xUnit_mem_subsystemGroup e6Index_2_mem_support13 t)).2
    (by rw [coe_transvection, a2Mat₁_x3])
  y_i t := (a2Inv₁_eq_iff (yUnit_mem_subsystemGroup e6Index_0_mem_support13 t)).2
    (by rw [coe_transvection, a2Mat₁_y1])
  y_j t := (a2Inv₁_eq_iff (yUnit_mem_subsystemGroup e6Index_2_mem_support13 t)).2
    (by rw [coe_transvection, a2Mat₁_y3])

theorem isA2Layer_a2Inv₂ : IsA2Layer (a2Inv₂ Ω) support56 (e6Index 4) (e6Index 5) where
  injective := Subtype.val_injective.comp (a2Equiv₂ Ω).symm.injective
  range_eq := range_a2Inv₂
  mem_iff := mem_support56
  x_i t := (a2Inv₂_eq_iff (xUnit_mem_subsystemGroup e6Index_4_mem_support56 t)).2
    (by rw [coe_transvection, a2Mat₂_x5])
  x_j t := (a2Inv₂_eq_iff (xUnit_mem_subsystemGroup e6Index_5_mem_support56 t)).2
    (by rw [coe_transvection, a2Mat₂_x6])
  y_i t := (a2Inv₂_eq_iff (yUnit_mem_subsystemGroup e6Index_4_mem_support56 t)).2
    (by rw [coe_transvection, a2Mat₂_y5])
  y_j t := (a2Inv₂_eq_iff (yUnit_mem_subsystemGroup e6Index_5_mem_support56 t)).2
    (by rw [coe_transvection, a2Mat₂_y6])

theorem a2CertOK_13 : a2CertOK (e6Index 0 : Fin Tag.E6.rank) (e6Index 2 : Fin Tag.E6.rank) = true :=
  a2CertOK_02

theorem a2CertOK_56 : a2CertOK (e6Index 4 : Fin Tag.E6.rank) (e6Index 5 : Fin Tag.E6.rank) = true :=
  a2CertOK_45

@[expose] def twoA2SplitLayer {k : Type} [Field k] (ι : k →+* Ω) : Subgroup (ModGL Tag.E6 Ω) :=
  ((twoA2Mul Ω).comp ((SpecialLinearGroup.map ι).prodMap (SpecialLinearGroup.map ι))).range

@[expose] def twoA2UnitaryLayer (q : ℕ) (A₁ A₂ : GL (Fin 3) Ω) : Set (ModGL Tag.E6 Ω) :=
  twoA2Mul Ω '' {XY | SpecialLinearGroup.toGL XY.1 ∈ (fun Y => A₁ * Y * A₁⁻¹) '' unitarySet q 3 ∧
    SpecialLinearGroup.toGL XY.2 ∈ (fun Y => A₂ * Y * A₂⁻¹) '' unitarySet q 3}

theorem twoA2Mul_eq (X Y : SL(3, Ω)) : twoA2Mul Ω (X, Y) = a2Inv₁ Ω X * a2Inv₂ Ω Y :=
  twoA2Mul_apply X Y

theorem twoA2SplitLayer_eq {k : Type} [Field k] (ι : k →+* Ω) :
    (twoA2SplitLayer ι : Set (ModGL Tag.E6 Ω)) =
      (splitLayer (a2Inv₁ Ω) ι : Set (ModGL Tag.E6 Ω)) * splitLayer (a2Inv₂ Ω) ι := by
  ext g
  constructor
  · rintro ⟨⟨A, B⟩, rfl⟩
    exact ⟨_, ⟨A, rfl⟩, _, ⟨B, rfl⟩, (twoA2Mul_eq _ _).symm⟩
  · rintro ⟨_, ⟨A, rfl⟩, _, ⟨B, rfl⟩, rfl⟩
    exact ⟨(A, B), twoA2Mul_eq _ _⟩

theorem twoA2UnitaryLayer_eq (q : ℕ) (A₁ A₂ : GL (Fin 3) Ω) :
    twoA2UnitaryLayer q A₁ A₂ = unitaryLayer (a2Inv₁ Ω) q A₁ * unitaryLayer (a2Inv₂ Ω) q A₂ := by
  ext g
  constructor
  · rintro ⟨⟨X, Y⟩, ⟨hX, hY⟩, rfl⟩
    exact ⟨_, ⟨X, hX, rfl⟩, _, ⟨Y, hY, rfl⟩, (twoA2Mul_eq _ _).symm⟩
  · rintro ⟨_, ⟨X, hX, rfl⟩, _, ⟨Y, hY, rfl⟩, rfl⟩
    exact ⟨(X, Y), ⟨hX, hY⟩, twoA2Mul_eq _ _⟩

theorem range_twoA2Mul_eq :
    Set.range (twoA2Mul Ω) = (subsystemGroup Tag.E6 Ω support13 : Set (ModGL Tag.E6 Ω)) *
      (subsystemGroup Tag.E6 Ω support56 : Set (ModGL Tag.E6 Ω)) :=
  range_twoA2Mul

theorem one_mem_unitarySet {q : ℕ} (hq : 1 ≤ q) : (1 : GL (Fin 3) Ω) ∈ unitarySet q 3 := by
  have h0 : (0 : Ω) ^ q ^ 2 = 0 := zero_pow (by positivity)
  refine ⟨fun i j => ?_, by simp, ?_⟩
  · rw [Units.val_one, Matrix.one_apply]
    split_ifs
    · exact one_pow _
    · exact h0
  · have h0' : (0 : Ω) ^ q = 0 := zero_pow (by omega)
    rw [Units.val_one]
    have : (1 : Matrix (Fin 3) (Fin 3) Ω).map (· ^ q) = 1 := by
      ext i j
      rw [Matrix.map_apply, Matrix.one_apply]
      split_ifs
      · exact one_pow _
      · exact h0'
    rw [this, Matrix.transpose_one, Matrix.one_mul]

theorem one_mem_unitaryLayer (ψ : SL(3, Ω) →* ModGL Tag.E6 Ω) {q : ℕ} (hq : 1 ≤ q)
    (A : GL (Fin 3) Ω) : (1 : ModGL Tag.E6 Ω) ∈ unitaryLayer ψ q A :=
  ⟨1, ⟨1, one_mem_unitarySet hq, by
    change A * 1 * A⁻¹ = SpecialLinearGroup.toGL 1
    rw [mul_one, mul_inv_cancel, map_one]⟩, map_one ψ⟩

theorem mul_one_mem_mul {S T : Set (ModGL Tag.E6 Ω)} (hT : 1 ∈ T) {g : ModGL Tag.E6 Ω}
    (hg : g ∈ S) : g ∈ S * T :=
  ⟨g, hg, 1, hT, mul_one g⟩

theorem injective_simpleRootSL2_map {k : Type} [Field k] (ι : k →+* Ω) (i : Fin Tag.E6.rank) :
    Function.Injective fun B : SL(2, k) =>
      simpleRootSL2 Tag.E6 Ω i (SpecialLinearGroup.map ι B) := by
  have hmap : Function.Injective (SpecialLinearGroup.map (n := Fin 2) ι) :=
    fun X Y hXY => Subtype.ext (Matrix.ext fun a b => ι.injective (congrFun (congrFun
      (congrArg Subtype.val hXY) a) b))
  exact (simpleRootSL2_injective_of_field Tag.E6 i).comp hmap

theorem E6_finite_A2_D4_layers_detect_full_module_commutants (ℓ d : ℕ) (hℓ : ℓ.Prime)
    (hd : 1 ≤ d) (k : Type) [Field k] (hk : Nat.card k = ℓ ^ d) (Ω : Type) [Field Ω]
    [Algebra k Ω] [IsAlgClosure k Ω] (Fr : Ω →+* Ω) (hFr : ∀ c, Fr c = c ^ (ℓ ^ d)) :
    IsA2Layer (a2Inv₁ Ω) support13 (e6Index 0) (e6Index 2) ∧
    IsA2Layer (a2Inv₂ Ω) support56 (e6Index 4) (e6Index 5) ∧
    e6Commutant (splitLayer (a2Inv₁ Ω) (algebraMap k Ω) : Set (ModGL Tag.E6 Ω)) =
      e6Commutant (subsystemGroup Tag.E6 Ω support13 : Set (ModGL Tag.E6 Ω)) ∧
    (3 ≤ ℓ ^ d → ∀ A : GL (Fin 3) Ω,
      e6Commutant (unitaryLayer (a2Inv₁ Ω) (ℓ ^ d) A) =
        e6Commutant (subsystemGroup Tag.E6 Ω support13 : Set (ModGL Tag.E6 Ω))) ∧
    (∀ e, e = 1 ∨ e = 2 →
      e6Commutant (d4Layer Fr e : Set (ModGL Tag.E6 Ω)) =
        e6Commutant (subsystemGroup Tag.E6 Ω d4Support : Set (ModGL Tag.E6 Ω))) ∧
    (∀ (P Q : Set (ModGL Tag.E6 Ω)) (m : ModGL Tag.E6 Ω), e6Commutant P = e6Commutant Q →
      e6Commutant ((fun g => m * g * m⁻¹) '' P) = e6Commutant ((fun g => m * g * m⁻¹) '' Q)) ∧
    (∀ m : ModGL Tag.E6 Ω,
      e6Commutant ((fun g => m * g * m⁻¹) '' (splitLayer (a2Inv₁ Ω) (algebraMap k Ω) :
          Set (ModGL Tag.E6 Ω))) =
        e6Commutant ((fun g => m * g * m⁻¹) ''
          (subsystemGroup Tag.E6 Ω support13 : Set (ModGL Tag.E6 Ω))) ∧
      (3 ≤ ℓ ^ d → ∀ A : GL (Fin 3) Ω,
        e6Commutant ((fun g => m * g * m⁻¹) '' unitaryLayer (a2Inv₁ Ω) (ℓ ^ d) A) =
          e6Commutant ((fun g => m * g * m⁻¹) ''
            (subsystemGroup Tag.E6 Ω support13 : Set (ModGL Tag.E6 Ω)))) ∧
      (∀ e, e = 1 ∨ e = 2 →
        e6Commutant ((fun g => m * g * m⁻¹) '' (d4Layer Fr e : Set (ModGL Tag.E6 Ω))) =
          e6Commutant ((fun g => m * g * m⁻¹) ''
            (subsystemGroup Tag.E6 Ω d4Support : Set (ModGL Tag.E6 Ω)))) ∧
      e6Commutant ((fun g => m * g * m⁻¹) '' (twoA2SplitLayer (algebraMap k Ω) :
          Set (ModGL Tag.E6 Ω))) =
        e6Commutant ((fun g => m * g * m⁻¹) '' Set.range (twoA2Mul Ω)) ∧
      (3 ≤ ℓ ^ d → ∀ A₁ A₂ : GL (Fin 3) Ω,
        e6Commutant ((fun g => m * g * m⁻¹) '' twoA2UnitaryLayer (ℓ ^ d) A₁ A₂) =
          e6Commutant ((fun g => m * g * m⁻¹) '' Set.range (twoA2Mul Ω)))) ∧
    e6Commutant (twoA2SplitLayer (algebraMap k Ω) : Set (ModGL Tag.E6 Ω)) =
      e6Commutant (Set.range (twoA2Mul Ω)) ∧
    (3 ≤ ℓ ^ d → ∀ A₁ A₂ : GL (Fin 3) Ω,
      e6Commutant (twoA2UnitaryLayer (ℓ ^ d) A₁ A₂) = e6Commutant (Set.range (twoA2Mul Ω))) ∧
    Function.Injective (fun B : SL(2, k) =>
      simpleRootSL2 Tag.E6 Ω (e6Index 0) (SpecialLinearGroup.map (algebraMap k Ω) B)) ∧
    Function.Injective (fun B : SL(2, k) =>
      simpleRootSL2 Tag.E6 Ω (d4Idx 2) (SpecialLinearGroup.map (algebraMap k Ω) B)) ∧
    (∀ B : SL(2, k), simpleRootSL2 Tag.E6 Ω (e6Index 0)
      (SpecialLinearGroup.map (algebraMap k Ω) B) ∈ splitLayer (a2Inv₁ Ω) (algebraMap k Ω)) ∧
    (3 ≤ ℓ ^ d → ∀ A : GL (Fin 3) Ω, ∃ g ∈ subsystemGroup Tag.E6 Ω support13, ∀ B : SL(2, k),
      g * simpleRootSL2 Tag.E6 Ω (e6Index 0) (SpecialLinearGroup.map (algebraMap k Ω) B) * g⁻¹ ∈
        unitaryLayer (a2Inv₁ Ω) (ℓ ^ d) A) ∧
    (∀ e, e = 1 ∨ e = 2 → ∀ B : SL(2, k), simpleRootSL2 Tag.E6 Ω (d4Idx 2)
      (SpecialLinearGroup.map (algebraMap k Ω) B) ∈ d4Layer Fr e) ∧
    (∀ B : SL(2, k), simpleRootSL2 Tag.E6 Ω (e6Index 0)
      (SpecialLinearGroup.map (algebraMap k Ω) B) ∈ twoA2SplitLayer (algebraMap k Ω)) ∧
    (3 ≤ ℓ ^ d → ∀ A₁ A₂ : GL (Fin 3) Ω, ∃ g ∈ Set.range (twoA2Mul Ω), ∀ B : SL(2, k),
      g * simpleRootSL2 Tag.E6 Ω (e6Index 0) (SpecialLinearGroup.map (algebraMap k Ω) B) * g⁻¹ ∈
        twoA2UnitaryLayer (ℓ ^ d) A₁ A₂) := by
  have : CharP k ℓ := CFSG.LocalAnalysis.ComponentInitial.finite_field_prime_power_characteristic
    hℓ hd hk
  have : CharP Ω ℓ := charP_of_card hℓ hd hk (algebraMap k Ω)
  have : IsAlgClosed Ω := IsAlgClosure.isAlgClosed k
  obtain ⟨_, hcard⟩ := fintype_card_of_natCard hℓ hk
  have h1 := isA2Layer_a2Inv₁ (Ω := Ω)
  have h2 := isA2Layer_a2Inv₂ (Ω := Ω)
  have hq1 : 1 ≤ ℓ ^ d := Nat.one_le_iff_ne_zero.2 (pow_ne_zero _ hℓ.ne_zero)
  have hsplit₁ := h1.e6Commutant_splitLayer a2CertOK_13 hℓ hd hk (algebraMap k Ω)
  have hsplit₂ := h2.e6Commutant_splitLayer a2CertOK_56 hℓ hd hk (algebraMap k Ω)
  have hunit₁ := fun hq A => h1.e6Commutant_unitaryLayer hℓ hd hk hq A
  have hunit₂ := fun hq A => h2.e6Commutant_unitaryLayer hℓ hd hk hq A
  have hD := fun e (he : e = 1 ∨ e = 2) => e6Commutant_d4Layer (Ω := Ω) hℓ hd hFr he
  have hι : ∀ b : k, algebraMap k Ω b ^ (ℓ ^ d) = algebraMap k Ω b := fun b => by
    rw [← map_pow, ← hcard, FiniteField.pow_card]
  have htwo : e6Commutant (twoA2SplitLayer (algebraMap k Ω) : Set (ModGL Tag.E6 Ω)) =
      e6Commutant (Set.range (twoA2Mul Ω)) := by
    rw [twoA2SplitLayer_eq, range_twoA2Mul_eq,
      e6Commutant_mul (one_mem (splitLayer (a2Inv₁ Ω) (algebraMap k Ω)))
        (one_mem (splitLayer (a2Inv₂ Ω) (algebraMap k Ω))),
      e6Commutant_mul (one_mem (subsystemGroup Tag.E6 Ω support13))
        (one_mem (subsystemGroup Tag.E6 Ω support56)), hsplit₁, hsplit₂]
  have htwoU : 3 ≤ ℓ ^ d → ∀ A₁ A₂ : GL (Fin 3) Ω,
      e6Commutant (twoA2UnitaryLayer (ℓ ^ d) A₁ A₂) = e6Commutant (Set.range (twoA2Mul Ω)) := by
    intro hq A₁ A₂
    rw [twoA2UnitaryLayer_eq, range_twoA2Mul_eq,
      e6Commutant_mul (one_mem_unitaryLayer _ hq1 A₁) (one_mem_unitaryLayer _ hq1 A₂),
      e6Commutant_mul (one_mem (subsystemGroup Tag.E6 Ω support13))
        (one_mem (subsystemGroup Tag.E6 Ω support56)), hunit₁ hq A₁, hunit₂ hq A₂]
  refine ⟨h1, h2, hsplit₁, hunit₁, hD, fun P Q m h => e6Commutant_conj_eq h m,
    fun m => ⟨e6Commutant_conj_eq hsplit₁ m, fun hq A => e6Commutant_conj_eq (hunit₁ hq A) m,
      fun e he => e6Commutant_conj_eq (hD e he) m, e6Commutant_conj_eq htwo m,
      fun hq A₁ A₂ => e6Commutant_conj_eq (htwoU hq A₁ A₂) m⟩, htwo, htwoU,
    injective_simpleRootSL2_map _ _, injective_simpleRootSL2_map _ _,
    h1.simpleRootSL2_mem_splitLayer _,
    fun _ A => h1.exists_conj_simpleRootSL2_mem_unitaryLayer hℓ hd hk A,
    fun e he B => simpleRootSL2_mem_d4Layer hFr he _ hι B, fun B => ?_, fun _ A₁ A₂ => ?_⟩
  · change _ ∈ (twoA2SplitLayer (algebraMap k Ω) : Set (ModGL Tag.E6 Ω))
    rw [twoA2SplitLayer_eq]
    exact mul_one_mem_mul (one_mem (splitLayer (a2Inv₂ Ω) (algebraMap k Ω)))
      (h1.simpleRootSL2_mem_splitLayer _ B)
  · obtain ⟨g, hg, hgB⟩ := h1.exists_conj_simpleRootSL2_mem_unitaryLayer hℓ hd hk A₁
    refine ⟨g, ?_, fun B => ?_⟩
    · rw [range_twoA2Mul_eq]
      exact mul_one_mem_mul (one_mem (subsystemGroup Tag.E6 Ω support56)) hg
    · rw [twoA2UnitaryLayer_eq]
      exact mul_one_mem_mul (one_mem_unitaryLayer _ hq1 A₂) (hgB B)

end CFSG.RankThree.Chevalley
