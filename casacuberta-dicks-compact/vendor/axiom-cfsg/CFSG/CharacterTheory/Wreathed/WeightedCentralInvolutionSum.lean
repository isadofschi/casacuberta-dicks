/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Wreathed/WeightedCentralInvolutionSum.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterParity
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterConjugateInverse
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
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
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.Wreathed

open CFSG.TwoRankLowerBound.Helpers
open scoped BigOperators Classical

universe u

theorem complete_character_basis_contains_irreducible {G : Type u} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (data : FiniteComplexRepresentation G)
    (hirreducible : data.IsIrreducible) :
    ∃! label : basis.index, (basis.representation label).character = data.character := by
  have hexists : ∃ label : basis.index, (basis.representation label).character = data.character := by
    by_contra! hnone
    have hzero : data.character = 0 := by
      apply basis.separates
      · exact Representation.char_conj data.representation
      · intro label
        rw [characterPairing_irreducible data (basis.representation label)
          hirreducible (basis.irreducible label), ite_eq_right (Ne.symm (hnone label))]
    exact irreducible_character_degree_ne_zero data hirreducible (congrFun hzero 1)
  obtain ⟨label, hlabel⟩ := hexists
  refine ⟨label, hlabel, ?_⟩
  intro other hother
  exact basis.distinct (hother.trans hlabel.symm)

@[expose] def IrreducibleComplexCharacter (G : Type u) [Group G] :=
  {character : G → ℂ // ∃ data : FiniteComplexRepresentation.{u, u} G,
    data.IsIrreducible ∧ data.character = character}

@[expose] def completeCharacterIndex {G : Type u} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) :
    basis.index → IrreducibleComplexCharacter G := fun label =>
  ⟨(basis.representation label).character, basis.representation label, basis.irreducible label, rfl⟩

theorem completeCharacterIndex_bijective {G : Type u} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) :
    Function.Bijective (completeCharacterIndex basis) := by
  constructor
  · intro left right heq
    exact basis.distinct (congrArg Subtype.val heq)
  · intro character
    obtain ⟨data, hirreducible, hdata⟩ := character.property
    obtain ⟨label, hlabel, _⟩ := complete_character_basis_contains_irreducible basis data hirreducible
    exact ⟨label, Subtype.ext (hlabel.trans hdata)⟩

@[expose] def completeCharacterEquiv {G : Type u} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) : basis.index ≃ IrreducibleComplexCharacter G :=
  Equiv.ofBijective (completeCharacterIndex basis) (completeCharacterIndex_bijective basis)

instance irreducibleComplexCharacter_finite {G : Type u} [Group G] [Finite G] :
    Finite (IrreducibleComplexCharacter G) := by
  let : Fintype G := Fintype.ofFinite G
  obtain ⟨basis⟩ := finiteIrreducibleCharacterBasis_exists (G := G)
  exact Finite.of_surjective (completeCharacterIndex basis)
    (completeCharacterIndex_bijective basis).surjective

noncomputable instance irreducibleComplexCharacter_fintype {G : Type u} [Group G] [Finite G] :
    Fintype (IrreducibleComplexCharacter G) := Fintype.ofFinite _

@[expose] def conjugatorCount {G : Type u} [Group G] [Fintype G]
    (selected element : G) : ℂ :=
  ∑ conjugator : G, if conjugator * selected * conjugator⁻¹ = element then 1 else 0

theorem conjugatorCount_conjugation {G : Type u} [Group G] [Fintype G]
    (selected element conjugator : G) :
    conjugatorCount selected (conjugator * element * conjugator⁻¹) =
      conjugatorCount selected element := by
  unfold conjugatorCount
  apply Fintype.sum_equiv (Equiv.mulLeft conjugator⁻¹)
  intro member
  change (if member * selected * member⁻¹ = conjugator * element * conjugator⁻¹ then 1 else 0) =
    if (conjugator⁻¹ * member) * selected * (conjugator⁻¹ * member)⁻¹ = element then 1 else 0
  have hiff : member * selected * member⁻¹ = conjugator * element * conjugator⁻¹ ↔
      (conjugator⁻¹ * member) * selected * (conjugator⁻¹ * member)⁻¹ = element := by
    constructor
    · intro h
      have hconj := congrArg (fun g : G => conjugator⁻¹ * g * conjugator) h
      convert hconj using 1 <;> group
    · intro h
      have hconj := congrArg (fun g : G => conjugator * g * conjugator⁻¹) h
      convert hconj using 1
      group
  simp only [hiff]

theorem conjugatorCount_pairing {G : Type u} [Group G] [Fintype G]
    (selected : G) (data : FiniteComplexRepresentation G) :
    characterPairing (conjugatorCount selected) data.character = data.character selected⁻¹ := by
  unfold characterPairing conjugatorCount
  simp only [Finset.sum_mul, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_comm]
  have hsum : ∀ conjugator : G,
      (∑ element : G, if conjugator * selected * conjugator⁻¹ = element then
        data.character element⁻¹ else 0) = data.character selected⁻¹ := by
    intro conjugator
    rw [Finset.sum_ite_eq, ite_eq_left (Finset.mem_univ _)]
    have hinv : (conjugator * selected * conjugator⁻¹)⁻¹ =
        conjugator * selected⁻¹ * conjugator⁻¹ := by group
    rw [hinv]
    exact Representation.char_conj data.representation selected⁻¹ conjugator
  simp only [hsum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    ← Nat.card_eq_fintype_card, ← mul_assoc]
  rw [inv_mul_cancel₀ (show (Nat.card G : ℂ) ≠ 0 from
    Nat.cast_ne_zero.mpr Nat.card_pos.ne'), one_mul]

theorem conjugatorCount_self {G : Type u} [Group G] [Fintype G] (selected : G) :
    conjugatorCount selected selected = (Nat.card (Subgroup.centralizer {selected}) : ℂ) := by
  have hiff (member : G) : member * selected * member⁻¹ = selected ↔
      member ∈ Subgroup.centralizer {selected} := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    constructor
    · intro h
      have heq := congrArg (fun g : G => g * member) h
      simpa only [mul_assoc, inv_mul_cancel, mul_one] using heq
    · intro h
      rw [h]
      group
  simp only [conjugatorCount, hiff]
  rw [← Finset.sum_filter]
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one,
    Nat.card_eq_fintype_card, Fintype.card_subtype]

theorem complete_character_column_sum {G : Type u} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (selected element : G) :
    (∑ label, (basis.representation label).character selected⁻¹ *
      (basis.representation label).character element) = conjugatorCount selected element := by
  have h := finiteIrreducibleCharacterBasis_reconstruction basis (conjugatorCount selected)
    (conjugatorCount_conjugation selected) element
  simpa only [conjugatorCount_pairing] using h.symm

theorem complete_complex_character_column_sum {G : Type u} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (selected element : G) :
    (∑ label, (basis.representation label).character element *
      starRingEnd ℂ ((basis.representation label).character selected)) =
        conjugatorCount selected element := by
  simp only [finite_character_conjugate_inverse]
  calc
    (∑ label, (basis.representation label).character element *
        (basis.representation label).character selected⁻¹) =
      ∑ label, (basis.representation label).character selected⁻¹ *
        (basis.representation label).character element := by
          apply Finset.sum_congr rfl
          intro label _
          exact mul_comm _ _
    _ = conjugatorCount selected element := complete_character_column_sum basis selected element

theorem involution_character_is_real {G : Type u} [Group G] [Finite G]
    (data : FiniteComplexRepresentation G) (involution : G)
    (hsquare : involution ^ 2 = 1) :
    starRingEnd ℂ (data.character involution) = data.character involution := by
  have hinv : involution⁻¹ = involution :=
    inv_eq_of_mul_eq_one_left (by simpa [pow_two] using hsquare)
  rw [finite_character_conjugate_inverse, hinv]

theorem complete_regular_character_sum {G : Type u} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (element : G) (hne : element ≠ 1) :
    (∑ label, (basis.representation label).character 1 *
      (basis.representation label).character element) = 0 := by
  have h := complete_character_column_sum basis 1 element
  simpa only [inv_one, conjugatorCount, mul_one, mul_inv_cancel, Ne.symm hne,
    ite_false, Finset.sum_const_zero] using h

theorem complete_involution_column_sum {G : Type u} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (involution : G)
    (hsquare : involution ^ 2 = 1) :
    (∑ label, (basis.representation label).character involution ^ 2) =
      (Nat.card (Subgroup.centralizer {involution}) : ℂ) := by
  have hinv : involution⁻¹ = involution := inv_eq_of_mul_eq_one_left (by simpa [pow_two] using hsquare)
  simpa only [hinv, ← pow_two, conjugatorCount_self] using
    complete_character_column_sum basis involution involution

theorem central_involution_character_ratio {G : Type u} [Group G]
    (data : FiniteComplexRepresentation G) (hirreducible : data.IsIrreducible)
    (involution : G) (hcentral : involution ∈ Subgroup.center G)
    (hsquare : involution ^ 2 = 1) :
    data.character involution / data.character 1 = 1 ∨
      data.character involution / data.character 1 = -1 := by
  obtain ⟨parity, hsign, hvalue, _⟩ :=
    irreducible_character_central_involution_parity data hirreducible involution hcentral hsquare
  have hratio : data.character involution / data.character 1 = parity := by
    exact (div_eq_iff (irreducible_character_degree_ne_zero data hirreducible)).mpr hvalue
  rwa [hratio]

theorem central_involution_weighted_summand {G : Type u} [Group G]
    (data : FiniteComplexRepresentation G) (hirreducible : data.IsIrreducible)
    (involution element : G) (hcentral : involution ∈ Subgroup.center G)
    (hsquare : involution ^ 2 = 1) (hconjugate : IsConj (involution * element) element)
    (scalar : ℂ) :
    (data.character involution / data.character 1) *
        (data.character involution + scalar * data.character element) ^ 2 =
      data.character 1 * data.character involution +
        2 * scalar * (data.character 1 * data.character element) +
        scalar ^ 2 * data.character element ^ 2 := by
  obtain ⟨parity, hsign, hvalue, htranslate⟩ :=
    irreducible_character_central_involution_parity data hirreducible involution hcentral hsquare
  have hratio : data.character involution / data.character 1 = parity := by
    exact (div_eq_iff (irreducible_character_degree_ne_zero data hirreducible)).mpr hvalue
  have hfixed : parity * data.character element = data.character element := by
    obtain ⟨conjugator, hconjugator⟩ := isConj_iff.mp hconjugate
    have hcharacters : data.character element = data.character (involution * element) := by
      have hchar := Representation.char_conj data.representation (involution * element) conjugator
      rw [hconjugator] at hchar
      exact hchar
    have hcommute := Subgroup.mem_center_iff.mp hcentral element
    have htranslateElement := htranslate element
    rw [hcommute] at htranslateElement
    exact htranslateElement.symm.trans hcharacters.symm
  rw [hratio, hvalue]
  rcases hsign with rfl | rfl
  · ring
  · have hzero : data.character element = 0 := by linear_combination -(1 / 2 : ℂ) * hfixed
    rw [hzero]
    ring

theorem central_involution_conjugate_product_weighted_character_sum
    {G : Type u} [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (involution element : G) (hcentral : involution ∈ Subgroup.center G)
    (hinvolution : orderOf involution = 2) (helement : orderOf element = 2)
    (hconjugate : IsConj (involution * element) element) (scalar : ℂ) :
    (∀ label, (basis.representation label).character involution /
        (basis.representation label).character 1 = 1 ∨
      (basis.representation label).character involution /
        (basis.representation label).character 1 = -1) ∧
    (∑ label, ((basis.representation label).character involution /
          (basis.representation label).character 1) *
        ((basis.representation label).character involution +
          scalar * (basis.representation label).character element) ^ 2) =
      scalar ^ 2 * (Nat.card (Subgroup.centralizer {element}) : ℂ) := by
  have hsquare : involution ^ 2 = 1 := hinvolution ▸ pow_orderOf_eq_one involution
  have hesquare : element ^ 2 = 1 := helement ▸ pow_orderOf_eq_one element
  have hne : involution ≠ 1 := by
    intro h
    rw [h, orderOf_one] at hinvolution
    omega
  have hene : element ≠ 1 := by
    intro h
    rw [h, orderOf_one] at helement
    omega
  refine ⟨fun label => central_involution_character_ratio (basis.representation label)
    (basis.irreducible label) involution hcentral hsquare, ?_⟩
  simp_rw [central_involution_weighted_summand _ (basis.irreducible _) involution element
    hcentral hsquare hconjugate scalar]
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.mul_sum, complete_regular_character_sum basis involution hne,
    complete_regular_character_sum basis element hene,
    complete_involution_column_sum basis element hesquare]
  ring

theorem irreducible_central_involution_conjugate_product_weighted_sum
    {G : Type u} [Group G] [Finite G]
    (involution element : G) (hcentral : involution ∈ Subgroup.center G)
    (hinvolution : orderOf involution = 2) (helement : orderOf element = 2)
    (hconjugate : IsConj (involution * element) element) (scalar : ℂ) :
    (∀ character : IrreducibleComplexCharacter G,
      character.val involution / character.val 1 = 1 ∨
        character.val involution / character.val 1 = -1) ∧
    (∑ character : IrreducibleComplexCharacter G,
      (character.val involution / character.val 1) *
        (character.val involution + scalar * character.val element) ^ 2) =
      scalar ^ 2 * (Nat.card (Subgroup.centralizer {element}) : ℂ) := by
  let : Fintype G := Fintype.ofFinite G
  obtain ⟨basis⟩ := finiteIrreducibleCharacterBasis_exists (G := G)
  obtain ⟨hsigns, hsum⟩ := central_involution_conjugate_product_weighted_character_sum basis
    involution element hcentral hinvolution helement hconjugate scalar
  constructor
  · intro character
    obtain ⟨label, rfl⟩ := (completeCharacterIndex_bijective basis).surjective character
    exact hsigns label
  · rw [← Equiv.sum_comp (completeCharacterEquiv basis)]
    exact hsum

end CFSG.Wreathed
