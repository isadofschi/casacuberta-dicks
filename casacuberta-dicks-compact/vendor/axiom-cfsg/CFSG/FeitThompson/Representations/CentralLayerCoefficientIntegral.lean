/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/CentralLayerCoefficientIntegral.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.CoreDetectingNormalInducedFamily
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Representations.CentralLayerCharacterRegularDifference
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.ConstantCharacterCentralSectionCongruence
public import CFSG.FeitThompson.Representations.ExteriorImageProportionalCentralCoefficients
public import CFSG.FeitThompson.Representations.FreeCentralSectionTISylowRestriction
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.QuotientIrreducibleCharsDegreeSum
public import CFSG.FeitThompson.Representations.TINormalCentralSectionGeometry
public import CFSG.FeitThompson.Representations.UnitInnerProductSignedPair
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup

variable {G : Type*} [Group G]

namespace IsTINormalCentralSection

variable {p : ℕ} {P : Sylow p G} {L Z : Subgroup G} {h : ℕ}

theorem exists_int_dvd_sub_of_mem_signedIrr [Finite G]
    (hs : IsTINormalCentralSection p P L Z h) {ψ : G → ℂ} (hψ : ψ ∈ signedIrr G) {c : ℂ}
    (hc : ∀ z ∈ Z, z ≠ 1 → ψ z = c) :
    ∃ a b : ℤ, c = a ∧ ψ 1 = b ∧ (Nat.card (P : Subgroup G) : ℤ) ∣ b - a := by
  rcases mem_signedIrr.1 hψ with hIrr | hIrr
  · exact hs.exists_int_dvd_sub hIrr hc
  · obtain ⟨a, b, ha, hb, hdvd⟩ := hs.exists_int_dvd_sub_neg hIrr (c := c)
      (fun z hz hz1 => by simpa using hc z hz hz1)
    exact ⟨a, b, ha, by simpa using hb, hdvd⟩

end IsTINormalCentralSection

namespace IsFreeCentralSection

variable {p a : ℕ} {L P E Z : Subgroup G} (h : IsFreeCentralSection p a L P E Z)

include h

theorem isTINormalCentralSection [Finite G] :
    IsTINormalCentralSection p h.sylow L Z (Nat.card P) where
  prime := h.prime
  sylow_ne_bot := by rw [h.coe_sylow]; exact h.P_ne_bot
  normalizer_eq := by rw [h.coe_sylow]; exact h.normalizer_eq
  odd_natCard := h.odd_natCard_L
  ti := by simpa only [h.coe_sylow] using h.inter_conj_eq_empty
  Z_ne_bot := h.Z_ne_bot
  Z_le_center := by rw [h.coe_sylow]; exact h.Z_le_center
  le_normalizer_Z := h.le_normalizer_Z
  natCard_centralizer_inf_eq := fun _ hz hz1 => by rw [h.inf_centralizer_eq_P hz hz1]

variable [Fintype G] [Fintype ↥L] [(P.subgroupOf L).Normal] [(Z.subgroupOf L).Normal]

theorem exists_int_resClassFun_eq_add_zsmul
    (ν : Submodule.span ℤ (indFamDetect (P.subgroupOf L)
      ((Z.subgroupOf L).subgroupOf (P.subgroupOf L))) →+ virtualChars G)
    (hν : ∀ f : charSpanZero (indFamDetect (P.subgroupOf L)
        ((Z.subgroupOf L).subgroupOf (P.subgroupOf L))),
      (ν (Submodule.inclusion (charSpanZero_le _) f) : G → ℂ) = indClassFun L (f : ↥L → ℂ))
    {ψ : G → ℂ} (hψ : ψ ∈ signedIrr G)
    (horth : ∀ ξ, ∀ hξ : ξ ∈ indFamDetect (P.subgroupOf L)
        ((Z.subgroupOf L).subgroupOf (P.subgroupOf L)),
      cfInner ψ (ν ⟨ξ, Submodule.subset_span hξ⟩ : G → ℂ) = 0) :
    ∃ lam : ℤ, ∃ Ξ ∈ Submodule.span ℤ (irrTrivialOn (Z.subgroupOf L)),
      resClassFun L ψ = Ξ + (lam : ℂ) • centralLayerWeightedChar (P.subgroupOf L)
            ((Z.subgroupOf L).subgroupOf (P.subgroupOf L)) (Nat.card E : ℂ) ∧
        ∀ z : ↥L, (z : G) ∈ Z → z ≠ 1 →
          ψ (1 : G) - ψ (z : G) = (lam : ℂ) * (Nat.card P : ℂ) := by
  obtain ⟨lam, Ξ, hΞ, hdec, hval⟩ :=
    h.exists_resClassFun_eq_add_smul_centralLayerWeightedChar ν hν hψ horth
  set c : ℂ := ψ 1 - (lam : ℂ) * (Nat.card P : ℂ) with hcdef
  have hc : ∀ z ∈ Z, z ≠ 1 → ψ z = c := by
    intro z hz hz1
    have hz' := hval ⟨z, h.Z_le hz⟩ hz (by simpa using hz1)
    rw [hcdef]
    linear_combination -hz'
  obtain ⟨A₀, B₀, hA₀, hB₀, hdvd⟩ :=
    h.isTINormalCentralSection.exists_int_dvd_sub_of_mem_signedIrr hψ hc
  obtain ⟨k, hk⟩ := hdvd
  have hPne : ((Nat.card P : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Nat.card_pos.ne'
  rw [show Nat.card ((h.sylow : Subgroup G)) = Nat.card P by rw [h.coe_sylow]] at hk
  have hkC : (B₀ : ℂ) - (A₀ : ℂ) = (Nat.card P : ℂ) * (k : ℂ) := by
    have hcast := congrArg (fun n : ℤ => (n : ℂ)) hk
    push_cast at hcast
    linear_combination hcast
  have hlamC : (lam : ℂ) = (k : ℂ) := by
    have h1 : (B₀ : ℂ) - (A₀ : ℂ) = (lam : ℂ) * (Nat.card P : ℂ) := by
      rw [← hB₀, ← hA₀, hcdef]; ring
    exact mul_right_cancel₀ hPne (by linear_combination h1.symm.trans hkC)
  exact ⟨k, Ξ, hΞ, by rw [hdec, hlamC], fun z hz hz1 => by rw [hval z hz hz1, hlamC]⟩

theorem exists_int_resClassFun_eq_add_zsmul_of_isCoherentWith
    (τ : charSpanZero (indFamDetect (P.subgroupOf L)
      ((Z.subgroupOf L).subgroupOf (P.subgroupOf L))) →+ virtualChars G)
    (hτ : ∀ f, (τ f : G → ℂ) = indClassFun L (f : ↥L → ℂ))
    (ν : Submodule.span ℤ (indFamDetect (P.subgroupOf L)
      ((Z.subgroupOf L).subgroupOf (P.subgroupOf L))) →+ virtualChars G)
    (hcoh : IsCoherentWith (indFamDetect (P.subgroupOf L)
      ((Z.subgroupOf L).subgroupOf (P.subgroupOf L))) τ ν)
    {ψ : G → ℂ} (hψ : ψ ∈ signedIrr G)
    (horth : ∀ ξ, ∀ hξ : ξ ∈ indFamDetect (P.subgroupOf L)
        ((Z.subgroupOf L).subgroupOf (P.subgroupOf L)),
      cfInner ψ (ν ⟨ξ, Submodule.subset_span hξ⟩ : G → ℂ) = 0) :
    ∃ lam : ℤ, ∃ Ξ ∈ Submodule.span ℤ (irrTrivialOn (Z.subgroupOf L)),
      resClassFun L ψ = Ξ + (lam : ℂ) • centralLayerWeightedChar (P.subgroupOf L)
            ((Z.subgroupOf L).subgroupOf (P.subgroupOf L)) (Nat.card E : ℂ) ∧
        ∀ z : ↥L, (z : G) ∈ Z → z ≠ 1 →
          ψ (1 : G) - ψ (z : G) = (lam : ℂ) * (Nat.card P : ℂ) :=
  h.exists_int_resClassFun_eq_add_zsmul ν
    (fun f => by rw [hcoh.eq_on_zero f, hτ f]) hψ horth

end IsFreeCentralSection

end CFSG.FeitThompson
