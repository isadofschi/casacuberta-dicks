/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/DadeReciprocityCoefficientEquality.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeAveragingMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.DadeSupportExtension
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.DadeAveragingClassFunction
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.DadeReciprocityAveraging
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

open ComplexConjugate

variable {G : Type*} [Group G] {L : Subgroup G} {A : Set G} {R : G → Subgroup G}
  {N : Subgroup ↥L}

section Domain

variable [Fintype ↥L] [N.Normal]

theorem indClassFun_sub_mem_dadeDomain
    (hNA : ∀ x : ↥L, x ∈ N → x ≠ 1 → (x : G) ∈ A) {θ θ' : ↥N → ℂ} (hdeg : θ 1 = θ' 1) :
    indClassFun N θ - indClassFun N θ' ∈ dadeDomain L A := by
  refine mem_dadeDomain.2 ⟨mem_classFun.2 fun x y hxy => ?_, fun x hx => ?_⟩
  · obtain ⟨c, rfl⟩ := isConj_iff.1 hxy
    simp only [Pi.sub_apply, indClassFun_conj]
  · by_cases hxN : x ∈ N
    · have hx1 : x = 1 := by
        by_contra h
        exact hx (hNA x hxN h)
      subst hx1
      simp only [Pi.sub_apply, indClassFun_one, hdeg, sub_self]
    · simp only [Pi.sub_apply, indClassFun_eq_zero_of_notMem N _ hxN, sub_self]

end Domain

section Bridge

variable [Finite G] [Fintype ↥L] [N.Normal]

theorem dadeMap_indClassFun_sub_coe (hD : IsDadeData L A R)
    (hNA : ∀ x : ↥L, x ∈ N → x ≠ 1 → (x : G) ∈ A) {θ θ' : ↥N → ℂ} (hdeg : θ 1 = θ' 1) :
    ((dadeMap hD ⟨indClassFun N θ - indClassFun N θ',
        indClassFun_sub_mem_dadeDomain hNA hdeg⟩ : classFun G) : G → ℂ)
      = dadeSupportExtension A R (extendByZero L (indClassFun N θ - indClassFun N θ')) :=
  dadeMap_apply_coe hD _

end Bridge

section Main

variable [Fintype G]

theorem dadeAverage_res_mem_classFun (hD : IsDadeData L A R) {Ψ : G → ℂ} (hΨ : Ψ ∈ classFun G) :
    resClassFun N (fun y : ↥L => dadeAverage A R Ψ (y : G)) ∈ classFun ↥N :=
  resClassFun_mem_classFun N (dadeAverage_restrict_mem_classFun hD hΨ)

variable [Fintype ↥L] [Fintype ↥N] [N.Normal]

theorem cfInner_dadeAverage_res_eq_of_cfInner_dadeMap_eq_zero
    (hD : IsDadeData L A R) (hNA : ∀ x : ↥L, x ∈ N → x ≠ 1 → (x : G) ∈ A)
    {Ψ : G → ℂ} (hΨ : Ψ ∈ classFun G)
    (hortho : ∀ θ ∈ Irr ↥N, ∀ θ' ∈ Irr ↥N, θ ≠ 1 → θ' ≠ 1 → ∀ hdeg : θ 1 = θ' 1,
      cfInner Ψ ((dadeMap hD ⟨indClassFun N θ - indClassFun N θ',
        indClassFun_sub_mem_dadeDomain hNA hdeg⟩ : classFun G) : G → ℂ) = 0)
    {lam mu : ↥N → ℂ} (hlam : lam ∈ Irr ↥N) (hmu : mu ∈ Irr ↥N)
    (hlam1 : lam ≠ 1) (hmu1 : mu ≠ 1) (hdeg : lam 1 = mu 1) :
    cfInner (resClassFun N (fun y : ↥L => dadeAverage A R Ψ (y : G))) lam
      = cfInner (resClassFun N (fun y : ↥L => dadeAverage A R Ψ (y : G))) mu := by
  have hρ : (fun y : ↥L => dadeAverage A R Ψ (y : G)) ∈ classFun ↥L :=
    dadeAverage_restrict_mem_classFun hD hΨ
  have hzero : cfInner (indClassFun N lam - indClassFun N mu)
      (fun y : ↥L => dadeAverage A R Ψ (y : G)) = 0 := by
    rw [← cfInner_dadeMap_eq_cfInner_dadeAverage hD
      ⟨indClassFun N lam - indClassFun N mu, indClassFun_sub_mem_dadeDomain hNA hdeg⟩ hΨ,
      ← conj_cfInner, hortho lam hlam mu hmu hlam1 hmu1 hdeg, map_zero]
  rw [cfInner_sub_left, cfInner_indClassFun N lam hρ, cfInner_indClassFun N mu hρ,
    sub_eq_zero] at hzero
  rw [← conj_cfInner lam _, ← conj_cfInner mu _, hzero]

end Main

end CFSG.FeitThompson
