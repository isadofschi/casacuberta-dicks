/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CharacterExpansion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.VirtualCharacters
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

universe groupUniverse vectorUniverse

theorem characterPairing_distinct_expansion_coefficient
    {G : Type groupUniverse} [Group G] [Fintype G] {index : Type*} [Fintype index]
    (representation : index → FiniteComplexRepresentation.{groupUniverse, vectorUniverse} G)
    (hirreducible : ∀ label, (representation label).IsIrreducible)
    (hdistinct : Function.Injective (fun label => (representation label).character))
    (coefficient : index → ℂ) (target : index) :
    characterPairing
      (fun element => ∑ label, coefficient label * (representation label).character element)
      (representation target).character = coefficient target := by
  rw [characterPairing_expansion_left]
  simp_rw [characterPairing_irreducible _ _ (hirreducible _) (hirreducible target)]
  simp [hdistinct.eq_iff]

theorem characterPairing_distinct_expansion_norm
    {G : Type groupUniverse} [Group G] [Fintype G] {index : Type*} [Fintype index]
    (representation : index → FiniteComplexRepresentation.{groupUniverse, vectorUniverse} G)
    (hirreducible : ∀ label, (representation label).IsIrreducible)
    (hdistinct : Function.Injective (fun label => (representation label).character))
    (coefficient : index → ℂ) :
    characterPairing
      (fun element => ∑ label, coefficient label * (representation label).character element)
      (fun element => ∑ label, coefficient label * (representation label).character element) =
      ∑ label, coefficient label ^ 2 := by
  rw [characterPairing_expansion_right]
  simp_rw [characterPairing_distinct_expansion_coefficient representation hirreducible hdistinct]
  simp only [pow_two]

theorem characterPairing_irreducible_expansion_principal
    {G : Type groupUniverse} [Group G] [Fintype G] {index : Type*} [Fintype index]
    (representation : index → FiniteComplexRepresentation.{groupUniverse, vectorUniverse} G)
    (hirreducible : ∀ label, (representation label).IsIrreducible)
    (coefficient : index → ℂ) :
    characterPairing
      (fun element => ∑ label, coefficient label * (representation label).character element) 1 =
      ∑ label, if (representation label).character = 1 then coefficient label else 0 := by
  rw [characterPairing_expansion_left]
  apply Finset.sum_congr rfl
  intro label _
  have hpair := characterPairing_irreducible (representation label)
    (principalFiniteComplexRepresentation G) (hirreducible label)
    (principalFiniteComplexRepresentation_isIrreducible G)
  rw [principalFiniteComplexRepresentation_character] at hpair
  rw [hpair]
  split_ifs <;> simp

structure IrreducibleCharacterExpansion (G : Type groupUniverse) [Group G]
    (function : G → ℂ) where
  index : Type groupUniverse
  [fintype : Fintype index]
  representation : index → FiniteComplexRepresentation.{groupUniverse, groupUniverse} G
  irreducible : ∀ label, (representation label).IsIrreducible
  distinct : Function.Injective (fun label => (representation label).character)
  coefficient : index → ℤ
  expansion : ∀ element : G,
    function element = ∑ label, (coefficient label : ℂ) * (representation label).character element

attribute [instance] IrreducibleCharacterExpansion.fintype

set_option backward.isDefEq.respectTransparency false in
theorem virtualCharacter_exists_irreducibleCharacterExpansion
    {G : Type groupUniverse} [Group G] [Finite G] {function : G → ℂ}
    (hvirtual : function ∈ virtualCharacters G) :
    Nonempty (IrreducibleCharacterExpansion G function) := by
  obtain ⟨support, coefficient, hsupport, hsum⟩ :=
    virtualCharacter_exists_distinct_irreducible_expansion hvirtual
  choose representation hirreducible hequal using (fun label : support =>
    hsupport label label.property)
  refine ⟨{
    index := support
    representation := representation
    irreducible := hirreducible
    distinct := ?_
    coefficient := fun label => coefficient label
    expansion := ?_ }⟩
  · intro left right heq
    apply Subtype.ext
    rw [← hequal left, ← hequal right]
    exact heq
  · intro element
    rw [hsum, Finset.sum_subtype support (by intros; rfl)]
    apply Finset.sum_congr rfl
    intro label _
    rw [hequal label]

theorem characterPairing_constant_one {G : Type*} [Group G] [Fintype G] (constant : ℂ) :
    characterPairing (fun _element : G => constant) 1 = constant := by
  unfold characterPairing
  simp only [Pi.one_apply, mul_one, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    ← Nat.card_eq_fintype_card]
  rw [← mul_assoc, inv_mul_cancel₀ (Nat.cast_ne_zero.mpr Nat.card_pos.ne'), one_mul]

theorem irreducible_character_ne_one_has_nontrivial_action
    {G : Type groupUniverse} [Group G] [Fintype G]
    (data : FiniteComplexRepresentation.{groupUniverse, vectorUniverse} G)
    (hirreducible : data.IsIrreducible) (hnonprincipal : data.character ≠ 1) :
    ∃ element : G, data.representation element ≠ 1 := by
  by_contra! htrivial
  have hconstant : data.character = fun _element : G => data.character 1 := by
    ext element
    simp only [FiniteComplexRepresentation.character, Representation.character, htrivial]
  have hzero := characterPairing_irreducible data (principalFiniteComplexRepresentation G)
    hirreducible (principalFiniteComplexRepresentation_isIrreducible G)
  rw [principalFiniteComplexRepresentation_character, ite_eq_right hnonprincipal,
    hconstant, characterPairing_constant_one] at hzero
  exact irreducible_character_degree_ne_zero data hirreducible hzero

theorem expansion_exists_principal_of_pairing_one {G : Type groupUniverse}
    [Group G] [Fintype G] {function : G → ℂ}
    (data : IrreducibleCharacterExpansion G function)
    (hpair : characterPairing function 1 = 1) :
    ∃ principal : data.index,
      (data.representation principal).character = 1 ∧ data.coefficient principal = 1 := by
  have hexpansion : function = fun element => ∑ label,
      (data.coefficient label : ℂ) * (data.representation label).character element :=
    funext data.expansion
  rw [hexpansion, characterPairing_irreducible_expansion_principal
    data.representation data.irreducible] at hpair
  have hexists : ∃ principal : data.index, (data.representation principal).character = 1 := by
    by_contra! hnone
    simp [hnone] at hpair
  obtain ⟨principal, hprincipal⟩ := hexists
  have hequiv : ∀ label : data.index,
      (data.representation label).character = 1 ↔ label = principal := by
    intro label
    rw [← hprincipal, data.distinct.eq_iff]
  simp only [hequiv, Finset.sum_ite_eq', Finset.mem_univ, ite_true] at hpair
  exact ⟨principal, hprincipal, by exact_mod_cast hpair⟩

theorem expansion_integer_norm_of_pairing_three {G : Type groupUniverse}
    [Group G] [Fintype G] {function : G → ℂ}
    (data : IrreducibleCharacterExpansion G function)
    (hnorm : characterPairing function function = 3) :
    ∑ label, data.coefficient label ^ 2 = 3 := by
  have hexpansion : function = fun element => ∑ label,
      (data.coefficient label : ℂ) * (data.representation label).character element :=
    funext data.expansion
  rw [hexpansion, characterPairing_distinct_expansion_norm
    data.representation data.irreducible data.distinct] at hnorm
  exact_mod_cast hnorm

end CFSG.TwoRankLowerBound.Helpers
