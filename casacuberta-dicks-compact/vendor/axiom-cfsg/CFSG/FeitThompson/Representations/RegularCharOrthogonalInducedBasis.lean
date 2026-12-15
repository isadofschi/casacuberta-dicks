/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/RegularCharOrthogonalInducedBasis.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.ConjugacyClassSumScalar
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
import CFSG.FeitThompson.Representations.NormalInducedCharactersOrthogonal
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
import CFSG.FeitThompson.Representations.RegularCharacterDegreeSquareSum
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Nat.Totient
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Rank
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open NormalInducedSupportBasis

variable {L : Type*} [Group L]

theorem leftRegular_character_mem_classFun :
    (Representation.leftRegular ℂ L).character ∈ classFun L :=
  mem_classFun.2 fun _ _ h => (char_eq_of_isConj _ h).symm

theorem leftRegular_character_mem_classFunSupportedOn [Finite L] (H : Subgroup L) :
    (Representation.leftRegular ℂ L).character ∈ classFunSupportedOn H :=
  mem_classFunSupportedOn.2 ⟨leftRegular_character_mem_classFun, fun _ hl =>
    leftRegular_character_of_ne_one fun h => hl (h ▸ H.one_mem)⟩

variable [Fintype L]

theorem cfInner_leftRegular_character_of_mem_indFam (H : Subgroup L) {ξ : L → ℂ}
    (hξ : ξ ∈ indFam H (Irr H)) :
    cfInner (Representation.leftRegular ℂ L).character ξ = ξ 1 := by
  obtain ⟨d, -, -, hd⟩ := NormalInducedFamily.exists_apply_one_eq_of_mem_indFam H hξ
  rw [cfInner_leftRegular_character, hd, Complex.conj_natCast]

theorem leftRegular_character_eq_sum_indFam (H : Subgroup L) [H.Normal]
    [Fintype (indFam H (Irr H))] :
    (Representation.leftRegular ℂ L).character
      = ∑ ξ : indFam H (Irr H),
        ((ξ : L → ℂ) 1 / cfInner (ξ : L → ℂ) (ξ : L → ℂ)) • (ξ : L → ℂ) := by
  refine (coe_eq_sum_cfInner_div_smul H
    ⟨_, leftRegular_character_mem_classFunSupportedOn (L := L) H⟩).trans
    (Finset.sum_congr rfl fun ξ _ => ?_)
  rw [cfInner_leftRegular_character_of_mem_indFam H ξ.2]

theorem eq_sum_indFam_of_apply_one_of_apply_ne_one (H : Subgroup L) [H.Normal]
    [Fintype (indFam H (Irr H))] {r : L → ℂ} (h1 : r 1 = (Nat.card L : ℂ))
    (h0 : ∀ l : L, l ≠ 1 → r l = 0) :
    r = ∑ ξ : indFam H (Irr H),
      ((ξ : L → ℂ) 1 / cfInner (ξ : L → ℂ) (ξ : L → ℂ)) • (ξ : L → ℂ) := by
  have hr : r = (Representation.leftRegular ℂ L).character := by
    funext l
    by_cases hl : l = 1
    · rw [hl, h1, leftRegular_character_one]
    · rw [h0 l hl, leftRegular_character_of_ne_one hl]
  rw [hr, leftRegular_character_eq_sum_indFam H]

theorem exists_leftRegular_character_eq_sum_indFam (H : Subgroup L) [H.Normal]
    [Fintype (indFam H (Irr H))] :
    ∃ n : indFam H (Irr H) → ℕ, (∀ ξ, 0 < n ξ) ∧
      (∀ ξ : indFam H (Irr H), cfInner (ξ : L → ℂ) (ξ : L → ℂ) = (n ξ : ℂ)) ∧
      (Representation.leftRegular ℂ L).character
        = ∑ ξ : indFam H (Irr H), ((ξ : L → ℂ) 1 / (n ξ : ℂ)) • (ξ : L → ℂ) := by
  choose n hn hne using fun ξ : indFam H (Irr H) =>
    exists_cfInner_self_eq_of_mem_indFam H ξ.2
  refine ⟨n, hn, hne, (leftRegular_character_eq_sum_indFam H).trans
    (Finset.sum_congr rfl fun ξ _ => by rw [hne ξ])⟩

end CFSG.FeitThompson
