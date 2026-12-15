/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/SuzukiSubgroups/Subfield.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq
public import CFSG.Assembly.Defs
public import CFSG.Assembly.GL83LieDefs
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalGroups.UnitaryFlag.HyperbolicData
public import CFSG.Fischer.F4
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.CoprimeActionSupport.NormalSubgroupSylowJoin
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.SuzukiSubgroups.Facts
public import CFSG.LieType.SuzukiSubgroups.Generic
public import CFSG.LieType.Universal.Unitary.Comparison
public import CFSG.LocalAnalysis.ComponentInitial.FieldUnitaryNorm
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorSuzukiCommutant
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorSuzukiInvolutions
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorSuzukiOvoid
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.RankOneModelTransport
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverCentralizer
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverInvariants
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverRootData
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverTorus
public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.BrauerBlockLift
public import CFSG.LocalAnalysis.ZStar.BrauerCoefficientFormula
public import CFSG.LocalAnalysis.ZStar.BrauerPrincipal
public import CFSG.LocalAnalysis.ZStar.BrauerProjection
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.ClassProductValue
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.ComponentFourierSpectral
public import CFSG.LocalAnalysis.ZStar.ComponentIntegralLattice
public import CFSG.LocalAnalysis.ZStar.ComponentResidueFourier
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.ModularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.OddNormalBlock
public import CFSG.LocalAnalysis.ZStar.OddRootResidue
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCharacterStability
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockFourierStability
public import CFSG.LocalAnalysis.ZStar.PrincipalRegularPower
public import CFSG.LocalAnalysis.ZStar.RegularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.RegularIdempotent
public import CFSG.LocalAnalysis.ZStar.TwoAdicStepVII
public import CFSG.LocalAnalysis.ZStar.WedderburnCharacters
public import CFSG.Open.Catalog
public import CFSG.Open.FusionDefs
public import CFSG.Open.GLADefs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.Quasithin.Vol2.Ch11SecA02Arith
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.VendorCompat.Sz.CardIsSz
public import CFSG.VendorCompat.Sz.IsSz
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.ModEq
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
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Field.Instances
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
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Bipartite
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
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
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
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
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Bilinear
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Properties
public import Mathlib.LinearAlgebra.BilinearMap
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
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.IsDiag
public import Mathlib.LinearAlgebra.Matrix.Module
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
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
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
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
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
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.Finite
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeHom
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Measurability.Init
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.BilinearForm.Isometry
public import TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Bruhat
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical


public section

namespace CFSG.LieType.SuzukiSubgroups

open CFSG.Open Subgroup

variable {n : ℕ} {H : Type} [Group H] [Finite H]

omit [Finite H] in
private lemma isPGroup_centralizer_subgroup (hH : CFSG.Quasithin.IsSz n H)
    {U : Subgroup H} {z : H} (hzU : z ∈ U) (hz : orderOf z = 2) :
    IsPGroup 2 (Subgroup.centralizer ({⟨z, hzU⟩} : Set ↥U)) := by
  have hzUord : orderOf (U.subtype ⟨z, hzU⟩) = 2 := by
    simpa using hz
  have hC := isPGroup_centralizer_of_isSz (n := n) (H := H) hH hzUord
  have heq : Subgroup.centralizer ({⟨z, hzU⟩} : Set ↥U) =
      (Subgroup.centralizer ({(U.subtype ⟨z, hzU⟩)} : Set H)).subgroupOf U := by
    ext x
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, Subgroup.mem_subgroupOf,
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    constructor
    · intro hx
      simpa using congrArg U.subtype hx
    · intro hx
      exact U.subtype_injective (by simpa using hx)
  rw [heq]
  exact hC.comap_of_injective U.subtype U.subtype_injective

private lemma exists_central_involution_map_sylow
    {U : Subgroup H} {N : Subgroup ↥U} {a : ℕ} (ha : 1 ≤ a) (e : ↥N ≃* ↥(Sz a))
    (P : Sylow 2 ↥N) :
    let T : Subgroup ↥U := (P : Subgroup ↥N).map N.subtype
    Nat.card ((Subgroup.center T).map T.subtype) = 2 ^ (2 * a + 1) ∧
      ∃ z ∈ (Subgroup.center T).map T.subtype, z ≠ 1 ∧ orderOf z = 2 ∧
        T ≤ Subgroup.centralizer ({z} : Set ↥U) := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hNsz : CFSG.Quasithin.IsSz (2 * a + 1) ↥N := isSz_of_mulEquiv ha e
  let T : Subgroup ↥U := (P : Subgroup ↥N).map N.subtype
  have hB := fusionBenderBorel_of_isSz (n := 2 * a + 1) (H := ↥N) hNsz
  have hcenterP : Nat.card (Subgroup.center (P : Subgroup ↥N)) = 2 ^ (2 * a + 1) :=
    (hB P).2.2.2.1
  have hexpP : ∀ z ∈ Subgroup.center (P : Subgroup ↥N), z ^ 2 = 1 := (hB P).2.2.1
  let ePT : ↥(P : Subgroup ↥N) ≃* ↥T :=
    Subgroup.equivMapOfInjective (P : Subgroup ↥N) N.subtype N.subtype_injective
  have hcenterT : Nat.card (Subgroup.center T) = 2 ^ (2 * a + 1) := by
    calc Nat.card (Subgroup.center T)
        = Nat.card (Subgroup.center (P : Subgroup ↥N)) :=
          (Nat.card_congr (Subgroup.centerCongr ePT).toEquiv).symm
      _ = 2 ^ (2 * a + 1) := hcenterP
  have hZcard : Nat.card ((Subgroup.center T).map T.subtype) = 2 ^ (2 * a + 1) := by
    rw [Subgroup.card_map_of_injective T.subtype_injective]
    exact hcenterT
  have hq0gt : 1 < 2 ^ (2 * a + 1) := Nat.one_lt_pow (by omega) (by norm_num)
  have hcenterP_ne_bot : Subgroup.center (P : Subgroup ↥N) ≠ ⊥ :=
    (Subgroup.one_lt_card_iff_ne_bot _).mp (by rw [hcenterP]; exact hq0gt)
  obtain ⟨z0, hz0ne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hcenterP_ne_bot
  let zT : ↥T := ePT z0.1
  have hzTcenter : zT ∈ Subgroup.center T := (Subgroup.centerCongr ePT z0).2
  let z : ↥U := T.subtype zT
  have hzZ : z ∈ (Subgroup.center T).map T.subtype :=
    Subgroup.mem_map_of_mem T.subtype hzTcenter
  have hz1 : z ≠ 1 := by
    intro h
    have h1 : zT = 1 := T.subtype_injective (by simpa [z] using h)
    have h2 : (z0.1 : ↥(P : Subgroup ↥N)) = 1 := ePT.injective (by simpa [zT] using h1)
    exact hz0ne (Subtype.ext h2)
  have hz0sq : (z0.1 : ↥(P : Subgroup ↥N)) ^ 2 = 1 := hexpP z0.1 z0.2
  have hzT2 : zT ^ 2 = 1 := by
    rw [show zT = ePT z0.1 from rfl, ← map_pow, hz0sq, map_one]
  have hz2 : z ^ 2 = 1 := by
    rw [show z = T.subtype zT from rfl, ← map_pow, hzT2, map_one]
  have hzord : orderOf z = 2 := orderOf_eq_prime hz2 hz1
  have hTleC : T ≤ Subgroup.centralizer ({z} : Set ↥U) := by
    intro t ht
    have hcomm : (⟨t, ht⟩ : ↥T) * zT = zT * ⟨t, ht⟩ :=
      Subgroup.mem_center_iff.mp hzTcenter ⟨t, ht⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    simpa [z] using congrArg T.subtype hcomm
  exact ⟨hZcard, z, hzZ, hz1, hzord, hTleC⟩

private lemma centralizer_le_map_sylow_of_odd_index (hH : CFSG.Quasithin.IsSz n H)
    {U : Subgroup H} {N : Subgroup ↥U} (hNodd : Odd N.index) (P : Sylow 2 ↥N)
    {z : ↥U} (hzord : orderOf z = 2)
    (hTleC : (P : Subgroup ↥N).map N.subtype ≤ Subgroup.centralizer ({z} : Set ↥U)) :
    Subgroup.centralizer ({z} : Set ↥U) ≤ (P : Subgroup ↥N).map N.subtype := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let T : Subgroup ↥U := (P : Subgroup ↥N).map N.subtype
  have hTp : IsPGroup 2 T := P.isPGroup.map N.subtype
  have hTodd : Odd T.index := by
    rw [Subgroup.index_map_subtype (P : Subgroup ↥N)]
    exact (Nat.odd_iff.mpr (Nat.two_dvd_ne_zero.mp P.not_dvd_index)).mul hNodd
  let ST : Sylow 2 ↥U := hTp.toSylow hTodd.not_two_dvd_nat
  have hSTcoe : (ST : Subgroup ↥U) = T := IsPGroup.toSylow_coe _ _
  have hzHord : orderOf ((z : ↥U) : H) = 2 := by
    simpa using (orderOf_injective U.subtype U.subtype_injective z).trans hzord
  have hC2 : IsPGroup 2 (Subgroup.centralizer ({z} : Set ↥U)) :=
    isPGroup_centralizer_subgroup hH z.2 hzHord
  have h := ST.maximal_isPGroup.le_of_ge hC2 (by rwa [hSTcoe])
  rw [hSTcoe] at h
  exact h

private lemma card_normalizer_map_sylow
    (hH : CFSG.Quasithin.IsSz n H) {U : Subgroup H}
    {N : Subgroup ↥U} (hNodd : Odd N.index) {a : ℕ} (ha : 1 ≤ a)
    (e : ↥N ≃* ↥(Sz a)) (P : Sylow 2 ↥N) :
    Nat.card (Subgroup.normalizer (((P : Subgroup ↥N).map N.subtype : Subgroup ↥U) : Set ↥U))
        = (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1) ∧
      Subgroup.normalizer (((P : Subgroup ↥N).map N.subtype : Subgroup ↥U) : Set ↥U) ≤ N := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hNsz : CFSG.Quasithin.IsSz (2 * a + 1) ↥N := isSz_of_mulEquiv ha e
  let T : Subgroup ↥U := (P : Subgroup ↥N).map N.subtype
  let S : Subgroup ↥U := Subgroup.normalizer (T : Set ↥U)
  let Z : Subgroup ↥U := (Subgroup.center T).map T.subtype
  obtain ⟨hZcard, z, hzZ, hz1, hzord, hTleC⟩ :=
    exists_central_involution_map_sylow (a := a) ha e P
  have hTcard : Nat.card T = (2 ^ (2 * a + 1)) ^ 2 := by
    rw [Subgroup.card_map_of_injective N.subtype_injective]
    exact (fusionBenderBorel_of_isSz (n := 2 * a + 1) (H := ↥N) hNsz P).2.2.2.2
  have hCU := centralizer_le_map_sylow_of_odd_index hH hNodd P hzord hTleC
  have hSZ : S ≤ Subgroup.normalizer (Z : Set ↥U) :=
    CFSG.LieType.BorelTits.normalizer_le_normalizer_map_of_characteristic (Subgroup.center T)
  have hC : S ⊓ Subgroup.centralizer ({z} : Set ↥U) ≤ T :=
    inf_le_right.trans hCU
  have hCardS : Nat.card S ≤ Nat.card T * (Nat.card Z - 1) :=
    card_le_mul_card_sub_one hSZ hzZ hz1 hC
  have himage_le : (Subgroup.normalizer (P : Set ↥N)).map N.subtype ≤ S :=
    Subgroup.le_normalizer_map N.subtype
  have himage_card : Nat.card ((Subgroup.normalizer (P : Set ↥N)).map N.subtype) =
      (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1) := by
    rw [Subgroup.card_map_of_injective N.subtype_injective]
    exact card_normalizer_sylow_of_isSz (n := 2 * a + 1) (H := ↥N) hNsz P
  have hSleImage : Nat.card S ≤
      Nat.card ((Subgroup.normalizer (P : Set ↥N)).map N.subtype) := by
    calc Nat.card S ≤ Nat.card T * (Nat.card Z - 1) := hCardS
      _ = (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1) := by rw [hTcard, hZcard]
      _ = Nat.card ((Subgroup.normalizer (P : Set ↥N)).map N.subtype) := himage_card.symm
  have hEq : (Subgroup.normalizer (P : Set ↥N)).map N.subtype = S :=
    Subgroup.eq_of_le_of_card_ge himage_le hSleImage
  refine ⟨?_, ?_⟩
  · change Nat.card S = (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1)
    rw [← hEq]
    exact himage_card
  · change S ≤ N
    rw [← hEq]
    exact Subgroup.map_subtype_le _

private lemma eq_top_of_normal_sz
    (hH : CFSG.Quasithin.IsSz n H) {U : Subgroup H} {N : Subgroup ↥U} (hN : N.Normal)
    (hNodd : Odd N.index) {a : ℕ} (ha : 1 ≤ a) (e : ↥N ≃* ↥(Sz a)) : N = ⊤ := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let P : Sylow 2 ↥N := Sylow.nonempty.some
  have : Finite (Sylow 2 ↥N) := Sylow.finite_of_finiteIndex P
  obtain ⟨-, hSleN⟩ := card_normalizer_map_sylow hH hNodd ha e P
  have hfratt := Sylow.normalizer_sup_eq_top (p := 2) (N := N) P
  rw [sup_comm] at hfratt
  rw [sup_eq_left.mpr hSleN] at hfratt
  exact hfratt

omit [Finite H] in
private lemma isPGroup_odd_index_map {U : Subgroup H} {a : ℕ} {T S : Subgroup ↥U}
    (hTS : T ≤ S) (hTp : IsPGroup 2 T)
    (hTcard : Nat.card T = (2 ^ (2 * a + 1)) ^ 2)
    (hScard : Nat.card S = (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1)) :
    IsPGroup 2 ((T.map U.subtype).subgroupOf (S.map U.subtype)) ∧
      Odd ((T.map U.subtype).subgroupOf (S.map U.subtype)).index ∧
      Nat.card (T.map U.subtype) = (2 ^ (2 * a + 1)) ^ 2 ∧
      Nat.card (S.map U.subtype) =
        (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1) := by
  have hT1leR1 : T.map U.subtype ≤ S.map U.subtype := Subgroup.map_mono hTS
  have hT1card : Nat.card (T.map U.subtype) = (2 ^ (2 * a + 1)) ^ 2 := by
    rw [Subgroup.card_map_of_injective U.subtype_injective, hTcard]
  have hR1card : Nat.card (S.map U.subtype) =
      (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1) := by
    rw [Subgroup.card_map_of_injective U.subtype_injective, hScard]
  have hT1p : IsPGroup 2 (T.map U.subtype) := hTp.map U.subtype
  have hrel := Subgroup.relIndex_mul_card (H := T.map U.subtype) (K := S.map U.subtype)
  rw [inf_eq_left.mpr hT1leR1, hT1card, hR1card] at hrel
  have hT1rel : (T.map U.subtype).relIndex (S.map U.subtype) = 2 ^ (2 * a + 1) - 1 := by
    apply Nat.mul_right_cancel (show 0 < (2 ^ (2 * a + 1)) ^ 2 by positivity)
    rw [hrel, mul_comm ((2 ^ (2 * a + 1)) ^ 2) (2 ^ (2 * a + 1) - 1)]
  refine ⟨?_, ?_, hT1card, hR1card⟩
  · exact hT1p.comap_of_injective (S.map U.subtype).subtype
      (S.map U.subtype).subtype_injective
  · change Odd ((T.map U.subtype).relIndex (S.map U.subtype))
    rw [hT1rel]
    exact Nat.Even.sub_odd Nat.one_le_two_pow (Nat.even_pow.2 ⟨even_two, by omega⟩) odd_one

private lemma inf_eq_of_isPGroup_of_odd_index {G : Type} [Group G] [Finite G]
    {T R Q : Subgroup G} (hTR : T ≤ R) (hTQ : T ≤ Q)
    (hT2 : IsPGroup 2 (T.subgroupOf R)) (hTodd : Odd (T.subgroupOf R).index)
    (hQ2 : IsPGroup 2 Q) : R ⊓ Q = T := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hS2 : IsPGroup 2 ((R ⊓ Q).subgroupOf R) :=
    (hQ2.to_le inf_le_right).comap_of_injective R.subtype R.subtype_injective
  let TS : Sylow 2 R := hT2.toSylow hTodd.not_two_dvd_nat
  have hle : (TS : Subgroup R) ≤ (R ⊓ Q).subgroupOf R := by
    intro x hx
    change (x : G) ∈ T at hx
    exact ⟨x.2, hTQ hx⟩
  have hsub : (R ⊓ Q).subgroupOf R = T.subgroupOf R := by
    have h := TS.maximal_isPGroup.eq_of_ge hS2 hle
    rwa [IsPGroup.toSylow_coe] at h
  have h := Subgroup.subgroupOf_inj.mp hsub
  rwa [inf_eq_left.mpr inf_le_left, inf_eq_left.mpr hTR] at h

private lemma dvd_of_card_normalizer_join {G : Type} [Group G] [Finite G]
    {q0 q : ℕ} {R Q : Subgroup G} (hRQ : R ≤ Subgroup.normalizer (Q : Set G))
    (hR : Nat.card R = q0 ^ 2 * (q0 - 1)) (hQ : Nat.card Q = q ^ 2)
    (hInf : Nat.card ↥(R ⊓ Q) = q0 ^ 2)
    (hNQ : Nat.card (Subgroup.normalizer (Q : Set G)) = q ^ 2 * (q - 1))
    (hq0 : 0 < q0) : q0 - 1 ∣ q - 1 := by
  have hjoin :=
    CFSG.GroupTheory.CoprimeActionSupport.NormalSubgroupSylowJoin.card_sup_mul_card_inf
      (H := R) (K := Q) hRQ
  rw [hInf, hR, hQ] at hjoin
  have hq : 0 < q ^ 2 := by rw [← hQ]; exact Nat.card_pos
  have hsupcard : Nat.card ↥(R ⊔ Q) = (q0 - 1) * q ^ 2 := by
    apply Nat.mul_right_cancel (show 0 < q0 ^ 2 by exact pow_pos hq0 2)
    rw [hjoin]
    ring
  have hsup_le : R ⊔ Q ≤ Subgroup.normalizer (Q : Set G) :=
    sup_le hRQ (Subgroup.le_normalizer)
  have hdiv : Nat.card ↥(R ⊔ Q) ∣ Nat.card (Subgroup.normalizer (Q : Set G)) :=
    Subgroup.card_dvd_of_le hsup_le
  rw [hsupcard, hNQ] at hdiv
  rw [mul_comm (q0 - 1) (q ^ 2)] at hdiv
  exact Nat.dvd_of_mul_dvd_mul_left hq hdiv

private lemma dvd_of_normal_sz
    (hH : CFSG.Quasithin.IsSz n H) {U : Subgroup H} {N : Subgroup ↥U}
    (hNodd : Odd N.index) {a : ℕ} (ha : 1 ≤ a) (e : ↥N ≃* ↥(Sz a)) :
    2 * a + 1 ∣ n := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hNsz : CFSG.Quasithin.IsSz (2 * a + 1) ↥N := isSz_of_mulEquiv ha e
  let P : Sylow 2 ↥N := Sylow.nonempty.some
  obtain ⟨hScard, -⟩ := card_normalizer_map_sylow hH hNodd ha e P
  let T : Subgroup ↥U := (P : Subgroup ↥N).map N.subtype
  let S : Subgroup ↥U := Subgroup.normalizer (T : Set ↥U)
  have hScard' : Nat.card S = (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1) := hScard
  have hTp : IsPGroup 2 T := P.isPGroup.map N.subtype
  have hTcard : Nat.card T = (2 ^ (2 * a + 1)) ^ 2 := by
    rw [Subgroup.card_map_of_injective N.subtype_injective]
    exact (fusionBenderBorel_of_isSz (n := 2 * a + 1) (H := ↥N) hNsz P).2.2.2.2
  let T₁ : Subgroup H := T.map U.subtype
  let R₁ : Subgroup H := S.map U.subtype
  obtain ⟨hT1p', hT1odd, hT1card, hR1card⟩ :=
    isPGroup_odd_index_map (Subgroup.le_normalizer (H := T)) hTp hTcard hScard'
  have hT1p : IsPGroup 2 T₁ := hTp.map U.subtype
  obtain ⟨Q, hTQ⟩ := hT1p.exists_le_sylow
  have hT1ne : T₁ ≠ ⊥ :=
    (Subgroup.one_lt_card_iff_ne_bot _).mp (by
      rw [hT1card, ← pow_mul]
      exact Nat.one_lt_pow (by omega) (by norm_num))
  have hRnormT : R₁ ≤ Subgroup.normalizer (T₁ : Set H) :=
    Subgroup.le_normalizer_map U.subtype
  have hRQ : R₁ ≤ Subgroup.normalizer (Q : Set H) :=
    hRnormT.trans (normalizer_le_normalizer_sylow_of_isSz hH Q hTQ hT1ne)
  have hT1leR1 : T₁ ≤ R₁ := Subgroup.map_mono (Subgroup.le_normalizer (H := T))
  have hinf : R₁ ⊓ (Q : Subgroup H) = T₁ :=
    inf_eq_of_isPGroup_of_odd_index hT1leR1 hTQ hT1p' hT1odd Q.isPGroup
  have hQcard : Nat.card (Q : Subgroup H) = (2 ^ n) ^ 2 :=
    (fusionBenderBorel_of_isSz (n := n) (H := H) hH Q).2.2.2.2
  have hNQcard : Nat.card (Subgroup.normalizer (Q : Set H)) =
      (2 ^ n) ^ 2 * (2 ^ n - 1) := card_normalizer_sylow_of_isSz hH Q
  have hdiv' : 2 ^ (2 * a + 1) - 1 ∣ 2 ^ n - 1 :=
    dvd_of_card_normalizer_join hRQ hR1card hQcard (by rw [hinf]; exact hT1card) hNQcard
      (by positivity)
  exact CFSG.Quasithin.Vol2.Ch11.SecA.dvd_of_two_pow_sub_one_dvd hdiv'

private lemma lt_of_normal_sz (hH : CFSG.Quasithin.IsSz n H) {U : Subgroup H} (hU : U ≠ ⊤)
    {N : Subgroup ↥U} {a : ℕ} (ha : 1 ≤ a) (e : ↥N ≃* ↥(Sz a)) (hdvd : 2 * a + 1 ∣ n) :
    2 * a + 1 < n := by
  classical
  obtain ⟨k, hk, hkn, -⟩ := exists_mulEquiv_sz hH
  have hnpos : 0 < n := by omega
  rcases lt_or_eq_of_le (Nat.le_of_dvd hnpos hdvd) with hlt | heq
  · exact hlt
  · exfalso
    have hNsz : CFSG.Quasithin.IsSz (2 * a + 1) ↥N := isSz_of_mulEquiv ha e
    have hcardN := CFSG.Quasithin.card_of_isSz hNsz
    have hcardH := CFSG.Quasithin.card_of_isSz hH
    rw [← heq] at hcardH
    have hcardNH : Nat.card ↥N = Nat.card H := by rw [hcardN, hcardH]
    have hcardNU : Nat.card ↥N ≤ Nat.card ↥U := Subgroup.card_le_card_group (H := N)
    have hcardUH : Nat.card ↥U ≤ Nat.card H := Subgroup.card_le_card_group (H := U)
    have hcardU : Nat.card ↥U = Nat.card H :=
      le_antisymm hcardUH (hcardNH ▸ hcardNU)
    exact hU ((Subgroup.card_eq_iff_eq_top U).mp hcardU)

theorem isSz_of_normal_sz
    (hH : CFSG.Quasithin.IsSz n H) {U : Subgroup H} (hU : U ≠ ⊤) {N : Subgroup ↥U}
    (hN : N.Normal) (hNodd : Odd N.index) {a : ℕ} (ha : 1 ≤ a) (e : ↥N ≃* ↥(Sz a)) :
    2 * a + 1 ∣ n ∧ 2 * a + 1 < n ∧ CFSG.Quasithin.IsSz (2 * a + 1) ↥U := by
  have hdvd := dvd_of_normal_sz hH hNodd ha e
  have hlt := lt_of_normal_sz hH hU ha e hdvd
  have hNtop := eq_top_of_normal_sz hH hN hNodd ha e
  have eUN : ↥U ≃* ↥N :=
    ((MulEquiv.subgroupCongr hNtop).trans Subgroup.topEquiv).symm
  exact ⟨hdvd, hlt, isSz_of_mulEquiv ha (eUN.trans e)⟩

end CFSG.LieType.SuzukiSubgroups
