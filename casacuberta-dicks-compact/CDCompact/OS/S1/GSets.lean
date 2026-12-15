/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.GroupAction.CardCommute
import Mathlib.GroupTheory.GroupAction.SubMulAction
import Mathlib.Data.Nat.Factorization.Basic
import CDCompact.Shared.GroupTheory.GroupAction.Basic

/-!
# [OS02, Lemma 1.5]: finite G-sets whose prime-power fixed sets are points

Let `G` be a nontrivial finite group and `X` a finite `G`-set such that `|X^H| = 1` for every
nontrivial subgroup `H` of prime power order.  Then `X` has exactly one fixed point and `G` acts
freely on its complement.

Proof:

1. a nontrivial element fixes at most one point (some power of it has prime order);
2. so the set `S` of points with nontrivial stabilizer injects into `G ∖ {1}`: `|S| ≤ |G| - 1`;
3. for a Sylow `P`, the unique `P`-fixed point `x_P` lies in `S`, and `P` acts freely on
   `S ∖ {x_P}`, so `|P|` divides `|S| - 1`; hence `|G|` divides `|S| - 1`;
4. so `|S| = 1`, and since `S` is `G`-invariant its point is fixed by `G`.
-/

namespace CDCompact

open MulAction

variable {G X : Type*} [Group G] [MulAction G X]

variable [Finite G]

/-- Hypothesis of [OS02, Lemma 1.5]: every nontrivial subgroup of prime power order has exactly one
fixed point. -/
def PrimePowerFixedPoint (G X : Type*) [Group G] [MulAction G X] : Prop :=
  ∀ p : ℕ, p.Prime → ∀ H : Subgroup G, IsPGroup p H → H ≠ ⊥ →
    ∃! x : X, ∀ h ∈ H, h • x = x

/-- Under `PrimePowerFixedPoint`, a nontrivial element fixes at most one point. -/
theorem eq_of_smul_eq_of_smul_eq (hX : PrimePowerFixedPoint G X) {g : G} (hg : g ≠ 1)
    {y z : X} (hy : g • y = y) (hz : g • z = z) : y = z := by
  classical
  -- a prime-order element `h` in `⟨g⟩`
  have hne : Nat.card (Subgroup.zpowers g) ≠ 1 := by
    rw [Nat.card_zpowers]
    exact fun h => hg (orderOf_eq_one_iff.mp h)
  obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hne
  have := Fact.mk hp
  obtain ⟨⟨h, hh⟩, hho⟩ := exists_prime_orderOf_dvd_card' (G := Subgroup.zpowers g) p hpd
  obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hh
  have hho' : orderOf (g ^ k) = p := by
    rw [← hho, Subgroup.orderOf_mk]
  have hfix : ∀ w : X, g • w = w → ∀ a ∈ Subgroup.zpowers (g ^ k), a • w = w := by
    intro w hw a ha
    obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp ha
    rw [← zpow_mul]
    exact Subgroup.zpow_mem (stabilizer G w) (mem_stabilizer_iff.mpr hw) _
  have hpg : IsPGroup p (Subgroup.zpowers (g ^ k)) := by
    refine IsPGroup.of_card (n := 1) ?_
    rw [Nat.card_zpowers, hho', pow_one]
  have hbot : Subgroup.zpowers (g ^ k) ≠ ⊥ := by
    intro h
    have := Nat.card_zpowers (g ^ k)
    rw [h, Subgroup.card_bot, hho'] at this
    exact hp.one_lt.ne this
  exact (hX p hp _ hpg hbot).unique (hfix y hy) (hfix z hz)

/-- **[OS02, Lemma 1.5].** Let `G` be a nontrivial finite group and `X` a finite `G`-set in which
every nontrivial subgroup of prime power order has exactly one fixed point.  Then `X` has a
`G`-fixed point `x₀`, and `G` acts freely on `X ∖ {x₀}`. -/
theorem oliverSegev_lemma1_5 [Nontrivial G] [Finite X] (hX : PrimePowerFixedPoint G X) :
    ∃ x₀ : X, (∀ g : G, g • x₀ = x₀) ∧ ∀ y : X, y ≠ x₀ → ∀ g : G, g • y = y → g = 1 := by
  classical
  have := Fintype.ofFinite G
  have := Fintype.ofFinite X
  -- `S`: the points with nontrivial stabilizer
  set S : Finset X := Finset.univ.filter fun y => ∃ g : G, g ≠ 1 ∧ g • y = y with hSdef
  have memS : ∀ y, y ∈ S ↔ ∃ g : G, g ≠ 1 ∧ g • y = y := by simp [hSdef]
  -- `S` is `G`-invariant
  have hSinv : ∀ a : G, ∀ y ∈ S, a • y ∈ S := by
    intro a y hy
    obtain ⟨g, hg1, hgy⟩ := (memS y).mp hy
    refine (memS _).mpr ⟨a * g * a⁻¹, fun h => hg1 ?_, ?_⟩
    · have := congrArg (fun t => a⁻¹ * t * a) h
      simpa [mul_assoc] using this
    · simp [mul_smul, hgy]
  -- step 2: `|S| ≤ |G| - 1`, via an injection into `G ∖ {1}`
  have hSle : S.card ≤ Fintype.card G - 1 := by
    have hpick : ∀ y ∈ S, ∃ g : G, g ≠ 1 ∧ g • y = y := fun y hy => (memS y).mp hy
    choose! f hf1 hfy using hpick
    have hinj : Set.InjOn f S := fun y hy z hz hyz =>
      eq_of_smul_eq_of_smul_eq hX (hf1 y hy) (hfy y hy) (hyz ▸ hfy z hz)
    have := Finset.card_le_card_of_injOn f (t := Finset.univ.erase 1)
      (fun y hy => Finset.mem_erase.mpr ⟨hf1 y hy, Finset.mem_univ _⟩) hinj
    simpa [Finset.card_erase_of_mem] using this
  -- step 3: for each prime power `p ^ k ∣ |G|`, `p ^ k ∣ |S| - 1`, and `S` is nonempty
  have hSylow : ∀ p : ℕ, p.Prime → p ∣ Fintype.card G →
      ∃ x ∈ S, Fintype.card G ∣ Fintype.card G ∧ ∀ k, p ^ k ∣ Fintype.card G →
        p ^ k ∣ S.card - 1 := by
    intro p hp hpG
    have := Fact.mk hp
    obtain ⟨P⟩ := (inferInstance : Nonempty (Sylow p G))
    have hPbot : (P : Subgroup G) ≠ ⊥ :=
      P.ne_bot_of_dvd_card (by rwa [Nat.card_eq_fintype_card])
    obtain ⟨x, hx, -⟩ := hX p hp P P.isPGroup hPbot
    obtain ⟨⟨h, hhP⟩, hh1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hPbot
    have hxS : x ∈ S := (memS x).mpr ⟨h, fun e => hh1 (Subtype.ext e), hx h hhP⟩
    refine ⟨x, hxS, dvd_rfl, fun k hk => ?_⟩
    have hPk : p ^ k ∣ Fintype.card P := by
      rw [← Nat.card_eq_fintype_card]
      exact P.pow_dvd_card_of_pow_dvd_card (by rwa [Nat.card_eq_fintype_card])
    refine hPk.trans ?_
    have hcard : (S.erase x).card = S.card - 1 := Finset.card_erase_of_mem hxS
    rw [← hcard]
    refine card_dvd_of_free (G := P) (S.erase x) ?_ ?_
    · intro a y hy
      obtain ⟨hyx, hyS⟩ := Finset.mem_erase.mp hy
      refine Finset.mem_erase.mpr ⟨fun e => hyx ?_, hSinv (a : G) y hyS⟩
      have : (a : G) • y = (a : G) • x := by rw [hx a a.2]; exact e
      exact smul_left_cancel _ this
    · intro a y hy hay
      obtain ⟨hyx, -⟩ := Finset.mem_erase.mp hy
      by_contra ha
      exact hyx (eq_of_smul_eq_of_smul_eq hX (g := (a : G)) (fun e => ha (Subtype.ext e))
        hay (hx a a.2))
  -- `S` is nonempty: `G` is nontrivial, so some prime divides `|G|`
  have hG1 : Fintype.card G ≠ 1 := by
    intro h
    obtain ⟨a, b, hab⟩ := exists_pair_ne G
    exact hab (Fintype.card_le_one_iff.mp h.le a b)
  obtain ⟨p₀, hp₀, hp₀G⟩ := Nat.exists_prime_and_dvd hG1
  obtain ⟨x₀, hx₀S, -, -⟩ := hSylow p₀ hp₀ hp₀G
  -- `|G|` divides `|S| - 1 < |G|`, so `|S| = 1`
  have hdvd : Fintype.card G ∣ S.card - 1 := by
    rw [Nat.dvd_iff_prime_pow_dvd_dvd]
    intro p k hp hpk
    rcases k with _ | k
    · simp
    obtain ⟨-, -, -, h⟩ := hSylow p hp (dvd_trans (dvd_pow_self p k.succ_ne_zero) hpk)
    exact h _ hpk
  have hpos : 0 < S.card := Finset.card_pos.mpr ⟨x₀, hx₀S⟩
  have hGpos : 0 < Fintype.card G := Fintype.card_pos
  have hS1 : S.card = 1 := by
    have := Nat.eq_zero_of_dvd_of_lt hdvd (by omega)
    omega
  obtain ⟨x, hx⟩ := Finset.card_eq_one.mp hS1
  have hxx₀ : x₀ = x := by simpa [hx] using hx₀S
  subst hxx₀
  refine ⟨x₀, fun g => ?_, fun y hy g hgy => ?_⟩
  · simpa [hx] using hSinv g x₀ hx₀S
  · by_contra hg
    have : y ∈ S := (memS y).mpr ⟨g, hg, hgy⟩
    exact hy (by simpa [hx] using this)

end CDCompact
