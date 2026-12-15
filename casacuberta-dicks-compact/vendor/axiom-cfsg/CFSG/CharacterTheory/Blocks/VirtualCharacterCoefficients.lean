/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Blocks/VirtualCharacterCoefficients.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Blocks.CharacterCriterion
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.Blocks.InnerProduct
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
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

public section

namespace CFSG

open TwoRankLowerBound.Helpers
open scoped BigOperators Classical

@[expose] noncomputable def blocksCharacterExpansion (G : Type) [Group G] :
    (BlocksIrr G →₀ ℤ) →ₗ[ℤ] (G → ℂ) :=
  Finsupp.linearCombination ℤ Subtype.val

theorem blocksCharacterExpansion_apply {G : Type} [Group G]
    (n : BlocksIrr G →₀ ℤ) (x : G) :
    blocksCharacterExpansion G n x = ∑ χ ∈ n.support, (n χ : ℂ) * (χ : G → ℂ) x := by
  simp only [blocksCharacterExpansion, Finsupp.linearCombination_apply, Finsupp.sum,
    Finset.sum_apply, zsmul_eq_mul, Pi.mul_apply, Pi.intCast_apply]

theorem blocksInnerProduct_irreducible {G : Type} [Group G] [Fintype G]
    (χ ψ : BlocksIrr G) :
    BlocksInnerProduct (χ : G → ℂ) (ψ : G → ℂ) = if χ = ψ then 1 else 0 := by
  have hχ := (Set.ext_iff.mp (blocksIrr_eq_irreducible_characters G) (χ : G → ℂ)).mp χ.property
  have hψ := (Set.ext_iff.mp (blocksIrr_eq_irreducible_characters G) (ψ : G → ℂ)).mp ψ.property
  obtain ⟨ρ, hρ, hρχ⟩ := hχ
  obtain ⟨σ, hσ, hσψ⟩ := hψ
  rw [blocksInnerProduct_eq_characterPairing _ (AddSubgroup.subset_closure ψ.property)]
  simpa only [hρχ, hσψ, Subtype.ext_iff] using characterPairing_irreducible ρ σ hρ hσ

theorem blocksCharacterExpansion_mem_virtual {G : Type} [Group G]
    (n : BlocksIrr G →₀ ℤ) : blocksCharacterExpansion G n ∈ BlocksVChar G := by
  rw [blocksCharacterExpansion, Finsupp.linearCombination_apply]
  exact (BlocksVChar G).sum_mem fun χ _ =>
    (BlocksVChar G).zsmul_mem (AddSubgroup.subset_closure χ.property) (n χ)

theorem blocksInnerProduct_expansion_coefficient {G : Type} [Group G] [Fintype G]
    (n : BlocksIrr G →₀ ℤ) (ψ : BlocksIrr G) :
    BlocksInnerProduct (blocksCharacterExpansion G n) (ψ : G → ℂ) = (n ψ : ℂ) := by
  rw [blocksInnerProduct_eq_characterPairing _ (AddSubgroup.subset_closure ψ.property)]
  have hexpansion : blocksCharacterExpansion G n = fun x =>
      ∑ χ : n.support, (n χ.val : ℂ) * (χ.val : G → ℂ) x := by
    funext x
    rw [blocksCharacterExpansion_apply, Finset.sum_subtype n.support (by intros; rfl)]
  rw [hexpansion, characterPairing_expansion_left]
  have hpair : ∀ χ : n.support,
      characterPairing (χ.val : G → ℂ) (ψ : G → ℂ) = if χ.val = ψ then 1 else 0 := by
    intro χ
    rw [← blocksInnerProduct_eq_characterPairing _ (AddSubgroup.subset_closure ψ.property)]
    exact blocksInnerProduct_irreducible χ.val ψ
  simp only [hpair, mul_ite, mul_one, mul_zero]
  change (∑ χ : n.support, if χ.val = ψ then (n χ.val : ℂ) else 0) = (n ψ : ℂ)
  have hconvert := Finset.sum_subtype (p := fun χ : BlocksIrr G => χ ∈ n.support)
    (F := (inferInstance : Fintype n.support))
    n.support (by intros; rfl)
    (fun χ => if χ = ψ then (n χ : ℂ) else 0)
  rw [← hconvert]
  by_cases hψ : ψ ∈ n.support
  · simp [hψ]
  · simp [hψ, Finsupp.notMem_support_iff.mp hψ]

theorem blocksCharacterExpansion_injective (G : Type) [Group G] [Fintype G] :
    Function.Injective (blocksCharacterExpansion G) := by
  intro n m hequal
  ext χ
  have hcoeff := congrArg (fun f => BlocksInnerProduct f (χ : G → ℂ)) hequal
  simpa only [blocksInnerProduct_expansion_coefficient, Int.cast_inj] using hcoeff

theorem blocksVChar_exists_unique_expansion {G : Type} [Group G] [Fintype G]
    {f : G → ℂ} (hf : f ∈ BlocksVChar G) :
    ∃! n : BlocksIrr G →₀ ℤ, blocksCharacterExpansion G n = f := by
  have hf' : f ∈ (blocksCharacterExpansion G).range := by
    rw [blocksCharacterExpansion, Finsupp.range_linearCombination, Subtype.range_val]
    have hequal := Submodule.span_int_eq_addSubgroupClosure (BlocksIrr G)
    change f ∈ AddSubgroup.closure (BlocksIrr G) at hf
    rw [← hequal] at hf
    exact hf
  obtain ⟨n, hn⟩ := hf'
  exact ⟨n, hn, fun m hm => blocksCharacterExpansion_injective G (hm.trans hn.symm)⟩

theorem characterPairing_blocks_expansion_right {G : Type} [Group G] [Fintype G]
    (f : G → ℂ) (n : BlocksIrr G →₀ ℤ) :
    characterPairing f (blocksCharacterExpansion G n) =
      ∑ χ ∈ n.support, (n χ : ℂ) * characterPairing f (χ : G → ℂ) := by
  have hexpansion : blocksCharacterExpansion G n = fun x =>
      ∑ χ : n.support, (n χ.val : ℂ) * (χ.val : G → ℂ) x := by
    funext x
    rw [blocksCharacterExpansion_apply, Finset.sum_subtype n.support (by intros; rfl)]
  rw [hexpansion, characterPairing_expansion_right]
  exact (Finset.sum_subtype (p := fun χ : BlocksIrr G => χ ∈ n.support)
    (F := (inferInstance : Fintype n.support)) n.support (by intros; rfl)
      (fun χ => (n χ : ℂ) * characterPairing f (χ : G → ℂ))).symm

theorem blocksInnerProduct_expansions {G : Type} [Group G] [Fintype G]
    (n m : BlocksIrr G →₀ ℤ) :
    BlocksInnerProduct (blocksCharacterExpansion G n) (blocksCharacterExpansion G m) =
      ((∑ χ ∈ m.support, n χ * m χ : ℤ) : ℂ) := by
  rw [blocksInnerProduct_eq_characterPairing _ (blocksCharacterExpansion_mem_virtual m),
    characterPairing_blocks_expansion_right]
  have hcoefficient : ∀ χ : BlocksIrr G,
      characterPairing (blocksCharacterExpansion G n) (χ : G → ℂ) = (n χ : ℂ) := by
    intro χ
    rw [← blocksInnerProduct_eq_characterPairing _ (AddSubgroup.subset_closure χ.property)]
    exact blocksInnerProduct_expansion_coefficient n χ
  simp only [hcoefficient, Int.cast_sum, Int.cast_mul]
  exact Finset.sum_congr rfl fun χ _ => mul_comm _ _

theorem blocksInnerProduct_expansion_norm {G : Type} [Group G] [Fintype G]
    (n : BlocksIrr G →₀ ℤ) :
    BlocksInnerProduct (blocksCharacterExpansion G n) (blocksCharacterExpansion G n) =
      ((∑ χ ∈ n.support, n χ ^ 2 : ℤ) : ℂ) := by
  simpa only [pow_two] using blocksInnerProduct_expansions n n

end CFSG
