/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/ExtendedBrauerSpanning.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicCharacterRing
public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterResidueCongruence
public import CFSG.CharacterTheory.TwoRankLowerBound.ElementaryDeltaWitness
public import CFSG.CharacterTheory.TwoRankLowerBound.ElementaryInductionLattice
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

public section

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem elementaryInductionIdeal_not_le_maximal {G : Type*} [Group G] [Fintype G]
    (maximal : Ideal (algebraicCharacterRing G)) [maximal.IsMaximal] :
    ¬elementaryInductionIdeal G ≤ maximal := by
  obtain ⟨element, residueIdeal, hmaximal, hevaluation⟩ := algebraicCharacterRing_maximal_evaluation maximal
  let : residueIdeal.IsMaximal := hmaximal
  obtain ⟨prime, hprime, hcharacteristic, hinteger⟩ :=
    complexAlgebraicIntegers_maximal_residue_characteristic residueIdeal
  let : Fact (Nat.Prime prime) := ⟨hprime⟩
  let : CharP (ComplexAlgebraicIntegers ⧸ residueIdeal) prime := hcharacteristic
  obtain ⟨regular, _, hregularOrder, hcongruence⟩ :=
    algebraicCharacterRing_prime_regular_evaluation element residueIdeal prime
  obtain ⟨function, index, hspan, hvalue, hnotdiv⟩ := elementary_delta_witness regular prime hregularOrder
  have hcharacterSpan := extendedElementaryInductionSpan_le_characterSpan hspan
  let lifted : algebraicCharacterRing G :=
    ⟨algebraicCharacterFunction function hcharacterSpan,
      algebraicCharacterFunction_mem function hcharacterSpan⟩
  have hinside : lifted ∈ elementaryInductionIdeal G := hspan
  intro hle
  have hmember : (lifted : G → ComplexAlgebraicIntegers) element ∈ residueIdeal := by
    have hmaximalMember := hle hinside
    rw [hevaluation] at hmaximalMember
    exact hmaximalMember
  have hregularMember : (lifted : G → ComplexAlgebraicIntegers) regular ∈ residueIdeal := by
    have hcongruent := hcongruence lifted
    have hsub := residueIdeal.sub_mem hmember hcongruent
    simpa only [sub_sub_cancel] using hsub
  have hequal : (lifted : G → ComplexAlgebraicIntegers) regular = (index : ComplexAlgebraicIntegers) := by
    apply Subtype.ext
    exact hvalue
  rw [hequal] at hregularMember
  have hdiv := (hinteger (index : ℤ)).mp hregularMember
  exact hnotdiv (Int.natCast_dvd_natCast.mp hdiv)

theorem elementaryInductionIdeal_eq_top {G : Type*} [Group G] [Fintype G] :
    elementaryInductionIdeal G = ⊤ := by
  by_contra hproper
  obtain ⟨maximal, hmaximal, hle⟩ := Ideal.exists_le_maximal (elementaryInductionIdeal G) hproper
  let : maximal.IsMaximal := hmaximal
  exact elementaryInductionIdeal_not_le_maximal maximal hle

theorem extendedElementaryInductionSpan_eq_characterSpan {G : Type*} [Group G] [Fintype G] :
    extendedElementaryInductionSpan G = algebraicCharacterSpan G := by
  apply le_antisymm extendedElementaryInductionSpan_le_characterSpan
  intro function hspan
  let lifted : algebraicCharacterRing G :=
    ⟨algebraicCharacterFunction function hspan, algebraicCharacterFunction_mem function hspan⟩
  have hmember : lifted ∈ elementaryInductionIdeal G := by
    rw [elementaryInductionIdeal_eq_top]
    trivial
  exact hmember

end CFSG.TwoRankLowerBound.Helpers
