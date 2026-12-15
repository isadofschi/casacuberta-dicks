/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/TwistedE6Push.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellPoints
public import CFSG.Adapters.TauCetiExceptional.Interface
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdCarrier
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdKer
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjSigns
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Adapters.TauCetiExceptional.MinusculeE6
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Adapters.TauCetiExceptional.MinusculeSignsE
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Block
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Bridge
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Carrier
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Dual
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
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
public import CFSG.LieType.Steinberg.Minuscule.Form
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.Valid
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.Twist
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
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
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.Domain
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.E6.DoubledMinuscule.Generation
public import TauCeti.Algebra.Lie.E6.DoubledMinuscule.IntegralMatrix
public import TauCeti.Algebra.Lie.E6.Minuscule.Generation
public import TauCeti.Algebra.Lie.E7.Minuscule.Carrier
public import TauCeti.Algebra.Lie.E7.Minuscule.Generation
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.LinearAlgebra.TensorProduct.Separation

public noncomputable section

namespace CFSG.TauCetiBridge.Twisted

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule TauCeti
open CFSG.TauCetiBridge.Minuscule

variable {S : AdjSigns .E6} (hS : S.check e6Data = true) (L : Type) [Field L]

theorem ulRange_isZeroOfIdentities
    (z : Matrix.GeneralLinearGroup (Fin 27) L)
    (hz : z ∈ ulRange L) :
    IsZeroOfIdentities e6Data_valid e6Match.lab (z : Matrix (Fin 27) (Fin 27) L) :=
  fun P hP => ulRange_isZero L hz P hP

abbrev e6Ad :
    ↥(TauCeti.E6DoubledMinuscule.points L) →* ModGL .E6 L :=
  (adCarrier e6Data_valid posDef_cartan_E6 hS e6Match.lab L (ulRange L)
    (ulRange_isZeroOfIdentities L)).comp (ulHom L).rangeRestrict

theorem e6Ad_inl
    (i : Fin 6) (c : L) :
    e6Ad hS L (TauCeti.E6DoubledMinuscule.rootSubgroupPoints (.inl i) L
      (Multiplicative.ofAdd c)) = xUnit .E6 L i c := by
  have hmem : toMat e6Match.lab L (rootUnit e6Data_valid L (Pi.single (e6Match.node i) 1) c) ∈
      ulRange L := by
    rw [← e6_rootSubgroupPoints_inl, ← ulHom_rootSubgroupPoints]
    exact ⟨_, rfl⟩
  have e : (ulHom L).rangeRestrict (TauCeti.E6DoubledMinuscule.rootSubgroupPoints (.inl i) L
      (Multiplicative.ofAdd c)) = ⟨_, hmem⟩ :=
    Subtype.ext ((ulHom_rootSubgroupPoints L _ _).trans (e6_rootSubgroupPoints_inl L i c))
  rw [MonoidHom.comp_apply, e, adCarrier_rootUnit_single e6Data_valid posDef_cartan_E6 hS
    e6Match.lab L (ulRange L) (ulRange_isZeroOfIdentities L) (e6Match.node i) c hmem,
    e6Match_node]

theorem e6Ad_inr
    (i : Fin 6) (c : L) :
    e6Ad hS L (TauCeti.E6DoubledMinuscule.rootSubgroupPoints (.inr i) L
      (Multiplicative.ofAdd c)) = yUnit .E6 L i c := by
  have hmem : toMat e6Match.lab L (rootUnit e6Data_valid L (-Pi.single (e6Match.node i) 1) c) ∈
      ulRange L := by
    rw [← e6_rootSubgroupPoints_inr, ← ulHom_rootSubgroupPoints]
    exact ⟨_, rfl⟩
  have e : (ulHom L).rangeRestrict (TauCeti.E6DoubledMinuscule.rootSubgroupPoints (.inr i) L
      (Multiplicative.ofAdd c)) = ⟨_, hmem⟩ :=
    Subtype.ext ((ulHom_rootSubgroupPoints L _ _).trans (e6_rootSubgroupPoints_inr L i c))
  rw [MonoidHom.comp_apply, e, adCarrier_rootUnit_neg_single e6Data_valid posDef_cartan_E6 hS
    e6Match.lab L (ulRange L) (ulRange_isZeroOfIdentities L) (e6Match.node i) c hmem,
    e6Match_node]

theorem e6Ad_zeros
    (z : ↥(TauCeti.E6DoubledMinuscule.points L))
    (P : MvPolynomial (Fin (BigCell.nLab .E6) × Fin (BigCell.nLab .E6)) ℤ)
    (hP : BigCell.VanishesOnRat .E6 P) :
    BigCell.evalMat (BigCell.natMat .E6 L (e6Ad hS L z : Module.End L (RootModule .E6 L))) P =
      0 :=
  vanishes_adCarrier e6Data_valid posDef_cartan_E6 hS e6Match.lab L (ulRange L)
    (ulRange_isZeroOfIdentities L) _ P hP

theorem toMat_e6_rootUnit_single_eq
    (i : Fin (Tag.rank .E6)) :
    ((toMat e6Match.lab L (rootUnit e6Data_valid L (Pi.single i 1) 1) :
      Matrix.GeneralLinearGroup (Fin 27) L) : Matrix (Fin 27) (Fin 27) L) =
        1 + (E6Minuscule.raisingMatrix i).map (Int.cast : ℤ → L) := by
  obtain ⟨j, rfl⟩ : ∃ j : Fin 6, j = i := ⟨i, rfl⟩
  have h := e6_rootSubgroupPoints_inl L j 1
  rw [e6Match_node] at h
  rw [← h, E6Minuscule.coe_rootSubgroupPoints_inl, toAdd_ofAdd, one_smul,
    raisingMatrix_eq_weightTable]

theorem toMat_e6_rootUnit_neg_single_eq
    (i : Fin (Tag.rank .E6)) :
    ((toMat e6Match.lab L (rootUnit e6Data_valid L (-Pi.single i 1) 1) :
      Matrix.GeneralLinearGroup (Fin 27) L) : Matrix (Fin 27) (Fin 27) L) =
        1 + (E6Minuscule.loweringMatrix i).map (Int.cast : ℤ → L) := by
  obtain ⟨j, rfl⟩ : ∃ j : Fin 6, j = i := ⟨i, rfl⟩
  have h := e6_rootSubgroupPoints_inr L j 1
  rw [e6Match_node] at h
  rw [← h, E6Minuscule.coe_rootSubgroupPoints_inr, toAdd_ofAdd, one_smul,
    loweringMatrix_eq_weightTable]

@[expose] def e6PushDown :
    E6PushDown L where
  π := e6Ad e6Signs_check L
  π_u := e6Ad_inl e6Signs_check L
  π_v := e6Ad_inr e6Signs_check L
  zeros := e6Ad_zeros e6Signs_check L
  ker_iff z := by
    rw [commute_iff_ulBlock]
    refine (adCarrier_eq_one_iff' e6Data_valid e6Match.lab L posDef_cartan_E6 e6Signs_check
      (ulRange L) (ulRange_isZeroOfIdentities L) ((ulHom L).rangeRestrict z)).trans
        (forall_congr' fun i => ?_)
    rw [toMat_e6_rootUnit_single_eq, toMat_e6_rootUnit_neg_single_eq, MonoidHom.coe_rangeRestrict,
      coe_ulHom]
    simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, Matrix.one_mul, add_right_inj]

theorem twistedBridge_twistedE6
    : TwistedBridge .E6 LieTypeIndex.twistedE6 :=
  twistedBridge_twistedE6_of fun q hv _ => e6PushDown (e6Closure q hv)

end CFSG.TauCetiBridge.Twisted
