/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Basic
import CDCompact.FiniteSimpleGroups.U3.EvenRep.L2Even
import TauCeti.RepresentationTheory.CharacterTable.Solvable

/-!
# The small `U3EvenRep` clauses

For every `S : U3EvenStd G k`:

* `M5_three` (§3.1): subgroups of order `3` of `M5` are conjugate (Sylow in `M5`,
  `|M5| = 3|M5C|`, `3 ∤ |M5C|`);
* `M5_gen` (§3.2) is in `Basic.lean` (shared with `Zsig`);
* `M4_one_solvable` (§3.3): `|M4 1| ∈ {2³3², 2³3³}`, Burnside `pᵃqᵇ`;
* `M2_odd` (§3.4): an odd order `H ≤ M2 = M2C × M2L` lies in `M2C × D` with `D ≤ L₂(q)` a
  conjugate of `B`, `D_{2(q−1)}` or `D_{2(q+1)}` (Dickson), solvable of even order;
* `M4_M2L` (§3.5): the nonsolvable `L₂(2^j) ≤ M4 j ∩ M2L^g` of `M4_M2`, transported by the
  automorphism (L1) and projected into `M2L` (`not_isSolvable_inf_M2L`).

Each theorem has exactly the type of the corresponding field of `U3EvenRep S`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_inf conjugateBy_inv_conjugateBy conjugateBy_mono isSolvable_conjugateBy_iff)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k)

/-! ### §3.1 `M5_three` -/

/-- **`M5_three`**. -/
theorem M5_three : ∀ x ∈ S.M5, ∀ y ∈ S.M5, orderOf x = 3 → orderOf y = 3 →
    ∃ g : G, conjugateBy g (Subgroup.zpowers x) = Subgroup.zpowers y := by
  intro x hx y hy hx3 hy3
  have := std_finite S
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hP : IsPGroup 3 (Subgroup.zpowers x) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx3, pow_one])
  have hQ : IsPGroup 3 (Subgroup.zpowers y) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hy3, pow_one])
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (St := S.M5) (Subgroup.zpowers_le.mpr hx) hP
    (k := Nat.card S.M5C) (by rw [Nat.card_zpowers, hx3, card_M5_eq S])
    (not_three_dvd_card_M5C S) hQ (Subgroup.zpowers_le.mpr hy)
  refine ⟨g, (Subgroup.eq_of_le_of_card_ge hg ?_).symm⟩
  rw [card_conjugateBy, Nat.card_zpowers, Nat.card_zpowers, hx3, hy3]

/-! ### §3.3 `M4_one_solvable` -/

/-- **`M4_one_solvable`**: `|M4 1| = 72` or `216`; Burnside `pᵃqᵇ`. -/
theorem M4_one_solvable : IsU3SubIndex k 1 → Group.IsSolvable (S.M4 1) := by
  intro h1
  have := std_finite S
  have h := S.card_M4 1 h1
  have hd : u3d (2 ^ 1) = 3 := by norm_num [u3d]
  have hg : Nat.gcd (k / 1) (u3d (2 ^ k)) = 1 ∨ Nat.gcd (k / 1) (u3d (2 ^ k)) = 3 :=
    (Nat.dvd_prime Nat.prime_three).mp ((Nat.gcd_dvd_right _ _).trans (u3_d_dvd_three _))
  rcases hg with hg | hg <;> rw [hg, hd] at h <;> norm_num at h
  · exact TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow (a := 3) (b := 2)
      Nat.prime_two Nat.prime_three (by norm_num; omega)
  · exact TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow (a := 3) (b := 3)
      Nat.prime_two Nat.prime_three (by norm_num; omega)

/-! ### §3.4 `M2_odd` -/

/-- **`M2_odd`**. -/
theorem M2_odd : ∀ H : Subgroup G, H ≤ S.M2 → Odd (Nat.card H) →
    ∃ K : Subgroup G, H < K ∧ K ≤ S.M2 ∧ Group.IsSolvable K := by
  intro H hH hodd
  have := std_finite S
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨e⟩ := S.M2L_iso
  classical
  let _ : Fintype (GaloisField 2 k) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField 2 k) = 2 ^ k := GaloisField.fintype_card 2 k (std_k_ne_zero S)
  have hq : 4 ≤ Fintype.card (GaloisField 2 k) := hF ▸ std_four_le S
  -- the image `e(π_L(H))` in `L₂(q)`
  set H' : Subgroup PSL(2, GaloisField 2 k) :=
    ((H.subgroupOf S.M2).map (m2L S)).map e.toMonoidHom with hH'def
  have hH' : Odd (Nat.card H') := by
    have h1 : Nat.card (H.subgroupOf S.M2) = Nat.card H :=
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hH).toEquiv
    refine Odd.of_dvd_nat hodd ?_
    rw [← h1]
    exact (Subgroup.card_map_dvd _ _).trans (Subgroup.card_map_dvd _ _)
  obtain ⟨D, hHD, hDs, hDe⟩ := u3_odd_le_solvable_even hF hq hH'
  -- `K = M2C × e⁻¹(D)`
  set DL : Subgroup S.M2L := D.map e.symm.toMonoidHom with hDL
  set K0 : Subgroup S.M2 := ((⊤ : Subgroup S.M2C).prod DL).map (m2Equiv S).toMonoidHom with hK0
  have hDLs : Group.IsSolvable DL :=
    Group.isSolvable_of_surjective (f := (D.equivMapOfInjective _ e.symm.injective).toMonoidHom)
      (MulEquiv.surjective _)
  have hcardDL : Nat.card DL = Nat.card D := Subgroup.card_map_of_injective e.symm.injective
  have hcardK0 : Nat.card K0 = Nat.card S.M2C * Nat.card D := by
    rw [hK0, Subgroup.card_map_of_injective (m2Equiv S).injective,
      Nat.card_congr (Subgroup.prodEquiv _ _).toEquiv, Nat.card_prod, Subgroup.card_top, hcardDL]
  refine ⟨K0.map S.M2.subtype, lt_of_le_of_ne ?_ ?_, Subgroup.map_subtype_le K0, ?_⟩
  · intro h hh
    refine ⟨⟨h, hH hh⟩, ?_, rfl⟩
    refine ⟨(m2Equiv S).symm ⟨h, hH hh⟩, ⟨Subgroup.mem_top _, ?_⟩,
      MulEquiv.apply_symm_apply _ _⟩
    show m2L S ⟨h, hH hh⟩ ∈ DL
    rw [hDL, Subgroup.mem_map_equiv, MulEquiv.symm_symm]
    exact hHD ⟨m2L S ⟨h, hH hh⟩, ⟨⟨h, hH hh⟩, hh, rfl⟩, rfl⟩
  · intro hHK
    have hKe : Even (Nat.card ↥(K0.map S.M2.subtype)) := by
      rw [Subgroup.card_map_of_injective S.M2.subtype_injective, hcardK0]
      exact hDe.mul_left _
    rw [← hHK] at hKe
    exact Nat.not_even_iff_odd.mpr hodd hKe
  · have := isSolvable_M2C S
    have hP : Group.IsSolvable ↥((⊤ : Subgroup S.M2C).prod DL) :=
      Group.isSolvable_of_surjective (f := (Subgroup.prodEquiv _ _).symm.toMonoidHom)
        (MulEquiv.surjective _)
    have hK0s : Group.IsSolvable K0 :=
      Group.isSolvable_of_surjective
        (f := (m2Equiv S).toMonoidHom.subgroupMap ((⊤ : Subgroup S.M2C).prod DL))
        ((m2Equiv S).toMonoidHom.subgroupMap_surjective _)
    exact Group.isSolvable_of_surjective (f := S.M2.subtype.subgroupMap K0)
      (S.M2.subtype.subgroupMap_surjective K0)

/-! ### §3.5 `M4_M2L` -/

/-- **`M4_M2L`**. -/
theorem M4_M2L : ∀ j, IsU3SubIndex k j → 2 ≤ j → ∀ (M : Subgroup G) (σ : G ≃* G),
    M.map σ.toMonoidHom = S.M4 j → ∃ g : G, ¬ Group.IsSolvable ↥(M ⊓ conjugateBy g S.M2L) := by
  intro j hj hj2 M σ hσ
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨g0, L0, hL0, ⟨eL⟩⟩ := S.M4_M2 j hj
  have hL0ns : ¬ Group.IsSolvable L0 := by
    let _ := Fintype.ofFinite (GaloisField 2 j)
    refine Group.not_isSolvable_of_mulEquiv eL (not_isSolvable_PSL _ ?_)
    rw [GaloisField.fintype_card 2 j (by omega)]
    exact u3_four_le_two_pow hj2
  obtain ⟨g1, hg1⟩ := map_aut_conj_M2 S σ.symm g0
  set L1 := L0.map σ.symm.toMonoidHom with hL1
  have hL1M : L1 ≤ M := by
    intro x hx
    rw [hL1, Subgroup.mem_map_equiv, MulEquiv.symm_symm] at hx
    have h1 : σ x ∈ M.map σ.toMonoidHom := hσ ▸ (hL0 hx).1
    rw [Subgroup.mem_map_equiv, MulEquiv.symm_apply_apply] at h1
    exact h1
  have hL1M2 : L1 ≤ conjugateBy g1 S.M2 := by
    rw [← hg1]
    exact Subgroup.map_mono (hL0.trans (inf_le_right.trans (conjugateBy_mono S.M2L_le)))
  have hL1ns : ¬ Group.IsSolvable L1 := fun h => hL0ns (isSolvable_mapE.mp h)
  have hL2 : conjugateBy g1⁻¹ L1 ≤ S.M2 := by
    have := conjugateBy_mono (g := g1⁻¹) hL1M2
    rwa [conjugateBy_inv_conjugateBy] at this
  have h3 := not_isSolvable_inf_M2L S hL2 fun h => hL1ns (isSolvable_conjugateBy_iff.mp h)
  have h4 : ¬ Group.IsSolvable ↥(conjugateBy g1 (conjugateBy g1⁻¹ L1 ⊓ S.M2L)) :=
    fun h => h3 (isSolvable_conjugateBy_iff.mp h)
  rw [conjugateBy_inf, conjugateBy_conjugateBy_inv] at h4
  exact ⟨g1, fun hs => h4 (Subgroup.isSolvable_of_le (inf_le_inf_right _ hL1M) hs)⟩

end CDCompact.U3EvenRep
