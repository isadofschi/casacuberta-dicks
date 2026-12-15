/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GH74/Generic/S1/Exo/Q3SingleSz8.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.LieType.Ree.SuzukiLocalData
public import CFSG.LieType.Ree.SuzukiOrder
public import CFSG.LieType.Ree.SuzukiUnipotentStructure
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification


public section

namespace CFSG.GH74.Generic.S1.Exo

open CFSG CFSG.Blueprint Subgroup
open CFSG.LieType.Ree

section SylowU

variable {a : ℕ} {K : Type} [Field K] [Finite K]

theorem card_suzukiU_eq' (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    Nat.card (suzukiU a K) = 2 ^ (Nat.card (suzukiGroup a K)).factorization 2 := by
  rw [(suzuki_unipotent_structure hK).2.1, suzuki_order hK]
  set q := 2 ^ (2 * a + 1) with hq
  have h2 : 2 ≤ q := by
    rw [hq]
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (2 * a + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hq2 : 2 ∣ q := dvd_pow_self 2 (by omega)
  have hq0 : q ^ 2 ≠ 0 := by positivity
  have hq1 : q - 1 ≠ 0 := by omega
  have hodd1 : ¬ 2 ∣ q - 1 := by
    have h : ∀ m : ℕ, 2 ∣ m → 2 ≤ m → ¬ 2 ∣ m - 1 := by omega
    exact h q hq2 h2
  have hodd2 : ¬ 2 ∣ q ^ 2 + 1 := by
    have h : ∀ m : ℕ, 2 ∣ m → ¬ 2 ∣ m + 1 := by omega
    exact h _ (dvd_pow hq2 two_ne_zero)
  rw [Nat.factorization_mul (mul_ne_zero hq0 hq1) (by positivity), Nat.factorization_mul hq0 hq1,
    Finsupp.add_apply, Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hodd1,
    Nat.factorization_eq_zero_of_not_dvd hodd2, add_zero, add_zero, hq, ← pow_mul,
    Nat.factorization_pow, Finsupp.smul_apply, Nat.Prime.factorization_self Nat.prime_two,
    smul_eq_mul, mul_one, mul_comm]


theorem exists_conj_mem_suzukiU (hK : Nat.card K = 2 ^ (2 * a + 1))
    {Q : Type} [Group Q] [Finite Q] (hQ : IsPGroup 2 Q) (ψ : Q →* suzukiGroup a K) :
    ∃ g : suzukiGroup a K, ∀ x : Q, g⁻¹ * ψ x * g ∈ suzukiU a K := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let U' : Sylow 2 (suzukiGroup a K) := Sylow.ofCard (suzukiU a K) (card_suzukiU_eq' hK)
  have hrange : IsPGroup 2 ψ.range := by
    rintro ⟨_, ⟨x, rfl⟩⟩
    obtain ⟨n, hn⟩ := hQ x
    exact ⟨n, Subtype.ext (by simp [← map_pow, hn])⟩
  obtain ⟨P, hP⟩ := hrange.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (suzukiGroup a K) U' P
  refine ⟨g, fun x => ?_⟩
  have hx : ψ x ∈ (P : Subgroup (suzukiGroup a K)) := hP ⟨x, rfl⟩
  rw [← hg] at hx
  change ψ x ∈ ((g • U' : Sylow 2 (suzukiGroup a K)) : Subgroup (suzukiGroup a K)) at hx
  rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem] at hx
  have h2 : g⁻¹ * ψ x * g ∈ (U' : Subgroup (suzukiGroup a K)) := by
    simpa [MulAut.smul_def, MulAut.conj_apply, mul_assoc] using hx
  exact h2

end SylowU

end CFSG.GH74.Generic.S1.Exo
