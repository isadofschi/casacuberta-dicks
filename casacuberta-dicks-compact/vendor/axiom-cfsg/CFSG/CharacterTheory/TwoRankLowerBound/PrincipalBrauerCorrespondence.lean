/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/PrincipalBrauerCorrespondence.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterResidueCriterion
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralNormalizerProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
public import CFSG.CharacterTheory.TwoRankLowerBound.PrincipalBrauerDefectGrowth
public import CFSG.CharacterTheory.TwoRankLowerBound.PrincipalBrauerImage
public import CFSG.CharacterTheory.TwoRankLowerBound.RelativeCentralizerResidues
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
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

open scoped Classical Pointwise

namespace CFSG.TwoRankLowerBound.Helpers

theorem brauerNormalizer_principal_residue_preimage {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (primary : Subgroup group) (hprimary : IsPGroup prime primary) (intermediate : Subgroup group)
    (hprimaryContains : primary ≤ intermediate)
    (hcontains : Subgroup.centralizer (primary : Set group) ≤ intermediate)
    (hnormalizes : intermediate ≤ Subgroup.normalizer (primary : Set group))
    (intermediateBasis : FiniteIrreducibleCharacterBasis intermediate)
    (principal : basis.index) (hprincipal : (basis.representation principal).character = 1)
    (intermediatePrincipal : intermediateBasis.index)
    (hintermediatePrincipal : (intermediateBasis.representation intermediatePrincipal).character = 1)
    (label : intermediateBasis.index)
    (himage : brauerNormalizerCharacterResidueHom ideal prime primary hprimary intermediate hcontains hnormalizes
      intermediateBasis label = centralCharacterResidueHom basis ideal principal) :
    centralCharacterResidueHom intermediateBasis ideal label =
      centralCharacterResidueHom intermediateBasis ideal intermediatePrincipal := by
  let counterexample : Subgroup group → Prop := fun selected =>
    ∃ (selectedGroup : IsPGroup prime selected) (selectedIntermediate : Subgroup group)
      (selectedContains : selected ≤ selectedIntermediate)
      (selectedCentralizer : Subgroup.centralizer (selected : Set group) ≤ selectedIntermediate)
      (selectedNormalizer : selectedIntermediate ≤ Subgroup.normalizer (selected : Set group))
      (selectedBasis : FiniteIrreducibleCharacterBasis selectedIntermediate)
      (selectedPrincipal selectedLabel : selectedBasis.index),
      (selectedBasis.representation selectedPrincipal).character = 1 ∧
      brauerNormalizerCharacterResidueHom ideal prime selected selectedGroup selectedIntermediate selectedCentralizer
        selectedNormalizer selectedBasis selectedLabel = centralCharacterResidueHom basis ideal principal ∧
      centralCharacterResidueHom selectedBasis ideal selectedLabel ≠
        centralCharacterResidueHom selectedBasis ideal selectedPrincipal
  by_contra hnonprincipal
  have hnonempty : Nonempty {selected : Subgroup group // counterexample selected} :=
    ⟨⟨primary, hprimary, intermediate, hprimaryContains, hcontains, hnormalizes, intermediateBasis,
      intermediatePrincipal, label, hintermediatePrincipal, himage, hnonprincipal⟩⟩
  let : Nonempty {selected : Subgroup group // counterexample selected} := hnonempty
  obtain ⟨selected, hmaximal⟩ := Finite.exists_max
    (fun selected : {selected : Subgroup group // counterexample selected} => Nat.card selected.val)
  obtain ⟨selectedGroup, selectedIntermediate, selectedContains, selectedCentralizer, selectedNormalizer,
    selectedBasis, selectedPrincipal, selectedLabel, hselectedPrincipal, hselectedImage, hselectedNonprincipal⟩ :=
      selected.property
  obtain ⟨normalizerBasis, normalizerPrincipal, normalizerLabel, hnormalizerPrincipal,
    hnormalizerImage, hnormalizerNonprincipal⟩ :=
      brauerNormalizer_principal_preimage_normalizer_replacement basis ideal prime selected.val selectedGroup
        selectedIntermediate selectedContains selectedCentralizer selectedNormalizer selectedBasis principal hprincipal
          selectedPrincipal hselectedPrincipal selectedLabel hselectedImage hselectedNonprincipal
  obtain ⟨larger, smaller, largerGroup, largerContains, largerCentralizer, largerNormalizer,
    smallerBasis, smallerPrincipal, smallerLabel, hstrict, hsmallerPrincipal, hsmallerImage, hsmallerNonprincipal⟩ :=
      normalizer_principal_preimage_strict_growth basis ideal prime selected.val selectedGroup normalizerBasis
        principal hprincipal normalizerPrincipal normalizerLabel hnormalizerPrincipal hnormalizerImage hnormalizerNonprincipal
  have hcounterexample : counterexample larger :=
    ⟨largerGroup, smaller, largerContains, largerCentralizer, largerNormalizer, smallerBasis,
      smallerPrincipal, smallerLabel, hsmallerPrincipal, hsmallerImage, hsmallerNonprincipal⟩
  exact (Nat.not_lt_of_ge (hmaximal ⟨larger, hcounterexample⟩)) hstrict

theorem brauerNormalizer_principal_residue_iff {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (primary : Subgroup group) (hprimary : IsPGroup prime primary) (intermediate : Subgroup group)
    (hprimaryContains : primary ≤ intermediate)
    (hcontains : Subgroup.centralizer (primary : Set group) ≤ intermediate)
    (hnormalizes : intermediate ≤ Subgroup.normalizer (primary : Set group))
    (intermediateBasis : FiniteIrreducibleCharacterBasis intermediate)
    (principal : basis.index) (hprincipal : (basis.representation principal).character = 1)
    (intermediatePrincipal : intermediateBasis.index)
    (hintermediatePrincipal : (intermediateBasis.representation intermediatePrincipal).character = 1)
    (label : intermediateBasis.index) :
    brauerNormalizerCharacterResidueHom ideal prime primary hprimary intermediate hcontains hnormalizes
        intermediateBasis label = centralCharacterResidueHom basis ideal principal ↔
      centralCharacterResidueHom intermediateBasis ideal label =
        centralCharacterResidueHom intermediateBasis ideal intermediatePrincipal := by
  constructor
  · exact brauerNormalizer_principal_residue_preimage basis ideal prime primary hprimary intermediate
      hprimaryContains hcontains hnormalizes intermediateBasis principal hprincipal intermediatePrincipal hintermediatePrincipal label
  · intro hequal
    apply RingHom.ext
    intro value
    have himage := congrArg (fun hom => hom value) (brauerNormalizer_principal_residue_image basis ideal prime
      primary hprimary intermediate hcontains hnormalizes intermediateBasis principal hprincipal
        intermediatePrincipal hintermediatePrincipal)
    change centralCharacterResidueHom intermediateBasis ideal label
      (centralNormalizerCoefficientProjection _ primary intermediate hcontains hnormalizes value) = _
    rw [hequal]
    exact himage

theorem brauerNormalizer_principal_block_iff {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (primary : Subgroup group) (hprimary : IsPGroup prime primary) (intermediate : Subgroup group)
    (hprimaryContains : primary ≤ intermediate)
    (hcontains : Subgroup.centralizer (primary : Set group) ≤ intermediate)
    (hnormalizes : intermediate ≤ Subgroup.normalizer (primary : Set group))
    (intermediateBasis : FiniteIrreducibleCharacterBasis intermediate)
    (principal : basis.index) (hprincipal : (basis.representation principal).character = 1)
    (intermediatePrincipal : intermediateBasis.index)
    (hintermediatePrincipal : (intermediateBasis.representation intermediatePrincipal).character = 1)
    (localLabel : intermediateBasis.index) (ambientLabel : basis.index)
    (himage : brauerNormalizerCharacterResidueHom ideal prime primary hprimary intermediate hcontains hnormalizes
      intermediateBasis localLabel = centralCharacterResidueHom basis ideal ambientLabel) :
    sameCoefficientBlock basis (localizedComplexIntegerRing ideal) ambientLabel principal ↔
      sameCoefficientBlock intermediateBasis (localizedComplexIntegerRing ideal) localLabel intermediatePrincipal := by
  rw [sameCoefficientBlock_iff_centralCharacterResidueHom_eq,
    sameCoefficientBlock_iff_centralCharacterResidueHom_eq, ← himage]
  exact brauerNormalizer_principal_residue_iff basis ideal prime primary hprimary intermediate hprimaryContains
    hcontains hnormalizes intermediateBasis principal hprincipal intermediatePrincipal hintermediatePrincipal localLabel

end CFSG.TwoRankLowerBound.Helpers
