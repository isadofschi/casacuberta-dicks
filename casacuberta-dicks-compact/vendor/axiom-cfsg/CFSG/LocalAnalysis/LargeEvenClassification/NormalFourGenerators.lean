/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/NormalFourGenerators.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianGeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.BinaryRank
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

universe groupUniverse

def automorphismNonidentityPermutation {Ambient : Type groupUniverse} [Group Ambient] :
    MulAut Ambient →* Equiv.Perm {element : Ambient // element ≠ 1} := {
  toFun := fun automorphism => automorphism.toEquiv.subtypeEquiv
    (fun _ => automorphism.map_ne_one_iff.symm)
  map_one' := by ext element; rfl
  map_mul' := by intro first second; ext element; rfl }

theorem automorphismNonidentityPermutation_injective {Ambient : Type groupUniverse}
    [Group Ambient] : Function.Injective (automorphismNonidentityPermutation (Ambient := Ambient)) := by
  intro first second heq
  apply MulEquiv.ext
  intro element
  by_cases hone : element = 1
  · rw [hone, map_one, map_one]
  · exact congrArg (fun permutation : Equiv.Perm {entry : Ambient // entry ≠ 1} =>
      (permutation ⟨element, hone⟩ : Ambient)) heq

theorem two_group_four_aut_embedding_cyclic {Acting Normal : Type groupUniverse}
    [Group Acting] [Group Normal] [Finite Acting] [Finite Normal]
    (hpacting : IsPGroup 2 Acting) (hcard : Nat.card Normal = 4)
    (embedding : Acting →* MulAut Normal) (hinjective : Function.Injective embedding) :
    IsCyclic Acting := by
  classical
  let : Fintype Normal := Fintype.ofFinite Normal
  let permutationAction := automorphismNonidentityPermutation.comp embedding
  have hpermutationInjective : Function.Injective permutationAction :=
    automorphismNonidentityPermutation_injective.comp hinjective
  have hdivides := card_dvd_of_injective_hom permutationAction hpermutationInjective
  have hnonidentityCard : Fintype.card {element : Normal // element ≠ 1} = 3 := by
    have hformula := Fintype.card_subtype_compl (fun element : Normal => element = 1)
    have hfiniteCard : Fintype.card Normal = 4 := Nat.card_eq_fintype_card.symm.trans hcard
    rw [hfiniteCard] at hformula
    simpa using hformula
  rw [Nat.card_eq_fintype_card (α := Equiv.Perm {element : Normal // element ≠ 1}),
    Fintype.card_perm, hnonidentityCard] at hdivides
  norm_num at hdivides
  obtain ⟨rank, hrankCard⟩ := hpacting.exists_card_eq
  have hrank : rank ≤ 1 := by
    by_contra hlarge
    have hfour : 4 ∣ 6 := by
      have hpower : 2 ^ 2 ∣ 2 ^ rank := Nat.pow_dvd_pow 2 (by omega)
      rw [← hrankCard] at hpower
      exact hpower.trans hdivides
    norm_num at hfour
  apply card_le_two_cyclic
  rw [hrankCard]
  exact (Nat.pow_le_pow_right (by decide : 0 < 2) hrank).trans (by decide)

theorem abelian_normal_four_three_generators {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] (hpgroup : IsPGroup 2 Ambient) (Normal : Subgroup Ambient) [Normal.Normal]
    (hcommutative : IsMulCommutative Normal) (hcard : Nat.card Normal = 4)
    (hselfCentralizing : Subgroup.centralizer (Normal : Set Ambient) = Normal)
    (SubgroupOfAmbient : Subgroup Ambient) :
    ∃ generators : Finset SubgroupOfAmbient,
      Subgroup.closure (generators : Set SubgroupOfAmbient) = ⊤ ∧ generators.card ≤ 3 := by
  let : CommGroup Normal := { (inferInstance : Group Normal) with
    mul_comm := @mul_comm' Normal _ hcommutative }
  have hnormalRank : pGeneratorRank 2 Normal ≤ 2 := by
    unfold pGeneratorRank
    have hquotientCard := Nat.card_le_card_of_surjective (QuotientGroup.mk' (frattini Normal))
      (QuotientGroup.mk'_surjective (frattini Normal))
    rw [hcard] at hquotientCard
    exact (Nat.log_mono_right (b := 2) hquotientCard).trans (by decide)
  let action := (MulAut.conjNormal (H := Normal)).comp SubgroupOfAmbient.subtype
  have hpaction := (hpgroup.to_subgroup SubgroupOfAmbient).of_surjective action.rangeRestrict
    action.rangeRestrict_surjective
  let : IsCyclic action.range := two_group_four_aut_embedding_cyclic hpaction hcard
    action.range.subtype Subtype.val_injective
  have hactionRank := cyclic_pGeneratorRank_le_one Nat.prime_two hpaction
  exact selfCentralizing_conj_subgroup_generator_bound Nat.prime_two hpgroup Normal hcommutative
    hselfCentralizing SubgroupOfAmbient hnormalRank hactionRank

end CFSG.LargeEvenClassification.Helpers
