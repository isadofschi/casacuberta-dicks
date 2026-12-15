/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/Ward/Quaternion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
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
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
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
public import Mathlib.GroupTheory.Nilpotent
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
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Henselian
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
public import Mathlib.RingTheory.PiTensorProduct

public section

namespace CFSG.Walter.Ward.Quaternion

open Matrix CFSG.PSL2Table
open scoped MatrixGroups

variable {F : Type} [Field F]

@[expose] def qi : SL(2, F) := ⟨!![0, 1; -1, 0], by simp [Matrix.det_fin_two_of]⟩

@[expose] def qj (a b : F) (h : a ^ 2 + b ^ 2 = -1) : SL(2, F) :=
  ⟨!![a, b; b, -a], by rw [Matrix.det_fin_two_of]; linear_combination -h⟩

@[expose] def qw (a b : F) (h2 : (2 : F) ≠ 0) (h : a ^ 2 + b ^ 2 = -1) : SL(2, F) :=
  ⟨!![-(1 + a + b) / 2, -(1 + b - a) / 2; -(-1 + b - a) / 2, -(1 - a - b) / 2], by
    rw [Matrix.det_fin_two_of]
    field_simp
    linear_combination (-2 : F) * h⟩

variable {a b : F} (h2 : (2 : F) ≠ 0) (h : a ^ 2 + b ^ 2 = -1)

theorem coe_qi : ((qi : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![0, 1; -1, 0] := rfl

theorem coe_qj : ((qj a b h : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![a, b; b, -a] := rfl

theorem coe_qw : ((qw a b h2 h : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) =
    !![-(1 + a + b) / 2, -(1 + b - a) / 2; -(-1 + b - a) / 2, -(1 - a - b) / 2] := rfl

theorem qi_mul_qi : (qi : SL(2, F)) * qi = -1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [coe_qi, Matrix.mul_apply, Fin.sum_univ_two]

theorem qj_mul_qj : qj a b h * qj a b h = -1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [coe_qj, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals first | ring1 | linear_combination h

theorem qj_mul_qi : qj a b h * qi = -(qi * qj a b h) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [coe_qi, coe_qj, Matrix.mul_apply, Fin.sum_univ_two]

theorem qw_mul_qi : qw a b h2 h * qi = qj a b h * qw a b h2 h := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [coe_qi, coe_qj, coe_qw, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals field_simp
  all_goals first | linear_combination h | linear_combination -h

theorem qw_mul_qj : qw a b h2 h * qj a b h = (qi * qj a b h) * qw a b h2 h := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [coe_qi, coe_qj, coe_qw, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals field_simp
  all_goals ring1

theorem qw_sq : ((qw a b h2 h : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) * qw a b h2 h =
    -((qw a b h2 h : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) - 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [coe_qw, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals field_simp
  all_goals first | ring1 | linear_combination h | linear_combination -h |
    linear_combination 2 * h

theorem qw_cube : qw a b h2 h ^ 3 = 1 := by
  apply Subtype.ext
  rw [pow_three, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
    ← mul_assoc, qw_sq, Matrix.SpecialLinearGroup.coe_one]
  set W := ((qw a b h2 h : SL(2, F)) : Matrix (Fin 2) (Fin 2) F)
  have hW := qw_sq h2 h
  calc (-W - 1) * W = -(W * W) - W := by noncomm_ring
    _ = 1 := by rw [hW]; abel

theorem qw_ne_one : qw a b h2 h ≠ 1 := by
  intro h1
  have e1 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 1) h1
  have e2 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 1 0) h1
  simp [coe_qw] at e1 e2
  rcases e1 with e1 | e1
  · rcases e2 with e2 | e2
    · exact h2 (by linear_combination e2 - e1)
    · exact h2 e2
  · exact h2 e1

theorem qw_ne_neg_one : qw a b h2 h ≠ -1 := by
  intro h1
  have e1 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 1) h1
  have e2 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 1 0) h1
  simp [coe_qw] at e1 e2
  rcases e1 with e1 | e1
  · rcases e2 with e2 | e2
    · exact h2 (by linear_combination e2 - e1)
    · exact h2 e2
  · exact h2 e1

theorem qi_ne_one : (qi : SL(2, F)) ≠ 1 := by
  intro h1
  have e1 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 1) h1
  simp [coe_qi] at e1

theorem qi_ne_neg_one : (qi : SL(2, F)) ≠ -1 := by
  intro h1
  have e1 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 1) h1
  simp [coe_qi] at e1

include h2 in
theorem qj_ne_one : qj a b h ≠ 1 := by
  intro h1
  have e0 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 0) h1
  have e3 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 1 1) h1
  simp [coe_qj] at e0 e3
  apply h2
  linear_combination -e0 - e3

include h2 in
theorem qj_ne_neg_one : qj a b h ≠ -1 := by
  intro h1
  have e0 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 0) h1
  have e3 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 1 1) h1
  simp [coe_qj] at e0 e3
  apply h2
  linear_combination e0 - e3

include h2 in
theorem qj_ne_qi : qj a b h ≠ qi := by
  intro h1
  have e1 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 1) h1
  have e2 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 1 0) h1
  simp [coe_qj, coe_qi] at e1 e2
  apply h2
  linear_combination e2 - e1

include h2 in
theorem qj_ne_neg_qi : qj a b h ≠ -qi := by
  intro h1
  have e1 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 1) h1
  have e2 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 1 0) h1
  simp [coe_qj, coe_qi] at e1 e2
  apply h2
  linear_combination e1 - e2

omit h2 h in
theorem exists_quaternion [Fintype F] (hF : ringChar F ≠ 2) :
    ∃ v₁ v₂ c : PSL(2, F), v₁ * v₁ = 1 ∧ v₂ * v₂ = 1 ∧ v₁ * v₂ = v₂ * v₁ ∧ v₁ ≠ 1 ∧
      v₂ ≠ 1 ∧ v₁ ≠ v₂ ∧ orderOf c = 3 ∧ c * v₁ * c⁻¹ = v₂ ∧ c * v₂ * c⁻¹ = v₁ * v₂ := by
  have h2 : (2 : F) ≠ 0 := Ring.two_ne_zero hF
  obtain ⟨a, b, hab⟩ := exists_normForm_eq hF (ν := -1) (by norm_num) (-1)
  have h : a ^ 2 + b ^ 2 = -1 := by linear_combination hab
  refine ⟨mk qi, mk (qj a b h), mk (qw a b h2 h), ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [← map_mul, qi_mul_qi, mk_neg, map_one]
  · rw [← map_mul, qj_mul_qj, mk_neg, map_one]
  · rw [← map_mul, ← map_mul, qj_mul_qi, mk_neg]
  · rw [Ne, mk_eq_one_iff]
    push Not
    exact ⟨qi_ne_one, qi_ne_neg_one⟩
  · rw [Ne, mk_eq_one_iff]
    push Not
    exact ⟨qj_ne_one h2 h, qj_ne_neg_one h2 h⟩
  · rw [Ne, mk_eq_mk_iff]
    push Not
    exact ⟨qj_ne_qi h2 h, qj_ne_neg_qi h2 h⟩
  · refine orderOf_eq_prime ?_ ?_
    · rw [← map_pow, qw_cube, map_one]
    · rw [Ne, mk_eq_one_iff]
      push Not
      exact ⟨qw_ne_one h2 h, qw_ne_neg_one h2 h⟩
  · rw [← map_inv, ← map_mul, ← map_mul, qw_mul_qi, mul_inv_cancel_right]
  · rw [← map_inv, ← map_mul, ← map_mul, ← map_mul, qw_mul_qj, mul_inv_cancel_right]

end CFSG.Walter.Ward.Quaternion
