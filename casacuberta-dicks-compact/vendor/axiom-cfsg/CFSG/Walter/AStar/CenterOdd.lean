/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/AStar/CenterOdd.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Abelianization.commutator_subset_ker` → `commutator_le_ker` (Mathlib rename).
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).

import Mathlib.GroupTheory.Transfer
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.Walter.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

public section

namespace CFSG.Walter

open scoped IsMulCommutative

theorem odd_card_center_of_perfect {K : Type*} [Group K] [Finite K]
    (hperf : commutator K = ⊤) (hK : HasAbelianSylowTwo K) :
    Odd (Nat.card (Subgroup.center K)) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  by_contra heven
  rw [Nat.not_odd_iff_even, even_iff_two_dvd] at heven
  obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card' (G := Subgroup.center K) 2 heven
  set t : K := (z : K) with ht_def
  have ht : orderOf t = 2 := by rw [ht_def, Subgroup.orderOf_coe, hz]
  have hp : IsPGroup 2 (Subgroup.zpowers t) := by
    rw [IsPGroup.iff_card, Nat.card_zpowers, ht]
    exact ⟨1, by norm_num⟩
  obtain ⟨S, hS⟩ := hp.exists_le_sylow
  have := hK S
  have htS : t ∈ (S : Subgroup K) := hS (Subgroup.mem_zpowers t)
  have hcentral : ∀ (k : ℕ) (g₀ : K), g₀⁻¹ * t ^ k * g₀ = t ^ k := by
    intro k g₀
    have hmem : t ^ k ∈ Subgroup.center K := pow_mem z.2 k
    rw [mul_assoc, ← (Subgroup.mem_center_iff.mp hmem g₀), inv_mul_cancel_left]
  have hV := MonoidHom.transfer_eq_pow (MonoidHom.id (S : Subgroup K)) t
    (fun k g₀ _ => hcentral k g₀)
  have hker : t ∈ (MonoidHom.transfer (MonoidHom.id (S : Subgroup K))).ker := by
    have h := Group.Abelianization.commutator_le_ker
      (MonoidHom.transfer (MonoidHom.id (S : Subgroup K)))
    rw [hperf] at h
    exact h (Subgroup.mem_top t)
  rw [MonoidHom.mem_ker, hV, MonoidHom.id_apply] at hker
  have hpow : t ^ (S : Subgroup K).index = 1 := congrArg Subtype.val hker
  have hdvd : orderOf t ∣ (S : Subgroup K).index := orderOf_dvd_of_pow_eq_one hpow
  rw [ht] at hdvd
  exact S.not_dvd_index hdvd

end CFSG.Walter
