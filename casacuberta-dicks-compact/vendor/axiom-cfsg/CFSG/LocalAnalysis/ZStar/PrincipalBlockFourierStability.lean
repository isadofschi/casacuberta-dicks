/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/PrincipalBlockFourierStability.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.BrauerPrincipal
public import CFSG.LocalAnalysis.ZStar.BrauerProjection
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.ComponentIntegralLattice
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.ModularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.OddFourierProjectors
public import CFSG.LocalAnalysis.ZStar.OddNormalBlock
public import CFSG.LocalAnalysis.ZStar.OddRootResidue
public import CFSG.LocalAnalysis.ZStar.PadicBlockField
public import CFSG.LocalAnalysis.ZStar.PadicBlockLift
public import CFSG.LocalAnalysis.ZStar.PadicBlockProperties
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCharacterStability
public import CFSG.LocalAnalysis.ZStar.TwoAdicWedderburn
public import CFSG.LocalAnalysis.ZStar.WedderburnBlock
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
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
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG

namespace ZStar.PrincipalBlockFourierStability

open ZStar.AbstractStepV
open ZStar.BrauerPrincipal
open ZStar.ComponentIntegralLattice
open ZStar.Helpers
open ZStar.ModularBrauerQuotient
open ZStar.OddFourierProjectors
open ZStar.OddRootResidue
open ZStar.PadicBlockField
open ZStar.PadicBlockLift
open ZStar.PadicBlockProperties
open ZStar.PrincipalBlockCharacterStability
open ZStar.PrincipalBlockKernel
open ZStar.TwoAdicWedderburn
open ZStar.WedderburnBlock

noncomputable section

universe u

variable {G : Type u} [Group G] [Fintype G]

attribute [local instance 2000] CommRing.toCommSemiring

noncomputable def principalBlockO2 :
    MonoidAlgebra OddRootResidue.O2 G :=
  MonoidAlgebra.mapRingHom G OddRootResidue.padicIntToO2
    (principalBlockPadic (G := G))

private theorem principalBlockO2_map_algebraMap :
    MonoidAlgebra.mapRingHom G
        (algebraMap OddRootResidue.O2 TwoAdicComplex)
        (principalBlockO2 (G := G)) =
      principalBlockTwoAdic (G := G) := by
  ext g
  simp [principalBlockO2, principalBlockTwoAdic]

theorem principalBlockO2_map_residue :
    MonoidAlgebra.mapRingHom G
        (IsLocalRing.residue OddRootResidue.O2)
        (principalBlockO2 (G := G)) =
      MonoidAlgebra.mapRingHom G OddRootResidue.zmod2ToResidue
        (principalBlockCandidate G) := by
  ext g
  simp only [principalBlockO2, MonoidAlgebra.coeff_mapRingHom,
    OddRootResidue.residue_padicIntToO2]
  congr 1
  rw [← OddRootResidue.toZModPow_one_eq_toZMod]
  exact toZModPow_one_principalBlockPadic_coeff g

private theorem componentRepresentation_asAlgebraHom_eq
    (D : Decomposition G) (i : Fin D.blockCount)
    (a : MonoidAlgebra TwoAdicComplex G) :
    (componentRepresentation D i).asAlgebraHom a =
      Matrix.toLinAlgEquiv' (D.equiv a i) := by
  apply DFunLike.congr_fun (f := (componentRepresentation D i).asAlgebraHom)
      (g := Matrix.toLinAlgEquiv'.toAlgHom.comp (componentAlgHom D i))
      ?_ a
  apply MonoidAlgebra.algHom_ext
  · intro g
    rw [Representation.asAlgebraHom_single_one]
    exact componentRepresentation_apply D i g
  · ext

private theorem componentIntegral_asAlgebraHom_coe
    (D : Decomposition G) (i : Fin D.blockCount)
    (a : MonoidAlgebra OddRootResidue.O2 G)
    (x : componentOrbitLattice D i) :
    ((((componentIntegralRepresentation D i).asAlgebraHom a) x :
        componentOrbitLattice D i) :
      Fin (D.blockSize i) → TwoAdicComplex) =
      (componentRepresentation D i).asAlgebraHom
        (MonoidAlgebra.mapRingHom G
          (algebraMap OddRootResidue.O2 TwoAdicComplex) a) x := by
  induction a using MonoidAlgebra.induction_on with
  | of g =>
      simp
  | add a b ha hb =>
      simpa only [map_add, LinearMap.add_apply, Submodule.coe_add,
        Pi.add_apply] using congrArg₂ (· + ·) ha hb
  | smul r a ha =>
      have hmap :
          MonoidAlgebra.mapRingHom G
              (algebraMap OddRootResidue.O2 TwoAdicComplex) (r • a) =
            (algebraMap OddRootResidue.O2 TwoAdicComplex r) •
              MonoidAlgebra.mapRingHom G
                (algebraMap OddRootResidue.O2 TwoAdicComplex) a := by
        ext g
        simp
      rw [map_smul, LinearMap.smul_apply, hmap, map_smul,
        LinearMap.smul_apply]
      change (algebraMap OddRootResidue.O2 TwoAdicComplex r) •
          ((((componentIntegralRepresentation D i).asAlgebraHom a) x :
            componentOrbitLattice D i) :
            Fin (D.blockSize i) → TwoAdicComplex) =
        (algebraMap OddRootResidue.O2 TwoAdicComplex r) •
          ((componentRepresentation D i).asAlgebraHom
            (MonoidAlgebra.mapRingHom G
              (algebraMap OddRootResidue.O2 TwoAdicComplex) a) x)
      exact congrArg
        ((algebraMap OddRootResidue.O2 TwoAdicComplex r) • ·) ha

private theorem componentRepresentation_principalBlockTwoAdic
    (D : Decomposition G) (i : Fin D.blockCount)
    (hi : i ∈ selectedIndices D.equiv
      (principalBlockTwoAdic (G := G))) :
    (componentRepresentation D i).asAlgebraHom
        (principalBlockTwoAdic (G := G)) = 1 := by
  have hi' := mem_selectedIndices.mp hi
  rw [componentRepresentation_asAlgebraHom_eq]
  rw [hi', map_one]

theorem componentIntegralRepresentation_principalBlockO2
    (D : Decomposition G) (i : Fin D.blockCount)
    (hi : i ∈ selectedIndices D.equiv
      (principalBlockTwoAdic (G := G))) :
    (componentIntegralRepresentation D i).asAlgebraHom
        (principalBlockO2 (G := G)) = 1 := by
  apply LinearMap.ext
  intro x
  apply Subtype.ext
  change ((((componentIntegralRepresentation D i).asAlgebraHom
      (principalBlockO2 (G := G))) x : componentOrbitLattice D i) :
        Fin (D.blockSize i) → TwoAdicComplex) = x
  rw [componentIntegral_asAlgebraHom_coe,
    principalBlockO2_map_algebraMap]
  have h := congrArg
    (fun f : Module.End TwoAdicComplex
        (Fin (D.blockSize i) → TwoAdicComplex) ↦ f x)
    (componentRepresentation_principalBlockTwoAdic D i hi)
  simpa using h

end

end ZStar.PrincipalBlockFourierStability

end CFSG
