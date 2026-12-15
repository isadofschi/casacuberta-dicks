/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/PSL2Table.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Classes
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.PSL2Table.GelfandGraev
public import CFSG.CharacterTheory.PSL2Table.Halves
public import CFSG.CharacterTheory.PSL2Table.Series
public import CFSG.CharacterTheory.PSL2Table.Tori
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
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

open Matrix
open scoped MatrixGroups

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

omit [DecidableEq F] in
theorem card_mod_four (hF : ringChar F ≠ 2) :
    Fintype.card F % 4 = 1 ∨ Fintype.card F % 4 = 3 := by
  have := FiniteField.odd_card_of_char_ne_two hF
  omega

omit [DecidableEq F] in
theorem isSquare_neg_one_iff_mod_four (hF : ringChar F ≠ 2) :
    IsSquare (-1 : F) ↔ Fintype.card F % 4 = 1 := by
  rw [FiniteField.isSquare_neg_one_iff]
  have := card_mod_four hF
  omega

theorem psl2_conjugacy_classes (hF : ringChar F ≠ 2) (hq : 5 ≤ Fintype.card F) {ν : F}
    (hν : ¬ IsSquare ν) :
    Nat.card PSL(2, F) * 2 = Fintype.card F * (Fintype.card F ^ 2 - 1) ∧
    Nat.card (unipotent F) = Fintype.card F ∧
    Nat.card (splitTorus F) * 2 = Fintype.card F - 1 ∧
    Nat.card (nonsplitTorus ν) * 2 = Fintype.card F + 1 ∧
    IsCyclic (splitTorus F) ∧
    (∀ g : PSL(2, F), g = 1 ∨ IsConj g (mk (unip 1)) ∨ IsConj g (mk (unip ν)) ∨
      (∃ x ∈ splitTorus F, x ≠ 1 ∧ IsConj g x) ∨
      (∃ x ∈ nonsplitTorus ν, x ≠ 1 ∧ IsConj g x)) ∧
    ¬ IsConj (mk (unip (1 : F))) (mk (unip ν)) ∧
    (∀ s t : F, s ≠ 0 → t ≠ 0 → (IsConj (mk (unip s)) (mk (unip t)) ↔ IsSquare (s * t))) ∧
    (∀ u ∈ unipotent F, u ≠ 1 → ∀ x ∈ splitTorus F, x ≠ 1 → ¬ IsConj u x) ∧
    (∀ u ∈ unipotent F, u ≠ 1 → ∀ x ∈ nonsplitTorus ν, x ≠ 1 → ¬ IsConj u x) ∧
    (∀ x ∈ splitTorus F, x ≠ 1 → ∀ y ∈ nonsplitTorus ν, y ≠ 1 → ¬ IsConj x y) ∧
    (∀ x ∈ splitTorus F, x ≠ 1 → ∀ y ∈ splitTorus F, (IsConj x y ↔ y = x ∨ y = x⁻¹)) ∧
    (∀ x ∈ nonsplitTorus ν, x ≠ 1 → ∀ y ∈ nonsplitTorus ν, (IsConj x y ↔ y = x ∨ y = x⁻¹)) ∧
    (∀ t : F, t ≠ 0 → Subgroup.centralizer {mk (unip t)} = unipotent F) ∧
    (∀ x ∈ splitTorus F, x ≠ 1 → Nat.card (Subgroup.centralizer {x} : Subgroup PSL(2, F)) =
      if x ^ 2 = 1 then 2 * Nat.card (splitTorus F) else Nat.card (splitTorus F)) ∧
    (∀ x ∈ nonsplitTorus ν, x ≠ 1 → Nat.card (Subgroup.centralizer {x} : Subgroup PSL(2, F)) =
      if x ^ 2 = 1 then 2 * Nat.card (nonsplitTorus ν) else Nat.card (nonsplitTorus ν)) ∧
    ((∃ x ∈ splitTorus F, orderOf x = 2) ↔ Fintype.card F % 4 = 1) ∧
    ((∃ x ∈ nonsplitTorus ν, orderOf x = 2) ↔ Fintype.card F % 4 = 3) ∧
    (∀ g : PSL(2, F), orderOf g = 2 →
      (Fintype.card F % 4 = 1 → ∃ x ∈ splitTorus F, IsConj g x) ∧
      (Fintype.card F % 4 = 3 → ∃ x ∈ nonsplitTorus ν, IsConj g x)) := by
  have h2 := Ring.two_ne_zero hF
  have hsq := isSquare_neg_one_iff_mod_four hF
  have h4 := card_mod_four hF
  obtain ⟨hPT, hPS, hTS⟩ := not_isConj_families hF hν
  refine ⟨card_PSL h2, card_unipotent h2, card_splitTorus h2, card_nonsplitTorus hF hν,
    splitTorus_isCyclic, conj_cases hF hq hν, not_isConj_unip_one_unip_nu hF hν,
    fun s t hs ht => isConj_unip_iff h2 hs ht, hPT, hPS, hTS,
    fun x hx hx1 y hy => isConj_splitTorus_iff hx hx1 hy,
    fun x hx hx1 y hy => isConj_nonsplitTorus_iff hF hν hx hx1 hy,
    fun t ht => centralizer_mk_unip h2 ht,
    fun x hx hx1 => card_centralizer_splitTorus hF hq hx hx1,
    fun x hx hx1 => card_centralizer_nonsplitTorus hF hq hν hx hx1, ?_, ?_, ?_⟩
  · rw [exists_involution_splitTorus_iff hF, hsq]
  · rw [exists_involution_nonsplitTorus_iff hF hν, hsq]
    omega
  · intro g hg
    obtain ⟨h1, h3⟩ := involution_conj_torus hF hq hν hg
    exact ⟨fun h => h1 (hsq.mpr h), fun h => h3 (fun h' => by have := hsq.mp h'; omega)⟩

theorem psl2_character_table (hF : ringChar F ≠ 2) (hq : 5 ≤ Fintype.card F) {ν : F}
    (hν : ¬ IsSquare ν) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) :
    BlocksIrr PSL(2, F) = {χ | χ = 1 ∨ χ = steinberg F ∨
      (∃ α : splitTorus F →* ℂˣ, α ^ 2 ≠ 1 ∧ χ = principal α) ∨
      (∃ β : nonsplitTorus ν →* ℂˣ, β ^ 2 ≠ 1 ∧ χ = discrete β) ∨
      χ = halfPlus hF ψ ν ∨ χ = halfMinus hF ψ ν} ∧
    steinberg F ∈ BlocksIrr PSL(2, F) ∧
    (∀ α : splitTorus F →* ℂˣ, α ^ 2 ≠ 1 → principal α ∈ BlocksIrr PSL(2, F)) ∧
    (∀ β : nonsplitTorus ν →* ℂˣ, β ^ 2 ≠ 1 → discrete β ∈ BlocksIrr PSL(2, F)) ∧
    halfPlus hF ψ ν ∈ BlocksIrr PSL(2, F) ∧ halfMinus hF ψ ν ∈ BlocksIrr PSL(2, F) ∧
    halfPlus hF ψ ν ≠ halfMinus hF ψ ν ∧
    (∀ α α' : splitTorus F →* ℂˣ, α ^ 2 ≠ 1 →
      (principal α' = principal α ↔ α' = α ∨ α' = α⁻¹)) ∧
    (∀ β β' : nonsplitTorus ν →* ℂˣ, β ^ 2 ≠ 1 →
      (discrete β' = discrete β ↔ β' = β ∨ β' = β⁻¹)) ∧
    (principalSet F).card * 2 =
      Nat.card (splitTorus F) - (if Fintype.card F % 4 = 1 then 2 else 1) ∧
    (discreteSet ν).card * 2 =
      Nat.card (nonsplitTorus ν) - (if Fintype.card F % 4 = 1 then 1 else 2) := by
  have hsq := isSquare_neg_one_iff_mod_four hF
  obtain ⟨hIrr, hp, hm, hne, -, -, -, -⟩ := blocksIrr_eq hF hq hν hψ
  refine ⟨?_, steinberg_mem_blocksIrr hF hq hν, fun α hα => principal_mem_blocksIrr hF hq hν hα,
    fun β hβ => discrete_mem_blocksIrr hF hq hν hβ, hp, hm, hne,
    fun α α' hα => principal_eq_iff hF hq hν hα α', fun β β' hβ => discrete_eq_iff hF hq hν hβ β',
    ?_, ?_⟩
  · rw [hIrr]
    ext χ
    simp only [Set.mem_union, Finset.mem_coe, knownSet, Finset.mem_insert, Finset.mem_union,
      mem_principalSet_iff, mem_discreteSet_iff, Set.mem_insert_iff, Set.mem_singleton_iff,
      Set.mem_ofPred_eq]
    constructor
    · rintro ((h | h | ⟨α, hα, rfl⟩ | ⟨β, hβ, rfl⟩) | h | h)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl ⟨α, hα, rfl⟩))
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨β, hβ, rfl⟩)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))
    · rintro (h | h | ⟨α, hα, rfl⟩ | ⟨β, hβ, rfl⟩ | h | h)
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr (Or.inl h))
      · exact Or.inl (Or.inr (Or.inr (Or.inl ⟨α, hα, rfl⟩)))
      · exact Or.inl (Or.inr (Or.inr (Or.inr ⟨β, hβ, rfl⟩)))
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h)
  · rw [card_principalSet hF hq hν]
    simp only [hsq]
  · rw [card_discreteSet hF hq hν]
    simp only [hsq]

theorem psl2_character_values (hF : ringChar F ≠ 2) {ν : F}
    (hν : ¬ IsSquare ν) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) :
    (steinberg F 1 = Fintype.card F ∧
      (∀ x ∈ unipotent F, x ≠ 1 → steinberg F x = 0) ∧
      (∀ x ∈ splitTorus F, x ≠ 1 → steinberg F x = 1) ∧
      (∀ x ∈ nonsplitTorus ν, x ≠ 1 → steinberg F x = -1)) ∧
    (∀ α : splitTorus F →* ℂˣ, principal α 1 = Fintype.card F + 1 ∧
      (∀ x ∈ unipotent F, x ≠ 1 → principal α x = 1) ∧
      (∀ (x : PSL(2, F)) (hx : x ∈ splitTorus F), x ≠ 1 →
        principal α x = (α ⟨x, hx⟩ : ℂ) + (α ⟨x, hx⟩⁻¹ : ℂ)) ∧
      (∀ x ∈ nonsplitTorus ν, x ≠ 1 → principal α x = 0)) ∧
    (∀ β : nonsplitTorus ν →* ℂˣ, discrete β 1 = Fintype.card F - 1 ∧
      (∀ x ∈ unipotent F, x ≠ 1 → discrete β x = -1) ∧
      (∀ x ∈ splitTorus F, x ≠ 1 → discrete β x = 0) ∧
      (∀ (x : PSL(2, F)) (hx : x ∈ nonsplitTorus ν), x ≠ 1 →
        discrete β x = -((β ⟨x, hx⟩ : ℂ) + (β ⟨x, hx⟩⁻¹ : ℂ)))) ∧
    (epsSign F = if Fintype.card F % 4 = 1 then 1 else -1) ∧
    quadGauss ψ ^ 2 = epsSign F * Fintype.card F ∧
    halfPlus hF ψ ν 1 = (Fintype.card F + epsSign F) / 2 ∧
    halfMinus hF ψ ν 1 = (Fintype.card F + epsSign F) / 2 ∧
    (∀ t : F, t ≠ 0 →
      halfPlus hF ψ ν (mk (unip t)) = (epsSign F + quadChar F t * quadGauss ψ) / 2 ∧
      halfMinus hF ψ ν (mk (unip t)) = (epsSign F - quadChar F t * quadGauss ψ) / 2) ∧
    (∀ (x : PSL(2, F)) (hx : x ∈ splitTorus F), x ≠ 1 →
      halfPlus hF ψ ν x = (if Fintype.card F % 4 = 1 then (splitQuadChar F ⟨x, hx⟩ : ℂ) else 0) ∧
      halfMinus hF ψ ν x = (if Fintype.card F % 4 = 1 then (splitQuadChar F ⟨x, hx⟩ : ℂ) else 0)) ∧
    (∀ (x : PSL(2, F)) (hx : x ∈ nonsplitTorus ν), x ≠ 1 →
      halfPlus hF ψ ν x =
          (if Fintype.card F % 4 = 1 then 0 else -(nonsplitQuadChar ν ⟨x, hx⟩ : ℂ)) ∧
      halfMinus hF ψ ν x =
          (if Fintype.card F % 4 = 1 then 0 else -(nonsplitQuadChar ν ⟨x, hx⟩ : ℂ))) ∧
    (Fintype.card F % 4 = 1 → splitQuadChar F ≠ 1 ∧ splitQuadChar F ^ 2 = 1) ∧
    (Fintype.card F % 4 = 3 → nonsplitQuadChar ν ≠ 1 ∧ nonsplitQuadChar ν ^ 2 = 1) := by
  have hsq := isSquare_neg_one_iff_mod_four hF
  have h4 := card_mod_four hF
  have heps : epsSign F = if Fintype.card F % 4 = 1 then 1 else -1 := by
    rw [epsSign]
    simp only [hsq]
  have hdeg : (normTwoDegree F : ℂ) = Fintype.card F + epsSign F := by
    rw [normTwoDegree, epsSign]
    split_ifs
    · push_cast
      ring
    · rw [Nat.cast_sub Fintype.card_pos]
      push_cast
      ring
  refine ⟨⟨steinberg_one, fun x hx hx1 => steinberg_of_mem_unipotent hF hx hx1,
      fun x hx hx1 => steinberg_of_mem_splitTorus hx hx1,
      fun x hx hx1 => steinberg_of_mem_nonsplitTorus hν hx hx1⟩,
    fun α => ⟨principal_one hF α, fun x hx hx1 => principal_of_mem_unipotent hF α hx hx1,
      fun x hx hx1 => principal_of_mem_splitTorus α hx hx1,
      fun x hx hx1 => principal_of_mem_nonsplitTorus hF hν α hx hx1⟩,
    fun β => ⟨discrete_one hF hν β, fun x hx hx1 => discrete_of_mem_unipotent hF hν β hx hx1,
      fun x hx hx1 => discrete_of_mem_splitTorus hF hν β hx hx1,
      fun x hx hx1 => discrete_of_mem_nonsplitTorus hF hν β hx hx1⟩,
    heps, quadGauss_sq_eps hF hψ, ?_, ?_,
    fun t ht => ⟨halfPlus_unip hF hψ hν ht, halfMinus_unip hF hψ hν ht⟩, ?_, ?_, ?_, ?_⟩
  · rw [halfPlus_one hF ψ hν, hdeg]
  · rw [halfMinus_one hF ψ hν, hdeg]
  · intro x hx hx1
    rw [halfPlus_of_mem_splitTorus hF ψ hν hx hx1, halfMinus_of_mem_splitTorus hF ψ hν hx hx1]
    simp only [hsq, and_self]
  · intro x hx hx1
    rw [halfPlus_of_mem_nonsplitTorus hF ψ hν hx hx1,
      halfMinus_of_mem_nonsplitTorus hF ψ hν hx hx1]
    simp only [hsq, and_self]
  · intro h
    exact splitQuadChar_spec hF (hsq.mpr h)
  · intro h
    exact nonsplitQuadChar_spec hF hν (fun h' => by have := hsq.mp h'; omega)

theorem galoisField_hypotheses (p f : ℕ) [Fact p.Prime] [Fintype (GaloisField p f)]
    (hp : p ≠ 2) (hf : f ≠ 0) (hq : 5 ≤ p ^ f) :
    ringChar (GaloisField p f) ≠ 2 ∧ Fintype.card (GaloisField p f) = p ^ f ∧
      5 ≤ Fintype.card (GaloisField p f) ∧ ∃ ν : GaloisField p f, ¬ IsSquare ν := by
  have hchar : ringChar (GaloisField p f) ≠ 2 := by
    rw [ringChar.eq (GaloisField p f) p]
    exact hp
  have hcard : Fintype.card (GaloisField p f) = p ^ f := by
    rw [← Nat.card_eq_fintype_card, GaloisField.card p f hf]
  exact ⟨hchar, hcard, hcard ▸ hq, FiniteField.exists_nonsquare hchar⟩

end CFSG.PSL2Table
