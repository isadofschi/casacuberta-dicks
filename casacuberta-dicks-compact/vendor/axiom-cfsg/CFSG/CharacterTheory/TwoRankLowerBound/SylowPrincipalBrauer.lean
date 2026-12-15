/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/SylowPrincipalBrauer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterResidueCriterion
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralClassCoordinates
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralNormalizerProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPBlockDefect
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalizerClassDefect
public import CFSG.CharacterTheory.TwoRankLowerBound.PrincipalBlockDefect
public import CFSG.CharacterTheory.TwoRankLowerBound.PrincipalBrauerImage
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

theorem centralNormalizerCoefficientProjection_exact_defect_class {group : Type*}
    [Group group] [Fintype group] (prime : ℕ) [Fact prime.Prime]
    (ring : Subring ℂ) (primary : Subgroup group)
    (element : Subgroup.normalizer (primary : Set group))
    (hdefect : classDefectAt prime primary element.val) :
    centralNormalizerCoefficientProjection ring primary (Subgroup.normalizer (primary : Set group))
      (Subgroup.centralizer_le_normalizer _) le_rfl
      (centralConjugacyClassSum ring (ConjClasses.mk element.val)) =
        centralConjugacyClassSum ring (ConjClasses.mk element) := by
  apply Subtype.ext
  ext other
  rw [centralNormalizerCoefficientProjection_coeff]
  change (if other.val ∈ Subgroup.centralizer (primary : Set group) then
      (conjugacyClassSum (ring := ℂ) (ConjClasses.mk element.val)).coeff other.val else 0) =
    (conjugacyClassSum (ring := ℂ) (ConjClasses.mk element)).coeff other
  rw [conjugacyClassSum_coeff, conjugacyClassSum_coeff]
  have hiff := exact_defect_class_intersection prime primary element other hdefect
  split_ifs <;> simp_all

set_option backward.isDefEq.respectTransparency false in
theorem classDefectAt_of_global_sylow {group : Type*} [Group group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] (primary : Subgroup group)
    (hsylow : subgroupIsSylow prime primary) (element : group)
    (hcontains : primary ≤ Subgroup.centralizer ({element} : Set group)) :
    classDefectAt prime primary element := by
  obtain ⟨sylow, rfl⟩ := hsylow
  let centralizer := Subgroup.centralizer ({element} : Set group)
  have hrange : (sylow : Subgroup group) ≤ centralizer.subtype.range := by
    rwa [Subgroup.subtype_range]
  refine ⟨hcontains, sylow.comapOfInjective centralizer.subtype (Subgroup.subtype_injective _) hrange, ?_⟩
  rw [Sylow.coe_comapOfInjective]
  rfl

theorem normal_p_class_residue_zero_of_no_centralizer_member {group : Type*}
    [Group group] [Fintype group] (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (primary : Subgroup group) [primary.Normal] (hprimary : IsPGroup prime primary)
    (conjugacyClass : ConjClasses group)
    (houtside : ¬∃ element : group, ConjClasses.mk element = conjugacyClass ∧
      element ∈ Subgroup.centralizer (primary : Set group)) (label : basis.index) :
    centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ conjugacyClass) = 0 := by
  obtain ⟨element, hclass⟩ := ConjClasses.exists_rep conjugacyClass
  rw [← hclass]
  apply normal_p_class_residue_zero basis ideal prime primary hprimary element _ label
  intro hmember
  exact houtside ⟨element, hclass, hmember⟩

theorem sylowNormalizer_principal_residue_preimage {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (primary : Subgroup group) (hsylow : subgroupIsSylow prime primary)
    (localBasis : FiniteIrreducibleCharacterBasis (Subgroup.normalizer (primary : Set group)))
    (principal : basis.index) (hprincipal : (basis.representation principal).character = 1)
    (localPrincipal : localBasis.index)
    (hlocalPrincipal : (localBasis.representation localPrincipal).character = 1)
    (label : localBasis.index)
    (himage : brauerNormalizerCharacterResidueHom ideal prime primary
      ((subgroupIsSylow_iff prime primary).mp hsylow).1
      (Subgroup.normalizer (primary : Set group)) (Subgroup.centralizer_le_normalizer _) le_rfl
        localBasis label = centralCharacterResidueHom basis ideal principal) :
    centralCharacterResidueHom localBasis ideal label =
      centralCharacterResidueHom localBasis ideal localPrincipal := by
  let normalizer := Subgroup.normalizer (primary : Set group)
  let localPrimary := primary.subgroupOf normalizer
  let : localPrimary.Normal := Subgroup.normal_subgroupOf_of_le_normalizer le_rfl
  have hprimary : IsPGroup prime primary := ((subgroupIsSylow_iff prime primary).mp hsylow).1
  have hprincipalImage := brauerNormalizer_principal_residue_image basis ideal prime primary hprimary
    normalizer (Subgroup.centralizer_le_normalizer _) le_rfl localBasis principal hprincipal
      localPrincipal hlocalPrincipal
  apply centralCharacterResidueHom_eq_of_class_values localBasis ideal label localPrincipal
  intro conjugacyClass
  obtain ⟨element, hclass⟩ := ConjClasses.exists_rep conjugacyClass
  rw [← hclass]
  by_cases hcentralizes : element.val ∈ Subgroup.centralizer (primary : Set group)
  · have hcontains : primary ≤ Subgroup.centralizer ({element.val} : Set group) := by
      intro member hmember
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
        (Subgroup.mem_centralizer_iff.mp hcentralizes member hmember)
    have hdefect := classDefectAt_of_global_sylow prime primary hsylow element.val hcontains
    have hprojection := centralNormalizerCoefficientProjection_exact_defect_class prime
      (localizedComplexIntegerRing ideal) primary element hdefect
    have hequal := congrArg (fun hom => hom (centralConjugacyClassSum
      (localizedComplexIntegerRing ideal) (ConjClasses.mk element.val)))
      (himage.trans hprincipalImage.symm)
    change centralCharacterResidueHom localBasis ideal label
        (centralNormalizerCoefficientProjection _ primary normalizer _ _ _) =
      centralCharacterResidueHom localBasis ideal localPrincipal
        (centralNormalizerCoefficientProjection _ primary normalizer _ _ _) at hequal
    rwa [hprojection] at hequal
  · have houtside : element ∉ Subgroup.centralizer (localPrimary : Set normalizer) := by
      intro hlocal
      apply hcentralizes
      apply Subgroup.mem_centralizer_iff.mpr
      intro member hmember
      have hequal := Subgroup.mem_centralizer_iff.mp hlocal
        (⟨member, Subgroup.le_normalizer hmember⟩ : normalizer) hmember
      exact congrArg Subtype.val hequal
    rw [normal_p_class_residue_zero localBasis ideal prime localPrimary hprimary.comap_subtype
      element houtside label,
      normal_p_class_residue_zero localBasis ideal prime localPrimary hprimary.comap_subtype
        element houtside localPrincipal]

theorem sylowNormalizer_principal_block_preimage {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (primary : Subgroup group) (hsylow : subgroupIsSylow prime primary)
    (localBasis : FiniteIrreducibleCharacterBasis (Subgroup.normalizer (primary : Set group)))
    (principal : basis.index) (hprincipal : (basis.representation principal).character = 1)
    (localPrincipal : localBasis.index)
    (hlocalPrincipal : (localBasis.representation localPrincipal).character = 1)
    (label : localBasis.index)
    (himage : brauerNormalizerCharacterResidueHom ideal prime primary
      ((subgroupIsSylow_iff prime primary).mp hsylow).1
      (Subgroup.normalizer (primary : Set group)) (Subgroup.centralizer_le_normalizer _) le_rfl
        localBasis label = centralCharacterResidueHom basis ideal principal) :
    sameCoefficientBlock localBasis (localizedComplexIntegerRing ideal) label localPrincipal :=
  (sameCoefficientBlock_iff_centralCharacterResidueHom_eq localBasis ideal label localPrincipal).mpr
    (sylowNormalizer_principal_residue_preimage basis ideal prime primary hsylow localBasis
      principal hprincipal localPrincipal hlocalPrincipal label himage)

end CFSG.TwoRankLowerBound.Helpers
