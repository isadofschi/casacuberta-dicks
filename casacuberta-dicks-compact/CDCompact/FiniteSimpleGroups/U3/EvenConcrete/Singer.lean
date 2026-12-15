/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.SingerForm
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Subfield
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M4
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Explicit

/-!
# The Singer normalizer `M5 = (q² − q + 1)/d : 3` of `U₃(2^k)`

`L = GaloisField 2 (6k) ⊃ K` (via `fixF L (2k) ≅ K`) is a hermitian `K`-space of dimension `3`
(`SingerForm.lean`). The multiplications by `μ_{q²−q+1}(L)` give a cyclic subgroup `S` of `SUJ K 2 k`
of order `q² − q + 1` containing the centre, and the Frobenius `x ↦ x^{q²}` twisted by `m_β`
(`N(β) = det(φ)⁻¹`) gives `c` with `c s c⁻¹ = s^{q²}`, `c³ ∈ Z`, `c ∉ S` (`exists_singer`).
`M5CE = S Z/Z`, `M5E = ⟨S, c⟩ Z/Z`, with all `U3EvenStd` clauses about them.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hF hk in
/-- The Singer data in `SUJ K 2 k`. -/
theorem exists_singer :
    ∃ (S : Subgroup (SUJ K 2 k)) (c : SUJ K 2 k), IsCyclic S ∧ Nat.card S = nS k ∧
      Subgroup.center (SUJ K 2 k) ≤ S ∧ (∀ s ∈ S, c * s * c⁻¹ = s ^ pq k 2) ∧
      c ^ 3 ∈ Subgroup.center (SUJ K 2 k) ∧ c ∉ S := by
  let L := GaloisField 2 (6 * k)
  have hk1 := one_le_k hF
  have hLc : Nat.card L = (2 ^ (3 * k)) ^ 2 := by
    rw [GaloisField.card _ _ (by omega), ← pow_mul]; ring_nf
  have hsub : Nat.card (fixF L (2 * k)) = 2 ^ (2 * k) :=
    card_fixF (k := 3 * k) hLc ⟨3, by ring⟩
  classical
  have := Fintype.ofFinite (fixF L (2 * k))
  have := Fintype.ofFinite K
  let e : fixF L (2 * k) ≃+* K := FiniteField.ringEquivOfCardEq (by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, hsub, hF, ← pow_mul, mul_comm])
  let ι : K →+* L := (fixF L (2 * k)).subtype.comp e.symm.toRingHom
  letI : Algebra K L := ι.toAlgebra
  have := Fintype.ofFinite L
  have hL : Module.finrank K L = 3 := by
    have h := Module.card_eq_pow_finrank (K := K) (V := L)
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, hLc, hF, ← pow_mul, ← pow_mul,
      ← pow_mul] at h
    have h2 := Nat.pow_right_injective (le_refl 2) h
    have : 2 * k * 3 = 2 * k * Module.finrank K L := by linarith
    exact (Nat.eq_of_mul_eq_mul_left (by omega) this).symm
  exact exists_singer_L hL (unitaryFieldData hF hk1) hk

/-- The Singer cycle `S ≤ SUJ`. -/
def singerS : Subgroup (SUJ K 2 k) := (exists_singer hF hk).choose

/-- The element `c` of order `3` (mod `Z`) normalizing `S`. -/
def singerC : SUJ K 2 k := (exists_singer hF hk).choose_spec.choose

theorem singer_spec : IsCyclic (singerS hF hk) ∧ Nat.card (singerS hF hk) = nS k ∧
    Subgroup.center (SUJ K 2 k) ≤ singerS hF hk ∧
    (∀ s ∈ singerS hF hk, singerC hF hk * s * (singerC hF hk)⁻¹ = s ^ pq k 2) ∧
    singerC hF hk ^ 3 ∈ Subgroup.center (SUJ K 2 k) ∧ singerC hF hk ∉ singerS hF hk :=
  (exists_singer hF hk).choose_spec.choose_spec

variable (K k) in
/-- **`M5C`**: the image of `μ_{q²−q+1}(𝔽_{q⁶})`, cyclic of order `(q² − q + 1)/d`. -/
def M5CE : Subgroup (PSUJ K 2 k) := (singerS hF hk).map (proj K 2 k)

variable (K k) in
/-- **`M5`**: `M5C : 3`, the Singer normalizer. -/
def M5E : Subgroup (PSUJ K 2 k) :=
  (singerS hF hk ⊔ Subgroup.zpowers (singerC hF hk)).map (proj K 2 k)

theorem singerC_normalizes : ∀ s ∈ singerS hF hk,
    singerC hF hk * s * (singerC hF hk)⁻¹ ∈ singerS hF hk := fun s hs => by
  rw [(singer_spec hF hk).2.2.2.1 s hs]; exact pow_mem hs _

theorem nS_eq : nS k = (2 ^ k) ^ 2 - 2 ^ k + 1 := by simp [nS, pq]

theorem card_M5CE : Nat.card (M5CE K k hF hk) * u3d (2 ^ k) = (2 ^ k) ^ 2 - 2 ^ k + 1 := by
  rw [M5CE, card_map_proj' hF hk (singer_spec hF hk).2.2.1, (singer_spec hF hk).2.1, nS_eq]

theorem card_M5E : Nat.card (M5E K k hF hk) * u3d (2 ^ k) = 3 * ((2 ^ k) ^ 2 - 2 ^ k + 1) := by
  have hs := singer_spec hF hk
  rw [M5E, card_map_proj' hF hk (hs.2.2.1.trans le_sup_left),
    Subgroup.card_sup_zpowers_of_pow_three_mem (singerC_normalizes hF hk) (hs.2.2.1 hs.2.2.2.2.1) hs.2.2.2.2.2,
    hs.2.1, nS_eq]

theorem M5CE_le : M5CE K k hF hk ≤ M5E K k hF hk := Subgroup.map_mono le_sup_left

theorem M5CE_normal : ((M5CE K k hF hk).subgroupOf (M5E K k hF hk)).Normal := by
  have hN := Subgroup.sup_zpowers_le_normalizer_of_pow_three_mem (singerC_normalizes hF hk)
    ((singer_spec hF hk).2.2.1 (singer_spec hF hk).2.2.2.2.1)
  constructor
  rintro ⟨n, hnM⟩ hn ⟨g, hgM⟩
  rw [Subgroup.mem_subgroupOf] at hn ⊢
  obtain ⟨s, hs, rfl⟩ := hn
  obtain ⟨t, ht, rfl⟩ := hgM
  have := (Subgroup.mem_normalizer_iff.mp (hN ht) s).1 hs
  exact ⟨_, this, by simp⟩

theorem M5CE_cyclic : IsCyclic (M5CE K k hF hk) := by
  have := (singer_spec hF hk).1
  exact isCyclic_of_surjective ((proj K 2 k).subgroupMap _) (MonoidHom.subgroupMap_surjective _ _)

theorem M5E_action : ∃ c ∈ M5E K k hF hk, orderOf c = 3 ∧
    ∀ x ∈ M5CE K k hF hk, c * x * c⁻¹ = x ^ ((2 ^ k) ^ 2) := by
  have hs := singer_spec hF hk
  refine ⟨proj K 2 k (singerC hF hk),
    ⟨_, Subgroup.mem_sup_right (Subgroup.mem_zpowers _), rfl⟩, ?_, ?_⟩
  · haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    apply orderOf_eq_prime
    · rw [← map_pow, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]; exact hs.2.2.2.2.1
    · rw [Ne, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
      exact fun hz => hs.2.2.2.2.2 (hs.2.2.1 hz)
  · rintro _ ⟨s, hsS, rfl⟩
    rw [← map_inv, ← map_mul, ← map_mul, hs.2.2.2.1 s hsS, map_pow]

end CDCompact.U3EvenConcrete
