/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Torus
import CDCompact.FiniteSimpleGroups.Ree.Std.Carrier
import CFSG.Walter.ReeOrder.WardLocal.Four

/-!
# Ward's tori on TauCeti's `²G₂(q)`

* `torusFacts_of_hyp`: for a group with Ward's hypothesis `ReeTypeHyp G` and
  `|G| = q³(q³+1)(q−1)`, `q = 3^(2m+1)`, both tori exist (`ward_four`, `ward_order`);
* `reeTorusFacts`: on `ReeGroup m hv`, via Axiom's `small_Ree_reeTypeHyp` (Janko–Thompson
  Theorem A for the matrix model) and `ree_equiv_gamma`.
-/

open TauCeti CDCompact.RankOne CDCompact.ReeRep
open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LieType.Ree.ReeTag CFSG.Walter.Ree.Model

namespace CDCompact.ReeStdProof

lemma order_strictMono {x y : ℕ} (hx : 1 ≤ x) (hxy : x < y) :
    x ^ 3 * (x ^ 3 + 1) * (x - 1) < y ^ 3 * (y ^ 3 + 1) * (y - 1) := by
  have h1 : x ^ 3 < y ^ 3 := Nat.pow_lt_pow_left hxy (by norm_num)
  have h2 : x ^ 3 + 1 < y ^ 3 + 1 := by omega
  have h3 : x - 1 < y - 1 := by omega
  exact Nat.mul_lt_mul'' (Nat.mul_lt_mul'' h1 h2) h3

lemma eq_of_order_eq {k m : ℕ}
    (h : rq k ^ 3 * (rq k ^ 3 + 1) * (rq k - 1) = rq m ^ 3 * (rq m ^ 3 + 1) * (rq m - 1)) :
    k = m := by
  have hk : 1 ≤ rq k := Nat.one_le_pow _ _ (by norm_num)
  have hm : 1 ≤ rq m := Nat.one_le_pow _ _ (by norm_num)
  rcases lt_trichotomy k m with hlt | heq | hgt
  · have := order_strictMono hk (Nat.pow_lt_pow_right (by norm_num : 1 < 3) (by omega : 2 * k + 1 < 2 * m + 1))
    rw [h] at this; exact absurd this (lt_irrefl _)
  · exact heq
  · have := order_strictMono hm (Nat.pow_lt_pow_right (by norm_num : 1 < 3) (by omega : 2 * m + 1 < 2 * k + 1))
    rw [h] at this; exact absurd this (lt_irrefl _)

theorem torusFacts_of_hyp {G : Type} [Group G] [Finite G] (h : CFSG.Walter.Ward.ReeTypeHyp G)
    {m : ℕ} (hG : Nat.card G = rq m ^ 3 * (rq m ^ 3 + 1) * (rq m - 1)) :
    TorusFacts G (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) ∧
      TorusFacts G (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) := by
  obtain ⟨⟨k, -, hq⟩, hG'⟩ := CFSG.Walter.Ward.ward_order h
  have hkm : k = m := by
    apply eq_of_order_eq
    rw [rq, ← hq, ← hG', hG]
  subst hkm
  obtain ⟨-, hw⟩ := CFSG.Walter.WardLocal.ward_four h hq
  have hs : 3 * 3 ^ k = 3 ^ (k + 1) := by rw [pow_succ, mul_comm]
  have hsq : 3 ^ (k + 1) ≤ 3 ^ (2 * k + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have conv : ∀ s : Bool, TorusFacts G (if s then h.q + 1 + 3 * 3 ^ k else h.q + 1 - 3 * 3 ^ k) := by
    intro s
    obtain ⟨M, W, hcomm, hcard, -, hcen, -, hWc, hW6, hMW, hN, hfp⟩ := hw s
    refine ⟨M, W, fun x hx y hy => ?_, hcard, hcen, hWc, hW6, hMW, hN, hfp⟩
    exact congrArg Subtype.val (hcomm.is_comm.comm ⟨x, hx⟩ ⟨y, hy⟩)
  refine ⟨?_, ?_⟩
  · have := conv true
    simp only [if_true] at this
    rwa [hq, hs, show 3 ^ (2 * k + 1) + 1 + 3 ^ (k + 1) = 3 ^ (2 * k + 1) + 3 ^ (k + 1) + 1 by ring]
      at this
  · have := conv false
    simp only [Bool.false_eq_true, if_false] at this
    rwa [hq, hs, show 3 ^ (2 * k + 1) + 1 - 3 ^ (k + 1) = 3 ^ (2 * k + 1) - 3 ^ (k + 1) + 1 by
      omega] at this

/-- **Ward's tori on TauCeti's `²G₂(3^(2m+1))`.** -/
theorem reeTorusFacts (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) :
    TorusFacts (ReeGroup m hv) (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) ∧
      TorusFacts (ReeGroup m hv) (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI := charP_gf m
  obtain ⟨e⟩ := ree_equiv_gamma m hv
  have hK : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  haveI := finite_gamma hK
  obtain ⟨h⟩ := small_Ree_reeTypeHyp m (one_le_of_valid hv) (GaloisField 3 (2 * m + 1)) hK
  obtain ⟨h1, h2⟩ := torusFacts_of_hyp h (card_gamma hK)
  exact ⟨h1.of_equiv e, h2.of_equiv e⟩

end CDCompact.ReeStdProof
