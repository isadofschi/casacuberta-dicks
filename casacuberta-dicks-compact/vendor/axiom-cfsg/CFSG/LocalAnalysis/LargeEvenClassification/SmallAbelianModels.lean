/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/SmallAbelianModels.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianGeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.ConjugationGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallActionGenerators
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

universe groupUniverse targetUniverse

abbrev FourTwo := Multiplicative (ZMod 4) × Multiplicative (ZMod 2)

def fourTwoFirst : FourTwo := (Multiplicative.ofAdd 1, 1)

def fourTwoSecond : FourTwo := (1, Multiplicative.ofAdd 1)

theorem fourTwo_coordinates : ∀ element : FourTwo,
    ∃ first : Fin 4, ∃ second : Fin 2,
      fourTwoFirst ^ first.val * fourTwoSecond ^ second.val = element := by
  decide

theorem fourTwo_generators :
    Subgroup.closure ({fourTwoFirst, fourTwoSecond} : Set FourTwo) = ⊤ := by
  apply top_unique
  intro element _
  obtain ⟨first, second, rfl⟩ := fourTwo_coordinates element
  exact Subgroup.mul_mem _
    (Subgroup.pow_mem _ (Subgroup.subset_closure (by simp)) _)
    (Subgroup.pow_mem _ (Subgroup.subset_closure (by simp)) _)

theorem fourTwo_generator_rank : pGeneratorRank 2 FourTwo ≤ 2 := by
  have hpgroup : IsPGroup 2 FourTwo := by
    apply IsPGroup.of_card (n := 3)
    rw [Nat.card_eq_fintype_card]
    decide
  have hgenerates : Subgroup.closure (({fourTwoFirst, fourTwoSecond} : Finset FourTwo) :
      Set FourTwo) = ⊤ := by simpa using fourTwo_generators
  exact (pGeneratorRank_le_generators Nat.prime_two hpgroup _ hgenerates).trans (by decide)

theorem fourTwo_isPGroup : IsPGroup 2 FourTwo := by
  apply IsPGroup.of_card (n := 3)
  rw [Nat.card_eq_fintype_card]
  decide

def fourTwoRotate (element : FourTwo) : FourTwo :=
  (Multiplicative.ofAdd (element.1.toAdd + 2 * (element.2.toAdd.val : ZMod 4)),
    Multiplicative.ofAdd ((element.1.toAdd.val : ZMod 2) + element.2.toAdd))

def fourTwoRotation : MulAut FourTwo := {
  toFun := fourTwoRotate
  invFun := fun element => fourTwoRotate (fourTwoRotate (fourTwoRotate element))
  left_inv := by decide
  right_inv := by decide
  map_mul' := by decide }

theorem fourTwo_rotation_order : orderOf fourTwoRotation = 4 := by
  apply (orderOf_eq_iff (by decide : 0 < 4)).mpr
  constructor
  · decide
  · intro exponent hless hpositive
    interval_cases exponent <;> decide

abbrev FourTwoAutomorphismPairs := { pair : FourTwo × FourTwo //
  pair.1 ^ 4 = 1 ∧ pair.1 ^ 2 ≠ 1 ∧ pair.2 ^ 2 = 1 ∧ pair.2 ≠ 1 ∧ pair.2 ≠ pair.1 ^ 2 }

theorem fourTwo_automorphism_pairs_card : Nat.card FourTwoAutomorphismPairs = 8 := by
  rw [Nat.card_eq_fintype_card]
  decide

def fourTwoAutomorphismPair (automorphism : MulAut FourTwo) : FourTwoAutomorphismPairs :=
  ⟨(automorphism fourTwoFirst, automorphism fourTwoSecond), by
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · rw [← map_pow, show fourTwoFirst ^ 4 = 1 from by decide, map_one]
    · intro heq
      have hzero : automorphism (fourTwoFirst ^ 2) = automorphism 1 := by
        simpa only [map_pow, map_one] using heq
      exact (by decide : fourTwoFirst ^ 2 ≠ 1) (automorphism.injective hzero)
    · rw [← map_pow, show fourTwoSecond ^ 2 = 1 from by decide, map_one]
    · intro heq
      exact (by decide : fourTwoSecond ≠ 1)
        (automorphism.injective (heq.trans (map_one automorphism).symm))
    · intro heq
      have hequal : automorphism fourTwoSecond = automorphism (fourTwoFirst ^ 2) := by
        simpa only [map_pow] using heq
      exact (by decide : fourTwoSecond ≠ fourTwoFirst ^ 2) (automorphism.injective hequal)⟩

theorem fourTwoAutomorphismPair_injective : Function.Injective fourTwoAutomorphismPair := by
  intro first second heq
  have hpairs := congrArg (fun pair : FourTwoAutomorphismPairs => pair.val) heq
  apply MulEquiv.toMonoidHom_injective
  apply MonoidHom.eq_of_eqOn_dense fourTwo_generators
  intro element helement
  rcases helement with rfl | rfl
  · exact congrArg Prod.fst hpairs
  · exact congrArg Prod.snd hpairs

theorem fourTwo_automorphism_card_le : Nat.card (MulAut FourTwo) ≤ 8 := by
  have hcard := Nat.card_le_card_of_injective fourTwoAutomorphismPair
    fourTwoAutomorphismPair_injective
  rwa [fourTwo_automorphism_pairs_card] at hcard

theorem fourTwo_automorphism_subgroup_two_generators (Action : Subgroup (MulAut FourTwo)) :
    ∃ generators : Finset Action, Subgroup.closure (generators : Set Action) = ⊤ ∧
      generators.card ≤ 2 := by
  apply cyclic_large_subgroup_two_generators fourTwoRotation _ Action
  rw [fourTwo_rotation_order]
  exact fourTwo_automorphism_card_le

theorem fourTwo_automorphism_embedding_generator_rank {Acting : Type groupUniverse}
    [Group Acting] [Finite Acting] (hpacting : IsPGroup 2 Acting)
    (embedding : Acting →* MulAut FourTwo) (hinjective : Function.Injective embedding) :
    pGeneratorRank 2 Acting ≤ 2 := by
  let equivalence := MonoidHom.ofInjective hinjective
  rw [pGeneratorRank_mulEquiv Nat.prime_two hpacting equivalence]
  obtain ⟨generators, hgenerates, hcard⟩ :=
    fourTwo_automorphism_subgroup_two_generators embedding.range
  have hpimage := hpacting.of_surjective embedding.rangeRestrict embedding.rangeRestrict_surjective
  exact (pGeneratorRank_le_generators Nat.prime_two hpimage generators hgenerates).trans hcard

theorem fourTwo_selfCentralizing_four_generators {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] (hpgroup : IsPGroup 2 Ambient) (Normal : Subgroup Ambient) [Normal.Normal]
    (equivalence : Normal ≃* FourTwo)
    (hselfCentralizing : Subgroup.centralizer (Normal : Set Ambient) = Normal)
    (SubgroupOfAmbient : Subgroup Ambient) :
    ∃ generators : Finset SubgroupOfAmbient,
      Subgroup.closure (generators : Set SubgroupOfAmbient) = ⊤ ∧ generators.card ≤ 4 := by
  have hcommutative : IsMulCommutative Normal := by
    apply isMulCommutative_iff.mpr
    intro first second
    apply equivalence.injective
    rw [map_mul, map_mul, mul_comm]
  have hnormalRank : pGeneratorRank 2 Normal ≤ 2 := by
    rw [pGeneratorRank_mulEquiv Nat.prime_two (hpgroup.to_subgroup Normal) equivalence]
    exact fourTwo_generator_rank
  let action := (MulAut.conjNormal (H := Normal)).comp SubgroupOfAmbient.subtype
  let actionEquivalence := MulAut.congr equivalence
  let embedding := actionEquivalence.toMonoidHom.comp action.range.subtype
  have hinjective : Function.Injective embedding :=
    actionEquivalence.injective.comp Subtype.val_injective
  have hpaction := (hpgroup.to_subgroup SubgroupOfAmbient).of_surjective action.rangeRestrict
    action.rangeRestrict_surjective
  have hactionRank := fourTwo_automorphism_embedding_generator_rank hpaction embedding hinjective
  exact selfCentralizing_conj_subgroup_generator_bound Nat.prime_two hpgroup Normal hcommutative
    hselfCentralizing SubgroupOfAmbient hnormalRank hactionRank

end CFSG.LargeEvenClassification.Helpers
