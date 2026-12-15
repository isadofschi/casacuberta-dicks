/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/MacWilliamsAssembly.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianCoordinates
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianNormalRank
public import CFSG.LocalAnalysis.LargeEvenClassification.BinaryResidualRing
public import CFSG.LocalAnalysis.LargeEvenClassification.CongruenceLeadingResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.ConjugationGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.CyclicFourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.CyclicFourLarge
public import CFSG.LocalAnalysis.LargeEvenClassification.CyclicTwoAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.CyclicTwoFourGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.CyclicTwoGeneratorStrata
public import CFSG.LocalAnalysis.LargeEvenClassification.EvenActionGeneratorBound
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.FullActionGeneratorBound
public import CFSG.LocalAnalysis.LargeEvenClassification.LargeExponentFourGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.MacWilliamsReduction
public import CFSG.LocalAnalysis.LargeEvenClassification.MaximalAbelian
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoBinaryEndResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.ResidualRing
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourAction
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourFourGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourProperSubgroups
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.MinimalAxioms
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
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
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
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
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LargeEvenClassification.Helpers

theorem ambient_generators_of_subgroup_generators {S : Type*} [Group S]
    (U : Subgroup S) {bound : ℕ} (generators : Finset U)
    (hgenerates : Subgroup.closure (generators : Set U) = ⊤)
    (hcard : generators.card ≤ bound) :
    ∃ X : Finset S, X.card ≤ bound ∧ Subgroup.closure (X : Set S) = U := by
  classical
  refine ⟨generators.image U.subtype, Finset.card_image_le.trans hcard, ?_⟩
  rw [Finset.coe_image, ← MonoidHom.map_closure, hgenerates, Subgroup.map_top]
  exact U.range_subtype

theorem large_rank_two_exponent_cases {upper lower : ℕ}
    (hlower : 0 < lower) (hordered : lower ≤ upper) (hlarge : 4 ≤ upper + lower) :
    (lower = 1 ∧ 3 ≤ upper) ∨ 3 ≤ lower ∨ (lower = 2 ∧ 4 ≤ upper) ∨
      (upper = 2 ∧ lower = 2) ∨ (upper = 3 ∧ lower = 2) := by
  omega

section C8FourBoundary

variable {S : Type*} [Group S] [Finite S]
variable (hpgroup : IsPGroup 2 S)
variable (hnoEight : ∀ E : Subgroup S, E.Normal → CFSG.Open.IsElemAbelian 2 E → Nat.card E ≠ 8)
variable (c8Four : ∀ (A : Subgroup S) [A.Normal],
    IsMulCommutative A → Subgroup.centralizer (A : Set S) = A →
    (Additive A ≃+ (ZMod 8 × ZMod 4)) →
    ∀ U : Subgroup S, ∃ X : Finset U, Subgroup.closure (X : Set U) = ⊤ ∧ X.card ≤ 4)

include hpgroup hnoEight c8Four in
theorem rank_two_large_four_generators_of_c8_four (A : Subgroup S) [A.Normal]
    (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    {upper lower : ℕ} (hlower : 0 < lower) (hordered : lower ≤ upper)
    (hlarge : 4 ≤ upper + lower)
    (coordinates : A ≃* Multiplicative (ZMod (2 ^ upper)) ×
      Multiplicative (ZMod (2 ^ lower))) (U : Subgroup S) :
    ∃ X : Finset U, Subgroup.closure (X : Set U) = ⊤ ∧ X.card ≤ 4 := by
  let : CommGroup A := { (inferInstance : Group A) with
    mul_comm := @mul_comm' A _ hcommutative }
  rcases large_rank_two_exponent_cases hlower hordered hlarge with
    ⟨rfl, hupper⟩ | hlowerLarge | ⟨rfl, hupper⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · have converted : A ≃* Multiplicative (ZMod (2 ^ (upper - 3 + 3))) ×
        Multiplicative (ZMod 2) := by
      rw [Nat.sub_add_cancel hupper]
      exact coordinates
    exact rank_two_cyclic_times_two_four_generators hpgroup A hcommutative
      hselfCentralizing hnoEight (upper - 3) converted U
  · exact rank_two_large_exponent_four_generators hpgroup A hcommutative
      hselfCentralizing hnoEight upper lower hordered hlowerLarge coordinates U
  · have converted : A ≃* Multiplicative (ZMod (2 ^ (upper - 4 + 4))) ×
        Multiplicative (ZMod 4) := by
      rw [Nat.sub_add_cancel hupper]
      exact coordinates
    exact rank_two_cyclic_times_four_large_four_generators hpgroup A hcommutative
      hselfCentralizing hnoEight (upper - 4) converted U
  · exact small_cfour_four_generators hpgroup A hcommutative hselfCentralizing
      hnoEight (rankTwoAddCoordinates coordinates) U
  · exact c8Four A hcommutative hselfCentralizing (rankTwoAddCoordinates coordinates) U

include hpgroup hnoEight c8Four in
theorem rank_two_large_ambient_four_generators_of_c8_four (A : Subgroup S) [A.Normal]
    (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    {upper lower : ℕ} (hlower : 0 < lower) (hordered : lower ≤ upper)
    (hlarge : 4 ≤ upper + lower)
    (coordinates : A ≃* Multiplicative (ZMod (2 ^ upper)) ×
      Multiplicative (ZMod (2 ^ lower))) (U : Subgroup S) :
    ∃ X : Finset S, X.card ≤ 4 ∧ Subgroup.closure (X : Set S) = U := by
  obtain ⟨X, hX, hcard⟩ := rank_two_large_four_generators_of_c8_four hpgroup hnoEight c8Four
    A hcommutative hselfCentralizing hlower hordered hlarge coordinates U
  exact ambient_generators_of_subgroup_generators U X hX hcard

include hpgroup hnoEight c8Four in
theorem macwilliams_four_generators_of_c8_four :
    ∀ U : Subgroup S, ∃ X : Finset S, X.card ≤ 4 ∧ Subgroup.closure (X : Set S) = U := by
  obtain ⟨A, hnormal, hcommutative, hmaximal⟩ := exists_maximal_abelian_normal (Ambient := S)
  let : A.Normal := hnormal
  let : CommGroup A := { (inferInstance : Group A) with
    mul_comm := @mul_comm' A _ hcommutative }
  have hselfCentralizing := maximal_abelian_normal_selfCentralizing Nat.prime_two hpgroup
    A hcommutative hmaximal
  obtain ⟨normalGenerators, hnormalGenerates, hnormalCard⟩ :=
    no_normal_eight_abelian_normal_two_generators hpgroup hnoEight A hcommutative
  have hnormalRank := (pGeneratorRank_le_generators Nat.prime_two
    (hpgroup.to_subgroup A) normalGenerators hnormalGenerates).trans hnormalCard
  rcases commutative_pGroup_rank_two_coordinates Nat.prime_two (hpgroup.to_subgroup A)
      hnormalRank with hcyclic | ⟨upper, lower, hlower, hordered, ⟨coordinates⟩⟩
  · let : IsCyclic A := hcyclic
    intro U
    obtain ⟨X, hX, hcard⟩ := cyclic_maximal_abelian_normal_three_generators hpgroup A hmaximal U
    exact ambient_generators_of_subgroup_generators U X hX (hcard.trans (by decide))
  · intro U
    by_cases hsmall : upper + lower ≤ 3
    · obtain ⟨X, hX, hcard⟩ := small_rank_two_selfCentralizing_four_generators
        hpgroup A hlower hordered hsmall coordinates hselfCentralizing U
      exact ambient_generators_of_subgroup_generators U X hX hcard
    · exact rank_two_large_ambient_four_generators_of_c8_four hpgroup hnoEight c8Four
        A hcommutative hselfCentralizing hlower hordered (by omega) coordinates U

end C8FourBoundary

end CFSG.LargeEvenClassification.Helpers
