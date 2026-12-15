/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/GroupAlgebraUnitResidue.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AbelianPGroupAlgebra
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
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.TotallySplit

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem groupAlgebra_leftMultiplicationMatrix_apply {ring group : Type*}
    [CommRing ring] [Group group] [Fintype group] (value : MonoidAlgebra ring group)
    (row column : group) :
    LinearMap.toMatrix (MonoidAlgebra.basis group ring) (MonoidAlgebra.basis group ring)
      (Algebra.lmul ring (MonoidAlgebra ring group) value) row column =
        value.coeff (row * column⁻¹) := by
  rw [LinearMap.toMatrix_apply, MonoidAlgebra.basis_apply]
  change (value * MonoidAlgebra.single column 1).coeff row = _
  simp only [MonoidAlgebra.coeff_mul_single_apply, mul_one]

theorem groupAlgebra_leftMultiplicationMatrix_map {ring target group : Type*}
    [CommRing ring] [CommRing target] [Group group] [Fintype group]
    (residue : ring →+* target) (value : MonoidAlgebra ring group) :
    residue.mapMatrix (LinearMap.toMatrix (MonoidAlgebra.basis group ring)
      (MonoidAlgebra.basis group ring) (Algebra.lmul ring (MonoidAlgebra ring group) value)) =
    LinearMap.toMatrix (MonoidAlgebra.basis group target) (MonoidAlgebra.basis group target)
      (Algebra.lmul target (MonoidAlgebra target group) (MonoidAlgebra.mapRingHom group residue value)) := by
  ext row column
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply,
    groupAlgebra_leftMultiplicationMatrix_apply, MonoidAlgebra.coeff_mapRingHom]

theorem groupAlgebra_leftMultiplicationDet_map {ring target group : Type*}
    [CommRing ring] [CommRing target] [Group group] [Finite group]
    (residue : ring →+* target) (value : MonoidAlgebra ring group) :
    residue (LinearMap.det (Algebra.lmul ring (MonoidAlgebra ring group) value)) =
      LinearMap.det (Algebra.lmul target (MonoidAlgebra target group)
        (MonoidAlgebra.mapRingHom group residue value)) := by
  let := Fintype.ofFinite group
  rw [← LinearMap.det_toMatrix (MonoidAlgebra.basis group ring), RingHom.map_det,
    groupAlgebra_leftMultiplicationMatrix_map, LinearMap.det_toMatrix]

theorem groupAlgebra_isUnit_iff_leftMultiplicationDet {ring group : Type*}
    [CommRing ring] [Group group] [Finite group] (value : MonoidAlgebra ring group) :
    IsUnit value ↔ IsUnit (LinearMap.det (Algebra.lmul ring (MonoidAlgebra ring group) value)) := by
  rw [← Algebra.lmul_isUnit_iff (R := ring)]
  exact LinearMap.isUnit_iff_isUnit_det _

theorem groupAlgebra_isUnit_iff_residue {ring target group : Type*}
    [CommRing ring] [CommRing target] [Group group] [Finite group]
    (residue : ring →+* target) (hdetect : ∀ coefficient, IsUnit (residue coefficient) ↔ IsUnit coefficient)
    (value : MonoidAlgebra ring group) :
    IsUnit (MonoidAlgebra.mapRingHom group residue value) ↔ IsUnit value := by
  rw [groupAlgebra_isUnit_iff_leftMultiplicationDet,
    ← groupAlgebra_leftMultiplicationDet_map, hdetect,
    ← groupAlgebra_isUnit_iff_leftMultiplicationDet]

theorem groupAlgebraAugmentation_map {ring target group : Type*}
    [CommSemiring ring] [CommSemiring target] [Monoid group] [Finite group]
    (residue : ring →+* target) (value : MonoidAlgebra ring group) :
    groupAlgebraAugmentation target group (MonoidAlgebra.mapRingHom group residue value) =
      residue (groupAlgebraAugmentation ring group value) := by
  let := Fintype.ofFinite group
  simp only [groupAlgebraAugmentation_sum, MonoidAlgebra.coeff_mapRingHom, map_sum]

theorem local_abelian_p_group_algebra_isUnit_iff {ring group : Type*}
    [CommRing ring] [IsLocalRing ring] [CommGroup group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (hgroup : IsPGroup prime group) (value : MonoidAlgebra ring group) :
    IsUnit value ↔ IsUnit (groupAlgebraAugmentation ring group value) := by
  rw [← groupAlgebra_isUnit_iff_residue (IsLocalRing.residue ring)
    (fun coefficient => isUnit_iff_ne_zero.trans
      (IsLocalRing.residue_ne_zero_iff_isUnit coefficient)),
    abelian_p_group_algebra_isUnit_iff prime hgroup, groupAlgebraAugmentation_map,
    IsLocalRing.residue_ne_zero_iff_isUnit]

theorem local_abelian_p_group_algebra_unit_or_complement {ring group : Type*}
    [CommRing ring] [IsLocalRing ring] [CommGroup group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (hgroup : IsPGroup prime group) (value : MonoidAlgebra ring group) :
    IsUnit value ∨ IsUnit (1 - value) := by
  rw [local_abelian_p_group_algebra_isUnit_iff prime hgroup,
    local_abelian_p_group_algebra_isUnit_iff prime hgroup, map_sub, map_one]
  exact IsLocalRing.isUnit_or_isUnit_one_sub_self _

end CFSG.TwoRankLowerBound.Helpers
