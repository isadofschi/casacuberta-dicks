/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/QuarticCharacter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleRing.Principal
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
public import Mathlib.Topology.Sheaves.Init

public section

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] def quarticValue (residue : ZMod 4) : ℂ :=
  if residue.val = 0 then 1 else if residue.val = 1 then Complex.I else if residue.val = 2 then -1
    else -Complex.I

theorem quarticValue_zero : quarticValue 0 = 1 := by simp [quarticValue]

set_option backward.isDefEq.respectTransparency false in
theorem quarticValue_add (left right : ZMod 4) :
    quarticValue (left + right) = quarticValue left * quarticValue right := by
  unfold quarticValue
  rw [ZMod.val_add]
  fin_cases left <;> fin_cases right <;> apply Complex.ext <;>
    norm_num [ZMod.val]

@[expose] def quarticAddChar : AddChar (ZMod 4) ℂ :=
  { toFun := quarticValue
    map_zero_eq_one' := quarticValue_zero
    map_add_eq_mul' := quarticValue_add }

noncomputable def quaternionQuarticChar (parameter : ℕ) (hdiv : 4 ∣ parameter) :
    AddChar (ZMod (2 * parameter)) ℂ :=
  quarticAddChar.compAddMonoidHom
    (ZMod.castHom (dvd_mul_of_dvd_right hdiv 2) (ZMod 4)).toAddMonoidHom

theorem quaternionQuarticChar_parameter (parameter : ℕ) (hdiv : 4 ∣ parameter) :
    quaternionQuarticChar parameter hdiv (parameter : ZMod (2 * parameter)) = 1 := by
  unfold quaternionQuarticChar
  simp only [AddChar.compAddMonoidHom_apply, RingHom.toAddMonoidHom_eq_coe,
    AddMonoidHom.coe_ofClass, map_natCast]
  have hzero : (parameter : ZMod 4) = 0 := (ZMod.natCast_eq_zero_iff parameter 4).mpr hdiv
  rw [hzero]
  exact quarticValue_zero

theorem quarticAddChar_neg (residue : ZMod 4) :
    quarticAddChar (-residue) * quarticAddChar residue = 1 := by
  rw [← AddChar.map_add_eq_mul, neg_add_cancel]
  exact quarticValue_zero

theorem quaternionQuarticChar_one (parameter : ℕ) (hdiv : 4 ∣ parameter) :
    quaternionQuarticChar parameter hdiv 1 = Complex.I := by
  unfold quaternionQuarticChar
  simp only [AddChar.compAddMonoidHom_apply, RingHom.toAddMonoidHom_eq_coe,
    AddMonoidHom.coe_ofClass, map_one]
  rfl

theorem quaternionQuarticChar_ne_one (parameter : ℕ) (hdiv : 4 ∣ parameter) :
    quaternionQuarticChar parameter hdiv ≠ 1 := by
  intro hequal
  have hvalue := congrArg (fun character : AddChar (ZMod (2 * parameter)) ℂ => character 1) hequal
  rw [quaternionQuarticChar_one, AddChar.one_apply] at hvalue
  have himaginary := congrArg Complex.im hvalue
  norm_num at himaginary

theorem quaternionQuarticChar_double_ne_one (parameter : ℕ) (hdiv : 4 ∣ parameter) :
    quaternionQuarticChar parameter hdiv + quaternionQuarticChar parameter hdiv ≠ 1 := by
  intro hequal
  have hvalue := congrArg (fun character : AddChar (ZMod (2 * parameter)) ℂ => character 1) hequal
  rw [AddChar.add_apply, quaternionQuarticChar_one, Complex.I_mul_I, AddChar.one_apply] at hvalue
  have hreal := congrArg Complex.re hvalue
  norm_num at hreal

theorem quaternionQuarticChar_neg_mul_self (parameter : ℕ) (hdiv : 4 ∣ parameter)
    (residue : ZMod (2 * parameter)) :
    quaternionQuarticChar parameter hdiv (-residue) * quaternionQuarticChar parameter hdiv residue = 1 := by
  rw [← AddChar.map_add_eq_mul, neg_add_cancel, AddChar.map_zero_eq_one]

theorem quaternionQuarticChar_sum (parameter : ℕ) [NeZero parameter] (hdiv : 4 ∣ parameter) :
    ∑ residue : ZMod (2 * parameter), quaternionQuarticChar parameter hdiv residue = 0 :=
  AddChar.sum_eq_zero_of_ne_one (quaternionQuarticChar_ne_one parameter hdiv)

theorem quaternionQuarticChar_square_sum (parameter : ℕ) [NeZero parameter] (hdiv : 4 ∣ parameter) :
    ∑ residue : ZMod (2 * parameter), (quaternionQuarticChar parameter hdiv residue) ^ 2 = 0 := by
  have hsum := AddChar.sum_eq_zero_of_ne_one (quaternionQuarticChar_double_ne_one parameter hdiv)
  simpa only [AddChar.add_apply, pow_two] using hsum

end CFSG.TwoRankLowerBound.Helpers
