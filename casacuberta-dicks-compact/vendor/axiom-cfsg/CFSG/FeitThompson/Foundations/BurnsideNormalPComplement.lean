/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Foundations/BurnsideNormalPComplement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Foundations.CentralSylowFocalTrivial
import CFSG.FeitThompson.Foundations.FocalGeneratorSet
import CFSG.FeitThompson.Foundations.TrivialFocalNormalPComplement
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.Order.Setoid.Partition
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.GroupTheory.Focal

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup Pointwise

variable {G : Type*} [Group G] [Finite G] {p : ℕ} [Fact p.Prime] {P : Subgroup G}

theorem ker_transferFocal_isComplement'_of_normalizer_comm
    (hP : Nat.card P = p ^ (Nat.card G).factorization p)
    (hcomm : ∀ n ∈ normalizer (P : Set G), ∀ x ∈ P, n * x = x * n) :
    P.transferFocal.ker.IsComplement' P := by
  have h : (↑(Sylow.ofCard P hP) : Subgroup G).focalSubgroup = ⊥ := by
    rw [Sylow.coe_ofCard]; exact focalSubgroup_eq_bot_of_normalizer_comm hP hcomm
  have h2 := ker_transferFocal_isComplement' (Sylow.ofCard P hP) h
  rwa [Sylow.coe_ofCard] at h2

theorem index_ker_transferFocal_of_normalizer_comm
    (hP : Nat.card P = p ^ (Nat.card G).factorization p)
    (hcomm : ∀ n ∈ normalizer (P : Set G), ∀ x ∈ P, n * x = x * n) :
    P.transferFocal.ker.index = Nat.card P :=
  (ker_transferFocal_isComplement'_of_normalizer_comm hP hcomm).symm.index_eq_card

theorem coprime_card_ker_transferFocal_of_normalizer_comm
    (hP : Nat.card P = p ^ (Nat.card G).factorization p)
    (hcomm : ∀ n ∈ normalizer (P : Set G), ∀ x ∈ P, n * x = x * n) :
    Nat.Coprime (Nat.card P.transferFocal.ker) p := by
  have h : (↑(Sylow.ofCard P hP) : Subgroup G).focalSubgroup = ⊥ := by
    rw [Sylow.coe_ofCard]; exact focalSubgroup_eq_bot_of_normalizer_comm hP hcomm
  have h2 := coprime_card_ker_transferFocal (Sylow.ofCard P hP) h
  rwa [Sylow.coe_ofCard] at h2

theorem exists_normal_pComplement_of_normalizer_comm
    (hP : Nat.card P = p ^ (Nat.card G).factorization p)
    (hcomm : ∀ n ∈ normalizer (P : Set G), ∀ x ∈ P, n * x = x * n) :
    ∃ K : Subgroup G, K.Normal ∧ Nat.Coprime (Nat.card K) p ∧ K.index = Nat.card P ∧
      (K : Set G) * (P : Set G) = Set.univ ∧ K ⊓ P = ⊥ :=
  ⟨P.transferFocal.ker, inferInstance,
    coprime_card_ker_transferFocal_of_normalizer_comm hP hcomm,
    index_ker_transferFocal_of_normalizer_comm hP hcomm,
    (ker_transferFocal_isComplement'_of_normalizer_comm hP hcomm).mul_eq,
    disjoint_iff.mp (ker_transferFocal_isComplement'_of_normalizer_comm hP hcomm).disjoint⟩

theorem exists_normal_pComplement_of_conj_comm
    (hP : Nat.card P = p ^ (Nat.card G).factorization p)
    (hcomm : ∀ n : G, MulAut.conj n⁻¹ • P = P → ∀ x ∈ P, n * x = x * n) :
    ∃ K : Subgroup G, K.Normal ∧ Nat.Coprime (Nat.card K) p ∧ K.index = Nat.card P ∧
      (K : Set G) * (P : Set G) = Set.univ ∧ K ⊓ P = ⊥ :=
  exists_normal_pComplement_of_normalizer_comm hP fun n hn =>
    hcomm n (mem_normalizer_iff_conj_inv_smul_eq.mp hn)

theorem exists_normal_pComplement_sylow_of_normalizer_comm (P : Sylow p G)
    (hcomm : ∀ n ∈ normalizer ((P : Subgroup G) : Set G), ∀ x ∈ (P : Subgroup G), n * x = x * n) :
    ∃ K : Subgroup G, K.Normal ∧ Nat.Coprime (Nat.card K) p ∧
      K.index = Nat.card (P : Subgroup G) ∧
      (K : Set G) * ((P : Subgroup G) : Set G) = Set.univ ∧ K ⊓ (P : Subgroup G) = ⊥ :=
  exists_normal_pComplement_of_normalizer_comm P.card_eq_multiplicity hcomm

end CFSG.FeitThompson
