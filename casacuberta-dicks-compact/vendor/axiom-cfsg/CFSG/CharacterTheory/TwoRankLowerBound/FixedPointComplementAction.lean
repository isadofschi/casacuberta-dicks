/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/FixedPointComplementAction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationSubsetCoordinates
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem smul_mem_fixedPoints_iff {group points : Type*} [Group group] [MulAction group points]
    (element : group) (point : points) :
    element • point ∈ MulAction.fixedPoints group points ↔
      point ∈ MulAction.fixedPoints group points := by
  constructor
  · intro hfixed
    have hequal := MulAction.mem_fixedPoints.mp hfixed element⁻¹
    simp only [inv_smul_smul] at hequal
    exact hequal.symm ▸ hfixed
  · intro hfixed
    exact (MulAction.mem_fixedPoints.mp hfixed element).symm ▸ hfixed

instance fixedPointComplementMulAction {group points : Type*} [Group group] [MulAction group points] :
    MulAction group ((MulAction.fixedPoints group points)ᶜ : Set points) where
  smul := fun element point => ⟨element • point.val, by
    intro hfixed
    exact point.property ((smul_mem_fixedPoints_iff element point.val).mp hfixed)⟩
  one_smul := by intro point; apply Subtype.ext; exact one_smul group point.val
  mul_smul := by intros; apply Subtype.ext; exact mul_smul _ _ _

theorem fixedPointComplement_smul_val {group points : Type*} [Group group] [MulAction group points]
    (element : group) (point : ((MulAction.fixedPoints group points)ᶜ : Set points)) :
    (element • point).val = element • point.val := rfl

theorem fixedPointComplement_generator_fixedpointFree {points : Type*} [Fintype points]
    (permutation : Equiv.Perm points) :
    letI : MulAction (Subgroup.zpowers permutation) points :=
      MulAction.compHom points (Subgroup.zpowers permutation).subtype
    ∀ point : ((MulAction.fixedPoints (Subgroup.zpowers permutation) points)ᶜ : Set points),
      (⟨permutation, Subgroup.mem_zpowers permutation⟩ : Subgroup.zpowers permutation) • point ≠ point := by
  let : MulAction (Subgroup.zpowers permutation) points :=
    MulAction.compHom points (Subgroup.zpowers permutation).subtype
  intro point hequal
  apply point.property
  rw [MulAction.mem_fixedPoints]
  intro element
  obtain ⟨exponent, hexponent⟩ := Subgroup.mem_zpowers_iff.mp element.property
  have hfixed : permutation point.val = point.val := congrArg Subtype.val hequal
  change element.val point.val = point.val
  rw [← hexponent]
  exact Function.IsFixedPt.perm_zpow hfixed exponent

theorem permutationSubsetCoordinates_fixed_translation {ring group points : Type*}
    [CommRing ring] [Group group] [MulAction group points] [Fintype points]
    (element : group) :
    (LinearEquiv.conjAlgEquiv ring (permutationSubsetCoordinates (MulAction.fixedPoints group points)))
      (Representation.ofMulAction ring group points element) =
      LinearMap.prodMap LinearMap.id
        (Representation.ofMulAction ring group ((MulAction.fixedPoints group points)ᶜ : Set points) element) := by
  apply LinearMap.ext
  intro value
  apply Prod.ext
  · ext point
    change ((permutationSubsetCoordinates (MulAction.fixedPoints group points))
      ((Representation.ofMulAction ring group points element)
        ((permutationSubsetCoordinates (MulAction.fixedPoints group points)).symm value))).1.coeff point =
      value.1.coeff point
    rw [permutationSubsetCoordinates_fst_coeff, Representation.coeff_ofMulAction,
      MulAction.mem_fixedPoints.mp point.property element⁻¹,
      permutationSubsetCoordinates_symm_coeff_of_mem]
  · ext point
    change ((permutationSubsetCoordinates (MulAction.fixedPoints group points))
      ((Representation.ofMulAction ring group points element)
        ((permutationSubsetCoordinates (MulAction.fixedPoints group points)).symm value))).2.coeff point =
      ((Representation.ofMulAction ring group ((MulAction.fixedPoints group points)ᶜ : Set points)
        element) value.2).coeff point
    rw [permutationSubsetCoordinates_snd_coeff, Representation.coeff_ofMulAction,
      Representation.coeff_ofMulAction]
    exact permutationSubsetCoordinates_symm_coeff_of_not_mem _ value (element⁻¹ • point)

end CFSG.TwoRankLowerBound.Helpers
