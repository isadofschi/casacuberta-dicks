/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/BrauerThirdMainTheorem/DefectDefinitions.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.ClassCoefficients
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop

public section

open CFSG
namespace CFSG.BrauerThirdMainTheorem.Helpers

@[expose] def subgroupSubconjugate {G : Type*} [Group G] (left right : Subgroup G) : Prop :=
  ∃ conjugator : G, left.map (MulAut.conj conjugator).toMonoidHom ≤ right

@[expose] def classDefect {G : Type*} [Group G] (prime : ℕ) (conjugacyClass : ConjClasses G)
    (defect : Subgroup G) : Prop :=
  ∃ element : G, ConjClasses.mk element = conjugacyClass ∧
    ∃ sylow : Sylow prime (Subgroup.centralizer {element}),
      (sylow : Subgroup (Subgroup.centralizer {element})).map
        (Subgroup.centralizer {element}).subtype = defect

@[expose] def blockDefect {G : Type*} [Group G] (prime : ℕ) (m : Ideal BlocksAlgInt)
    (character : G → ℂ) (defect : Subgroup G) : Prop :=
  (∃ conjugacyClass : ConjClasses G, classDefect prime conjugacyClass defect ∧
    BlocksCentralChar character (classCoefficients conjugacyClass) ∉ BlocksLocalMaxIdeal m) ∧
  ∀ conjugacyClass : ConjClasses G,
    BlocksCentralChar character (classCoefficients conjugacyClass) ∉ BlocksLocalMaxIdeal m →
      ∀ other : Subgroup G, classDefect prime conjugacyClass other → subgroupSubconjugate defect other

theorem subgroupSubconjugate_refl {G : Type*} [Group G] (subgroup : Subgroup G) :
    subgroupSubconjugate subgroup subgroup := by
  refine ⟨1, ?_⟩
  intro element hmember
  obtain ⟨factor, hfactor, rfl⟩ := Subgroup.mem_map.mp hmember
  change 1 * factor * (1 : G)⁻¹ ∈ subgroup
  simpa only [one_mul, inv_one, mul_one] using hfactor

theorem subgroupSubconjugate_trans {G : Type*} [Group G] {left middle right : Subgroup G}
    (hleft : subgroupSubconjugate left middle) (hright : subgroupSubconjugate middle right) :
    subgroupSubconjugate left right := by
  obtain ⟨first, hfirst⟩ := hleft
  obtain ⟨second, hsecond⟩ := hright
  refine ⟨second * first, ?_⟩
  intro element hmember
  obtain ⟨factor, hfactor, rfl⟩ := Subgroup.mem_map.mp hmember
  apply hsecond
  apply Subgroup.mem_map.mpr
  refine ⟨first * factor * first⁻¹, ?_, ?_⟩
  · exact hfirst (Subgroup.mem_map.mpr ⟨factor, hfactor, rfl⟩)
  · change second * (first * factor * first⁻¹) * second⁻¹ =
      (second * first) * factor * (second * first)⁻¹
    group

theorem subgroupSubconjugate_card_le {G : Type*} [Group G] [Finite G]
    {left right : Subgroup G} (hsubconjugate : subgroupSubconjugate left right) :
    Nat.card left ≤ Nat.card right := by
  obtain ⟨conjugator, hconjugator⟩ := hsubconjugate
  have hcard := Nat.card_congr ((MulAut.conj conjugator).subgroupMap left).toEquiv
  exact hcard.symm ▸ Subgroup.card_le_of_le hconjugator

theorem subgroupSubconjugate_symm_of_card_le {G : Type*} [Group G] [Finite G]
    {left right : Subgroup G} (hsubconjugate : subgroupSubconjugate left right)
    (hcard : Nat.card right ≤ Nat.card left) : subgroupSubconjugate right left := by
  obtain ⟨conjugator, hconjugator⟩ := hsubconjugate
  have hmapCard := Nat.card_congr ((MulAut.conj conjugator).subgroupMap left).toEquiv
  have hequal : left.map (MulAut.conj conjugator).toMonoidHom = right :=
    Subgroup.eq_of_le_of_card_ge hconjugator (hmapCard ▸ hcard)
  refine ⟨conjugator⁻¹, ?_⟩
  intro element hmember
  obtain ⟨factor, hfactor, rfl⟩ := Subgroup.mem_map.mp hmember
  rw [← hequal] at hfactor
  obtain ⟨original, horiginal, rfl⟩ := Subgroup.mem_map.mp hfactor
  change conjugator⁻¹ * (conjugator * original * conjugator⁻¹) *
    (conjugator⁻¹)⁻¹ ∈ left
  have helement : conjugator⁻¹ * (conjugator * original * conjugator⁻¹) *
      (conjugator⁻¹)⁻¹ = original := by group
  rw [helement]
  exact horiginal

theorem classDefect_exists {G : Type*} [Group G]
    (prime : ℕ) (conjugacyClass : ConjClasses G) :
    ∃ defect : Subgroup G, classDefect prime conjugacyClass defect := by
  obtain ⟨element, helement⟩ := ConjClasses.exists_rep conjugacyClass
  let sylow : Sylow prime (Subgroup.centralizer {element}) := Classical.choice inferInstance
  exact ⟨(sylow : Subgroup (Subgroup.centralizer {element})).map
    (Subgroup.centralizer {element}).subtype, element, helement, sylow, rfl⟩

theorem classDefect_isPGroup {G : Type*} [Group G] (prime : ℕ)
    {conjugacyClass : ConjClasses G} {defect : Subgroup G}
    (hdefect : classDefect prime conjugacyClass defect) : IsPGroup prime defect := by
  obtain ⟨element, _, sylow, rfl⟩ := hdefect
  exact sylow.isPGroup.of_equiv
    ((sylow : Subgroup (Subgroup.centralizer {element})).equivMapOfInjective
      (Subgroup.centralizer {element}).subtype (Subgroup.subtype_injective _))

theorem classDefect_centralizes {G : Type*} [Group G] (prime : ℕ)
    {conjugacyClass : ConjClasses G} {defect : Subgroup G}
    (hdefect : classDefect prime conjugacyClass defect) :
    ∃ element : G, ConjClasses.mk element = conjugacyClass ∧ defect ≤ Subgroup.centralizer {element} := by
  obtain ⟨element, helement, sylow, rfl⟩ := hdefect
  exact ⟨element, helement, Subgroup.map_subtype_le _⟩

end CFSG.BrauerThirdMainTheorem.Helpers
