/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/PSL2Table/DirectProduct.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.CharacterTheory.BlockSectionOrthogonality.Characters
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.DirectProductCharacters
public import CFSG.CharacterTheory.PSL2Table
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.PSL2Table.Halves
public import CFSG.CharacterTheory.PSL2Table.NormTwoSplit
public import CFSG.CharacterTheory.PSL2Table.Series
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.Wreathed.CentralSL2.CharacterTools
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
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
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.PSL2Table

open CFSG.DirectProduct CFSG.BlockSectionOrthogonality.Helpers
open scoped MatrixGroups

theorem blocksIrr_eq_of_sum_degree_sq {G : Type} [Group G] [Fintype G] {X : Finset (G → ℂ)}
    (hX : ∀ χ ∈ X, χ ∈ BlocksIrr G) (hsum : ∑ χ ∈ X, χ 1 ^ 2 = (Nat.card G : ℂ)) :
    BlocksIrr G = X := by
  classical
  have hsub : X ⊆ (irreducibles_finite G).toFinset := fun χ hχ => by
    rw [Set.Finite.mem_toFinset]
    exact hX χ hχ
  have hrest : ∑ θ ∈ (irreducibles_finite G).toFinset \ X, θ 1 ^ 2 = 0 := by
    have h := Finset.sum_sdiff hsub (f := fun θ => θ 1 ^ 2)
    rw [sum_degree_sq_irr, hsum] at h
    linear_combination h
  have hempty := eq_empty_of_sum_degree_sq (fun θ hθ => by
    have := (Finset.mem_sdiff.mp hθ).1
    rwa [Set.Finite.mem_toFinset] at this) hrest
  ext θ
  constructor
  · intro hθ
    by_contra hθX
    have : θ ∈ (irreducibles_finite G).toFinset \ X := by
      rw [Finset.mem_sdiff, Set.Finite.mem_toFinset]
      exact ⟨hθ, hθX⟩
    rw [hempty] at this
    exact Finset.notMem_empty _ this
  · intro hθ
    exact hX θ hθ

section OrderTwo

variable {Z : Type} [Group Z] [Fintype Z] [DecidableEq Z]

@[expose] def signChar (Z : Type) [Group Z] [DecidableEq Z] : Z → ℂ :=
  fun z => if z = 1 then 1 else -1

omit [Fintype Z] [DecidableEq Z] in
theorem mul_self_of_card_two (hZ : Nat.card Z = 2) (a : Z) : a * a = 1 := by
  have : Finite Z := Nat.finite_of_card_ne_zero (by omega)
  rw [← sq, ← hZ]
  exact pow_card_eq_one'

omit [Fintype Z] [DecidableEq Z] in
theorem eq_of_ne_one_of_card_two (hZ : Nat.card Z = 2) {a b : Z} (ha : a ≠ 1) (hb : b ≠ 1) :
    a = b := by
  obtain ⟨x, y, hxy, hxy'⟩ := Nat.card_eq_two_iff.mp hZ
  have hmem : ∀ z : Z, z = x ∨ z = y := by
    intro z
    have : z ∈ ({x, y} : Set Z) := by rw [hxy']; trivial
    simpa using this
  have h1 : (1 : Z) = x ∨ (1 : Z) = y := hmem 1
  rcases hmem a with rfl | rfl <;> rcases hmem b with rfl | rfl <;> rcases h1 with h | h
  all_goals first | rfl | exact (ha h.symm).elim | exact (hb h.symm).elim

omit [Fintype Z] in
theorem signChar_mul (hZ : Nat.card Z = 2) (a b : Z) :
    signChar Z (a * b) = signChar Z a * signChar Z b := by
  simp only [signChar]
  by_cases ha : a = 1 <;> by_cases hb : b = 1
  · simp [ha, hb]
  · simp [ha, hb]
  · simp [ha, hb]
  · have hab : a * b = 1 := by
      rw [eq_of_ne_one_of_card_two hZ hb ha] at *
      exact mul_self_of_card_two hZ a
    simp [ha, hb, hab]

omit [Fintype Z] in
theorem signChar_mem_blocksIrr (hZ : Nat.card Z = 2) : signChar Z ∈ BlocksIrr Z :=
  CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr
    { toFun := signChar Z
      map_one' := by simp [signChar]
      map_mul' := signChar_mul hZ }

omit [Fintype Z] in
theorem one_ne_signChar (hZ : Nat.card Z = 2) : (1 : Z → ℂ) ≠ signChar Z := by
  intro h
  obtain ⟨x, y, hxy, -⟩ := Nat.card_eq_two_iff.mp hZ
  have ht : ∃ t : Z, t ≠ 1 := by
    by_cases hx : x = 1
    · exact ⟨y, fun hy => hxy (hx.trans hy.symm)⟩
    · exact ⟨x, hx⟩
  obtain ⟨t, ht⟩ := ht
  have := congrFun h t
  simp only [Pi.one_apply, signChar, ht, ↓reduceIte] at this
  norm_num at this

theorem blocksIrr_of_card_two (hZ : Nat.card Z = 2) : BlocksIrr Z = {1, signChar Z} := by
  classical
  have h := blocksIrr_eq_of_sum_degree_sq (X := {1, signChar Z}) (fun χ hχ => by
      rcases Finset.mem_insert.mp hχ with rfl | hχ
      · exact one_mem_blocksIrr Z
      · rw [Finset.mem_singleton.mp hχ]
        exact signChar_mem_blocksIrr hZ)
    (by
      rw [Finset.sum_pair (one_ne_signChar hZ), hZ]
      simp [signChar]
      norm_num)
  rw [h]
  simp

end OrderTwo

theorem blocksIrr_prod_card_two {Z : Type} [Group Z] [Fintype Z] [DecidableEq Z]
    (hZ : Nat.card Z = 2) (L : Type) [Group L] [Fintype L] :
    BlocksIrr (Z × L) = {χ | ∃ θ ∈ BlocksIrr L,
      χ = outerProductCharacter 1 θ ∨ χ = outerProductCharacter (signChar Z) θ} ∧
    (∀ ε ∈ ({1, signChar Z} : Set (Z → ℂ)), ∀ ε' ∈ ({1, signChar Z} : Set (Z → ℂ)),
      ∀ θ ∈ BlocksIrr L, ∀ θ' ∈ BlocksIrr L,
        outerProductCharacter ε θ = outerProductCharacter ε' θ' → ε = ε' ∧ θ = θ') := by
  obtain ⟨hbij, -⟩ := direct_product_irreducible_character_families Z L
  rw [blocksIrr_of_card_two hZ] at hbij
  refine ⟨?_, ?_⟩
  · ext χ
    constructor
    · intro hχ
      obtain ⟨⟨ε, θ⟩, ⟨hε, hθ⟩, rfl⟩ := hbij.surjOn hχ
      rcases hε with rfl | rfl
      · exact ⟨θ, hθ, Or.inl rfl⟩
      · exact ⟨θ, hθ, Or.inr rfl⟩
    · rintro ⟨θ, hθ, rfl | rfl⟩
      · exact hbij.mapsTo (show ((1 : Z → ℂ), θ) ∈ _ from ⟨Or.inl rfl, hθ⟩)
      · exact hbij.mapsTo (show (signChar Z, θ) ∈ _ from ⟨Or.inr rfl, hθ⟩)
  · intro ε hε ε' hε' θ hθ θ' hθ' h
    have := hbij.injOn (x₁ := (ε, θ)) (x₂ := (ε', θ')) ⟨hε, hθ⟩ ⟨hε', hθ'⟩ h
    exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩

theorem outerProductCharacter_apply {Z L : Type} (ε : Z → ℂ) (θ : L → ℂ) (z : Z) (x : L) :
    outerProductCharacter ε θ (z, x) = ε z * θ x := rfl

theorem prod_psl2_character_table {F : Type} [Field F] [Fintype F] [DecidableEq F]
    (hF : ringChar F ≠ 2) (hq : 5 ≤ Fintype.card F) {ν : F} (hν : ¬ IsSquare ν)
    {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {Z : Type} [Group Z] [Fintype Z] [DecidableEq Z]
    (hZ : Nat.card Z = 2) :
    BlocksIrr (Z × PSL(2, F)) = {χ | ∃ ε ∈ ({1, signChar Z} : Set (Z → ℂ)),
      ∃ θ : PSL(2, F) → ℂ,
      (θ = 1 ∨ θ = steinberg F ∨
        (∃ α : splitTorus F →* ℂˣ, α ^ 2 ≠ 1 ∧ θ = principal α) ∨
        (∃ β : nonsplitTorus ν →* ℂˣ, β ^ 2 ≠ 1 ∧ θ = discrete β) ∨
        θ = halfPlus hF ψ ν ∨ θ = halfMinus hF ψ ν) ∧ χ = outerProductCharacter ε θ} ∧
    (∀ ε ∈ ({1, signChar Z} : Set (Z → ℂ)), ∀ ε' ∈ ({1, signChar Z} : Set (Z → ℂ)),
      ∀ θ ∈ BlocksIrr PSL(2, F), ∀ θ' ∈ BlocksIrr PSL(2, F),
        outerProductCharacter ε θ = outerProductCharacter ε' θ' → ε = ε' ∧ θ = θ') := by
  obtain ⟨hIrr, hinj⟩ := blocksIrr_prod_card_two hZ PSL(2, F)
  have hL := (psl2_character_table hF hq hν hψ).1
  refine ⟨?_, hinj⟩
  rw [hIrr]
  ext χ
  constructor
  · rintro ⟨θ, hθ, h | h⟩
    · rw [hL] at hθ
      exact ⟨1, Or.inl rfl, θ, hθ, h⟩
    · rw [hL] at hθ
      exact ⟨signChar Z, Or.inr rfl, θ, hθ, h⟩
  · rintro ⟨ε, hε, θ, hθ, rfl⟩
    have hθ' : θ ∈ BlocksIrr PSL(2, F) := by
      rw [hL]
      exact hθ
    rcases hε with rfl | rfl
    · exact ⟨θ, hθ', Or.inl rfl⟩
    · exact ⟨θ, hθ', Or.inr rfl⟩

end CFSG.PSL2Table
