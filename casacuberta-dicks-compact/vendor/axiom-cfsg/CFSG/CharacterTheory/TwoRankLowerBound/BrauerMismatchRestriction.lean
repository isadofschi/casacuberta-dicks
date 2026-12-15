/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/BrauerMismatchRestriction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.BimoduleCharacterTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.BimoduleCoefficientExtension
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerBimoduleReduction
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerMismatchTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerNonconjugateTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterSubsetProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.FixedPointComplementAction
public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationCoefficientExtension
public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationCoefficientRing
public import CFSG.CharacterTheory.TwoRankLowerBound.PrimePrimaryFactorization
public import CFSG.CharacterTheory.TwoRankLowerBound.SubgroupCoefficientProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.TwoSidedPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem complex_local_subgroupBimodule_mismatch_trace_zero {group : Type*}
    [Group group] [Fintype group] (ring : Subring ℂ) [IsLocalRing ring]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (primary : group) (exponent : ℕ) (hprimary : orderOf primary ∣ prime ^ exponent)
    (regular : Subgroup.centralizer (Subgroup.zpowers primary : Set group))
    (hregular : Nat.Coprime prime (orderOf regular.val))
    (hroots : ∀ period : ℕ, 0 < period → ∀ root : ℂ, root ^ period = 1 → root ∈ ring)
    (left : MonoidAlgebra ring group)
    (right : MonoidAlgebra ring (Subgroup.centralizer (Subgroup.zpowers primary : Set group)))
    (hleft : ∀ element : group, Commute left (MonoidAlgebra.single element 1))
    (hright : ∀ element : Subgroup.centralizer (Subgroup.zpowers primary : Set group),
      Commute right (MonoidAlgebra.single element 1))
    (hleftIdempotent : IsIdempotentElem left) (hrightIdempotent : IsIdempotentElem right)
    (hzero : MonoidAlgebra.mapRingHom (Subgroup.centralizer (Subgroup.zpowers primary : Set group))
      (IsLocalRing.residue ring)
      (subgroupCoefficientProjection (Subgroup.centralizer (Subgroup.zpowers primary : Set group)) left * right) = 0)
    (element : group) :
    LinearMap.trace ℂ (MonoidAlgebra ℂ group)
      (subgroupBimoduleProjection (Subgroup.centralizer (Subgroup.zpowers primary : Set group))
          (MonoidAlgebra.mapRingHom group ring.subtype left)
          (MonoidAlgebra.mapRingHom (Subgroup.centralizer (Subgroup.zpowers primary : Set group)) ring.subtype right) *
        Representation.ofMulAction ℂ (Equiv.Perm group) group
          (groupTwoSidedPermutationHom group (element, primary * regular.val))) = 0 := by
  obtain ⟨leftPrimary, leftRegular, leftExponent, _, _, hparts, hproduct, hleftPrimary, hleftRegular⟩ :=
    finite_prime_primary_factorization element prime Fact.out
  let period := orderOf leftRegular * orderOf regular.val
  have hpositive : 0 < period := Nat.mul_pos (orderOf_pos leftRegular) (orderOf_pos regular.val)
  have hcoprime : ¬ prime ∣ period :=
    (Fact.out : prime.Prime).coprime_iff_not_dvd.mp (hleftRegular.mul_right hregular)
  have hperiodUnit := local_residue_prime_complement_unit prime period hcoprime (ring := ring)
  obtain ⟨root, hroot⟩ := complex_subring_primitiveRoot_unit ring period hpositive (hroots period hpositive)
  have hleftPeriod : leftRegular ^ period = 1 := by
    change leftRegular ^ (orderOf leftRegular * orderOf regular.val) = 1
    rw [pow_mul, pow_orderOf_eq_one, one_pow]
  have hrightPeriod : regular.val ^ period = 1 := by
    change regular.val ^ (orderOf leftRegular * orderOf regular.val) = 1
    rw [pow_mul', pow_orderOf_eq_one, one_pow]
  have htrace := subgroupBimodule_mismatch_section_trace_zero prime primary leftPrimary leftRegular regular
    leftExponent exponent hleftPrimary hprimary hparts period hperiodUnit.unit root hperiodUnit.unit_spec hroot
    hleftPeriod hrightPeriod left right hleft hright hleftIdempotent hrightIdempotent hzero
  rw [hproduct] at htrace
  rw [← permutationCoefficientExtension_subgroupBimodule ring,
    ← permutationCoefficientExtension_translation ring.subtype, ← map_mul,
    permutationCoefficientExtension_trace, htrace, map_zero]

theorem lifted_characterSubsetIdempotent_central {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group) (ring : Subring ℂ) (support : Finset basis.index)
    (hadmissible : characterSubsetAdmissible basis ring support) :
    ∀ other, Commute (liftGroupAlgebraCoefficients ring (characterSubsetIdempotent basis support) hadmissible) other := by
  intro other
  apply groupAlgebraCoefficientEmbedding_injective ring
  rw [map_mul, map_mul, liftGroupAlgebraCoefficients_map ring (characterSubsetIdempotent basis support) hadmissible]
  exact (characterIdempotentExpansion_central basis _ _).eq

theorem lifted_characterSubsetIdempotent_idempotent {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group) (ring : Subring ℂ) (support : Finset basis.index)
    (hadmissible : characterSubsetAdmissible basis ring support) :
    IsIdempotentElem (liftGroupAlgebraCoefficients ring (characterSubsetIdempotent basis support) hadmissible) := by
  change liftGroupAlgebraCoefficients ring (characterSubsetIdempotent basis support) hadmissible *
    liftGroupAlgebraCoefficients ring (characterSubsetIdempotent basis support) hadmissible = _
  apply groupAlgebraCoefficientEmbedding_injective ring
  rw [map_mul, liftGroupAlgebraCoefficients_map ring (characterSubsetIdempotent basis support) hadmissible]
  exact (characterSubsetIdempotent_isIdempotent basis support).eq

theorem admissible_mismatch_character_local_projection_zero {group : Type*}
    [Group group] [Fintype group] (ring : Subring ℂ) [IsLocalRing ring]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (basis : FiniteIrreducibleCharacterBasis group) (support : Finset basis.index)
    (hadmissible : characterSubsetAdmissible basis ring support)
    (primary : group) (exponent : ℕ) (hprimary : orderOf primary ∣ prime ^ exponent)
    (localBasis : FiniteIrreducibleCharacterBasis
      (Subgroup.centralizer (Subgroup.zpowers primary : Set group)))
    (localSupport : Finset localBasis.index)
    (hlocalAdmissible : characterSubsetAdmissible localBasis ring localSupport)
    (regular : Subgroup.centralizer (Subgroup.zpowers primary : Set group))
    (hregular : Nat.Coprime prime (orderOf regular.val))
    (hroots : ∀ period : ℕ, 0 < period → ∀ root : ℂ, root ^ period = 1 → root ∈ ring)
    (hzero : MonoidAlgebra.mapRingHom (Subgroup.centralizer (Subgroup.zpowers primary : Set group))
      (IsLocalRing.residue ring)
      (subgroupCoefficientProjection (Subgroup.centralizer (Subgroup.zpowers primary : Set group))
          (liftGroupAlgebraCoefficients ring (characterSubsetIdempotent basis support) hadmissible) *
        liftGroupAlgebraCoefficients ring (characterSubsetIdempotent localBasis localSupport) hlocalAdmissible) = 0)
    (label : basis.index) (hlabel : label ∈ support) :
    characterSubsetProjection localBasis localSupport
      (fun member => (basis.representation label).character member.val)
      ((⟨primary, element_mem_centralizer_zpowers primary⟩ :
        Subgroup.centralizer (Subgroup.zpowers primary : Set group)) * regular)⁻¹ = 0 := by
  let rightElement : Subgroup.centralizer (Subgroup.zpowers primary : Set group) :=
    ⟨primary, element_mem_centralizer_zpowers primary⟩ * regular
  let coefficient : basis.index → ℂ := fun member => if member ∈ support then
    characterSubsetProjection localBasis localSupport
      (fun element => (basis.representation member).character element.val) rightElement⁻¹ else 0
  have hsum : ∀ element : group, ∑ member, coefficient member * (basis.representation member).character element = 0 := by
    intro element
    have htrace := complex_local_subgroupBimodule_mismatch_trace_zero ring prime primary exponent hprimary regular
      hregular hroots
      (liftGroupAlgebraCoefficients ring (characterSubsetIdempotent basis support) hadmissible)
      (liftGroupAlgebraCoefficients ring (characterSubsetIdempotent localBasis localSupport) hlocalAdmissible)
      (fun member => lifted_characterSubsetIdempotent_central basis ring support hadmissible _)
      (fun member => lifted_characterSubsetIdempotent_central localBasis ring localSupport hlocalAdmissible _)
      (lifted_characterSubsetIdempotent_idempotent basis ring support hadmissible)
      (lifted_characterSubsetIdempotent_idempotent localBasis ring localSupport hlocalAdmissible) hzero element
    rw [liftGroupAlgebraCoefficients_map ring (characterSubsetIdempotent basis support) hadmissible,
      liftGroupAlgebraCoefficients_map ring (characterSubsetIdempotent localBasis localSupport) hlocalAdmissible] at htrace
    change LinearMap.trace ℂ (MonoidAlgebra ℂ group)
      (subgroupBimoduleProjection _ (characterSubsetIdempotent basis support)
        (characterSubsetIdempotent localBasis localSupport) *
          Representation.ofMulAction ℂ (Equiv.Perm group) group
            (groupTwoSidedPermutationHom group (element, rightElement.val))) = 0 at htrace
    rw [characterSubsetBimodule_local_projection_trace] at htrace
    simp only [coefficient, ite_mul, zero_mul]
    rw [Finset.sum_ite_mem_eq]
    simpa only [mul_comm] using htrace
  have hfunction : (fun element : group => ∑ member,
      coefficient member * (basis.representation member).character element) = 0 := funext hsum
  have hpairing := characterPairing_distinct_expansion_coefficient basis.representation basis.irreducible
    basis.distinct coefficient label
  rw [hfunction] at hpairing
  have hcoefficient : coefficient label = 0 := by
    simpa only [characterPairing, Pi.zero_apply, zero_mul, Finset.sum_const_zero, mul_zero] using hpairing.symm
  simpa only [coefficient, ite_eq_left hlabel] using hcoefficient

end CFSG.TwoRankLowerBound.Helpers
