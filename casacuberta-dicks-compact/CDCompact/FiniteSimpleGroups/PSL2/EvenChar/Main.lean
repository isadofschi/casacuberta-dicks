/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.EvenChar.Character

/-!
# `psl2EvenCharExt`: the degree `q − 1` character of `PSL₂(2ⁿ)`

Proof of `CDCompact.psl2EvenCharExt` (
[Dornhoff, Thm. 38.2], [SC25, Prop. 7.6]).

* `Character.lean` builds `θ = Ind_U ψ − Ind_{T'} β` on `SL₂(F)`, `F` finite of characteristic `2`,
  and proves it irreducible of degree `q − 1`, with `θ = 0` on nontrivial elements of order
  dividing `q − 1`, `θ = −1` on involutions, and `θ(g) ≠ 0 ⇒ g = 1`, `g² = 1` or `g^{q+1} = 1`.
* Here (`evenChar_of_char`): any such character of a group `G'` gives the representation of the
  statement on every `G ≅ G'` (unitarization `exists_unitary_of_mem_blocksIrr`). The **Borel
  clause** needs no subgroup structure: for `|B| = q(q − 1)`, `Σ_B |θ|² = |B|·⟨θ_B, θ_B⟩` is a
  multiple of `|B|` (`blocksInnerProduct_virtual_integer`), and it lies in `[(q−1)², (q−1)² + |B| − 1]`
  because `θ(b) ∈ {0, −1}` for `b ≠ 1` (no element of `B ∖ 1` has order dividing the coprime
  number `q + 1`); the only multiple of `|B|` in that interval is `|B|`.
* `SL₂(F) ≃* PSL₂(F)` in characteristic `2` (`slEquivPSL`, the centre `{±1}` is trivial).
-/

open Matrix CFSG CFSG.PSL2Table
open scoped MatrixGroups

namespace CDCompact

namespace EvenChar

/-- In characteristic `2`, `SL₂(F) → PSL₂(F)` is an isomorphism. -/
noncomputable def slEquivPSL (F : Type) [Field F] [CharP F 2] : SL(2, F) ≃* PSL(2, F) :=
  MulEquiv.ofBijective (mk : SL(2, F) →* PSL(2, F)) ⟨fun A B h => by
      rcases (mk_eq_mk_iff A B).mp h with h | h
      · exact h.symm
      · have : -A = A := by
          apply SL_ext <;> simp only [neg_apply_SL] <;> char2_close
        rw [h, this], mk_surjective⟩

theorem coprime_two_pow_add_one (n : ℕ) (hn : 1 ≤ n) :
    Nat.Coprime (2 ^ n + 1) (2 ^ n * (2 ^ n - 1)) := by
  have hq : 2 ≤ 2 ^ n := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  have hodd : Odd (2 ^ n + 1) := by
    refine ⟨2 ^ (n - 1), ?_⟩
    rw [← pow_succ', Nat.sub_add_cancel hn]
  refine Nat.Coprime.mul_right ?_ ?_
  · exact Nat.Coprime.pow_right n (Nat.coprime_two_right.mpr hodd)
  · have h1 := Nat.gcd_dvd_left (2 ^ n + 1) (2 ^ n - 1)
    have h2 := Nat.gcd_dvd_right (2 ^ n + 1) (2 ^ n - 1)
    have h3 : Nat.gcd (2 ^ n + 1) (2 ^ n - 1) ∣ 2 := by
      have := Nat.dvd_sub h1 h2
      rwa [show 2 ^ n + 1 - (2 ^ n - 1) = 2 by omega] at this
    rcases (Nat.dvd_prime Nat.prime_two).mp h3 with h | h
    · exact h
    · exfalso
      rw [h] at h1
      exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr h1)

/-- **Transport.** A character with the values of `θ` gives `psl2EvenCharExt`'s representation on
every group isomorphic to its group. -/
theorem evenChar_of_char {G' : Type} [Group G'] [Fintype G'] {n : ℕ} (hn : 2 ≤ n) (χ : G' → ℂ)
    (hχ : χ ∈ BlocksIrr G') (h1 : χ 1 = ((2 ^ n - 1 : ℕ) : ℂ))
    (hzero : ∀ g : G', g ≠ 1 → orderOf g ∣ 2 ^ n - 1 → χ g = 0)
    (hinv : ∀ g : G', orderOf g = 2 → χ g = -1)
    (hsupp : ∀ g : G', χ g ≠ 0 → g = 1 ∨ orderOf g = 2 ∨ orderOf g ∣ 2 ^ n + 1)
    (G : Type) [Group G] [Fintype G] (e : G ≃* G') :
    ∃ ρ : G →* U (2 ^ n - 1),
      (∑ g : G, ‖utr (ρ g)‖ ^ 2 = (Fintype.card G : ℝ)) ∧
      (∀ B : Subgroup G, Nat.card B = 2 ^ n * (2 ^ n - 1) →
        ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = (Nat.card B : ℝ)) ∧
      (∀ g : G, g ≠ 1 → orderOf g ∣ 2 ^ n - 1 → utr (ρ g) = 0) ∧
      (∀ g : G, orderOf g = 2 → utr (ρ g) = -1) := by
  classical
  obtain ⟨ρ0, hρ0⟩ := exists_unitary_of_mem_blocksIrr hχ h1
  have hnormsq : ∀ z : ℂ, z * starRingEnd ℂ z = ((‖z‖ ^ 2 : ℝ) : ℂ) := fun z => by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
  refine ⟨ρ0.comp e.toMonoidHom, ?_, ?_, ?_, ?_⟩
  · -- `Σ |χ|² = |G|`
    have hn' := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hχ
    simp only [CFSG.BlocksInnerProduct] at hn'
    have hsum : ∑ x : G', χ x * starRingEnd ℂ (χ x) = Nat.card G' := by
      have hc : (Nat.card G' : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
      field_simp at hn'
      linear_combination hn'
    have hsumR : ∑ x : G', ‖χ x‖ ^ 2 = (Nat.card G' : ℝ) := by
      simp only [hnormsq] at hsum
      exact_mod_cast hsum
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    show ∑ x, ‖χ (e x)‖ ^ 2 = _
    rw [Fintype.sum_equiv e.toEquiv (fun x => ‖χ (e x)‖ ^ 2) (fun x => ‖χ x‖ ^ 2)
        (fun _ => rfl),
      show (Fintype.card G : ℝ) = Nat.card G' by
        rw [← Nat.card_eq_fintype_card, Nat.card_congr e.toEquiv]]
    convert hsumR
  · -- the Borel clause, by integrality of `⟨χ_B, χ_B⟩`
    intro B hB
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    rw [finsum_eq_sum_of_fintype]
    let f : B → ℂ := fun b => χ (e b)
    have hf : f ∈ BlocksVChar B :=
      blocksVChar_restrict B (blocksVChar_comp e.toMonoidHom (AddSubgroup.subset_closure hχ))
    obtain ⟨m, hm⟩ := blocksInnerProduct_virtual_integer hf hf
    simp only [BlocksInnerProduct] at hm
    have hBpos : (0 : ℝ) < Nat.card B := by exact_mod_cast Nat.card_pos
    have hsum : ∑ b : B, ‖f b‖ ^ 2 = (Nat.card B : ℝ) * m := by
      have hc : (Nat.card B : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
      have h' : ∑ b : B, f b * starRingEnd ℂ (f b) = (Nat.card B : ℂ) * m := by
        field_simp at hm
        linear_combination hm
      simp only [hnormsq] at h'
      exact_mod_cast h'
    change ∑ b : B, ‖f b‖ ^ 2 = _
    have hq1 : (1 : ℕ) ≤ 2 ^ n := Nat.one_le_two_pow
    have hq4 : (4 : ℕ) ≤ 2 ^ n := by
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
    set Q : ℝ := ((2 ^ n : ℕ) : ℝ) with hQ
    have hQ4 : (4 : ℝ) ≤ Q := by rw [hQ]; exact_mod_cast hq4
    have hBc : (Nat.card B : ℝ) = Q * (Q - 1) := by
      rw [hB, Nat.cast_mul, Nat.cast_sub hq1, hQ]; push_cast; ring
    have hf1 : ‖f 1‖ ^ 2 = (Q - 1) ^ 2 := by
      simp only [f, OneMemClass.coe_one, map_one, h1]
      rw [Complex.norm_natCast, Nat.cast_sub hq1, hQ]
      push_cast; ring
    have hle1 : ∀ b : B, b ≠ 1 → ‖f b‖ ^ 2 ≤ 1 := by
      intro b hb
      by_cases h0 : f b = 0
      · rw [h0, norm_zero]; norm_num
      · rcases hsupp (e b) h0 with h | h | h
        · exact absurd (Subtype.ext (e.injective (by rw [h]; simp))) hb
        · simp only [f, hinv _ h, norm_neg, norm_one]; norm_num
        · exfalso
          rw [MulEquiv.orderOf_eq, Subgroup.orderOf_coe] at h
          have hdB : orderOf b ∣ Nat.card B := orderOf_dvd_natCard b
          rw [hB] at hdB
          exact hb (orderOf_eq_one_iff.mp
            (Nat.eq_one_of_dvd_coprimes (coprime_two_pow_add_one n (by omega)) h hdB))
    have hsplit := Finset.add_sum_erase Finset.univ (fun b : B => ‖f b‖ ^ 2)
      (Finset.mem_univ 1)
    have hup : ∑ b ∈ Finset.univ.erase (1 : B), ‖f b‖ ^ 2 ≤ (Nat.card B : ℝ) - 1 := by
      calc ∑ b ∈ Finset.univ.erase (1 : B), ‖f b‖ ^ 2
          ≤ ∑ b ∈ Finset.univ.erase (1 : B), (1 : ℝ) :=
            Finset.sum_le_sum (fun b hb => hle1 b (Finset.ne_of_mem_erase hb))
        _ = (Nat.card B : ℝ) - 1 := by
            rw [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ,
              nsmul_eq_mul, mul_one, Nat.card_eq_fintype_card,
              Nat.cast_sub Fintype.card_pos]
            simp
    have hlow : 0 ≤ ∑ b ∈ Finset.univ.erase (1 : B), ‖f b‖ ^ 2 :=
      Finset.sum_nonneg (fun _ _ => by positivity)
    rw [← hsplit, hf1] at hsum
    have hm1 : m = 1 := by
      have hA : (0 : ℝ) < (Nat.card B : ℝ) * m := by
        rw [← hsum]; nlinarith
      have hB2 : (Nat.card B : ℝ) * m < (Nat.card B : ℝ) * 2 := by
        rw [← hsum, hBc]; nlinarith
      have hm0 : (0 : ℝ) < m := pos_of_mul_pos_right hA hBpos.le
      have hm2 : (m : ℝ) < 2 := lt_of_mul_lt_mul_left hB2 hBpos.le
      have : (0 : ℤ) < m := by exact_mod_cast hm0
      have : m < (2 : ℤ) := by exact_mod_cast hm2
      omega
    rw [← hsplit, hf1]
    rw [hsum, hm1]
    push_cast; ring
  · intro g hg1 hgo
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    exact hzero (e g) (by simpa using hg1) (by rwa [MulEquiv.orderOf_eq])
  · intro g hg
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    exact hinv (e g) (by rwa [MulEquiv.orderOf_eq])

end EvenChar

/-- **Character of degree `q − 1` of `PSL₂(2ⁿ)`** ([Dornhoff, Thm. 38.2]; [SC25, Prop. 7.6]):
a unitary representation whose character is irreducible (`Σ_g |χ(g)|² = |G|`), irreducible on
every subgroup of the order of a Borel subgroup, `0` on the nontrivial elements of order dividing
`q − 1` and `−1` on the involutions; for every `G ≅ PSL₂(2ⁿ)`, `n ≥ 2`. -/
theorem psl2EvenCharExt :
    ∀ (G : Type) [Group G] [Fintype G] (n : ℕ), 2 ≤ n → IsPSL2 G 2 n →
      ∃ ρ : G →* U (2 ^ n - 1),
        (∑ g : G, ‖utr (ρ g)‖ ^ 2 = (Fintype.card G : ℝ)) ∧
        (∀ B : Subgroup G, Nat.card B = 2 ^ n * (2 ^ n - 1) →
          ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = (Nat.card B : ℝ)) ∧
        (∀ g : G, g ≠ 1 → orderOf g ∣ 2 ^ n - 1 → utr (ρ g) = 0) ∧
        (∀ g : G, orderOf g = 2 → utr (ρ g) = -1) := by
  intro G _ _ n hn hG
  obtain ⟨hp, ⟨e⟩⟩ := hG
  haveI : Fact (Nat.Prime 2) := ⟨hp⟩
  have hn0 : n ≠ 0 := by omega
  letI : Fintype (GaloisField 2 n) := Fintype.ofFinite _
  classical
  have hcard : Fintype.card (GaloisField 2 n) = 2 ^ n := by
    rw [← Nat.card_eq_fintype_card, GaloisField.card 2 n hn0]
  obtain ⟨χ, hχ, h1, hz, hi, hs⟩ := EvenChar.exists_evenChar_SL2 (F := GaloisField 2 n)
  rw [hcard] at h1 hz hs
  refine EvenChar.evenChar_of_char hn χ hχ ?_ hz hi hs G
    (e.trans (EvenChar.slEquivPSL (GaloisField 2 n)).symm)
  rw [h1, Nat.cast_sub Nat.one_le_two_pow]
  push_cast; ring

end CDCompact
