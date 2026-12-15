/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaSlvVertices
import CDCompact.FiniteSimpleGroups.U3.EvenRep.EvenCentralizer

/-!
# `U₃(2^k)`: elements of order dividing `q + 1`, group theory

Arithmetic of `q + 1`, the orders of `M2C` and `M4 j`, elements of `M1`, `M2'` of order dividing
`q + 1` (`gs_M2'_C`, `gs_M1_C`), involutions in `C_G(x) = M2^g` (`gs_comm_mem_M2`, `gs_good_M1`,
`gs_good_M2'`, `gs_A0`, `gs_inv_mem_L`).

The connectivity of `Γ_x` in the case `r ∣ q + 1` (`gs_plus`) is in
`OS/S6/U3EvenRep/GammaSlvPlus.lean`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono conjugateBy_mul conjugateBy_one mem_conjugateBy)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

attribute [local instance] gsFT gsDE

variable {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k)
include S

/-! ### Arithmetic -/

lemma gs_coprime_of_dvd_add {r : ℕ} (hr : r.Prime) (hodd : Odd r) (h : r ∣ 2 ^ k + 1) :
    Nat.Coprime r (2 * (2 ^ k - 1)) := by
  have hq := std_four_le S
  refine Nat.Coprime.mul_right (Nat.coprime_two_right.mpr hodd) ?_
  refine (Nat.Prime.coprime_iff_not_dvd hr).mpr fun h' => ?_
  have h2 : r ∣ 2 := by
    have := Nat.dvd_sub h h'
    rwa [show 2 ^ k + 1 - (2 ^ k - 1) = 2 by omega] at this
  have := Nat.le_of_dvd two_pos h2
  have := hr.two_le
  obtain ⟨m, hm⟩ := hodd
  omega

lemma gs_not_dvd_two_pow {r : ℕ} (hr : r.Prime) (hodd : Odd r) (n : ℕ) : ¬ r ∣ 2 ^ n := by
  intro h
  have h2 := (Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp (hr.dvd_of_dvd_pow h)
  subst h2
  exact (Nat.not_even_iff_odd.mpr hodd) even_two

lemma gs_card_M2C_eq : (2 ^ k + 1) / u3d (2 ^ k) = Nat.card S.M2C :=
  Nat.div_eq_of_eq_mul_left (u3_d_pos _) S.card_M2C.symm

lemma gs_odd_card_M2C : Odd (Nat.card S.M2C) := by
  refine u3_odd_of_mul_u3d S.card_M2C ?_
  exact (Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩).add_one

lemma gs_card_M4_dvd (h1 : IsU3SubIndex k 1) : Nat.card (S.M4 1) ∣ 216 := by
  have h := S.card_M4 1 h1
  have hd : u3d (2 ^ 1) = 3 := by norm_num [u3d]
  have hg : Nat.gcd (k / 1) (u3d (2 ^ k)) = 1 ∨ Nat.gcd (k / 1) (u3d (2 ^ k)) = 3 :=
    (Nat.dvd_prime Nat.prime_three).mp ((Nat.gcd_dvd_right _ _).trans (u3_d_dvd_three _))
  rcases hg with hg | hg <;> rw [hg, hd] at h <;> norm_num at h
  · exact ⟨3, by omega⟩
  · exact ⟨1, by omega⟩

/-- An odd prime order element of an `M4 1`-type subgroup has order `3`. -/
lemma gs_three_of_M4 {x : G} {V : Subgroup G} {σ : G ≃* G} (h1 : IsU3SubIndex k 1)
    (hσ : V.map σ.toMonoidHom = S.M4 1) (hx : x ∈ V) (hp : (orderOf x).Prime)
    (hodd : Odd (orderOf x)) : orderOf x = 3 := by
  have hV : Nat.card V = Nat.card (S.M4 1) := by rw [← hσ, Subgroup.card_map_of_injective (MulEquiv.injective _)]
  have h216 : orderOf x ∣ 2 ^ 3 * 3 ^ 3 :=
    (Subgroup.orderOf_dvd_natCard V hx).trans (hV ▸ gs_card_M4_dvd S h1)
  rcases (Nat.Prime.dvd_mul hp).mp h216 with h | h
  · exact absurd (hp.dvd_of_dvd_pow h) (by
      intro h2
      have := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h2
      rw [this] at hodd
      exact (Nat.not_even_iff_odd.mpr hodd) even_two)
  · exact (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp (hp.dvd_of_dvd_pow h)

/-! ### Elements of `M1`, `M2'` of order dividing `q + 1` -/

lemma gs_M2'_C {g x : G} (hx : x ∈ conjugateBy g (gsM2' S)) (hp : (orderOf x).Prime)
    (hodd : Odd (orderOf x)) (hr : orderOf x ∣ 2 ^ k + 1) : x ∈ conjugateBy g S.M2C :=
  gs_mem_C_of_M2' S hx (gs_coprime_of_dvd_add S hp hodd hr)

/-- An element of `M1^h` of odd prime order `r ∣ q + 1` lies in a conjugate of `M2C` (Sylow `r`
of `M1^g ⊇ M2C`, (C1)). -/
theorem gs_M1_C {h x : G} (hx : x ∈ conjugateBy h S.M1) (hp : (orderOf x).Prime)
    (hodd : Odd (orderOf x)) (hr : orderOf x ∣ 2 ^ k + 1) : ∃ g, x ∈ conjugateBy g S.M2C := by
  have := std_finite S
  have : Fact (orderOf x).Prime := ⟨hp⟩
  obtain ⟨g₁, hC, -⟩ := S.M1_M2
  set w := g₁ * h⁻¹ with hw
  set x' := w * x * w⁻¹ with hx'def
  have hx' : x' ∈ conjugateBy g₁ S.M1 := by
    rw [mem_conjugateBy] at hx ⊢
    have : g₁⁻¹ * x' * g₁ = h⁻¹ * x * h := by rw [hx'def, hw]; group
    rw [this]; exact hx
  have hox' : orderOf x' = orderOf x := orderOf_conj w x
  obtain ⟨P'⟩ : Nonempty (Sylow (orderOf x) S.M2C) := inferInstance
  set P := (P' : Subgroup S.M2C).map S.M2C.subtype with hPdef
  have hPC : P ≤ S.M2C := Subgroup.map_subtype_le _
  have hPp : IsPGroup (orderOf x) P := P'.isPGroup.map _
  have hcP : Nat.card P = Nat.card (P' : Subgroup S.M2C) :=
    Subgroup.card_map_of_injective S.M2C.subtype_injective
  have hidx := (P' : Subgroup S.M2C).card_mul_index
  have hnd : ¬ orderOf x ∣ (P' : Subgroup S.M2C).index := P'.not_dvd_index
  have hM1 : Nat.card S.M1 = Nat.card S.M2C * ((2 ^ k) ^ 3 * (2 ^ k - 1)) := by
    apply u3_eq_of_mul_u3d (q := 2 ^ k)
    rw [S.card_M1, sq_sub_one_eq]
    calc (2 ^ k) ^ 3 * ((2 ^ k - 1) * (2 ^ k + 1)) =
        (2 ^ k) ^ 3 * (2 ^ k - 1) * (Nat.card S.M2C * u3d (2 ^ k)) := by rw [S.card_M2C]; ring
      _ = _ := by ring
  have hk : Nat.card (conjugateBy g₁ S.M1) =
      Nat.card P * ((P' : Subgroup S.M2C).index * ((2 ^ k) ^ 3 * (2 ^ k - 1))) := by
    rw [card_conjugateBy, hM1, ← hidx, hcP]; ring
  have hcop := gs_coprime_of_dvd_add S hp hodd hr
  have hpk : ¬ orderOf x ∣ (P' : Subgroup S.M2C).index * ((2 ^ k) ^ 3 * (2 ^ k - 1)) := by
    intro hd
    rcases (Nat.Prime.dvd_mul hp).mp hd with h1 | h1
    · exact hnd h1
    rcases (Nat.Prime.dvd_mul hp).mp h1 with h2 | h2
    · rw [← pow_mul] at h2; exact gs_not_dvd_two_pow S hp hodd _ h2
    · exact hp.one_lt.ne' (Nat.Coprime.eq_one_of_dvd hcop (h2.mul_left 2))
  have hQ : IsPGroup (orderOf x) (Subgroup.zpowers x') :=
    IsPGroup.zpowers_of_pow_eq_one x' (by rw [← hox']; exact pow_orderOf_eq_one x')
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (hPC.trans hC) hPp hk hpk hQ
    (Subgroup.zpowers_le.mpr hx')
  refine ⟨w⁻¹ * g, ?_⟩
  have : x' ∈ conjugateBy g S.M2C := Subgroup.map_mono hPC (hg (Subgroup.mem_zpowers x'))
  rw [conjugateBy_mul]
  exact gs_mem_conjS_inv.mpr this

/-! ### Involutions in `C_G(x) = M2^g` -/

lemma gs_comm_mem_M2 {g x z : G} (hx : x ∈ conjugateBy g S.M2C) (hx1 : x ≠ 1) (hz : z * x = x * z) :
    z ∈ conjugateBy g S.M2 := by
  rw [mem_conjugateBy] at hx ⊢
  set x₀ := g⁻¹ * x * g with hx₀
  have hP : Subgroup.zpowers x₀ ≤ S.M2C := Subgroup.zpowers_le.mpr hx
  have hne : Subgroup.zpowers x₀ ≠ ⊥ := by
    intro h
    apply hx1
    have h0 : x₀ = 1 := Subgroup.zpowers_eq_bot.mp h
    calc x = g * x₀ * g⁻¹ := by rw [hx₀]; group
      _ = 1 := by rw [h0]; group
  rw [← centralizer_eq_M2 S hP hne, Subgroup.mem_centralizer_iff]
  intro y hy
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
  have hc : Commute x₀ (g⁻¹ * z * g) := by
    show x₀ * (g⁻¹ * z * g) = (g⁻¹ * z * g) * x₀
    calc x₀ * (g⁻¹ * z * g) = g⁻¹ * (x * z) * g := by rw [hx₀]; group
      _ = g⁻¹ * (z * x) * g := by rw [hz]
      _ = (g⁻¹ * z * g) * x₀ := by rw [hx₀]; group
  exact (hc.zpow_left n).eq

/-- Elements of `M2^h` commute with elements of `M2C^h`. -/
lemma gs_comm_conj {h a b : G} (ha : a ∈ conjugateBy h S.M2) (hb : b ∈ conjugateBy h S.M2C) :
    a * b = b * a := by
  rw [mem_conjugateBy] at ha hb
  have := Subgroup.mem_centralizer_iff.mp (M2_le_centralizer_M2C S ha) _ hb
  calc a * b = h * ((h⁻¹ * a * h) * (h⁻¹ * b * h)) * h⁻¹ := by group
    _ = h * ((h⁻¹ * b * h) * (h⁻¹ * a * h)) * h⁻¹ := by rw [this]
    _ = b * a := by group

lemma gs_good_M1 {g h x : G} (hxC : x ∈ conjugateBy g S.M2C) (hx1 : x ≠ 1) (hx : x ∈ conjugateBy h S.M1) :
    ∃ t ∈ conjugateBy h S.M1 ⊓ conjugateBy g S.M2, orderOf t = 2 := by
  have := std_finite S
  set x' := h⁻¹ * x * h with hx'
  have hx'M : x' ∈ S.M1 := mem_conjugateBy.mp hx
  have hord : orderOf x' ∣ (2 ^ k + 1) / u3d (2 ^ k) := by
    rw [gs_card_M2C_eq S]
    have e : orderOf x' = orderOf x := by
      have := orderOf_conj h⁻¹ x; rwa [inv_inv] at this
    rw [e]
    have := Subgroup.orderOf_dvd_natCard _ hxC
    rwa [card_conjugateBy] at this
  have he := S.M1_even_centralizer x' hx'M hord
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card'
    (G := ↥(S.M1 ⊓ Subgroup.centralizer {x'})) 2 (even_iff_two_dvd.mp he)
  have ht2 : orderOf (t : G) = 2 := by rw [Subgroup.orderOf_coe]; exact ht
  refine ⟨h * t * h⁻¹, ⟨gs_conj_mem_conjS.mpr t.2.1, ?_⟩, by rw [orderOf_conj]; exact ht2⟩
  apply gs_comm_mem_M2 S hxC hx1
  have hc : x' * (t : G) = t * x' :=
    Subgroup.mem_centralizer_iff.mp t.2.2 x' (Set.mem_singleton _)
  have hxx : x = h * x' * h⁻¹ := by rw [hx']; group
  rw [hxx]
  calc h * ↑t * h⁻¹ * (h * x' * h⁻¹) = h * (↑t * x') * h⁻¹ := by group
    _ = h * (x' * ↑t) * h⁻¹ := by rw [hc]
    _ = h * x' * h⁻¹ * (h * ↑t * h⁻¹) := by group

lemma gs_good_M2' {g h x : G} (hxC : x ∈ conjugateBy g S.M2C) (hx1 : x ≠ 1)
    (hx : x ∈ conjugateBy h (gsM2' S)) (hp : (orderOf x).Prime) (hodd : Odd (orderOf x))
    (hr : orderOf x ∣ 2 ^ k + 1) : ∃ t ∈ conjugateBy h (gsM2' S) ⊓ conjugateBy g S.M2, orderOf t = 2 := by
  have := std_finite S
  have hxh := gs_M2'_C S hx hp hodd hr
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card' (G := ↥(conjugateBy h (gsM2' S))) 2
    (even_iff_two_dvd.mp (gs_even_M2' S h))
  have ht2 : orderOf (t : G) = 2 := by rw [Subgroup.orderOf_coe]; exact ht
  refine ⟨t, ⟨t.2, gs_comm_mem_M2 S hxC hx1 ?_⟩, ht2⟩
  exact gs_comm_conj S (conjugateBy_mono (gsK_le_M2 S _) t.2) hxh

/-- The `M3`-vertex `A₀ ⊇ M2C^g × Np` (C2), with an involution of `M2^g`. -/
lemma gs_A0 {g x : G} (hxC : x ∈ conjugateBy g S.M2C) :
    ∃ g', x ∈ conjugateBy g' S.M3 ∧ ∃ t ∈ conjugateBy g' S.M3 ⊓ conjugateBy g S.M2, orderOf t = 2 := by
  have := std_finite S
  obtain ⟨g₂, hg₂⟩ := gs_C2 S 1
  rw [conjugateBy_one] at hg₂
  have he : Even (Nat.card (gsK S (nonsplitNormalizer (GaloisField 2 k)))) := by
    rw [card_gsK, gs_card_Np S]; exact (even_two_mul _).mul_left _
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card'
    (G := ↥(gsK S (nonsplitNormalizer (GaloisField 2 k)))) 2 (even_iff_two_dvd.mp he)
  have ht2 : orderOf (t : G) = 2 := by rw [Subgroup.orderOf_coe]; exact ht
  refine ⟨g * g₂, ?_, g * t * g⁻¹, ⟨?_, ?_⟩, by rw [orderOf_conj]; exact ht2⟩
  · rw [conjugateBy_mul]; exact conjugateBy_mono ((M2C_le_gsK S _).trans hg₂) hxC
  · rw [conjugateBy_mul]; exact gs_conj_mem_conjS.mpr (hg₂ t.2)
  · exact gs_conj_mem_conjS.mpr (gsK_le_M2 S _ t.2)

/-- An involution of `M2^g` lies in `M2L^g`. -/
lemma gs_inv_mem_L {g t : G} (ht : t ∈ conjugateBy g S.M2) (ht2 : orderOf t = 2) :
    g⁻¹ * t * g ∈ S.M2L := by
  have ht' : g⁻¹ * t * g ∈ S.M2 := mem_conjugateBy.mp ht
  apply mem_M2L_of_m2C_eq_one S (x := ⟨_, ht'⟩)
  have h1 : orderOf (m2C S ⟨_, ht'⟩) ∣ 2 := by
    refine (orderOf_map_dvd _ _).trans ?_
    rw [Subgroup.orderOf_mk]
    have := orderOf_conj g⁻¹ t
    rw [inv_inv] at this
    rw [this, ht2]
  have h2 : orderOf (m2C S ⟨_, ht'⟩) ∣ Nat.card S.M2C := orderOf_dvd_natCard _
  exact gs_eq_one_of_orderOf_dvd_two (gs_odd_card_M2C S) h2 h1

end CDCompact.U3EvenRep
