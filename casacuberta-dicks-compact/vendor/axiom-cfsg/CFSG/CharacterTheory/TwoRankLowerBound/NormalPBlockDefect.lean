/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/NormalPBlockDefect.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.BlockDefectExistence
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralClassCoordinates
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralNormalizerProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.ClassDefectRelations
public import CFSG.CharacterTheory.TwoRankLowerBound.ClassProductDefect
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPCentralResidueVanishing
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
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

open scoped BigOperators Classical Pointwise

namespace CFSG.TwoRankLowerBound.Helpers

theorem class_meets_centralizer_iff_subconjugate {group : Type*} [Group group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] (primary : Subgroup group) (hprimary : IsPGroup prime primary)
    {conjugacyClass : ConjClasses group} {defect : Subgroup group}
    (hdefect : classDefect prime conjugacyClass defect) :
    (∃ element : group, ConjClasses.mk element = conjugacyClass ∧
      element ∈ Subgroup.centralizer (primary : Set group)) ↔ subgroupSubconjugate primary defect := by
  constructor
  · rintro ⟨element, hclass, hcentralizes⟩
    have hcontains : primary ≤ Subgroup.centralizer ({element} : Set group) := by
      intro member hmember
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
        (Subgroup.mem_centralizer_iff.mp hcentralizes member hmember)
    exact p_subgroup_subconjugate_classDefect prime primary hprimary element hcontains hclass hdefect
  · intro hsubconjugate
    obtain ⟨representative, hrepresentative, sylow, rfl⟩ := hdefect
    obtain ⟨conjugator, hcontains⟩ := hsubconjugate
    refine ⟨conjugator⁻¹ * representative * conjugator, ?_, ?_⟩
    · simpa only [inv_inv] using (conjugacyClass_mk_conjugation representative conjugator⁻¹).trans hrepresentative
    · have hcentralizer : primary ≤
          Subgroup.centralizer ({conjugator⁻¹ * representative * conjugator} : Set group) := by
        have hforward := (Subgroup.map_mono (hcontains.trans (sylow_image_le _ sylow))
          (f := (MulAut.conj conjugator⁻¹).toMonoidHom)).trans
            (conjugation_centralizer_singleton_le representative conjugator⁻¹)
        simpa only [conjugation_subgroup_map_mul, inv_mul_cancel,
          conjugation_subgroup_map_one, inv_inv] using hforward
      apply Subgroup.mem_centralizer_iff.mpr
      intro member hmember
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hcentralizer hmember)

theorem normal_p_class_residue_zero {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (primary : Subgroup group) [primary.Normal] (hprimary : IsPGroup prime primary)
    (element : group) (houtside : element ∉ Subgroup.centralizer (primary : Set group))
    (label : basis.index) :
    centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ (ConjClasses.mk element)) = 0 := by
  apply normal_p_central_residue_zero_of_outside_centralizer basis ideal prime primary hprimary _ _ label
  intro other hcentralizes
  change (conjugacyClassSum (ring := ℂ) (ConjClasses.mk element)).coeff other = 0
  rw [conjugacyClassSum_coeff]
  apply ite_eq_right
  intro hclass
  obtain ⟨conjugator, hconjugator⟩ := isConj_iff.mp (ConjClasses.mk_eq_mk_iff_isConj.mp hclass)
  apply houtside
  rw [← hconjugator]
  exact (centralizer_conjugation_mem_iff primary conjugator other
    ((Subgroup.normalizer_eq_top primary) ▸ Subgroup.mem_top conjugator)).mpr hcentralizes

theorem normal_p_le_coefficientBlockDefect {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (primary : Subgroup group) [primary.Normal] (hprimary : IsPGroup prime primary)
    {label : basis.index} {defect : Subgroup group}
    (hdefect : coefficientBlockDefect basis ideal prime label defect) : primary ≤ defect := by
  obtain ⟨conjugacyClass, hclass, hvalue⟩ := hdefect.1
  obtain ⟨representative, hrepresentative, sylow, rfl⟩ := hclass
  have hcentralizes : representative ∈ Subgroup.centralizer (primary : Set group) := by
    by_contra houtside
    apply hvalue
    rw [← hrepresentative]
    exact normal_p_class_residue_zero basis ideal prime primary hprimary representative houtside label
  have hcontains : primary ≤ Subgroup.centralizer ({representative} : Set group) := by
    intro member hmember
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
      (Subgroup.mem_centralizer_iff.mp hcentralizes member hmember)
  have hlocal := hprimary.comap_subtype.le_sylow_of_normal sylow
  intro member hmember
  exact Subgroup.mem_map.mpr ⟨⟨member, hcontains hmember⟩, hlocal hmember, rfl⟩

end CFSG.TwoRankLowerBound.Helpers
