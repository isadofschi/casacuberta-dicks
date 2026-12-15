/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/QuotientOrbitScalarTrace.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CoordinateTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.PeriodicSummandTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.QuotientGroupAlgebraEndomorphisms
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

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem groupAlgebra_quotient_scalarTower {ring source target : Type*} [CommRing ring]
    [Group source] [CommGroup target] (quotient : source →* target) :
    letI := Module.compHom (MonoidAlgebra ring target) (MonoidAlgebra.mapDomainRingHom ring quotient)
    IsScalarTower ring (MonoidAlgebra ring source) (MonoidAlgebra ring target) := by
  let := Module.compHom (MonoidAlgebra ring target) (MonoidAlgebra.mapDomainRingHom ring quotient)
  apply IsScalarTower.of_algebraMap_smul
  intro coefficient value
  change MonoidAlgebra.mapDomainRingHom ring quotient
    (algebraMap ring (MonoidAlgebra ring source) coefficient) * value = coefficient • value
  have hequal := congrArg (fun homomorphism : ring →+* MonoidAlgebra ring target => homomorphism coefficient)
    (MonoidAlgebra.mapDomainRingHom_comp_algebraMap (R := ring) (A := ring) quotient)
  change MonoidAlgebra.mapDomainRingHom ring quotient
    (algebraMap ring (MonoidAlgebra ring source) coefficient) =
      algebraMap ring (MonoidAlgebra ring target) coefficient at hequal
  rw [hequal, Algebra.smul_def]

theorem quotientGroupAlgebra_nonidentity_scalar_trace {ring source target : Type*}
    [CommRing ring] [Group source] [CommGroup target] [Finite target]
    (quotient : source →* target) (element : source) (hnonidentity : quotient element ≠ 1) :
    letI := Module.compHom (MonoidAlgebra ring target) (MonoidAlgebra.mapDomainRingHom ring quotient)
    letI := groupAlgebra_quotient_scalarTower (ring := ring) quotient
    LinearMap.trace ring (MonoidAlgebra ring target)
      (scalarActionEndomorphism ring (MonoidAlgebra.single element 1 : MonoidAlgebra ring source)) = 0 := by
  let := Module.compHom (MonoidAlgebra ring target) (MonoidAlgebra.mapDomainRingHom ring quotient)
  let := groupAlgebra_quotient_scalarTower (ring := ring) quotient
  have hoperator : scalarActionEndomorphism ring
      (MonoidAlgebra.single element 1 : MonoidAlgebra ring source) =
      Algebra.lmul ring (MonoidAlgebra ring target) (MonoidAlgebra.single (quotient element) 1) := by
    apply LinearMap.ext
    intro value
    change MonoidAlgebra.mapDomainRingHom ring quotient (MonoidAlgebra.single element 1) * value = _
    simp only [MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.mapDomain_single]
    rfl
  rw [hoperator]
  exact groupAlgebra_nonidentity_translation_trace _ hnonidentity

theorem quotientOrbit_periodic_summand_trace_zero {ring group : Type*}
    [CommRing ring] [IsDomain ring] [IsLocalRing ring] [CommGroup group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (hgroup : IsPGroup prime group) (size : ℕ) (subgroup : Fin size → Subgroup group)
    (element : group) (hfixedpointFree : ∀ label, QuotientGroup.mk' (subgroup label) element ≠ 1)
    (period : ℕ) (periodUnit root : ringˣ) (hunit : (periodUnit : ring) = period)
    (hroot : IsPrimitiveRoot (root : ring) period) :
    letI : ∀ label, Module (MonoidAlgebra ring group) (MonoidAlgebra ring (group ⧸ subgroup label)) :=
      fun label => Module.compHom (MonoidAlgebra ring (group ⧸ subgroup label))
        (MonoidAlgebra.mapDomainRingHom ring (QuotientGroup.mk' (subgroup label)))
    letI : ∀ label, IsScalarTower ring (MonoidAlgebra ring group)
      (MonoidAlgebra ring (group ⧸ subgroup label)) :=
      fun label => groupAlgebra_quotient_scalarTower (QuotientGroup.mk' (subgroup label))
    ∀ operator projection : Module.End (MonoidAlgebra ring group)
      (∀ label, MonoidAlgebra ring (group ⧸ subgroup label)),
      operator ^ period = 1 → IsIdempotentElem projection → Commute projection operator →
      LinearMap.trace ring (∀ label, MonoidAlgebra ring (group ⧸ subgroup label))
        (((projection * operator).restrictScalars ring).comp
          (scalarActionEndomorphism ring (MonoidAlgebra.single element 1 : MonoidAlgebra ring group))) = 0 := by
  let : ∀ label, Module (MonoidAlgebra ring group) (MonoidAlgebra ring (group ⧸ subgroup label)) :=
    fun label => Module.compHom (MonoidAlgebra ring (group ⧸ subgroup label))
      (MonoidAlgebra.mapDomainRingHom ring (QuotientGroup.mk' (subgroup label)))
  let : ∀ label, IsScalarTower ring (MonoidAlgebra ring group)
      (MonoidAlgebra ring (group ⧸ subgroup label)) :=
    fun label => groupAlgebra_quotient_scalarTower (QuotientGroup.mk' (subgroup label))
  intro operator projection hperiod hidempotent hcommute
  exact periodic_summand_scalar_trace_zero size
    (fun label => MonoidAlgebra ring (group ⧸ subgroup label))
    (fun label => abelianQuotientGroupAlgebra_endomorphism_unit_or_complement prime hgroup (subgroup label))
    (MonoidAlgebra.single element 1)
    (fun label => quotientGroupAlgebra_nonidentity_scalar_trace
      (QuotientGroup.mk' (subgroup label)) element (hfixedpointFree label))
    period periodUnit root hunit hroot operator projection hperiod hidempotent hcommute

end CFSG.TwoRankLowerBound.Helpers
