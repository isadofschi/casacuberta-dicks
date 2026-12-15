/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Tori
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Even.L2
import CFSG.VendorCompat.Walter.Main
import CFSG.Walter.J1Props.Elt
import CDCompact.Shared.NumberTheory.ThreePowModEight

/-!
# Identifying the socle of a non-local coatom

Let `T` be a nonabelian simple subgroup of a group `G` with `ReeAx G m` (`G ≅ ²G₂(q)`,
`q = 3^(2m+1)`, `m ≥ 1`). Then:

* `ReeAx.sq_eq_one_of_isPGroup`: every `2`-subgroup of `G` has exponent `≤ 2` (it lies in a Sylow
  `2`-subgroup, of order `8`, which is elementary abelian by `ReeAx.elem_of_card_eight`); hence the
  Sylow `2`-subgroups of `T` are commutative (`isMulCommutative_sylow_two`);
* `ReeAx.not_five_dvd`: `5 ∤ |G| = q³(q³+1)(q−1)` (`q ≡ 2, 3 (mod 5)`);
* `simple_subgroup_cases` (Walter's theorem, vendored `CFSG.Walter.walter_vendor`, plus the cheap
  exclusions): `T ≅ L₂(8)`, or `T ≅ L₂(3^k)` with `k ≥ 3` odd, or `T ≅ L₂(p^f)` with `p ≥ 7`,
  `p^f ≡ ±3 (mod 8)` and `p^f ∣ (q³+1)(q−1)`, or `T ≅ ²G₂(K)` (Axiom's `reeGamma`). Excluded:
  `L₂(4)` and `J₁` (`5` divides their orders), `L₂(2^f)` with `f ≥ 4` (`16 ∣ |T|`), `L₂(5^f)`.

The four remaining cases are `L₂(8)` (`L28.reeSocleL28Case`), `L₂(3^k)` (`reeSocleL2ThreeCase`),
`L₂(p^f)` (`reeSocleL2PCase`) and `²G₂(K)` (`reeSocleReeCase`); the dispatch is `reeNonLocalExt` in
`Assembly.lean`.

## References

* J. H. Walter, *The characterization of finite groups with abelian Sylow 2-subgroups*, Ann. of
  Math. (2) 89 (1969), 405–514.
-/

open TauCeti CDCompact.RankOne CDCompact.ReeStdProof
open CFSG.LieType.Ree
open scoped MatrixGroups

namespace CDCompact.ReeKleidman

/-! ### Arithmetic -/

lemma rq_mod_five (m : ℕ) : rq m % 5 = 3 ∨ rq m % 5 = 2 := by
  induction m with
  | zero => left; rfl
  | succ n ih =>
    have e : rq (n + 1) = rq n * 9 := by
      rw [rq, rq, show 2 * (n + 1) + 1 = 2 * n + 1 + 2 by ring, pow_add]
      norm_num
    rw [e, Nat.mul_mod]
    rcases ih with h | h <;> rw [h] <;> norm_num

/-- `5 ∤ q³(q³+1)(q−1)` for `q = 3^(2m+1)`. -/
lemma not_five_dvd_card (m : ℕ) : ¬ 5 ∣ rq m ^ 3 * (rq m ^ 3 + 1) * (rq m - 1) := by
  have hq1 : 1 ≤ rq m := Nat.one_le_pow _ _ (by norm_num)
  have hsub : (rq m - 1) % 5 = (rq m % 5 + 4) % 5 := by omega
  rw [Nat.dvd_iff_mod_eq_zero, Nat.mul_mod, Nat.mul_mod (rq m ^ 3), Nat.add_mod (rq m ^ 3),
    Nat.pow_mod, hsub]
  rcases rq_mod_five m with h | h <;> rw [h] <;> norm_num

/-! ### `2`-subgroups and the order of `G` -/

section Ambient

variable {G : Type} [Group G] {m : ℕ}

/-- `5 ∤ |²G₂(q)|`. -/
lemma ReeAx.not_five_dvd (hA : ReeAx G m) : ¬ 5 ∣ Nat.card G := by
  rw [hA.card_G]; exact not_five_dvd_card m

/-- Every `2`-subgroup of `²G₂(q)` has exponent `≤ 2`. -/
lemma ReeAx.sq_eq_one_of_isPGroup (hA : ReeAx G m) (P : Subgroup G) (hP : IsPGroup 2 P) :
    ∀ x ∈ P, x ^ 2 = 1 := by
  have := hA.finite
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨Q, hPQ⟩ := hP.exists_le_sylow
  obtain ⟨k, hk, hk2⟩ := hA.card_eq_eight_mul
  have hk0 : k ≠ 0 := by rintro rfl; exact hk2 (dvd_zero 2)
  have hQ : Nat.card (Q : Subgroup G) = 8 := by
    rw [Q.card_eq_multiplicity, hk, Nat.factorization_mul (by norm_num) hk0, Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd hk2, show (8 : ℕ) = 2 ^ 3 by norm_num,
      Nat.Prime.factorization_pow Nat.prime_two]
    simp
  intro x hx
  exact hA.elem_of_card_eight Q hQ x (hPQ hx)

/-- The Sylow `2`-subgroups of a subgroup `T` of `²G₂(q)` are commutative (indeed elementary
abelian). -/
lemma ReeAx.isMulCommutative_sylow_two (hA : ReeAx G m) (T : Subgroup G) (P : Sylow 2 T) :
    IsMulCommutative (P : Subgroup T) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hsq : ∀ y : (P : Subgroup T), y ^ 2 = 1 := by
    intro y
    have h := ReeAx.sq_eq_one_of_isPGroup hA ((P : Subgroup T).map T.subtype)
      (P.isPGroup.map T.subtype) ((y : T) : G) ⟨y, y.2, rfl⟩
    apply Subtype.ext; apply Subtype.ext
    simpa using h
  have hinv : ∀ y : (P : Subgroup T), y⁻¹ = y := fun y =>
    inv_eq_of_mul_eq_one_right (by rw [← sq]; exact hsq y)
  refine IsMulCommutative.of_comm fun a b => ?_
  calc a * b = (a * b)⁻¹ := (hinv _).symm
    _ = b⁻¹ * a⁻¹ := mul_inv_rev a b
    _ = b * a := by rw [hinv, hinv]

/-- **The nonabelian simple subgroups of `²G₂(q)`** (Walter's theorem plus the
exclusions by `16 ∤ |G|`, `5 ∤ |G|` and Lagrange). -/
theorem simple_subgroup_cases (hA : ReeAx G m) (T : Subgroup G) (hTs : IsSimpleGroup T)
    (hnab : ∃ x y : T, x * y ≠ y * x) :
    Nonempty (T ≃* PSL(2, GaloisField 2 3)) ∨
    (∃ k : ℕ, Odd k ∧ 3 ≤ k ∧ Nonempty (T ≃* PSL(2, GaloisField 3 k))) ∨
    (∃ p f : ℕ, ∃ _ : Fact p.Prime, 7 ≤ p ∧ 0 < f ∧ (p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) ∧
      p ^ f ∣ (rq m ^ 3 + 1) * (rq m - 1) ∧ Nonempty (T ≃* PSL(2, GaloisField p f))) ∨
    (∃ (a : ℕ) (K : Type) (_ : Field K) (_ : Finite K) (_ : CharP K ReeTag.G2.prime),
      1 ≤ a ∧ Nat.card K = 3 ^ (2 * a + 1) ∧ Nonempty (T ≃* ReeTag.G2.reeGamma K a)) := by
  have := hA.finite
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hTG : Nat.card T ∣ Nat.card G := Subgroup.card_subgroup_dvd_card T
  have h5 : ¬ 5 ∣ Nat.card T := fun h => ReeAx.not_five_dvd hA (h.trans hTG)
  have h16 : ¬ 16 ∣ Nat.card T := fun h => hA.not_sixteen_dvd (h.trans hTG)
  let P : Sylow 2 T := default
  rcases CFSG.Walter.walter_vendor T hnab P (ReeAx.isMulCommutative_sylow_two hA T P) with
    ⟨f, hf, ⟨e⟩⟩ | ⟨p, f, hp, hodd, hf, hp5, hp8, ⟨e⟩⟩ | hR | hJ
  · -- `L₂(2^f)`
    have hc : Nat.card T = 2 ^ f * (2 ^ (2 * f) - 1) := by
      rw [Nat.card_congr e.toEquiv, CDCompact.HartleyCover.Even.card_psl2_two (by omega)]
    rcases (show f = 2 ∨ f = 3 ∨ 4 ≤ f by omega) with rfl | rfl | h4
    · exact absurd (by rw [hc]; norm_num) h5
    · exact Or.inl ⟨e⟩
    · refine absurd ?_ h16
      rw [hc]
      exact Dvd.dvd.mul_right (show 16 ∣ 2 ^ f from
        (show 16 = 2 ^ 4 by norm_num) ▸ Nat.pow_dvd_pow 2 h4) _
  · -- `L₂(p^f)`, `p` odd
    have hpT : p ^ f ∣ Nat.card T := by
      have h := PSL2.card_PSL_galois p f hf.ne'
      rw [← Nat.card_congr e.toEquiv] at h
      have h1 : p ^ f ∣ Nat.card T * 2 :=
        (Dvd.intro _ h.symm).trans (mul_dvd_mul_left _ (Nat.gcd_dvd_left 2 _))
      exact (Nat.Coprime.pow_left f (Nat.coprime_two_right.mpr hodd)).dvd_of_dvd_mul_right h1
    have hpG : p ^ f ∣ rq m ^ 3 * ((rq m ^ 3 + 1) * (rq m - 1)) := by
      rw [← mul_assoc, ← hA.card_G]; exact hpT.trans hTG
    have hp55 : p ≠ 5 := by
      rintro rfl
      exact h5 ((dvd_pow_self 5 hf.ne').trans hpT)
    by_cases hp3 : p = 3
    · subst hp3
      rcases Nat.even_or_odd f with hfe | hfo
      · have h := Nat.three_pow_mod_eight_of_even hfe
        omega
      · have : f ≠ 1 := by rintro rfl; omega
        exact Or.inr (Or.inl ⟨f, hfo, by obtain ⟨t, rfl⟩ := hfo; omega, ⟨e⟩⟩)
    · have hcop : Nat.Coprime (p ^ f) (rq m ^ 3) := by
        rw [rq, ← pow_mul]
        exact Nat.Coprime.pow _ _ ((Nat.coprime_primes hp.out Nat.prime_three).mpr hp3)
      have hp7 : 7 ≤ p := by
        have h2 := hp.out.two_le
        obtain ⟨r, rfl⟩ := hodd
        rcases (show r = 1 ∨ r = 2 ∨ 3 ≤ r by omega) with rfl | rfl | h
        · exact absurd rfl hp3
        · exact absurd rfl hp55
        · omega
      exact Or.inr (Or.inr (Or.inl ⟨p, f, hp, hp7, hf, hp8, hcop.dvd_of_dvd_mul_left hpG, ⟨e⟩⟩))
  · exact Or.inr (Or.inr (Or.inr hR))
  · -- `J₁`
    exfalso
    obtain ⟨e⟩ := hJ
    apply h5
    rw [Nat.card_congr e.toEquiv, CFSG.Walter.J1Props.card_walterJ1]
    norm_num

end Ambient

end CDCompact.ReeKleidman
