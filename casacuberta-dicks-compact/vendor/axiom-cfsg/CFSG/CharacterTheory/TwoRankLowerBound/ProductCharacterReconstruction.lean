/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/ProductCharacterReconstruction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterInflation
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.ProductCharacterSlice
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

theorem virtualCharacter_conjugation_invariant {G : Type*} [Group G]
    (function : G → ℂ) (hvirtual : function ∈ virtualCharacters G) (element conjugator : G) :
    function (conjugator * element * conjugator⁻¹) = function element := by
  induction hvirtual using Submodule.span_induction with
  | mem character hmember =>
    obtain ⟨data, rfl⟩ := hmember
    exact Representation.char_conj data.representation element conjugator
  | zero => rfl
  | add left right _ _ hleft hright =>
    simp only [Pi.add_apply, hleft, hright]
  | smul scalar function _ hequal =>
    simp only [Pi.smul_apply, hequal]

theorem virtualCharacters_mul {G : Type*} [Group G]
    (left right : G → ℂ) (hleft : left ∈ virtualCharacters G) (hright : right ∈ virtualCharacters G) :
    left * right ∈ virtualCharacters G := by
  induction hleft using Submodule.span_induction with
  | mem character hmember =>
    obtain ⟨data, rfl⟩ := hmember
    induction hright using Submodule.span_induction with
    | mem otherCharacter hother =>
      obtain ⟨other, rfl⟩ := hother
      have hcharacter : data.character * other.character =
          (data.representation.tprod other.representation).character :=
        (Representation.char_tensor _ _).symm
      rw [hcharacter]
      exact character_mem_virtualCharacters
        { vector := TensorProduct ℂ data.vector other.vector
          representation := data.representation.tprod other.representation }
    | zero => simpa only [mul_zero] using (virtualCharacters G).zero_mem
    | add first second _ _ hfirst hsecond =>
      rw [mul_add]
      exact (virtualCharacters G).add_mem hfirst hsecond
    | smul scalar function _ hfunction =>
      rw [mul_smul_comm]
      exact (virtualCharacters G).smul_mem scalar hfunction
  | zero => simpa only [zero_mul] using (virtualCharacters G).zero_mem
  | add first second _ _ hfirst hsecond =>
    rw [add_mul]
    exact (virtualCharacters G).add_mem hfirst hsecond
  | smul scalar function _ hfunction =>
    rw [smul_mul_assoc]
    exact (virtualCharacters G).smul_mem scalar hfunction

theorem externalProduct_virtual {left right : Type} [Group left] [Group right]
    (leftFunction : left → ℂ) (rightFunction : right → ℂ)
    (hleft : leftFunction ∈ virtualCharacters left) (hright : rightFunction ∈ virtualCharacters right) :
    (fun element : left × right => leftFunction element.1 * rightFunction element.2) ∈
      virtualCharacters (left × right) := by
  exact virtualCharacters_mul (leftFunction ∘ MonoidHom.fst left right)
    (rightFunction ∘ MonoidHom.snd left right)
    (inflation_mem_virtualCharacters _ hleft) (inflation_mem_virtualCharacters _ hright)

theorem productCharacterSlice_reconstruction {left right : Type} [Group left] [Group right]
    [Fintype right] (basis : FiniteIrreducibleCharacterBasis right)
    (function : left × right → ℂ)
    (hclass : ∀ element conjugator : left × right,
      function (conjugator * element * conjugator⁻¹) = function element)
    (leftElement : left) (rightElement : right) :
    function (leftElement, rightElement) =
      ∑ label, productCharacterSlice (basis.representation label).character function leftElement *
        (basis.representation label).character rightElement := by
  apply finiteIrreducibleCharacterBasis_reconstruction basis (fun member => function (leftElement, member))
  intro member conjugator
  have hequal := hclass (leftElement, member) (1, conjugator)
  simpa only [Prod.mul_def, Prod.inv_mk, inv_one, one_mul, mul_one] using hequal

theorem productCharacterSlice_virtual_reconstruction {left right : Type} [Group left] [Group right]
    [Fintype right] (basis : FiniteIrreducibleCharacterBasis right)
    (function : left × right → ℂ) (hvirtual : function ∈ virtualCharacters (left × right))
    (leftElement : left) (rightElement : right) :
    function (leftElement, rightElement) =
      ∑ label, productCharacterSlice (basis.representation label).character function leftElement *
        (basis.representation label).character rightElement :=
  productCharacterSlice_reconstruction basis function
    (virtualCharacter_conjugation_invariant function hvirtual) leftElement rightElement

theorem virtual_of_virtual_product_slices {left right : Type} [Group left] [Group right]
    [Fintype right] (basis : FiniteIrreducibleCharacterBasis right)
    (function : left × right → ℂ)
    (hclass : ∀ element conjugator : left × right,
      function (conjugator * element * conjugator⁻¹) = function element)
    (hslices : ∀ label, productCharacterSlice (basis.representation label).character function ∈
      virtualCharacters left) : function ∈ virtualCharacters (left × right) := by
  have hequal : function = fun element =>
      ∑ label, productCharacterSlice (basis.representation label).character function element.1 *
        (basis.representation label).character element.2 := by
    funext element
    exact productCharacterSlice_reconstruction basis function hclass element.1 element.2
  rw [hequal]
  have hsum : (fun element : left × right =>
      ∑ label, productCharacterSlice (basis.representation label).character function element.1 *
        (basis.representation label).character element.2) =
      ∑ label, fun element : left × right =>
        productCharacterSlice (basis.representation label).character function element.1 *
          (basis.representation label).character element.2 := by
    funext element
    simp only [Finset.sum_apply]
  rw [hsum]
  apply Submodule.sum_mem
  intro label _
  exact externalProduct_virtual _ _ (hslices label) (character_mem_virtualCharacters _)

end CFSG.TwoRankLowerBound.Helpers
