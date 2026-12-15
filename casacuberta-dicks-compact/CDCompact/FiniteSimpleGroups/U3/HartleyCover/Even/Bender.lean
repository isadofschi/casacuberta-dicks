/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.StronglyEmbedded.BenderNormalSeries
import CFSG.Adapters.Involutions
import CFSG.GroupTheory.CyclicSylowNormalOddComplement

/-!
# Bender's theorem for a group without odd normal subgroups

Abstract adapters, on a finite group `X` with no nontrivial normal subgroup of odd order
(`NoOddNormal X`):

* `central_of_mk_central`: then `X ⧸ oddCore X = X`, so centrality modulo the odd core is centrality;
* `central_of_unique_involution` (Glauberman `Z*`): an involution that is the only involution of a
  Sylow 2-subgroup is central;
* **`bender_noOddNormal`** (Bender + cyclic Sylow complement + Brauer–Suzuki): if `X` has a strongly
  embedded subgroup, then either `X` has a central involution, or `X` has a normal subgroup `N` of
  odd index that is isomorphic to `PSL₂(2^f)`, `PSU₃(2^f)` (`f ≥ 2`) or `Sz(2^{2a+1})` (`a ≥ 1`).

## References

* G. Glauberman, *Central elements in core-free groups*, J. Algebra 4 (1966), 403–420.
* R. Brauer, M. Suzuki, *On finite groups of even order whose 2-Sylow group is a quaternion
  group*, Proc. Nat. Acad. Sci. U.S.A. 45 (1959), 1757–1759.
-/

open CFSG

noncomputable section

namespace CDCompact.HartleyCover.Even

variable {X : Type*} [Group X] [Finite X]

variable (X) in
/-- `X` has no nontrivial normal subgroup of odd order (`O(X) = 1`). -/
def NoOddNormal : Prop := ∀ K : Subgroup X, K.Normal → Odd (Nat.card K) → K = ⊥

theorem oddCore_eq_bot (h : NoOddNormal X) : CFSG.oddCore X = ⊥ :=
  sSup_eq_bot.mpr fun K hK => h K hK.1 hK.2

theorem mem_center_of_mk_mem_center {N : Subgroup X} [N.Normal] (hN : N = ⊥) {t : X}
    (ht : (QuotientGroup.mk t : X ⧸ N) ∈ Subgroup.center (X ⧸ N)) : t ∈ Subgroup.center X := by
  rw [Subgroup.mem_center_iff] at ht ⊢
  intro g
  have h := ht (QuotientGroup.mk g)
  rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, QuotientGroup.eq, hN,
    Subgroup.mem_bot] at h
  exact inv_mul_eq_one.mp h

theorem central_of_mk_central (h : NoOddNormal X) {t : X}
    (ht : (QuotientGroup.mk t : X ⧸ CFSG.oddCore X) ∈ Subgroup.center (X ⧸ CFSG.oddCore X)) :
    t ∈ Subgroup.center X :=
  mem_center_of_mk_mem_center (oddCore_eq_bot h) ht

/-- **Glauberman `Z*` for a unique involution.** If `z` is the only involution of a Sylow
2-subgroup `S` and `O(X) = 1`, then `z` is central. -/
theorem central_of_unique_involution {X : Type} [Group X] [Finite X] (h : NoOddNormal X)
    (S : Sylow 2 X) {z : X} (hzS : z ∈ (S : Subgroup X)) (hz : orderOf z = 2)
    (huniq : ∀ y ∈ (S : Subgroup X), orderOf y = 2 → y = z) : z ∈ Subgroup.center X := by
  have hcen : (⟨z, hzS⟩ : (S : Subgroup X)) ∈ Subgroup.center (S : Subgroup X) := by
    rw [Subgroup.mem_center_iff]
    intro s
    have hmem : (s : X) * z * (s : X)⁻¹ ∈ (S : Subgroup X) :=
      (S : Subgroup X).mul_mem ((S : Subgroup X).mul_mem s.2 hzS) ((S : Subgroup X).inv_mem s.2)
    have hord : orderOf ((s : X) * z * (s : X)⁻¹) = 2 := by
      rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hz]
    have he := huniq _ hmem hord
    apply Subtype.ext
    simp only [Subgroup.coe_mul]
    calc (s : X) * z = (s : X) * z * (s : X)⁻¹ * s := by group
      _ = z * s := by rw [he]
  have hord : orderOf (⟨z, hzS⟩ : (S : Subgroup X)) = 2 := by
    rw [Subgroup.orderOf_mk, hz]
  obtain ⟨-, hc⟩ := CFSG.Adapters.glauberman_zStar S ⟨z, hzS⟩ hcen hord (fun g hg => by
    refine huniq _ hg ?_
    rw [show g⁻¹ * z * g = MulAut.conj g⁻¹ z by simp, MulEquiv.orderOf_eq, hz])
  exact central_of_mk_central h hc

/-- A nontrivial finite 2-group has a central involution. -/
theorem exists_central_involution_of_isPGroup (hX : IsPGroup 2 X) [Nontrivial X] :
    ∃ t : X, orderOf t = 2 ∧ t ∈ Subgroup.center X := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hc : Nontrivial (Subgroup.center X) := hX.center_nontrivial
  obtain ⟨n, hn⟩ := (hX.to_subgroup (Subgroup.center X)).exists_card_eq
  have h1 : 1 < Nat.card (Subgroup.center X) := Finite.one_lt_card_iff_nontrivial.mpr hc
  have hn0 : n ≠ 0 := by
    rintro rfl
    rw [hn, pow_zero] at h1
    exact lt_irrefl _ h1
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card' (G := Subgroup.center X) 2
    (by rw [hn]; exact dvd_pow_self 2 hn0)
  exact ⟨t, by rw [Subgroup.orderOf_coe, ht], t.2⟩

/-- The three Bender types, for a subgroup `N`. -/
def IsBenderType (N : Type*) [Group N] : Prop :=
  (∃ f : ℕ, 2 ≤ f ∧ Nonempty (N ≃* Matrix.ProjectiveSpecialLinearGroup (Fin 2) (GaloisField 2 f))) ∨
  (∃ f : ℕ, 2 ≤ f ∧ Nonempty (N ≃* CFSG.Open.PSU3 2 f)) ∨
  (∃ a : ℕ, 1 ≤ a ∧ Nonempty (N ≃* CFSG.Open.Sz a))

theorem isBenderType_of_equiv {N N' : Type*} [Group N] [Group N'] (e : N ≃* N')
    (h : CFSG.Open.fusionIsBenderGroup N') : IsBenderType N := by
  rcases h with ⟨f, hf, ⟨e'⟩⟩ | ⟨f, hf, ⟨e'⟩⟩ | ⟨a, ha, ⟨e'⟩⟩
  · exact Or.inl ⟨f, hf, ⟨e.trans e'⟩⟩
  · exact Or.inr (Or.inl ⟨f, hf, ⟨e.trans e'⟩⟩)
  · exact Or.inr (Or.inr ⟨a, ha, ⟨e.trans e'⟩⟩)

/-- **Bender's theorem with `O(X) = 1`.** If `X` has a strongly embedded subgroup and no
nontrivial odd normal subgroup, then `X` has a central involution (Sylow 2-subgroups cyclic: `X` is
a 2-group; quaternion: Brauer–Suzuki), or a normal subgroup of odd index of Bender type. -/
theorem bender_noOddNormal (A : Subgroup X) (hA : CFSG.Open.fusionStronglyEmbedded A)
    (h : NoOddNormal X) :
    (∃ t : X, orderOf t = 2 ∧ t ∈ Subgroup.center X) ∨
    ∃ N : Subgroup X, N.Normal ∧ Odd N.index ∧ IsBenderType N := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have heven : Even (Nat.card X) := by
    exact even_iff_two_dvd.mpr ((even_iff_two_dvd.mp hA.2.1).trans (Subgroup.card_subgroup_dvd_card A))
  rcases CFSG.Open.bender_strongly_embedded_normal_series X A hA with hS | ⟨M, N, hM, hN, hMN, -, hMo, hNi, hB⟩
  · left
    let S : Sylow 2 X := default
    rcases hS S with hcyc | ⟨r, hr, ⟨e⟩⟩
    · obtain ⟨hcard, -, -, ⟨hnorm, hodd, -, -⟩, -⟩ := CFSG.cyclic_sylow_normal_odd_complement S hcyc
      have hbot := h _ hnorm hodd
      have h1 : Nat.card X / Nat.card S = 1 := by rw [← hcard, hbot, Subgroup.card_bot]
      have hle : Nat.card (S : Subgroup X) ≤ Nat.card X :=
        Nat.le_of_dvd Nat.card_pos (Subgroup.card_subgroup_dvd_card _)
      have hSX : Nat.card (S : Subgroup X) = Nat.card X := by
        have := Nat.div_mul_cancel (Subgroup.card_subgroup_dvd_card (S : Subgroup X))
        rw [h1, one_mul] at this
        exact this
      have htop : (S : Subgroup X) = ⊤ := Subgroup.eq_top_of_card_eq _ hSX
      have hp : IsPGroup 2 X := by
        have := S.isPGroup
        rw [htop] at this
        exact IsPGroup.of_equiv this Subgroup.topEquiv
      have : Nontrivial X := by
        rw [← Finite.one_lt_card_iff_nontrivial]
        obtain ⟨k, hk⟩ := heven
        have := Nat.card_pos (α := X)
        omega
      exact exists_central_involution_of_isPGroup hp
    · have hcardS : Nat.card (S : Subgroup X) = 2 ^ r := by
        have : NeZero (2 ^ (r - 2)) := ⟨by positivity⟩
        rw [Nat.card_congr e.toEquiv, Nat.card_eq_fintype_card, QuaternionGroup.card]
        rw [show 4 * 2 ^ (r - 2) = 2 ^ 2 * 2 ^ (r - 2) by norm_num, ← pow_add]
        congr 1; omega
      obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card' (G := (S : Subgroup X)) 2
        (by rw [hcardS]; exact dvd_pow_self 2 (by omega))
      have ht' : orderOf (t : X) = 2 := by rw [Subgroup.orderOf_coe, ht]
      exact ⟨t, ht', central_of_mk_central h
        (CFSG.BrauerSuzuki.brauer_suzuki r hr S ⟨e⟩ t t.2 ht')⟩
  · right
    obtain rfl : M = ⊥ := h M hM hMo
    refine ⟨N, hN, hNi, isBenderType_of_equiv ?_ hB⟩
    exact (QuotientGroup.quotientBot.symm).trans
      (QuotientGroup.quotientMulEquivOfEq (Subgroup.bot_subgroupOf N).symm)

end CDCompact.HartleyCover.Even
