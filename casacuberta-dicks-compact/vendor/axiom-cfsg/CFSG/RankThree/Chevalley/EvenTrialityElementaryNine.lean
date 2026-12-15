/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/EvenTrialityElementaryNine.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.EvenTrialityParameterData
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RelativeWeylTwist
public import CFSG.LieType.Chevalley.RootCommutatorData
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Chevalley.CubicMonomialElementaryNine
public import CFSG.RankThree.Chevalley.EvenTwistedE6FourCommutingSL2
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.PSL2Facts.Even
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
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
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
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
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
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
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
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.RankThree.Chevalley

open CFSG CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
  CFSG.LieType.Steinberg.Adjoint

@[expose] def d4Vec (c : Fin 4 → ℤ) : Fin TwistTag.D4.tag.rank → ℤ := c

theorem d4_fold_root :
    [⟨0, by decide⟩, ⟨1, by decide⟩].foldl (fun v a => TwistTag.D4.orbitReflection a • v)
      (Pi.single ⟨2, by decide⟩ 1) = d4Vec ![1, 1, 2, 1] := by
  simp only [TwistTag.orbitReflection, wordProd_smul]
  decide +kernel

theorem d4_outer_theta_check :
    RootOps.isRootB TwistTag.D4.tag (d4Vec ![1, 1, 2, 1]) = true ∧
    ∀ j : Fin TwistTag.D4.tag.rank, j ≠ ⟨2, by decide⟩ →
      RootOps.isRootB TwistTag.D4.tag (Pi.single j 1) = true ∧
      iform (Pi.single j 1) (d4Vec ![1, 1, 2, 1]) = 0 ∧
      RootOps.isRootB TwistTag.D4.tag (Pi.single j 1 + d4Vec ![1, 1, 2, 1]) = false ∧
      RootOps.isRootB TwistTag.D4.tag (Pi.single j 1 - d4Vec ![1, 1, 2, 1]) = false := by
  decide +kernel

theorem injective_of_ker_scalar_of_charTwo {L : Type*} [Field L] [CharP L 2] {G : Type*} [Group G]
    {R : SL2 L →* G}
    (hR : ∀ g ∈ R.ker, ∃ l : Lˣ, (l : L) ^ 2 = 1 ∧
      (g : Matrix (Fin 2) (Fin 2) L) = (l : L) • (1 : Matrix (Fin 2) (Fin 2) L)) :
    Function.Injective R := by
  rw [injective_iff_map_eq_one]
  intro g hg
  obtain ⟨l, hl, hgl⟩ := hR g (MonoidHom.mem_ker.2 hg)
  have hl1 : (l : L) = 1 := CharTwo.sq_injective (show (l : L) ^ 2 = 1 ^ 2 by rw [hl, one_pow])
  refine Subtype.ext ?_
  rw [hgl, hl1, one_smul, Matrix.SpecialLinearGroup.coe_one]

theorem SL2_map_injective {F F' : Type*} [Field F] [Field F'] (f : F →+* F') :
    Function.Injective (Matrix.SpecialLinearGroup.map (n := Fin 2) f) := fun A B h => by
  ext p q
  have := congrArg (fun C : SL2 F' => (C : Matrix (Fin 2) (Fin 2) F') p q) h
  simp only [Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply,
    Matrix.map_apply] at this
  exact f.injective this

@[expose] def cubeSL (F : Type*) [Field F] [CharP F 2] : SL2 F :=
  ⟨!![0, 1; 1, 1], by simp [Matrix.det_fin_two, CharTwo.neg_eq]⟩

theorem cubeSL_pow_three (F : Type*) [Field F] [CharP F 2] : cubeSL F ^ 3 = 1 := by
  have h2 : (2 : F) = 0 := CharTwo.two_eq_zero
  ext p q
  rw [Matrix.SpecialLinearGroup.coe_pow, Matrix.SpecialLinearGroup.coe_one]
  fin_cases p <;> fin_cases q <;>
    simp [cubeSL, pow_succ, Matrix.mul_apply, Fin.sum_univ_two] <;>
    rw [one_add_one_eq_two, h2]

theorem cubeSL_ne_one (F : Type*) [Field F] [CharP F 2] : cubeSL F ≠ 1 := by
  intro h
  have := congrArg (fun C : SL2 F => (C : Matrix (Fin 2) (Fin 2) F) 0 0) h
  simp [cubeSL] at this

theorem cubeSL_sq_ne_one (F : Type*) [Field F] [CharP F 2] : cubeSL F ^ 2 ≠ 1 := by
  intro h
  have := congrArg (fun C : SL2 F => (C : Matrix (Fin 2) (Fin 2) F) 0 1) h
  rw [Matrix.SpecialLinearGroup.coe_pow, Matrix.SpecialLinearGroup.coe_one] at this
  simp [cubeSL, sq, Matrix.mul_apply, Fin.sum_univ_two] at this

theorem even_triality_commuting_rank_one_product_and_elementary_nine (K : Type) [Field K]
    [CharP K 2] (σ : K →+* K) (hσ : ∀ c, σ (σ (σ c)) = c) :
    (∃ Ψ : SL2 K × SL2 (trialityFixedField K σ) →* graphFixedRootGroup .D4 K σ,
      Function.Injective Ψ) ∧
    ∃ E : Subgroup (graphFixedRootGroup .D4 K σ), IsElementaryAbelian 3 E ∧ Nat.card E = 9 := by
  obtain ⟨Ro, -, -, -, -, -, hRorange, hRoC, hRoker, -⟩ :=
    exceptional_fixed_rank_one_central_image .D4 K σ ⟨0, by decide⟩
  obtain ⟨Rm, -, -, -, -, -, hRmrange, hRmC, hRmker, -⟩ :=
    exceptional_fixed_rank_one_central_image .D4 K σ ⟨1, by decide⟩
  have hLo : ∀ c : K, c ∈ orbitField .D4 K σ ⟨0, by decide⟩ := fun c => by
    rw [mem_orbitField, show (TwistTag.D4.orbit ⟨0, by decide⟩).card = 3 by decide]
    exact hσ c
  have hLm : trialityFixedField K σ ≤ orbitField .D4 K σ ⟨1, by decide⟩ := fun c hc => by
    rw [mem_orbitField, show (TwistTag.D4.orbit ⟨1, by decide⟩).card = 1 by decide, pow_one]
    exact hc
  let ιo : SL2 K →* SL2 (orbitField .D4 K σ ⟨0, by decide⟩) :=
    Matrix.SpecialLinearGroup.map ((RingHom.id K).codRestrict _ hLo)
  let ιm : SL2 (trialityFixedField K σ) →* SL2 (orbitField .D4 K σ ⟨1, by decide⟩) :=
    Matrix.SpecialLinearGroup.map (Subfield.inclusion hLm)
  let Ro' : SL2 K →* ModGL TwistTag.D4.tag K := Ro.comp ιo
  let Rm' : SL2 (trialityFixedField K σ) →* ModGL TwistTag.D4.tag K := Rm.comp ιm
  have hRo'inj : Function.Injective Ro' := fun A B h =>
    SL2_map_injective _ (injective_of_ker_scalar_of_charTwo hRoker h)
  have hRm'inj : Function.Injective Rm' := fun A B h =>
    SL2_map_injective _ (injective_of_ker_scalar_of_charTwo hRmker h)
  have hRoC' : Ro.range ≤ graphFixedRootGroup .D4 K σ := hRorange ▸ hRoC
  have hRmC' : Rm.range ≤ graphFixedRootGroup .D4 K σ := hRmrange ▸ hRmC
  have hNC : ∀ a, (orbitN .D4 K σ a 1 : ModGL TwistTag.D4.tag K) ∈
      graphFixedRootGroup .D4 K σ := fun a => by
    rw [orbitN, Subgroup.coe_mul, Subgroup.coe_mul]
    exact mul_mem (mul_mem (graphFixedPosUnipotent_le_graphFixedRootGroup _ K σ
      (orbitX_mem_graphFixedPosUnipotent _ σ a _)) (graphFixedNegUnipotent_le_graphFixedRootGroup
        _ K σ (orbitY_mem_graphFixedNegUnipotent _ σ a _)))
      (graphFixedPosUnipotent_le_graphFixedRootGroup _ K σ
        (orbitX_mem_graphFixedPosUnipotent _ σ a _))
  let ω : List (Fin TwistTag.D4.foldedTag.rank) := [⟨0, by decide⟩, ⟨1, by decide⟩]
  let n : ModGL TwistTag.D4.tag K :=
    (ω.map fun a => (orbitN .D4 K σ a 1 : ModGL TwistTag.D4.tag K)).reverse.prod
  have hnC : n ∈ graphFixedRootGroup .D4 K σ :=
    Subgroup.list_prod_mem _ fun x hx => by
      obtain ⟨a, -, rfl⟩ := List.mem_map.1 (List.mem_reverse.1 hx)
      exact hNC a
  have hj2 : ∀ k, (TwistTag.D4.perm ^ k) (TwistTag.D4.orbitMin ⟨1, by decide⟩) =
      ⟨2, by decide⟩ := fun k => by
    have h := TwistTag.D4.perm_pow_mem_orbit (TwistTag.D4.orbitMin_mem ⟨1, by decide⟩) k
    have h3 : TwistTag.D4.orbit ⟨1, by decide⟩ = {⟨2, by decide⟩} := by decide
    rwa [h3, Finset.mem_singleton] at h
  have hRmQ : Rm.range ≤ rootSubgroup TwistTag.D4.tag K (Pi.single ⟨2, by decide⟩ 1) ⊔
      rootSubgroup TwistTag.D4.tag K (-Pi.single ⟨2, by decide⟩ 1) := by
    rw [hRmrange, Subgroup.closure_le]
    rintro _ (⟨c, rfl⟩ | ⟨c, rfl⟩)
    · rw [SetLike.mem_coe]
      dsimp only
      rw [coe_orbitX]
      refine Subgroup.list_prod_mem _ fun x hx => ?_
      obtain ⟨k, -, rfl⟩ := List.mem_map.1 hx
      rw [hj2 k, ← pinnedX_single]
      exact Subgroup.mem_sup_left (Subgroup.subset_closure ⟨_, rfl⟩)
    · rw [SetLike.mem_coe]
      dsimp only
      rw [coe_orbitY]
      refine Subgroup.list_prod_mem _ fun x hx => ?_
      obtain ⟨k, -, rfl⟩ := List.mem_map.1 hx
      rw [hj2 k, ← pinnedX_neg_single]
      exact Subgroup.mem_sup_right (Subgroup.subset_closure ⟨_, rfl⟩)
  have hθ : ∀ h, n * Rm' h * n⁻¹ ∈ rootSubgroup TwistTag.D4.tag K (d4Vec ![1, 1, 2, 1]) ⊔
      rootSubgroup TwistTag.D4.tag K (-d4Vec ![1, 1, 2, 1]) := fun h => by
    have hfold : ω.foldl (fun v a => TwistTag.D4.orbitReflection a • v)
        (Pi.single ⟨2, by decide⟩ 1) = d4Vec ![1, 1, 2, 1] := d4_fold_root
    rw [← hfold, ← map_conj_orbitN_list_rootPair .D4 σ ω (isRoot_single _ _)]
    exact ⟨_, hRmQ ⟨_, rfl⟩, rfl⟩
  obtain ⟨hθr, hcheck⟩ := d4_outer_theta_check
  have hcomm : ∀ g h, Ro' g * (n * Rm' h * n⁻¹) = (n * Rm' h * n⁻¹) * Ro' g := by
    intro g h
    have hy := hθ h
    have hle : Ro.range ≤ Subgroup.centralizer {n * Rm' h * n⁻¹} := by
      rw [hRorange, Subgroup.closure_le]
      have hj : ∀ k, (TwistTag.D4.perm ^ k) (TwistTag.D4.orbitMin ⟨0, by decide⟩) ≠
          ⟨2, by decide⟩ := fun k hk => by
        have h := TwistTag.D4.perm_pow_mem_orbit (TwistTag.D4.orbitMin_mem ⟨0, by decide⟩) k
        rw [hk] at h
        exact absurd h (by decide)
      rintro _ (⟨c, rfl⟩ | ⟨c, rfl⟩)
      · rw [SetLike.mem_coe]
        dsimp only
        rw [coe_orbitX]
        refine Subgroup.list_prod_mem _ fun x hx => ?_
        obtain ⟨k, -, rfl⟩ := List.mem_map.1 hx
        obtain ⟨hjr, h0, hp, hm⟩ := hcheck _ (hj k)
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← pinnedX_single]
        exact commute_of_mem_rootPair_of_check hjr hθr h0 hp hm
          (Subgroup.mem_sup_left (Subgroup.subset_closure ⟨_, rfl⟩)) hy
      · rw [SetLike.mem_coe]
        dsimp only
        rw [coe_orbitY]
        refine Subgroup.list_prod_mem _ fun x hx => ?_
        obtain ⟨k, -, rfl⟩ := List.mem_map.1 hx
        obtain ⟨hjr, h0, hp, hm⟩ := hcheck _ (hj k)
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← pinnedX_neg_single]
        exact commute_of_mem_rootPair_of_check hjr hθr h0 hp hm
          (Subgroup.mem_sup_right (Subgroup.subset_closure ⟨_, rfl⟩)) hy
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 (hle ⟨_, rfl⟩)
  let A : SL2 K →* graphFixedRootGroup .D4 K σ := Ro'.codRestrict _ fun g => hRoC' ⟨_, rfl⟩
  let B : SL2 (trialityFixedField K σ) →* graphFixedRootGroup .D4 K σ :=
    ((MulAut.conj n).toMonoidHom.comp Rm').codRestrict _ fun h =>
      mul_mem (mul_mem hnC (hRmC' ⟨_, rfl⟩)) (inv_mem hnC)
  have hAB : ∀ g h, Commute (A g) (B h) := fun g h => Subtype.ext (hcomm g h)
  let Ψ : SL2 K × SL2 (trialityFixedField K σ) →* graphFixedRootGroup .D4 K σ :=
    MonoidHom.noncommCoprod A B hAB
  have hΨinj : Function.Injective Ψ := by
    rw [injective_iff_map_eq_one]
    rintro ⟨g, h⟩ hgh
    have h1 : Ro' g * (n * Rm' h * n⁻¹) = 1 := congrArg Subtype.val hgh
    have hg : Ro' g = (n * Rm' h * n⁻¹)⁻¹ := eq_inv_of_mul_eq_one_left h1
    have hgc : g ∈ Subgroup.center (SL2 K) := Subgroup.mem_center_iff.2 fun x => by
      apply hRo'inj
      rw [map_mul, map_mul, hg]
      exact (Commute.inv_right (hcomm x h)).eq
    rw [CFSG.Walter.sl2_center_eq_bot_of_charTwo, Subgroup.mem_bot] at hgc
    subst hgc
    rw [map_one, one_mul] at h1
    have h2 : Rm' h = 1 := by
      calc Rm' h = n⁻¹ * (n * Rm' h * n⁻¹) * n := by group
        _ = 1 := by rw [h1]; group
    have h3 : h = 1 := hRm'inj (by rw [h2, map_one])
    rw [h3]
    rfl
  refine ⟨⟨Ψ, hΨinj⟩, ?_⟩
  have hpair : ∀ i j : ℕ, (cubeSL K, (1 : SL2 (trialityFixedField K σ))) ^ i *
      ((1 : SL2 K), cubeSL (trialityFixedField K σ)) ^ j =
        (cubeSL K ^ i, cubeSL (trialityFixedField K σ) ^ j) := fun i j => by
    rw [Prod.pow_mk, Prod.pow_mk, one_pow, one_pow, Prod.mk_mul_mk, mul_one, one_mul]
  have hcube : ∀ (F : Type) [Field F] [CharP F 2] (i : ℕ), i < 3 → cubeSL F ^ i = 1 → i = 0 :=
    fun F _ _ i hi h => by
      interval_cases i
      · rfl
      · exact absurd (by simpa using h) (cubeSL_ne_one F)
      · exact absurd h (cubeSL_sq_ne_one F)
  refine exists_isElementaryAbelian_nine_of_pair (x := Ψ (cubeSL K, 1))
    (y := Ψ (1, cubeSL (trialityFixedField K σ))) ?_ ?_ ?_ ?_
  · rw [← map_mul, ← map_mul, Prod.mk_mul_mk, Prod.mk_mul_mk, mul_one, one_mul, mul_one, one_mul]
  · rw [← map_pow, Prod.pow_mk, cubeSL_pow_three, one_pow, Prod.mk_one_one, map_one]
  · rw [← map_pow, Prod.pow_mk, cubeSL_pow_three, one_pow, Prod.mk_one_one, map_one]
  · intro i j hi hj h
    rw [← map_pow, ← map_pow, ← map_mul, hpair] at h
    have h' := hΨinj (h.trans (map_one Ψ).symm)
    rw [Prod.mk_eq_one] at h'
    exact ⟨hcube K i hi h'.1, hcube _ j hj h'.2⟩

end CFSG.RankThree.Chevalley
