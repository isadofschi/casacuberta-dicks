/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Blocks/NormTwo.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Blocks.CharacterCriterion
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.Blocks.InnerProduct
public import CFSG.CharacterTheory.Blocks.VirtualCharacterCoefficients
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.VirtualNormOne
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
public import Mathlib.NumberTheory.Niven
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

public noncomputable section

namespace CFSG

open TwoRankLowerBound.Helpers
open scoped BigOperators Classical

theorem integer_norm_two_two_coefficients {index : Type*} [Fintype index]
    (coefficient : index → ℤ) (hnorm : ∑ label, coefficient label ^ 2 = 2) :
    ∃ first second, first ≠ second ∧
      (coefficient first = 1 ∨ coefficient first = -1) ∧
      (coefficient second = 1 ∨ coefficient second = -1) ∧
      ∀ other, other ≠ first → other ≠ second → coefficient other = 0 := by
  have hexists : ∃ first, coefficient first ≠ 0 := by
    by_contra! hzero
    simp only [hzero, zero_pow (by decide : 2 ≠ 0), Finset.sum_const_zero] at hnorm
    norm_num at hnorm
  obtain ⟨first, hfirst⟩ := hexists
  have hbound : coefficient first ^ 2 ≤ 2 := by
    rw [← hnorm]
    exact Finset.single_le_sum (fun member _ => sq_nonneg (coefficient member))
      (Finset.mem_univ _)
  have hsquare : coefficient first ^ 2 = 1 :=
    Int.sq_eq_one_of_sq_le_three (by omega) hfirst
  have herase : (∑ member ∈ Finset.univ.erase first, coefficient member ^ 2) = 1 := by
    have hsplit := Finset.sum_erase_add (Finset.univ : Finset index)
      (fun member => coefficient member ^ 2) (Finset.mem_univ first)
    rw [hnorm, hsquare] at hsplit
    omega
  have herase' : (∑ member : Finset.univ.erase first, coefficient member.val ^ 2) = 1 := by
    rwa [Finset.sum_subtype (Finset.univ.erase first) (by intros; rfl)] at herase
  obtain ⟨second, hsecond, houtside⟩ := integer_norm_one_single_coefficient
    (fun member : Finset.univ.erase first => coefficient member.val) herase'
  refine ⟨first, second.val, (Finset.mem_erase.mp second.property).1.symm,
    sq_eq_one_iff.mp hsquare, hsecond, ?_⟩
  intro other hnefirst hnesecond
  exact houtside ⟨other, Finset.mem_erase.mpr ⟨hnefirst, Finset.mem_univ _⟩⟩ (by
    intro hequal
    exact hnesecond (congrArg Subtype.val hequal))

theorem blocksVChar_norm_two_signed_irreducibles {G : Type} [Group G] [Fintype G]
    {f : G → ℂ} (hf : f ∈ BlocksVChar G) (hnorm : BlocksInnerProduct f f = 2) :
    ∃ (χ ψ : BlocksIrr G) (ε η : ℤ), χ ≠ ψ ∧ (ε = 1 ∨ ε = -1) ∧
      (η = 1 ∨ η = -1) ∧ f = (ε : ℂ) • (χ : G → ℂ) + (η : ℂ) • (ψ : G → ℂ) := by
  obtain ⟨n, hn, _⟩ := blocksVChar_exists_unique_expansion hf
  have hsum : (∑ χ ∈ n.support, n χ ^ 2 : ℤ) = 2 := by
    apply Int.cast_injective (α := ℂ)
    rw [Int.cast_ofNat, ← blocksInnerProduct_expansion_norm, hn]
    exact hnorm
  have hsum' : (∑ χ : n.support, n χ.val ^ 2 : ℤ) = 2 := by
    rwa [Finset.sum_subtype n.support (by intros; rfl)] at hsum
  obtain ⟨χ, ψ, hne, hχ, hψ, houtside⟩ := integer_norm_two_two_coefficients
    (fun χ : n.support => n χ.val) hsum'
  refine ⟨χ.val, ψ.val, n χ.val, n ψ.val,
    (fun hequal => hne (Subtype.ext hequal)), hχ, hψ, ?_⟩
  rw [← hn]
  funext x
  rw [blocksCharacterExpansion_apply]
  change (∑ ρ ∈ n.support, (n ρ : ℂ) * (ρ : G → ℂ) x) =
    (n χ.val : ℂ) * (χ.val : G → ℂ) x + (n ψ.val : ℂ) * (ψ.val : G → ℂ) x
  rw [← Finset.add_sum_erase n.support
    (fun ρ => (n ρ : ℂ) * (ρ : G → ℂ) x) χ.property]
  congr 1
  apply Finset.sum_eq_single ψ.val
  · intro ρ hρ hneψ
    have hneχ : (⟨ρ, (Finset.mem_erase.mp hρ).2⟩ : n.support) ≠ χ := by
      intro hequal
      exact (Finset.mem_erase.mp hρ).1 (congrArg Subtype.val hequal)
    have hneψ' : (⟨ρ, (Finset.mem_erase.mp hρ).2⟩ : n.support) ≠ ψ := by
      intro hequal
      exact hneψ (congrArg Subtype.val hequal)
    rw [houtside _ hneχ hneψ', Int.cast_zero, zero_mul]
  · intro hnot
    exact (hnot (Finset.mem_erase.mpr
      ⟨(fun hequal => hne (Subtype.ext hequal.symm)), ψ.property⟩)).elim

theorem blocksIrr_identity_re_pos {G : Type} [Group G] (χ : BlocksIrr G) :
    0 < ((χ : G → ℂ) 1).re := by
  have hχ := (Set.ext_iff.mp (blocksIrr_eq_irreducible_characters G) (χ : G → ℂ)).mp
    χ.property
  obtain ⟨ρ, hρ, hρχ⟩ := hχ
  have hdim : 0 < Module.finrank ℂ ρ.vector := by
    apply Nat.pos_of_ne_zero
    intro hzero
    apply irreducible_character_degree_ne_zero ρ hρ
    rw [FiniteComplexRepresentation.character, Representation.char_one, hzero, Nat.cast_zero]
  rw [← hρχ, FiniteComplexRepresentation.character, Representation.char_one,
    Complex.natCast_re]
  exact Nat.cast_pos.mpr hdim

theorem blocksVChar_degree_zero_norm_two_signed_difference
    {G : Type} [Group G] [Fintype G] {f : G → ℂ}
    (hf : f ∈ BlocksVChar G) (hnorm : BlocksInnerProduct f f = 2) (hdegree : f 1 = 0) :
    ∃ (χ ψ : BlocksIrr G) (ε : ℤ), χ ≠ ψ ∧ (ε = 1 ∨ ε = -1) ∧
      (χ : G → ℂ) 1 = (ψ : G → ℂ) 1 ∧
      f = (ε : ℂ) • (χ : G → ℂ) - (ε : ℂ) • (ψ : G → ℂ) := by
  obtain ⟨χ, ψ, ε, η, hne, hε, hη, hexpansion⟩ :=
    blocksVChar_norm_two_signed_irreducibles hf hnorm
  have hid : (ε : ℂ) * (χ : G → ℂ) 1 + (η : ℂ) * (ψ : G → ℂ) 1 = 0 := by
    simpa only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hdegree] using
      (congrFun hexpansion 1).symm
  have hreal : (ε : ℝ) * ((χ : G → ℂ) 1).re +
      (η : ℝ) * ((ψ : G → ℂ) 1).re = 0 := by
    simpa only [Complex.add_re, Complex.mul_re, Complex.intCast_re,
      Complex.intCast_im, zero_mul, sub_zero, Complex.zero_re] using congrArg Complex.re hid
  have hχpos := blocksIrr_identity_re_pos χ
  have hψpos := blocksIrr_identity_re_pos ψ
  have hsigns : η = -ε := by
    rcases hε with hε | hε <;> rcases hη with hη | hη <;>
      norm_num [hε, hη] at hreal ⊢ <;> linarith
  have hεne : (ε : ℂ) ≠ 0 := by
    rcases hε with rfl | rfl <;> norm_num
  have hequal : (χ : G → ℂ) 1 = (ψ : G → ℂ) 1 := by
    apply sub_eq_zero.mp
    apply (mul_eq_zero.mp ?_).resolve_left hεne
    calc
      (ε : ℂ) * ((χ : G → ℂ) 1 - (ψ : G → ℂ) 1) =
          (ε : ℂ) * (χ : G → ℂ) 1 + (η : ℂ) * (ψ : G → ℂ) 1 := by
        rw [hsigns, Int.cast_neg]
        ring
      _ = 0 := hid
  refine ⟨χ, ψ, ε, hne, hε, hequal, ?_⟩
  simpa only [hsigns, Int.cast_neg, neg_smul, sub_eq_add_neg] using hexpansion

theorem blocksVChar_degree_zero_norm_two_orthonormal_difference
    {G : Type} [Group G] [Fintype G] {f : G → ℂ}
    (hf : f ∈ BlocksVChar G) (hnorm : BlocksInnerProduct f f = 2) (hdegree : f 1 = 0) :
    ∃ (χ ψ : BlocksIrr G) (ε : ℤ) (a b : G → ℂ),
      χ ≠ ψ ∧ (ε = 1 ∨ ε = -1) ∧ (χ : G → ℂ) 1 = (ψ : G → ℂ) 1 ∧
      a = (ε : ℂ) • (χ : G → ℂ) ∧ b = (ε : ℂ) • (ψ : G → ℂ) ∧
      a ∈ BlocksVChar G ∧ b ∈ BlocksVChar G ∧
      BlocksInnerProduct a a = 1 ∧ BlocksInnerProduct b b = 1 ∧
      BlocksInnerProduct a b = 0 ∧ BlocksInnerProduct b a = 0 ∧
      a 1 = b 1 ∧ f = a - b := by
  obtain ⟨χ, ψ, ε, hne, hε, hequal, hexpansion⟩ :=
    blocksVChar_degree_zero_norm_two_signed_difference hf hnorm hdegree
  have hχ : (χ : G → ℂ) ∈ BlocksVChar G := AddSubgroup.subset_closure χ.property
  have hψ : (ψ : G → ℂ) ∈ BlocksVChar G := AddSubgroup.subset_closure ψ.property
  have hχnorm : BlocksInnerProduct (χ : G → ℂ) (χ : G → ℂ) = 1 := by
    simp [blocksInnerProduct_irreducible]
  have hψnorm : BlocksInnerProduct (ψ : G → ℂ) (ψ : G → ℂ) = 1 := by
    simp [blocksInnerProduct_irreducible]
  have horth : BlocksInnerProduct (χ : G → ℂ) (ψ : G → ℂ) = 0 := by
    simp [blocksInnerProduct_irreducible, hne]
  have horth' : BlocksInnerProduct (ψ : G → ℂ) (χ : G → ℂ) = 0 := by
    simp [blocksInnerProduct_irreducible, hne.symm]
  have hneg (a b : G → ℂ) : BlocksInnerProduct (-a) (-b) = BlocksInnerProduct a b := by
    simp only [BlocksInnerProduct, Pi.neg_apply, map_neg, neg_mul_neg]
  rcases hε with rfl | rfl
  · refine ⟨χ, ψ, 1, (χ : G → ℂ), (ψ : G → ℂ), hne, Or.inl rfl, hequal,
      ?_, ?_, hχ, hψ, hχnorm, hψnorm, horth, horth', hequal, ?_⟩
    · simp only [Int.cast_one, one_smul]
    · simp only [Int.cast_one, one_smul]
    · simpa only [Int.cast_one, one_smul] using hexpansion
  · refine ⟨χ, ψ, -1, -(χ : G → ℂ), -(ψ : G → ℂ), hne, Or.inr rfl, hequal,
      ?_, ?_, (BlocksVChar G).neg_mem hχ, (BlocksVChar G).neg_mem hψ,
      ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp only [Int.cast_neg, Int.cast_one, neg_one_smul]
    · simp only [Int.cast_neg, Int.cast_one, neg_one_smul]
    · rwa [hneg]
    · rwa [hneg]
    · rwa [hneg]
    · rwa [hneg]
    · simpa only [Pi.neg_apply] using congrArg Neg.neg hequal
    · simpa only [Int.cast_neg, Int.cast_one, neg_one_smul] using hexpansion

end CFSG
