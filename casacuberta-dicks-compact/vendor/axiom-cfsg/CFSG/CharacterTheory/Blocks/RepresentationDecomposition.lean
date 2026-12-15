/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Blocks/RepresentationDecomposition.lean`.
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

open scoped BigOperators Classical

namespace CFSG

open TwoRankLowerBound.Helpers

universe u

theorem complex_representation_invariant_complement {G : Type*} [Group G] [Finite G]
    {V : Type*} [AddCommGroup V] [Module ℂ V] (ρ : Representation ℂ G V) (W : Submodule ℂ V)
    (hW : ∀ (g : G), ∀ v ∈ W, ρ g v ∈ W) :
    ∃ W' : Submodule ℂ V, IsCompl W W' ∧ ∀ (g : G), ∀ v ∈ W', ρ g v ∈ W' := by
  have : NeZero (Nat.card G : ℂ) := ⟨Nat.cast_ne_zero.mpr Nat.card_pos.ne'⟩
  let Wr : Subrepresentation ρ := ⟨W, fun g v hv => hW g v hv⟩
  obtain ⟨Wc, hWc⟩ := ComplementedLattice.exists_isCompl Wr
  refine ⟨Wc.toSubmodule, ⟨?_, ?_⟩, fun g v hv => Wc.apply_mem_toSubmodule g hv⟩
  · rw [disjoint_iff]
    exact congrArg Subrepresentation.toSubmodule hWc.inf_eq_bot
  · rw [codisjoint_iff]
    exact congrArg Subrepresentation.toSubmodule hWc.sup_eq_top

theorem natural_expansion_eq_blocksCharacterExpansion {G : Type} [Group G]
    (m : BlocksIrr G →₀ ℕ) :
    (m.sum fun χ k => (k : ℂ) • (χ : G → ℂ)) =
      blocksCharacterExpansion G (m.mapRange (fun k : ℕ => (k : ℤ)) (by simp)) := by
  rw [blocksCharacterExpansion, Finsupp.linearCombination_apply,
    Finsupp.sum_mapRange_index (by simp)]
  refine Finsupp.sum_congr fun χ _ => ?_
  funext x
  simp

theorem natural_expansion_coefficient {G : Type} [Group G] [Fintype G] (m : BlocksIrr G →₀ ℕ)
    (χ : BlocksIrr G) :
    BlocksInnerProduct (m.sum fun χ k => (k : ℂ) • (χ : G → ℂ)) (χ : G → ℂ) = (m χ : ℂ) := by
  rw [natural_expansion_eq_blocksCharacterExpansion, blocksInnerProduct_expansion_coefficient,
    Finsupp.mapRange_apply]
  push_cast
  rfl

theorem complex_representation_character_decomposition {G : Type} [Group G] [Fintype G]
    {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ G V) :
    (∃ (n : ℕ) (W : Fin n → FiniteComplexRepresentation.{0, 0} G)
        (e : V ≃ₗ[ℂ] ∀ i, (W i).vector),
      (∀ i, (W i).IsIrreducible) ∧
        ∀ (g : G) (v : V) (i : Fin n), e (ρ g v) i = (W i).representation g (e v i)) ∧
    (∃! m : BlocksIrr G →₀ ℕ, ρ.character = m.sum fun χ k => (k : ℂ) • (χ : G → ℂ)) ∧
    ∀ m : BlocksIrr G →₀ ℕ, ρ.character = (m.sum fun χ k => (k : ℂ) • (χ : G → ℂ)) →
      ∀ χ : BlocksIrr G, (m χ : ℂ) = BlocksInnerProduct ρ.character χ := by
  have hcoeff : ∀ m : BlocksIrr G →₀ ℕ,
      ρ.character = (m.sum fun χ k => (k : ℂ) • (χ : G → ℂ)) →
      ∀ χ : BlocksIrr G, (m χ : ℂ) = BlocksInnerProduct ρ.character χ := by
    intro m hm χ
    rw [hm, natural_expansion_coefficient]
  refine ⟨?_, ?_, hcoeff⟩
  ·
    obtain ⟨size, summand, equivalence, hsimple⟩ :=
      representation_exists_simple_module_decomposition ρ
    let : ∀ i, FiniteDimensional ℂ (summand i) := fun i =>
      Module.Finite.of_injective ((summand i).subtype.restrictScalars ℂ)
        (summand i).subtype_injective
    let W : Fin size → FiniteComplexRepresentation.{0, 0} G := fun i =>
      moduleFiniteComplexRepresentation (G := G) (module := summand i)
    let e : V ≃ₗ[ℂ] ∀ i, (W i).vector :=
      ρ.asModuleEquiv.symm.trans ((equivalence.restrictScalars ℂ).trans
        (LinearEquiv.piCongrRight fun i =>
          (restrictScalarsLinearEquiv (G := G) (module := summand i)).symm))
    refine ⟨size, W, e, fun i => ?_, fun g v i => ?_⟩
    · have : IsSimpleModule (MonoidAlgebra ℂ G) (summand i) := hsimple i
      exact moduleFiniteComplexRepresentation_isIrreducible
    · change (restrictScalarsLinearEquiv (G := G) (module := summand i)).symm
          (equivalence (ρ.asModuleEquiv.symm (ρ g v)) i) =
        Representation.ofModule (k := ℂ) (G := G) (summand i) g
          ((restrictScalarsLinearEquiv (G := G) (module := summand i)).symm
            (equivalence (ρ.asModuleEquiv.symm v) i))
      rw [Representation.asModuleEquiv_symm_map_rho, map_smul]
      rfl
  ·
    obtain ⟨size, summand, hirr, hsum⟩ :=
      finiteComplexRepresentation_exists_irreducible_character_sum
        ({ vector := V, representation := ρ } : FiniteComplexRepresentation.{0, 0} G)
    have hmem : ∀ j, (summand j).character ∈ BlocksIrr G := by
      intro j
      rw [blocksIrr_eq_irreducible_characters]
      exact ⟨summand j, hirr j, rfl⟩
    let μ : Fin size → BlocksIrr G := fun j => ⟨(summand j).character, hmem j⟩
    let m : BlocksIrr G →₀ ℕ := ∑ j, Finsupp.single (μ j) 1
    have hm : ρ.character = m.sum fun χ k => (k : ℂ) • (χ : G → ℂ) := by
      simp only [m]
      rw [← Finsupp.sum_finsetSum_index (fun _ => by simp) (fun _ _ _ => by simp [add_smul])]
      funext g
      rw [Finset.sum_apply]
      refine (hsum g).trans (Finset.sum_congr rfl fun j _ => ?_)
      rw [Finsupp.sum_single_index (by simp)]
      simp [μ]
    refine ⟨m, hm, fun m' hm' => ?_⟩
    ext χ
    have h1 := hcoeff m hm χ
    have h2 := hcoeff m' hm' χ
    exact_mod_cast h2.trans h1.symm

end CFSG
