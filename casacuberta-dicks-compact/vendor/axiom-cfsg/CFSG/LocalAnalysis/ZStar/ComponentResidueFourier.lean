/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/ComponentResidueFourier.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.BrauerBlockLift
public import CFSG.LocalAnalysis.ZStar.BrauerCoefficientFormula
public import CFSG.LocalAnalysis.ZStar.BrauerPrincipal
public import CFSG.LocalAnalysis.ZStar.BrauerProjection
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.ComponentIntegralLattice
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.ModularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.OddNormalBlock
public import CFSG.LocalAnalysis.ZStar.OddRootResidue
public import CFSG.LocalAnalysis.ZStar.PadicBlockField
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCharacterStability
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockFourierStability
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockKernel
public import CFSG.LocalAnalysis.ZStar.PrincipalRegularPower
public import CFSG.LocalAnalysis.ZStar.RegularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.RegularIdempotent
public import CFSG.LocalAnalysis.ZStar.TwoAdicWedderburn
public import CFSG.LocalAnalysis.ZStar.WedderburnBlock
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeHom
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG

namespace ZStar.ComponentResidueFourier

open ZStar.ComponentIntegralLattice
open ZStar.Helpers
open ZStar.ModularBrauerQuotient
open ZStar.OddRootResidue
open ZStar.PadicBlockField
open ZStar.PadicBlockLift
open ZStar.PrincipalBlockFourierStability
open ZStar.PrincipalBlockKernel
open ZStar.RegularBrauerQuotient
open ZStar.TwoAdicWedderburn
open ZStar.WedderburnBlock

noncomputable section

universe u

variable {G : Type u} [Group G] [Fintype G]

attribute [local instance 2000] CommRing.toCommSemiring

@[expose] def componentResidueRepresentation
    (D : Decomposition G) (i : Fin D.blockCount) :
    Representation Residue2 G
      (Fin (D.blockSize i) → Residue2) where
  toFun g := Matrix.toLin'
    ((componentIntegralMatrix D i g).map
      (IsLocalRing.residue OddRootResidue.O2))
  map_one' := by
    rw [componentIntegralMatrix_one]
    apply LinearMap.ext
    intro x
    ext j
    simp
  map_mul' g h := by
    rw [componentIntegralMatrix_mul, Matrix.map_mul, Matrix.toLin'_mul]
    exact (Module.End.mul_eq_comp _ _).symm

@[simp]
theorem componentResidueRepresentation_apply
    (D : Decomposition G) (i : Fin D.blockCount) (g : G) :
    componentResidueRepresentation D i g =
      Matrix.toLin'
        ((componentIntegralMatrix D i g).map
          (IsLocalRing.residue OddRootResidue.O2)) :=
  rfl

noncomputable local instance residue2AlgebraZModTwo :
    Algebra (ZMod 2) Residue2 :=
  OddRootResidue.zmod2ToResidue.toAlgebra

@[expose] def componentResidueRepresentationZMod
    (D : Decomposition G) (i : Fin D.blockCount) :
    Representation (ZMod 2) G
      (Fin (D.blockSize i) → Residue2) where
  toFun g := LinearMap.restrictScalars (ZMod 2)
    (componentResidueRepresentation D i g)
  map_one' := by
    apply LinearMap.ext
    intro x
    change componentResidueRepresentation D i 1 x = x
    rw [map_one]
    rfl
  map_mul' g h := by
    apply LinearMap.ext
    intro x
    change componentResidueRepresentation D i (g * h) x =
      componentResidueRepresentation D i g
        (componentResidueRepresentation D i h x)
    rw [map_mul]
    rfl

@[simp]
theorem componentResidueRepresentationZMod_apply
    (D : Decomposition G) (i : Fin D.blockCount) (g : G) :
    componentResidueRepresentationZMod D i g =
      LinearMap.restrictScalars (ZMod 2)
        (Matrix.toLin'
          ((componentIntegralMatrix D i g).map
            (IsLocalRing.residue OddRootResidue.O2))) :=
  rfl

@[simp]
theorem componentResidueRepresentationZMod_apply_vector
    (D : Decomposition G) (i : Fin D.blockCount) (g : G)
    (x : Fin (D.blockSize i) → Residue2) :
    componentResidueRepresentationZMod D i g x =
      Matrix.toLin'
        ((componentIntegralMatrix D i g).map
          (IsLocalRing.residue OddRootResidue.O2)) x :=
  rfl

theorem involutionDifference_componentResidueRepresentationZMod_apply
    (D : Decomposition G) (i : Fin D.blockCount) (w : G)
    (x : Fin (D.blockSize i) → Residue2) :
    involutionDifference (componentResidueRepresentationZMod D i) w x =
      Matrix.toLin'
        ((componentIntegralMatrix D i w).map
          (IsLocalRing.residue OddRootResidue.O2) - 1) x := by
  change Matrix.toLin'
      ((componentIntegralMatrix D i w).map
        (IsLocalRing.residue OddRootResidue.O2)) x - x = _
  rw [map_sub, Matrix.toLin'_one, LinearMap.sub_apply]
  rfl

private theorem representation_asAlgebraHom_eq_sum'
    {k : Type*} [CommSemiring k]
    {X : Type*} [Group X] [Fintype X]
    {W : Type*} [AddCommMonoid W] [Module k W]
    (rho : Representation k X W) (a : MonoidAlgebra k X) :
    rho.asAlgebraHom a = ∑ g : X, a.coeff g • rho g := by
  classical
  rw [Representation.asAlgebraHom_def, MonoidAlgebra.lift_apply]
  apply Finsupp.sum_fintype
  intro g
  exact zero_smul k (rho g)

private theorem componentResidueRepresentationZMod_asAlgebraHom
    (D : Decomposition G) (i : Fin D.blockCount)
    (a : GroupAlgebraTwo G) :
    (componentResidueRepresentationZMod D i).asAlgebraHom a =
      LinearMap.restrictScalars (ZMod 2)
        ((componentResidueRepresentation D i).asAlgebraHom
          (MonoidAlgebra.mapRingHom G OddRootResidue.zmod2ToResidue a)) := by
  rw [representation_asAlgebraHom_eq_sum',
    representation_asAlgebraHom_eq_sum']
  apply LinearMap.ext
  intro x
  simp only [LinearMap.sum_apply, LinearMap.smul_apply,
    LinearMap.restrictScalars_apply, MonoidAlgebra.coeff_mapRingHom,
    componentResidueRepresentationZMod_apply]
  apply Finset.sum_congr rfl
  intro g hg
  rfl

private def componentIntegralAlgebraMatrix
    (D : Decomposition G) (i : Fin D.blockCount)
    (a : MonoidAlgebra OddRootResidue.O2 G) :
    Matrix (Fin (D.blockSize i)) (Fin (D.blockSize i))
      OddRootResidue.O2 :=
  ∑ g : G, a.coeff g • componentIntegralMatrix D i g

private theorem componentIntegralAlgebraMatrix_eq_toMatrix
    (D : Decomposition G) (i : Fin D.blockCount)
    (a : MonoidAlgebra OddRootResidue.O2 G) :
    componentIntegralAlgebraMatrix D i a =
      LinearMap.toMatrix (componentIntegralBasis D i)
        (componentIntegralBasis D i)
        ((componentIntegralRepresentation D i).asAlgebraHom a) := by
  rw [representation_asAlgebraHom_eq_sum']
  apply Matrix.ext
  intro j k
  simp [componentIntegralAlgebraMatrix,
    componentIntegralRepresentation_toMatrix]

private theorem componentResidueRepresentation_asAlgebraHom_map_residue
    (D : Decomposition G) (i : Fin D.blockCount)
    (a : MonoidAlgebra OddRootResidue.O2 G) :
    (componentResidueRepresentation D i).asAlgebraHom
        (MonoidAlgebra.mapRingHom G
          (IsLocalRing.residue OddRootResidue.O2) a) =
      Matrix.toLin'
        ((componentIntegralAlgebraMatrix D i a).map
          (IsLocalRing.residue OddRootResidue.O2)) := by
  have hmap :
      (componentIntegralAlgebraMatrix D i a).map
          (IsLocalRing.residue OddRootResidue.O2) =
        ∑ g : G,
          (IsLocalRing.residue OddRootResidue.O2) (a.coeff g) •
            (componentIntegralMatrix D i g).map
              (IsLocalRing.residue OddRootResidue.O2) := by
    apply Matrix.ext
    intro j k
    simp only [componentIntegralAlgebraMatrix, Matrix.sum_apply,
      Matrix.smul_apply, Matrix.map_apply, map_sum, map_mul, smul_eq_mul]
  rw [representation_asAlgebraHom_eq_sum']
  apply LinearMap.ext
  intro x
  ext j
  rw [hmap]
  simp [Matrix.toLin'_apply]

private theorem selected_componentIntegralAlgebraMatrix_principalBlockO2
    (D : Decomposition G) (i : Fin D.blockCount)
    (hi : i ∈ selectedIndices D.equiv
      (principalBlockTwoAdic (G := G))) :
    componentIntegralAlgebraMatrix D i (principalBlockO2 (G := G)) = 1 := by
  rw [componentIntegralAlgebraMatrix_eq_toMatrix,
    componentIntegralRepresentation_principalBlockO2 D i hi,
    LinearMap.toMatrix_one]

private theorem selected_componentResidueRepresentation_principalBlockResidue
    (D : Decomposition G) (i : Fin D.blockCount)
    (hi : i ∈ selectedIndices D.equiv
      (principalBlockTwoAdic (G := G))) :
    (componentResidueRepresentation D i).asAlgebraHom
        (MonoidAlgebra.mapRingHom G OddRootResidue.zmod2ToResidue
          (principalBlockCandidate G)) = 1 := by
  rw [← principalBlockO2_map_residue,
    componentResidueRepresentation_asAlgebraHom_map_residue,
    selected_componentIntegralAlgebraMatrix_principalBlockO2 D i hi]
  apply LinearMap.ext
  intro x
  ext j
  simp

theorem selected_componentResidueRepresentation_principalBlockActsAsIdentity
    (D : Decomposition G) (i : Fin D.blockCount)
    (hi : i ∈ selectedIndices D.equiv
      (principalBlockTwoAdic (G := G))) :
    PrincipalBlockActsAsIdentity
      (componentResidueRepresentationZMod D i) := by
  change (componentResidueRepresentationZMod D i).asAlgebraHom
      (principalBlockCandidate G) = 1
  rw [componentResidueRepresentationZMod_asAlgebraHom,
    selected_componentResidueRepresentation_principalBlockResidue D i hi]
  apply LinearMap.ext
  intro x
  rfl

end

end ZStar.ComponentResidueFourier

end CFSG
