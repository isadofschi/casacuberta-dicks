/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/VirtualNormThree.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.InvolutionRoots
public import CFSG.CharacterTheory.TwoRankLowerBound.InvolutionTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.NormThree
public import CFSG.CharacterTheory.TwoRankLowerBound.RootInduction
public import CFSG.CharacterTheory.TwoRankLowerBound.RootQuadratic
public import CFSG.CharacterTheory.TwoRankLowerBound.VirtualCharacters
public import CFSG.Open.LocalVocabulary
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
public import Mathlib.RingTheory.Henselian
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

namespace CFSG.TwoRankLowerBound.Helpers

theorem virtual_character_norm_three_involution_product_contradicts_simple
    {G : Type*} [Group G] [Fintype G] [IsSimpleGroup G]
    (involution : G) (horder : orderOf involution = 2) (function : G → ℂ)
    (hvirtual : function ∈ virtualCharacters G)
    (hprincipal : characterPairing function 1 = 1)
    (hnorm : characterPairing function function = 3)
    (hidentity : function 1 = 0) (hinvolution : function involution = 0)
    (hvanishing : ∀ left right : G, orderOf left = 2 → orderOf right = 2 →
      function (left * right) = 0) : False := by
  obtain ⟨data⟩ := virtualCharacter_exists_irreducibleCharacterExpansion hvirtual
  obtain ⟨principal, hprincipalcharacter, hcoefficient⟩ :=
    expansion_exists_principal_of_pairing_one data hprincipal
  let : ∀ label : data.index, (data.representation label).representation.IsIrreducible :=
    data.irreducible
  have hquadratic := character_expansion_quadratic_zero_of_involution_product_vanishing
    involution horder function hvanishing (fun label => (data.representation label).vector)
    (fun label => (data.representation label).representation)
    (fun label => (data.coefficient label : ℂ))
    (fun label => irreducible_character_degree_ne_zero _ (data.irreducible label)) data.expansion
  obtain ⟨label, hne, _, hequal⟩ := integer_norm_three_quadratic_rigidity data.coefficient principal
    (fun label => (data.representation label).character 1)
    (fun label => (data.representation label).character involution)
    hcoefficient (expansion_integer_norm_of_pairing_three data hnorm)
    (congrFun hprincipalcharacter 1) (congrFun hprincipalcharacter involution)
    (fun label => irreducible_character_degree_ne_zero _ (data.irreducible label))
    ((data.expansion 1).symm.trans hidentity)
    ((data.expansion involution).symm.trans hinvolution) hquadratic
  have hnonprincipal : (data.representation label).character ≠ 1 := by
    intro htrivial
    exact hne (data.distinct (htrivial.trans hprincipalcharacter.symm))
  exact representation_involution_character_ne_degree_of_simple
    (data.representation label).representation
    (irreducible_character_ne_one_has_nontrivial_action _ (data.irreducible label) hnonprincipal)
    involution horder hequal

theorem rank_one_root_virtual_character_norm_three_contradicts_simple
    {G : Type*} [Group G] [Fintype G] [IsSimpleGroup G]
    (hrank : CFSG.Open.twoRank G ≤ 1)
    (involution : G) (horder : orderOf involution = 2)
    (function : Subgroup.centralizer ({involution} : Set G) → ℂ)
    (hsupport : ∀ element : Subgroup.centralizer ({involution} : Set G),
      (element : G) ∉ cyclicRootSet involution → function element = 0)
    (hvirtual : function ∈ virtualCharacters (Subgroup.centralizer ({involution} : Set G)))
    (hprincipal : characterPairing
      (inducedFunction (Subgroup.centralizer ({involution} : Set G)) function) 1 = 1)
    (hnorm : characterPairing
      (inducedFunction (Subgroup.centralizer ({involution} : Set G)) function)
      (inducedFunction (Subgroup.centralizer ({involution} : Set G)) function) = 3)
    (hidentity : inducedFunction (Subgroup.centralizer ({involution} : Set G)) function 1 = 0)
    (hinvolution : inducedFunction (Subgroup.centralizer ({involution} : Set G)) function involution = 0) :
    False := by
  obtain ⟨data⟩ := virtualCharacter_exists_irreducibleCharacterExpansion
    (inducedFunction_mem_virtualCharacters _ hvirtual)
  obtain ⟨principal, hprincipalcharacter, hcoefficient⟩ :=
    expansion_exists_principal_of_pairing_one data hprincipal
  let : ∀ label : data.index, (data.representation label).representation.IsIrreducible :=
    data.irreducible
  have hnormcoeff := expansion_integer_norm_of_pairing_three data hnorm
  apply rank_one_norm_three_character_witness_contradicts_simple hrank involution horder
    (fun label => (data.representation label).vector)
    (fun label => (data.representation label).representation) data.coefficient principal
    hcoefficient hnormcoeff
  · intro element
    exact congrFun hprincipalcharacter element
  · intro label
    exact irreducible_character_degree_ne_zero _ (data.irreducible label)
  · intro label hne
    apply irreducible_character_ne_one_has_nontrivial_action _ (data.irreducible label)
    intro hequal
    exact hne (data.distinct (hequal.trans hprincipalcharacter.symm))
  · exact (data.expansion 1).symm.trans hidentity
  · exact (data.expansion involution).symm.trans hinvolution
  · exact hsupport
  · exact data.expansion

end CFSG.TwoRankLowerBound.Helpers
