/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/SteinbergBIRootSL2Tools.lean`.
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
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.D4TripleA2Lemmas
public import CFSG.LieType.Chevalley.E6GraphInvertedRootRotation
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LangRootRankOneTorus
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartB
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.CentralSL2Semilinear
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Chevalley.EvenPinnedRootSL2
public import CFSG.RankThree.Classical.SL2SemilinearRoots
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.Reconstruction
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
public import Mathlib.FieldTheory.Fixed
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
open CFSG.RankThree.Classical

variable {τ : Tag} {K : Type} [Field K]

theorem rootSL2_injective_of_field (β : Fin τ.rank → ℤ) : Function.Injective (rootSL2 τ K β) := by
  by_cases hK : ringChar K = 2
  · have : CharP K 2 := ringChar.of_eq hK
    intro A B h
    rw [rootSL2_apply, rootSL2_apply] at h
    exact simpleRootSL2_injective_of_charTwo _ (by simpa using h)
  · exact ((exceptional_Lang_root_rank_one_data τ K β).2.2.2.2.2.2.2.1 hK).1

theorem range_rootSL2_of_isRoot {β : Fin τ.rank → ℤ} (hβ : IsRoot τ β) :
    (rootSL2 τ K β).range = rootSubgroup τ K β ⊔ rootSubgroup τ K (-β) :=
  (exceptional_Lang_root_rank_one_torus_transport τ K hβ).1

@[expose] def rootSL2Equiv {β : Fin τ.rank → ℤ} (hβ : IsRoot τ β) :
    SL2 K ≃* (rootSubgroup τ K β ⊔ rootSubgroup τ K (-β) : Subgroup (ModGL τ K)) :=
  (MonoidHom.ofInjective (rootSL2_injective_of_field β)).trans
    (MulEquiv.subgroupCongr (range_rootSL2_of_isRoot hβ))

theorem coe_rootSL2Equiv {β : Fin τ.rank → ℤ} (hβ : IsRoot τ β) (A : SL2 K) :
    (rootSL2Equiv hβ A : ModGL τ K) = rootSL2 τ K β A :=
  rfl

theorem baseChangeGL_weylElt_one {L : Type} [Field L] (f : K →+* L) (i : Fin τ.rank) :
    baseChangeGL f (weylElt τ K i 1) = weylElt τ L i 1 :=
  Units.ext ((baseChange_baseChangeEnd f _).unique (BaseChange.weylElt_one (f := f) i))

theorem baseChangeGL_pinnedWeyl {L : Type} [Field L] (f : K →+* L) (β : Fin τ.rank → ℤ) :
    baseChangeGL f (pinnedWeyl τ K β) = pinnedWeyl τ L β :=
  Units.ext ((baseChange_baseChangeEnd f _).unique
    (baseChange_prod_reverse_weylElt (τ := τ) f (pinnedData τ β).2.1))

theorem baseChangeGL_simpleRootSL2_of_field {L : Type} [Field L] (f : K →+* L) (i : Fin τ.rank)
    (A : SL2 K) :
    baseChangeGL f (simpleRootSL2 τ K i A) =
      simpleRootSL2 τ L i (Matrix.SpecialLinearGroup.map f A) := by
  have h : (baseChangeGL f).comp (simpleRootSL2 τ K i) =
      (simpleRootSL2 τ L i).comp (Matrix.SpecialLinearGroup.map f) :=
    MonoidHom.eq_of_eqOn_dense sl2_closure_upper_lower fun g hg => by
      rcases hg with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · change baseChangeGL f (simpleRootSL2 τ K i (uSL c)) =
          simpleRootSL2 τ L i (Matrix.SpecialLinearGroup.map f (uSL c))
        rw [simpleRootSL2_uSL, baseChangeGL_xUnit, map_uSL, simpleRootSL2_uSL]
      · change baseChangeGL f (simpleRootSL2 τ K i (vSL c)) =
          simpleRootSL2 τ L i (Matrix.SpecialLinearGroup.map f (vSL c))
        rw [simpleRootSL2_vSL, baseChangeGL_yUnit, map_vSL, simpleRootSL2_vSL]
  exact DFunLike.congr_fun h A

theorem baseChangeGL_rootSL2_of_field {L : Type} [Field L] (f : K →+* L) (β : Fin τ.rank → ℤ)
    (A : SL2 K) :
    baseChangeGL f (rootSL2 τ K β A) = rootSL2 τ L β (Matrix.SpecialLinearGroup.map f A) := by
  rw [rootSL2_apply, rootSL2_apply, map_mul, map_mul, map_inv, baseChangeGL_pinnedWeyl,
    baseChangeGL_simpleRootSL2_of_field]

theorem entrywise_rootSL2_of_field (σ : K →+* K) (β : Fin τ.rank → ℤ) (A : SL2 K) :
    Units.map (entrywiseHom σ) (rootSL2 τ K β A) =
      rootSL2 τ K β (Matrix.SpecialLinearGroup.map σ A) := by
  rw [units_map_entrywiseHom_eq_baseChangeGL_self]
  exact baseChangeGL_rootSL2_of_field σ β A

theorem rootChar_neg' (a : Fin τ.rank → Kˣ) (β : Fin τ.rank → ℤ) :
    rootChar a (-β) = (rootChar a β)⁻¹ := by
  rw [show -β = 0 - β by rw [zero_sub], rootChar_sub, rootChar_zero, one_mul]

theorem rootDiagUnit_conj_rootSL2 (a : Fin τ.rank → Kˣ) {β : Fin τ.rank → ℤ}
    (hβ : IsRoot τ β) (A : SL2 K) :
    rootDiagUnit τ a * rootSL2 τ K β A * (rootDiagUnit τ a)⁻¹ =
      rootSL2 τ K β (conjSL (diagUnitOne (rootChar a β)) A) := by
  obtain ⟨ε, -, hv⟩ := exists_rootSL2_vSL_eq (K := K) hβ
  have h : (MulAut.conj (rootDiagUnit τ a)).toMonoidHom.comp (rootSL2 τ K β) =
      (rootSL2 τ K β).comp (conjSL (diagUnitOne (rootChar a β))) :=
    MonoidHom.eq_of_eqOn_dense sl2_closure_upper_lower fun g hg => by
      rcases hg with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · rw [MonoidHom.comp_apply, MonoidHom.comp_apply, conjSL_sl2Upper,
          MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
        change rootDiagUnit τ a * rootSL2 τ K β (uSL c) * (rootDiagUnit τ a)⁻¹ =
          rootSL2 τ K β (uSL ((rootChar a β : K) * c))
        rw [rootSL2_uSL_eq, rootSL2_uSL_eq, rootDiagUnit_conj_pinnedX a hβ, mul_smul_comm]
      · rw [MonoidHom.comp_apply, MonoidHom.comp_apply, conjSL_sl2Lower,
          MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
        change rootDiagUnit τ a * rootSL2 τ K β (vSL c) * (rootDiagUnit τ a)⁻¹ =
          rootSL2 τ K β (vSL (((rootChar a β)⁻¹ : Kˣ) * c))
        rw [hv, hv, rootDiagUnit_conj_pinnedX a (IsRoot.neg hβ), rootChar_neg']
        ring_nf
  exact DFunLike.congr_fun h A

theorem diagUnitOne_mul (a b : Kˣ) : diagUnitOne a * diagUnitOne b = diagUnitOne (a * b) := by
  ext i j
  rw [Units.val_mul, coe_diagUnitOne, coe_diagUnitOne, coe_diagUnitOne]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem diagUnitOne_one : diagUnitOne (1 : Kˣ) = 1 := by
  ext i j
  rw [coe_diagUnitOne]
  fin_cases i <;> fin_cases j <;> simp

theorem conjSL_diagUnitOne_mul (a b : Kˣ) (A : SL2 K) :
    conjSL (diagUnitOne a) (conjSL (diagUnitOne b) A) = conjSL (diagUnitOne (a * b)) A := by
  rw [← conjSL_mul, diagUnitOne_mul]

theorem conjSL_diagUnitOne_one (A : SL2 K) : conjSL (diagUnitOne (1 : Kˣ)) A = A := by
  rw [diagUnitOne_one, conjSL_one]

theorem exists_unit_zsmul_eq_mul {ε : ℤ} (hε : ε = 1 ∨ ε = -1) :
    ∃ u : Kˣ, u * u = 1 ∧ ∀ z : K, ε • z = (u : K) * z := by
  rcases hε with rfl | rfl
  · exact ⟨1, mul_one 1, fun z => by simp⟩
  · exact ⟨-1, by simp, fun z => by simp⟩

theorem conj_rootSL2_mem {n : ModGL τ K} (hn : n ∈ monomialSubgroup τ K) {w : WeylGroup τ}
    (hw : MapsRootLines n w) {β γ : Fin τ.rank → ℤ} (hβ : IsRoot τ β) (hγ : w • β = γ)
    (A : SL2 K) : n * rootSL2 τ K β A * n⁻¹ ∈ rootSubgroup τ K γ ⊔ rootSubgroup τ K (-γ) := by
  have hπ : weylQuotientHom τ K ⟨n, hn⟩ = w := weylQuotientHom_eq hw
  have hle : rootSubgroup τ K β ⊔ rootSubgroup τ K (-β) ≤
      (rootSubgroup τ K γ ⊔ rootSubgroup τ K (-γ)).comap (MulAut.conj n).toMonoidHom := by
    refine sup_le ((Subgroup.closure_le _).2 ?_) ((Subgroup.closure_le _).2 ?_)
    · rintro _ ⟨c, rfl⟩
      obtain ⟨μ, hμ⟩ := monomial_conj_pinnedX hn hβ
      rw [SetLike.mem_coe, Subgroup.mem_comap, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, hμ,
        hπ, hγ]
      exact Subgroup.mem_sup_left (Subgroup.subset_closure ⟨_, rfl⟩)
    · rintro _ ⟨c, rfl⟩
      obtain ⟨μ, hμ⟩ := monomial_conj_pinnedX hn (IsRoot.neg hβ)
      rw [SetLike.mem_coe, Subgroup.mem_comap, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, hμ,
        hπ, smul_neg, hγ]
      exact Subgroup.mem_sup_right (Subgroup.subset_closure ⟨_, rfl⟩)
  have hA : rootSL2 τ K β A ∈ rootSubgroup τ K β ⊔ rootSubgroup τ K (-β) := by
    rw [← range_rootSL2_of_isRoot hβ]
    exact ⟨A, rfl⟩
  exact hle hA

theorem exists_conj_rootSL2_eq {n : ModGL τ K} (hn : n ∈ monomialSubgroup τ K)
    {w : WeylGroup τ} (hw : MapsRootLines n w) {β γ : Fin τ.rank → ℤ} (hβ : IsRoot τ β)
    (hγ : w • β = γ) :
    ∃ s : Kˣ, ∀ A : SL2 K, n * rootSL2 τ K β A * n⁻¹ =
      rootSL2 τ K γ (conjSL (diagUnitOne s) A) := by
  have hγr : IsRoot τ γ := hγ ▸ IsRoot.smul hβ w
  have hπ : weylQuotientHom τ K ⟨n, hn⟩ = w := weylQuotientHom_eq hw
  obtain ⟨μ, hμ⟩ := monomial_conj_pinnedX hn hβ
  obtain ⟨μ', hμ'⟩ := monomial_conj_pinnedX hn (IsRoot.neg hβ)
  rw [hπ, hγ] at hμ
  rw [hπ, smul_neg, hγ] at hμ'
  obtain ⟨uβ, -, huβ⟩ := exists_unit_zsmul_eq_mul (K := K) (pinnedSign_eq τ β)
  obtain ⟨uγ, huγ, huγ'⟩ := exists_unit_zsmul_eq_mul (K := K) (pinnedSign_eq τ γ)
  obtain ⟨eβ, heβ, hvβ⟩ := exists_rootSL2_vSL_eq (K := K) hβ
  obtain ⟨eγ, heγ, hvγ⟩ := exists_rootSL2_vSL_eq (K := K) hγr
  let conjHom : SL2 K →* (rootSubgroup τ K γ ⊔ rootSubgroup τ K (-γ) : Subgroup (ModGL τ K)) :=
    ((MulAut.conj n).toMonoidHom.comp (rootSL2 τ K β)).codRestrict _
      (conj_rootSL2_mem hn hw hβ hγ)
  let T : SL2 K →* SL2 K := (rootSL2Equiv (K := K) hγr).symm.toMonoidHom.comp conjHom
  have hT : ∀ A, rootSL2 τ K γ (T A) = n * rootSL2 τ K β A * n⁻¹ := fun A => by
    rw [← coe_rootSL2Equiv hγr]
    change (((rootSL2Equiv hγr) ((rootSL2Equiv hγr).symm (conjHom A)) : ModGL τ K)) = _
    rw [MulEquiv.apply_symm_apply]
    rfl
  set s : Kˣ := uγ * μ * uβ with hs
  set s' : Kˣ := Units.mkOfMulEqOne eγ eγ heγ * μ' * Units.mkOfMulEqOne eβ eβ heβ with hs'
  have hu : ∀ c, T (sl2Upper K c) = sl2Upper K (s * (RingEquiv.refl K) c) := fun c => by
    apply rootSL2_injective_of_field γ
    rw [hT]
    change n * rootSL2 τ K β (uSL c) * n⁻¹ = rootSL2 τ K γ (uSL ((s : K) * c))
    rw [rootSL2_uSL_eq, rootSL2_uSL_eq, hμ, huβ, huγ', hs]
    congr 1
    have huγK : (uγ : K) * uγ = 1 := by rw [← Units.val_mul, huγ, Units.val_one]
    simp only [Units.val_mul]
    linear_combination (μ * uβ * c : K) * huγK.symm
  have hl : ∀ c, T (sl2Lower K c) = sl2Lower K (s' * (RingEquiv.refl K) c) := fun c => by
    apply rootSL2_injective_of_field γ
    rw [hT]
    change n * rootSL2 τ K β (vSL c) * n⁻¹ = rootSL2 τ K γ (vSL ((s' : K) * c))
    rw [hvβ, hvγ, hμ', hs']
    congr 1
    simp only [Units.val_mul, Units.val_mkOfMulEqOne]
    linear_combination (μ' * eβ * c : K) * heγ.symm
  obtain ⟨-, M, hM, hTA⟩ := sl2_semilinear_root_compatibility (RingEquiv.refl K) s s' T hu hl
  have hMd : M = diagUnitOne s := Units.ext (by rw [hM, coe_diagUnitOne])
  subst hMd
  refine ⟨s, fun A => ?_⟩
  rw [← hT]
  congr 1
  apply Subtype.ext
  rw [hTA, coe_conjSL]
  congr 2

end CFSG.RankThree.Chevalley
