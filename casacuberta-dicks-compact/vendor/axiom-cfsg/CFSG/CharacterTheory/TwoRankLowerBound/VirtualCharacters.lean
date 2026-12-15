/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/VirtualCharacters.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.RootInduction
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
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

universe groupUniverse

@[expose] noncomputable def virtualCharacters (G : Type groupUniverse) [Group G] : Submodule ℤ (G → ℂ) :=
  Submodule.span ℤ (Set.range fun data : FiniteComplexRepresentation.{groupUniverse, groupUniverse} G =>
    data.character)

@[expose] noncomputable def irreducibleVirtualCharacters (G : Type groupUniverse) [Group G] : Submodule ℤ (G → ℂ) :=
  Submodule.span ℤ {character | ∃ data : FiniteComplexRepresentation.{groupUniverse, groupUniverse} G,
    data.IsIrreducible ∧ data.character = character}

theorem character_mem_virtualCharacters {G : Type groupUniverse} [Group G]
    (data : FiniteComplexRepresentation.{groupUniverse, groupUniverse} G) :
    data.character ∈ virtualCharacters G :=
  Submodule.subset_span ⟨data, rfl⟩

theorem character_mem_irreducibleVirtualCharacters {G : Type groupUniverse} [Group G] [Finite G]
    (data : FiniteComplexRepresentation.{groupUniverse, groupUniverse} G) :
    data.character ∈ irreducibleVirtualCharacters G := by
  obtain ⟨size, summand, hsimple, hsum⟩ :=
    finiteComplexRepresentation_exists_irreducible_character_sum data
  have hsumFunction : data.character = ∑ label : Fin size, (summand label).character := by
    ext element
    simpa using hsum element
  rw [hsumFunction]
  apply Submodule.sum_mem
  intro label _
  exact Submodule.subset_span ⟨summand label, hsimple label, rfl⟩

theorem virtualCharacters_eq_irreducible {G : Type groupUniverse} [Group G] [Finite G] :
    virtualCharacters G = irreducibleVirtualCharacters G := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨data, rfl⟩
    exact character_mem_irreducibleVirtualCharacters data
  · apply Submodule.span_le.mpr
    rintro _ ⟨data, _, rfl⟩
    exact character_mem_virtualCharacters data

@[expose] noncomputable def inducedFunctionLinearMap {G : Type*} [Group G] [Fintype G]
    (subgroup : Subgroup G) : (subgroup → ℂ) →ₗ[ℤ] (G → ℂ) :=
  { toFun := inducedFunction subgroup
    map_add' := by
      intro left right
      ext element
      unfold inducedFunction
      simp only [Pi.add_apply, ← mul_add, ← Finset.sum_add_distrib]
      congr 1
      apply Finset.sum_congr rfl
      intro conjugator _
      split_ifs <;> simp
    map_smul' := by
      intro scalar function
      ext element
      unfold inducedFunction
      simp only [Pi.smul_apply, RingHom.id_apply, zsmul_eq_mul]
      have hsum :
          (∑ conjugator : G,
            if hmember : conjugator⁻¹ * element * conjugator ∈ subgroup then
              (scalar : ℂ) * function ⟨conjugator⁻¹ * element * conjugator, hmember⟩ else 0) =
            (scalar : ℂ) * ∑ conjugator : G,
              if hmember : conjugator⁻¹ * element * conjugator ∈ subgroup then
                function ⟨conjugator⁻¹ * element * conjugator, hmember⟩ else 0 := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro conjugator _
        split_ifs <;> simp
      rw [hsum]
      ring }

theorem inducedFunction_mem_virtualCharacters {G : Type groupUniverse} [Group G] [Fintype G]
    (subgroup : Subgroup G) {function : subgroup → ℂ}
    (hvirtual : function ∈ virtualCharacters subgroup) :
    inducedFunction subgroup function ∈ virtualCharacters G := by
  have hmap : virtualCharacters subgroup ≤
      (virtualCharacters G).comap (inducedFunctionLinearMap subgroup) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨data, rfl⟩
    have hequal : inducedFunction subgroup data.character =
        (coinducedFiniteComplexRepresentation subgroup data).character := by
      ext element
      exact (coinducedFiniteComplexRepresentation_character subgroup data element).symm
    change inducedFunction subgroup data.character ∈ virtualCharacters G
    rw [hequal]
    exact character_mem_virtualCharacters _
  exact hmap hvirtual

set_option backward.isDefEq.respectTransparency false in
theorem virtualCharacter_exists_distinct_irreducible_expansion
    {G : Type groupUniverse} [Group G] [Finite G] {function : G → ℂ}
    (hvirtual : function ∈ virtualCharacters G) :
    ∃ (support : Finset (G → ℂ)) (coefficient : (G → ℂ) → ℤ),
      (∀ character ∈ support,
        ∃ data : FiniteComplexRepresentation.{groupUniverse, groupUniverse} G,
          data.IsIrreducible ∧ data.character = character) ∧
      ∀ element : G,
        function element = ∑ character ∈ support, (coefficient character : ℂ) * character element := by
  rw [virtualCharacters_eq_irreducible] at hvirtual
  obtain ⟨coefficient, support, hsupport, _, hsum⟩ :=
    Submodule.mem_span_iff_exists_finset_subset.mp hvirtual
  refine ⟨support, coefficient, hsupport, ?_⟩
  intro element
  have heval := congrFun hsum element
  simpa [Finset.sum_apply, Pi.smul_apply, zsmul_eq_mul] using heval.symm

end CFSG.TwoRankLowerBound.Helpers
