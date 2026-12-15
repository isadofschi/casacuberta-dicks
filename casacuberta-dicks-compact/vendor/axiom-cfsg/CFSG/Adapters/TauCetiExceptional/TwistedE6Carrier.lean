/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/TwistedE6Carrier.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellPoints
public import CFSG.Adapters.TauCetiExceptional.TwistedBlock
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Block
public import CFSG.Adapters.TauCetiExceptional.TwistedEndgame
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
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
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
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
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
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

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley TauCeti BigCell
open CFSG.TauCetiBridge.Minuscule

structure E6PushDown
    (L : Type) [Field L] where
  π : ↥(E6DoubledMinuscule.points L) →* ModGL .E6 L
  π_u : ∀ (i : Fin 6) (c : L),
    π (E6DoubledMinuscule.rootSubgroupPoints (.inl i) L (Multiplicative.ofAdd c)) =
      xUnit .E6 L i c
  π_v : ∀ (i : Fin 6) (c : L),
    π (E6DoubledMinuscule.rootSubgroupPoints (.inr i) L (Multiplicative.ofAdd c)) =
      yUnit .E6 L i c
  zeros : ∀ (z : ↥(E6DoubledMinuscule.points L))
    (P : MvPolynomial (Fin (nLab .E6) × Fin (nLab .E6)) ℤ), VanishesOnRat .E6 P →
      evalMat (natMat .E6 L (π z : Module.End L (RootModule .E6 L))) P = 0
  ker_iff : ∀ z : ↥(E6DoubledMinuscule.points L), π z = 1 ↔ ∀ i,
    (((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) * e6E L i =
      e6E L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L)) ∧
    (((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) * e6F L i =
      e6F L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L))

namespace E6PushDown

variable {L : Type} [Field L] (P : E6PushDown L)

abbrev u (i : Fin 6) (c : L) : ↥(E6DoubledMinuscule.points L) :=
  E6DoubledMinuscule.rootSubgroupPoints (.inl i) L (Multiplicative.ofAdd c)

abbrev v (i : Fin 6) (c : L) : ↥(E6DoubledMinuscule.points L) :=
  E6DoubledMinuscule.rootSubgroupPoints (.inr i) L (Multiplicative.ofAdd c)

theorem coe_u (i : Fin 6) (c : L) :
    (((u i c : ↥(E6DoubledMinuscule.points L)) : Matrix.GeneralLinearGroup (Fin 54) L) :
      Matrix (Fin 54) (Fin 54) L) = 1 + c • e6E L i := by
  rw [E6DoubledMinuscule.coe_rootSubgroupPoints_eq_one_add_smul, toAdd_ofAdd]
  rfl

theorem coe_v (i : Fin 6) (c : L) :
    (((v i c : ↥(E6DoubledMinuscule.points L)) : Matrix.GeneralLinearGroup (Fin 54) L) :
      Matrix (Fin 54) (Fin 54) L) = 1 + c • e6F L i := by
  rw [E6DoubledMinuscule.coe_rootSubgroupPoints_eq_one_add_smul, toAdd_ofAdd]
  rfl

theorem commute_of_commute_one_add {M E : Matrix (Fin 54) (Fin 54) L}
    (h : M * (1 + E) = (1 + E) * M) : M * E = E * M := by
  rw [Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, Matrix.one_mul] at h
  exact add_left_cancel h

theorem commute_diag_of {M : Matrix (Fin 54) (Fin 54) L}
    (h : ∀ i, M * e6E L i = e6E L i * M ∧ M * e6F L i = e6F L i * M) (i : Fin (Tag.rank .E6)) :
    M * Matrix.diagonal (fun a => (e6Wt a i : L)) =
      Matrix.diagonal (fun a => (e6Wt a i : L)) * M := by
  have h1 : M * (e6E L i * e6F L i) = e6E L i * e6F L i * M := by
    rw [← Matrix.mul_assoc, (h i).1, Matrix.mul_assoc, (h i).2, Matrix.mul_assoc]
  have h3 : M * (e6F L i * e6E L i) = e6F L i * e6E L i * M := by
    rw [← Matrix.mul_assoc, (h i).2, Matrix.mul_assoc, (h i).1, Matrix.mul_assoc]
  rw [← e6E_comm L i, Matrix.mul_sub, Matrix.sub_mul, h1, h3]

theorem mem_center_of_commute (h2 : (2 : L) ≠ 0) {z : ↥(E6DoubledMinuscule.points L)}
    (h : ∀ i, ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) *
        e6E L i = e6E L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) :
          Matrix (Fin 54) (Fin 54) L) ∧
      ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) * e6F L i =
        e6F L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L)) :
    z ∈ Subgroup.center ↥(E6DoubledMinuscule.points L) := by
  have hdiag : ∀ a b, a ≠ b →
      ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) a b = 0 :=
    fun a b hab => e6_isDiag_of_commute h2 (commute_diag_of h) hab
  rw [Subgroup.mem_center_iff]
  intro w
  refine Subtype.ext (Units.ext ?_)
  simp only [Subgroup.coe_mul, Units.val_mul]
  exact (commute_of_diag e6Blk hdiag
    (fun a b hab => e6_diag_eq_of_commute hdiag (fun i => (h i).1) (fun i => (h i).2) hab)
    (e6d_points_isBlockDiag L _ w.2)).symm

theorem π_eq_one_of_mem_center {z : ↥(E6DoubledMinuscule.points L)}
    (hz : z ∈ Subgroup.center ↥(E6DoubledMinuscule.points L)) : P.π z = 1 := by
  rw [P.ker_iff]
  intro i
  have hu := congrArg (fun w : ↥(E6DoubledMinuscule.points L) =>
    ((w : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L))
    (Subgroup.mem_center_iff.1 hz (u i 1))
  have hv := congrArg (fun w : ↥(E6DoubledMinuscule.points L) =>
    ((w : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L))
    (Subgroup.mem_center_iff.1 hz (v i 1))
  simp only [Subgroup.coe_mul, Units.val_mul] at hu hv
  rw [coe_u, one_smul] at hu
  rw [coe_v, one_smul] at hv
  exact ⟨commute_of_commute_one_add hu.symm, commute_of_commute_one_add hv.symm⟩

@[expose] def blockCarrier (h2 : (2 : L) ≠ 0) : BlockCarrier .E6 L 54 2 where
  C := E6DoubledMinuscule.points L
  π := P.π
  u := u
  v := v
  E := e6E L
  F := e6F L
  coe_u := coe_u
  coe_v := coe_v
  u_add i c d := by simp only [u, ofAdd_add, map_mul]
  v_add i c d := by simp only [v, ofAdd_add, map_mul]
  π_u i c := P.π_u i c
  π_v i c := P.π_v i c
  blk := e6Blk
  block z := e6d_points_isBlockDiag L _ z.2
  ker_diag z hz _ _ hab := e6_isDiag_of_commute h2 (commute_diag_of ((P.ker_iff z).1 hz)) hab
  ker_center z hz := mem_center_of_commute h2 ((P.ker_iff z).1 hz)
  wt := e6Wt
  wt_mem := e6Wt_mem
  comm := e6E_comm L
  comm_HE := e6E_commH L
  E_ne := e6E_ne_zero L
  cartan_off := cartan_E6_off
  excl := fun π' hc h => e6_excl π' hc h

end E6PushDown

end CFSG.TauCetiBridge.Twisted
