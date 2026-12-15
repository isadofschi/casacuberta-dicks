/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/HomocyclicOuterResidue.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoBinaryEndResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.ResidualRing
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

theorem rankTwoBinaryResidue_units_card :
    Nat.card (RankTwoBinaryResidue 1)ˣ = 6 ∧ Nat.card (RankTwoBinaryResidue 0)ˣ = 4 := by
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  decide

@[expose] def binaryResidueConjugationDifference {F : Type*} [Ring F]
    [Module (ZMod 2) F] (j : Fˣ) : F →ₗ[ZMod 2] F :=
  AddMonoidHom.toZModLinearMap 2 {
    toFun := fun x => (j : F) * x * (j⁻¹ : Fˣ).val - x
    map_zero' := by simp
    map_add' := by
      intro x y
      simp only [mul_add, add_mul]
      abel }

theorem binaryResidueConjugationDifference_ker (j : (RankTwoBinaryResidue 1)ˣ)
    (x : RankTwoBinaryResidue 1) :
    binaryResidueConjugationDifference j x = 0 ↔ (j : RankTwoBinaryResidue 1) * x = x * j := by
  change (j : RankTwoBinaryResidue 1) * x * (j⁻¹ : (RankTwoBinaryResidue 1)ˣ).val - x = 0 ↔ _
  rw [sub_eq_zero]
  constructor
  · intro h
    have h' := congrArg (fun z : RankTwoBinaryResidue 1 => z * j.val) h
    simpa only [mul_assoc, Units.inv_mul, mul_one] using h'
  · intro h
    rw [h, mul_assoc, Units.mul_inv, mul_one]

theorem homocyclic_residue_involution_centralizer_card :
    ∀ j : (RankTwoBinaryResidue 1)ˣ, j ≠ 1 → j ^ 2 = 1 →
      Fintype.card {x : RankTwoBinaryResidue 1 // j.val * x = x * j.val} = 4 ∧
        Fintype.card {x : RankTwoBinaryResidue 1 // j.val * x = x * j.val ∧ x * x = x} = 2 := by
  decide

private theorem binaryHomocyclicSubmodule_card_bound
    (V : Submodule (ZMod 2) (RankTwoBinaryResidue 1)) {bound : ℕ}
    (hcard : Nat.card V ≤ 2 ^ bound) : Module.finrank (ZMod 2) V ≤ bound := by
  rw [← FiniteField.pow_finrank_eq_natCard 2 V] at hcard
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hcard

theorem homocyclic_residue_outer_saving (j : (RankTwoBinaryResidue 1)ˣ)
    (hj : j ≠ 1) (hsquare : j ^ 2 = 1)
    (W : Submodule (ZMod 2) (RankTwoBinaryResidue 1)) :
    Module.finrank (ZMod 2) W ≤
      Module.finrank (ZMod 2) (residueSquareCommutatorSpan W) +
        Module.finrank (ZMod 2) (W.map (binaryResidueConjugationDifference j)) + 1 := by
  let delta := binaryResidueConjugationDifference j
  let restriction := delta.domRestrict W
  have hdimension := restriction.finrank_range_add_finrank_ker
  have hrange : restriction.range = W.map delta := by
    ext x
    simp only [LinearMap.mem_range, Submodule.mem_map]
    constructor
    · rintro ⟨w, hw⟩
      exact ⟨w, w.property, hw⟩
    · rintro ⟨w, hw, heq⟩
      exact ⟨⟨w, hw⟩, heq⟩
  rw [hrange] at hdimension
  have hcentral := homocyclic_residue_involution_centralizer_card j hj hsquare
  let toCentralizer : restriction.ker → {x : RankTwoBinaryResidue 1 // j.val * x = x * j.val} :=
    fun x => ⟨x.val.val, (binaryResidueConjugationDifference_ker j _).mp x.property⟩
  have hinjective : Function.Injective toCentralizer := by
    intro x y h
    apply Subtype.ext
    apply Subtype.ext
    exact congrArg (fun z => z.val) h
  have hcard := Nat.card_le_card_of_injective toCentralizer hinjective
  rw [Nat.card_eq_fintype_card (α := {x : RankTwoBinaryResidue 1 // j.val * x = x * j.val}),
    hcentral.1] at hcard
  have hkerRank : Module.finrank (ZMod 2) restriction.ker ≤ 2 := by
    rw [← FiniteField.pow_finrank_eq_natCard 2 restriction.ker] at hcard
    exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hcard
  by_cases hzero : residueSquareCommutatorSpan W = ⊥
  · have hidempotent (w : W) : (w : RankTwoBinaryResidue 1) * w = w := by
      have h := residue_square_mem_span W w.property
      rw [hzero] at h
      have h' : (w : RankTwoBinaryResidue 1) + w * w = 0 := h
      exact (eq_neg_of_add_eq_zero_right h').trans (ZModModule.neg_eq_self w.val)
    let toIdempotent : restriction.ker →
        {x : RankTwoBinaryResidue 1 // j.val * x = x * j.val ∧ x * x = x} :=
      fun x => ⟨x.val.val, (binaryResidueConjugationDifference_ker j _).mp x.property, hidempotent x.val⟩
    have hinj : Function.Injective toIdempotent := by
      intro x y h
      apply Subtype.ext
      apply Subtype.ext
      exact congrArg (fun z => z.val) h
    have hc := Nat.card_le_card_of_injective toIdempotent hinj
    rw [Nat.card_eq_fintype_card (α :=
      {x : RankTwoBinaryResidue 1 // j.val * x = x * j.val ∧ x * x = x}), hcentral.2,
      ← FiniteField.pow_finrank_eq_natCard 2 restriction.ker] at hc
    have hk : Module.finrank (ZMod 2) restriction.ker ≤ 1 :=
      (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hc
    change Module.finrank (ZMod 2) W ≤ Module.finrank (ZMod 2) (residueSquareCommutatorSpan W) +
      Module.finrank (ZMod 2) (W.map delta) + 1
    omega
  · have hc : Module.finrank (ZMod 2) (residueSquareCommutatorSpan W) ≠ 0 :=
      mt Submodule.finrank_eq_zero.mp hzero
    change Module.finrank (ZMod 2) W ≤ Module.finrank (ZMod 2) (residueSquareCommutatorSpan W) +
      Module.finrank (ZMod 2) (W.map delta) + 1
    omega

end CFSG.LargeEvenClassification.Helpers
