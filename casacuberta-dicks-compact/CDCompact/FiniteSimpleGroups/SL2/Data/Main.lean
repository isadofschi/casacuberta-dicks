/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.SL2Data
import CFSG.CharacterTheory.PSL2Table.Basic
import CFSG.Dihedral.Glauberman.DicksonMaxList

/-!
# `sl2DataExt`: the lift of `PSL2OddData` to `SL₂(q)`, `q ≡ 5 mod 8`

Proof of `CDCompact.sl2DataExt`.

* §1 (group theory, `sl2Data_of_dihedral`): given `π : Ĝ ↠ G` with kernel `{1, z}`, `z` central
  and the unique involution, and `D.Dp ≃* D_m` dihedral with `m` odd, `2m = q + 1`, the subgroup
  `Cp = ⟨h z⟩` (`h` a lift of order `m` of the rotation `r 1`) is cyclic of order `q + 1`, and every
  element of `D.Dp.comap π` off `Cp` maps to a reflection, so its square is `z` and its order `4`.
* §2 (`SL₂`): `A² = 1` in `SL₂(F)`, `2 ≠ 0`, forces `A = ±1`.
* §3 (Dickson, `dihedral_of_card`): a subgroup of `PSL₂(q)` of order `q + 1`, `q = pᵏ ≡ 5 mod 8`,
  `q > 5`, is dihedral (vendored `dickson_psl2_subgroup_list`; every other row is excluded by its
  order).
* §4: `sl2DataExt`, with `π` = isomorphisms composed with `SL₂ → PSL₂` and `z = −1`.
-/

open Matrix
open scoped MatrixGroups

namespace CDCompact

namespace SL2DataProof

/-! ### §1. Group theory -/

/-- In a group, `x ∈ ⟨z⟩` with `z` of order `2` iff `x = 1 ∨ x = z`. -/
theorem mem_zpowers_of_orderOf_two {Ĝ : Type} [Group Ĝ] {z : Ĝ} (hz : orderOf z = 2) (x : Ĝ) :
    x ∈ Subgroup.zpowers z ↔ x = 1 ∨ x = z := by
  constructor
  · intro hx
    obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    rw [← zpow_mod_orderOf, hz]
    push_cast
    rcases Int.emod_two_eq_zero_or_one i with h | h <;> simp [h]
  · rintro (rfl | rfl)
    · exact Subgroup.one_mem _
    · exact Subgroup.mem_zpowers _

variable {Ĝ G : Type} [Group Ĝ] [Group G] {p q : ℕ}

/-- **The group-theoretic core.** -/
theorem sl2Data_of_dihedral (D : OSExamples.PSL2OddData G p q) (π : Ĝ →* G)
    (surj : Function.Surjective π) (z : Ĝ) (order_z : orderOf z = 2)
    (hker : ∀ x, π x = 1 ↔ x = 1 ∨ x = z) (hcent : ∀ g, g * z = z * g)
    (inv_unique : ∀ g : Ĝ, orderOf g = 2 → g = z) (m : ℕ) (hm : q + 1 = 2 * m)
    (hmodd : Odd m) (e : D.Dp ≃* DihedralGroup m) : Nonempty (OSExamples.SL2Data Ĝ D) := by
  classical
  have : NeZero m := ⟨by rintro rfl; obtain ⟨j, hj⟩ := hmodd; omega⟩
  have hz2 : z ^ 2 = 1 := by rw [← order_z]; exact pow_orderOf_eq_one z
  have hz1 : z ≠ 1 := by rintro rfl; simp at order_z
  have hzm : z ^ m = z := by
    rw [← pow_mod_orderOf, order_z, Nat.odd_iff.mp hmodd, pow_one]
  have hπz : π z = 1 := (hker z).mpr (Or.inr rfl)
  set r0 : G := ((e.symm (DihedralGroup.r 1) : D.Dp) : G) with hr0
  have hr0mem : r0 ∈ D.Dp := (e.symm (DihedralGroup.r 1)).2
  have hord_r0 : orderOf r0 = m := by
    rw [hr0, Subgroup.orderOf_coe, MulEquiv.orderOf_eq, DihedralGroup.orderOf_r_one]
  obtain ⟨g1, hg1⟩ := surj r0
  -- a lift `h` of `r0` with `h ^ m = 1`
  obtain ⟨h, hπh, hhm⟩ : ∃ h : Ĝ, π h = r0 ∧ h ^ m = 1 := by
    have : π (g1 ^ m) = 1 := by rw [map_pow, hg1, ← hord_r0, pow_orderOf_eq_one]
    rcases (hker _).mp this with h1 | h1
    · exact ⟨g1, hg1, h1⟩
    · refine ⟨g1 * z, by rw [map_mul, hg1, hπz, mul_one], ?_⟩
      rw [(Commute.mul_pow (hcent g1) m), h1, hzm, ← sq, hz2]
  have hord_h : orderOf h = m := by
    apply Nat.dvd_antisymm (orderOf_dvd_of_pow_eq_one hhm)
    rw [← hord_r0, ← hπh]
    exact orderOf_map_dvd π h
  set c : Ĝ := h * z with hc
  have hcop : Nat.Coprime (orderOf h) (orderOf z) := by
    rw [hord_h, order_z, Nat.coprime_two_right]
    exact hmodd
  have hord_c : orderOf c = 2 * m := by
    rw [hc, (Commute.orderOf_mul_eq_mul_orderOf_of_coprime (hcent h) hcop), hord_h, order_z,
      mul_comm]
  have hπc : π c = r0 := by rw [hc, map_mul, hπh, hπz, mul_one]
  have hzC : z ∈ Subgroup.zpowers c := by
    refine Subgroup.mem_zpowers_iff.mpr ⟨(m : ℤ), ?_⟩
    rw [zpow_natCast, hc, Commute.mul_pow (hcent h) m, hhm, hzm, one_mul]
  have hkerC : ∀ x, π x = 1 → x ∈ Subgroup.zpowers c := by
    intro x hx
    rcases (hker x).mp hx with rfl | rfl
    · exact Subgroup.one_mem _
    · exact hzC
  refine ⟨⟨π, surj, z, order_z, ?_, inv_unique, Subgroup.zpowers c, ?_, ?_,
    Subgroup.isCyclic_zpowers c, ?_⟩⟩
  · ext x
    rw [MonoidHom.mem_ker, mem_zpowers_of_orderOf_two order_z, hker]
  · rw [Subgroup.zpowers_le, Subgroup.mem_comap, hπc]
    exact hr0mem
  · rw [Nat.card_zpowers, hord_c, ← hm]
  · intro g hg hgC
    rw [Subgroup.mem_comap] at hg
    set x : D.Dp := ⟨π g, hg⟩ with hx
    have hxg : (x : G) = π g := rfl
    rcases hex : e x with i | i
    · -- a rotation: `g ∈ Cp`
      exfalso
      apply hgC
      have hxe : x = e.symm (DihedralGroup.r i) := by rw [← hex, MulEquiv.symm_apply_apply]
      have hri : (DihedralGroup.r i : DihedralGroup m) = DihedralGroup.r 1 ^ i.val := by
        rw [DihedralGroup.r_one_pow, ZMod.natCast_zmod_val]
      have hπg : π g = π (c ^ i.val) := by
        rw [← hxg, hxe, hri, map_pow, map_pow, hπc, Subgroup.coe_pow]
      have : π (g * (c ^ i.val)⁻¹) = 1 := by rw [map_mul, map_inv, hπg, mul_inv_cancel]
      have h1 := hkerC _ this
      have h2 : c ^ i.val ∈ Subgroup.zpowers c := Subgroup.pow_mem _ (Subgroup.mem_zpowers c) _
      simpa using Subgroup.mul_mem _ h1 h2
    · -- a reflection: `g² = z`
      have hxo : orderOf x = 2 := by
        rw [← MulEquiv.orderOf_eq e, hex, DihedralGroup.orderOf_sr]
      have hx2 : x ^ 2 = 1 := by rw [← hxo]; exact pow_orderOf_eq_one x
      have hg2 : π (g ^ 2) = 1 := by
        rw [map_pow, ← hxg, ← Subgroup.coe_pow, hx2, Subgroup.coe_one]
      rcases (hker _).mp hg2 with h1 | h1
      · exfalso
        have hdvd : orderOf g ∣ 2 := orderOf_dvd_of_pow_eq_one h1
        rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with ho | ho
        · rw [orderOf_eq_one_iff] at ho
          exact hgC (ho ▸ Subgroup.one_mem _)
        · exact hgC ((inv_unique g ho) ▸ hzC)
      · have := orderOf_eq_prime_pow (p := 2) (n := 1) (x := g)
          (by rw [pow_one, h1]; exact hz1) (by rw [show 2 ^ (1 + 1) = 2 * 2 by rfl, pow_mul, h1, hz2])
        simpa using this

/-! ### §2. Involutions of `SL₂(F)` -/

/-- A matrix in `SL₂(F)`, `2 ≠ 0`, with square `1` is `±1`. -/
theorem SL2_eq_one_or_neg_one_of_mul_self {F : Type} [Field F] (h2 : (2 : F) ≠ 0)
    (A : SL(2, F)) (hA : A * A = 1) : A = 1 ∨ A = -1 := by
  set M : Matrix (Fin 2) (Fin 2) F := (A : Matrix (Fin 2) (Fin 2) F) with hM
  have hdet : M.det = 1 := A.2
  have hsq : M * M = 1 := by
    have := congrArg (fun B : SL(2, F) => (B : Matrix (Fin 2) (Fin 2) F)) hA
    simpa [hM] using this
  rw [det_fin_two] at hdet
  have e00 := congrFun (congrFun hsq 0) 0
  have e01 := congrFun (congrFun hsq 0) 1
  have e10 := congrFun (congrFun hsq 1) 0
  rw [Matrix.mul_apply, Fin.sum_univ_two] at e00 e01 e10
  have o00 : (1 : Matrix (Fin 2) (Fin 2) F) 0 0 = 1 := by simp
  have o01 : (1 : Matrix (Fin 2) (Fin 2) F) 0 1 = 0 := by simp
  have o10 : (1 : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 := by simp
  rw [o00] at e00
  rw [o01] at e01
  rw [o10] at e10
  have htr : M 0 0 + M 1 1 ≠ 0 := by
    intro h
    have h1 : M 0 0 * (M 0 0 + M 1 1) = 2 := by linear_combination hdet + e00
    rw [h, mul_zero] at h1
    exact h2 h1.symm
  have hb : M 0 1 = 0 := by
    have : M 0 1 * (M 0 0 + M 1 1) = 0 := by linear_combination e01
    simpa [htr] using this
  have hc : M 1 0 = 0 := by
    have : M 1 0 * (M 0 0 + M 1 1) = 0 := by linear_combination e10
    simpa [htr] using this
  have ha : M 0 0 * M 0 0 = 1 := by simpa [hb] using e00
  have hd : M 1 1 = M 0 0 := by
    linear_combination (-(M 1 1)) * ha + M 0 0 * hdet + M 0 0 * M 0 1 * hc
  rcases mul_self_eq_one_iff.mp ha with h | h
  · left
    ext i j
    fin_cases i <;> fin_cases j <;> simp [← hM, hb, hc, hd, h]
  · right
    ext i j
    fin_cases i <;> fin_cases j <;> simp [← hM, hb, hc, hd, h]

/-! ### §3. Dickson: subgroups of order `q + 1` are dihedral -/

theorem odd_exp_of_mod_eight_five {p k : ℕ} (h : p ^ k % 8 = 5) : Odd k := by
  by_contra hk
  obtain ⟨j, rfl⟩ := Nat.not_odd_iff_even.mp hk
  rw [← two_mul, pow_mul'] at h
  have : (p ^ j) % 8 < 8 := Nat.mod_lt _ (by norm_num)
  rw [Nat.pow_mod] at h
  interval_cases (p ^ j % 8) <;> simp_all

/-- A subgroup of `PSL₂(F)`, `|F| = q = pᵏ ≡ 5 mod 8`, `q > 5`, of order `q + 1` is dihedral of
order `2m`, `m = (q + 1)/2`. -/
theorem dihedral_of_card {p k : ℕ} [hp : Fact p.Prime] (hq5 : p ^ k % 8 = 5) (hq : 5 < p ^ k)
    {F : Type} [Field F] [Finite F] (hF : Nat.card F = p ^ k) (H : Subgroup PSL(2, F))
    (hH : Nat.card H = p ^ k + 1) :
    ∃ m : ℕ, p ^ k + 1 = 2 * m ∧ Nonempty (H ≃* DihedralGroup m) := by
  set q := p ^ k with hqdef
  have hk0 : k ≠ 0 := by rintro rfl; simp [q] at hq
  have hpq : p ∣ q := dvd_pow_self p hk0
  have hp2 : p ≠ 2 := by rintro rfl; omega
  have hpq1 : ¬ p ∣ q + 1 := by
    intro hd
    have := (Nat.dvd_add_right hpq).mp hd
    exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
  have hkodd := odd_exp_of_mod_eight_five hq5
  have hg : Nat.gcd 2 (p ^ k - 1) = 2 := Nat.gcd_eq_left (by rw [← hqdef]; omega)
  have hD := CFSG.Glauberman.Dickson.dickson_psl2_subgroup_list hF H
  rw [hg, ← hqdef] at hD
  have hq0 : 0 < (q - 1) / 2 := by omega
  have hq0' : 0 < (q + 1) / 2 := by omega
  rcases hD with
    ⟨m, -, hc, -⟩ | ⟨z, hz, hc, -⟩ | ⟨z, -, -, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ | ⟨hS4, -⟩ | ⟨-, ⟨e⟩⟩ |
    ⟨m, t, hm1, -, -, -, E, C, -, -, hEc, -⟩ |
    ⟨m, hm, ⟨e⟩⟩ | ⟨m, hm, ⟨e⟩⟩
  · -- elementary abelian: `pᵐ` is odd
    exfalso
    have hodd : Odd (p ^ m) := (hp.out.odd_of_ne_two hp2).pow
    rw [hH] at hc
    rw [← hc, Nat.odd_iff] at hodd
    omega
  · -- cyclic of order dividing `(q ± 1)/2`
    exfalso
    rw [hH] at hc
    rcases hz with hz | hz
    · have := Nat.le_of_dvd hq0' hz; omega
    · have := Nat.le_of_dvd hq0 hz; omega
  · -- dihedral
    have hcard := Nat.card_congr e.toEquiv
    rw [DihedralGroup.nat_card, hH] at hcard
    exact ⟨z, hcard, ⟨e⟩⟩
  · -- `A₄`: `q = 11`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    have h24 : 2 * Nat.card (alternatingGroup (Fin 4)) = 24 := by
      rw [two_mul_nat_card_alternatingGroup, Nat.card_perm, Nat.card_eq_fintype_card,
        Fintype.card_fin]; rfl
    rw [hH] at hcard
    omega
  · -- `S₄`: `q² ≢ 1 mod 16`
    exfalso
    unfold Nat.ModEq at hS4
    rw [Nat.pow_mod] at hS4
    have h16 : q % 16 = 5 ∨ q % 16 = 13 := by omega
    rcases h16 with h | h <;> rw [h] at hS4 <;> norm_num at hS4
  · -- `A₅`: `q = 59`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    have h60 : 2 * Nat.card (alternatingGroup (Fin 5)) = 120 := by
      rw [two_mul_nat_card_alternatingGroup, Nat.card_perm, Nat.card_eq_fintype_card,
        Fintype.card_fin]; rfl
    rw [hH] at hcard
    omega
  · -- Borel type: `p ∣ |H|`
    exfalso
    have hdvd : Nat.card E ∣ Nat.card H := Subgroup.card_subgroup_dvd_card E
    rw [hEc, hH] at hdvd
    exact hpq1 ((dvd_pow_self p (by omega)).trans hdvd)
  · -- `PSL₂(pᵐ)`: `p ∣ |H|`
    exfalso
    have hm0 : m ≠ 0 := by rintro rfl; rw [zero_dvd_iff] at hm; omega
    let : Fintype (GaloisField p m) := Fintype.ofFinite _
    classical
    have hcardF : Fintype.card (GaloisField p m) = p ^ m := by
      rw [← Nat.card_eq_fintype_card, GaloisField.card p m hm0]
    have h2 : (2 : GaloisField p m) ≠ 0 := by
      intro h
      have := (CharP.cast_eq_zero_iff (GaloisField p m) p 2).mp (by exact_mod_cast h)
      exact hp2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp this)
    have hc := CFSG.PSL2Table.card_PSL (F := GaloisField p m) h2
    rw [hcardF, ← Nat.card_congr e.toEquiv, hH] at hc
    have hd : p ∣ (q + 1) * 2 := by rw [hc]; exact dvd_mul_of_dvd_left (dvd_pow_self p hm0) _
    rcases (Nat.Prime.dvd_mul hp.out).mp hd with h | h
    · exact hpq1 h
    · exact hp2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp h)
  · -- `PGL₂(pᵐ)`, `2m ∣ k`: impossible since `k` is odd
    exfalso
    exact (Nat.not_even_iff_odd.mpr hkodd) (even_iff_two_dvd.mpr ((dvd_mul_right 2 m).trans hm))

end SL2DataProof

/-! ### §4. `sl2DataExt` -/

open SL2DataProof in
/-- **Subgroup data of `SL₂(q)`** ([PSC25, §3, Prop. 4.1]; Dickson): for every `Ĝ ≅ SL₂(pᵏ)`,
`G ≅ PSL₂(pᵏ)`, `pᵏ ≡ 5 mod 8`, `pᵏ > 5`, and every `D : PSL2OddData G p pᵏ`, the lift
`SL2Data Ĝ D` exists. -/
theorem sl2DataExt :
    ∀ (Ĝ G : Type) [Group Ĝ] [Group G] (p k : ℕ), p ^ k % 8 = 5 → 5 < p ^ k →
      IsSL2 Ĝ p k → IsPSL2 G p k → ∀ D : OSExamples.PSL2OddData G p (p ^ k),
        Nonempty (OSExamples.SL2Data Ĝ D) := by
  intro Ĝ G _ _ p k hq5 hq hĜ hG D
  obtain ⟨hp, ⟨eĜ⟩⟩ := hĜ
  obtain ⟨hp', ⟨eG⟩⟩ := hG
  have : Fact p.Prime := ⟨hp⟩
  have hk0 : k ≠ 0 := by rintro rfl; simp at hq
  have hF : Nat.card (GaloisField p k) = p ^ k := GaloisField.card p k hk0
  have hp2 : p ≠ 2 := by
    rintro rfl
    have : 2 ∣ 2 ^ k := dvd_pow_self 2 hk0
    omega
  have h2 : (2 : GaloisField p k) ≠ 0 := by
    intro h
    have := (CharP.cast_eq_zero_iff (GaloisField p k) p 2).mp (by exact_mod_cast h)
    exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp this)
  let π : Ĝ →* G := eG.symm.toMonoidHom.comp (CFSG.PSL2Table.mk.comp eĜ.toMonoidHom)
  have hπ : ∀ x, π x = eG.symm (CFSG.PSL2Table.mk (eĜ x)) := fun _ => rfl
  have surj : Function.Surjective π := by
    intro y
    obtain ⟨A, hA⟩ := CFSG.PSL2Table.mk_surjective (eG y)
    exact ⟨eĜ.symm A, by rw [hπ, MulEquiv.apply_symm_apply, hA, MulEquiv.symm_apply_apply]⟩
  set z : Ĝ := eĜ.symm (-1) with hz
  have hker : ∀ x, π x = 1 ↔ x = 1 ∨ x = z := by
    intro x
    rw [hπ, MulEquiv.map_eq_one_iff, CFSG.PSL2Table.mk_eq_one_iff, hz, MulEquiv.eq_symm_apply,
      MulEquiv.map_eq_one_iff]
  have hneg : (-1 : SL(2, GaloisField p k)) ≠ 1 := by
    intro h
    have := congrArg (fun B : SL(2, GaloisField p k) => (B : Matrix (Fin 2) (Fin 2) (GaloisField p k)) 0 0) h
    simp only [Matrix.SpecialLinearGroup.coe_neg, Matrix.SpecialLinearGroup.coe_one,
      Matrix.neg_apply, Matrix.one_apply_eq] at this
    apply h2
    linear_combination -this
  have order_z : orderOf z = 2 := by
    rw [hz, MulEquiv.orderOf_eq]
    apply orderOf_eq_prime
    · rw [sq, neg_one_mul, neg_neg]
    · exact hneg
  have hcent : ∀ g, g * z = z * g := by
    intro g
    apply eĜ.injective
    rw [map_mul, map_mul, hz, MulEquiv.apply_symm_apply, mul_neg_one, neg_one_mul]
  have inv_unique : ∀ g : Ĝ, orderOf g = 2 → g = z := by
    intro g hg
    have hgg : g ^ 2 = 1 := by rw [← hg]; exact pow_orderOf_eq_one g
    have hg2 : eĜ g * eĜ g = 1 := by
      rw [← map_mul, ← sq, hgg, map_one]
    rcases SL2_eq_one_or_neg_one_of_mul_self h2 _ hg2 with h | h
    · exfalso
      rw [MulEquiv.map_eq_one_iff] at h
      rw [h, orderOf_one] at hg
      exact absurd hg (by norm_num)
    · rw [hz, MulEquiv.eq_symm_apply]
      exact h
  have hH : Nat.card (D.Dp.map (eG : G →* PSL(2, GaloisField p k))) = p ^ k + 1 := by
    rw [← Nat.card_congr (eG.subgroupMap D.Dp).toEquiv, D.card_Dp]
  obtain ⟨m, hm, ⟨e⟩⟩ := dihedral_of_card hq5 hq hF _ hH
  have hmodd : Odd m := Nat.odd_iff.mpr (by omega)
  exact sl2Data_of_dihedral D π surj z order_z hker hcent inv_unique m hm hmodd
    ((eG.subgroupMap D.Dp).trans e)

end CDCompact
