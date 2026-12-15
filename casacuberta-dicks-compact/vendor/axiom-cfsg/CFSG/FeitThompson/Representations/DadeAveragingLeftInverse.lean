/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/DadeAveragingLeftInverse.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.DadeAveragingMap
public import CFSG.FeitThompson.Definitions.DadeCosetPacket
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.DadeAveragingClassFunction
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Sylow
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {G : Type*} [Group G] {L : Subgroup G} {A : Set G} {H : G → Subgroup G}

section

variable [Fintype G]

theorem dadeAverage_dadeMap (hD : IsDadeData L A H) (f : dadeDomain L A) :
    dadeAverage A H ((dadeMap hD f : classFun G) : G → ℂ)
      = extendByZero L (f : ↥L → ℂ) := by
  funext x
  by_cases hx : x ∈ A
  ·
    refine dadeAverage_apply_of_eq_on hx fun u hu => ?_
    rw [dadeMap_apply_of_mem_dadeSupport hD f hx
      (dadeCoset_subset_dadeSupport H x (mul_mem_dadeCoset hu)),
      extendByZero_of_mem _ (hD.mem_of_mem hx)]
  · rw [dadeAverage_eq_zero_of_notMem hx]
    by_cases hxL : x ∈ L
    · rw [extendByZero_of_mem _ hxL, dadeDomain.apply_eq_zero f.2 hx]
    · rw [extendByZero_of_notMem L _ hxL]

theorem dadeAverage_dadeMap_apply (hD : IsDadeData L A H) (f : dadeDomain L A) (y : ↥L) :
    dadeAverage A H ((dadeMap hD f : classFun G) : G → ℂ) (y : G) = (f : ↥L → ℂ) y := by
  rw [dadeAverage_dadeMap hD f, extendByZero_apply_coe]

theorem dadeAverageCF_comp_dadeMap (hD : IsDadeData L A H) :
    (dadeAverageCF hD).comp (dadeMap hD) = Submodule.inclusion (dadeDomain_le_classFun L A) := by
  refine LinearMap.ext fun f => Subtype.ext ?_
  funext y
  simp only [LinearMap.comp_apply, dadeAverageCF_apply, Submodule.inclusion_apply]
  exact dadeAverage_dadeMap_apply hD f y

end

theorem dadeMap_injective [Finite G] (hD : IsDadeData L A H) :
    Function.Injective (dadeMap hD) := by
  have : Fintype G := Fintype.ofFinite G
  intro f g hfg
  refine Submodule.inclusion_injective (dadeDomain_le_classFun L A) ?_
  rw [← dadeAverageCF_comp_dadeMap hD, LinearMap.comp_apply, LinearMap.comp_apply, hfg]

end CFSG.FeitThompson
