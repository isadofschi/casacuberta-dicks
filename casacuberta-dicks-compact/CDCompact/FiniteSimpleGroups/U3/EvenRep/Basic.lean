/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Arith
import CDCompact.FiniteSimpleGroups.Ree.Rep.Basic
import CDCompact.FiniteSimpleGroups.U3.EvenRep.L2Even
import CDCompact.Shared.NumberTheory.Zsigmondy
import CDCompact.Shared.GroupTheory.Solvable
import CDCompact.Shared.GroupTheory.Subgroup.Commute

/-!
# Shared facts on `U3EvenStd` (common lemmas)

For `S : U3EvenStd G k` (`q = 2^k`, `d = gcd(3, q+1)`):

* **finiteness and orders**: `std_finite` (`G` is finite), `card_M5_eq` (`|M5| = 3|M5C|`),
  `not_three_dvd_card_M5C`, parities (`even_card_M1`, …, `odd_card_M5`), `4 ∣ |M1|, |M2|, |M4 j|`,
  `4 ∤ |M3|`, and `|M4 j| < |M2| < |M1|`;
* **(L0) normalizers**: `nrm_eq_of_coatom` (simplicity + maximality), `centralizer_eq_M2` and
  `nrm_eq_M2` for `1 ≠ P ≤ M2C`, `nrm_eq_M5` for `1 ≠ P ≤ M5C`, `nrm_T3 : N(T₃) = M3`,
  `nrm_Q : N(Q) = M1` (with `T3`, `Q`, `T1` chosen from `M3_T`, `M1_Q`);
* **(L1) coatom classes**: a coatom with the order of `M1` (`M2`, `M3`, `M5`) is a conjugate of it
  (`conj_M1_of_card`, …), hence automorphisms permute each of these classes
  (`map_aut_conj_M1`, …, `map_aut_M2`);
* **the decomposition `M2 = M2C × M2L`**: `m2Equiv : M2C × M2L ≃* M2`, projections `m2C`, `m2L`
  with `m2C_mul_m2L`, and `not_isSolvable_inf_M2L` (a nonsolvable `H ≤ M2` meets `M2L`
  nonsolvably);
* **solvability and normalizer facts**, as theorems in the
  namespace `RankOne.U3EvenStd` so that `S.M1_solvable` etc. resolve:
  `U3EvenStd.M1_solvable`, `M3_solvable`, `M5_solvable` (extensions of solvable by solvable,
  `Subgroup.isSolvable_of_normal_le`), `U3EvenStd.M5_normalizer` (`Subgroup.le_normalizer_of_le_isCyclic` + L0);
* **the cover statement**: from `U3EvenStd.cover`, the facts `U3EvenStd.M1_coatom`, …,
  `M5_coatom`, `M4_coatom`, `max_cover`, `M4_class` (section `Cover`: non-containments among the
  listed subgroups by orders, Zsigmondy primes, `v₃`, and projections `M2 → L₂(q)` + Dickson);
* `M5_gen` (`M5 = M5C ⟨y⟩`), the Sylow `3` statements (L2), and Frattini in `M3`
  (`gs_frattini_one`, shared by `gamma_max` and `gamma_slv`).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mono isCoatom_conjugateBy_iff isSolvable_conjugateBy_iff mem_conjugateBy)
open CDCompact.RankOne CDCompact.ReeRep

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G]

/-! ### Conjugation -/

section Conj
/-- A coatom `M` contained in a proper subgroup `N` equals it. -/
lemma u3_eq_of_coatom_le {M N : Subgroup G} (hM : IsCoatom M) (hle : M ≤ N) (hN : N ≠ ⊤) :
    N = M := by
  by_contra hne
  exact hN (hM.2 N (lt_of_le_of_ne hle (Ne.symm hne)))

/-- **(L0), general form**: in a simple group, if a coatom `M` normalizes `1 ≠ P ≤ M`, then
`N(P) = M`. -/
lemma nrm_eq_of_coatom (hs : IsSimpleGroup G) {M P : Subgroup G} (hM : IsCoatom M)
    (hP : P ≠ ⊥) (hPM : P ≤ M) (hMN : M ≤ Subgroup.normalizer P) : Subgroup.normalizer P = M := by
  refine u3_eq_of_coatom_le hM hMN fun htop => ?_
  have hn : P.Normal := Subgroup.normalizer_eq_top_iff.mp htop
  have := hn
  rcases hs.eq_bot_or_eq_top_of_normal P with h | h
  · exact hP h
  · exact hM.1 (top_le_iff.mp (h ▸ hPM))

end Conj

/-! ### Orders -/

section Orders

variable {k : ℕ} (S : U3EvenStd G k)

include S

lemma std_k_ne_zero : k ≠ 0 := by have := S.two_le; omega

lemma std_four_le : 4 ≤ 2 ^ k := u3_four_le_two_pow S.two_le

lemma std_four_dvd : 4 ∣ 2 ^ k := (pow_dvd_pow 2 S.two_le : 2 ^ 2 ∣ 2 ^ k)

lemma std_card_G_ne_zero : Nat.card G ≠ 0 := by
  intro h0
  have h := S.card_G
  rw [h0, zero_mul] at h
  have hq := std_four_le S
  have h16 : 16 ≤ (2 ^ k) ^ 2 := by nlinarith
  have : 0 < (2 ^ k) ^ 3 * ((2 ^ k) ^ 2 - 1) * ((2 ^ k) ^ 3 + 1) :=
    Nat.mul_pos (Nat.mul_pos (by positivity) (by omega)) (by positivity)
  omega

/-- `G` is finite. -/
theorem std_finite : Finite G := Nat.finite_of_card_ne_zero (std_card_G_ne_zero S)

/-- `|M5| = 3 |M5C|`. -/
lemma card_M5_eq : Nat.card S.M5 = 3 * Nat.card S.M5C :=
  u3_eq_of_mul_u3d (q := 2 ^ k) (by rw [S.card_M5, mul_assoc, S.card_M5C])

/-- `3 ∤ |M5C|` ([OS02, (1)]). -/
lemma not_three_dvd_card_M5C : ¬ 3 ∣ Nat.card S.M5C := by
  intro h
  apply u3_not_three_mul_d_dvd (2 ^ k)
  rw [← S.card_M5C]
  exact mul_dvd_mul_right h _

lemma four_dvd_card_M1 : 4 ∣ Nat.card S.M1 :=
  u3_dvd_of_mul_u3d (q := 2 ^ k) (by norm_num) (by
    rw [S.card_M1]
    exact Dvd.dvd.mul_right ((std_four_dvd S).trans (dvd_pow_self _ (by norm_num))) _)

lemma four_dvd_card_M2 : 4 ∣ Nat.card S.M2 :=
  u3_dvd_of_mul_u3d (q := 2 ^ k) (by norm_num) (by
    rw [S.card_M2]
    exact ((std_four_dvd S).mul_right _).mul_right _)

lemma four_dvd_card_M4 {j : ℕ} (hj : IsU3SubIndex k j) : 4 ∣ Nat.card (S.M4 j) := by
  have hj0 := u3_subIndex_pos (std_k_ne_zero S) hj
  have h2 : 2 ∣ 2 ^ j := dvd_pow_self 2 hj0.ne'
  have h4 : 4 ∣ (2 ^ j) ^ 3 := by
    have : (2 ^ j) ^ 3 = 2 ^ j * 2 ^ j * 2 ^ j := by ring
    rw [this]
    exact Dvd.dvd.mul_right (mul_dvd_mul h2 h2) _
  apply u3_dvd_of_mul_u3d (q := 2 ^ j) (by norm_num)
  rw [S.card_M4 j hj]
  exact ((h4.mul_right _).mul_right _).mul_right _

lemma not_four_dvd_card_M3 : ¬ 4 ∣ Nat.card S.M3 := by
  intro h
  have h' : 4 ∣ 6 * (2 ^ k + 1) ^ 2 := by
    rw [← S.card_M3]; exact h.mul_right _
  obtain ⟨m, hm⟩ : Even (2 ^ k) := (Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩)
  have : 6 * (2 ^ k + 1) ^ 2 = 4 * (6 * m ^ 2 + 6 * m + 1) + 2 := by rw [hm]; ring
  omega

lemma two_dvd_card_M3 : 2 ∣ Nat.card S.M3 :=
  u3_dvd_of_mul_u3d (q := 2 ^ k) (by norm_num) (by
    rw [S.card_M3]; exact Dvd.dvd.mul_right (by norm_num) _)

lemma even_card_M1 : Even (Nat.card S.M1) :=
  even_iff_two_dvd.mpr ((by norm_num : 2 ∣ 4).trans (four_dvd_card_M1 S))

lemma even_card_M2 : Even (Nat.card S.M2) :=
  even_iff_two_dvd.mpr ((by norm_num : 2 ∣ 4).trans (four_dvd_card_M2 S))

lemma even_card_M3 : Even (Nat.card S.M3) := even_iff_two_dvd.mpr (two_dvd_card_M3 S)

lemma even_card_M4 {j : ℕ} (hj : IsU3SubIndex k j) : Even (Nat.card (S.M4 j)) :=
  even_iff_two_dvd.mpr ((by norm_num : 2 ∣ 4).trans (four_dvd_card_M4 S hj))

lemma odd_card_M5 : Odd (Nat.card S.M5) := by
  apply u3_odd_of_mul_u3d S.card_M5
  refine Odd.mul (by decide) ?_
  have hq : Even (2 ^ k) := Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩
  have hle : 2 ^ k ≤ (2 ^ k) ^ 2 := Nat.le_self_pow (by norm_num) _
  have he : Even ((2 ^ k) ^ 2 - 2 ^ k) :=
    (Nat.even_sub hle).mpr (by simp [Nat.even_pow, hq])
  exact he.add_one

lemma odd_card_M5C : Odd (Nat.card S.M5C) := by
  have := odd_card_M5 S
  rw [card_M5_eq S] at this
  exact (Nat.odd_mul.mp this).2

/-- `|M2| < |M1|`. -/
lemma card_M2_lt_M1 : Nat.card S.M2 < Nat.card S.M1 := by
  have h := u3_M2_le_M1 (q := 2 ^ k) (by have := std_four_le S; omega)
  rw [← S.card_M2, ← S.card_M1] at h
  exact Nat.lt_of_mul_lt_mul_right h

/-- `|M4 j| < |M2|`. -/
lemma card_M4_lt_M2 {j : ℕ} (hj : IsU3SubIndex k j) : Nat.card (S.M4 j) < Nat.card S.M2 := by
  have hj0 := u3_subIndex_pos (std_k_ne_zero S) hj
  have ha : 2 ≤ 2 ^ j :=
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) hj0
  have hb := u3_bound ha (u3_subIndex_cube_le hj)
  have h4 := S.card_M4 j hj
  have h2 := S.card_M2
  have hc : Nat.gcd (k / j) (u3d (2 ^ k)) ≤ 3 :=
    (Nat.le_of_dvd (u3_d_pos _) (Nat.gcd_dvd_right _ _)).trans (u3_d_le_three _)
  have hd0 := u3_d_pos (2 ^ j)
  have hd := u3_d_le_three (2 ^ k)
  set X := (2 ^ j) ^ 3 * ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) with hX
  set Y := 2 ^ k * ((2 ^ k) ^ 2 - 1) * (2 ^ k + 1) with hY
  have e1 : Nat.card (S.M4 j) ≤ X * 3 :=
    calc Nat.card (S.M4 j) ≤ Nat.card (S.M4 j) * u3d (2 ^ j) := Nat.le_mul_of_pos_right _ hd0
      _ = X * Nat.gcd (k / j) (u3d (2 ^ k)) := h4
      _ ≤ X * 3 := Nat.mul_le_mul_left _ hc
  have e2 : Y ≤ Nat.card S.M2 * 3 := by
    rw [← h2]; exact Nat.mul_le_mul_left _ hd
  omega

lemma card_M4_lt_M1 {j : ℕ} (hj : IsU3SubIndex k j) : Nat.card (S.M4 j) < Nat.card S.M1 :=
  (card_M4_lt_M2 S hj).trans (card_M2_lt_M1 S)

end Orders

/-! ### The choices `T₃`, `Q`, `T₁` -/

section Choices

variable {k : ℕ} (S : U3EvenStd G k)

/-- The abelian normal subgroup `T₃ ⊴ M3` of `M3_T` (a choice). -/
noncomputable def T3 : Subgroup G := S.M3_T.choose

lemma T3_le : T3 S ≤ S.M3 := S.M3_T.choose_spec.1

instance T3_normal : ((T3 S).subgroupOf S.M3).Normal := S.M3_T.choose_spec.2.1

lemma T3_comm : ∀ a ∈ T3 S, ∀ b ∈ T3 S, a * b = b * a := S.M3_T.choose_spec.2.2.1

lemma card_T3 : Nat.card (T3 S) * u3d (2 ^ k) = (2 ^ k + 1) ^ 2 := S.M3_T.choose_spec.2.2.2.1

lemma T3_quot : ∃ π : S.M3 →* Equiv.Perm (Fin 3), Function.Surjective π ∧
    π.ker = (T3 S).subgroupOf S.M3 := S.M3_T.choose_spec.2.2.2.2

lemma T3_ne_bot : T3 S ≠ ⊥ := by
  intro h
  have h1 := card_T3 S
  rw [h, Subgroup.card_bot, one_mul] at h1
  have := u3_d_le_three (2 ^ k)
  have hq := std_four_le S
  have : 25 ≤ (2 ^ k + 1) ^ 2 := by nlinarith
  omega

/-- The normal subgroup `Q ⊴ M1` of order `q³` of `M1_Q` (a choice). -/
noncomputable def Q : Subgroup G := S.M1_Q.choose

/-- The cyclic complement `T₁` of `Q` in `M1` (a choice). -/
noncomputable def T1 : Subgroup G := S.M1_Q.choose_spec.choose

lemma Q_le : Q S ≤ S.M1 := S.M1_Q.choose_spec.choose_spec.1

instance Q_normal : ((Q S).subgroupOf S.M1).Normal := S.M1_Q.choose_spec.choose_spec.2.1

lemma card_Q : Nat.card (Q S) = (2 ^ k) ^ 3 := S.M1_Q.choose_spec.choose_spec.2.2.1

lemma T1_le : T1 S ≤ S.M1 := S.M1_Q.choose_spec.choose_spec.2.2.2.1

lemma T1_cyclic : IsCyclic (T1 S) := S.M1_Q.choose_spec.choose_spec.2.2.2.2.1

lemma Q_inf_T1 : Q S ⊓ T1 S = ⊥ := S.M1_Q.choose_spec.choose_spec.2.2.2.2.2.1

lemma Q_sup_T1 : Q S ⊔ T1 S = S.M1 := S.M1_Q.choose_spec.choose_spec.2.2.2.2.2.2

lemma Q_ne_bot : Q S ≠ ⊥ := by
  intro h
  have h1 := card_Q S
  rw [h, Subgroup.card_bot] at h1
  have hq := std_four_le S
  have : 64 ≤ (2 ^ k) ^ 3 := by
    calc 64 = 4 ^ 3 := by norm_num
      _ ≤ (2 ^ k) ^ 3 := Nat.pow_le_pow_left hq 3
  omega

end Choices

/-! ### Solvability of `M1`, `M3`, `M5` -/

section Solvable

variable {k : ℕ} (S : U3EvenStd G k)

/-- `M1 = Q ⋊ T₁` is solvable (`Q` a `2`-group, `T₁` cyclic). -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M1_solvable : Group.IsSolvable S.M1 := by
  have := std_finite S
  have hQ : Group.IsSolvable (Q S) := by
    have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    have hp : IsPGroup 2 (Q S) :=
      IsPGroup.of_card (n := k * 3) (by rw [card_Q S, ← pow_mul])
    have := hp.isNilpotent
    infer_instance
  refine Subgroup.isSolvable_of_normal_le (Q_le S) hQ ?_
  have hT : Group.IsSolvable (T1 S) := by have := (T1_cyclic S).isMulCommutative; infer_instance
  refine Group.isSolvable_of_surjective (f := (QuotientGroup.mk' ((Q S).subgroupOf S.M1)).comp
    (Subgroup.inclusion (T1_le S))) ?_
  intro y
  obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective _ y
  have hx : x ∈ (Q S).subgroupOf S.M1 ⊔ (T1 S).subgroupOf S.M1 := by
    rw [← Subgroup.subgroupOf_sup (Q_le S) (T1_le S), Q_sup_T1, Subgroup.subgroupOf_self]
    exact Subgroup.mem_top x
  rw [← SetLike.mem_coe, Subgroup.normal_mul] at hx
  obtain ⟨a, ha, b, hb, rfl⟩ := hx
  refine ⟨⟨b, hb⟩, ?_⟩
  show QuotientGroup.mk (Subgroup.inclusion (T1_le S) ⟨b, hb⟩) = QuotientGroup.mk (a * b)
  rw [QuotientGroup.eq]
  have e : Subgroup.inclusion (T1_le S) ⟨b, hb⟩ = b := Subtype.ext rfl
  rw [e]
  have := (inferInstance : ((Q S).subgroupOf S.M1).Normal).conj_mem a ha b⁻¹
  simpa [mul_assoc] using this

/-- `M3 = T₃ ⋊ Σ₃` is solvable (`T₃` abelian). -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M3_solvable : Group.IsSolvable S.M3 := by
  obtain ⟨π, -, hker⟩ := T3_quot S
  have hT : Group.IsSolvable ((T3 S).subgroupOf S.M3) :=
    Group.isSolvable_of_comm fun a b => Subtype.ext (Subtype.ext (T3_comm S _ a.2 _ b.2))
  have hP : Group.IsSolvable (Equiv.Perm (Fin 3)) := Equiv.Perm.isSolvable (by simp)
  exact Group.isSolvable_of_ker_le_range ((T3 S).subgroupOf S.M3).subtype π
    (by rw [hker, Subgroup.range_subtype])

/-- `M5 = M5C ⋊ C₃` is solvable (`M5C` cyclic of index `3`). -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M5_solvable : Group.IsSolvable S.M5 := by
  have := std_finite S
  have := S.M5C_normal
  refine Subgroup.isSolvable_of_normal_le S.M5C_le
    (by have := S.M5C_cyclic.isMulCommutative; infer_instance) ?_
  have hc : Nat.card (S.M5 ⧸ S.M5C.subgroupOf S.M5) = 3 := by
    have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup (S.M5C.subgroupOf S.M5)
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe S.M5C_le).toEquiv, card_M5_eq S] at h1
    have hpos : 0 < Nat.card S.M5C := Nat.card_pos
    exact (Nat.eq_of_mul_eq_mul_right hpos h1).symm
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have := (isCyclic_of_prime_card hc).isMulCommutative
  infer_instance

/-- **`M5_gen`**. -/
theorem M5_gen : ∀ y ∈ S.M5, y ∉ S.M5C → ∀ x ∈ S.M5, ∃ w ∈ S.M5C, ∃ i : ℕ, x = w * y ^ i := by
  intro y hy hyC x hx
  have := std_finite S
  have hN : (S.M5C.subgroupOf S.M5).Normal := S.M5C_normal
  have hcardN : Nat.card (S.M5C.subgroupOf S.M5) = Nat.card S.M5C :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe S.M5C_le).toEquiv
  have hQ : Nat.card (S.M5 ⧸ S.M5C.subgroupOf S.M5) = 3 := by
    have h := Subgroup.card_eq_card_quotient_mul_card_subgroup (S.M5C.subgroupOf S.M5)
    rw [hcardN, card_M5_eq S] at h
    exact (Nat.eq_of_mul_eq_mul_right Nat.card_pos h).symm
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hy1 : (QuotientGroup.mk (⟨y, hy⟩ : S.M5) : S.M5 ⧸ S.M5C.subgroupOf S.M5) ≠ 1 := by
    rw [Ne, QuotientGroup.eq_one_iff]; exact hyC
  have hmem := mem_zpowers_of_prime_card hQ hy1
    (g' := (QuotientGroup.mk (⟨x, hx⟩ : S.M5) : S.M5 ⧸ S.M5C.subgroupOf S.M5))
  rw [← mem_powers_iff_mem_zpowers] at hmem
  obtain ⟨i, hi⟩ := hmem
  refine ⟨x * (y ^ i)⁻¹, ?_, i, by group⟩
  have h2 : (QuotientGroup.mk (⟨x, hx⟩ : S.M5) : S.M5 ⧸ S.M5C.subgroupOf S.M5) =
      QuotientGroup.mk ((⟨y, hy⟩ : S.M5) ^ i) := by
    rw [QuotientGroup.mk_pow]; exact hi.symm
  rw [QuotientGroup.eq_iff_div_mem, Subgroup.mem_subgroupOf] at h2
  simpa [div_eq_mul_inv] using h2

end Solvable

/-! ### `M2 = M2C × M2L` -/

section Decomp

variable {k : ℕ} (S : U3EvenStd G k)

lemma m2_comm (c : S.M2C) (l : S.M2L) : Commute (S.M2C.subtype c) (S.M2L.subtype l) :=
  S.M2C_comm _ c.2 _ l.2

/-- `(c, l) ↦ c l`. -/
noncomputable def m2Hom : S.M2C × S.M2L →* G :=
  MonoidHom.noncommCoprod S.M2C.subtype S.M2L.subtype (m2_comm S)

lemma m2Hom_apply (p : S.M2C × S.M2L) : m2Hom S p = (p.1 : G) * p.2 := rfl

lemma m2Hom_injective : Function.Injective (m2Hom S) := by
  rw [m2Hom, MonoidHom.noncommCoprod_injective]
  refine ⟨S.M2C.subtype_injective, S.M2L.subtype_injective, ?_⟩
  rw [Subgroup.range_subtype, Subgroup.range_subtype]
  exact disjoint_iff.mpr S.M2C_inf

lemma m2Hom_range : (m2Hom S).range = S.M2 := by
  rw [m2Hom, MonoidHom.noncommCoprod_range, Subgroup.range_subtype, Subgroup.range_subtype,
    S.M2C_sup]

/-- **The internal direct product** `M2C × M2L ≃* M2`, `(c, l) ↦ c l`. -/
noncomputable def m2Equiv : (S.M2C × S.M2L) ≃* S.M2 :=
  (MonoidHom.ofInjective (m2Hom_injective S)).trans (MulEquiv.subgroupCongr (m2Hom_range S))

lemma m2Equiv_apply (p : S.M2C × S.M2L) : ((m2Equiv S p : S.M2) : G) = (p.1 : G) * p.2 := rfl

/-- The projection `π_C : M2 → M2C`. -/
noncomputable def m2C : S.M2 →* S.M2C := (MonoidHom.fst _ _).comp (m2Equiv S).symm.toMonoidHom

/-- The projection `π_L : M2 → M2L`. -/
noncomputable def m2L : S.M2 →* S.M2L := (MonoidHom.snd _ _).comp (m2Equiv S).symm.toMonoidHom

lemma m2C_mul_m2L (x : S.M2) : ((m2C S x : S.M2C) : G) * (m2L S x : S.M2L) = x := by
  have := m2Equiv_apply S ((m2Equiv S).symm x)
  rw [MulEquiv.apply_symm_apply] at this
  exact this.symm

lemma mem_M2_iff {x : G} : x ∈ S.M2 ↔ ∃ c ∈ S.M2C, ∃ l ∈ S.M2L, x = c * l := by
  constructor
  · intro hx
    exact ⟨_, (m2C S ⟨x, hx⟩).2, _, (m2L S ⟨x, hx⟩).2, (m2C_mul_m2L S ⟨x, hx⟩).symm⟩
  · rintro ⟨c, hc, l, hl, rfl⟩
    exact S.M2.mul_mem (S.M2C_le hc) (S.M2L_le hl)

lemma mem_M2L_of_m2C_eq_one {x : S.M2} (h : m2C S x = 1) : (x : G) ∈ S.M2L := by
  rw [← m2C_mul_m2L S x, h, OneMemClass.coe_one, one_mul]
  exact (m2L S x).2

lemma isSolvable_M2C : Group.IsSolvable S.M2C :=
  Group.isSolvable_of_comm fun a b => Subtype.ext (Subgroup.mul_comm_of_isCyclic S.M2C_cyclic a.2 b.2)

/-- A nonsolvable `H ≤ M2` meets `M2L` in a nonsolvable subgroup (`H / (H ∩ M2L) ↪ M2C` is
abelian). -/
theorem not_isSolvable_inf_M2L {H : Subgroup G} (hH : H ≤ S.M2) (hns : ¬ Group.IsSolvable H) :
    ¬ Group.IsSolvable ↥(H ⊓ S.M2L) := by
  intro hs
  apply hns
  have := isSolvable_M2C S
  refine Group.isSolvable_of_ker_le_range (Subgroup.inclusion (inf_le_left : H ⊓ S.M2L ≤ H))
    ((m2C S).comp (Subgroup.inclusion hH)) ?_
  intro x hx
  rw [MonoidHom.mem_ker, MonoidHom.comp_apply] at hx
  have hxL : (x : G) ∈ S.M2L := mem_M2L_of_m2C_eq_one S hx
  exact ⟨⟨x, x.2, hxL⟩, rfl⟩

end Decomp

open scoped MatrixGroups

/-! ### The cover statement: maximality of the listed subgroups

`U3EvenStd.cover` says that every proper subgroup lies in a `G`-conjugate of `M1`, `M2`, `M3`,
`M5` or in an automorphic image of some `M4 j`. We show that no listed subgroup lies in a listed
subgroup of larger order (orders, parities, Zsigmondy primes of `2^{6k} − 1` and `2^{6j} − 1`,
`3`-adic valuations, and two checks inside `M2 = M2C × L₂(q)` via Dickson), so every listed
subgroup is a coatom (`U3EvenStd.M1_coatom`, …), and recover
`U3EvenStd.max_cover` and `U3EvenStd.M4_class`. -/

section CoverArith

lemma cv_coprime_succ (q : ℕ) : Nat.Coprime (q + 1) q :=
  Nat.coprime_self_add_left.mpr (Nat.coprime_one_left q)

lemma cv_coprime_two_pow {m : ℕ} (hm : Odd m) (e : ℕ) : Nat.Coprime (2 ^ e) m :=
  Nat.Coprime.pow_left e (Nat.coprime_two_left.mpr hm)

lemma cv_coprime_succ_pred {q : ℕ} (hq : Even q) : Nat.Coprime (q + 1) (q - 1) := by
  rcases Nat.eq_zero_or_pos q with rfl | hq0
  · simp
  have h2 : Nat.gcd (q + 1) (q - 1) ∣ 2 := by
    have := Nat.dvd_sub (Nat.gcd_dvd_left (q + 1) (q - 1)) (Nat.gcd_dvd_right (q + 1) (q - 1))
    rwa [show q + 1 - (q - 1) = 2 by omega] at this
  rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h | h
  · exact h
  · exfalso
    have := Nat.gcd_dvd_left (q + 1) (q - 1)
    rw [h] at this
    exact Nat.not_even_iff_odd.mpr hq.add_one (even_iff_two_dvd.mpr this)

lemma cv_odd_sub_one {e : ℕ} (he : e ≠ 0) : Odd (2 ^ e - 1) := by
  have : 1 ≤ 2 ^ e := Nat.one_le_two_pow
  obtain ⟨m, hm⟩ : Even (2 ^ e) := Nat.even_pow.mpr ⟨even_two, he⟩
  exact ⟨m - 1, by omega⟩

/-- `x² − 1 = (x + 1)(x − 1)`. -/
lemma cv_sq_sub_one (x : ℕ) : x ^ 2 - 1 = (x + 1) * (x - 1) := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · simp
  have h : 1 ≤ x ^ 2 := Nat.one_le_pow _ _ hx
  zify [h, hx]; ring

/-- `x³ + 1 = (x + 1)(x² − x + 1)`. -/
lemma cv_cube_add_one (x : ℕ) : x ^ 3 + 1 = (x + 1) * (x ^ 2 - x + 1) := by
  have h : x ≤ x ^ 2 := by
    rcases Nat.eq_zero_or_pos x with rfl | hx
    · simp
    · exact Nat.le_self_pow two_ne_zero _
  zify [h]; ring

/-- `x³ + 1 ∣ (x³)² − 1`. -/
lemma cv_cube_dvd (x : ℕ) : x ^ 3 + 1 ∣ (x ^ 3) ^ 2 - 1 := by
  rw [cv_sq_sub_one]; exact dvd_mul_right _ _

lemma cv_two_pow_zmod (k : ℕ) : ((2 : ZMod 27) ^ k) = 2 ^ (k % 18) := by
  conv_lhs => rw [← Nat.div_add_mod k 18, pow_add, pow_mul]
  have : (2 : ZMod 27) ^ 18 = 1 := by decide
  rw [this, one_pow, one_mul]

lemma cv_prime_odd {k : ℕ} (hk : k.Prime) (hk2 : k ≠ 2) : k % 2 = 1 ∧ (k % 3 ≠ 0 ∨ k = 3) := by
  refine ⟨Nat.odd_iff.mp (hk.odd_of_ne_two hk2), ?_⟩
  by_cases h : k % 3 = 0
  · right
    rcases hk.eq_one_or_self_of_dvd 3 (Nat.dvd_of_mod_eq_zero h) with h' | h' <;> omega
  · exact Or.inl h

/-- `27 ∤ q³(q² − 1)` for `q = 2^k`, `k` an odd prime (`v₃(4^k − 1) = 1 + v₃(k)`). -/
lemma cv_not_27_M1 {k : ℕ} (hk : k.Prime) (hk2 : k ≠ 2) :
    ¬ 27 ∣ (2 ^ k) ^ 3 * ((2 ^ k) ^ 2 - 1) := by
  intro h
  obtain ⟨h2, h3⟩ := cv_prime_odd hk hk2
  have h1 : 1 ≤ (2 ^ k) ^ 2 := Nat.one_le_pow _ _ (by positivity)
  have hz := (ZMod.natCast_eq_zero_iff _ 27).mpr h
  push_cast [Nat.cast_sub h1] at hz
  rw [cv_two_pow_zmod] at hz
  generalize hr : k % 18 = r at hz
  have hr18 : r < 18 := hr ▸ Nat.mod_lt _ (by norm_num)
  interval_cases r <;> first | omega | (revert hz; decide)

/-- `27 ∤ q(q² − 1)(q + 1)` for `q = 2^k`, `k` a prime `≥ 5` (`v₃ = 2 v₃(2^k + 1) = 2`). -/
lemma cv_not_27_M2 {k : ℕ} (hk : k.Prime) (hk2 : k ≠ 2) (hk3 : k ≠ 3) :
    ¬ 27 ∣ 2 ^ k * ((2 ^ k) ^ 2 - 1) * (2 ^ k + 1) := by
  intro h
  obtain ⟨h2, h3⟩ := cv_prime_odd hk hk2
  have h1 : 1 ≤ (2 ^ k) ^ 2 := Nat.one_le_pow _ _ (by positivity)
  have hz := (ZMod.natCast_eq_zero_iff _ 27).mpr h
  push_cast [Nat.cast_sub h1] at hz
  rw [cv_two_pow_zmod] at hz
  generalize hr : k % 18 = r at hz
  have hr18 : r < 18 := hr ▸ Nat.mod_lt _ (by norm_num)
  interval_cases r <;> first | omega | (revert hz; decide)

/-- `3(a² − 1)(a³ + 1) < a⁶ − 1` for `a ≥ 4`. -/
lemma cv_six_gt {a : ℕ} (ha : 4 ≤ a) : 3 * ((a ^ 2 - 1) * (a ^ 3 + 1)) < a ^ 6 - 1 := by
  have e1 : (a ^ 2 - 1) * (a ^ 3 + 1) ≤ a ^ 2 * (a ^ 3 + 1) :=
    Nat.mul_le_mul_right _ (Nat.sub_le _ _)
  have e2 : a ^ 2 * (a ^ 3 + 1) = a ^ 5 + a ^ 2 := by ring
  have e3 : a ^ 6 = a * a ^ 5 := by ring
  have e4 : 4 * a ^ 5 ≤ a * a ^ 5 := Nat.mul_le_mul_right _ ha
  have e5 : 16 * a ^ 2 ≤ a ^ 5 := by
    have : a ^ 5 = a ^ 3 * a ^ 2 := by ring
    rw [this]
    refine Nat.mul_le_mul_right _ ?_
    calc 16 ≤ 4 ^ 3 := by norm_num
      _ ≤ a ^ 3 := Nat.pow_le_pow_left ha 3
  have e6 : 1 ≤ a ^ 2 := Nat.one_le_pow _ _ (by omega)
  omega

/-- `9(a² − 1)(a³ + 1) < (a⁵)²` for `a ≥ 4`. -/
lemma cv_size5 {a : ℕ} (ha : 4 ≤ a) : (a ^ 2 - 1) * (a ^ 3 + 1) * 9 < (a ^ 5) ^ 2 := by
  have h3 : 1 ≤ a ^ 3 := Nat.one_le_pow _ _ (by omega)
  have h5 : 1024 ≤ a ^ 5 := by
    calc 1024 = 4 ^ 5 := by norm_num
      _ ≤ a ^ 5 := Nat.pow_le_pow_left ha 5
  have e1 : (a ^ 2 - 1) * (a ^ 3 + 1) ≤ a ^ 2 * (2 * a ^ 3) :=
    Nat.mul_le_mul (Nat.sub_le _ _) (by omega)
  have e2 : a ^ 2 * (2 * a ^ 3) = 2 * a ^ 5 := by ring
  have e3 : 18 * a ^ 5 < a ^ 5 * a ^ 5 := Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
  rw [show (a ^ 5) ^ 2 = a ^ 5 * a ^ 5 by ring]
  omega

/-- `x(x² − 1)` is monotone. -/
lemma cv_mono {x y : ℕ} (h : x ≤ y) : x * (x ^ 2 - 1) ≤ y * (y ^ 2 - 1) :=
  Nat.mul_le_mul h (Nat.sub_le_sub_right (Nat.pow_le_pow_left h 2) 1)

/-- A primitive prime divisor of `2^{6m} − 1` (Zsigmondy; `m ≥ 2`). -/
lemma cv_zsig {m : ℕ} (hm : 2 ≤ m) :
    ∃ p, p.Prime ∧ p ∣ 2 ^ (6 * m) - 1 ∧ ∀ e, 0 < e → e < 6 * m → ¬ p ∣ 2 ^ e - 1 :=
  Nat.exists_prime_dvd_pow_sub_one_primitive (le_refl 2) (by omega)
    (by intro h; injection h with _ h; omega)

lemma cv_p_ne_two {m p : ℕ} (hpd : p ∣ 2 ^ (6 * m) - 1) (hm : 1 ≤ m) : p ≠ 2 := by
  rintro rfl
  have h1 : 2 ^ (6 * m) % 2 = 0 := Nat.two_pow_mod_two_eq_zero.mpr (by omega)
  have h2 := Nat.one_le_two_pow (n := 6 * m)
  omega

lemma cv_p_not_dvd_three {m p : ℕ} (hprim : ∀ e, 0 < e → e < 6 * m → ¬ p ∣ 2 ^ e - 1)
    (hm : 1 ≤ m) : ¬ p ∣ 3 := by
  have := hprim 2 (by norm_num) (by omega)
  norm_num at this
  exact this

lemma cv_p_not_dvd_two_pow {m p : ℕ} (hp : p.Prime) (hpd : p ∣ 2 ^ (6 * m) - 1) (hm : 1 ≤ m)
    (e : ℕ) : ¬ p ∣ 2 ^ e := fun h =>
  cv_p_ne_two hpd hm ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp (hp.dvd_of_dvd_pow h))

/-- For a primitive `p`, `p ∣ 2^e − 1` forces `6m ∣ e`. -/
lemma cv_dvd_of_p_dvd {m p : ℕ} (hpd : p ∣ 2 ^ (6 * m) - 1)
    (hprim : ∀ e, 0 < e → e < 6 * m → ¬ p ∣ 2 ^ e - 1) (hm : 1 ≤ m) {e : ℕ} (he : 0 < e)
    (h : p ∣ 2 ^ e - 1) : 6 * m ∣ e := by
  have hg : p ∣ 2 ^ Nat.gcd (6 * m) e - 1 := by
    rw [← Nat.pow_sub_one_gcd_pow_sub_one]; exact Nat.dvd_gcd hpd h
  have hpos : 0 < Nat.gcd (6 * m) e := Nat.gcd_pos_of_pos_right _ he
  by_cases hlt : Nat.gcd (6 * m) e < 6 * m
  · exact absurd hg (hprim _ hpos hlt)
  · have hle : Nat.gcd (6 * m) e ≤ 6 * m := Nat.le_of_dvd (by omega) (Nat.gcd_dvd_left _ _)
    have : Nat.gcd (6 * m) e = 6 * m := by omega
    rw [← this]; exact Nat.gcd_dvd_right _ _

/-- For a primitive `p`, `p ∣ (2^m)² − 2^m + 1`. -/
lemma cv_p_dvd_B {m p : ℕ} (hp : p.Prime) (hpd : p ∣ 2 ^ (6 * m) - 1)
    (hprim : ∀ e, 0 < e → e < 6 * m → ¬ p ∣ 2 ^ e - 1) (hm : 1 ≤ m) :
    p ∣ (2 ^ m) ^ 2 - 2 ^ m + 1 := by
  have hq : 1 ≤ 2 ^ m := Nat.one_le_two_pow
  have h6 : 2 ^ (6 * m) - 1 = ((2 ^ m) ^ 3 - 1) * (2 ^ m + 1) * ((2 ^ m) ^ 2 - 2 ^ m + 1) := by
    rw [show 2 ^ (6 * m) = (2 ^ m) ^ 6 by rw [← pow_mul, mul_comm]]
    have h2 : 2 ^ m ≤ (2 ^ m) ^ 2 := Nat.le_self_pow two_ne_zero _
    have h3 : 1 ≤ (2 ^ m) ^ 3 := Nat.one_le_pow _ _ hq
    have h6 : 1 ≤ (2 ^ m) ^ 6 := Nat.one_le_pow _ _ hq
    zify [h2, h3, h6]; ring
  rw [h6] at hpd
  rcases (Nat.Prime.dvd_mul hp).mp hpd with h | h
  · rcases (Nat.Prime.dvd_mul hp).mp h with h | h
    · rw [← pow_mul] at h; exact absurd h (hprim (m * 3) (by omega) (by omega))
    · have h' : p ∣ 2 ^ (m * 2) - 1 := by
        rw [pow_mul, cv_sq_sub_one]; exact h.mul_right _
      exact absurd h' (hprim (m * 2) (by omega) (by omega))
  · exact h

/-- `IsU3SubIndex k 1` forces every subindex to be `1` (`k` is prime). -/
lemma cv_subIndex_one {k j : ℕ} (h1 : IsU3SubIndex k 1) (hj : IsU3SubIndex k j) : j = 1 := by
  have hk : k.Prime := by simpa using h1.2.1
  rcases hk.eq_one_or_self_of_dvd j hj.1 with h | h
  · exact h
  · exfalso
    have := hj.2.1
    rw [h, Nat.div_self hk.pos] at this
    exact Nat.not_prime_one this

/-- Two subindices with `j ∣ j'` are equal. -/
lemma cv_subIndex_eq {k j j' : ℕ} (hk : k ≠ 0) (hj : IsU3SubIndex k j) (hj' : IsU3SubIndex k j')
    (h : j ∣ j') : j = j' := by
  obtain ⟨s, rfl⟩ := h
  have e1 := u3_subIndex_mul hj
  have e2 := u3_subIndex_mul hj'
  have hj0 := u3_subIndex_pos hk hj
  have hr : k / j = s * (k / (j * s)) := by
    apply Nat.eq_of_mul_eq_mul_left hj0
    rw [e1, ← mul_assoc, e2]
  have hp := hj.2.1
  rw [hr] at hp
  rcases Nat.prime_mul_iff.mp hp with ⟨-, h⟩ | ⟨-, h⟩
  · exact absurd hj'.2.1 (by rw [h]; exact Nat.not_prime_one)
  · rw [h, mul_one]

end CoverArith

open PSL2 PSL2.Inter in
/-- Dickson's list for `PSL₂(2ⁿ)`, by orders. -/
lemma cv_dickson {F : Type} [Field F] [Fintype F] [DecidableEq F] {n : ℕ}
    (hF : Fintype.card F = 2 ^ n) (hq : 4 ≤ 2 ^ n) (I : Subgroup PSL(2, F)) :
    (Group.IsSolvable I ∧ (Nat.card I ≤ (2 ^ n) ^ 2 ∨ Nat.card I ≤ 24)) ∨ Nat.card I = 60 ∨
      ∃ i, 1 ≤ i ∧ i ∣ n ∧ Nat.card I = 2 ^ i * (2 ^ (2 * i) - 1) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hn : n ≠ 0 := by rintro rfl; norm_num at hq
  have h2 : ringChar F = 2 := ringChar_eq_of_card (p := 2) hF hn
  have hq' : 4 ≤ Fintype.card F := hF ▸ hq
  have hsq : 4 * 2 ^ n ≤ (2 ^ n) ^ 2 := by rw [sq]; exact Nat.mul_le_mul_right _ hq
  have hle : ∀ (X : Subgroup PSL(2, F)) (g : PSL(2, F)), I ≤ X.map (MulAut.conj g).toMonoidHom →
      Nat.card I ≤ Nat.card X := fun X g h =>
    (Subgroup.card_le_of_le h).trans (Subgroup.card_conjugateBy g X).le
  rcases dickson_conj (p := 2) hF hq I with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | he | he |
      he | ⟨i, hi1, hin, he | he⟩
  · refine Or.inl ⟨Subgroup.isSolvable_of_le hg <| Subgroup.isSolvable_conjugateBy _ <| PSL2Even.isSolvable_borel, Or.inl ?_⟩
    refine (hle _ g hg).trans ?_
    rw [card_borel_eq, card_splitTorus₂ h2, hF, sq]
    exact Nat.mul_le_mul_left _ (Nat.sub_le _ _)
  · refine Or.inl ⟨Subgroup.isSolvable_of_le hg <| Subgroup.isSolvable_conjugateBy _ <| (PSL2Even.isSolvable_monomial hq'), Or.inl ?_⟩
    refine (hle _ g hg).trans ?_
    rw [card_monomial₂ h2 hq', hF]
    omega
  · refine Or.inl ⟨Subgroup.isSolvable_of_le hg <| Subgroup.isSolvable_conjugateBy _ <| PSL2Even.isSolvable_nonsplitNormalizer,
      Or.inl ?_⟩
    refine (hle _ g hg).trans ?_
    rw [card_nonsplitNormalizer₂ h2, hF]
    omega
  · obtain ⟨e⟩ := he
    have : Group.IsSolvable (alternatingGroup (Fin 4)) := alternatingGroup.isSolvable (by simp)
    refine Or.inl ⟨Group.isSolvable_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective,
      Or.inr ?_⟩
    rw [Nat.card_congr e.toEquiv]
    have := two_mul_nat_card_alternatingGroup (α := Fin 4)
    rw [Nat.card_perm, Nat.card_eq_fintype_card (α := Fin 4), Fintype.card_fin] at this
    rw [show Nat.factorial 4 = 24 from rfl] at this
    omega
  · obtain ⟨e⟩ := he
    have : Group.IsSolvable (Equiv.Perm (Fin 4)) := Equiv.Perm.isSolvable (by simp)
    refine Or.inl ⟨Group.isSolvable_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective,
      Or.inr ?_⟩
    rw [Nat.card_congr e.toEquiv, Nat.card_perm, Nat.card_eq_fintype_card (α := Fin 4),
      Fintype.card_fin]
    decide
  · obtain ⟨e⟩ := he
    refine Or.inr (Or.inl ?_)
    rw [Nat.card_congr e.toEquiv]
    have := two_mul_nat_card_alternatingGroup (α := Fin 5)
    rw [Nat.card_perm, Nat.card_eq_fintype_card (α := Fin 5), Fintype.card_fin] at this
    rw [show Nat.factorial 5 = 120 from rfl] at this
    omega
  · obtain ⟨e⟩ := he
    refine Or.inr (Or.inr ⟨i, hi1, hin, ?_⟩)
    rw [Nat.card_congr e.toEquiv]
    have h := card_PSL_galois 2 i (by omega)
    have hg : Nat.gcd 2 (2 ^ i - 1) = 1 := Nat.coprime_two_left.mpr (cv_odd_sub_one (by omega))
    rwa [hg, mul_one] at h
  · obtain ⟨e⟩ := he
    refine Or.inr (Or.inr ⟨i, hi1, hin, ?_⟩)
    let _ := Fintype.ofFinite (GaloisField 2 i)
    rw [Nat.card_congr e.toEquiv,
      card_PGL_of_card (GaloisField 2 i) (GaloisField.fintype_card 2 i (by omega))]

section Cover

variable {k : ℕ} (S : U3EvenStd G k)

/-! #### Orders -/

lemma cv_lt_of_mul {a b d A B : ℕ} (ha : a * d = A) (hb : b * d = B) (h : A < B) : a < b :=
  Nat.lt_of_mul_lt_mul_right (show a * d < b * d by rw [ha, hb]; exact h)

lemma card_M3_lt_M2 : Nat.card S.M3 < Nat.card S.M2 := by
  refine cv_lt_of_mul S.card_M3 S.card_M2 ?_
  have hq := std_four_le S
  generalize 2 ^ k = x at hq ⊢
  have h1 : 4 * x ≤ x ^ 2 := by rw [sq]; exact Nat.mul_le_mul_right _ hq
  have h2 : 3 * x ≤ x ^ 2 - 1 := by omega
  have h3 : x * (3 * x) ≤ x * (x ^ 2 - 1) := Nat.mul_le_mul_left _ h2
  have h4 : 4 * x ≤ x * x := Nat.mul_le_mul_right _ hq
  have e : x * (3 * x) = 3 * (x * x) := by ring
  have h5 : 6 * (x + 1) < x * (x ^ 2 - 1) := by omega
  calc 6 * (x + 1) ^ 2 = 6 * (x + 1) * (x + 1) := by ring
    _ < x * (x ^ 2 - 1) * (x + 1) := Nat.mul_lt_mul_of_pos_right h5 (by omega)

lemma card_M5_lt_M3 : Nat.card S.M5 < Nat.card S.M3 := by
  refine cv_lt_of_mul S.card_M5 S.card_M3 ?_
  generalize 2 ^ k = x
  have : (x + 1) ^ 2 = x ^ 2 + 2 * x + 1 := by ring
  omega

lemma card_M3_lt_M1 : Nat.card S.M3 < Nat.card S.M1 :=
  (card_M3_lt_M2 S).trans (card_M2_lt_M1 S)

lemma card_M5_lt_M1 : Nat.card S.M5 < Nat.card S.M1 :=
  (card_M5_lt_M3 S).trans (card_M3_lt_M1 S)

lemma card_M1_lt_G : Nat.card S.M1 < Nat.card G := by
  refine cv_lt_of_mul S.card_M1 S.card_G ?_
  have hq := std_four_le S
  generalize 2 ^ k = x at hq ⊢
  have h1 : 4 * x ≤ x ^ 2 := by rw [sq]; exact Nat.mul_le_mul_right _ hq
  have hA : 0 < x ^ 3 * (x ^ 2 - 1) := Nat.mul_pos (pow_pos (by omega) 3) (by omega)
  have e : x ^ 3 * (x ^ 2 - 1) * (x ^ 3 + 1) =
      x ^ 3 * (x ^ 2 - 1) * x ^ 3 + x ^ 3 * (x ^ 2 - 1) := by ring
  have : 0 < x ^ 3 * (x ^ 2 - 1) * x ^ 3 := Nat.mul_pos hA (pow_pos (by omega) 3)
  omega

lemma cv_ne_top {X : Subgroup G} (h : Nat.card X < Nat.card G) : X ≠ ⊤ := by
  rintro rfl; rw [Subgroup.card_top] at h; exact lt_irrefl _ h

lemma cv_ne_top_of_le_M1 {X : Subgroup G} (h : Nat.card X ≤ Nat.card S.M1) : X ≠ ⊤ :=
  cv_ne_top (h.trans_lt (card_M1_lt_G S))

lemma cv_conj_ne_top {X : Subgroup G} (h : Nat.card X ≤ Nat.card S.M1) (g : G) :
    conjugateBy g X ≠ ⊤ :=
  cv_ne_top_of_le_M1 S (by rw [card_conjugateBy]; exact h)

lemma cv_M1_ne_top : S.M1 ≠ ⊤ := cv_ne_top_of_le_M1 S le_rfl
lemma cv_M4_ne_top {j : ℕ} (hj : IsU3SubIndex k j) : S.M4 j ≠ ⊤ :=
  cv_ne_top_of_le_M1 S (card_M4_lt_M1 S hj).le

lemma cv_k_prime (h1 : IsU3SubIndex k 1) : k.Prime ∧ k ≠ 2 := by
  have := h1.2; simpa using this

lemma cv_d_three (h1 : IsU3SubIndex k 1) : u3d (2 ^ k) = 3 := by
  obtain ⟨hk, hk2⟩ := cv_k_prime h1
  exact (u3_d_eq_three_iff _).mpr (u3_three_dvd_succ (hk.odd_of_ne_two hk2))

/-- `|M4 1| = 72 c`, `c = gcd(k, d)`. -/
lemma cv_card_M4_one (h1 : IsU3SubIndex k 1) :
    Nat.card (S.M4 1) = 72 * Nat.gcd (k / 1) (u3d (2 ^ k)) := by
  have h := S.card_M4 1 h1
  have hd : u3d (2 ^ 1) = 3 := by norm_num [u3d]
  rw [hd] at h
  norm_num at h ⊢
  omega

/-! #### `M2`, `M3` against `M1` -/

lemma cv_M2_not_dvd_M1 : ¬ Nat.card S.M2 ∣ Nat.card S.M1 := by
  intro h
  have h' := Nat.mul_dvd_mul_right h (u3d (2 ^ k))
  rw [S.card_M2, S.card_M1] at h'
  have hq := std_four_le S
  generalize 2 ^ k = x at hq h'
  have h1 : 4 * x ≤ x ^ 2 := by rw [sq]; exact Nat.mul_le_mul_right _ hq
  have hpos : 0 < x * (x ^ 2 - 1) := Nat.mul_pos (by omega) (by omega)
  have e : x ^ 3 * (x ^ 2 - 1) = x * (x ^ 2 - 1) * x ^ 2 := by ring
  rw [e] at h'
  have := Nat.Coprime.eq_one_of_dvd ((cv_coprime_succ x).pow_right 2)
    (Nat.dvd_of_mul_dvd_mul_left hpos h')
  omega

lemma cv_M3_not_dvd_M1 : ¬ Nat.card S.M3 ∣ Nat.card S.M1 := by
  intro h
  have h' := Nat.mul_dvd_mul_right h (u3d (2 ^ k))
  rw [S.card_M3, S.card_M1] at h'
  have hq := std_four_le S
  have hev : Even (2 ^ k) := Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩
  generalize 2 ^ k = x at hq h' hev
  have e : x ^ 3 * (x ^ 2 - 1) = (x + 1) * (x ^ 3 * (x - 1)) := by rw [cv_sq_sub_one]; ring
  have h2 : (x + 1) * (x + 1) ∣ (x + 1) * (x ^ 3 * (x - 1)) := by
    rw [← e]; exact (Dvd.intro_left 6 (by ring)).trans h'
  have h3 := Nat.dvd_of_mul_dvd_mul_left (by omega) h2
  have hc : Nat.Coprime (x + 1) (x ^ 3 * (x - 1)) :=
    Nat.Coprime.mul_right ((cv_coprime_succ x).pow_right 3) (cv_coprime_succ_pred hev)
  have := hc.eq_one_of_dvd h3
  omega

/-! #### Zsigmondy for `M5` -/

lemma cv_M5_zsig : ∃ p, p.Prime ∧ p ∣ Nat.card S.M5 ∧ ¬ p ∣ Nat.card S.M1 ∧
    ¬ p ∣ Nat.card S.M2 ∧ ¬ p ∣ Nat.card S.M3 ∧
    ∀ j, IsU3SubIndex k j → ¬ p ∣ Nat.card (S.M4 j) := by
  have hk := S.two_le
  obtain ⟨p, hp, hpd, hprim⟩ := cv_zsig hk
  have h3 := cv_p_not_dvd_three hprim (by omega : 1 ≤ k)
  have h2 := cv_p_not_dvd_two_pow hp hpd (by omega : 1 ≤ k)
  have hd : ∀ q, ¬ p ∣ u3d q := fun q h => h3 (h.trans (u3_d_dvd_three q))
  have hsq : ¬ p ∣ (2 ^ k) ^ 2 - 1 := by
    rw [← pow_mul]; exact hprim (k * 2) (by omega) (by omega)
  have hsucc : ¬ p ∣ 2 ^ k + 1 := fun h =>
    hsq (h.trans (by rw [cv_sq_sub_one]; exact dvd_mul_right _ _))
  have hmul : ∀ {n q : ℕ}, p ∣ n → p ∣ n * u3d q := fun h => h.mul_right _
  refine ⟨p, hp, ?_, ?_, ?_, ?_, ?_⟩
  · have hB := cv_p_dvd_B hp hpd hprim (by omega : 1 ≤ k)
    have : p ∣ Nat.card S.M5 * u3d (2 ^ k) := by rw [S.card_M5]; exact hB.mul_left _
    rcases (Nat.Prime.dvd_mul hp).mp this with h | h
    · exact h
    · exact absurd h (hd _)
  · intro h
    have := hmul (q := 2 ^ k) h
    rw [S.card_M1] at this
    rcases (Nat.Prime.dvd_mul hp).mp this with h | h
    · rw [← pow_mul] at h; exact h2 _ h
    · exact hsq h
  · intro h
    have := hmul (q := 2 ^ k) h
    rw [S.card_M2] at this
    rcases (Nat.Prime.dvd_mul hp).mp this with h | h
    · rcases (Nat.Prime.dvd_mul hp).mp h with h | h
      · exact h2 _ h
      · exact hsq h
    · exact hsucc h
  · intro h
    have := hmul (q := 2 ^ k) h
    rw [S.card_M3] at this
    rcases (Nat.Prime.dvd_mul hp).mp this with h | h
    · rcases (Nat.Prime.dvd_mul hp).mp (show p ∣ 2 * 3 by simpa using h) with h | h
      · exact h2 1 (by simpa using h)
      · exact h3 h
    · exact hsucc (hp.dvd_of_dvd_pow h)
  · intro j hj h
    have hj0 := u3_subIndex_pos (std_k_ne_zero S) hj
    have hjk := u3_subIndex_lt (std_k_ne_zero S) hj
    have := hmul (q := 2 ^ j) h
    rw [S.card_M4 j hj] at this
    rcases (Nat.Prime.dvd_mul hp).mp this with h | h
    · rcases (Nat.Prime.dvd_mul hp).mp h with h | h
      · rcases (Nat.Prime.dvd_mul hp).mp h with h | h
        · rw [← pow_mul] at h; exact h2 _ h
        · rw [← pow_mul] at h; exact hprim (j * 2) (by omega) (by omega) h
      · have hd' : (2 ^ j) ^ 3 + 1 ∣ 2 ^ (j * 3 * 2) - 1 := by
          rw [pow_mul, pow_mul]; exact cv_cube_dvd _
        exact hprim (j * 3 * 2) (by omega) (by omega) (h.trans hd')
    · exact h3 ((h.trans (Nat.gcd_dvd_right _ _)).trans (u3_d_dvd_three _))

/-! #### `M4 j` against `M4 j'` (Zsigmondy for `2^{6j} − 1`) -/

lemma cv_M4_dvd_M4 {j j' : ℕ} (hj : IsU3SubIndex k j) (hj' : IsU3SubIndex k j')
    (h : Nat.card (S.M4 j) ∣ Nat.card (S.M4 j')) : j = j' := by
  have hk0 := std_k_ne_zero S
  have hj0 := u3_subIndex_pos hk0 hj
  have hj0' := u3_subIndex_pos hk0 hj'
  by_cases h1 : j = 1
  · subst h1; exact (cv_subIndex_one hj hj').symm
  by_cases h1' : j' = 1
  · subst h1'; exact cv_subIndex_one hj' hj
  obtain ⟨t, ht, htd, hprim⟩ := cv_zsig (m := j) (by omega)
  have h3 := cv_p_not_dvd_three hprim (by omega : 1 ≤ j)
  have h2 := cv_p_not_dvd_two_pow ht htd (by omega : 1 ≤ j)
  have hB := cv_p_dvd_B ht htd hprim (by omega : 1 ≤ j)
  have htj : t ∣ Nat.card (S.M4 j) := by
    have : t ∣ Nat.card (S.M4 j) * u3d (2 ^ j) := by
      rw [S.card_M4 j hj, cv_cube_add_one]
      exact Dvd.dvd.mul_right (Dvd.dvd.mul_left (hB.mul_left _) _) _
    rcases (Nat.Prime.dvd_mul ht).mp this with h | h
    · exact h
    · exact absurd (h.trans (u3_d_dvd_three _)) h3
  have ht' : t ∣ Nat.card (S.M4 j') * u3d (2 ^ j') := (htj.trans h).mul_right _
  rw [S.card_M4 j' hj'] at ht'
  have hdiv : 6 * j ∣ 6 * j' := by
    rcases (Nat.Prime.dvd_mul ht).mp ht' with h | h
    · rcases (Nat.Prime.dvd_mul ht).mp h with h | h
      · rcases (Nat.Prime.dvd_mul ht).mp h with h | h
        · rw [← pow_mul] at h; exact absurd h (h2 _)
        · rw [← pow_mul] at h
          exact (cv_dvd_of_p_dvd htd hprim (by omega) (by omega) h).trans ⟨3, by ring⟩
      · have hd' : (2 ^ j') ^ 3 + 1 ∣ 2 ^ (6 * j') - 1 := by
          rw [show 6 * j' = j' * 3 * 2 by ring, pow_mul, pow_mul]; exact cv_cube_dvd _
        exact cv_dvd_of_p_dvd htd hprim (by omega) (by omega) (h.trans hd')
    · exact absurd ((h.trans (Nat.gcd_dvd_right _ _)).trans (u3_d_dvd_three _)) h3
  exact cv_subIndex_eq hk0 hj hj' (Nat.dvd_of_mul_dvd_mul_left (by norm_num) hdiv)

/-! #### `M3` against `M4 j` -/

lemma cv_M3_not_dvd_M4 {j : ℕ} (hj : IsU3SubIndex k j) :
    ¬ Nat.card S.M3 ∣ Nat.card (S.M4 j) := by
  intro h
  have hk0 := std_k_ne_zero S
  have := std_finite S
  have hj0 := u3_subIndex_pos hk0 hj
  have hc3 : Nat.gcd (k / j) (u3d (2 ^ k)) ∣ 3 := (Nat.gcd_dvd_right _ _).trans (u3_d_dvd_three _)
  by_cases h1 : j = 1
  · subst h1
    obtain ⟨hk, hk2⟩ := cv_k_prime hj
    have hd := cv_d_three hj
    have hc := cv_card_M4_one S hj
    have h3 := S.card_M3
    rw [hd] at h3
    have hM3 : Nat.card S.M3 = 2 * (2 ^ k + 1) ^ 2 := by omega
    have hle := Nat.le_of_dvd Nat.card_pos h
    have hcl : Nat.gcd (k / 1) (u3d (2 ^ k)) ≤ 3 := Nat.le_of_dvd (by norm_num) hc3
    have h216 : 2 * (2 ^ k + 1) ^ 2 ≤ 216 := by rw [← hM3]; omega
    have hk3 : 3 ≤ k := by have := hk.two_le; omega
    have hk3' : k = 3 := by
      by_contra hne
      have : 16 ≤ 2 ^ k := by
        calc 16 = 2 ^ 4 := by norm_num
          _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)
      have : 16 * 16 ≤ (2 ^ k + 1) ^ 2 := by rw [sq]; exact Nat.mul_le_mul (by omega) (by omega)
      omega
    subst hk3'
    have hg : Nat.gcd (3 / 1) (u3d (2 ^ 3)) = 3 := by norm_num [u3d]
    rw [hg] at hc
    rw [hM3, hc] at h
    norm_num at h
  · have hj2 : 2 ≤ j := by omega
    have ha4 : 4 ≤ 2 ^ j := u3_four_le_two_pow hj2
    have hqa : 2 ^ k = (2 ^ j) ^ (k / j) := by rw [← pow_mul, u3_subIndex_mul hj]
    have hodd : Odd (2 ^ k + 1) := (Nat.even_pow.mpr ⟨even_two, hk0⟩).add_one
    have hcd : Nat.gcd (k / j) (u3d (2 ^ k)) * u3d (2 ^ k) ∣ 9 :=
      Nat.mul_dvd_mul hc3 (u3_d_dvd_three _)
    -- `(q + 1)² ∣ (a² − 1)(a³ + 1) c d`
    have hdiv : (2 ^ k + 1) ^ 2 ∣ ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) *
        (Nat.gcd (k / j) (u3d (2 ^ k)) * u3d (2 ^ k)) := by
      have e2 : Nat.card S.M3 * u3d (2 ^ k) ∣
          Nat.card (S.M4 j) * u3d (2 ^ j) * u3d (2 ^ k) :=
        Nat.mul_dvd_mul_right (h.mul_right _) _
      rw [S.card_M3, S.card_M4 j hj] at e2
      have e3 : (2 ^ k + 1) ^ 2 ∣ (2 ^ j) ^ 3 * (((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) *
          (Nat.gcd (k / j) (u3d (2 ^ k)) * u3d (2 ^ k))) := by
        refine ((Dvd.intro_left 6 rfl).trans e2).trans ⟨1, by ring⟩
      have hco : Nat.Coprime ((2 ^ k + 1) ^ 2) ((2 ^ j) ^ 3) := by
        rw [← pow_mul]
        exact (cv_coprime_two_pow hodd.pow _).symm
      exact hco.dvd_of_dvd_mul_left e3
    generalize hm : Nat.gcd (k / j) (u3d (2 ^ k)) * u3d (2 ^ k) = m at hdiv hcd
    have hm9 : m ≤ 9 := Nat.le_of_dvd (by norm_num) hcd
    have hm0 : 0 < m := Nat.pos_of_ne_zero (fun h0 => by rw [h0] at hcd; norm_num at hcd)
    have hsq1 : 15 ≤ (2 ^ j) ^ 2 - 1 := by
      have : 16 ≤ (2 ^ j) ^ 2 := by
        rw [sq]; exact le_trans (by norm_num) (Nat.mul_le_mul ha4 ha4)
      omega
    have hYpos : 0 < ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * m :=
      Nat.mul_pos (Nat.mul_pos (by omega) (by positivity)) hm0
    rcases (show k / j = 3 ∨ 5 ≤ k / j by
      have hp := hj.2.1
      have h3 := u3_subIndex_three_le hj
      by_contra hne
      have h4 : k / j = 4 := by omega
      rw [h4] at hp; exact absurd hp (by decide)) with hr3 | hr5
    · -- `q = a³`
      rw [hqa, hr3] at hdiv
      have e : ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * m =
          ((2 ^ j) ^ 3 + 1) * (((2 ^ j) ^ 2 - 1) * m) := by ring
      rw [e, sq] at hdiv
      have h4 := Nat.dvd_of_mul_dvd_mul_left (by positivity) hdiv
      have h5 : (2 ^ j) ^ 3 + 1 ≤ ((2 ^ j) ^ 2 - 1) * 9 :=
        (Nat.le_of_dvd (Nat.mul_pos (by omega) hm0) h4).trans (Nat.mul_le_mul_left _ hm9)
      have hj3 : j ≤ 3 := by
        by_contra hne
        have h16 : 16 ≤ 2 ^ j := by
          calc 16 = 2 ^ 4 := by norm_num
            _ ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
        have e1 : 16 * (2 ^ j) ^ 2 ≤ (2 ^ j) ^ 3 := by
          rw [show (2 ^ j) ^ 3 = 2 ^ j * (2 ^ j) ^ 2 by ring]
          exact Nat.mul_le_mul_right _ h16
        omega
      have hm' : m = 1 ∨ m = 3 ∨ m = 9 := by
        obtain ⟨i, hi, rfl⟩ := (Nat.dvd_prime_pow Nat.prime_three).mp (show m ∣ 3 ^ 2 from hcd)
        interval_cases i <;> simp
      interval_cases j <;> rcases hm' with rfl | rfl | rfl <;> norm_num at h4
    · -- `q ≥ a⁵`: sizes
      have hq5 : (2 ^ j) ^ 5 ≤ 2 ^ k := by
        rw [hqa]; exact Nat.pow_le_pow_right (by omega) hr5
      have hle := Nat.le_of_dvd hYpos hdiv
      have e1 := cv_size5 ha4
      have e2 : ((2 ^ j) ^ 5) ^ 2 ≤ (2 ^ k + 1) ^ 2 := Nat.pow_le_pow_left (by omega) 2
      have e3 : ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * m ≤
          ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * 9 := Nat.mul_le_mul_left _ hm9
      omega

/-! #### Projections into `M2 = M2C × L₂(q)` -/

/-- For `H ≤ M2`, the projection `H → M2L ≅ L₂(q)`: `|H| = |K| |I|` with the kernel `K`
embedded in `M2C`, and `H` is solvable when the image `I` is. -/
lemma cv_proj {H : Subgroup G} (hH : H ≤ S.M2) :
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    ∃ f : H →* PSL(2, GaloisField 2 k),
      Nat.card H = Nat.card f.ker * Nat.card f.range ∧ Nat.card f.ker ∣ Nat.card S.M2C ∧
      (Group.IsSolvable f.range → Group.IsSolvable H) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨e⟩ := S.M2L_iso
  let f : H →* PSL(2, GaloisField 2 k) :=
    e.toMonoidHom.comp ((m2L S).comp (Subgroup.inclusion hH))
  let φ : f.ker →* S.M2C := (m2C S).comp ((Subgroup.inclusion hH).comp f.ker.subtype)
  have hker : ∀ x : f.ker, m2L S (Subgroup.inclusion hH (x : H)) = 1 := fun x => by
    have hx := x.2
    rw [MonoidHom.mem_ker] at hx
    exact e.injective (by rw [map_one]; exact hx)
  have hφ : Function.Injective φ := by
    intro x y hxy
    have h1 := m2C_mul_m2L S (Subgroup.inclusion hH (x : H))
    have h2 := m2C_mul_m2L S (Subgroup.inclusion hH (y : H))
    have hc : m2C S (Subgroup.inclusion hH (x : H)) = m2C S (Subgroup.inclusion hH (y : H)) :=
      hxy
    rw [hker x, hc] at h1
    rw [hker y] at h2
    exact Subtype.ext (Subtype.ext (h1.symm.trans h2))
  refine ⟨f, ?_, Subgroup.card_dvd_of_injective φ hφ, fun hI => ?_⟩
  · rw [Subgroup.card_eq_card_quotient_mul_card_subgroup f.ker,
      Nat.card_congr (QuotientGroup.quotientKerEquivRange f).toEquiv, mul_comm]
  · have := hI
    have := isSolvable_M2C S
    have : Group.IsSolvable f.ker := Group.isSolvable_of_isSolvable_injective hφ
    exact Group.isSolvable_of_ker_le_range f.ker.subtype f.rangeRestrict
      (by rw [MonoidHom.ker_rangeRestrict, Subgroup.range_subtype])

/-- `M3` has a subgroup of index `2` (the preimage of `A₃`). -/
lemma cv_M3_half : ∃ H : Subgroup G, H ≤ S.M3 ∧ Nat.card H * 2 = Nat.card S.M3 := by
  obtain ⟨-, -, -, -, -, π, hπ, -⟩ := S.M3_T
  let A : Subgroup S.M3 := (alternatingGroup (Fin 3)).comap π
  have hA : A.index = 2 := by
    rw [(alternatingGroup (Fin 3)).index_comap_of_surjective hπ]
    exact alternatingGroup.index_eq_two
  refine ⟨A.map S.M3.subtype, Subgroup.map_subtype_le A, ?_⟩
  rw [Subgroup.card_map_of_injective S.M3.subtype_injective, ← hA, Subgroup.card_mul_index]

open PSL2 PSL2.Inter in
/-- **(S1)** `M3` lies in no conjugate of `M2`: its odd subgroup of order `3(q+1)²/d` would
project onto an odd subgroup of `L₂(q)`, of order `≤ q + 1` (a torus), with kernel in `M2C`. -/
lemma cv_M3_not_le_M2 (g : G) : ¬ S.M3 ≤ conjugateBy g S.M2 := by
  intro hle
  have := std_finite S
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨H0, hH0, hc0⟩ := cv_M3_half S
  have hH : conjugateBy g⁻¹ H0 ≤ S.M2 := by
    have := conjugateBy_mono (g := g⁻¹) (hH0.trans hle)
    rwa [conjugateBy_inv_conjugateBy] at this
  have hcH : Nat.card (conjugateBy g⁻¹ H0) * 2 = Nat.card S.M3 := by rw [card_conjugateBy]; exact hc0
  have hd3 : Nat.card (conjugateBy g⁻¹ H0) * u3d (2 ^ k) = 3 * (2 ^ k + 1) ^ 2 := by
    have h := S.card_M3
    rw [← hcH] at h
    apply Nat.eq_of_mul_eq_mul_right (by norm_num : 0 < 2)
    calc Nat.card (conjugateBy g⁻¹ H0) * u3d (2 ^ k) * 2
        = Nat.card (conjugateBy g⁻¹ H0) * 2 * u3d (2 ^ k) := by ring
      _ = 6 * (2 ^ k + 1) ^ 2 := h
      _ = 3 * (2 ^ k + 1) ^ 2 * 2 := by ring
  have hodd : Odd (Nat.card (conjugateBy g⁻¹ H0)) := by
    refine u3_odd_of_mul_u3d hd3 (Odd.mul (by decide) (Odd.pow ?_))
    exact (Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩).add_one
  obtain ⟨f, hcard, hker, -⟩ := cv_proj S hH
  have hIodd : Odd (Nat.card f.range) :=
    Odd.of_dvd_nat hodd ⟨Nat.card f.ker, by rw [hcard, mul_comm]⟩
  let _ : Fintype (GaloisField 2 k) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField 2 k) = 2 ^ k := GaloisField.fintype_card 2 k (std_k_ne_zero S)
  classical
  have hq : 4 ≤ Fintype.card (GaloisField 2 k) := hF ▸ std_four_le S
  have h2 : ringChar (GaloisField 2 k) = 2 :=
    ringChar_eq_of_card (p := 2) hF (std_k_ne_zero S)
  have hI : Nat.card f.range ≤ 2 ^ k + 1 := by
    rcases u3_odd_le_torus hF hq hIodd with ⟨g', hg'⟩ | ⟨g', hg'⟩
    · refine (Subgroup.card_le_of_le hg').trans ?_
      rw [Subgroup.card_conjugateBy, card_splitTorus₂ h2, hF]; omega
    · refine (Subgroup.card_le_of_le hg').trans (le_of_eq ?_)
      rw [Subgroup.card_conjugateBy, card_nonsplitTorus₂ h2, hF]
  have hK : Nat.card f.ker ≤ Nat.card S.M2C := Nat.le_of_dvd Nat.card_pos hker
  have e1 : Nat.card (conjugateBy g⁻¹ H0) * u3d (2 ^ k) ≤
      Nat.card S.M2C * u3d (2 ^ k) * (2 ^ k + 1) := by
    rw [hcard]
    calc Nat.card f.ker * Nat.card f.range * u3d (2 ^ k)
        ≤ Nat.card S.M2C * (2 ^ k + 1) * u3d (2 ^ k) :=
          Nat.mul_le_mul_right _ (Nat.mul_le_mul hK hI)
      _ = Nat.card S.M2C * u3d (2 ^ k) * (2 ^ k + 1) := by ring
  rw [hd3, S.card_M2C, sq] at e1
  have : 0 < (2 ^ k + 1) * (2 ^ k + 1) := by positivity
  omega

/-- `M4 j` is not solvable for `j ≥ 2` (it contains `L₂(2^j)`). -/
lemma cv_M4_not_solvable {j : ℕ} (hj : IsU3SubIndex k j) (hj2 : 2 ≤ j) :
    ¬ Group.IsSolvable (S.M4 j) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨g0, L0, hL0, ⟨eL⟩⟩ := S.M4_M2 j hj
  intro hs
  let _ := Fintype.ofFinite (GaloisField 2 j)
  refine Group.not_isSolvable_of_mulEquiv eL (PSL2.not_isSolvable_PSL _ ?_)
    (Group.isSolvable_of_isSolvable_injective (Subgroup.inclusion_injective
      (hL0.trans inf_le_left)))
  rw [GaloisField.fintype_card 2 j (by omega)]
  exact u3_four_le_two_pow hj2

/-- `2^{3j} ∣ |M4 j|`. -/
lemma cv_two_pow_dvd_M4 {j : ℕ} (hj : IsU3SubIndex k j) : 2 ^ (3 * j) ∣ Nat.card (S.M4 j) := by
  apply u3_dvd_of_mul_u3d (q := 2 ^ j) (cv_coprime_two_pow (by decide) _)
  rw [S.card_M4 j hj, show 2 ^ (3 * j) = (2 ^ j) ^ 3 by rw [← pow_mul, mul_comm]]
  exact ((dvd_mul_right _ _).mul_right _).mul_right _

/-- **(P1)** for `j ≥ 2`, `M4 j` lies in no conjugate of `M2`: its image in `L₂(q)` is
nonsolvable, with `2^{3j}` dividing its order; Dickson leaves `L₂(2^i)`, `i ≥ 3j`, too large. -/
lemma cv_M4_not_le_M2 {j : ℕ} (hj : IsU3SubIndex k j) (hj2 : 2 ≤ j) (g : G) :
    ¬ S.M4 j ≤ conjugateBy g S.M2 := by
  intro hle
  have := std_finite S
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hH : conjugateBy g⁻¹ (S.M4 j) ≤ S.M2 := by
    have := conjugateBy_mono (g := g⁻¹) hle
    rwa [conjugateBy_inv_conjugateBy] at this
  have hcH : Nat.card (conjugateBy g⁻¹ (S.M4 j)) = Nat.card (S.M4 j) := card_conjugateBy _ _
  have hns : ¬ Group.IsSolvable (conjugateBy g⁻¹ (S.M4 j)) := fun h =>
    cv_M4_not_solvable S hj hj2 (isSolvable_conjugateBy_iff.mp h)
  obtain ⟨f, hcard, hker, hsol⟩ := cv_proj S hH
  have hkodd : Odd (Nat.card f.ker) := by
    refine Odd.of_dvd_nat ?_ hker
    refine u3_odd_of_mul_u3d S.card_M2C ?_
    exact (Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩).add_one
  have h2I : 2 ^ (3 * j) ∣ Nat.card f.range := by
    have := cv_two_pow_dvd_M4 S hj
    rw [← hcH, hcard] at this
    exact (cv_coprime_two_pow hkodd _).dvd_of_dvd_mul_left this
  have h64 : 64 ∣ Nat.card f.range :=
    (pow_dvd_pow 2 (by omega : 6 ≤ 3 * j)).trans h2I
  have hIH : Nat.card f.range ≤ Nat.card (S.M4 j) := by
    rw [← hcH, hcard]; exact Nat.le_mul_of_pos_left _ Nat.card_pos
  let _ : Fintype (GaloisField 2 k) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField 2 k) = 2 ^ k := GaloisField.fintype_card 2 k (std_k_ne_zero S)
  classical
  rcases cv_dickson hF (std_four_le S) f.range with ⟨hs, -⟩ | h60 | ⟨i, hi1, -, hi⟩
  · exact hns (hsol hs)
  · rw [h60] at h64; norm_num at h64
  · rw [hi] at h2I
    have h3 : 3 * j ≤ i := (Nat.pow_dvd_pow_iff_le_right (by norm_num)).mp
      ((cv_coprime_two_pow (cv_odd_sub_one (by omega)) _).dvd_of_dvd_mul_right h2I)
    have ha4 : 4 ≤ 2 ^ j := u3_four_le_two_pow hj2
    have hx : (2 ^ j) ^ 3 ≤ 2 ^ i := by
      rw [← pow_mul]; exact Nat.pow_le_pow_right (by norm_num) (by omega)
    have hI2 : Nat.card f.range = 2 ^ i * ((2 ^ i) ^ 2 - 1) := by
      rw [hi, ← pow_mul, mul_comm i 2]
    have hlow := cv_mono hx
    rw [← hI2] at hlow
    have hup : Nat.card (S.M4 j) ≤ (2 ^ j) ^ 3 * ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * 3 := by
      have e := S.card_M4 j hj
      have hc : Nat.gcd (k / j) (u3d (2 ^ k)) ≤ 3 :=
        Nat.le_of_dvd (by norm_num) ((Nat.gcd_dvd_right _ _).trans (u3_d_dvd_three _))
      calc Nat.card (S.M4 j) ≤ Nat.card (S.M4 j) * u3d (2 ^ j) :=
            Nat.le_mul_of_pos_right _ (u3_d_pos _)
        _ = (2 ^ j) ^ 3 * ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) *
            Nat.gcd (k / j) (u3d (2 ^ k)) := e
        _ ≤ (2 ^ j) ^ 3 * ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * 3 :=
            Nat.mul_le_mul_left _ hc
    have hlt := cv_six_gt ha4
    have e6 : ((2 ^ j) ^ 3) ^ 2 = (2 ^ j) ^ 6 := by ring
    have hpos : 0 < (2 ^ j) ^ 3 := by positivity
    have key : (2 ^ j) ^ 3 * ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * 3 <
        (2 ^ j) ^ 3 * (((2 ^ j) ^ 3) ^ 2 - 1) := by
      rw [e6]
      calc (2 ^ j) ^ 3 * ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * 3
          = (2 ^ j) ^ 3 * (3 * (((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1))) := by ring
        _ < (2 ^ j) ^ 3 * ((2 ^ j) ^ 6 - 1) := Nat.mul_lt_mul_of_pos_left hlt hpos
    omega

/-- **(P2)** `q = 8`: `M4 1 ≅ PGU₃(2)` (order `216`) lies in no conjugate of `M2 ≅ 3 × L₂(8)`:
its image in `L₂(8)` would have order between `72` and `216`, which Dickson excludes. -/
lemma cv_M4_one_not_le_M2_eight (h1 : IsU3SubIndex k 1) (hk3 : k = 3) (g : G) :
    ¬ S.M4 1 ≤ conjugateBy g S.M2 := by
  subst hk3
  intro hle
  have := std_finite S
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hH : conjugateBy g⁻¹ (S.M4 1) ≤ S.M2 := by
    have := conjugateBy_mono (g := g⁻¹) hle
    rwa [conjugateBy_inv_conjugateBy] at this
  have hcH : Nat.card (conjugateBy g⁻¹ (S.M4 1)) = 216 := by
    rw [card_conjugateBy, cv_card_M4_one S h1]; norm_num [u3d]
  have hC : Nat.card S.M2C = 3 := by
    have := S.card_M2C
    norm_num [u3d] at this
    omega
  obtain ⟨f, hcard, hker, -⟩ := cv_proj S hH
  have hK : Nat.card f.ker ≤ 3 := by have := Nat.le_of_dvd Nat.card_pos hker; omega
  have hc' : Nat.card f.ker * Nat.card f.range = 216 := by rw [← hcard, hcH]
  have hI1 : 72 ≤ Nat.card f.range := by
    by_contra hlt
    have : Nat.card f.ker * Nat.card f.range ≤ 3 * 71 := Nat.mul_le_mul hK (by omega)
    omega
  have hI2 : Nat.card f.range ≤ 216 := by
    rw [← hc']; exact Nat.le_mul_of_pos_left _ Nat.card_pos
  let _ : Fintype (GaloisField 2 3) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField 2 3) = 2 ^ 3 := GaloisField.fintype_card 2 3 (by norm_num)
  classical
  rcases cv_dickson hF (by norm_num) f.range with ⟨-, h | h⟩ | h60 | ⟨i, hi1, hik, hi⟩
  · rw [show ((2 : ℕ) ^ 3) ^ 2 = 64 by norm_num] at h; omega
  · omega
  · omega
  · rcases (Nat.dvd_prime Nat.prime_three).mp hik with rfl | rfl
    · rw [show (2 : ℕ) ^ 1 * (2 ^ (2 * 1) - 1) = 6 by norm_num] at hi; omega
    · rw [show (2 : ℕ) ^ 3 * (2 ^ (2 * 3) - 1) = 504 by norm_num] at hi; omega

/-- `M4 j` lies in no conjugate of `M2`. -/
lemma cv_M4_not_le_M2' {j : ℕ} (hj : IsU3SubIndex k j) (g : G) : ¬ S.M4 j ≤ conjugateBy g S.M2 := by
  have hj0 := u3_subIndex_pos (std_k_ne_zero S) hj
  by_cases hj1 : j = 1
  · subst hj1
    obtain ⟨hk, hk2⟩ := cv_k_prime hj
    by_cases hk3 : k = 3
    · exact cv_M4_one_not_le_M2_eight S hj hk3 g
    · intro hle
      have h9 : 9 ∣ Nat.card S.M2 := by
        have h := Subgroup.card_dvd_of_le hle
        rw [card_conjugateBy, cv_card_M4_one S hj] at h
        exact (Dvd.intro (8 * Nat.gcd (k / 1) (u3d (2 ^ k))) (by ring)).trans h
      have h27 : 27 ∣ Nat.card S.M2 * u3d (2 ^ k) := by
        rw [cv_d_three hj]; exact Nat.mul_dvd_mul_right h9 3
      rw [S.card_M2] at h27
      exact cv_not_27_M2 hk hk2 hk3 h27
  · exact cv_M4_not_le_M2 S hj (by omega) g

/-- `M4 j` lies in no conjugate of `M1`. -/
lemma cv_M4_not_le_M1 {j : ℕ} (hj : IsU3SubIndex k j) (g : G) : ¬ S.M4 j ≤ conjugateBy g S.M1 := by
  have hj0 := u3_subIndex_pos (std_k_ne_zero S) hj
  intro hle
  by_cases hj1 : j = 1
  · subst hj1
    obtain ⟨hk, hk2⟩ := cv_k_prime hj
    have h9 : 9 ∣ Nat.card S.M1 := by
      have h := Subgroup.card_dvd_of_le hle
      rw [card_conjugateBy, cv_card_M4_one S hj] at h
      exact (Dvd.intro (8 * Nat.gcd (k / 1) (u3d (2 ^ k))) (by ring)).trans h
    have h27 : 27 ∣ Nat.card S.M1 * u3d (2 ^ k) := by
      rw [cv_d_three hj]; exact Nat.mul_dvd_mul_right h9 3
    rw [S.card_M1] at h27
    exact cv_not_27_M1 hk hk2 h27
  · have : Group.IsSolvable (conjugateBy g S.M1) := isSolvable_conjugateBy_iff.mpr S.M1_solvable
    exact cv_M4_not_solvable S hj (by omega)
      (Group.isSolvable_of_isSolvable_injective (Subgroup.inclusion_injective hle))

/-! #### Coatoms -/

/-- A proper `X` lying in no listed subgroup of larger order is a coatom (by `cover`). -/
lemma cv_isCoatom {X : Subgroup G} (hX : X ≠ ⊤)
    (h1 : ∀ g : G, X ≤ conjugateBy g S.M1 → Nat.card S.M1 ≤ Nat.card X)
    (h2 : ∀ g : G, X ≤ conjugateBy g S.M2 → Nat.card S.M2 ≤ Nat.card X)
    (h3 : ∀ g : G, X ≤ conjugateBy g S.M3 → Nat.card S.M3 ≤ Nat.card X)
    (h5 : ∀ g : G, X ≤ conjugateBy g S.M5 → Nat.card S.M5 ≤ Nat.card X)
    (h4 : ∀ j, IsU3SubIndex k j → ∀ σ : G ≃* G, X.map σ.toMonoidHom ≤ S.M4 j →
      Nat.card (S.M4 j) ≤ Nat.card X) : IsCoatom X := by
  have := std_finite S
  refine ⟨hX, fun Y hXY => ?_⟩
  by_contra hY
  have key : ∀ Z : Subgroup G, Y ≤ Z → Nat.card Z ≤ Nat.card X → False := fun Z hYZ hc => by
    have heq := Subgroup.eq_of_le_of_card_ge (hXY.le.trans hYZ) hc
    exact lt_irrefl X (lt_of_lt_of_le hXY (hYZ.trans heq.ge))
  rcases S.cover Y hY with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨j, hj, σ, hσ, -⟩
  · exact key _ hg (by rw [card_conjugateBy]; exact h1 g (hXY.le.trans hg))
  · exact key _ hg (by rw [card_conjugateBy]; exact h2 g (hXY.le.trans hg))
  · exact key _ hg (by rw [card_conjugateBy]; exact h3 g (hXY.le.trans hg))
  · exact key _ hg (by rw [card_conjugateBy]; exact h5 g (hXY.le.trans hg))
  · have hle : X.map σ.toMonoidHom ≤ S.M4 j := (Subgroup.map_mono hXY.le).trans hσ
    have heq := Subgroup.eq_of_le_of_card_ge hle (by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact h4 j hj σ hle)
    have hYX : Y.map σ.toMonoidHom ≤ X.map σ.toMonoidHom := by rw [heq]; exact hσ
    exact lt_irrefl X (lt_of_lt_of_le hXY
      ((Subgroup.map_le_map_iff_of_injective σ.injective).mp hYX))

/-- `|X| ∣ |Z|` for `X ≤ conjugateBy g Z`. -/
lemma cv_dvd {X Z : Subgroup G} {g : G} (h : X ≤ conjugateBy g Z) : Nat.card X ∣ Nat.card Z := by
  have := Subgroup.card_dvd_of_le h; rwa [card_conjugateBy] at this

/-- `|X| ∣ |Z|` for `σ(X) ≤ Z`. -/
lemma cv_dvd_aut {X Z : Subgroup G} {σ : G ≃* G} (h : X.map σ.toMonoidHom ≤ Z) :
    Nat.card X ∣ Nat.card Z := by
  have := Subgroup.card_dvd_of_le h; rwa [Subgroup.card_map_of_injective (MulEquiv.injective _)] at this

lemma cv_not_even_dvd_odd {a b : ℕ} (ha : Even a) (hb : Odd b) (h : a ∣ b) : False :=
  Nat.not_even_iff_odd.mpr (Odd.of_dvd_nat hb h) ha

/-- **`M1` is maximal**. -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M1_coatom : IsCoatom S.M1 :=
  cv_isCoatom S (cv_M1_ne_top S) (fun _ _ => le_rfl) (fun _ _ => (card_M2_lt_M1 S).le)
    (fun _ _ => (card_M3_lt_M1 S).le) (fun _ _ => (card_M5_lt_M1 S).le)
    (fun _ hj _ _ => (card_M4_lt_M1 S hj).le)

/-- **`M2` is maximal**. -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M2_coatom : IsCoatom S.M2 :=
  cv_isCoatom S (cv_ne_top_of_le_M1 S (card_M2_lt_M1 S).le)
    (fun _ h => (cv_M2_not_dvd_M1 S (cv_dvd h)).elim) (fun _ _ => le_rfl)
    (fun _ _ => (card_M3_lt_M2 S).le)
    (fun _ _ => ((card_M5_lt_M3 S).trans (card_M3_lt_M2 S)).le)
    (fun _ hj _ _ => (card_M4_lt_M2 S hj).le)

/-- **`M3` is maximal**. -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M3_coatom : IsCoatom S.M3 :=
  cv_isCoatom S (cv_ne_top_of_le_M1 S (card_M3_lt_M1 S).le)
    (fun _ h => (cv_M3_not_dvd_M1 S (cv_dvd h)).elim)
    (fun g h => (cv_M3_not_le_M2 S g h).elim) (fun _ _ => le_rfl)
    (fun _ h => (cv_not_even_dvd_odd (even_card_M3 S) (odd_card_M5 S) (cv_dvd h)).elim)
    (fun _ hj _ h => (cv_M3_not_dvd_M4 S hj (cv_dvd_aut h)).elim)

/-- **`M5` is maximal**: a Zsigmondy prime of `2^{6k} − 1`
divides `|M5|` and no other listed order. -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M5_coatom : IsCoatom S.M5 := by
  obtain ⟨p, -, hp5, hp1, hp2, hp3, hp4⟩ := cv_M5_zsig S
  exact cv_isCoatom S (cv_ne_top_of_le_M1 S (card_M5_lt_M1 S).le)
    (fun _ h => (hp1 (hp5.trans (cv_dvd h))).elim)
    (fun _ h => (hp2 (hp5.trans (cv_dvd h))).elim)
    (fun _ h => (hp3 (hp5.trans (cv_dvd h))).elim)
    (fun _ _ => le_rfl) (fun _ hj _ h => (hp4 _ hj (hp5.trans (cv_dvd_aut h))).elim)

/-- **`M4 j` is maximal**. -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M4_coatom :
    ∀ j, IsU3SubIndex k j → IsCoatom (S.M4 j) := fun j hj =>
  cv_isCoatom S (cv_M4_ne_top S hj) (fun g h => (cv_M4_not_le_M1 S hj g h).elim)
    (fun g h => (cv_M4_not_le_M2' S hj g h).elim)
    (fun _ h => (not_four_dvd_card_M3 S ((four_dvd_card_M4 S hj).trans (cv_dvd h))).elim)
    (fun _ h => (cv_not_even_dvd_odd (even_card_M4 S hj) (odd_card_M5 S) (cv_dvd h)).elim)
    (fun j' hj' _ h => by obtain rfl := cv_M4_dvd_M4 S hj hj' (cv_dvd_aut h); exact le_rfl)

/-- **`max_cover`**: every coatom is a conjugate of `M1`, `M2`, `M3`, `M5` or an
automorphic image of some `M4 j` (a coatom lies in a listed proper subgroup by `cover`). -/
theorem _root_.CDCompact.RankOne.U3EvenStd.max_cover : ∀ M : Subgroup G, IsCoatom M →
    (∃ g : G, M = conjugateBy g S.M1) ∨ (∃ g : G, M = conjugateBy g S.M2) ∨ (∃ g : G, M = conjugateBy g S.M3) ∨
    (∃ g : G, M = conjugateBy g S.M5) ∨
    ∃ j, IsU3SubIndex k j ∧ ∃ σ : G ≃* G, M.map σ.toMonoidHom = S.M4 j := by
  intro M hM
  rcases S.cover M hM.1 with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨j, hj, σ, hσ, -⟩
  · exact Or.inl ⟨g, (u3_eq_of_coatom_le hM hg (cv_conj_ne_top S le_rfl g)).symm⟩
  · exact Or.inr (Or.inl ⟨g, (u3_eq_of_coatom_le hM hg
      (cv_conj_ne_top S (card_M2_lt_M1 S).le g)).symm⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨g, (u3_eq_of_coatom_le hM hg
      (cv_conj_ne_top S (card_M3_lt_M1 S).le g)).symm⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨g, (u3_eq_of_coatom_le hM hg
      (cv_conj_ne_top S (card_M5_lt_M1 S).le g)).symm⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨j, hj, σ,
      (u3_eq_of_coatom_le (isCoatom_mapE.mpr hM) hσ (cv_M4_ne_top S hj)).symm⟩)))

/-- **`M4_class`** (one `G`-class of `M4 j` when `gcd(k/j, d) = 1`, [BHRD,
Table 8.5] column `c`): from the extra conjunct of `cover`, after identifying `j` by orders. -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M4_class : ∀ j, IsU3SubIndex k j →
    Nat.gcd (k / j) (u3d (2 ^ k)) = 1 →
    ∀ (M : Subgroup G) (σ : G ≃* G), M.map σ.toMonoidHom = S.M4 j →
      ∃ g : G, M = conjugateBy g (S.M4 j) := by
  intro j hj hc M σ hσ
  have hM' : IsCoatom (M.map σ.toMonoidHom) := by rw [hσ]; exact S.M4_coatom j hj
  have hM : IsCoatom M := isCoatom_mapE.mp hM'
  have hcard : Nat.card M = Nat.card (S.M4 j) := by rw [← hσ, Subgroup.card_map_of_injective (MulEquiv.injective _)]
  have hcM : ∀ {g : G} {X : Subgroup G}, Nat.card X ≤ Nat.card S.M1 → M ≤ conjugateBy g X →
      Nat.card (S.M4 j) = Nat.card X := fun hX h => by
    rw [← hcard, ← u3_eq_of_coatom_le hM h (cv_conj_ne_top S hX _), card_conjugateBy]
  rcases S.cover M hM.1 with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨j', hj', τ, hτ, hcl⟩
  · exact absurd (hcM le_rfl hg) (card_M4_lt_M1 S hj).ne
  · exact absurd (hcM (card_M2_lt_M1 S).le hg) (card_M4_lt_M2 S hj).ne
  · exact absurd (hcM (card_M3_lt_M1 S).le hg ▸ four_dvd_card_M4 S hj) (not_four_dvd_card_M3 S)
  · exact (cv_not_even_dvd_odd (even_card_M4 S hj) (odd_card_M5 S)
      (dvd_of_eq (hcM (card_M5_lt_M1 S).le hg))).elim
  · have heq := u3_eq_of_coatom_le (isCoatom_mapE.mpr hM) hτ (cv_M4_ne_top S hj')
    have hjj : j = j' := cv_M4_dvd_M4 S hj hj' (dvd_of_eq (by rw [heq, card_mapE, hcard]))
    subst hjj
    obtain ⟨g, hg⟩ := hcl hc
    exact ⟨g, (u3_eq_of_coatom_le hM hg (cv_conj_ne_top S (card_M4_lt_M1 S hj).le g)).symm⟩

end Cover

/-! ### (L1) The coatom classes `M1`, `M2`, `M3`, `M5` are determined by orders -/

section Classes

variable {k : ℕ} (S : U3EvenStd G k)

/-- `max_cover` with the `M4`-case replaced by its order. -/
lemma coatom_cases {M : Subgroup G} (hM : IsCoatom M) :
    (∃ g : G, M = conjugateBy g S.M1) ∨ (∃ g : G, M = conjugateBy g S.M2) ∨ (∃ g : G, M = conjugateBy g S.M3) ∨
    (∃ g : G, M = conjugateBy g S.M5) ∨ ∃ j, IsU3SubIndex k j ∧ Nat.card M = Nat.card (S.M4 j) := by
  rcases S.max_cover M hM with h | h | h | h | ⟨j, hj, σ, hσ⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨j, hj, by rw [← hσ, Subgroup.card_map_of_injective (MulEquiv.injective _)]⟩)))

private lemma not_even_M5 {n : ℕ} (hn : n = Nat.card S.M5) : ¬ Even n := by
  rw [hn]; exact Nat.not_even_iff_odd.mpr (odd_card_M5 S)

/-- A coatom of order `|M1|` is a conjugate of `M1`. -/
theorem conj_M1_of_card {M : Subgroup G} (hM : IsCoatom M) (hc : Nat.card M = Nat.card S.M1) :
    ∃ g : G, M = conjugateBy g S.M1 := by
  rcases coatom_cases S hM with h | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨j, hj, hj'⟩
  · exact h
  · rw [card_conjugateBy] at hc; exact absurd hc (card_M2_lt_M1 S).ne
  · rw [card_conjugateBy] at hc
    exact absurd (hc ▸ four_dvd_card_M1 S) (not_four_dvd_card_M3 S)
  · rw [card_conjugateBy] at hc
    exact absurd (even_card_M1 S) (not_even_M5 S hc.symm)
  · rw [hj'] at hc; exact absurd hc (card_M4_lt_M1 S hj).ne

/-- A coatom of order `|M2|` is a conjugate of `M2`. -/
theorem conj_M2_of_card {M : Subgroup G} (hM : IsCoatom M) (hc : Nat.card M = Nat.card S.M2) :
    ∃ g : G, M = conjugateBy g S.M2 := by
  rcases coatom_cases S hM with ⟨g, rfl⟩ | h | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨j, hj, hj'⟩
  · rw [card_conjugateBy] at hc; exact absurd hc.symm (card_M2_lt_M1 S).ne
  · exact h
  · rw [card_conjugateBy] at hc
    exact absurd (hc ▸ four_dvd_card_M2 S) (not_four_dvd_card_M3 S)
  · rw [card_conjugateBy] at hc
    exact absurd (even_card_M2 S) (not_even_M5 S hc.symm)
  · rw [hj'] at hc; exact absurd hc (card_M4_lt_M2 S hj).ne

/-- A coatom of order `|M3|` is a conjugate of `M3`. -/
theorem conj_M3_of_card {M : Subgroup G} (hM : IsCoatom M) (hc : Nat.card M = Nat.card S.M3) :
    ∃ g : G, M = conjugateBy g S.M3 := by
  rcases coatom_cases S hM with ⟨g, rfl⟩ | ⟨g, rfl⟩ | h | ⟨g, rfl⟩ | ⟨j, hj, hj'⟩
  · rw [card_conjugateBy] at hc
    exact absurd (hc ▸ four_dvd_card_M1 S) (not_four_dvd_card_M3 S)
  · rw [card_conjugateBy] at hc
    exact absurd (hc ▸ four_dvd_card_M2 S) (not_four_dvd_card_M3 S)
  · exact h
  · rw [card_conjugateBy] at hc
    exact absurd (even_card_M3 S) (not_even_M5 S hc.symm)
  · rw [hj'] at hc
    exact absurd (hc ▸ four_dvd_card_M4 S hj) (not_four_dvd_card_M3 S)

/-- A coatom of order `|M5|` is a conjugate of `M5`. -/
theorem conj_M5_of_card {M : Subgroup G} (hM : IsCoatom M) (hc : Nat.card M = Nat.card S.M5) :
    ∃ g : G, M = conjugateBy g S.M5 := by
  rcases coatom_cases S hM with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | h | ⟨j, hj, hj'⟩
  · rw [card_conjugateBy] at hc; exact absurd (even_card_M1 S) (not_even_M5 S hc)
  · rw [card_conjugateBy] at hc; exact absurd (even_card_M2 S) (not_even_M5 S hc)
  · rw [card_conjugateBy] at hc; exact absurd (even_card_M3 S) (not_even_M5 S hc)
  · exact h
  · rw [hj'] at hc; exact absurd (even_card_M4 S hj) (not_even_M5 S hc)

lemma isCoatom_map_aut_conj (σ : G ≃* G) (g : G) {H : Subgroup G} (hH : IsCoatom H) :
    IsCoatom ((conjugateBy g H).map σ.toMonoidHom) :=
  isCoatom_mapE.mpr (isCoatom_conjugateBy_iff.mpr hH)

lemma card_map_aut_conj (σ : G ≃* G) (g : G) (H : Subgroup G) :
    Nat.card ((conjugateBy g H).map σ.toMonoidHom) = Nat.card H := by
  rw [Subgroup.card_map_of_injective (MulEquiv.injective _), card_conjugateBy]

/-- **(L1)** automorphisms permute the conjugates of `M1`. -/
theorem map_aut_conj_M1 (σ : G ≃* G) (g : G) :
    ∃ g' : G, (conjugateBy g S.M1).map σ.toMonoidHom = conjugateBy g' S.M1 :=
  conj_M1_of_card S (isCoatom_map_aut_conj σ g S.M1_coatom) (card_map_aut_conj σ g _)

/-- **(L1)** automorphisms permute the conjugates of `M2`. -/
theorem map_aut_conj_M2 (σ : G ≃* G) (g : G) :
    ∃ g' : G, (conjugateBy g S.M2).map σ.toMonoidHom = conjugateBy g' S.M2 :=
  conj_M2_of_card S (isCoatom_map_aut_conj σ g S.M2_coatom) (card_map_aut_conj σ g _)

/-- **(L1)** automorphisms permute the conjugates of `M3`. -/
theorem map_aut_conj_M3 (σ : G ≃* G) (g : G) :
    ∃ g' : G, (conjugateBy g S.M3).map σ.toMonoidHom = conjugateBy g' S.M3 :=
  conj_M3_of_card S (isCoatom_map_aut_conj σ g S.M3_coatom) (card_map_aut_conj σ g _)

/-- **(L1)** automorphisms permute the conjugates of `M5`. -/
theorem map_aut_conj_M5 (σ : G ≃* G) (g : G) :
    ∃ g' : G, (conjugateBy g S.M5).map σ.toMonoidHom = conjugateBy g' S.M5 :=
  conj_M5_of_card S (isCoatom_map_aut_conj σ g S.M5_coatom) (card_map_aut_conj σ g _)

end Classes

/-! ### (L0) Normalizers -/

section Normalizers

variable {k : ℕ} (S : U3EvenStd G k)

/-- `M2` centralizes `M2C`. -/
lemma M2_le_centralizer_M2C : S.M2 ≤ Subgroup.centralizer (S.M2C : Set G) := by
  rw [← S.M2C_sup]
  refine sup_le ?_ ?_
  · intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact Subgroup.mul_comm_of_isCyclic S.M2C_cyclic hy hx
  · intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact S.M2C_comm y hy x hx

/-- **(L0)** `C_G(P) = M2` for `1 ≠ P ≤ M2C`. -/
theorem centralizer_eq_M2 {P : Subgroup G} (hP : P ≤ S.M2C) (hP1 : P ≠ ⊥) :
    Subgroup.centralizer (P : Set G) = S.M2 := by
  have h1 : S.M2 ≤ Subgroup.centralizer (P : Set G) :=
    (M2_le_centralizer_M2C S).trans (Subgroup.centralizer_le hP)
  have h2 := nrm_eq_of_coatom S.simple S.M2_coatom hP1 (hP.trans S.M2C_le)
    (h1.trans (Subgroup.centralizer_le_normalizer (P : Set G)))
  exact le_antisymm (h2 ▸ Subgroup.centralizer_le_normalizer (P : Set G)) h1

/-- **(L0)** `N_G(P) = M2` for `1 ≠ P ≤ M2C` (strengthens `M2_normalizer`). -/
theorem nrm_eq_M2 {P : Subgroup G} (hP : P ≤ S.M2C) (hP1 : P ≠ ⊥) : Subgroup.normalizer P = S.M2 :=
  nrm_eq_of_coatom S.simple S.M2_coatom hP1 (hP.trans S.M2C_le)
    ((centralizer_eq_M2 S hP hP1).symm.le.trans (Subgroup.centralizer_le_normalizer (P : Set G)))

/-- **(L0)** `N_G(P) = M5` for `1 ≠ P ≤ M5C`: `P` is characteristic in the cyclic `M5C ⊴ M5`,
so `M5 ≤ N(P) ≠ G` (simplicity); maximality. -/
theorem _root_.CDCompact.RankOne.U3EvenStd.M5_normalizer :
    ∀ P : Subgroup G, P ≤ S.M5C → P ≠ ⊥ → Subgroup.normalizer P = S.M5 := fun P hP hP1 => by
  have := std_finite S
  exact nrm_eq_of_coatom S.simple S.M5_coatom hP1 (hP.trans S.M5C_le)
    (Subgroup.le_normalizer_of_le_isCyclic S.M5C_cyclic S.M5C_le S.M5C_normal hP)

/-- **(L0)** `N_G(P) = M5` for `1 ≠ P ≤ M5C`. -/
theorem nrm_eq_M5 {P : Subgroup G} (hP : P ≤ S.M5C) (hP1 : P ≠ ⊥) : Subgroup.normalizer P = S.M5 :=
  S.M5_normalizer P hP hP1

/-- **(L0)** `N_G(T₃) = M3`. -/
theorem nrm_T3 : Subgroup.normalizer (T3 S) = S.M3 :=
  nrm_eq_of_coatom S.simple S.M3_coatom (T3_ne_bot S) (T3_le S)
    (Subgroup.le_normalizer_of_normal_subgroupOf (T3_le S))

/-- **(L0)** `N_G(Q) = M1`. -/
theorem nrm_Q : Subgroup.normalizer (Q S) = S.M1 :=
  nrm_eq_of_coatom S.simple S.M1_coatom (Q_ne_bot S) (Q_le S)
    (Subgroup.le_normalizer_of_normal_subgroupOf (Q_le S))

end Normalizers

/-! ### (L2) Sylow `3`-subgroups -/

section Sylow

/-- **Sylow**: if `p ∤ [G : M]`, every `p`-subgroup of `G` lies in a conjugate of `M`. -/
theorem u3_exists_conj_of_not_dvd_index [Finite G] {p : ℕ} [Fact p.Prime] {M P : Subgroup G}
    (hidx : ¬ p ∣ M.index) (hP : IsPGroup p P) : ∃ g : G, P ≤ conjugateBy g M := by
  obtain ⟨S0⟩ : Nonempty (Sylow p M) := inferInstance
  have hP0 : IsPGroup p ((S0 : Subgroup M).map M.subtype) := S0.isPGroup.map _
  have hcP0 : Nat.card ((S0 : Subgroup M).map M.subtype) = Nat.card (S0 : Subgroup M) :=
    Subgroup.card_map_of_injective M.subtype_injective
  have h1 := (S0 : Subgroup M).card_mul_index
  have h2 := M.card_mul_index
  have hnd : ¬ p ∣ (S0 : Subgroup M).index := S0.not_dvd_index
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (St := ⊤) le_top hP0
    (k := (S0 : Subgroup M).index * M.index)
    (by rw [Subgroup.card_top, ← h2, ← h1, hcP0, mul_assoc])
    (fun h => ((Nat.Prime.dvd_mul Fact.out).mp h).elim hnd hidx) hP le_top
  exact ⟨g, hg.trans (conjugateBy_mono (Subgroup.map_subtype_le _))⟩

variable {k : ℕ} (S : U3EvenStd G k)

lemma u3_two_pow_mod_three_even {k : ℕ} (hk : Even k) : ((2 ^ k : ℕ) : ZMod 3) = 1 := by
  obtain ⟨m, rfl⟩ := hk
  have h : ((2 : ℕ) : ZMod 3) ^ 2 = 1 := by decide
  rw [Nat.cast_pow, ← two_mul, pow_mul, h, one_pow]

lemma u3_two_pow_mod_three_odd {k : ℕ} (hk : Odd k) : ((2 ^ k : ℕ) : ZMod 3) = 2 := by
  obtain ⟨m, rfl⟩ := hk
  have h : ((2 : ℕ) : ZMod 3) ^ 2 = 1 := by decide
  rw [Nat.cast_pow, pow_succ, pow_mul, h, one_pow, one_mul]
  decide

/-- `k` even: `[G : M1] = q³ + 1` is prime to `3`. -/
lemma not_three_dvd_index_M1 (hk : Even k) : ¬ 3 ∣ S.M1.index := by
  have := std_finite S
  have h2 := S.M1.card_mul_index
  have hG := S.card_G
  have hM := S.card_M1
  have hpos : 0 < Nat.card S.M1 * u3d (2 ^ k) := Nat.mul_pos Nat.card_pos (u3_d_pos _)
  have hidx : S.M1.index = (2 ^ k) ^ 3 + 1 := by
    apply Nat.eq_of_mul_eq_mul_left hpos
    calc Nat.card S.M1 * u3d (2 ^ k) * S.M1.index = Nat.card G * u3d (2 ^ k) := by
          rw [← h2]; ring
      _ = _ := by rw [hG, hM]
  rw [hidx]
  intro h
  have h0 : (((2 ^ k) ^ 3 + 1 : ℕ) : ZMod 3) = 0 := (ZMod.natCast_eq_zero_iff _ 3).mpr h
  push_cast at h0
  have h1 := u3_two_pow_mod_three_even hk
  push_cast at h1
  rw [h1] at h0
  exact absurd h0 (by decide)

/-- `k` odd: `[G : M3] = q³(q − 1)(q² − q + 1)/6` is prime to `3`. -/
lemma not_three_dvd_index_M3 (hk : Odd k) : ¬ 3 ∣ S.M3.index := by
  have := std_finite S
  have h2 := S.M3.card_mul_index
  have hG := S.card_G
  have hM := S.card_M3
  set q := 2 ^ k with hq
  have hq1 : 1 ≤ q := Nat.one_le_two_pow
  have hle : q ≤ q ^ 2 := Nat.le_self_pow (by norm_num) _
  -- `q³(q² − 1)(q³ + 1) = 6 (q + 1)² [G : M3]`
  have e1 : q ^ 3 * (q ^ 2 - 1) * (q ^ 3 + 1) = 6 * (q + 1) ^ 2 * S.M3.index := by
    rw [← hG, ← hM, ← h2]; ring
  have f1 : q ^ 2 - 1 = (q - 1) * (q + 1) := by
    zify [hq1, Nat.one_le_pow 2 q hq1]; ring
  have f2 : q ^ 3 + 1 = (q + 1) * (q ^ 2 - q + 1) := by
    zify [hle]; ring
  have e2 : q ^ 3 * (q - 1) * (q ^ 2 - q + 1) = 6 * S.M3.index := by
    have hpos : 0 < (q + 1) ^ 2 := by positivity
    apply Nat.eq_of_mul_eq_mul_right hpos
    calc q ^ 3 * (q - 1) * (q ^ 2 - q + 1) * (q + 1) ^ 2
        = q ^ 3 * (q ^ 2 - 1) * (q ^ 3 + 1) := by rw [f1, f2]; ring
      _ = 6 * S.M3.index * (q + 1) ^ 2 := by rw [e1]; ring
  intro h
  have h9 : 9 ∣ q ^ 3 * (q - 1) * (q ^ 2 - q + 1) := by
    rw [e2]; obtain ⟨m, hm⟩ := h; exact ⟨2 * m, by rw [hm]; ring⟩
  have h0 : ((q ^ 3 * (q - 1) * (q ^ 2 - q + 1) : ℕ) : ZMod 9) = 0 :=
    (ZMod.natCast_eq_zero_iff _ 9).mpr h9
  rw [Nat.cast_mul, Nat.cast_mul, u3_cast_sq_sub, Nat.cast_sub hq1, Nat.cast_pow] at h0
  -- `3 ∣ q + 1`
  have h3 : 3 ∣ q + 1 := by
    apply (ZMod.natCast_eq_zero_iff _ 3).mp
    have := u3_two_pow_mod_three_odd hk
    rw [Nat.cast_add, Nat.cast_one, hq, this]; decide
  obtain ⟨b, hb⟩ := h3
  have hb' : (q : ZMod 9) + 1 = 3 * (b : ZMod 9) := by exact_mod_cast congrArg Nat.cast hb
  have key : ∀ a c : ZMod 9, a + 1 = 3 * c → a ^ 3 * (a - 1) * (a ^ 2 - a + 1) ≠ 0 := by decide
  exact key _ _ hb' (by rw [← h0]; push_cast; ring)

/-- **(L2)** `k` even: every `3`-subgroup lies in a conjugate of `M1`. -/
theorem exists_conj_M1_of_three (hk : Even k) {P : Subgroup G} (hP : IsPGroup 3 P) :
    ∃ g : G, P ≤ conjugateBy g S.M1 := by
  have := std_finite S
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  exact u3_exists_conj_of_not_dvd_index (not_three_dvd_index_M1 S hk) hP

/-- **(L2)** `k` odd: every `3`-subgroup lies in a conjugate of `M3`. -/
theorem exists_conj_M3_of_three (hk : Odd k) {P : Subgroup G} (hP : IsPGroup 3 P) :
    ∃ g : G, P ≤ conjugateBy g S.M3 := by
  have := std_finite S
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  exact u3_exists_conj_of_not_dvd_index (not_three_dvd_index_M3 S hk) hP

end Sylow

/-! ### Frattini in `M3` (`k` even) -/

section Frattini

lemma gs_perm3_alt (σ : Equiv.Perm (Fin 3)) (h : σ ^ 3 = 1) : Equiv.Perm.sign σ = 1 := by
  have h3 : Equiv.Perm.sign σ ^ 3 = 1 := by rw [← map_pow, h, map_one]
  rwa [pow_succ, Int.units_sq, one_mul] at h3

lemma gs_perm3_inv : ∀ ρ σ : Equiv.Perm (Fin 3), Equiv.Perm.sign ρ ≠ 1 → σ ^ 3 = 1 →
    σ ≠ 1 → ρ * σ * ρ⁻¹ = σ⁻¹ := by
  decide

variable {k : ℕ} (S : U3EvenStd G k)
include S

/-- **Frattini in `M3`** (`k` even): an element `x ∈ M3` of order `3` is inverted by an element
`u ∈ M3` of even order. -/
theorem gs_frattini_one (hk : Even k) {x : G} (hx : x ∈ S.M3) (h3 : orderOf x = 3) :
    ∃ u ∈ S.M3, 2 ∣ orderOf u ∧ u * x * u⁻¹ = x⁻¹ := by
  have := std_finite S
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨π, hπs, hπk⟩ := T3_quot S
  have hd := u3_d_even hk
  have hT3c : Nat.card (T3 S) = (2 ^ k + 1) ^ 2 := by
    have := card_T3 S; rwa [hd, mul_one] at this
  have hT3 : ¬ 3 ∣ Nat.card (T3 S) := by
    rw [hT3c]
    intro h
    have := Nat.prime_three.dvd_of_dvd_pow h
    have := u3_pow_mod_three_even hk
    omega
  have hM3c : Nat.card S.M3 = 6 * Nat.card (T3 S) := by
    have := S.card_M3; rw [hd, mul_one] at this; rw [this, hT3c]
  set X : S.M3 := ⟨x, hx⟩ with hXdef
  have hσ1 : π X ≠ 1 := by
    intro h
    have hX : X ∈ π.ker := h
    rw [hπk, Subgroup.mem_subgroupOf] at hX
    exact hT3 (h3 ▸ Subgroup.orderOf_dvd_natCard _ hX)
  have hX3 : X ^ 3 = 1 := Subtype.ext (by
    simp only [hXdef, SubmonoidClass.mk_pow, OneMemClass.coe_one]
    rw [← h3]; exact pow_orderOf_eq_one x)
  have hσ3 : (π X) ^ 3 = 1 := by rw [← map_pow, hX3, map_one]
  obtain ⟨W, hW⟩ := hπs (Equiv.swap 0 1)
  set Y : Subgroup S.M3 := (alternatingGroup (Fin 3)).comap π with hYdef
  set Y' : Subgroup G := Y.map S.M3.subtype with hY'def
  have hYidx : Y.index = 2 := by
    rw [hYdef, Subgroup.index_comap_of_surjective _ hπs]
    exact alternatingGroup.index_eq_two
  have hYc : Nat.card Y' = Nat.card (Subgroup.zpowers x) * Nat.card (T3 S) := by
    rw [hY'def, Subgroup.card_map_of_injective S.M3.subtype_injective, Nat.card_zpowers, h3]
    have := Y.card_mul_index
    rw [hYidx, hM3c] at this
    omega
  have hxY : x ∈ Y' := ⟨X, Equiv.Perm.mem_alternatingGroup.mpr (gs_perm3_alt _ hσ3), rfl⟩
  set x' := (W : G) * x * (W : G)⁻¹ with hx'def
  have hx'Y : x' ∈ Y' := by
    refine ⟨W * X * W⁻¹, ?_, rfl⟩
    show π (W * X * W⁻¹) ∈ alternatingGroup (Fin 3)
    apply Equiv.Perm.mem_alternatingGroup.mpr
    apply gs_perm3_alt
    rw [map_mul, map_mul, map_inv, conj_pow, hσ3, mul_one, mul_inv_cancel]
  have hP : IsPGroup 3 (Subgroup.zpowers x) :=
    IsPGroup.zpowers_of_pow_eq_one x (by rw [← h3]; exact pow_orderOf_eq_one x)
  have hQ : IsPGroup 3 (Subgroup.zpowers x') :=
    IsPGroup.zpowers_of_pow_eq_one x' (by
      rw [hx'def, conj_pow, ← h3, pow_orderOf_eq_one, mul_one, mul_inv_cancel])
  obtain ⟨y, hyY, hy⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (Subgroup.zpowers_le.mpr hxY) hP hYc hT3 hQ
    (Subgroup.zpowers_le.mpr hx'Y)
  obtain ⟨yY, hyYmem, rfl⟩ := hyY
  set U : S.M3 := yY⁻¹ * W with hUdef
  have hux : (U : G) * x * (U : G)⁻¹ ∈ Subgroup.zpowers x := by
    have := mem_conjugateBy.mp (hy (Subgroup.mem_zpowers x'))
    convert this using 1
    rw [hUdef, hx'def]; simp only [Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_subtype]; group
  obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp hux
  have hπU : π U ∉ alternatingGroup (Fin 3) := by
    intro h
    have hy' : π yY ∈ alternatingGroup (Fin 3) := hyYmem
    have : π W ∈ alternatingGroup (Fin 3) := by
      have e : W = yY * U := by rw [hUdef]; group
      rw [e, map_mul]; exact (alternatingGroup (Fin 3)).mul_mem hy' h
    rw [hW] at this
    exact absurd this (by
      rw [Equiv.Perm.mem_alternatingGroup, Equiv.Perm.sign_swap (by decide)]; decide)
  have hconj : π (U * X * U⁻¹) = (π X)⁻¹ := by
    rw [map_mul, map_mul, map_inv]; exact gs_perm3_inv _ _ (fun h => hπU (Equiv.Perm.mem_alternatingGroup.mpr h)) hσ3 hσ1
  have hXn : X ^ n = U * X * U⁻¹ := Subtype.ext (by
    simp only [hXdef, SubgroupClass.coe_zpow, Subgroup.coe_mul, Subgroup.coe_inv]
    exact hn)
  have h31 : (π X) ^ (n + 1) = 1 := by
    rw [zpow_add_one, ← map_zpow, hXn, hconj, inv_mul_cancel]
  have hord : orderOf (π X) = 3 := orderOf_eq_prime hσ3 hσ1
  have hdvd : ((orderOf x : ℕ) : ℤ) ∣ n + 1 := by
    rw [h3, ← hord]; exact orderOf_dvd_iff_zpow_eq_one.mpr h31
  have hxn : x ^ (n + 1) = 1 := orderOf_dvd_iff_zpow_eq_one.mp hdvd
  refine ⟨U, U.2, ?_, ?_⟩
  · -- `sign (π U) = -1` and `sign (π U)^{o(U)} = 1`
    have hs : Equiv.Perm.sign (π U) = -1 := by
      rcases Int.units_eq_one_or (Equiv.Perm.sign (π U)) with h | h
      · exact absurd (Equiv.Perm.mem_alternatingGroup.mpr h) hπU
      · exact h
    have h1 : Equiv.Perm.sign (π U) ^ orderOf U = 1 := by
      rw [← map_pow, ← map_pow, pow_orderOf_eq_one, map_one, map_one]
    rw [hs] at h1
    have he : Even (orderOf U) := (neg_one_pow_eq_one_iff_even (by decide)).mp h1
    rw [Subgroup.orderOf_coe]
    exact even_iff_two_dvd.mp he
  · rw [← hn]
    rw [zpow_add_one] at hxn
    exact eq_inv_of_mul_eq_one_left hxn

end Frattini

end CDCompact.U3EvenRep
