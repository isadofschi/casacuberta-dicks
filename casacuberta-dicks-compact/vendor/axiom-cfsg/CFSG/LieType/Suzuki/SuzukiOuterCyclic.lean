/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Suzuki/SuzukiOuterCyclic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `FiniteField.X_pow_card_sub_X_natDegree_eq K h` → `Polynomial.natDegree_X_pow_sub_X (R := K) h`.

public import CFSG.Assembly.Defs
public import CFSG.Assembly.GL83LieDefs
public import CFSG.Assembly.OrderReductions.ActionPrimeCore
public import CFSG.Assembly.OrderReductions.ClassTwoCubic
public import CFSG.Assembly.OrderReductions.ClassTwoPairing
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Assembly.OrderReductions.OddCore
public import CFSG.Assembly.OrderReductions.PrimeComplementCore
public import CFSG.Assembly.OrderReductions.PrimeCore
public import CFSG.Assembly.OrderReductions.StrongEmbedding
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Ree.SuzukiBorelStructure
public import CFSG.LieType.Ree.SuzukiFrobeniusExponents
public import CFSG.LieType.Ree.SuzukiLocalData
public import CFSG.LieType.Ree.SuzukiOvoidWeyl
public import CFSG.LieType.Ree.SuzukiUnipotentStructure
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixCount
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixGenerators
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.AlternatingOuterBound
public import CFSG.LocalAnalysis.ComponentInitial.BinaryBilinearExtension
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.PerfectCentralQuotientOuter
public import CFSG.LocalAnalysis.ComponentInitial.RootPairRestriction
public import CFSG.LocalAnalysis.ComponentInitial.ScalarNormalizerFieldPart
public import CFSG.LocalAnalysis.ComponentInitial.ScalarSemilinearNormalizer
public import CFSG.LocalAnalysis.ComponentInitial.SuzukiModelInterface
public import CFSG.LocalAnalysis.ComponentInitial.SuzukiRootA
public import CFSG.LocalAnalysis.ComponentInitial.SuzukiTwoA
public import CFSG.LocalAnalysis.ComponentInitial.SuzukiTwoAAutomorphisms
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.RankOneModelTransport
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverCentralizer
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverInvariants
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverRootData
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverTorus
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiLayerKernel
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiModelPointStructureTransport
public import CFSG.Mathlib.GroupTheory.Basic
public import CFSG.Open.FusionDefs
public import CFSG.Open.GLADefs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Algebra.ZMod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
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
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Field.Basic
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
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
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
public import Mathlib.LinearAlgebra.Semisimple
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
public import Mathlib.RingTheory.TensorProduct.Finite
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.GCD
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

universe u

namespace CFSG.LieType.Suzuki

open CFSG.Blueprint CFSG.LieType.Ree CFSG.LocalAnalysis.ComponentInitial
open CFSG.ComponentClassification.OuterAutomorphisms (Outer inner)
open CFSG.ShultStronglyClosedTI (suzukiU_layer_kernel)

variable {a : ℕ} {K : Type} [Field K] [Finite K]

theorem suzukiFrob_pow_four_ne_one (ha : 1 ≤ a) (hK : Nat.card K = 2 ^ (2 * a + 1))
    (φ : K ≃+* K) (hφ : ∀ x, φ x = x ^ 2 ^ (a + 1)) : φ ^ 4 ≠ 1 := by
  obtain ⟨-, -, hθθ, -⟩ := suzuki_frobenius_exponents a K hK
  intro h4
  have hψ : ∀ x : K, (φ ^ 2) x = x ^ 2 := fun x => by
    rw [sq, RingAut.mul_apply, hφ, hφ, hθθ]
  have hx : ∀ x : K, x ^ 4 = x := fun x => by
    have h := ringAut_pow_apply_of_sq hψ 2 x
    rw [← pow_mul, h4, RingAut.one_apply] at h
    norm_num at h
    exact h.symm
  have : Fintype K := Fintype.ofFinite K
  have hcard : Fintype.card K = 2 ^ (2 * a + 1) := by rw [← Nat.card_eq_fintype_card, hK]
  have hdeg := Polynomial.natDegree_X_pow_sub_X (R := K) (by norm_num : 1 < 4)
  have hP := Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero
    (Polynomial.X ^ 4 - Polynomial.X : Polynomial K) (f := id) Function.injective_id
    (fun x => by simp [hx x])
    (by
      rw [hdeg, hcard]
      calc 4 < 2 ^ 3 := by norm_num
        _ ≤ 2 ^ (2 * a + 1) := Nat.pow_le_pow_right (by norm_num) (by omega))
  rw [hP, Polynomial.natDegree_zero] at hdeg
  omega

omit [Finite K] in
@[expose] def glToAddAut [Module (ZMod 2) K] :
    LinearMap.GeneralLinearGroup (ZMod 2) K →* Multiplicative (AddAut K) where
  toFun g := Multiplicative.ofAdd (LinearMap.GeneralLinearGroup.toLinearEquiv g).toAddEquiv
  map_one' := rfl
  map_mul' _ _ := rfl

omit [Finite K] in
theorem glToAddAut_apply [Module (ZMod 2) K] (g : LinearMap.GeneralLinearGroup (ZMod 2) K)
    (x : K) : (glToAddAut g).toAdd x = (g : K →ₗ[ZMod 2] K) x :=
  rfl

theorem suzukiGroup_outer_isCyclic_card_dvd
    (ha : 1 ≤ a) (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    IsCyclic (Outer (suzukiGroup a K)) ∧ Nat.card (Outer (suzukiGroup a K)) ∣ 2 * a + 1 := by
  classical
  obtain ⟨hchar, ⟨φ, hφ⟩, -⟩ := suzuki_frobenius_exponents a K hK
  let _ : Module (ZMod 2) K := (ZMod.algebra K 2).toModule
  have hφ4 := suzukiFrob_pow_four_ne_one ha hK φ hφ
  obtain ⟨hΨfst, hΨrange, hΨres, -⟩ :=
    suzuki_two_A_automorphism_solvable (K := K) (by omega : 1 ≤ 2 * a + 1) hK φ hφ4
  obtain ⟨ι, hι, hιsymm, -⟩ := Suzuki_root_A_isomorphism hK φ hφ
  obtain ⟨-, -, -, -, -, hprod, -⟩ := Suzuki_model_opposite_root_interface ha hK
  set V := (suzukiU a K).map (MulAut.conj (suzukiWElt a K)).toMonoidHom
  set C := pairAutSubgroup (suzukiU a K) V
  set r := pairAutRestrict (suzukiU a K) V
  set ρ : C →* LinearMap.GeneralLinearGroup (ZMod 2) K :=
    suzukiQuotAction.comp ((MulAut.congr ι).toMonoidHom.comp r)
  have hρform : ∀ β : C, ∃ (c : Kˣ) (σ : K ≃+* K), ∀ x,
      (ρ β : K →ₗ[ZMod 2] K) x = c * σ x := by
    intro β
    have hmem : ρ β ∈ Set.range (suzukiQuotAction (K := K) (φ := φ)) := ⟨_, rfl⟩
    rw [hΨrange] at hmem
    exact hmem
  have hρN : ∀ β : C, glToAddAut (ρ β) ∈
      Subgroup.normalizer (scalarAddAut K : Set (Multiplicative (AddAut K))) := fun β =>
    (mem_normalizer_scalarAddAut_iff _).2 (hρform β)
  set η : C →* (K ≃+* K) :=
    scalarNormalizerFieldPart.comp ((glToAddAut.comp ρ).codRestrict _ hρN)
  set π : C →* Outer (suzukiGroup a K) := (QuotientGroup.mk' (inner _)).comp C.subtype
  have hπs : Function.Surjective π := by
    intro q
    obtain ⟨α, rfl⟩ := QuotientGroup.mk'_surjective (inner (suzukiGroup a K)) q
    obtain ⟨g, β, hβ, rfl⟩ := hprod α
    refine ⟨⟨β, hβ⟩, ?_⟩
    change ((β : MulAut (suzukiGroup a K)) : Outer (suzukiGroup a K)) =
      ((MulAut.conj g * β : MulAut (suzukiGroup a K)) : Outer (suzukiGroup a K))
    rw [QuotientGroup.mk_mul, (QuotientGroup.eq_one_iff (N := inner (suzukiGroup a K))
      (MulAut.conj g)).2 ⟨g, rfl⟩, one_mul]
  have hker : η.ker ≤ π.ker := by
    intro β hβ
    obtain ⟨c, hc⟩ := (scalarNormalizerFieldPart_eq_one_iff _).1 (MonoidHom.mem_ker.1 hβ)
    set α := MulAut.congr ι (r β)
    have hαq : ∀ x, (suzukiQuotAction α : K →ₗ[ZMod 2] K) x = c * (1 : K ≃+* K) x := hc
    have hαz := hΨres α c 1 hαq
    have hαapply : ∀ p, α p = ι (r β (ι.symm p)) := fun p => rfl
    have hrβ : ∀ y : suzukiU a K, ((r β y : suzukiU a K) : suzukiGroup a K) =
        (β : MulAut (suzukiGroup a K)) y := fun y => rfl
    have hcθ : (c : K) * φ c = (c : K) ^ (2 ^ (a + 1) + 1) := by
      rw [hφ]
      exact (pow_succ' _ _).symm
    have hβZ : ∀ z : K, (β : MulAut (suzukiGroup a K)) (suzukiSElt a K 0 z) =
        suzukiSElt a K 0 ((c : K) ^ (2 ^ (a + 1) + 1) * z) := by
      intro z
      have h0 : ∀ w : K, ((ι.symm ⟨0, w⟩ : suzukiU a K) : suzukiGroup a K) =
          suzukiSElt a K 0 w := by
        intro w
        rw [hιsymm, zero_pow (Nat.succ_ne_zero _), add_zero]
      have h1 := congrArg (fun p => ((ι.symm p : suzukiU a K) : suzukiGroup a K)) (hαz z)
      simp only [hαapply, MulEquiv.symm_apply_apply, hrβ, h0] at h1
      rw [h1, RingAut.one_apply, hcθ]
    have hβfst : ∀ u v : K, ∃ w : K,
        (β : MulAut (suzukiGroup a K)) (suzukiSElt a K u v) = suzukiSElt a K (c * u) w := by
      intro u v
      obtain ⟨u', w, huw⟩ := (mem_suzukiU_iff hK).1
        (r β ⟨suzukiSElt a K u v, suzukiSElt_mem_suzukiU a K u v⟩).2
      refine ⟨w, ?_⟩
      rw [← hrβ ⟨suzukiSElt a K u v, suzukiSElt_mem_suzukiU a K u v⟩, ← huw]
      have e1 : r β ⟨suzukiSElt a K u v, suzukiSElt_mem_suzukiU a K u v⟩ =
          ⟨suzukiSElt a K u' w, suzukiSElt_mem_suzukiU a K u' w⟩ := Subtype.ext huw.symm
      have e2 := hΨfst α (ι ⟨suzukiSElt a K u v, suzukiSElt_mem_suzukiU a K u v⟩)
      rw [hαapply, MulEquiv.symm_apply_apply, e1] at e2
      simp only [hι, hαq, RingAut.one_apply] at e2
      exact congrArg₂ (suzukiSElt a K) e2.symm rfl
    set d := suzukiDElt a K c with hd
    set γ := MulAut.conj d * (β : MulAut (suzukiGroup a K)) with hγ
    have hγapply : ∀ x, γ x = d * (β : MulAut (suzukiGroup a K)) x * d⁻¹ := fun x => rfl
    have hγU : (suzukiU a K).map γ.toMonoidHom = suzukiU a K := by
      have hdU : (suzukiU a K).map (MulAut.conj d).toMonoidHom = suzukiU a K :=
        Subgroup.mem_normalizer_iff_map_conj_eq.1
          (suzukiT_le_normalizer hK (suzukiDElt_mem_suzukiT a K c))
      rw [hγ, show (MulAut.conj d * (β : MulAut (suzukiGroup a K))).toMonoidHom =
        (MulAut.conj d).toMonoidHom.comp (β : MulAut (suzukiGroup a K)).toMonoidHom from rfl,
        ← Subgroup.map_map, β.2.1, hdU]
    have hγZ : ∀ v ∈ suzukiZ0 a K, γ v = v := by
      intro v hv
      obtain ⟨z, rfl⟩ := (mem_suzukiZ0_iff hK).1 hv
      rw [hγapply, hβZ, hd, suzukiDElt_conj' hK, mul_zero, Units.val_inv_eq_inv_val, inv_pow,
        inv_mul_cancel_left₀ (pow_ne_zero _ c.ne_zero)]
    have hγUZ : ∀ x ∈ suzukiU a K, x⁻¹ * γ x ∈ suzukiZ0 a K := by
      intro x hx
      obtain ⟨u, v, rfl⟩ := (mem_suzukiU_iff hK).1 hx
      obtain ⟨w, hw⟩ := hβfst u v
      rw [hγapply, hw, hd, suzukiDElt_conj' hK, Units.val_inv_eq_inv_val,
        inv_mul_cancel_left₀ c.ne_zero, suzukiSElt_inv hK, suzukiSElt_mul hK, mem_suzukiZ0_iff hK]
      exact ⟨_, congrArg₂ (suzukiSElt a K) (CharTwo.add_self_eq_zero u).symm rfl⟩
    obtain ⟨b, -, hb⟩ := suzukiU_layer_kernel ha hK γ hγU hγZ hγUZ
    have hβb : (β : MulAut (suzukiGroup a K)) = MulAut.conj (d⁻¹ * b) := by
      rw [map_mul, ← hb, hγ, map_inv, inv_mul_cancel_left]
    exact MonoidHom.mem_ker.2 ((QuotientGroup.eq_one_iff (N := inner (suzukiGroup a K)) _).2
      ⟨d⁻¹ * b, hβb.symm⟩)
  obtain ⟨hcardAut, hcycAut⟩ := card_ringAut_and_isCyclic Nat.prime_two K hK
  set θ : η.range →* Outer (suzukiGroup a K) :=
    (QuotientGroup.lift η.ker π hker).comp (QuotientGroup.quotientKerEquivRange η).symm.toMonoidHom
    with hθ
  have hθs : Function.Surjective θ := by
    intro q
    obtain ⟨β, rfl⟩ := hπs q
    refine ⟨QuotientGroup.quotientKerEquivRange η (β : C ⧸ η.ker), ?_⟩
    rw [hθ, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulEquiv.symm_apply_apply,
      QuotientGroup.lift_mk]
  have : IsCyclic (RingAut K) := hcycAut
  refine ⟨isCyclic_of_surjective θ hθs, ?_⟩
  refine (Subgroup.card_dvd_of_surjective hθs).trans ?_
  rw [← hcardAut]
  exact Subgroup.card_subgroup_dvd_card _

theorem isCyclic_card_dvd_of_injective {X Y : Type*} [Group X] [Group Y] {n : ℕ}
    (hY : IsCyclic Y ∧ Nat.card Y ∣ n) (f : X →* Y) (hf : Function.Injective f) :
    IsCyclic X ∧ Nat.card X ∣ n :=
  have := hY.1
  ⟨isCyclic_of_injective f hf, (Subgroup.card_dvd_of_injective f hf).trans hY.2⟩

theorem Suzuki_model_and_perfect_cover_outer_cyclicity
    (H : Type) [Group H] (p f : ℕ)
    (h : SuzukiModel H p f) :
    (IsCyclic (Outer H) ∧ Nat.card (Outer H) ∣ f ∧ Odd (Nat.card (Outer H))) ∧
    ∀ (J : Type u) [Group J] [Group.IsPerfect J], Nonempty (J ⧸ Subgroup.center J ≃* H) →
      IsCyclic (Outer J) ∧ Nat.card (Outer J) ∣ f ∧ Odd (Nat.card (Outer J)) := by
  obtain ⟨-, a, ha, K, _, _, rfl, hK, ⟨e⟩⟩ := h
  have hodd : Odd (2 * a + 1) := odd_two_mul_add_one a
  obtain ⟨⟨E, -⟩, -⟩ := outer_isomorphism e
  have hH : IsCyclic (Outer H) ∧ Nat.card (Outer H) ∣ 2 * a + 1 :=
    isCyclic_card_dvd_of_injective (suzukiGroup_outer_isCyclic_card_dvd ha hK) E.toMonoidHom
      E.injective
  refine ⟨⟨hH.1, hH.2, hodd.of_dvd_nat hH.2⟩, fun J _ _ ⟨eJ⟩ => ?_⟩
  obtain ⟨⟨EJ, -⟩, -⟩ := outer_isomorphism eJ
  have hJ := isCyclic_card_dvd_of_injective hH (EJ.toMonoidHom.comp (outerCenterQuotientHom J))
    (EJ.injective.comp (perfect_central_quotient_Schreier J).1)
  exact ⟨hJ.1, hJ.2, hodd.of_dvd_nat hJ.2⟩

end CFSG.LieType.Suzuki
