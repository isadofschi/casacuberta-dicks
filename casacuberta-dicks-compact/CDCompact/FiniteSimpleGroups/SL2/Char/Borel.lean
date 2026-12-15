/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.SL2.Char.Values

/-!
# The Borel clause: `Σ_B |η|² = |B|` for every subgroup `B ≤ SL₂(q)` of order `q(q − 1)`

`q = pᵏ ≡ 5 mod 8`, `q ≥ 13`.
1. (Dickson, `exists_normal_elemAbelian_of_card_five`, adapted from the `q ≡ 3 mod 8` version
   `CDCompact.exists_normal_elemAbelian_of_card`) a subgroup of
   `PSL₂(q)` of order `q(q − 1)/2` has a normal elementary abelian subgroup `E` of order `q`.
2. `B ∋ −1` (Cauchy; `−1` is the only involution), so `H = B/{±1} ≤ PSL₂(q)` has order
   `q(q − 1)/2`; let `Ẽ ≤ B` be the preimage of `E` (order `2q`).
3. `η` vanishes on `B ∖ Ẽ` (`Values.lean`): an element of `B` is `±1`, or conjugate to `±unip s`
   (then its image has order `p`, hence lies in `E` since `|H/E| = (q − 1)/2` is prime to `p`), or
   split semisimple (`η = 0`), or nonsplit semisimple of order dividing `gcd(q + 1, q(q − 1)) = 2`.
4. A Sylow `p`-subgroup of `Ẽ` is a Sylow subgroup of `SL₂(q)`, hence `= g U g⁻¹`; so
   `g (ZU) g⁻¹ ≤ Ẽ`, with equality by orders, and `Σ_{Ẽ} |η|² = Σ_{ZU} |η|² = q(q − 1)`
   (`sum_zuSL_eta`).
-/

open Matrix CFSG CFSG.PSL2Table
open scoped MatrixGroups Pointwise

namespace CDCompact.SL2Char


/-- **Borel subgroups via Dickson.** A subgroup of `PSL₂(q)` of order `q(q − 1)/2`,
`q = pᵏ ≡ 5 mod 8`, `q ≥ 13`, has a normal elementary abelian subgroup of order `q`. -/
theorem exists_normal_elemAbelian_of_card_five {p k : ℕ} [hp : Fact p.Prime] (hq11 : 13 ≤ p ^ k)
    (hq5 : p ^ k % 8 = 5) {F : Type} [Field F] [Finite F] (hF : Nat.card F = p ^ k)
    (H : Subgroup PSL(2, F)) (hH : 2 * Nat.card H = p ^ k * (p ^ k - 1)) :
    ∃ E : Subgroup H, E.Normal ∧ IsElementaryAbelian p E ∧ Nat.card E = p ^ k := by
  set q := p ^ k with hqdef
  have hp1 : 1 < p := hp.out.one_lt
  have hk1 : 1 ≤ k := by
    rcases Nat.eq_zero_or_pos k with rfl | h
    · simp [q] at hq11
    · exact h
  have hkodd := SL2DataProof.odd_exp_of_mod_eight_five hq5
  have hr : Nat.Coprime ((q - 1) / 2) p := by
    rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hp.out]
    intro hd
    have h' : p ∣ q - 1 := hd.trans (Nat.div_dvd_of_dvd (by omega))
    have hpq : p ∣ q := dvd_pow_self p (by omega)
    have := Nat.dvd_sub hpq h'
    rw [show q - (q - 1) = 1 by omega] at this
    exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
  have hHcard : Nat.card H = q * ((q - 1) / 2) := by
    have : 2 ∣ q - 1 := by omega
    obtain ⟨r, hr'⟩ := this
    rw [hr', Nat.mul_div_cancel_left _ (by norm_num)]
    rw [hr'] at hH
    linarith
  have hbig : q + 1 < Nat.card H := by
    rw [hHcard]
    have : 5 ≤ (q - 1) / 2 := by omega
    nlinarith
  have hbig2 : 55 ≤ Nat.card H := by
    rw [hHcard]
    exact le_trans (by norm_num) (Nat.mul_le_mul hq11 (by omega : 5 ≤ (q - 1) / 2))
  have hbig' : q + 1 < q * ((q - 1) / 2) := hHcard ▸ hbig
  have hbig2' : 55 ≤ q * ((q - 1) / 2) := hHcard ▸ hbig2
  have hg : Nat.gcd 2 (p ^ k - 1) = 2 := Nat.gcd_eq_left (by rw [← hqdef]; omega)
  have hD := Glauberman.Dickson.dickson_psl2_subgroup_list hF H
  rw [hg, ← hqdef] at hD
  have hq0 : 0 < (q - 1) / 2 := by omega
  have hq0' : 0 < (q + 1) / 2 := by omega
  rcases hD with
    ⟨m, hm, hc, -⟩ | ⟨z, hz, hc, -⟩ | ⟨z, -, hz, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ |
    ⟨m, t, -, hmk, -, htq, E, C, hEn, hEa, hEc, -, hCt, -, -, -, φ, -, ⟨e⟩⟩ |
    ⟨m, hm, ⟨e⟩⟩ | ⟨m, hm, ⟨e⟩⟩
  · -- elementary abelian: `q·r = pᵐ` with `r > 1` prime to `p`
    exfalso
    rw [hHcard] at hc
    have hdvd : (q - 1) / 2 ∣ p ^ m := hc ▸ dvd_mul_left _ _
    have := Nat.Coprime.eq_one_of_dvd (Nat.Coprime.pow_right m hr) hdvd
    omega
  · -- cyclic of order `z ∣ (q ± 1)/2`
    exfalso
    rw [hHcard] at hc
    rcases hz with hz | hz
    · have := Nat.le_of_dvd hq0' hz; omega
    · have := Nat.le_of_dvd hq0 hz; omega
  · -- dihedral of order `2z`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    rw [DihedralGroup.nat_card, hHcard] at hcard
    rcases hz with hz | hz
    · have := Nat.le_of_dvd hq0' hz; omega
    · have := Nat.le_of_dvd hq0 hz; omega
  · -- `A₄`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    have h24 : 2 * Nat.card (alternatingGroup (Fin 4)) = 24 := by
      rw [two_mul_nat_card_alternatingGroup, Nat.card_perm, Nat.card_eq_fintype_card,
        Fintype.card_fin]; rfl
    rw [hHcard] at hcard
    omega
  · -- `S₄`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    have h24 : Nat.card (Equiv.Perm (Fin 4)) = 24 := by
      rw [Nat.card_perm, Nat.card_eq_fintype_card, Fintype.card_fin]; rfl
    rw [hHcard] at hcard
    omega
  · -- `A₅`: `q(q − 1)/2 = 60` is impossible for `q ≥ 13`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    have h60 : 2 * Nat.card (alternatingGroup (Fin 5)) = 120 := by
      rw [two_mul_nat_card_alternatingGroup, Nat.card_perm, Nat.card_eq_fintype_card,
        Fintype.card_fin]; rfl
    rw [hHcard] at hcard
    have hle : q ≤ 12 := by
      by_contra hlt
      have : 5 ≤ (q - 1) / 2 := by omega
      nlinarith
    omega
  · -- the Borel case
    refine ⟨E, hEn, hEa, ?_⟩
    rw [hEc]
    have hcard := Nat.card_congr e.toEquiv
    rw [SemidirectProduct.card, hEc, hHcard] at hcard
    have htdvd : Nat.card C ∣ (q - 1) / 2 := by
      rw [hCt]
      exact htq
    have hpr : ¬ p ∣ (q - 1) / 2 := (Nat.Prime.coprime_iff_not_dvd hp.out).mp hr.symm
    have hmk' : m = k := eq_of_pow_mul_eq_pow_mul hp.out (fun h => hpr (h.trans htdvd)) hpr
      hcard.symm
    rw [hmk']
  · -- `PSL₂(pᵐ)`, `m ∣ k`
    exfalso
    have hm0 : m ≠ 0 := by rintro rfl; rw [zero_dvd_iff] at hm; omega
    letI : Fintype (GaloisField p m) := Fintype.ofFinite _
    classical
    have hcardF : Fintype.card (GaloisField p m) = p ^ m := by
      rw [← Nat.card_eq_fintype_card, GaloisField.card p m hm0]
    have hp2 : p ≠ 2 := by rintro rfl; have : 2 ∣ q := dvd_pow_self 2 (by omega); omega
    have h2 : (2 : GaloisField p m) ≠ 0 := by
      intro h
      have := (CharP.cast_eq_zero_iff (GaloisField p m) p 2).mp (by exact_mod_cast h)
      exact hp2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp this)
    have hc := CFSG.PSL2Table.card_PSL (F := GaloisField p m) h2
    rw [hcardF, ← Nat.card_congr e.toEquiv] at hc
    have hpA : ¬ p ∣ (p ^ m) ^ 2 - 1 := by
      intro hd
      have hpq : p ∣ (p ^ m) ^ 2 := dvd_pow (dvd_pow_self p hm0) two_ne_zero
      have := Nat.dvd_sub hpq hd
      rw [show (p ^ m) ^ 2 - ((p ^ m) ^ 2 - 1) = 1 by
        have : 1 ≤ (p ^ m) ^ 2 := Nat.one_le_pow _ _ (by positivity)
        omega] at this
      exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
    have hpB : ¬ p ∣ q - 1 := by
      intro hd
      have := Nat.dvd_sub (dvd_pow_self p (by omega) : p ∣ q) hd
      rw [show q - (q - 1) = 1 by omega] at this
      exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
    have heq : p ^ m * ((p ^ m) ^ 2 - 1) = p ^ k * (q - 1) := by
      rw [← hc, ← hqdef, mul_comm]; exact hH
    have hmk' := eq_of_pow_mul_eq_pow_mul hp.out hpA hpB heq
    subst hmk'
    rw [← hqdef] at heq
    have hq0 : 0 < q := by omega
    have : q ^ 2 - 1 = q - 1 := Nat.eq_of_mul_eq_mul_left hq0 heq
    have : q ^ 2 = q := by have : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ hq0; omega
    nlinarith
  · -- `PGL₂(pᵐ)`, `2m ∣ k`: impossible since `k` is odd
    exfalso
    exact (Nat.not_even_iff_odd.mpr hkodd) (even_iff_two_dvd.mpr ((dvd_mul_right 2 m).trans hm))



theorem factorization_pow_mul {p k m : ℕ} (hp : p.Prime) (hm : ¬ p ∣ m) (hm0 : m ≠ 0) :
    (p ^ k * m).factorization p = k := by
  rw [Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) hm0, Finsupp.add_apply,
    Nat.factorization_pow, Finsupp.smul_apply, hp.factorization_self,
    Nat.factorization_eq_zero_of_not_dvd hm]
  simp

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

omit [Fintype F] [DecidableEq F] in
theorem mem_unipSL_or_of_mem_zuSL {y : SL(2, F)} (hy : y ∈ zuSL F) :
    y ∈ unipSL F ∨ -y ∈ unipSL F := by
  have he := zuSL_entry hy
  obtain ⟨h1, h2⟩ := hy
  rcases he with h | h
  · exact Or.inl ⟨h1, h, by rw [h2, h]⟩
  · exact Or.inr ⟨by simp [neg_apply_SL, h1], by simp [neg_apply_SL, h],
      by simp [neg_apply_SL, h2, h]⟩

theorem not_dvd_sq_sub_one {p q : ℕ} (hp : p.Prime) (hpq : p ∣ q) (hq : 1 ≤ q) :
    ¬ p ∣ q ^ 2 - 1 := by
  intro hd
  have h1 : p ∣ q ^ 2 := dvd_pow hpq two_ne_zero
  have := Nat.dvd_sub h1 hd
  rw [show q ^ 2 - (q ^ 2 - 1) = 1 by have := Nat.one_le_pow 2 q hq; omega] at this
  exact hp.one_lt.ne' (Nat.dvd_one.mp this)

/-- **The Borel clause.** -/
theorem borel_sum_eta (S : Setup F) {k : ℕ} (hqk : Fintype.card F = S.p ^ k)
    (hq5 : S.p ^ k % 8 = 5) (hq13 : 13 ≤ S.p ^ k) (B : Subgroup SL(2, F))
    (hB : Nat.card B = Fintype.card F * (Fintype.card F - 1)) [Fintype B] :
    ∑ b : B, eta S b * starRingEnd ℂ (eta S b) =
      (Fintype.card F : ℂ) * ((Fintype.card F : ℂ) - 1) := by
  classical
  haveI := Fact.mk S.hp
  have hqodd := S.hq_odd
  have hq1 : 1 ≤ Fintype.card F := Fintype.card_pos
  have hp2 : S.p ≠ 2 := by
    rintro h
    have := S.hpq
    rw [h] at this
    omega
  have hpodd : Odd S.p := S.hp.odd_of_ne_two hp2
  -- `−1 ∈ B`
  have hneg : (-1 : SL(2, F)) ∈ B := by
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    have h2 : 2 ∣ Nat.card B := by
      rw [hB]; exact Dvd.dvd.mul_left ⟨(Fintype.card F - 1) / 2, by omega⟩ _
    obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' 2 h2
    have hx' : orderOf (x : SL(2, F)) = 2 := by rw [Subgroup.orderOf_coe]; exact hx
    rcases eq_one_or_neg_one_of_orderOf_dvd_two S.h2 (dvd_of_eq hx') with h | h
    · rw [h, orderOf_one] at hx'; omega
    · rw [← h]; exact x.2
  -- `H = B / {±1}` and Dickson
  set H : Subgroup PSL(2, F) := B.map mk with hHdef
  have hH : 2 * Nat.card H = S.p ^ k * (S.p ^ k - 1) := by
    have := card_map_mk S.h2 B hneg
    rw [← hqk]; linarith
  have hFc : Nat.card F = S.p ^ k := by rw [Nat.card_eq_fintype_card, hqk]
  obtain ⟨E, hEn, hEa, hEc⟩ := exists_normal_elemAbelian_of_card_five hq13 hq5 hFc H hH
  set E' : Subgroup PSL(2, F) := E.map H.subtype with hE'def
  set Et : Subgroup SL(2, F) := E'.comap mk with hEtdef
  have hE'H : E' ≤ H := Subgroup.map_subtype_le E
  have hEtB : Et ≤ B := by
    intro g hg
    obtain ⟨b, hb, hbg⟩ := hE'H hg
    rcases (mk_eq_mk_iff b g).mp hbg with h | h
    · rw [h]; exact hb
    · rw [h, ← neg_one_mul]; exact B.mul_mem hneg hb
  have hnegEt : (-1 : SL(2, F)) ∈ Et := by
    show mk (-1) ∈ E'
    rw [mk_neg, map_one]; exact E'.one_mem
  have hEtc : Nat.card Et = 2 * Fintype.card F := by
    have h1 := card_map_mk S.h2 Et hnegEt
    have hm : Et.map mk = E' := Subgroup.map_comap_eq_self_of_surjective mk_surjective E'
    have hc : Nat.card E' = S.p ^ k := by
      have := Subgroup.card_map_of_injective (K := E) (Subgroup.subtype_injective H)
      rw [hEc] at this; exact this
    rw [hm, hc] at h1
    omega
  -- `|H/E| = (q − 1)/2`
  have hQ : Nat.card (H ⧸ E) = (Fintype.card F - 1) / 2 := by
    have := E.card_eq_card_quotient_mul_card_subgroup
    rw [hEc] at this
    have h3 : S.p ^ k * (2 * Nat.card (H ⧸ E)) = S.p ^ k * (S.p ^ k - 1) := by
      rw [← hH, this]; ring
    have h4 := Nat.eq_of_mul_eq_mul_left (by positivity) h3
    rw [hqk]; omega
  have hpd : Nat.Coprime S.p ((Fintype.card F - 1) / 2) := by
    rw [Nat.Prime.coprime_iff_not_dvd S.hp]
    intro hd
    have h' : S.p ∣ Fintype.card F - 1 := hd.trans (Nat.div_dvd_of_dvd ⟨(Fintype.card F - 1) / 2, by omega⟩)
    have := Nat.dvd_sub S.hpq h'
    rw [show Fintype.card F - (Fintype.card F - 1) = 1 by omega] at this
    exact S.hp.one_lt.ne' (Nat.dvd_one.mp this)
  -- the support of `η` on `B` lies in `Ẽ`
  have hsupp : ∀ b : SL(2, F), b ∈ B → eta S b ≠ 0 → b ∈ Et := by
    intro b hb hη
    by_cases hpm : b = 1 ∨ b = -1
    · rcases hpm with rfl | rfl
      · exact Et.one_mem
      · exact hnegEt
    push_neg at hpm
    have hord2 : orderOf b ≠ 2 := fun h => by
      rcases eq_one_or_neg_one_of_orderOf_dvd_two S.h2 (dvd_of_eq h) with h' | h'
      · exact hpm.1 h'
      · exact hpm.2 h'
    rcases conj_cases_SL S b with h | h | ⟨k', s, -, h⟩ | ⟨k', hk'⟩ | ⟨k', hk'⟩
    · exact absurd h hpm.1
    · exact absurd h hpm.2
    · have hu : unip s ^ S.p = 1 := by rw [unip_pow, S.hpF, zero_mul, unip_zero]
      have hb' : b = k' * (k'⁻¹ * b * k') * k'⁻¹ := by group
      have hpow : b ^ S.p = 1 ∨ b ^ S.p = -1 := by
        rcases h with h | h
        · left; rw [hb', h, conj_pow, hu]; group
        · right
          rw [hb', h, conj_pow, neg_pow, hpodd.neg_one_pow, hu, mul_one, mul_neg_one, neg_mul,
            mul_inv_cancel]
      have hmb : mk b ∈ H := ⟨b, hb, rfl⟩
      have hx : (⟨mk b, hmb⟩ : H) ∈ E := by
        set x : H := ⟨mk b, hmb⟩
        have hxp : x ^ S.p = 1 := by
          apply Subtype.ext
          show (mk b) ^ S.p = 1
          rw [← map_pow]
          rcases hpow with h | h <;> rw [h]
          · exact map_one _
          · rw [mk_neg, map_one]
        have h1' : orderOf (QuotientGroup.mk x : H ⧸ E) ∣ S.p := by
          apply orderOf_dvd_of_pow_eq_one
          rw [← QuotientGroup.mk_pow, hxp, QuotientGroup.mk_one]
        have h2' : orderOf (QuotientGroup.mk x : H ⧸ E) ∣ (Fintype.card F - 1) / 2 :=
          hQ ▸ orderOf_dvd_natCard _
        have : orderOf (QuotientGroup.mk x : H ⧸ E) = 1 := Nat.eq_one_of_dvd_coprimes hpd h1' h2'
        rwa [orderOf_eq_one_iff, QuotientGroup.eq_one_iff] at this
      exact ⟨_, hx, rfl⟩
    · exfalso
      apply hη
      apply eta_sub_one S hpm.1 hord2
      rw [← EvenChar.orderOf_conj' b k']
      exact orderOf_dvd_of_mem_splitSL hk'
    · exfalso
      have hd1 : orderOf b ∣ Fintype.card F + 1 := by
        rw [← EvenChar.orderOf_conj' b k']; exact orderOf_dvd_of_mem_nonsplitSL S hk'
      have hd2 : orderOf b ∣ Fintype.card F * (Fintype.card F - 1) := by
        rw [← hB, ← Subgroup.orderOf_mk b hb]; exact orderOf_dvd_natCard _
      have hcop : Nat.Coprime (orderOf b) (Fintype.card F) :=
        Nat.Coprime.coprime_dvd_left hd1 (by
          rw [Nat.coprime_comm, Nat.coprime_self_add_right]; exact Nat.coprime_one_right _)
      have hd3 := hcop.dvd_of_dvd_mul_left hd2
      rcases eq_one_or_neg_one_of_orderOf_dvd_two S.h2 (S.cop_sub_add _ hd3 hd1) with h | h
      · exact hpm.1 h
      · exact hpm.2 h
  -- `Ẽ` is a conjugate of `ZU`
  have hEtc' : Nat.card Et = S.p ^ k * 2 := by rw [hEtc, hqk, mul_comm]
  obtain ⟨P0⟩ := (Sylow.nonempty : Nonempty (Sylow S.p Et))
  have hP0 : Nat.card P0 = S.p ^ k := by
    rw [Sylow.card_eq_multiplicity, hEtc', factorization_pow_mul S.hp
      (fun h => hp2 ((Nat.prime_dvd_prime_iff_eq S.hp Nat.prime_two).mp h)) two_ne_zero]
  set P : Subgroup SL(2, F) := (P0 : Subgroup Et).map Et.subtype with hPdef
  have hPc : Nat.card P = S.p ^ k := by
    rw [hPdef, Subgroup.card_map_of_injective (Subgroup.subtype_injective _), hP0]
  have hGc : (Nat.card SL(2, F)).factorization S.p = k := by
    rw [PSL2Table.card_SL, hqk]
    exact factorization_pow_mul S.hp (not_dvd_sq_sub_one S.hp (dvd_pow_self _ (by
      rintro rfl; simp at hq13)) (Nat.one_le_pow _ _ S.hp.pos))
      (by have : 1 < (S.p ^ k) ^ 2 := Nat.one_lt_pow two_ne_zero (by omega); omega)
  let sP : Sylow S.p SL(2, F) := Sylow.ofCard P (by rw [hPc, hGc])
  let sU : Sylow S.p SL(2, F) := Sylow.ofCard (unipSL F) (by rw [card_unipSL, hGc, hqk])
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq SL(2, F) sU sP
  have hPU : ∀ u ∈ unipSL F, g * u * g⁻¹ ∈ P := by
    intro u hu
    have h1 : MulAut.conj g • u ∈ MulAut.conj g • (unipSL F) :=
      Subgroup.smul_mem_pointwise_smul _ _ _ hu
    change MulAut.conj g • u ∈ MulAut.conj g • (sU : Subgroup SL(2, F)) at h1
    rw [← Sylow.coe_subgroup_smul, hg] at h1
    exact h1
  have hPEt : P ≤ Et := Subgroup.map_subtype_le _
  have hφmem : ∀ y : zuSL F, g * (y : SL(2, F)) * g⁻¹ ∈ Et := by
    intro y
    rcases mem_unipSL_or_of_mem_zuSL y.2 with h | h
    · exact hPEt (hPU _ h)
    · have := Et.mul_mem hnegEt (hPEt (hPU _ h))
      simpa [neg_one_mul, mul_neg, neg_mul] using this
  let φ : zuSL F → Et := fun y => ⟨g * y * g⁻¹, hφmem y⟩
  have hφ : Function.Bijective φ := by
    rw [Fintype.bijective_iff_injective_and_card]
    refine ⟨fun y y' h => ?_, ?_⟩
    · have := congrArg Subtype.val h
      simp only [φ, mul_left_inj, mul_right_inj] at this
      exact Subtype.ext this
    · rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, card_zuSL S.h2, hEtc,
        Nat.card_eq_fintype_card]
  -- the sums
  set f : SL(2, F) → ℂ := fun x => eta S x * starRingEnd ℂ (eta S x) with hf
  have h1 : ∑ b : B, f b = ∑ x ∈ Finset.univ.filter (· ∈ B), f x :=
    (Finset.sum_subtype _ (fun x => by simp) f).symm
  have h2 : ∑ x ∈ Finset.univ.filter (· ∈ B), f x = ∑ x ∈ Finset.univ.filter (· ∈ Et), f x := by
    symm
    apply Finset.sum_subset
    · intro x hx
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
      exact hEtB hx
    · intro x hx hx'
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx hx'
      have : eta S x = 0 := by
        by_contra h; exact hx' (hsupp x hx h)
      simp [hf, this]
  have h3 : ∑ x ∈ Finset.univ.filter (· ∈ Et), f x = ∑ x : Et, f x :=
    Finset.sum_subtype _ (fun x => by simp) f
  have h4 : ∑ y : zuSL F, f (φ y) = ∑ x : Et, f x :=
    Fintype.sum_bijective φ hφ _ _ (fun _ => rfl)
  have h5 : ∀ y : zuSL F, f (φ y) = f y := by
    intro y
    simp only [hf, φ]
    have := eta_conj S (y : SL(2, F)) g⁻¹
    rw [inv_inv] at this
    rw [this]
  change ∑ b : B, f b = _
  rw [h1, h2, h3, ← h4, Finset.sum_congr rfl (fun y _ => h5 y)]
  exact sum_zuSL_eta S

end CDCompact.SL2Char
