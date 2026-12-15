/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/DadeAveragingOrthogonalProjection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeAveragingMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.DadeAveragingClassFunction
public import CFSG.FeitThompson.Representations.DadeAveragingLeftInverse
public import CFSG.FeitThompson.Representations.DadeMapPreservesInnerProduct
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.DadeReciprocityAveraging
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open ComplexConjugate ComplexOrder

variable {G : Type*} [Group G] {L : Subgroup G} {A : Set G} {H : G → Subgroup G}

theorem cfInner_self_nonneg {α : Type*} [Fintype α] (f : α → ℂ) : 0 ≤ cfInner f f := by
  rw [cfInner_self_eq_sum_normSq]
  have h : ((Nat.card α : ℂ))⁻¹ * ((∑ x, Complex.normSq (f x) : ℝ) : ℂ)
      = (((Nat.card α : ℝ)⁻¹ * ∑ x, Complex.normSq (f x) : ℝ) : ℂ) := by push_cast; ring
  rw [h, Complex.zero_le_real]
  exact mul_nonneg (by positivity) (Finset.sum_nonneg fun x _ => Complex.normSq_nonneg _)

theorem cfInner_self_eq_add_of_cfInner_sub_eq_zero {α : Type*} [Fintype α] {u v : α → ℂ}
    (h : cfInner u (v - u) = 0) : cfInner v v = cfInner u u + cfInner (v - u) (v - u) := by
  have h1 : cfInner u v = cfInner u u := by
    rw [cfInner_sub_right] at h; linear_combination h
  have h2 : cfInner v u = cfInner u u := by
    rw [← conj_cfInner, h1, conj_cfInner]
  rw [cfInner_sub_left, cfInner_sub_right, cfInner_sub_right, h1, h2]
  ring

section

variable [Fintype G]

theorem dadeAverage_restrict_mem_dadeDomain (hD : IsDadeData L A H) {χ : G → ℂ}
    (hχ : χ ∈ classFun G) :
    (fun y : ↥L => dadeAverage A H χ (y : G)) ∈ dadeDomain L A :=
  mem_dadeDomain.2 ⟨dadeAverage_restrict_mem_classFun hD hχ,
    fun _ hx => dadeAverage_eq_zero_of_notMem hx⟩

noncomputable def dadeAverageToDomain (hD : IsDadeData L A H) :
    classFun G →ₗ[ℂ] dadeDomain L A where
  toFun χ := ⟨fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G),
    dadeAverage_restrict_mem_dadeDomain hD χ.2⟩
  map_add' χ ψ := by
    refine Subtype.ext (funext fun y => ?_)
    simp [dadeAverage_add]
  map_smul' c χ := by
    refine Subtype.ext (funext fun y => ?_)
    simp [dadeAverage_smul]

@[simp]
theorem dadeAverageToDomain_coe (hD : IsDadeData L A H) (χ : classFun G) :
    ((dadeAverageToDomain hD χ : dadeDomain L A) : ↥L → ℂ)
      = fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G) := (rfl)

noncomputable def dadeProjection (hD : IsDadeData L A H) : classFun G →ₗ[ℂ] classFun G :=
  (dadeMap hD).comp (dadeAverageToDomain hD)

theorem dadeProjection_apply (hD : IsDadeData L A H) (χ : classFun G) :
    dadeProjection hD χ = dadeMap hD (dadeAverageToDomain hD χ) := (rfl)

theorem dadeProjection_mem_range (hD : IsDadeData L A H) (χ : classFun G) :
    dadeProjection hD χ ∈ LinearMap.range (dadeMap hD) := ⟨_, rfl⟩

theorem dadeAverageToDomain_dadeProjection (hD : IsDadeData L A H) (χ : classFun G) :
    dadeAverageToDomain hD (dadeProjection hD χ) = dadeAverageToDomain hD χ := by
  refine Subtype.ext (funext fun y => ?_)
  simpa [dadeProjection_apply] using dadeAverage_dadeMap_apply hD (dadeAverageToDomain hD χ) y

theorem dadeProjection_idem (hD : IsDadeData L A H) (χ : classFun G) :
    dadeProjection hD (dadeProjection hD χ) = dadeProjection hD χ := by
  rw [dadeProjection_apply, dadeAverageToDomain_dadeProjection, dadeProjection_apply]

theorem cfInner_dadeMap_sub_dadeProjection (hD : IsDadeData L A H) (χ : classFun G)
    (f : dadeDomain L A) :
    cfInner ((dadeMap hD f : classFun G) : G → ℂ)
      ((χ : G → ℂ) - ((dadeProjection hD χ : classFun G) : G → ℂ)) = 0 := by
  have : Fintype ↥L := Fintype.ofFinite ↥L
  rw [cfInner_sub_right, cfInner_dadeMap_eq_cfInner_dadeAverage hD f χ.2, dadeProjection_apply,
    cfInner_dadeMap hD f (dadeAverageToDomain hD χ), dadeAverageToDomain_coe, sub_self]

theorem cfInner_eq_zero_of_mem_range_dadeMap (hD : IsDadeData L A H) (χ : classFun G)
    {ψ : classFun G} (hψ : ψ ∈ LinearMap.range (dadeMap hD)) :
    cfInner ((ψ : classFun G) : G → ℂ)
      ((χ : G → ℂ) - ((dadeProjection hD χ : classFun G) : G → ℂ)) = 0 := by
  obtain ⟨f, rfl⟩ := hψ
  exact cfInner_dadeMap_sub_dadeProjection hD χ f

section

variable [Fintype ↥L]

theorem cfInner_self_dadeProjection (hD : IsDadeData L A H) (χ : classFun G) :
    cfInner ((dadeProjection hD χ : classFun G) : G → ℂ)
        ((dadeProjection hD χ : classFun G) : G → ℂ)
      = cfInner (fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G))
        (fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G)) := by
  rw [dadeProjection_apply, cfInner_self_dadeMap hD (dadeAverageToDomain hD χ),
    dadeAverageToDomain_coe]

theorem cfInner_self_eq_add_cfInner_self_sub_dadeProjection (hD : IsDadeData L A H)
    (χ : classFun G) :
    cfInner (χ : G → ℂ) (χ : G → ℂ)
      = cfInner (fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G))
          (fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G))
        + cfInner ((χ : G → ℂ) - ((dadeProjection hD χ : classFun G) : G → ℂ))
          ((χ : G → ℂ) - ((dadeProjection hD χ : classFun G) : G → ℂ)) := by
  rw [← cfInner_self_dadeProjection hD χ]
  exact cfInner_self_eq_add_of_cfInner_sub_eq_zero
    (cfInner_dadeMap_sub_dadeProjection hD χ (dadeAverageToDomain hD χ))

theorem cfInner_self_dadeAverage_le (hD : IsDadeData L A H) (χ : classFun G) :
    cfInner (fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G))
        (fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G))
      ≤ cfInner (χ : G → ℂ) (χ : G → ℂ) := by
  rw [cfInner_self_eq_add_cfInner_self_sub_dadeProjection hD χ]
  exact le_add_of_nonneg_right (cfInner_self_nonneg _)

theorem cfInner_self_dadeAverage_eq_iff (hD : IsDadeData L A H) (χ : classFun G) :
    cfInner (fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G))
        (fun y : ↥L => dadeAverage A H (χ : G → ℂ) (y : G))
      = cfInner (χ : G → ℂ) (χ : G → ℂ) ↔ χ = dadeProjection hD χ := by
  rw [cfInner_self_eq_add_cfInner_self_sub_dadeProjection hD χ, eq_comm, add_eq_left,
    cfInner_self_eq_zero, sub_eq_zero, Subtype.ext_iff]

end

end

end CFSG.FeitThompson
