/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/EvenPinnedRootSL2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LangRootRankOneTorus
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RankOneCentralImage
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LinearAlgebra.LinearGroups.Perfect
public import CFSG.LinearAlgebra.LinearGroups.ProjectiveSimple
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.CentralSL2Semilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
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
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.RankThree.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint
open CFSG.LocalAnalysis.ComponentInitial CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

variable {τ : Tag} {K : Type} [Field K]

theorem eq_one_of_mul_self_eq_one_of_charTwo [CharP K 2] {ε : K} (h : ε * ε = 1) : ε = 1 :=
  CharTwo.sq_injective (show ε ^ 2 = 1 ^ 2 by rw [one_pow, sq, h])

theorem simpleRootSL2_injective_of_charTwo [CharP K 2] (i : Fin τ.rank) :
    Function.Injective (simpleRootSL2 τ K i) := by
  rw [injective_iff_map_eq_one]
  intro B hB
  obtain ⟨l, hl, hBl⟩ :=
    (exceptional_ordinary_rank_one_central_image τ K i).choose_spec.2.2.2.2.2.1 B
      (MonoidHom.mem_ker.2 hB)
  have hl1 : (l : K) = 1 :=
    CharTwo.sq_injective (show (l : K) ^ 2 = 1 ^ 2 by rw [hl, one_pow])
  refine Subtype.ext ?_
  rw [hBl, hl1, one_smul, Matrix.SpecialLinearGroup.coe_one]

theorem list_prod_weylElt_conj_pinnedX_of_charTwo [CharP K 2] (ω : List (Fin τ.rank))
    {β : Fin τ.rank → ℤ} (hβ : IsRoot τ β) (c : K) :
    (ω.map fun i => weylElt τ K i 1).prod * pinnedX τ K β c *
        ((ω.map fun i => weylElt τ K i 1).prod)⁻¹ =
      pinnedX τ K ((coxeterSystem τ).wordProd ω • β) c := by
  induction ω with
  | nil => simp
  | cons i ω ih =>
    obtain ⟨ε, hε, h⟩ :=
      weylElt_mul_pinnedX_mul_inv K i (IsRoot.smul hβ ((coxeterSystem τ).wordProd ω))
    rw [List.map_cons, List.prod_cons, mul_inv_rev, (coxeterSystem τ).wordProd_cons, mul_smul,
      simple_smul]
    calc weylElt τ K i 1 * (ω.map fun i => weylElt τ K i 1).prod * pinnedX τ K β c *
          (((ω.map fun i => weylElt τ K i 1).prod)⁻¹ * (weylElt τ K i 1)⁻¹)
        = weylElt τ K i 1 * ((ω.map fun i => weylElt τ K i 1).prod * pinnedX τ K β c *
          ((ω.map fun i => weylElt τ K i 1).prod)⁻¹) * (weylElt τ K i 1)⁻¹ := by
          simp only [mul_assoc]
      _ = _ := by rw [ih, h, eq_one_of_mul_self_eq_one_of_charTwo hε, one_mul]

theorem rootSL2_uSL_of_charTwo [CharP K 2] {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (c : K) :
    rootSL2 τ K α (uSL c) = pinnedX τ K α c := by
  rw [rootSL2_apply, simpleRootSL2_uSL, ← pinnedX_single, pinnedWeyl_eq_list_prod,
    list_prod_weylElt_conj_pinnedX_of_charTwo _ (isRoot_single τ _), wordProd_pinnedWord_smul hα]

theorem rootSL2_vSL_of_charTwo [CharP K 2] {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (c : K) :
    rootSL2 τ K α (vSL c) = pinnedX τ K (-α) c := by
  rw [rootSL2_apply, simpleRootSL2_vSL, ← pinnedX_neg_single, pinnedWeyl_eq_list_prod,
    list_prod_weylElt_conj_pinnedX_of_charTwo _ (isRoot_neg_single τ _), smul_neg,
    wordProd_pinnedWord_smul hα]

theorem baseChangeGL_rootSL2_of_charTwo [CharP K 2] {L : Type} [Field L] (f : K →+* L)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (A : SL2 K) :
    baseChangeGL f (rootSL2 τ K α A) = rootSL2 τ L α (Matrix.SpecialLinearGroup.map f A) := by
  have : CharP L 2 := charP_of_injective_ringHom f.injective 2
  have h : (baseChangeGL f).comp (rootSL2 τ K α) =
      (rootSL2 τ L α).comp (Matrix.SpecialLinearGroup.map f) :=
    MonoidHom.eq_of_eqOn_dense sl2_closure_upper_lower fun g hg => by
      rcases hg with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · change baseChangeGL f (rootSL2 τ K α (uSL c)) =
          rootSL2 τ L α (Matrix.SpecialLinearGroup.map f (uSL c))
        rw [rootSL2_uSL_of_charTwo hα, baseChangeGL_pinnedX, map_uSL, rootSL2_uSL_of_charTwo hα]
      · change baseChangeGL f (rootSL2 τ K α (vSL c)) =
          rootSL2 τ L α (Matrix.SpecialLinearGroup.map f (vSL c))
        rw [rootSL2_vSL_of_charTwo hα, baseChangeGL_pinnedX, map_vSL, rootSL2_vSL_of_charTwo hα]
  exact DFunLike.congr_fun h A

theorem units_map_entrywiseHom_eq_baseChangeGL_self (σ : K →+* K) (g : ModGL τ K) :
    Units.map (entrywiseHom σ) g = baseChangeGL σ g :=
  Units.ext rfl

theorem uSL_mul_vSL_ne : (uSL 1 : SL2 K) * vSL 1 ≠ vSL 1 * uSL 1 := by
  intro h
  have h00 := congrArg (fun g : SL2 K => (g : Matrix (Fin 2) (Fin 2) K) 0 0) h
  change ((uSL 1 : SL2 K) * (vSL 1 : SL2 K) : Matrix (Fin 2) (Fin 2) K) 0 0 =
    ((vSL 1 : SL2 K) * (uSL 1 : SL2 K) : Matrix (Fin 2) (Fin 2) K) 0 0 at h00
  simp [uSL, vSL, Matrix.mul_apply, Fin.sum_univ_two] at h00

theorem exists_finset_card_four {F : Type*} [Finite F] (hF : 4 ≤ Nat.card F) :
    ∃ s : Finset F, s.card = 4 := by
  have := Fintype.ofFinite F
  have hle : 4 ≤ (Finset.univ : Finset F).card := by
    rwa [Finset.card_univ, ← Nat.card_eq_fintype_card]
  obtain ⟨s, -, hs⟩ := Finset.exists_subset_card_eq hle
  exact ⟨s, hs⟩

theorem even_Chevalley_pinned_root_SL2_maps (τ : Tag) (K : Type) [Field K] [CharP K 2]
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) :
    Function.Injective (rootSL2 τ K α) ∧
    (rootSL2 τ K α).range = rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) ∧
    (∃ e : SL2 K ≃* (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)),
      ∀ A, (e A : ModGL τ K) = rootSL2 τ K α A) ∧
    (∀ c : K, rootSL2 τ K α (uSL c) = pinnedX τ K α c ∧
      rootSL2 τ K α (vSL c) = pinnedX τ K (-α) c) ∧
    (∀ c : Kˣ, ((nSL c : SL2 K) : Matrix (Fin 2) (Fin 2) K) =
        !![0, (c : K); ((c⁻¹ : Kˣ) : K), 0] ∧
      rootTorusSL2 τ K α c ∈ torusGroup τ K ∧
      ∃ h : rootWeylSL2 τ K α c ∈ monomialSubgroup τ K,
        weylQuotientHom τ K ⟨_, h⟩ = rootReflection α) ∧
    (∀ v : Fin τ.rank → ℤ, rootReflection α • v = v - (2 * iform α v / iform α α) • α ∧
      2 * iform α v / iform α α * iform α α = 2 * iform α v) ∧
    (∀ c : Kˣ, (∀ i, (rootTorusSL2 τ K α c : Module.End K (RootModule τ K)) (hVec τ K i) =
        hVec τ K i) ∧
      ∀ β, IsRoot τ β → (rootTorusSL2 τ K α c : Module.End K (RootModule τ K)) (rootVec τ K β) =
        ((c ^ (2 * iform α β / iform α α) : Kˣ) : K) • rootVec τ K β) ∧
    (∀ (L : Type) [Field L] (f : K →+* L) (A : SL2 K),
      baseChangeGL f (rootSL2 τ K α A) = rootSL2 τ L α (Matrix.SpecialLinearGroup.map f A)) ∧
    (∀ (σ : K →+* K) (A : SL2 K), Units.map (entrywiseHom σ) (rootSL2 τ K α A) =
      rootSL2 τ K α (Matrix.SpecialLinearGroup.map σ A)) ∧
    (∀ t ∈ torusGroup τ K, ∃! a : Fin τ.rank → Kˣ, t = rootDiagUnit τ a) ∧
    (∀ (a : Fin τ.rank → Kˣ) (c : K),
      rootDiagUnit τ a * pinnedX τ K α c * (rootDiagUnit τ a)⁻¹ =
          pinnedX τ K α ((rootChar a α : K) * c) ∧
      rootDiagUnit τ a * pinnedX τ K (-α) c * (rootDiagUnit τ a)⁻¹ =
          pinnedX τ K (-α) (((rootChar a α)⁻¹ : Kˣ) * c)) ∧
    (Finite K → 4 ≤ Nat.card K →
      IsSimpleGroup (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)) ∧
      Group.IsPerfect (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)) ∧
      ∃ x y : (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)),
        x * y ≠ y * x) := by
  obtain ⟨hL, hdH, hnN, hrefl, hv, hH, hconj, -⟩ :=
    exceptional_Lang_root_rank_one_torus_transport τ K hα
  have hinj : Function.Injective (rootSL2 τ K α) := fun A B h => by
    rw [rootSL2_apply, rootSL2_apply] at h
    exact simpleRootSL2_injective_of_charTwo _ (by simpa using h)
  have hrange : (rootSL2 τ K α).range = rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) := hL
  let e : SL2 K ≃* (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)) :=
    (MonoidHom.ofInjective hinj).trans (MulEquiv.subgroupCongr hrange)
  have he : ∀ A, (e A : ModGL τ K) = rootSL2 τ K α A := fun A => rfl
  refine ⟨hinj, hrange, ⟨e, he⟩, fun c => ⟨rootSL2_uSL_of_charTwo hα c,
    rootSL2_vSL_of_charTwo hα c⟩, fun c => ⟨?_, hdH c, hnN c⟩, hrefl, hv,
    fun L _ f A => baseChangeGL_rootSL2_of_charTwo f hα A, fun σ A => ?_, hH,
    fun a c => ⟨hconj a α hα c, ?_⟩, fun _ hK => ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [nSL, CharTwo.neg_eq]
  · rw [units_map_entrywiseHom_eq_baseChangeGL_self, baseChangeGL_rootSL2_of_charTwo σ hα]
  · rw [hconj a (-α) (IsRoot.neg hα) c]
    congr 2
    simp only [rootChar, Pi.neg_apply, zpow_neg, Finset.prod_inv_distrib]
  · have h4 := exists_finset_card_four hK
    obtain ⟨-, hsimple, -⟩ :=
      CFSG.LinearGroups.linear_projective_simple (K := K) (n := 2) le_rfl (Or.inr h4)
    have : IsSimpleGroup (SL2 K) :=
      (CFSG.Walter.psl2MulEquivSL2OfCharTwo (K := K)).symm.isSimpleGroup
    have : Group.IsPerfect (SL2 K) := CFSG.LinearGroups.special_linear_dimension_two_perfect h4
    refine ⟨e.symm.isSimpleGroup, Group.IsPerfect.ofSurjective (f := e.toMonoidHom) e.surjective,
      e (uSL 1), e (vSL 1), fun h => uSL_mul_vSL_ne (K := K) ?_⟩
    rw [← map_mul, ← map_mul] at h
    exact e.injective h

end CFSG.RankThree.Chevalley
