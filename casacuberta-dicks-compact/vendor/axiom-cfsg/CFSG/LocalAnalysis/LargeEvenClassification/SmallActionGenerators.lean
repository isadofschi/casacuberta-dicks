/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/SmallActionGenerators.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianGeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.ExtensionGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LargeEvenClassification.Helpers

universe groupUniverse targetUniverse

theorem card_le_two_cyclic {Ambient : Type groupUniverse} [Group Ambient] [Finite Ambient]
    (hcard : Nat.card Ambient ≤ 2) : IsCyclic Ambient := by
  have hpositive : 0 < Nat.card Ambient := Nat.card_pos
  have hcases : Nat.card Ambient = 1 ∨ Nat.card Ambient = 2 := by omega
  rcases hcases with hone | htwo
  · let : Subsingleton Ambient := (Nat.card_eq_one_iff_unique.mp hone).1
    infer_instance
  · let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    exact isCyclic_of_prime_card htwo

theorem cyclic_index_two_subgroup_generators {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] (Cyclic : Subgroup Ambient) [Cyclic.Normal] [IsCyclic Cyclic]
    (hindex : Cyclic.index ≤ 2) (SubgroupOfAmbient : Subgroup Ambient) :
    ∃ generators : Finset SubgroupOfAmbient,
      Subgroup.closure (generators : Set SubgroupOfAmbient) = ⊤ ∧ generators.card ≤ 2 := by
  let projection := QuotientGroup.mk' Cyclic
  let restriction := projection.comp SubgroupOfAmbient.subtype
  let quotient := restriction.rangeRestrict
  let kernelEmbedding : quotient.ker →* Cyclic := {
    toFun := fun element => ⟨element.val.val, by
      have hzero := congrArg (fun entry : restriction.range =>
        (entry : Ambient ⧸ Cyclic)) element.property
      change (QuotientGroup.mk' Cyclic) element.val.val = 1 at hzero
      exact (QuotientGroup.eq_one_iff _).mp hzero⟩
    map_one' := rfl
    map_mul' := fun _ _ => rfl }
  have hkernelInjective : Function.Injective kernelEmbedding := by
    intro first second heq
    apply Subtype.ext
    apply Subtype.ext
    exact congrArg (fun entry : Cyclic => (entry : Ambient)) heq
  let : IsCyclic quotient.ker := isCyclic_of_injective kernelEmbedding hkernelInjective
  have himageCard : Nat.card restriction.range ≤ 2 := by
    have hle := restriction.range.card_le_card_group
    rw [← Cyclic.index_eq_card] at hle
    exact hle.trans hindex
  let : IsCyclic restriction.range := card_le_two_cyclic himageCard
  exact extension_generator_bound quotient restriction.rangeRestrict_surjective
    (cyclic_generators (Ambient := quotient.ker))
    (cyclic_generators (Ambient := restriction.range))

theorem cyclic_large_subgroup_two_generators {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] (generator : Ambient) (hcard : Nat.card Ambient ≤ 2 * orderOf generator)
    (SubgroupOfAmbient : Subgroup Ambient) :
    ∃ generators : Finset SubgroupOfAmbient,
      Subgroup.closure (generators : Set SubgroupOfAmbient) = ⊤ ∧ generators.card ≤ 2 := by
  let Cyclic := Subgroup.zpowers generator
  have hpositive : 0 < Nat.card Cyclic := Nat.card_pos
  have hindex : Cyclic.index ≤ 2 := by
    have hformula := Cyclic.card_mul_index
    rw [show Nat.card Cyclic = orderOf generator from Nat.card_zpowers generator] at hpositive hformula
    nlinarith
  have hindexPositive : Cyclic.index ≠ 0 := Subgroup.index_ne_zero_of_finite
  have hnormal : Cyclic.Normal := by
    have hcases : Cyclic.index = 1 ∨ Cyclic.index = 2 := by omega
    rcases hcases with hone | htwo
    · exact Subgroup.normal_of_index_eq_one hone
    · exact Subgroup.normal_of_index_eq_two htwo
  let := hnormal
  exact cyclic_index_two_subgroup_generators Cyclic hindex SubgroupOfAmbient

end CFSG.LargeEvenClassification.Helpers
