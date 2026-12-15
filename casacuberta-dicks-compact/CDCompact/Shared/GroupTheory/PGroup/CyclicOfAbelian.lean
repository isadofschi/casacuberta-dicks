/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# A `p`-group (`p` odd) all of whose abelian subgroups are cyclic is cyclic

Elementary proof, without any structure theory: take `a` of maximal order, `C = ⟨a⟩`. If `C ≠ P`
the normalizer condition gives `x ∈ N(C) \ C` of minimal order, so `x ^ p ∈ C`. Either `x` commutes
with `a` (then `⟨a, x⟩` is abelian, hence cyclic, of order larger than `|a|`), or the key lemma
`exists_commuting_order_p` produces commuting `y ∉ C`, `z ∈ C` of order `p`, which generate a
noncyclic abelian group.
-/

namespace CDCompact.Shared

open Subgroup

section Arith

/-- `(1 + p c)^n = 1 + n p c + p² m`. -/
theorem pow_one_add_mul (p : ℤ) (c : ℤ) (n : ℕ) :
    ∃ m : ℤ, (1 + p * c) ^ n = 1 + n * p * c + p ^ 2 * m := by
  induction n with
  | zero => exact ⟨0, by simp⟩
  | succ n ih =>
    obtain ⟨m, hm⟩ := ih
    refine ⟨n * c ^ 2 + m * (1 + p * c), ?_⟩
    rw [pow_succ, hm]
    push_cast
    ring

/-- The geometric sum `∑_{i<p} (1 + p c)^i` is `p + p² w` for `p` odd. -/
theorem geom_sum_one_add_mul (p : ℕ) (hodd : Odd p) (c : ℤ) :
    ∃ w : ℤ, ∑ i ∈ Finset.range p, (1 + (p : ℤ) * c) ^ i = p + (p : ℤ) ^ 2 * w := by
  have hB : ∀ n : ℕ, ∃ m : ℤ, ∑ i ∈ Finset.range n, (1 + (p : ℤ) * c) ^ i =
      n + (p : ℤ) * c * (∑ i ∈ Finset.range n, (i : ℤ)) + (p : ℤ) ^ 2 * m := by
    intro n
    induction n with
    | zero => exact ⟨0, by simp⟩
    | succ n ih =>
      obtain ⟨m, hm⟩ := ih
      obtain ⟨m', hm'⟩ := pow_one_add_mul p c n
      refine ⟨m + m', ?_⟩
      rw [Finset.sum_range_succ, Finset.sum_range_succ, hm, hm']
      push_cast
      ring
  obtain ⟨m, hm⟩ := hB p
  obtain ⟨q, hq⟩ := hodd
  have hs : (∑ i ∈ Finset.range p, i) * 2 = p * (p - 1) := Finset.sum_range_id_mul_two p
  have hs2 : (∑ i ∈ Finset.range p, i) = p * q := by
    have : (∑ i ∈ Finset.range p, i) * 2 = (p * q) * 2 := by
      rw [hs, hq]; simp only [Nat.add_sub_cancel]; ring
    exact Nat.eq_of_mul_eq_mul_right (by norm_num) this
  have hs3 : (∑ i ∈ Finset.range p, (i : ℤ)) = (p : ℤ) * q := by
    have := congrArg (Nat.cast : ℕ → ℤ) hs2
    push_cast at this
    exact this
  refine ⟨c * q + m, ?_⟩
  rw [hm, hs3]
  ring

end Arith
section Key

variable {P : Type*} [Group P]

/-- Key lemma: if `x` normalizes the cyclic `p`-group `⟨a⟩` of order `p ^ k`, `p` odd, `x ^ p ∈ ⟨a⟩`
and `x` does not commute with `a`, then there are commuting elements `y ∉ ⟨a⟩`, `z ∈ ⟨a⟩` of
order `p`. -/
theorem exists_commuting_order_p (p : ℕ) [hp : Fact p.Prime] (hodd : Odd p)
    (a x : P) (k : ℕ) (hk : 1 ≤ k) (ha : orderOf a = p ^ k)
    (hxn : x ∈ normalizer ((zpowers a : Subgroup P) : Set P)) (hxp : x ^ p ∈ zpowers a) (hnc : x * a ≠ a * x) :
    ∃ y z : P, orderOf y = p ∧ orderOf z = p ∧ Commute y z ∧ y ∉ zpowers a ∧ z ∈ zpowers a := by
  obtain ⟨r, hr⟩ : ∃ r : ℤ, x * a * x⁻¹ = a ^ r := by
    have := (Subgroup.mem_normalizer_iff.1 hxn a).1 (mem_zpowers a)
    obtain ⟨r, hr⟩ := mem_zpowers_iff.1 this
    exact ⟨r, hr.symm⟩
  have hx1 : ∀ m : ℤ, x * a ^ m * x⁻¹ = a ^ (r * m) := by
    intro m
    rw [← conj_zpow, hr, ← zpow_mul]
  have hconj : ∀ (n : ℕ) (j : ℤ), x ^ n * a ^ j * (x ^ n)⁻¹ = a ^ (r ^ n * j) := by
    intro n
    induction n with
    | zero => intro j; simp
    | succ n ih =>
      intro j
      calc x ^ (n + 1) * a ^ j * (x ^ (n + 1))⁻¹
          = x * (x ^ n * a ^ j * (x ^ n)⁻¹) * x⁻¹ := by group
        _ = a ^ (r ^ (n + 1) * j) := by
          rw [ih, hx1]; congr 1; ring
  obtain ⟨s, hs⟩ : ∃ s : ℤ, a ^ s = x ^ p := mem_zpowers_iff.1 hxp
  have hapk : ∀ m : ℤ, a ^ m = 1 ↔ (p : ℤ) ^ k ∣ m := by
    intro m
    rw [← orderOf_dvd_iff_zpow_eq_one, ha]
    push_cast
    rfl
  have hpr : Prime (p : ℤ) := Nat.prime_iff_prime_int.1 hp.out
  -- F1
  have h1 : (p : ℤ) ^ k ∣ r ^ p - 1 := by
    rw [← hapk]
    have hc : a ^ s * a = a * a ^ s := ((Commute.refl a).zpow_left s).eq
    have h0 : x ^ p * a * (x ^ p)⁻¹ = a := by
      rw [← hs, hc, mul_inv_cancel_right]
    have e : a ^ (r ^ p * 1) = a := by
      rw [← hconj p 1, zpow_one, h0]
    rw [mul_one] at e
    rw [zpow_sub_one, e, mul_inv_cancel]
  -- F2
  have h2 : (p : ℤ) ∣ r - 1 := by
    have h1' : (p : ℤ) ∣ r ^ p - 1 := (dvd_pow_self (p : ℤ) (by omega : k ≠ 0)).trans h1
    have h0 : ((r ^ p - 1 : ℤ) : ZMod p) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).2 h1'
    push_cast at h0
    rw [ZMod.pow_card, sub_eq_zero] at h0
    have : ((r - 1 : ℤ) : ZMod p) = 0 := by push_cast; rw [h0]; simp
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).1 this
  -- F3
  have h3 : (p : ℤ) ^ k ∣ (r - 1) * s := by
    have hc : x * x ^ p = x ^ p * x := (Commute.self_pow x p).eq
    have e1 : x * a ^ s * x⁻¹ = a ^ s := by
      rw [hs, mul_inv_eq_iff_eq_mul, hc]
    rw [hx1] at e1
    have : a ^ ((r - 1) * s) = 1 := by
      rw [sub_mul, one_mul, zpow_sub, e1, mul_inv_cancel]
    exact (hapk _).1 this
  -- F4
  have h4 : ¬ (p : ℤ) ^ k ∣ r - 1 := by
    intro h
    have h' := (hapk _).2 h
    rw [zpow_sub_one, mul_inv_eq_one] at h'
    rw [h'] at hr
    exact hnc (mul_inv_eq_iff_eq_mul.1 hr)
  -- p ∣ s
  have h5 : (p : ℤ) ∣ s := by
    by_contra hns
    exact h4 (hpr.pow_dvd_of_dvd_mul_right k hns h3)
  obtain ⟨c, hc⟩ := h2
  obtain ⟨s', hs'⟩ := h5
  have hrc : r = 1 + p * c := by linarith
  obtain ⟨w, hw⟩ := geom_sum_one_add_mul p hodd c
  have hS : ∑ i ∈ Finset.range p, r ^ i = p * (1 + p * w) := by
    rw [hrc, hw]; ring
  have hpow : ∀ (j : ℤ) (n : ℕ),
      (a ^ j * x) ^ n = a ^ (j * ∑ i ∈ Finset.range n, r ^ i) * x ^ n := by
    intro j n
    induction n with
    | zero => simp
    | succ n ih =>
      have hxa : x ^ n * a ^ j = a ^ (r ^ n * j) * x ^ n := by
        rw [← hconj n j, inv_mul_cancel_right]
      rw [pow_succ, ih, Finset.sum_range_succ]
      calc a ^ (j * ∑ i ∈ Finset.range n, r ^ i) * x ^ n * (a ^ j * x)
          = a ^ (j * ∑ i ∈ Finset.range n, r ^ i) * (x ^ n * a ^ j) * x := by
            simp only [mul_assoc]
        _ = a ^ (j * ∑ i ∈ Finset.range n, r ^ i) * (a ^ (r ^ n * j) * x ^ n) * x := by
            rw [hxa]
        _ = a ^ (j * (∑ i ∈ Finset.range n, r ^ i + r ^ n)) * x ^ (n + 1) := by
            rw [mul_add, zpow_add, pow_succ x n, mul_comm j (r ^ n)]
            simp only [mul_assoc]
  have hT : IsCoprime (1 + (p : ℤ) * w) ((p : ℤ) ^ (k - 1)) := by
    have : IsCoprime (1 + (p : ℤ) * w) (p : ℤ) := ⟨1, -w, by ring⟩
    exact this.pow_right
  obtain ⟨u, v, huv⟩ := hT
  have hj : (p : ℤ) ^ k ∣ (-s' * u) * (∑ i ∈ Finset.range p, r ^ i) + s := by
    rw [hS, hs']
    refine ⟨s' * v, ?_⟩
    have hk' : (p : ℤ) ^ k = p * p ^ (k - 1) := by
      rw [← pow_succ']; congr 1; omega
    rw [hk']
    linear_combination (-((p : ℤ) * s')) * huv
  have hxA : x ∉ zpowers a := by
    intro h
    obtain ⟨m, hm⟩ := mem_zpowers_iff.1 h
    apply hnc
    rw [← hm]
    exact ((Commute.refl a).zpow_left m).eq
  have hyp : (a ^ (-s' * u) * x) ^ p = 1 := by
    rw [hpow, ← hs, ← zpow_add]
    exact (hapk _).2 hj
  have hyA : a ^ (-s' * u) * x ∉ zpowers a := by
    intro h
    apply hxA
    have := mul_mem (inv_mem (zpow_mem (mem_zpowers a) (-s' * u))) h
    simpa using this
  have hy1 : a ^ (-s' * u) * x ≠ 1 := fun h => hyA (h ▸ one_mem _)
  have hyo : orderOf (a ^ (-s' * u) * x) = p := orderOf_eq_prime hyp hy1
  -- z
  have hzz : a ^ (p ^ (k - 1)) = a ^ (((p ^ (k - 1) : ℕ)) : ℤ) := (zpow_natCast a _).symm
  have hzo : orderOf (a ^ (p ^ (k - 1))) = p := by
    rw [orderOf_pow_of_dvd (pow_ne_zero _ hp.out.ne_zero)
      (by rw [ha]; exact pow_dvd_pow p (Nat.sub_le k 1)), ha,
      Nat.pow_div (Nat.sub_le k 1) hp.out.pos]
    have : k - (k - 1) = 1 := by omega
    rw [this, pow_one]
  have hxz : x * a ^ (p ^ (k - 1)) = a ^ (p ^ (k - 1)) * x := by
    have e : x * a ^ (((p ^ (k - 1) : ℕ)) : ℤ) * x⁻¹ = a ^ (((p ^ (k - 1) : ℕ)) : ℤ) := by
      rw [hx1]
      have : a ^ (r * ((p ^ (k - 1) : ℕ) : ℤ) - ((p ^ (k - 1) : ℕ) : ℤ)) = 1 := by
        rw [hapk]
        refine ⟨c, ?_⟩
        have hk' : (p : ℤ) ^ k = p * p ^ (k - 1) := by
          rw [← pow_succ']; congr 1; omega
        push_cast
        rw [hk', hrc]; ring
      rw [zpow_sub, mul_inv_eq_one] at this
      exact this
    rw [← hzz] at e
    exact mul_inv_eq_iff_eq_mul.1 e
  refine ⟨a ^ (-s' * u) * x, a ^ (p ^ (k - 1)), hyo, hzo, ?_, hyA,
    pow_mem (mem_zpowers a) _⟩
  have hcom : a ^ (-s' * u) * a ^ (p ^ (k - 1)) = a ^ (p ^ (k - 1)) * a ^ (-s' * u) := by
    rw [hzz]; exact (Commute.zpow_zpow_self a _ _).eq
  show a ^ (-s' * u) * x * a ^ (p ^ (k - 1)) = a ^ (p ^ (k - 1)) * (a ^ (-s' * u) * x)
  rw [mul_assoc, hxz, ← mul_assoc, hcom, mul_assoc]

end Key
section Main

variable {P : Type*} [Group P]

/-- Two commuting elements of order `p` generate the same subgroup, if abelian subgroups are
cyclic. -/
theorem mem_zpowers_of_commute_of_abelian_cyclic (p : ℕ) [hp : Fact p.Prime]
    (hab : ∀ A : Subgroup P, IsMulCommutative A → IsCyclic A) {y z : P}
    (hy : orderOf y = p) (hz : orderOf z = p) (hc : Commute y z) : y ∈ zpowers z := by
  have hcomm : ({y, z} : Set P).Pairwise Commute := by
    intro u hu v hv _
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact Commute.refl _
    · exact hc
    · exact hc.symm
    · exact Commute.refl _
  have : IsMulCommutative (closure ({y, z} : Set P)) := isMulCommutative_closure hcomm
  set A := closure ({y, z} : Set P) with hA
  have := hab A inferInstance
  have hcommA : ∀ u ∈ A, ∀ v ∈ A, u * v = v * u := fun u hu v hv =>
    congrArg Subtype.val (Std.Commutative.comm (op := ((· * ·) : A → A → A)) (⟨u, hu⟩ : A) ⟨v, hv⟩)
  have hpow : ∀ w ∈ A, w ^ p = 1 := by
    intro w hw
    induction hw using Subgroup.closure_induction with
    | mem u hu =>
      rcases hu with rfl | rfl
      · rw [← hy]; exact pow_orderOf_eq_one _
      · rw [← hz]; exact pow_orderOf_eq_one _
    | one => simp
    | mul u v hu hv ihu ihv =>
      rw [(show Commute u v from hcommA u hu v hv).mul_pow, ihu, ihv, one_mul]
    | inv u hu ihu => rw [inv_pow, ihu, inv_one]
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := A)
  have hgo : orderOf g = Nat.card A := orderOf_eq_card_of_forall_mem_zpowers hg
  have hgp : g ^ p = 1 := Subtype.ext (hpow g g.2)
  have hdvd : Nat.card A ∣ p := hgo ▸ orderOf_dvd_of_pow_eq_one hgp
  have hzA : zpowers z ≤ A := by
    rw [zpowers_le]; exact subset_closure (by simp)
  have hzc : Nat.card (zpowers z) = p := by rw [Nat.card_zpowers, hz]
  have hdvd2 : p ∣ Nat.card A := hzc ▸ Subgroup.card_dvd_of_le hzA
  have heq : Nat.card A = p := Nat.dvd_antisymm hdvd hdvd2
  have hfin : Finite A := Nat.finite_of_card_ne_zero (by rw [heq]; exact hp.out.ne_zero)
  have := Subgroup.eq_of_le_of_card_ge hzA (by rw [heq, hzc])
  rw [this]
  exact subset_closure (by simp)

/-- **A `p`-group, `p` odd, all of whose abelian subgroups are cyclic, is cyclic.** -/
theorem isCyclic_of_isPGroup_of_abelian_cyclic (p : ℕ) [hp : Fact p.Prime] (hodd : Odd p)
    [Finite P] (hP : IsPGroup p P)
    (hab : ∀ A : Subgroup P, IsMulCommutative A → IsCyclic A) : IsCyclic P := by
  classical
  have := Fintype.ofFinite P
  obtain ⟨a, -, hmax⟩ := Finset.exists_max_image Finset.univ (fun g : P => orderOf g)
    ⟨1, Finset.mem_univ _⟩
  by_cases hC : zpowers a = ⊤
  · exact isCyclic_iff_exists_zpowers_eq_top.2 ⟨a, hC⟩
  exfalso
  have hlt : zpowers a < ⊤ := lt_top_iff_ne_top.2 hC
  have : Group.IsNilpotent P := hP.isNilpotent
  have hn := Group.normalizerCondition_of_isNilpotent (G := P) _ hlt
  have hex : ∃ n, ∃ x, x ∈ normalizer ((zpowers a : Subgroup P) : Set P) ∧ x ∉ zpowers a ∧
      orderOf x = n := by
    obtain ⟨x, hx, hx'⟩ := SetLike.exists_of_lt hn
    exact ⟨_, x, hx, hx', rfl⟩
  obtain ⟨x, hxN, hxC, hxo⟩ := Nat.find_spec hex
  have hmin : ∀ y, y ∈ normalizer ((zpowers a : Subgroup P) : Set P) → y ∉ zpowers a →
      orderOf x ≤ orderOf y := by
    intro y hy hy'
    rw [hxo]; exact Nat.find_min' hex ⟨y, hy, hy', rfl⟩
  have hxp : x ^ p ∈ zpowers a := by
    by_contra hnot
    have hN : x ^ p ∈ normalizer ((zpowers a : Subgroup P) : Set P) := pow_mem hxN p
    have h1 := hmin _ hN hnot
    obtain ⟨m, hm⟩ := (IsPGroup.iff_orderOf.1 hP) x
    have hm0 : m ≠ 0 := by
      rintro rfl
      rw [pow_zero, orderOf_eq_one_iff] at hm
      exact hxC (hm ▸ one_mem _)
    have hpd : p ∣ orderOf x := by
      rw [hm]; exact dvd_pow_self p hm0
    rw [orderOf_pow_of_dvd hp.out.ne_zero hpd] at h1
    have hpos : 0 < orderOf x := orderOf_pos x
    have := Nat.div_lt_self hpos hp.out.one_lt
    omega
  by_cases hc : x * a = a * x
  · -- abelian case
    have hcomm : ({a, x} : Set P).Pairwise Commute := by
      intro u hu v hv _
      rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
      · exact Commute.refl _
      · exact hc.symm
      · exact hc
      · exact Commute.refl _
    have : IsMulCommutative (closure ({a, x} : Set P)) := isMulCommutative_closure hcomm
    set A := closure ({a, x} : Set P) with hA
    have := hab A inferInstance
    obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := A)
    have hgo : orderOf g = Nat.card A := orderOf_eq_card_of_forall_mem_zpowers hg
    have hle : zpowers a ≤ A := by
      rw [zpowers_le]; exact subset_closure (by simp)
    have hlt2 : zpowers a < A := by
      refine lt_of_le_of_ne hle ?_
      intro h
      apply hxC
      rw [h]; exact subset_closure (by simp)
    have : Finite A := inferInstance
    have h1 := Subgroup.card_lt_of_lt hlt2
    rw [Nat.card_zpowers, ← hgo, ← Subgroup.orderOf_coe] at h1
    have := hmax (g : P) (Finset.mem_univ _)
    omega
  · -- key lemma
    obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.1 hP) a
    have hk1 : 1 ≤ k := by
      by_contra h
      have : k = 0 := by omega
      subst this
      rw [pow_zero, orderOf_eq_one_iff] at hk
      apply hc; rw [hk]; simp
    obtain ⟨y, z, hy, hz, hyz, hyA, hzA⟩ :=
      exists_commuting_order_p p hodd a x k hk1 hk hxN hxp hc
    have := mem_zpowers_of_commute_of_abelian_cyclic p hab hy hz hyz
    apply hyA
    exact (zpowers_le.2 hzA) this

end Main

end CDCompact.Shared
