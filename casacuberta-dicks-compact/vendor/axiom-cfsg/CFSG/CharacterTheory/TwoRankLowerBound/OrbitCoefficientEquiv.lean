/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/OrbitCoefficientEquiv.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.OrbitCoordinates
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
public import Mathlib.RingTheory.Radical.NatInt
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.RepresentationTheory.Basic

public section

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

noncomputable def orbitCoefficientEquiv {ring group points : Type*} [CommRing ring]
    [Group group] [MulAction group points] [Fintype (MulAction.orbitRel.Quotient group points)] :
    MonoidAlgebra ring points ≃ₗ[ring]
      (∀ orbit : MulAction.orbitRel.Quotient group points,
        MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out)) :=
  (MonoidAlgebra.coeffLinearEquiv ring).trans
    ((Finsupp.domLCongr (MulAction.selfEquivSigmaOrbitsQuotientStabilizer group points)).trans
      ((Finsupp.sigmaFinsuppLEquivPiFinsupp ring).trans
        (LinearEquiv.piCongrRight (fun _ => (MonoidAlgebra.coeffLinearEquiv ring).symm))))

theorem orbitCoefficientEquiv_coeff {ring group points : Type*} [CommRing ring]
    [Group group] [MulAction group points] [Fintype (MulAction.orbitRel.Quotient group points)]
    (value : MonoidAlgebra ring points) (orbit : MulAction.orbitRel.Quotient group points)
    (coset : group ⧸ MulAction.stabilizer group orbit.out) :
    ((orbitCoefficientEquiv (group := group) value) orbit).coeff coset =
      value.coeff ((MulAction.selfEquivSigmaOrbitsQuotientStabilizer group points).symm ⟨orbit, coset⟩) := by
  rfl

theorem orbitCoefficientEquiv_translation {ring group points : Type*} [CommRing ring]
    [CommGroup group] [MulAction group points] [Fintype (MulAction.orbitRel.Quotient group points)]
    (value : MonoidAlgebra ring points) (element : group) (orbit : MulAction.orbitRel.Quotient group points) :
    orbitCoefficientEquiv ((Representation.ofMulAction ring group points element) value) orbit =
      MonoidAlgebra.single (QuotientGroup.mk' (MulAction.stabilizer group orbit.out) element) 1 *
        orbitCoefficientEquiv value orbit := by
  ext coset
  rw [orbitCoefficientEquiv_coeff, Representation.coeff_ofMulAction,
    MonoidAlgebra.coeff_single_mul_apply, one_mul, orbitCoefficientEquiv_coeff]
  congr 1
  rw [← map_inv]
  exact (orbitQuotientCoordinates_inverse_equivariant orbit element⁻¹ coset).symm

end CFSG.TwoRankLowerBound.Helpers
