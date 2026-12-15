/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/ConjugacyClassIndices.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.LocalAnalysis.SignalizerFunctor.CoprimeClassDegreeScalarAlternative
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.House
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RepresentationTheory.Character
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
public import Mathlib.Algebra.Group.ConjFinite

public section

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

theorem conjugacyClassFinset_card_eq_index
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    (element : GroupType) : (conjugacyClassFinset element).card = (Subgroup.centralizer {element}).index := by
  classical
  let : Fintype GroupType := Fintype.ofFinite GroupType
  let stabilizer := MulAction.stabilizer (ConjAct GroupType) element
  have mapped : stabilizer.map (ConjAct.ofConjAct (G := GroupType)).toMonoidHom = Subgroup.centralizer {element} := by
    ext selected
    constructor
    · rintro ⟨conjugator, member, rfl⟩
      change conjugator ∈ MulAction.stabilizer (ConjAct GroupType) element at member
      rw [MulAction.mem_stabilizer_iff, ConjAct.smul_def] at member
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact (mul_inv_eq_iff_eq_mul).mp member
    · intro member
      refine ⟨ConjAct.toConjAct selected, ?_, ConjAct.ofConjAct_toConjAct selected⟩
      change ConjAct.toConjAct selected ∈ MulAction.stabilizer (ConjAct GroupType) element
      rw [MulAction.mem_stabilizer_iff, ConjAct.toConjAct_smul,
        (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp member), mul_assoc, mul_inv_cancel, mul_one]
  have stabilizer_card : Nat.card stabilizer = Nat.card (Subgroup.centralizer {element}) := by
    rw [← mapped]
    exact Nat.card_congr ((ConjAct.ofConjAct (G := GroupType)).subgroupMap stabilizer).toEquiv
  have class_card : (conjugacyClassFinset element).card =
      Nat.card GroupType / Nat.card stabilizer := by
    unfold conjugacyClassFinset
    rw [Set.Finite.card_toFinset, ConjClasses.card_carrier]
    simp only [Nat.card_eq_fintype_card, stabilizer]
  rw [class_card, stabilizer_card]
  exact (Nat.eq_div_of_mul_eq_left Nat.card_pos.ne' (Subgroup.centralizer {element}).index_mul_card).symm

theorem conjugacyClassFinset_card_dvd_group
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    (element : GroupType) : (conjugacyClassFinset element).card ∣ Nat.card GroupType := by
  rw [conjugacyClassFinset_card_eq_index]
  exact (Subgroup.centralizer {element}).index_dvd_card

theorem sylow_central_element_class_coprime
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    (prime : ℕ) (prime_prime : prime.Prime) (sylow : Sylow prime GroupType)
    (element : sylow) (central : element ∈ Subgroup.center sylow) :
    Nat.Coprime prime (conjugacyClassFinset (element : GroupType)).card := by
  let : Fact prime.Prime := ⟨prime_prime⟩
  have sylow_le : (sylow : Subgroup GroupType) ≤ Subgroup.centralizer {(element : GroupType)} := by
    intro selected member
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact congrArg (fun candidate : sylow => (candidate : GroupType))
      (Subgroup.mem_center_iff.mp central ⟨selected, member⟩)
  rw [conjugacyClassFinset_card_eq_index]
  exact prime_prime.coprime_iff_not_dvd.mpr
    (fun divides => sylow.not_dvd_index (divides.trans (Subgroup.index_dvd_of_le sylow_le)))

end CFSG.SignalizerFunctor.Helpers
