/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/SolvableGroupNonprincipalLinearCharacter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).

public import Mathlib.GroupTheory.Solvable
import CFSG.FeitThompson.Foundations.DerivedSubgroupCharacteristic
import CFSG.FeitThompson.Foundations.SolvablePerfectTrivial
import CFSG.FeitThompson.Representations.AbelianGroupIrreducibleCharacters
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.LinearCharactersSeparateElements
import CFSG.FeitThompson.Representations.QuotientIrreducibleCharsDegreeSum
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.ConjFinite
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Rank
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable (H : Type*) [Group H]

theorem commutator_ne_top_of_isSolvable [Group.IsSolvable H] [Nontrivial H] :
    _root_.commutator H ≠ ⊤ := fun h =>
  not_subsingleton H (subsingleton_of_isSolvable_of_commutator_eq_top H h)

theorem isMulCommutative_abelianization : IsMulCommutative (Group.Abelianization H) :=
  isMulCommutative_quotient_commutator H

theorem nontrivial_abelianization_of_isSolvable [Group.IsSolvable H] [Nontrivial H] :
    Nontrivial (Group.Abelianization H) :=
  QuotientGroup.nontrivial_iff.2 (commutator_ne_top_of_isSolvable H)

theorem abelianization_of_surjective :
    Function.Surjective (Group.Abelianization.of : H →* Group.Abelianization H) := by
  intro q
  induction q using Quot.ind with
  | _ g => exact ⟨g, Group.Abelianization.mk_eq_of g⟩

theorem finite_abelianization [Finite H] : Finite (Group.Abelianization H) :=
  Finite.of_surjective _ (abelianization_of_surjective H)

theorem exists_mem_Irr_apply_one_eq_one_and_ne_one
    [Finite H] [Group.IsSolvable H] [Nontrivial H] :
    ∃ χ ∈ Irr H, χ 1 = 1 ∧ χ ≠ 1 := by
  have := nontrivial_abelianization_of_isSolvable H
  have := finite_abelianization H
  obtain ⟨q, hq⟩ := exists_ne (1 : Group.Abelianization H)
  obtain ⟨χ, hχ, hne⟩ := exists_mem_Irr_apply_ne_one (A := Group.Abelianization H) hq
  refine ⟨χ ∘ (Group.Abelianization.of : H →* Group.Abelianization H),
    irrTrivialOn_subset_Irr (mem_irrTrivialOn_comp_mk (N := _root_.commutator H) hχ), ?_, ?_⟩
  · rw [show (χ ∘ (Group.Abelianization.of : H →* Group.Abelianization H)) 1 = χ 1 from rfl,
      Irr.apply_one_eq_one hχ]
  · intro h
    obtain ⟨g, rfl⟩ := abelianization_of_surjective H q
    exact hne (by simpa using congrFun h g)

theorem exists_monoidHom_units_ne_one_of_isSolvable
    [Finite H] [Group.IsSolvable H] [Nontrivial H] :
    ∃ ψ : H →* ℂˣ, (fun g => (ψ g : ℂ)) ∈ Irr H ∧ ψ ≠ 1 := by
  have := nontrivial_abelianization_of_isSolvable H
  have := finite_abelianization H
  obtain ⟨q, hq⟩ := exists_ne (1 : Group.Abelianization H)
  obtain ⟨χ, hχ, hne⟩ := exists_mem_Irr_apply_ne_one (A := Group.Abelianization H) hq
  obtain ⟨ψ, rfl⟩ := exists_linearCharFun_eq_of_mem_Irr hχ
  refine ⟨ψ.comp (Group.Abelianization.of : H →* Group.Abelianization H), ?_, ?_⟩
  · have h : (fun g => ((ψ.comp (Group.Abelianization.of : H →* Group.Abelianization H)) g : ℂ))
        = linearCharFun ψ ∘ (Group.Abelianization.of : H →* Group.Abelianization H) := by
      funext g; simp
    rw [h]
    exact irrTrivialOn_subset_Irr (mem_irrTrivialOn_comp_mk (N := _root_.commutator H) hχ)
  · intro h
    obtain ⟨g, rfl⟩ := abelianization_of_surjective H q
    have hg := congrArg (fun f : H →* ℂˣ => (f g : ℂ)) h
    simp only [MonoidHom.coe_comp, Function.comp_apply, MonoidHom.one_apply, Units.val_one] at hg
    exact hne (by simpa using hg)

end CFSG.FeitThompson
