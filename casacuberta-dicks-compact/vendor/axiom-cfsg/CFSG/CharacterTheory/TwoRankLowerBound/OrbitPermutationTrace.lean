/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/OrbitPermutationTrace.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.OrbitModuleEquiv
public import CFSG.CharacterTheory.TwoRankLowerBound.QuotientGroupAlgebraEndomorphisms
public import CFSG.CharacterTheory.TwoRankLowerBound.QuotientOrbitScalarTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.ScalarTraceTransport
public import CFSG.CharacterTheory.TwoRankLowerBound.SummandScalarTrace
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

theorem finite_p_action_periodic_summand_trace_zero {ring group points : Type*}
    [CommRing ring] [IsDomain ring] [IsLocalRing ring] [CommGroup group] [Finite group]
    [MulAction group points] [Finite points] (prime : ℕ) [Fact prime.Prime]
    [CharP (IsLocalRing.ResidueField ring) prime] (hgroup : IsPGroup prime group)
    (element : group) (hfixedpointFree : ∀ point : points, element • point ≠ point)
    (period : ℕ) (periodUnit root : ringˣ) (hunit : (periodUnit : ring) = period)
    (hroot : IsPrimitiveRoot (root : ring) period)
    (operator projection : Module.End (MonoidAlgebra ring group)
      (Representation.ofMulAction ring group points).asModule)
    (hperiod : operator ^ period = 1) (hidempotent : IsIdempotentElem projection)
    (hcommute : Commute projection operator) :
    LinearMap.trace ring (Representation.ofMulAction ring group points).asModule
      (((projection * operator).restrictScalars ring).comp
        (scalarActionEndomorphism ring (MonoidAlgebra.single element 1 : MonoidAlgebra ring group))) = 0 := by
  let := Fintype.ofFinite (MulAction.orbitRel.Quotient group points)
  let : ∀ orbit : MulAction.orbitRel.Quotient group points,
      Module (MonoidAlgebra ring group) (MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out)) :=
    fun orbit => Module.compHom (MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out))
      (MonoidAlgebra.mapDomainRingHom ring (QuotientGroup.mk' (MulAction.stabilizer group orbit.out)))
  let : ∀ orbit : MulAction.orbitRel.Quotient group points,
      IsScalarTower ring (MonoidAlgebra ring group)
        (MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out)) :=
    fun orbit => groupAlgebra_quotient_scalarTower (QuotientGroup.mk' (MulAction.stabilizer group orbit.out))
  let equivalence := orbitPermutationModuleEquiv (ring := ring) (group := group) (points := points)
  rw [projected_scalar_trace_equiv equivalence (projection * operator), map_mul]
  apply finiteIndex_periodic_summand_scalar_trace_zero
    (fun orbit : MulAction.orbitRel.Quotient group points =>
      MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out))
    (fun orbit => abelianQuotientGroupAlgebra_endomorphism_unit_or_complement prime hgroup
      (MulAction.stabilizer group orbit.out))
    (MonoidAlgebra.single element 1)
    (fun orbit => quotientGroupAlgebra_nonidentity_scalar_trace
      (QuotientGroup.mk' (MulAction.stabilizer group orbit.out)) element (by
        intro hequal
        have hmember := (QuotientGroup.eq_one_iff element).mp hequal
        exact hfixedpointFree orbit.out (MulAction.mem_stabilizer_iff.mp hmember)))
    period periodUnit root hunit hroot
  · rw [← map_pow, hperiod, map_one]
  · change (LinearEquiv.conjAlgEquiv ring equivalence) projection *
      (LinearEquiv.conjAlgEquiv ring equivalence) projection =
        (LinearEquiv.conjAlgEquiv ring equivalence) projection
    rw [← map_mul]
    exact congrArg (LinearEquiv.conjAlgEquiv ring equivalence) hidempotent.eq
  · exact hcommute.map (LinearEquiv.conjAlgEquiv ring equivalence)

end CFSG.TwoRankLowerBound.Helpers
