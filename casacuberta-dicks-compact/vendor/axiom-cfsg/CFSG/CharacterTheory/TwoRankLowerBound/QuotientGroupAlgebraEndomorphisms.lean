/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/QuotientGroupAlgebraEndomorphisms.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.GroupAlgebraUnitResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.QuotientRegularEndomorphisms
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

public section

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem groupAlgebra_mapDomain_surjective {ring source target : Type*} [Semiring ring]
    [Monoid source] [Monoid target] (quotient : source →* target)
    (hsurjective : Function.Surjective quotient) :
    Function.Surjective (MonoidAlgebra.mapDomainRingHom ring quotient) := by
  intro value
  obtain ⟨coefficients, hcoefficients⟩ := Finsupp.mapDomain_surjective hsurjective value.coeff
  refine ⟨MonoidAlgebra.ofCoeff coefficients, ?_⟩
  ext element
  simpa only [MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.coeff_mapDomain,
    MonoidAlgebra.coeff_ofCoeff] using congrArg (fun function => function element) hcoefficients

@[expose] noncomputable def quotientGroupAlgebraEndomorphismEquiv {ring source target : Type*}
    [CommRing ring] [Group source] [CommGroup target] (quotient : source →* target)
    (hsurjective : Function.Surjective quotient) :
    letI := Module.compHom (MonoidAlgebra ring target) (MonoidAlgebra.mapDomainRingHom ring quotient)
    MonoidAlgebra ring target ≃+* Module.End (MonoidAlgebra ring source) (MonoidAlgebra ring target) := by
  letI := Module.compHom (MonoidAlgebra ring target) (MonoidAlgebra.mapDomainRingHom ring quotient)
  exact quotientRegularEndomorphismEquiv (MonoidAlgebra.mapDomainRingHom ring quotient)
    (fun _ _ => rfl) (groupAlgebra_mapDomain_surjective quotient hsurjective)

theorem quotientGroupAlgebraEndomorphismEquiv_apply {ring source target : Type*}
    [CommRing ring] [Group source] [CommGroup target] (quotient : source →* target)
    (hsurjective : Function.Surjective quotient) (coefficient value : MonoidAlgebra ring target) :
    quotientGroupAlgebraEndomorphismEquiv quotient hsurjective coefficient value = coefficient * value := rfl

theorem quotientGroupAlgebra_endomorphism_unit_or_complement {ring source target : Type*}
    [CommRing ring] [IsLocalRing ring] [Group source] [CommGroup target] [Finite target]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (hgroup : IsPGroup prime target) (quotient : source →* target)
    (hsurjective : Function.Surjective quotient) :
    letI := Module.compHom (MonoidAlgebra ring target) (MonoidAlgebra.mapDomainRingHom ring quotient)
    ∀ operator : Module.End (MonoidAlgebra ring source) (MonoidAlgebra ring target),
      IsUnit operator ∨ IsUnit (1 - operator) := by
  let := Module.compHom (MonoidAlgebra ring target) (MonoidAlgebra.mapDomainRingHom ring quotient)
  intro operator
  exact quotientRegular_endomorphism_unit_or_complement
    (MonoidAlgebra.mapDomainRingHom ring quotient) (fun _ _ => rfl)
    (groupAlgebra_mapDomain_surjective quotient hsurjective)
    (local_abelian_p_group_algebra_unit_or_complement prime hgroup) operator

@[expose] noncomputable def abelianQuotientGroupAlgebraEndomorphismEquiv {ring group : Type*}
    [CommRing ring] [CommGroup group] (subgroup : Subgroup group) :
    letI := Module.compHom (MonoidAlgebra ring (group ⧸ subgroup))
      (MonoidAlgebra.mapDomainRingHom ring (QuotientGroup.mk' subgroup))
    MonoidAlgebra ring (group ⧸ subgroup) ≃+*
      Module.End (MonoidAlgebra ring group) (MonoidAlgebra ring (group ⧸ subgroup)) :=
  quotientGroupAlgebraEndomorphismEquiv (QuotientGroup.mk' subgroup)
    (QuotientGroup.mk'_surjective subgroup)

theorem abelianQuotientGroupAlgebra_endomorphism_unit_or_complement {ring group : Type*}
    [CommRing ring] [IsLocalRing ring] [CommGroup group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (hgroup : IsPGroup prime group) (subgroup : Subgroup group) :
    letI := Module.compHom (MonoidAlgebra ring (group ⧸ subgroup))
      (MonoidAlgebra.mapDomainRingHom ring (QuotientGroup.mk' subgroup))
    ∀ operator : Module.End (MonoidAlgebra ring group) (MonoidAlgebra ring (group ⧸ subgroup)),
      IsUnit operator ∨ IsUnit (1 - operator) :=
  quotientGroupAlgebra_endomorphism_unit_or_complement prime (hgroup.to_quotient subgroup)
    (QuotientGroup.mk' subgroup) (QuotientGroup.mk'_surjective subgroup)

end CFSG.TwoRankLowerBound.Helpers
