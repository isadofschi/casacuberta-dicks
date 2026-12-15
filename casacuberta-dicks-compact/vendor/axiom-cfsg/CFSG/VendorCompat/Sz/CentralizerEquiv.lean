/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, files
`CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominatorCentralizers.lean`,
`CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominatorCyclic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Adapted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): declarations copied into a
standalone module with fewer imports; some proof steps of `elementCentralizerEquiv` rewritten for
the current Mathlib form of `Subgroup.mem_centralizer_singleton_iff`.
-/
module

public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup

/-! VENDOR shim: `elementCentralizerEquiv` and `odd_element_full_centralizer_odd`, copied from
AxiomMath/CFSG 965a077
(`CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominatorCentralizers.lean`,
Apache-2.0), and `odd_commutative_subgroup_cyclic` (`…/LocalCriterionDenominatorCyclic.lean`).
They are the only declarations `LocalCriterionDenominatorSuzukiInvolutions` and
`LocalCriterionDenominatorSuzukiCommutant` use from those modules, whose imports (fixed-set,
invariant-normalizer and pair-hull machinery of the local criterion) add about 300 modules. -/

public section

namespace CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator

variable {G : Type*} [Group G]

-- VENDOR: proofs adapted (our `mem_centralizer_singleton_iff` states `Commute`).
@[expose] def elementCentralizerEquiv {F : Type*} [Group F] (e : G ≃* F) (x : G) :
    Subgroup.centralizer ({x} : Set G) ≃* Subgroup.centralizer ({e x} : Set F) where
  toFun y := ⟨e y.val, Subgroup.mem_centralizer_singleton_iff.mpr (show e y.val * e x = e x * e y.val by
    rw [← map_mul, ← map_mul, (Subgroup.mem_centralizer_singleton_iff.mp y.property).eq])⟩
  invFun y := ⟨e.symm y.val, Subgroup.mem_centralizer_singleton_iff.mpr
    (show e.symm y.val * x = x * e.symm y.val by
      apply e.injective
      rw [map_mul, map_mul, e.apply_symm_apply, (Subgroup.mem_centralizer_singleton_iff.mp y.property).eq])⟩
  left_inv y := by ext; simp
  right_inv y := by ext; simp
  map_mul' y z := Subtype.ext (map_mul e _ _)

section Finite

variable [Finite G]

theorem odd_element_full_centralizer_odd (x : G) (hx : x ≠ 1)
    (hodd : Odd (orderOf x))
    (hCtwo : ∀ t : G, orderOf t = 2 → IsPGroup 2 (Subgroup.centralizer ({t} : Set G))) :
    Odd (Nat.card (Subgroup.centralizer ({x} : Set G))) := by
  apply Nat.not_even_iff_odd.mp
  intro heven
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card'
    (G := Subgroup.centralizer ({x} : Set G)) 2 (even_iff_two_dvd.mp heven)
  have htG : orderOf (t : G) = 2 := (Subgroup.orderOf_coe t).trans ht
  let y : Subgroup.centralizer ({(t : G)} : Set G) :=
    ⟨x, Subgroup.mem_centralizer_singleton_iff.mpr
      (Subgroup.mem_centralizer_singleton_iff.mp t.property).symm⟩
  have hyodd : Odd (orderOf y) := (Subgroup.orderOf_coe y).symm ▸ hodd
  have hcop := (hCtwo t htG).orderOf_coprime hyodd.coprime_two_left y
  have hyorder : orderOf y = 1 := Nat.eq_one_of_dvd_coprimes hcop dvd_rfl dvd_rfl
  exact hx (congrArg Subtype.val (orderOf_eq_one_iff.mp hyorder))

open scoped IsMulCommutative in
theorem odd_commutative_subgroup_cyclic (W : Subgroup G)
    (hodd : Odd (Nat.card W)) (hcomm : IsMulCommutative W)
    (hSylow : ∀ (p : ℕ) [Fact p.Prime], p ≠ 2 → ∀ P : Sylow p G, IsCyclic P) :
    IsCyclic W := by
  let : IsMulCommutative W := hcomm
  let : IsZGroup W :=
    { isZGroup := by
        intro p hp P
        let : Fact p.Prime := ⟨hp⟩
        by_cases hp2 : p = 2
        · subst p
          have hPodd : Odd (Nat.card P) :=
            hodd.of_dvd_nat (P : Subgroup W).card_subgroup_dvd_card
          have hcard : Nat.card P = 1 :=
            P.isPGroup.card_eq_or_dvd.resolve_right hPodd.not_two_dvd_nat
          let : Subsingleton P := (Nat.card_eq_one_iff_unique.mp hcard).1
          exact isCyclic_of_subsingleton
        · let i : W →* G := W.subtype
          let Q : Subgroup G := (P : Subgroup W).map i
          have hQp : IsPGroup p Q := P.isPGroup.map i
          obtain ⟨R, hQR⟩ := hQp.exists_le_sylow
          let : IsCyclic R := hSylow p hp2 R
          let : IsCyclic Q := Subgroup.isCyclic_of_le hQR
          let e : P ≃* Q := Subgroup.equivMapOfInjective (P : Subgroup W) i W.subtype_injective
          exact isCyclic_of_injective e.toMonoidHom e.injective }
  infer_instance

end Finite

end CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator
