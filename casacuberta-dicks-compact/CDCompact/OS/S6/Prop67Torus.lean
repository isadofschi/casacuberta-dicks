/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.NerveConn
import CDCompact.OS.S1.Lemma14

/-!
# The link of `M4± = C ⋊ C₆` in `²G₂(q)` ([OS02, proof of Prop. 6.7], last paragraph)

Abstract setting (`Setup`): `M = C ⋊ ⟨c⟩` with `C` commutative, `|M| = 6|C|`, `(|C|, 6) = 1`,
`c` of order `6` acting by `x ↦ x^Q`, and a prime `p ∣ |C|` with `p ∤ Q^i - 1` for
`1 ≤ i ≤ 5` (a Zsigmondy prime of `3^{6k} - 1`). Write `|C| = p^a · N'` with `p ∤ N'`;
`T = {x ∈ C | x^{N'} = 1}` is the subgroup of index `p^a` of `C` ([OS02]: of index `6p` in `M`).

* `Setup.decomp`: every `h ∈ M` is `x c^i` with `x ∈ C`, `i < 6`.
* `Setup.mem_C_of_orderOf`: elements of order `p` of `M` lie in `C`.
* `Setup.key`: in a subgroup `K ≤ G` of order prime to `p`, if one element `t c^i ∉ C` has
  `t ∈ T`, then every element `x c^j` of `K` (`x ∈ C`) has `x ∈ T` (commutator computation:
  otherwise `K ∩ C` contains `z` with `z^{N'} = w · (w^{Q^i})⁻¹ ≠ 1`, `w = x^{N'}` a nontrivial
  `p`-element).
* `Setup.not_nerveConnectedIn`: a family `L` of subgroups of `M` closed under conjugation by `C`,
  whose members have order prime to `p` and are not contained in `C`, has a disconnected (or
  empty) order complex. The predicate "`H` contains some `t c^i` with `t ∈ T`, `1 ≤ i < 6`"
  (`H ≤ T⟨c⟩`) is constant along comparable pairs (`key`), holds for a `C`-conjugate of any member
  (Bézout) and fails after conjugating that one by an element of order `p` of `C`.

This replaces [OS02]'s map to `𝒮(M/T)` (the Frobenius group `C_p ⋊ C₆`) by elementwise
computations.
-/

open Subgroup (conjugateBy mem_conjugateBy)
open CDCompact.OS5

namespace CDCompact.RankOne.Ree67

variable {G : Type} [Group G]

/-- `M = C ⋊ ⟨c⟩` with `c` acting by `x ↦ x^Q`, and a prime `p ∣ |C|` with `p ∤ Q^i - 1`
(`1 ≤ i ≤ 5`). -/
structure Setup (M C : Subgroup G) (c : G) (Q p : ℕ) : Prop where
  C_le : C ≤ M
  C_comm : ∀ x ∈ C, ∀ y ∈ C, x * y = y * x
  card_M : Nat.card M = 6 * Nat.card C
  cop : Nat.Coprime (Nat.card C) 6
  c_mem : c ∈ M
  c_ord : orderOf c = 6
  act : ∀ x ∈ C, c * x * c⁻¹ = x ^ Q
  Q_pos : 1 ≤ Q
  prime : p.Prime
  p_dvd : p ∣ Nat.card C
  p_nd : ∀ i, 1 ≤ i → i ≤ 5 → ¬ p ∣ Q ^ i - 1

/-- The `p'`-part `N'` of `|C|`. -/
noncomputable abbrev pc (C : Subgroup G) (p : ℕ) : ℕ := Nat.card C / p ^ (Nat.card C).factorization p

/-- The `p`-part `p^a` of `|C|`. -/
noncomputable abbrev pp (C : Subgroup G) (p : ℕ) : ℕ := p ^ (Nat.card C).factorization p

namespace Setup

variable {M C : Subgroup G} {c : G} {Q p : ℕ} (S : Setup M C c Q p)
include S

/-- `c^j x = x^{Q^j} c^j` for `x ∈ C`. -/
lemma pow_mul_eq (j : ℕ) : ∀ x ∈ C, c ^ j * x = x ^ (Q ^ j) * c ^ j := by
  induction j with
  | zero => intro x _; simp
  | succ j ih =>
    intro x hx
    have h1 : c * x = x ^ Q * c := by
      rw [← S.act x hx]; group
    have hxQ : x ^ Q ∈ C := C.pow_mem hx Q
    calc c ^ (j + 1) * x = c ^ j * (c * x) := by rw [pow_succ, mul_assoc]
      _ = c ^ j * (x ^ Q * c) := by rw [h1]
      _ = (c ^ j * x ^ Q) * c := by rw [mul_assoc]
      _ = ((x ^ Q) ^ (Q ^ j) * c ^ j) * c := by rw [ih _ hxQ]
      _ = x ^ (Q ^ (j + 1)) * c ^ (j + 1) := by
        rw [← pow_mul, pow_succ c, ← mul_assoc, pow_succ Q, mul_comm (Q ^ j) Q]

lemma mul_pow' {x y : G} (hx : x ∈ C) (hy : y ∈ C) (n : ℕ) : (x * y) ^ n = x ^ n * y ^ n :=
  Commute.mul_pow (S.C_comm x hx y hy) n

/-- Conjugating `z c^i` by `w ∈ C`. -/
lemma conj_form {w z : G} (hw : w ∈ C) (i : ℕ) :
    w * (z * c ^ i) * w⁻¹ = (w * z * (w ^ (Q ^ i))⁻¹) * c ^ i := by
  have e := S.pow_mul_eq i w⁻¹ (C.inv_mem hw)
  calc w * (z * c ^ i) * w⁻¹ = w * z * (c ^ i * w⁻¹) := by simp only [mul_assoc]
    _ = w * z * ((w⁻¹) ^ (Q ^ i) * c ^ i) := by rw [e]
    _ = _ := by rw [inv_pow]; simp only [mul_assoc]

variable [Finite G]

/-- `c^k ∈ C` forces `6 ∣ k`. -/
lemma six_dvd_of_pow_mem {k : ℕ} (hk : c ^ k ∈ C) : 6 ∣ k := by
  have h1 : orderOf (c ^ k) ∣ Nat.card C := C.orderOf_dvd_natCard hk
  have h2 : orderOf (c ^ k) ∣ 6 := by
    rw [orderOf_dvd_iff_pow_eq_one, ← pow_mul, mul_comm, pow_mul, ← S.c_ord, pow_orderOf_eq_one,
      one_pow]
  have h3 := Nat.eq_one_of_dvd_coprimes S.cop h1 h2
  rw [orderOf_eq_one_iff] at h3
  rw [← S.c_ord]
  exact orderOf_dvd_of_pow_eq_one h3

lemma eq_of_le {x y : G} (hx : x ∈ C) (hy : y ∈ C) {i j : ℕ} (hij : i ≤ j) (hj : j < 6)
    (h : x * c ^ i = y * c ^ j) : i = j := by
  have e : c ^ j = c ^ (j - i) * c ^ i := by rw [← pow_add, Nat.sub_add_cancel hij]
  rw [e, ← mul_assoc] at h
  have h2 : x = y * c ^ (j - i) := mul_right_cancel h
  have h3 : c ^ (j - i) = y⁻¹ * x := by rw [h2, inv_mul_cancel_left]
  have h4 : c ^ (j - i) ∈ C := h3 ▸ C.mul_mem (C.inv_mem hy) hx
  have := S.six_dvd_of_pow_mem h4
  omega

lemma eq_of_eq {x y : G} (hx : x ∈ C) (hy : y ∈ C) {i j : ℕ} (hi : i < 6) (hj : j < 6)
    (h : x * c ^ i = y * c ^ j) : x = y ∧ i = j := by
  have hij : i = j := by
    rcases le_total i j with hle | hle
    · exact S.eq_of_le hx hy hle hj h
    · exact (S.eq_of_le hy hx hle hi h.symm).symm
  subst hij
  exact ⟨mul_right_cancel h, rfl⟩

/-- Every element of `M` is `x c^i`, `x ∈ C`, `i < 6`. -/
lemma decomp {h : G} (hh : h ∈ M) : ∃ x ∈ C, ∃ i < 6, h = x * c ^ i := by
  let f : Fin 6 × C → M := fun a =>
    ⟨(a.2 : G) * c ^ (a.1 : ℕ), M.mul_mem (S.C_le a.2.2) (M.pow_mem S.c_mem _)⟩
  have hinj : Function.Injective f := by
    rintro ⟨i, x⟩ ⟨j, y⟩ hxy
    have := congrArg Subtype.val hxy
    obtain ⟨e1, e2⟩ := S.eq_of_eq x.2 y.2 i.2 j.2 this
    exact Prod.ext (Fin.ext e2) (Subtype.ext e1)
  have hcard : Nat.card M ≤ Nat.card (Fin 6 × C) := by
    rw [Nat.card_prod, Nat.card_eq_fintype_card (α := Fin 6), Fintype.card_fin, S.card_M]
  obtain ⟨⟨i, x⟩, hix⟩ := (hinj.bijective_of_nat_card_le hcard).2 ⟨h, hh⟩
  exact ⟨x, x.2, i, i.2, (congrArg Subtype.val hix).symm⟩

lemma pow_decomp {x : G} (hx : x ∈ C) (i : ℕ) :
    ∀ n : ℕ, ∃ y ∈ C, (x * c ^ i) ^ n = y * c ^ (i * n) := by
  intro n
  induction n with
  | zero => exact ⟨1, C.one_mem, by simp⟩
  | succ n ih =>
    obtain ⟨y, hy, e⟩ := ih
    refine ⟨y * x ^ (Q ^ (i * n)), C.mul_mem hy (C.pow_mem hx _), ?_⟩
    have e2 := S.pow_mul_eq (i * n) x hx
    calc (x * c ^ i) ^ (n + 1) = y * c ^ (i * n) * (x * c ^ i) := by rw [pow_succ, e]
      _ = y * (c ^ (i * n) * x) * c ^ i := by simp only [mul_assoc]
      _ = y * (x ^ (Q ^ (i * n)) * c ^ (i * n)) * c ^ i := by rw [e2]
      _ = y * x ^ (Q ^ (i * n)) * (c ^ (i * n) * c ^ i) := by simp only [mul_assoc]
      _ = y * x ^ (Q ^ (i * n)) * c ^ (i * (n + 1)) := by rw [← pow_add, mul_add, mul_one]

lemma coprime_p_six : Nat.Coprime p 6 := Nat.Coprime.coprime_dvd_left S.p_dvd S.cop

/-- Elements of order `p` of `M` lie in `C`. -/
lemma mem_C_of_orderOf {g : G} (hg : g ∈ M) (hord : orderOf g = p) : g ∈ C := by
  obtain ⟨x, hx, i, hi, rfl⟩ := S.decomp hg
  obtain ⟨y, hy, e⟩ := S.pow_decomp hx i p
  have h1 : (x * c ^ i) ^ p = 1 := by rw [← hord]; exact pow_orderOf_eq_one _
  rw [e] at h1
  have h2 : c ^ (i * p) = y⁻¹ := eq_inv_of_mul_eq_one_right h1
  have h3 : 6 ∣ i * p := S.six_dvd_of_pow_mem (h2 ▸ C.inv_mem hy)
  have h4 : 6 ∣ i := (Nat.Coprime.symm S.coprime_p_six).dvd_of_dvd_mul_right h3
  have : i = 0 := by omega
  subst this
  simpa using hx

/-! ### `p`-parts -/

lemma card_ne : Nat.card C ≠ 0 := Nat.card_pos.ne'

lemma pp_mul_pc : pp C p * pc C p = Nat.card C := Nat.ordProj_mul_ordCompl_eq_self _ _

lemma pow_card {x : G} (hx : x ∈ C) : x ^ Nat.card C = 1 :=
  orderOf_dvd_iff_pow_eq_one.mp (C.orderOf_dvd_natCard hx)

lemma pow_pc_pp {x : G} (hx : x ∈ C) : (x ^ pc C p) ^ pp C p = 1 := by
  rw [← pow_mul, mul_comm, S.pp_mul_pc, S.pow_card hx]

lemma one_lt_pp : 1 < pp C p := by
  have ha : 0 < (Nat.card C).factorization p :=
    S.prime.factorization_pos_of_dvd S.card_ne S.p_dvd
  calc 1 < p := S.prime.one_lt
    _ = p ^ 1 := (pow_one p).symm
    _ ≤ pp C p := Nat.pow_le_pow_right S.prime.pos ha

/-- `z ∈ C` of order prime to `p` has `z^{N'} = 1`. -/
lemma pow_pc_eq_one {z : G} (hz : z ∈ C) (hnd : ¬ p ∣ orderOf z) : z ^ pc C p = 1 := by
  have h1 : orderOf z ∣ pp C p * pc C p := S.pp_mul_pc ▸ C.orderOf_dvd_natCard hz
  have hcop : Nat.Coprime (orderOf z) (pp C p) :=
    Nat.Coprime.pow_right _ ((Nat.Prime.coprime_iff_not_dvd S.prime).2 hnd).symm
  exact orderOf_dvd_iff_pow_eq_one.mp (hcop.dvd_of_dvd_mul_left h1)

/-- A nontrivial `p`-element `w` of `C` is not fixed by `x ↦ x^{Q^i}`, `1 ≤ i ≤ 5`. -/
lemma pow_ne {w : G} (hw1 : w ≠ 1) (hwp : w ^ pp C p = 1) {i : ℕ} (hi1 : 1 ≤ i) (hi5 : i ≤ 5) :
    w ^ (Q ^ i) ≠ w := by
  intro h
  have hQ : 1 ≤ Q ^ i := Nat.one_le_pow _ _ S.Q_pos
  have h1 : w ^ (Q ^ i - 1) = 1 := by
    have : w ^ (Q ^ i - 1) * w = w := by rw [← pow_succ, Nat.sub_add_cancel hQ, h]
    exact mul_eq_right.mp this
  have h2 : orderOf w ∣ pp C p := orderOf_dvd_of_pow_eq_one hwp
  obtain ⟨k, -, hk⟩ := (Nat.dvd_prime_pow S.prime).mp h2
  have hk0 : k ≠ 0 := by
    rintro rfl
    rw [pow_zero, orderOf_eq_one_iff] at hk
    exact hw1 hk
  have h3 : p ∣ orderOf w := by
    rw [hk]; exact dvd_pow_self p hk0
  exact S.p_nd i hi1 hi5 (h3.trans (orderOf_dvd_of_pow_eq_one h1))

lemma pow_pc_ne_one {v : G} (hord : orderOf v = p) : v ^ pc C p ≠ 1 := by
  intro h
  have h1 : orderOf v ∣ pc C p := orderOf_dvd_of_pow_eq_one h
  rw [hord] at h1
  exact (Nat.Prime.coprime_iff_not_dvd S.prime).1 (Nat.coprime_ordCompl S.prime S.card_ne) h1

/-- **Key computation.** -/
lemma key {K : Subgroup G} (hKp : ¬ p ∣ Nat.card K) {t : G} (ht : t ∈ C)
    (htN : t ^ pc C p = 1) {i : ℕ} (hi1 : 1 ≤ i) (hi6 : i < 6) (htK : t * c ^ i ∈ K)
    {x : G} (hx : x ∈ C) {j : ℕ} (hxK : x * c ^ j ∈ K) : x ^ pc C p = 1 := by
  by_contra hw
  set z := (x * c ^ j) * (t * c ^ i) * (x * c ^ j)⁻¹ * (t * c ^ i)⁻¹ with hzdef
  have hzK : z ∈ K := K.mul_mem (K.mul_mem (K.mul_mem hxK htK) (K.inv_mem hxK)) (K.inv_mem htK)
  have e1 := S.pow_mul_eq j t ht
  have e2 := S.pow_mul_eq i x⁻¹ (C.inv_mem hx)
  have e3 : c ^ j * c ^ i = c ^ i * c ^ j := pow_mul_comm c j i
  have hz : z = x * t ^ (Q ^ j) * (x⁻¹) ^ (Q ^ i) * t⁻¹ := by
    calc z = x * (c ^ j * t) * c ^ i * (c ^ j)⁻¹ * x⁻¹ * (c ^ i)⁻¹ * t⁻¹ := by
          simp only [hzdef, mul_inv_rev, mul_assoc]
      _ = x * t ^ (Q ^ j) * (c ^ j * c ^ i * (c ^ j)⁻¹) * x⁻¹ * (c ^ i)⁻¹ * t⁻¹ := by
          rw [e1]; simp only [mul_assoc]
      _ = x * t ^ (Q ^ j) * (c ^ i * x⁻¹) * (c ^ i)⁻¹ * t⁻¹ := by
          rw [e3, mul_inv_cancel_right]; simp only [mul_assoc]
      _ = x * t ^ (Q ^ j) * (x⁻¹) ^ (Q ^ i) * t⁻¹ := by
          rw [e2]; simp only [mul_assoc, mul_inv_cancel_left]
  have hxi : x⁻¹ ∈ C := C.inv_mem hx
  have htQ : t ^ (Q ^ j) ∈ C := C.pow_mem ht _
  have hxQ : (x⁻¹) ^ (Q ^ i) ∈ C := C.pow_mem hxi _
  have hzC : z ∈ C := by
    rw [hz]; exact C.mul_mem (C.mul_mem (C.mul_mem hx htQ) hxQ) (C.inv_mem ht)
  have hzp : ¬ p ∣ orderOf z := fun h => hKp (h.trans (K.orderOf_dvd_natCard hzK))
  have hz1 := S.pow_pc_eq_one hzC hzp
  set n := pc C p
  have hpow : z ^ n = x ^ n * ((x ^ n) ^ (Q ^ i))⁻¹ := by
    rw [hz, S.mul_pow' (C.mul_mem (C.mul_mem hx htQ) hxQ) (C.inv_mem ht),
      S.mul_pow' (C.mul_mem hx htQ) hxQ, S.mul_pow' hx htQ]
    have a1 : (t ^ (Q ^ j)) ^ n = 1 := by
      rw [← pow_mul, mul_comm, pow_mul, htN, one_pow]
    have a2 : (t⁻¹) ^ n = 1 := by rw [inv_pow, htN, inv_one]
    have a3 : ((x⁻¹) ^ (Q ^ i)) ^ n = ((x ^ n) ^ (Q ^ i))⁻¹ := by
      rw [inv_pow, inv_pow, ← pow_mul, ← pow_mul, mul_comm]
    rw [a1, a2, a3, mul_one, mul_one]
  rw [hpow, mul_inv_eq_one] at hz1
  exact S.pow_ne hw (S.pow_pc_pp hx) hi1 (by omega) hz1.symm

/-- **The link is not connected.** -/
theorem not_nerveConnectedIn (L : Set (Subgroup G)) (hLM : ∀ H ∈ L, H ≤ M)
    (hLconj : ∀ H ∈ L, ∀ u ∈ C, conjugateBy u H ∈ L) (hLp : ∀ H ∈ L, ¬ p ∣ Nat.card H)
    (hLC : ∀ H ∈ L, ¬ H ≤ C) : ¬ NerveConnectedIn L := by
  classical
  by_cases hne : L.Nonempty
  swap
  · intro hconn
    exact hne (Nerve.nonempty_of_exactAt_zero (hconn 0 (by norm_num)))
  obtain ⟨H₀, hH₀⟩ := hne
  have hout : ∀ H ∈ L, ∃ x ∈ C, ∃ j, 1 ≤ j ∧ j < 6 ∧ x * c ^ j ∈ H := by
    intro H hH
    obtain ⟨h, hh, hhC⟩ := Set.not_subset.mp (hLC H hH)
    obtain ⟨x, hx, j, hj, rfl⟩ := S.decomp (hLM H hH hh)
    refine ⟨x, hx, j, ?_, hj, hh⟩
    rcases Nat.eq_zero_or_pos j with h0 | h0
    · subst h0; simp at hhC; exact absurd hx hhC
    · exact h0
  set φ : Subgroup G → Prop := fun H =>
    ∃ t ∈ C, t ^ pc C p = 1 ∧ ∃ i, 1 ≤ i ∧ i < 6 ∧ t * c ^ i ∈ H with hφdef
  have hφ : ∀ a ∈ L, ∀ b ∈ L, a < b → (φ a ↔ φ b) := by
    intro a ha b hb hab
    constructor
    · rintro ⟨t, ht, htN, i, hi1, hi6, hta⟩
      exact ⟨t, ht, htN, i, hi1, hi6, hab.le hta⟩
    · rintro ⟨t, ht, htN, i, hi1, hi6, htb⟩
      obtain ⟨x, hx, j, hj1, hj6, hxa⟩ := hout a ha
      exact ⟨x, hx, S.key (hLp b hb) ht htN hi1 hi6 htb hx (hab.le hxa), j, hj1, hj6, hxa⟩
  -- a conjugate of `H₀` satisfying `φ`
  obtain ⟨x₀, hx₀, i, hi1, hi6, hxH₀⟩ := hout H₀ hH₀
  have hQi : 1 ≤ Q ^ i := Nat.one_le_pow _ _ S.Q_pos
  have hcop : Nat.Coprime (Q ^ i - 1) (pp C p) :=
    Nat.Coprime.pow_right _ ((Nat.Prime.coprime_iff_not_dvd S.prime).2
      (S.p_nd i hi1 (by omega))).symm
  obtain ⟨e, -, he⟩ := Nat.exists_mul_mod_eq_one_of_coprime hcop S.one_lt_pp
  set u := x₀ ^ e with hu_def
  have hu : u ∈ C := C.pow_mem hx₀ e
  set y := u * x₀ * (u ^ (Q ^ i))⁻¹ with hy_def
  have hy : y ∈ C := C.mul_mem (C.mul_mem hu hx₀) (C.inv_mem (C.pow_mem hu _))
  have hyN : y ^ pc C p = 1 := by
    have ey : y = x₀ ^ (e + 1) * (x₀ ^ (e * Q ^ i))⁻¹ := by
      rw [hy_def, hu_def, ← pow_succ, ← pow_mul]
    have hmod : (e + 1) * pc C p ≡ e * Q ^ i * pc C p [MOD orderOf x₀] := by
      refine Nat.ModEq.of_dvd (S.pp_mul_pc ▸ C.orderOf_dvd_natCard hx₀) ?_
      refine Nat.ModEq.mul_right' _ ?_
      have h1 : (Q ^ i - 1) * e ≡ 1 [MOD pp C p] := by
        unfold Nat.ModEq; rw [he, Nat.mod_eq_of_lt S.one_lt_pp]
      have h2 := Nat.ModEq.add_right e h1
      have h3 : (Q ^ i - 1) * e + e = e * Q ^ i := by
        zify [hQi]; ring
      rw [h3] at h2
      rw [add_comm e 1]
      exact h2.symm
    rw [ey, S.mul_pow' (C.pow_mem hx₀ _) (C.inv_mem (C.pow_mem hx₀ _)), inv_pow, ← pow_mul,
      ← pow_mul, (pow_eq_pow_iff_modEq).mpr hmod, mul_inv_cancel]
  have ha : conjugateBy u H₀ ∈ L := hLconj H₀ hH₀ u hu
  have hya : y * c ^ i ∈ conjugateBy u H₀ := by
    rw [mem_conjugateBy, show y * c ^ i = u * (x₀ * c ^ i) * u⁻¹ from (S.conj_form hu i).symm]
    simpa [mul_assoc] using hxH₀
  have hφa : φ (conjugateBy u H₀) := ⟨y, hy, hyN, i, hi1, hi6, hya⟩
  -- conjugating by an element of order `p` breaks `φ`
  haveI : Fact p.Prime := ⟨S.prime⟩
  obtain ⟨v', hv'⟩ := exists_prime_orderOf_dvd_card' (G := C) p S.p_dvd
  set v : G := (v' : G)
  have hv : v ∈ C := v'.2
  have hvord : orderOf v = p := by rw [Subgroup.orderOf_coe]; exact hv'
  have hb : conjugateBy v (conjugateBy u H₀) ∈ L := hLconj _ ha v hv
  set x₁ := v * y * (v ^ (Q ^ i))⁻¹ with hx₁_def
  have hx₁ : x₁ ∈ C := C.mul_mem (C.mul_mem hv hy) (C.inv_mem (C.pow_mem hv _))
  have hx₁b : x₁ * c ^ i ∈ conjugateBy v (conjugateBy u H₀) := by
    rw [mem_conjugateBy, show x₁ * c ^ i = v * (y * c ^ i) * v⁻¹ from (S.conj_form hv i).symm]
    simpa [mul_assoc] using hya
  have hφb : ¬ φ (conjugateBy v (conjugateBy u H₀)) := by
    rintro ⟨t, ht, htN, i', hi1', hi6', htb⟩
    have h1 := S.key (hLp _ hb) ht htN hi1' hi6' htb hx₁ hx₁b
    set n := pc C p
    have h2 : x₁ ^ n = v ^ n * ((v ^ n) ^ (Q ^ i))⁻¹ := by
      rw [S.mul_pow' (C.mul_mem hv hy) (C.inv_mem (C.pow_mem hv _)), S.mul_pow' hv hy, hyN,
        mul_one, inv_pow, ← pow_mul, ← pow_mul, mul_comm]
    rw [h2, mul_inv_eq_one] at h1
    exact S.pow_ne (S.pow_pc_ne_one hvord) (S.pow_pc_pp hv) hi1 (by omega) h1.symm
  exact not_nerveConnectedIn_of_split L φ hφ ha hb hφa hφb

end Setup

end CDCompact.RankOne.Ree67
