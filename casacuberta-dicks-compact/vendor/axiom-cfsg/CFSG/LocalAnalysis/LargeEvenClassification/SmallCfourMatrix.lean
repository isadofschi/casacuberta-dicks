/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/SmallCfourMatrix.lean`.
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

@[expose] def smallCfourUpper : RankTwoBinaryResidue 1 := ((0, 1), (0, 0))

@[expose] def smallCfourLower : RankTwoBinaryResidue 1 := ((0, 0), (1, 0))

@[expose] def smallCfourAllOnes : RankTwoBinaryResidue 1 := ((1, 1), (1, 1))

@[expose] def smallCfourRotation : RankTwoBinaryResidue 1 := ((0, 1), (1, 1))

private theorem smallCfour_norm_candidates :
    ∀ x : RankTwoBinaryResidue 1,
      (x = smallCfourUpper ∨ x = smallCfourLower ∨ x = smallCfourAllOnes ∨
        x = smallCfourRotation ∨ x = smallCfourRotation + 1) →
      x ≠ 0 ∧ ∃ y : RankTwoBinaryResidue 1, (1 + x) * y = 1 ∧ y * (1 + x) = 1 := by
  decide +kernel

private theorem smallCfour_candidate_sums :
    smallCfourUpper + smallCfourLower + smallCfourAllOnes = 1 ∧
      smallCfourRotation + (smallCfourRotation + 1) = 1 := by
  decide +kernel

theorem small_cfour_matrix_hyperplane_norm_element
    (W : Submodule (ZMod 2) (RankTwoBinaryResidue 1))
    (hdimension : Module.finrank (ZMod 2) W = 3) :
    ∃ f ∈ W, f ≠ 0 ∧ IsUnit (1 + f) := by
  have hproper : W < ⊤ := by
    refine lt_top_iff_ne_top.mpr ?_
    intro htop
    rw [htop, finrank_top, rankTwoBinaryResidue_finrank] at hdimension
    omega
  obtain ⟨functional, hnonzero, hle⟩ := Submodule.exists_le_ker_of_lt_top W hproper
  have hkerProper : functional.ker < ⊤ :=
    lt_top_iff_ne_top.mpr (mt LinearMap.ker_eq_top.mp hnonzero)
  have hkerSmall := Submodule.finrank_lt_finrank_of_lt hkerProper
  rw [finrank_top, rankTwoBinaryResidue_finrank] at hkerSmall
  have hkerLarge := Submodule.finrank_mono hle
  have hkernel : W = functional.ker :=
    Submodule.eq_of_le_of_finrank_eq hle (by omega)
  by_contra hnone
  have hone (x : RankTwoBinaryResidue 1)
      (hx : x = smallCfourUpper ∨ x = smallCfourLower ∨ x = smallCfourAllOnes ∨
        x = smallCfourRotation ∨ x = smallCfourRotation + 1) : functional x = 1 := by
    have hgood := smallCfour_norm_candidates x hx
    have hnotMem : x ∉ W := by
      intro hmem
      exact hnone ⟨x, hmem, hgood.1, isUnit_iff_exists.mpr hgood.2⟩
    have hnonzeroValue : functional x ≠ 0 := by
      intro hz
      apply hnotMem
      rw [hkernel]
      exact hz
    have hbinary : ∀ z : ZMod 2, z ≠ 0 → z = 1 := by decide
    exact hbinary _ hnonzeroValue
  have hn1 := hone smallCfourUpper (Or.inl rfl)
  have hn2 := hone smallCfourLower (Or.inr (Or.inl rfl))
  have hn3 := hone smallCfourAllOnes (Or.inr (Or.inr (Or.inl rfl)))
  have hr := hone smallCfourRotation (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
  have hr1 := hone (smallCfourRotation + 1) (Or.inr (Or.inr (Or.inr (Or.inr rfl))))
  have hnSum := congrArg functional smallCfour_candidate_sums.1
  have hrSum := congrArg functional smallCfour_candidate_sums.2
  rw [map_add, map_add, hn1, hn2, hn3] at hnSum
  rw [map_add, hr, hr1] at hrSum
  have hbad : (1 : ZMod 2) + 1 + 1 = 1 + 1 := hnSum.trans hrSum.symm
  revert hbad
  decide

end CFSG.LargeEvenClassification.Helpers
