/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Semidihedral/Principal/FullPrimePartBlock.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.BlockSectionOrthogonality
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralSummandBimoduleTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterValueIntegrality
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.PrimePrimaryFactorization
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
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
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

namespace CFSG.Semidihedral.Principal

open CFSG.TwoRankLowerBound.Helpers

variable {G : Type*} [Group G] [Fintype G]

theorem degree_div_card_mem_localizedComplexIntegerRing (ideal : Ideal ComplexAlgebraicIntegers)
    [ideal.IsMaximal] (p : ℕ) [Fact p.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) p]
    (data : FiniteComplexRepresentation G)
    (hdegree : p ^ (Nat.card G).factorization p ∣ Module.finrank ℂ data.vector) :
    data.character 1 / (Nat.card G : ℂ) ∈ localizedComplexIntegerRing ideal := by
  have hp : p.Prime := Fact.out
  obtain ⟨d, hd⟩ := hdegree
  have hcoprime : Nat.Coprime p (Nat.card G / p ^ (Nat.card G).factorization p) :=
    Nat.coprime_ordCompl hp Nat.card_pos.ne'
  have hcard : ((Nat.card G : ℕ) : ℂ) = ((p ^ (Nat.card G).factorization p : ℕ) : ℂ) *
      ((Nat.card G / p ^ (Nat.card G).factorization p : ℕ) : ℂ) := by
    exact_mod_cast (Nat.ordProj_mul_ordCompl_eq_self (Nat.card G) p).symm
  have hnotmem : ((Nat.card G / p ^ (Nat.card G).factorization p : ℕ) :
      ComplexAlgebraicIntegers) ∉ ideal := by
    intro hmem
    have hzero : ((Nat.card G / p ^ (Nat.card G).factorization p : ℕ) :
        ComplexAlgebraicIntegers ⧸ ideal) = 0 := by
      rw [← map_natCast (Ideal.Quotient.mk ideal)]
      exact Ideal.Quotient.eq_zero_iff_mem.mpr hmem
    rw [CharP.cast_eq_zero_iff (ComplexAlgebraicIntegers ⧸ ideal) p] at hzero
    exact hp.ne_one (Nat.Coprime.eq_one_of_dvd hcoprime hzero)
  rw [localizedComplexIntegerRing_mem_iff_fraction]
  refine ⟨(d : ComplexAlgebraicIntegers), _, hnotmem, ?_⟩
  have hpow : ((p ^ (Nat.card G).factorization p : ℕ) : ℂ) ≠ 0 :=
    Nat.cast_ne_zero.mpr (pow_ne_zero _ hp.ne_zero)
  rw [FiniteComplexRepresentation.character, Representation.char_one, hd, hcard, Nat.cast_mul,
    mul_div_mul_left _ _ hpow]
  push_cast
  rfl

theorem singleton_admissible_of_full_prime_part_dvd_degree
    (basis : FiniteIrreducibleCharacterBasis G) (ideal : Ideal ComplexAlgebraicIntegers)
    [ideal.IsMaximal] (p : ℕ) [Fact p.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) p]
    (χ : basis.index)
    (hdegree : p ^ (Nat.card G).factorization p ∣
      Module.finrank ℂ (basis.representation χ).vector) :
    characterSubsetAdmissible basis (localizedComplexIntegerRing ideal) {χ} := by
  change ∀ g : G, (characterSubsetIdempotent basis {χ}).coeff g ∈
    localizedComplexIntegerRing ideal
  intro g
  rw [characterSubsetIdempotent_coeff, Finset.sum_singleton]
  exact (localizedComplexIntegerRing ideal).mul_mem
    (degree_div_card_mem_localizedComplexIntegerRing ideal p _ hdegree)
    (complexAlgebraicInteger_mem_localized_ring ideal
      ⟨_, (mem_integralClosure_iff ℤ ℂ).mpr (finite_character_value_isIntegral _ g⁻¹)⟩)

theorem full_prime_part_character_degree_singleton_block_singular_vanishing
    (basis : FiniteIrreducibleCharacterBasis G) (ideal : Ideal ComplexAlgebraicIntegers)
    [ideal.IsMaximal] (p : ℕ) [Fact p.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) p]
    (χ : basis.index)
    (hdegree : p ^ (Nat.card G).factorization p ∣
      Module.finrank ℂ (basis.representation χ).vector) :
    coefficientBlock basis (localizedComplexIntegerRing ideal) χ = {χ} ∧
      ∀ g : G, p ∣ orderOf g → (basis.representation χ).character g = 0 := by
  have hadmissible := singleton_admissible_of_full_prime_part_dvd_degree basis ideal p χ hdegree
  have hblock : coefficientBlock basis (localizedComplexIntegerRing ideal) χ = {χ} :=
    Finset.Subset.antisymm
      (coefficientBlock_subset_admissible basis _ {χ} hadmissible χ (Finset.mem_singleton_self χ))
      (Finset.singleton_subset_iff.mpr (coefficientBlock_self_mem basis _ χ))
  refine ⟨hblock, fun g hg => ?_⟩
  have hp : p.Prime := Fact.out
  obtain ⟨a, b, e, -, -, hcommute, hproduct, hprimary, hregular⟩ :=
    finite_prime_primary_factorization g p hp
  have hnontrivial : a ≠ 1 := by
    rintro rfl
    rw [one_mul] at hproduct
    subst hproduct
    exact hp.ne_one (Nat.Coprime.eq_one_of_dvd hregular hg)
  have horthogonal := coefficientBlock_section_column_orthogonality basis ideal p χ a 1 b 1 e 0
    hprimary (by simp) hregular (by simp) hcommute (Commute.one_left 1)
    (fun hconj => hnontrivial (isConj_one_left.mp hconj))
  simp only [hblock, Finset.sum_singleton, hproduct, mul_one, inv_one] at horthogonal
  exact (mul_eq_zero.mp horthogonal).resolve_right
    (irreducible_character_degree_ne_zero _ (basis.irreducible χ))

end CFSG.Semidihedral.Principal
