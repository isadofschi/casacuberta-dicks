/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralIdempotentSpectral.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterIdempotents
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
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] noncomputable def characterIdempotentExpansion {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (coefficient : basis.index → ℂ) :
    MonoidAlgebra ℂ G :=
  ∑ label, coefficient label • complexCharacterIdempotent (basis.representation label).character

theorem characterIdempotentExpansion_central {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (coefficient : basis.index → ℂ) :
    ∀ other : MonoidAlgebra ℂ G, Commute (characterIdempotentExpansion basis coefficient) other := by
  intro other
  apply Commute.sum_left
  intro label _
  exact (complexCharacterIdempotent_central (basis.representation label) other).smul_left _

theorem characterIdempotentExpansion_action {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (coefficient : basis.index → ℂ)
    (target : basis.index) :
    (basis.representation target).representation.asAlgebraHom
      (characterIdempotentExpansion basis coefficient) =
      coefficient target • (1 : Module.End ℂ (basis.representation target).vector) := by
  simp only [characterIdempotentExpansion, map_sum, map_smul,
    complexCharacterIdempotent_irreducible_action _ _ (basis.irreducible _) (basis.irreducible target)]
  simp [basis.distinct.eq_iff]

theorem irreducible_scalar_identity_injective {G : Type*} [Group G]
    (data : FiniteComplexRepresentation G) (hirreducible : data.IsIrreducible) :
    Function.Injective (fun scalar : ℂ => scalar • (1 : Module.End ℂ data.vector)) := by
  intro left right hequal
  have htrace := congrArg (LinearMap.trace ℂ data.vector) hequal
  simp only [map_smul, LinearMap.trace_one, ← Representation.char_one data.representation,
    smul_eq_mul] at htrace
  exact mul_right_cancel₀ (irreducible_character_degree_ne_zero data hirreducible) htrace

theorem characterIdempotentExpansion_injective {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) :
    Function.Injective (characterIdempotentExpansion basis) := by
  intro left right hequal
  funext label
  have haction := congrArg (basis.representation label).representation.asAlgebraHom hequal
  rw [characterIdempotentExpansion_action, characterIdempotentExpansion_action] at haction
  exact irreducible_scalar_identity_injective (basis.representation label) (basis.irreducible label) haction

@[expose] noncomputable def centralCharacterScalar {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (algebraElement : MonoidAlgebra ℂ G)
    (label : basis.index) : ℂ :=
  (Nat.card G : ℂ) * characterPairing (fun element => algebraElement.coeff element⁻¹)
    (basis.representation label).character / (basis.representation label).character 1

theorem centralCharacterScalar_action {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (algebraElement : MonoidAlgebra ℂ G)
    (hcentral : ∀ other : MonoidAlgebra ℂ G, Commute algebraElement other)
    (label : basis.index) :
    (basis.representation label).representation.asAlgebraHom algebraElement =
      centralCharacterScalar basis algebraElement label •
        (1 : Module.End ℂ (basis.representation label).vector) := by
  conv_lhs => rw [← groupAlgebraClassElement_of_coeff algebraElement, groupAlgebraClassElement_action]
  apply irreducible_weightedCharacterOperator_formula _ (basis.irreducible label)
  intro element conjugator
  have hinverse : (conjugator * element * conjugator⁻¹)⁻¹ =
      conjugator * element⁻¹ * conjugator⁻¹ := by group
  rw [hinverse]
  exact central_groupAlgebra_coeff_conjugation algebraElement hcentral element⁻¹ conjugator

theorem centralCharacterScalar_reconstruction {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (algebraElement : MonoidAlgebra ℂ G)
    (hcentral : ∀ other : MonoidAlgebra ℂ G, Commute algebraElement other) :
    algebraElement = characterIdempotentExpansion basis (centralCharacterScalar basis algebraElement) := by
  apply sub_eq_zero.mp
  apply central_groupAlgebra_eq_zero_of_basis_actions basis
  · intro other
    exact (hcentral other).sub_left (characterIdempotentExpansion_central _ _ other)
  · intro label
    rw [map_sub, centralCharacterScalar_action basis algebraElement hcentral,
      characterIdempotentExpansion_action, sub_self]

theorem characterIdempotentExpansion_mul {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (left right : basis.index → ℂ) :
    characterIdempotentExpansion basis left * characterIdempotentExpansion basis right =
      characterIdempotentExpansion basis (fun label => left label * right label) := by
  apply sub_eq_zero.mp
  apply central_groupAlgebra_eq_zero_of_basis_actions basis
  · intro other
    exact ((characterIdempotentExpansion_central _ _ other).mul_left
      (characterIdempotentExpansion_central _ _ other)).sub_left
      (characterIdempotentExpansion_central _ _ other)
  · intro label
    rw [map_sub, map_mul, characterIdempotentExpansion_action,
      characterIdempotentExpansion_action, characterIdempotentExpansion_action,
      smul_mul_assoc, mul_smul_comm, one_mul, smul_smul, sub_self]

theorem characterIdempotentExpansion_one {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) :
    characterIdempotentExpansion basis (fun _ => 1) = 1 := by
  apply sub_eq_zero.mp
  apply central_groupAlgebra_eq_zero_of_basis_actions basis
  · intro other
    exact (characterIdempotentExpansion_central _ _ other).sub_left (Commute.one_left _)
  · intro label
    rw [map_sub, characterIdempotentExpansion_action, one_smul, map_one, sub_self]

theorem central_idempotent_scalar_zero_or_one {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (algebraElement : MonoidAlgebra ℂ G)
    (hcentral : ∀ other : MonoidAlgebra ℂ G, Commute algebraElement other)
    (hidempotent : IsIdempotentElem algebraElement) (label : basis.index) :
    centralCharacterScalar basis algebraElement label = 0 ∨
      centralCharacterScalar basis algebraElement label = 1 := by
  have haction := congrArg (basis.representation label).representation.asAlgebraHom hidempotent.eq
  rw [map_mul, centralCharacterScalar_action basis algebraElement hcentral,
    smul_mul_assoc, mul_smul_comm, one_mul, smul_smul] at haction
  have hscalar := irreducible_scalar_identity_injective (basis.representation label)
    (basis.irreducible label) haction
  have hproduct : centralCharacterScalar basis algebraElement label *
      (centralCharacterScalar basis algebraElement label - 1) = 0 := by
    linear_combination hscalar
  exact (mul_eq_zero.mp hproduct).imp id sub_eq_zero.mp

@[expose] noncomputable def characterSubsetIdempotent {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index) : MonoidAlgebra ℂ G :=
  characterIdempotentExpansion basis (fun label => if label ∈ support then 1 else 0)

theorem characterIdempotentExpansion_sub {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (left right : basis.index → ℂ) :
    characterIdempotentExpansion basis (left - right) =
      characterIdempotentExpansion basis left - characterIdempotentExpansion basis right := by
  simp only [characterIdempotentExpansion, Pi.sub_apply, sub_smul, Finset.sum_sub_distrib]

theorem characterIdempotentExpansion_add {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (left right : basis.index → ℂ) :
    characterIdempotentExpansion basis (left + right) =
      characterIdempotentExpansion basis left + characterIdempotentExpansion basis right := by
  simp only [characterIdempotentExpansion, Pi.add_apply, add_smul, Finset.sum_add_distrib]

theorem characterSubsetIdempotent_union {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (left right : Finset basis.index) :
    characterSubsetIdempotent basis (left ∪ right) =
      characterSubsetIdempotent basis left + characterSubsetIdempotent basis right -
        characterSubsetIdempotent basis (left ∩ right) := by
  simp only [characterSubsetIdempotent, ← characterIdempotentExpansion_sub,
    ← characterIdempotentExpansion_add]
  congr 1
  funext label
  by_cases hleft : label ∈ left <;> by_cases hright : label ∈ right <;> simp [hleft, hright]

theorem characterSubsetIdempotent_union_disjoint {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (left right : Finset basis.index)
    (hdisjoint : Disjoint left right) :
    characterSubsetIdempotent basis (left ∪ right) =
      characterSubsetIdempotent basis left + characterSubsetIdempotent basis right := by
  have hintersection : left ∩ right = ∅ := disjoint_iff_inf_le.mp hdisjoint |>
    le_bot_iff.mp
  rw [characterSubsetIdempotent_union, hintersection]
  simp only [characterSubsetIdempotent, characterIdempotentExpansion, Finset.notMem_empty,
    ite_false, zero_smul, Finset.sum_const_zero, sub_zero]

theorem characterSubsetIdempotent_central {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index) :
    ∀ other : MonoidAlgebra ℂ G, Commute (characterSubsetIdempotent basis support) other :=
  characterIdempotentExpansion_central basis _

theorem characterSubsetIdempotent_injective {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) :
    Function.Injective (characterSubsetIdempotent basis) := by
  intro left right hequal
  have hcoefficient := characterIdempotentExpansion_injective basis hequal
  ext label
  have hlabel := congrFun hcoefficient label
  by_cases hleft : label ∈ left <;> by_cases hright : label ∈ right <;>
    simp [hleft, hright] at hlabel ⊢

theorem characterSubsetIdempotent_inter {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (left right : Finset basis.index) :
    characterSubsetIdempotent basis (left ∩ right) =
      characterSubsetIdempotent basis left * characterSubsetIdempotent basis right := by
  rw [characterSubsetIdempotent, characterSubsetIdempotent, characterSubsetIdempotent,
    characterIdempotentExpansion_mul]
  congr 1
  funext label
  by_cases hleft : label ∈ left <;> by_cases hright : label ∈ right <;> simp [hleft, hright]

theorem characterSubsetIdempotent_compl {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index) :
    characterSubsetIdempotent basis supportᶜ = 1 - characterSubsetIdempotent basis support := by
  rw [← characterIdempotentExpansion_one basis, characterSubsetIdempotent,
    characterSubsetIdempotent, ← characterIdempotentExpansion_sub]
  congr 1
  funext label
  by_cases hmember : label ∈ support <;> simp [hmember]

theorem characterSubsetIdempotent_empty {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) : characterSubsetIdempotent basis ∅ = 0 := by
  simp only [characterSubsetIdempotent, characterIdempotentExpansion, Finset.notMem_empty,
    ite_false, zero_smul, Finset.sum_const_zero]

theorem characterSubsetIdempotent_univ {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) : characterSubsetIdempotent basis Finset.univ = 1 := by
  simpa only [characterSubsetIdempotent, Finset.mem_univ, ite_true] using
    characterIdempotentExpansion_one basis

theorem characterSubsetIdempotent_isIdempotent {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index) :
    IsIdempotentElem (characterSubsetIdempotent basis support) := by
  rw [isIdempotentElem_iff, ← characterSubsetIdempotent_inter, Finset.inter_self]

theorem central_idempotent_eq_character_subset {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (algebraElement : MonoidAlgebra ℂ G)
    (hcentral : ∀ other : MonoidAlgebra ℂ G, Commute algebraElement other)
    (hidempotent : IsIdempotentElem algebraElement) :
    ∃! support : Finset basis.index, algebraElement = characterSubsetIdempotent basis support := by
  let support := Finset.univ.filter (fun label => centralCharacterScalar basis algebraElement label = 1)
  have hcoefficient : centralCharacterScalar basis algebraElement =
      fun label => if label ∈ support then 1 else 0 := by
    funext label
    rcases central_idempotent_scalar_zero_or_one basis algebraElement hcentral hidempotent label with
      hzero | hone
    · simp [support, hzero]
    · simp [support, hone]
  refine ⟨support, ?_, ?_⟩
  · rw [centralCharacterScalar_reconstruction basis algebraElement hcentral, hcoefficient]
    rfl
  · intro other hother
    have hequal := characterIdempotentExpansion_injective basis
      ((centralCharacterScalar_reconstruction basis algebraElement hcentral).symm.trans hother)
    ext label
    have hlabel := congrFun hequal label
    rw [hcoefficient] at hlabel
    by_cases hotherMember : label ∈ other <;> by_cases hsupportMember : label ∈ support <;>
      simp [hotherMember, hsupportMember] at hlabel ⊢

end CFSG.TwoRankLowerBound.Helpers
