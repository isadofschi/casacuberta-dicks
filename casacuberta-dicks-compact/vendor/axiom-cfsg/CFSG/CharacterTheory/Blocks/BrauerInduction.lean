/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Blocks/BrauerInduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open scoped Pointwise` added (Set.neg is scoped in our Mathlib).

public import CFSG.CharacterTheory.Blocks.CharacterCriterion
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.Blocks.VirtualCharacterRing
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerInduction
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.ElementaryInductionLattice
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.RootInduction
public import CFSG.CharacterTheory.TwoRankLowerBound.VirtualCharacters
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
open scoped BigOperators Pointwise

@[expose] def BlocksElementaryInductionLattice (G : Type) [Group G] [Fintype G] :
    AddSubgroup (G → ℂ) :=
  AddSubgroup.closure {f | ∃ E : Subgroup G, BlocksBrauerElementary E ∧
    ∃ φ : E → ℂ, φ ∈ BlocksVChar E ∧ inducedFunction E φ = f}

theorem blocksElementaryInductionLattice_eq_native (G : Type) [Group G] [Fintype G] :
    BlocksElementaryInductionLattice G = (elementaryInductionLattice G).toAddSubgroup := by
  simp only [BlocksElementaryInductionLattice, elementaryInductionLattice,
    blocksBrauerElementary_iff, blocksVChar_eq_virtualCharacters,
    Submodule.mem_toAddSubgroup, Submodule.span_int_eq_addSubgroupClosure]

theorem inducedFunction_mem_blocksVChar {G : Type} [Group G] [Fintype G]
    (E : Subgroup G) {φ : E → ℂ} (hφ : φ ∈ BlocksVChar E) :
    inducedFunction E φ ∈ BlocksVChar G := by
  rw [blocksVChar_eq_virtualCharacters, Submodule.mem_toAddSubgroup] at hφ ⊢
  exact inducedFunction_mem_virtualCharacters E hφ

theorem blocksElementaryInductionLattice_le_virtual (G : Type) [Group G] [Fintype G] :
    BlocksElementaryInductionLattice G ≤ BlocksVChar G := by
  rw [blocksElementaryInductionLattice_eq_native, blocksVChar_eq_virtualCharacters]
  exact elementaryInductionLattice_le_virtual

theorem blocksVChar_mul_elementaryInductionLattice {G : Type} [Group G] [Fintype G]
    {β y : G → ℂ} (hβ : β ∈ BlocksVChar G)
    (hy : y ∈ BlocksElementaryInductionLattice G) :
    β * y ∈ BlocksElementaryInductionLattice G := by
  rw [blocksVChar_eq_virtualCharacters, Submodule.mem_toAddSubgroup] at hβ
  rw [blocksElementaryInductionLattice_eq_native, Submodule.mem_toAddSubgroup] at hy ⊢
  exact virtual_mul_elementaryInductionLattice β y hβ hy

@[expose] def blocksElementaryInductionIdeal (G : Type) [Group G] [Fintype G] :
    Ideal (blocksVCharSubring G) where
  carrier := {y | (y : G → ℂ) ∈ BlocksElementaryInductionLattice G}
  zero_mem' := (BlocksElementaryInductionLattice G).zero_mem
  add_mem' := (BlocksElementaryInductionLattice G).add_mem
  smul_mem' := by
    intro β y hy
    exact blocksVChar_mul_elementaryInductionLattice β.property hy

theorem blocksElementaryInductionLattice_eq_virtual (G : Type) [Group G] [Fintype G] :
    BlocksElementaryInductionLattice G = BlocksVChar G := by
  rw [blocksElementaryInductionLattice_eq_native, elementaryInductionLattice_eq_virtual,
    blocksVChar_eq_virtualCharacters]

theorem blocksElementaryInductionLattice_exists_list {G : Type} [Group G] [Fintype G]
    {f : G → ℂ} (hf : f ∈ BlocksElementaryInductionLattice G) :
    ∃ l : List (G → ℂ),
      (∀ g ∈ l, ∃ E : Subgroup G, BlocksBrauerElementary E ∧
        ∃ φ : E → ℂ, φ ∈ BlocksVChar E ∧ inducedFunction E φ = g) ∧ l.sum = f := by
  let generators : Set (G → ℂ) := {g | ∃ E : Subgroup G, BlocksBrauerElementary E ∧
    ∃ φ : E → ℂ, φ ∈ BlocksVChar E ∧ inducedFunction E φ = g}
  have hneg : -generators ⊆ generators := by
    intro g hg
    obtain ⟨E, hE, φ, hφ, hφg⟩ := Set.mem_neg.mp hg
    refine ⟨E, hE, -φ, (BlocksVChar E).neg_mem hφ, ?_⟩
    change (inducedFunctionLinearMap E) (-φ) = g
    rw [map_neg]
    change -inducedFunction E φ = g
    rw [hφg, neg_neg]
  have hf' : f ∈ (AddSubgroup.closure generators).toAddSubmonoid := hf
  rw [AddSubgroup.closure_toAddSubmonoid, Set.union_eq_self_of_subset_right hneg] at hf'
  exact AddSubmonoid.exists_list_of_mem_closure hf'

theorem blocksVChar_exists_elementary_induction_sum {G : Type} [Group G] [Fintype G]
    {f : G → ℂ} (hf : f ∈ BlocksVChar G) :
    ∃ (r : ℕ) (E : Fin r → Subgroup G) (φ : (i : Fin r) → E i → ℂ),
      (∀ i, BlocksBrauerElementary (E i)) ∧ (∀ i, φ i ∈ BlocksVChar (E i)) ∧
      f = ∑ i, inducedFunction (E i) (φ i) := by
  classical
  rw [← blocksElementaryInductionLattice_eq_virtual] at hf
  obtain ⟨l, hl, hsum⟩ := blocksElementaryInductionLattice_exists_list hf
  choose E hE φ hφ hφg using fun i : Fin l.length => hl (l.get i) (l.get_mem i)
  refine ⟨l.length, E, φ, hE, hφ, ?_⟩
  simp only [hφg]
  rw [← List.sum_ofFn, List.ofFn_get]
  exact hsum.symm

end CFSG
