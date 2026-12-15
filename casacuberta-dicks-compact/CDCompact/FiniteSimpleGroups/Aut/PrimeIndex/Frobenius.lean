/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.FieldAut

/-!
# Frobenius powers of `𝔽_{p^k}` and the subfield subgroups `PSL₂(p^j) ≤ PSL₂(p^k)`

`𝔽 = GaloisField p k`.

* `frobPow j : x ↦ x^{p^j}` as a ring automorphism; `card_ringAut`: `|Aut 𝔽| = k`;
* `orderOf_frobPow`: for a prime `r ∣ k`, `frobPow (k/r)` has order `r`;
  `eq_zpowers_frobPow`: it generates the unique subgroup of order `r` of the cyclic group `Aut 𝔽`;
* `inclK K : PSL₂(K) ↪ PSL₂(𝔽)` (injective, image in `G ∩ PGL₂(K)`), and
  `subfieldSubgroupEquiv`: `G0 j ≅ PSL₂(p^j)` when `p = 2` or `k/j` is odd.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open CFSG.GorensteinWalter
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open PSL2

/-! ### The inclusion `PSL₂(K) → PSL₂(F)` -/

section Incl

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F] (K : Subfield F)

theorem map_center_le :
    Subgroup.center SL(2, K) ≤
      (Subgroup.center SL(2, F)).comap (Matrix.SpecialLinearGroup.map K.subtype) := by
  intro A hA
  rw [Matrix.SpecialLinearGroup.mem_center_iff] at hA
  obtain ⟨c, hc, hA⟩ := hA
  rw [Subgroup.mem_comap, Matrix.SpecialLinearGroup.mem_center_iff]
  refine ⟨(c : F), by have := congrArg Subtype.val hc; simpa using this, ?_⟩
  ext i j
  simp only [Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply, Matrix.map_apply,
    Subfield.coe_subtype, ← hA]
  simp [Matrix.scalar_apply, Matrix.diagonal_apply]
  split_ifs <;> simp

/-- `PSL₂(K) → PSL₂(F)` induced by the inclusion `K ⊆ F`. -/
def inclK : PSL(2, K) →* PSL(2, F) :=
  QuotientGroup.map _ _ (Matrix.SpecialLinearGroup.map K.subtype) (map_center_le K)

theorem inclK_mk (A : SL(2, K)) :
    inclK K (A : PSL(2, K)) = ((Matrix.SpecialLinearGroup.map K.subtype A : SL(2, F)) : PSL(2, F)) :=
  rfl

theorem inclK_injective : Function.Injective (inclK K) := by
  classical
  have := Fintype.ofFinite K
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro x hx
  obtain ⟨A, rfl⟩ := QuotientGroup.mk_surjective x
  rw [MonoidHom.mem_ker, inclK_mk, mk_eq_one_iff, mem_center_SL_iff] at hx
  rw [Subgroup.mem_bot, mk_eq_one_iff, mem_center_SL_iff]
  rcases hx with h | h
  · left
    ext i j
    have := congrArg (fun B : SL(2, F) => B i j) h
    simp only [Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply,
      Matrix.map_apply, Subfield.coe_subtype] at this
    rw [this]
    simp [Matrix.one_apply]
    split_ifs <;> simp
  · right
    ext i j
    have := congrArg (fun B : SL(2, F) => B i j) h
    simp only [Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply,
      Matrix.map_apply, Subfield.coe_subtype] at this
    rw [this]
    simp [Matrix.one_apply]
    split_ifs <;> simp

theorem inclK_range_le : (inclK K).range ≤ subfieldSubgroup K := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨A, rfl⟩ := QuotientGroup.mk_surjective x
  rw [inclK_mk]
  exact mk_mem_subfieldSubgroup_of_entries K fun i j => by
    simp only [Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply,
      Matrix.map_apply, Subfield.coe_subtype]
    exact (A i j).2

end Incl

section Galois

variable {p k : ℕ} [hp : Fact p.Prime] [Fintype (GaloisField p k)] [DecidableEq (GaloisField p k)]

local notation "𝔽" => GaloisField p k

/-- The field automorphism `x ↦ x^{p^j}` of `𝔽 = 𝔽_{p^k}`. -/
def frobPow (j : ℕ) : 𝔽 ≃+* 𝔽 :=
  RingEquiv.ofBijective (iterateFrobenius 𝔽 p j)
    (Finite.injective_iff_bijective.mp (iterateFrobenius 𝔽 p j).injective)

theorem frobPow_apply (j : ℕ) (x : 𝔽) : frobPow j x = x ^ p ^ j := rfl

theorem frobPow_apply' (j : ℕ) (x : 𝔽) : frobPow j x = x ^ ringChar 𝔽 ^ j := by
  rw [GaloisField.ringChar_eq]; rfl

theorem frobPow_pow_apply (j n : ℕ) (x : 𝔽) : (frobPow j ^ n) x = x ^ p ^ (j * n) := by
  induction n with
  | zero => simp
  | succ n ih => rw [ringEquiv_pow_apply, ih, frobPow_apply, ← pow_mul, ← pow_add, mul_add,
      mul_one, add_comm]

/-- `|Aut(𝔽_{p^k})| = k`. -/
theorem card_ringAut (hk : k ≠ 0) : Nat.card (𝔽 ≃+* 𝔽) = k := by
  let e : (𝔽 ≃+* 𝔽) ≃ (𝔽 ≃ₐ[ZMod p] 𝔽) :=
    { toFun := fun σ => AlgEquiv.ofRingEquiv (f := σ) (by
        intro x
        have h : (σ.toRingHom.comp (algebraMap (ZMod p) 𝔽) : ZMod p →+* 𝔽) =
            algebraMap (ZMod p) 𝔽 := RingHom.ext_zmod _ _
        exact DFunLike.congr_fun h x)
      invFun := fun σ => σ.toRingEquiv
      left_inv := fun σ => by ext x; rfl
      right_inv := fun σ => by ext x; rfl }
  have hb := FiniteField.bijective_frobeniusAlgEquivOfAlgebraic_pow (ZMod p) 𝔽
  rw [Nat.card_congr e, ← Nat.card_congr (Equiv.ofBijective _ hb), Nat.card_eq_fintype_card,
    Fintype.card_fin, GaloisField.finrank p hk]

theorem dvd_of_card_subgroup {R : Subgroup (𝔽 ≃+* 𝔽)} (hk : k ≠ 0) : Nat.card R ∣ k := by
  have := Subgroup.card_subgroup_dvd_card R
  rwa [card_ringAut hk] at this

theorem frobPow_pow_eq_one {r : ℕ} (hrk : r ∣ k) (hk : k ≠ 0) :
    (frobPow (k / r) : 𝔽 ≃+* 𝔽) ^ r = 1 := by
  ext x
  rw [frobPow_pow_apply, Nat.div_mul_cancel hrk]
  change _ = x
  have := FiniteField.pow_card x
  rwa [GaloisField.fintype_card p k hk] at this

theorem orderOf_frobPow {r : ℕ} (hr : r.Prime) (hrk : r ∣ k) (hk : k ≠ 0) :
    orderOf (frobPow (k / r) : 𝔽 ≃+* 𝔽) = r := by
  haveI := Fact.mk hr
  apply orderOf_eq_prime (frobPow_pow_eq_one hrk hk)
  intro h1
  have hj : k / r ≠ 0 := (Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hk) hrk) hr.pos).ne'
  have hcard := card_subfieldPow_galoisField p k (k / r) hk hj (Nat.div_dvd_of_dvd hrk)
  have htop : (subfieldPow (F := 𝔽) (k / r) : Set 𝔽) = Set.univ := by
    ext x
    simp only [SetLike.mem_coe, Set.mem_univ, iff_true, mem_subfieldPow_iff]
    rw [← frobPow_apply', h1]; rfl
  have : Nat.card (subfieldPow (F := 𝔽) (k / r)) = p ^ k := by
    rw [← SetLike.coe_sort_coe, htop, Nat.card_univ, Nat.card_eq_fintype_card,
      GaloisField.fintype_card p k hk]
  rw [hcard] at this
  have hlt : k / r < k := Nat.div_lt_self (Nat.pos_of_ne_zero hk) hr.one_lt
  exact absurd (Nat.pow_right_injective hp.out.two_le this) hlt.ne

/-- In the cyclic group `Aut 𝔽`, the subgroup of prime order `r` is `⟨frobPow (k/r)⟩`. -/
theorem eq_zpowers_frobPow {R : Subgroup (𝔽 ≃+* 𝔽)} {r : ℕ} (hr : r.Prime) (hR : Nat.card R = r)
    (hk : k ≠ 0) : r ∣ k ∧ R = Subgroup.zpowers (frobPow (k / r)) := by
  have hrk : r ∣ k := hR ▸ dvd_of_card_subgroup hk
  refine ⟨hrk, ?_⟩
  haveI := CFSG.ComponentClassification.CatalogueSchreierLinearTwo.fieldAut_isCyclic 𝔽
  haveI : Finite (𝔽 ≃+* 𝔽) := Finite.of_injective (fun σ : 𝔽 ≃+* 𝔽 => (σ : 𝔽 → 𝔽))
    DFunLike.coe_injective
  rw [IsCyclic.subgroup_eq_iff_card_eq, Nat.card_zpowers, orderOf_frobPow hr hrk hk, hR]

/-! ### `G0 j ≅ PSL₂(p^j)` -/

/-- **`G0 j ≅ PSL₂(p^j)`** when `p = 2` or `k / j` is odd (then `G ∩ PGL₂(p^j)` is the image of
`SL₂(p^j)`). -/
theorem subfieldSubgroupEquiv (h4 : 4 ≤ p ^ k) {j : ℕ} (hj : 1 ≤ j) (hjk : j ∣ k)
    (hδ : ¬ (p ≠ 2 ∧ (k / j) % 2 = 0)) :
    Nonempty (subfieldSubgroup (subfieldPow (F := 𝔽) j) ≃* PSL(2, GaloisField p j)) := by
  classical
  set K := subfieldPow (F := 𝔽) j
  have := Fintype.ofFinite K
  have hK := card_K h4 hj hjk
  have hG := card_G0' h4 hj hjk
  rw [subDelta_eq, if_neg hδ, PSL2.G0] at hG
  have hP := card_PSL (F := K)
  rw [← Nat.card_eq_fintype_card, hK] at hP
  have hcard : Nat.card (inclK K).range = Nat.card (subfieldSubgroup K) := by
    rw [← Nat.card_congr (MonoidHom.ofInjective (inclK_injective K)).toEquiv]
    have hpos := gcd_two_pos (p ^ j - 1)
    apply Nat.eq_of_mul_eq_mul_right hpos
    rw [hP, hG, mul_comm 2 j, pow_mul]
  have heq : (inclK K).range = subfieldSubgroup K :=
    Subgroup.eq_of_le_of_card_ge (inclK_range_le K) hcard.ge
  let _ := Fintype.ofFinite (GaloisField p j)
  have hKc : Fintype.card K = Fintype.card (GaloisField p j) := by
    rw [← Nat.card_eq_fintype_card, hK, GaloisField.fintype_card p j (by omega)]
  have fK : K ≃+* GaloisField p j := FiniteField.ringEquivOfCardEq hKc
  exact ⟨((MulEquiv.subgroupCongr heq).symm.trans
    (MonoidHom.ofInjective (inclK_injective K)).symm).trans (psl2RingEquiv fK)⟩

end Galois

end CDCompact.AutPrimeIndex

end
