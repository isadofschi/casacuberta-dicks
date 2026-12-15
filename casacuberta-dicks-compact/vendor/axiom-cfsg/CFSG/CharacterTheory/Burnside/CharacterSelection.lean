/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Burnside/CharacterSelection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Burnside.CharacterArithmetic
public import CFSG.CharacterTheory.Burnside.RegularRelation
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Character.Basic
public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Colimits
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects
public import Mathlib.CategoryTheory.Preadditive.Schur
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.Rank
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FDRep
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RingTheory.Finiteness.Prod
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.GCD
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
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import Mathlib.NumberTheory.Niven
public import Mathlib.Tactic.Polynomial.Basic

public section

namespace CFSG

namespace Burnside

open CategoryTheory
open scoped BigOperators

namespace ClassFun

variable {G : Type} [Group G] [Fintype G]

theorem IrrepCharBasis.exists_char_ne_zero_not_dvd_finrank
    (B : ClassFun.IrrepCharBasis ℂ G) {x : G} (hx : x ≠ 1)
    {r : ℕ} (hr : Nat.Prime r) :
    ∃ i₀ i : B.ι,
      ClassFun.character (B.V i₀) = 1 ∧
      Module.finrank ℂ (B.V i₀) = 1 ∧
      i ≠ i₀ ∧
      (B.V i).character x ≠ 0 ∧
      ¬ r ∣ Module.finrank ℂ (B.V i) := by
  classical
  let T : FDRep ℂ G := FDRep.trivial ℂ G
  have hTsimple : Simple T := by
    rw [FDRep.simple_iff_char_is_norm_one]
    simp [T, FDRep.char_trivial]
  obtain ⟨i₀, ⟨e₀⟩⟩ := B.is_exhaustive T hTsimple
  have hi₀char : ClassFun.character (B.V i₀) = 1 := by
    calc
      ClassFun.character (B.V i₀) = ClassFun.character T :=
        (ClassFun.char_eq_of_iso e₀).symm
      _ = 1 := by simp [T]
  have hi₀dim : Module.finrank ℂ (B.V i₀) = 1 := by
    have hdim := FDRep.finrank_congr e₀
    change Module.finrank ℂ T = Module.finrank ℂ (B.V i₀) at hdim
    rw [← hdim]
    change Module.finrank ℂ ℂ = 1
    exact Module.finrank_self ℂ
  by_contra hnone
  have hbad : ∀ i : B.ι, i ≠ i₀ →
      (B.V i).character x = 0 ∨ r ∣ Module.finrank ℂ (B.V i) := by
    intro i hi
    by_cases hχ : (B.V i).character x = 0
    · exact Or.inl hχ
    · right
      by_contra hd
      apply hnone
      exact ⟨i₀, i, hi₀char, hi₀dim, hi, hχ, hd⟩
  let β : ℂ := ∑ i ∈ (Finset.univ.erase i₀),
    ((Module.finrank ℂ (B.V i) / r : ℕ) : ℂ) * (B.V i).character x
  have hχint : ∀ i : B.ι, IsIntegral ℤ ((B.V i).character x) := by
    intro i
    exact Representation.isIntegral_character_of_isOfFinOrder
      (B.V i).ρ x (isOfFinOrder_of_finite x)
  have hβint : IsIntegral ℤ β := by
    dsimp [β]
    apply IsIntegral.sum
    intro i hi
    simpa only [nsmul_eq_mul] using
      (hχint i).nsmul (Module.finrank ℂ (B.V i) / r)
  have hfactor :
      ∑ i ∈ (Finset.univ.erase i₀),
          (Module.finrank ℂ (B.V i) : ℂ) * (B.V i).character x =
        (r : ℂ) * β := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    have hii₀ : i ≠ i₀ := (Finset.mem_erase.mp hi).1
    rcases hbad i hii₀ with hzero | hdvd
    · simp [hzero]
    · obtain ⟨t, ht⟩ := hdvd
      rw [ht]
      simp [hr.ne_zero]
      ring
  have hreg :=
    Burnside.ClassFun.IrrepCharBasis.regular_character_relation B hx
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i₀)] at hreg
  have hi₀eval : (B.V i₀).character x = 1 := by
    have h := DFunLike.congr_fun hi₀char x
    simpa using h
  have hreg' :
      1 + ∑ i ∈ (Finset.univ.erase i₀),
          (Module.finrank ℂ (B.V i) : ℂ) * (B.V i).character x = 0 := by
    simpa only [hi₀dim, Nat.cast_one, one_mul, hi₀eval] using hreg
  have hrβ : (r : ℂ) * (-β) = 1 := by
    rw [hfactor] at hreg'
    linear_combination -hreg'
  have hnegβint : IsIntegral ℤ (-β) := hβint.neg
  have hrC : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne_zero
  have hrat : -β = (((r : ℚ)⁻¹ : ℚ) : ℂ) := by
    apply (mul_left_cancel₀ hrC)
    rw [hrβ]
    norm_num [hr.ne_zero]
  obtain ⟨z, hz⟩ :=
    (hnegβint.mem_range_ratCast_iff).mp ⟨(r : ℚ)⁻¹, hrat.symm⟩
  have hrz : (r : ℤ) * z = 1 := by
    rw [← hz] at hrβ
    exact_mod_cast hrβ
  exact (Nat.prime_iff_prime_int.mp hr).not_dvd_one ⟨z, hrz.symm⟩

end ClassFun

end Burnside

end CFSG
