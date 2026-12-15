/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/MacWilliamsFrattini.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.ElementaryLinear
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniElementary
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.IndependentKernelCount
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

universe groupUniverse indexUniverse

theorem pGeneratorRank_eq_group_rank {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] {prime : ℕ} (hprime : prime.Prime) (hpgroup : IsPGroup prime Ambient) :
    pGeneratorRank prime Ambient = Group.rank Ambient := by
  obtain ⟨minimal, hminimalCard, hminimalGenerates⟩ := Group.rank_spec Ambient
  obtain ⟨generators, hgenerates, hcard⟩ := pGeneratorRank_generators hprime hpgroup
  apply le_antisymm
  · rw [← hminimalCard]
    exact pGeneratorRank_le_generators hprime hpgroup minimal hminimalGenerates
  · rw [← hcard]
    exact Group.rank_le hgenerates

noncomputable def normalFrattiniQuotientEquivImage {Ambient : Type groupUniverse} [Group Ambient]
    (Normal : Subgroup Ambient) :
    Normal ⧸ (frattini Ambient).subgroupOf Normal ≃*
      Normal.map (QuotientGroup.mk' (frattini Ambient)) := by
  let projection := QuotientGroup.mk' (frattini Ambient)
  let restriction := projection.subgroupMap Normal
  have hkernel : (frattini Ambient).subgroupOf Normal = restriction.ker := by
    ext element
    change (element : Ambient) ∈ frattini Ambient ↔ restriction element = 1
    constructor
    · intro hmem
      exact Subtype.ext ((QuotientGroup.eq_one_iff _).mpr hmem)
    · intro heq
      exact (QuotientGroup.eq_one_iff _).mp (congrArg Subtype.val heq)
  exact QuotientGroup.liftEquiv _ (projection.subgroupMap_surjective Normal) hkernel

theorem normal_frattini_quotient_elementary {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] {prime : ℕ} (hprime : prime.Prime) (hpgroup : IsPGroup prime Ambient)
    (Normal : Subgroup Ambient) :
    IsMulCommutative (Normal ⧸ (frattini Ambient).subgroupOf Normal) ∧
      ∀ element : Normal ⧸ (frattini Ambient).subgroupOf Normal, element ^ prime = 1 := by
  let : CommGroup (Ambient ⧸ frattini Ambient) := pGroupFrattiniCommGroup hprime hpgroup
  let equivalence := normalFrattiniQuotientEquivImage Normal
  constructor
  · apply IsMulCommutative.of_comm
    intro first second
    apply equivalence.injective
    rw [map_mul, map_mul, mul_comm]
  · intro element
    apply equivalence.injective
    rw [map_pow, map_one]
    apply Subtype.ext
    exact pGroup_frattini_quotient_exponent hprime hpgroup (equivalence element)

theorem normal_frattini_kernel_generator_count {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] {prime : ℕ} (hprime : prime.Prime) (hpgroup : IsPGroup prime Ambient)
    (Normal : Subgroup Ambient) [Normal.Normal] :
    let _ : CommGroup (Normal ⧸ (frattini Ambient).subgroupOf Normal) :=
      { (inferInstance : Group (Normal ⧸ (frattini Ambient).subgroupOf Normal)) with
        mul_comm := @mul_comm' _ _ (normal_frattini_quotient_elementary hprime hpgroup Normal).1 }
    ∃ module : Module (ZMod prime)
        (Additive (Normal ⧸ (frattini Ambient).subgroupOf Normal)),
      let _ := module
      pGeneratorRank prime Ambient = pGeneratorRank prime (Ambient ⧸ Normal) +
        Module.finrank (ZMod prime) (Additive (Normal ⧸ (frattini Ambient).subgroupOf Normal)) := by
  dsimp only
  let : CommGroup (Normal ⧸ (frattini Ambient).subgroupOf Normal) :=
    { (inferInstance : Group (Normal ⧸ (frattini Ambient).subgroupOf Normal)) with
      mul_comm := @mul_comm' _ _ (normal_frattini_quotient_elementary hprime hpgroup Normal).1 }
  let module : Module (ZMod prime)
      (Additive (Normal ⧸ (frattini Ambient).subgroupOf Normal)) :=
    elementaryZModModule (normal_frattini_quotient_elementary hprime hpgroup Normal).2
  refine ⟨module, ?_⟩
  have hformula := pGeneratorRank_extension hprime hpgroup (QuotientGroup.mk' Normal)
    (QuotientGroup.mk'_surjective Normal)
  rw [QuotientGroup.ker_mk',
    ← Nat.card_congr (normalFrattiniQuotientEquivImage Normal).toEquiv,
    elementary_log_card_eq_finrank hprime] at hformula
  exact hformula

theorem normal_frattini_independent_generator_bound {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] {Index : Type indexUniverse} [Fintype Index] {prime bound : ℕ}
    (hprime : prime.Prime) (hpgroup : IsPGroup prime Ambient) (Normal : Subgroup Ambient)
    [Normal.Normal] (hbound : pGeneratorRank prime Normal ≤ bound) (family : Index → Normal)
    (hfrattini : ∀ index, (family index : Ambient) ∈ frattini Ambient) :
    let _ : CommGroup (Normal ⧸ frattini Normal) :=
      pGroupFrattiniCommGroup hprime (hpgroup.to_subgroup Normal)
    ∀ module : Module (ZMod prime) (Additive (Normal ⧸ frattini Normal)),
      let _ := module
      LinearIndependent (ZMod prime)
        (fun index => Additive.ofMul ((QuotientGroup.mk' (frattini Normal)) (family index))) →
      pGeneratorRank prime Ambient ≤ pGeneratorRank prime (Ambient ⧸ Normal) +
        (bound - Fintype.card Index) := by
  dsimp only
  let : CommGroup (Normal ⧸ frattini Normal) :=
    pGroupFrattiniCommGroup hprime (hpgroup.to_subgroup Normal)
  let : Fact prime.Prime := ⟨hprime⟩
  intro module
  let := module
  intro hindependent
  have hcount : Fintype.card Index ≤ pGeneratorRank prime Normal := by
    rw [pGeneratorRank_eq_frattini_finrank hprime (hpgroup.to_subgroup Normal) module]
    exact hindependent.fintype_card_le_finrank
  have hsaving := pGeneratorRank_normal_independent_saving hprime hpgroup Normal family hfrattini
    module hindependent
  omega

end CFSG.LargeEvenClassification.Helpers
