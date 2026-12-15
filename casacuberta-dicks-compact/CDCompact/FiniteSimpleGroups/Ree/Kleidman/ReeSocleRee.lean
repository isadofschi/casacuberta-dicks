/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Dispatch
import CDCompact.FiniteSimpleGroups.Ree.Std.Carrier
import CDCompact.FiniteSimpleGroups.Ree.Std.Invol
import CDCompact.FiniteSimpleGroups.RankOne.Prop67Arith
import CDCompact.FiniteSimpleGroups.PSL2.Subfield

/-!
# Socle `²G₂(3^(2a+1))` ⇒ subfield row

Here
`G = ²G₂(q)`, `q = 3ⁿ`, `n = 2m+1`; `T ≅ ²G₂(s₀)`, `s₀ = 3^k`, `k = 2a+1`, `a ≥ 1`; `M = N(T)`.

* (B1) `reeSocle_dvd_of_card_dvd`: a Zsigmondy prime of `3^(6k) − 1` divides `s₀³ + 1 ∣ |G|`,
  hence `3^(6n) − 1`, so `k ∣ n`.
* (B2) `k = n` would give `T = G`, so `a < m` (in `reeSocleReeCase`).
* (B3) `reeSocle_eq`: `M = T`.
  If `y ∈ M ∖ T`, Frattini on the one `T`-class of involutions gives `z ∈ M ∖ T`
  centralizing the involution `J` of `T`; `C_G(J) = ⟨J⟩ × L′`, `L′ ≅ L₂(q)`, so `x := z` or
  `x := J z` lies in `L′ ∖ T`. `Y := C_T(J) ∩ L′` has order `s₀(s₀² − 1)/2` and is normalized by
  `x`; `X := N_{L′}(Y) ∋ x`. Dickson's list for `X ≤ L₂(q)` (vendored
  `dickson_psl2_subgroup_list`): `p`-groups, cyclic and dihedral groups have order prime to `3`
  or odd; `A₄, S₄, A₅` are too small; the Borel case needs `(s₀+1)/2 ∣ q − 1`, impossible since
  `s₀ + 1 ∣ q + 1` (`n/k` odd); `L₂(3^j)` is simple, so `Y ⊴ X` gives `X = Y ∋ x`, contradicting
  `x ∉ T`; `PGL₂(3^j)` needs `2j ∣ n`, impossible. No coprimality of `|M : T|` to `6`
  and no Sylow `3` argument are used.
* (B4) `reeSocleReeCase`: `j = a`, `M = T ≃* reeGamma K a ≃* ReeGroup a`
  (`ree_equiv_gamma_K`, the `K`-generic form of `ReeStdProof.ree_equiv_gamma`).
-/

open TauCeti CDCompact.RankOne CDCompact.ReeRep CDCompact.ReeStdProof
open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LieType.Ree.ReeTag CFSG.Walter.Ree.Model
open scoped MatrixGroups

namespace CDCompact.ReeKleidman

/-! ### `K`-generic carrier isomorphism -/

/-- TauCeti's carrier is Axiom's matrix model over any field of order `3^(2a+1)`:
`ReeGroup a hv ≃* ²G₂(K)` (`reeG2Bridge` + `small_Ree_model_Schreier`; the `K`-generic form of
`ReeStdProof.ree_equiv_gamma`). -/
theorem ree_equiv_gamma_K (a : ℕ) (hv : (LieTypeIndex.reeG2 a).Valid) (K : Type) [Field K]
    [Finite K] [CharP K G2.prime] (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    Nonempty (ReeGroup a hv ≃* G2.reeGamma K a) := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have ha := one_le_of_valid hv
  obtain ⟨φ⟩ := CFSG.TauCetiBridge.reeG2Bridge a hv K hK
  have hmod : ReeTitsModel (ReeGroup a hv) .twistedG2 3 (2 * a + 1) :=
    ⟨⟨Nat.prime_three, by omega, ⟨rfl, rfl, ⟨a, rfl⟩, by omega⟩⟩, a, rfl,
      ⟨K, inferInstance, inferInstance, hK, ⟨φ.symm⟩⟩⟩
  obtain ⟨-, -, -, -, hiso⟩ := small_Ree_model_Schreier _ 3 (2 * a + 1) hmod
  exact hiso a K rfl hK ⟨φ.symm⟩

/-! ### (B1) arithmetic -/

/-- **(B1)** If `|²G₂(3^(2a+1))|` divides `|²G₂(3^(2m+1))|`, then `2a+1 ∣ 2m+1` (a Zsigmondy prime
of `3^(6(2a+1)) − 1`). -/
lemma reeSocle_dvd_of_card_dvd {a m : ℕ}
    (h : rq a ^ 3 * (rq a ^ 3 + 1) * (rq a - 1) ∣ rq m ^ 3 * (rq m ^ 3 + 1) * (rq m - 1)) :
    2 * a + 1 ∣ 2 * m + 1 := by
  obtain ⟨r, Z⟩ := Ree67.exists_zprime a
  have h1 : r ∣ rq a ^ 3 + 1 := by
    have e : (3 : ℤ) ^ (6 * (2 * a + 1)) - 1 =
        (((3 ^ (2 * a + 1)) ^ 3 + 1 : ℕ) : ℤ) * ((3 : ℤ) ^ (3 * (2 * a + 1)) - 1) := by
      push_cast
      rw [show 6 * (2 * a + 1) = 3 * (2 * a + 1) + 3 * (2 * a + 1) by ring, pow_add,
        show 3 * (2 * a + 1) = (2 * a + 1) * 3 by ring, pow_mul]
      ring
    have e2 : (((3 ^ (6 * (2 * a + 1)) - 1 : ℕ)) : ℤ) = (3 : ℤ) ^ (6 * (2 * a + 1)) - 1 := by
      push_cast [Ree67.one_le_three_pow (6 * (2 * a + 1))]; ring
    have hd : (r : ℤ) ∣ (((3 ^ (2 * a + 1)) ^ 3 + 1 : ℕ) : ℤ) *
        ((3 : ℤ) ^ (3 * (2 * a + 1)) - 1) := by
      rw [← e, ← e2]; exact Int.natCast_dvd_natCast.mpr Z.dvd
    rcases Z.prime_int.dvd_or_dvd hd with h | h
    · exact Int.natCast_dvd_natCast.mp h
    · exact absurd h (Z.nd_int (by omega) (by omega))
  have h2 : r ∣ (rq m ^ 3 + 1) * (rq m - 1) := by
    have h' : r ∣ rq m ^ 3 * ((rq m ^ 3 + 1) * (rq m - 1)) := by
      rw [← mul_assoc]
      exact (h1.trans (Dvd.intro_left _ rfl)).trans ((Dvd.intro _ rfl).trans h)
    rcases (Nat.Prime.dvd_mul Z.prime).mp h' with h'' | h''
    · exact absurd h'' (by rw [rq, ← pow_mul]; exact Z.not_dvd_pow3 _)
    · exact h''
  have h3 : r ∣ 3 ^ (6 * (2 * m + 1)) - 1 := by
    refine h2.trans ⟨rq m ^ 2 + rq m + 1, ?_⟩
    have hq := Ree67.one_le_three_pow (2 * m + 1)
    have hq6 := Ree67.one_le_three_pow (6 * (2 * m + 1))
    rw [show 6 * (2 * m + 1) = (2 * m + 1) * 6 by ring, pow_mul]
    have hq6' : 1 ≤ (3 ^ (2 * m + 1)) ^ 6 := Nat.one_le_pow _ _ hq
    zify [hq, hq6']
    ring
  have h4 : r ∣ 3 ^ Nat.gcd (6 * (2 * a + 1)) (6 * (2 * m + 1)) - 1 := by
    rw [← Nat.pow_sub_one_gcd_pow_sub_one]; exact Nat.dvd_gcd Z.dvd h3
  have hgpos : 0 < Nat.gcd (6 * (2 * a + 1)) (6 * (2 * m + 1)) :=
    Nat.gcd_pos_of_pos_left _ (by omega)
  have hle := Nat.le_of_dvd (by omega) (Nat.gcd_dvd_left (6 * (2 * a + 1)) (6 * (2 * m + 1)))
  have heq : Nat.gcd (6 * (2 * a + 1)) (6 * (2 * m + 1)) = 6 * (2 * a + 1) := by
    by_contra hne
    exact Z.nd _ hgpos (lt_of_le_of_ne hle hne) h4
  have h5 := Nat.gcd_dvd_right (6 * (2 * a + 1)) (6 * (2 * m + 1))
  rw [heq] at h5
  exact Nat.dvd_of_mul_dvd_mul_left (by norm_num) h5

/-- `s₀ + 1 ∣ q + 1` when `2a+1 ∣ 2m+1` (the quotient is odd). -/
lemma rq_add_one_dvd {a m : ℕ} (hkn : 2 * a + 1 ∣ 2 * m + 1) : rq a + 1 ∣ rq m + 1 := by
  obtain ⟨b, hb⟩ := hkn
  have hbo : Odd b := by
    have : Odd ((2 * a + 1) * b) := hb ▸ odd_two_mul_add_one m
    exact (Nat.odd_mul.mp this).2
  have e : rq m = rq a ^ b := by rw [rq, rq, hb, pow_mul]
  rw [e]
  have := Odd.nat_add_dvd_pow_add_pow (rq a) 1 hbo
  rwa [one_pow] at this

/-- The orders of the subgroups in the cyclic/dihedral rows of Dickson's list divide `q ± 1`. -/
lemma dvd_q_pm_one {n z : ℕ} (_hn : 0 < n)
    (hz : z ∣ (3 ^ n + 1) / Nat.gcd 2 (3 ^ n - 1) ∨ z ∣ (3 ^ n - 1) / Nat.gcd 2 (3 ^ n - 1)) :
    z ∣ 3 ^ n + 1 ∨ z ∣ 3 ^ n - 1 := by
  have h2 : 2 ∣ 3 ^ n + 1 := by
    have := Ree67.three_pow_mod_two n; omega
  rcases hz with hz | hz
  · exact Or.inl (hz.trans (Nat.div_dvd_of_dvd ((Nat.gcd_dvd_left 2 _).trans h2)))
  · exact Or.inr (hz.trans (Nat.div_dvd_of_dvd (Nat.gcd_dvd_right _ _)))

lemma not_three_dvd_q_pm_one {n : ℕ} (hn : 0 < n) : ¬ 3 ∣ 3 ^ n + 1 ∧ ¬ 3 ∣ 3 ^ n - 1 := by
  have h3 := Ree67.three_pow_mod_three hn
  have h1 := Ree67.one_le_three_pow n
  omega

/-! ### (B3) `M = T` -/

section B3

variable {G : Type} [Group G] {m a : ℕ}

/-- **(B3)** In `G` with `ReeAx G m`, a subgroup `T` with `ReeAx T a`, `2a+1 ∣ 2m+1`, has
`N(T) = T`. -/
theorem reeSocle_eq (hA : ReeAx G m) {T M : Subgroup G} (hTa : ReeAx T a)
    (hkn : 2 * a + 1 ∣ 2 * m + 1) (hMT : M = Subgroup.normalizer (T : Set G)) : M = T := by
  have := hA.finite
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hTM : T ≤ M := hMT ▸ Subgroup.le_normalizer
  by_contra hne
  obtain ⟨y, hyM, hyT⟩ : ∃ y ∈ M, y ∉ T := by
    by_contra h; push Not at h; exact hne (le_antisymm h hTM)
  /- the involution `J` of `T`; Frattini -/
  have DT : InvData T a := hTa.invData
  obtain ⟨J, hJdef⟩ : ∃ J : G, J = (DT.x₀ : G) := ⟨_, rfl⟩
  have hJT : J ∈ T := hJdef ▸ DT.x₀.2
  have hJ2 : orderOf J = 2 := by rw [hJdef, Subgroup.orderOf_coe, DT.ord]
  have hyN : y ∈ Subgroup.normalizer (T : Set G) := hMT ▸ hyM
  have hw : y * J * y⁻¹ ∈ T := (Subgroup.mem_normalizer_iff.mp hyN J).mp hJT
  have hw2 : orderOf (⟨y * J * y⁻¹, hw⟩ : T) = 2 := by
    rw [Subgroup.orderOf_mk, ← hJ2]
    have := MulEquiv.orderOf_eq (MulAut.conj y) J
    rwa [MulAut.conj_apply] at this
  obtain ⟨t, ht⟩ := DT.conj _ hw2
  have ht' : (t : G) * (y * J * y⁻¹) * (t : G)⁻¹ = J := by
    calc (t : G) * (y * J * y⁻¹) * (t : G)⁻¹ = ((t * ⟨y * J * y⁻¹, hw⟩ * t⁻¹ : T) : G) := rfl
      _ = J := by rw [ht, hJdef]
  obtain ⟨z, hz⟩ : ∃ z : G, z = (t : G) * y := ⟨_, rfl⟩
  have hzM : z ∈ M := hz ▸ M.mul_mem (hTM t.2) hyM
  have hzT : z ∉ T := fun h => hyT (by
    have := T.mul_mem (T.inv_mem t.2) h
    rwa [hz, ← mul_assoc, inv_mul_cancel, one_mul] at this)
  have hzJ : Commute z J := by
    have h1 : z * J * z⁻¹ = J := by
      calc z * J * z⁻¹ = (t : G) * (y * J * y⁻¹) * (t : G)⁻¹ := by rw [hz]; group
        _ = J := ht'
    calc z * J = z * J * z⁻¹ * z := by group
      _ = J * z := by rw [h1]
  /- `C_G(J) = ⟨J⟩ × L′` -/
  have DG : InvData G m := hA.invData
  obtain ⟨g, hg⟩ := DG.conj J hJ2
  obtain ⟨L', memL', ⟨φ'⟩⟩ : ∃ L' : Subgroup G, (∀ w, w ∈ L' ↔ g * w * g⁻¹ ∈ DG.L) ∧
      Nonempty (L' ≃* PSL(2, GaloisField 3 (2 * m + 1))) := by
    let f : G ≃* G := (MulAut.conj g).symm
    refine ⟨DG.L.map f.toMonoidHom, fun w => ?_,
      ⟨(Subgroup.equivMapOfInjective DG.L f.toMonoidHom f.injective).symm.trans DG.φ⟩⟩
    rw [Subgroup.mem_map_equiv]
    simp [f, MulAut.conj_apply]
  have hdec : ∀ c : G, Commute c J → c ∈ L' ∨ J * c ∈ L' := by
    intro c hc
    have hc' : g * c * g⁻¹ ∈ Subgroup.centralizer {DG.x₀} := by
      rw [Subgroup.mem_centralizer_singleton_iff, ← hg]
      calc g * c * g⁻¹ * (g * J * g⁻¹) = g * (c * J) * g⁻¹ := by group
        _ = g * (J * c) * g⁻¹ := by rw [hc.eq]
        _ = g * J * g⁻¹ * (g * c * g⁻¹) := by group
    obtain ⟨l, hl, h | h⟩ := DG.decomp hc'
    · left; rw [memL', h]; exact hl
    · right
      rw [memL']
      have e : g * (J * c) * g⁻¹ = l := by
        calc g * (J * c) * g⁻¹ = (g * J * g⁻¹) * (g * c * g⁻¹) := by group
          _ = DG.x₀ * (DG.x₀ * l) := by rw [hg, h]
          _ = l := by rw [← mul_assoc, DG.x_mul_x, one_mul]
      rw [e]; exact hl
  have hJL' : J ∉ L' := by
    rw [memL', hg]; exact DG.not_mem
  /- `x ∈ M ∩ L′ ∖ T` centralizing `J` -/
  obtain ⟨x, hxM, hxT, hxL, hxJ⟩ : ∃ x, x ∈ M ∧ x ∉ T ∧ x ∈ L' ∧ Commute x J := by
    rcases hdec z hzJ with h | h
    · exact ⟨z, hzM, hzT, h, hzJ⟩
    · refine ⟨J * z, M.mul_mem (hTM hJT) hzM, fun h' => hzT ?_, h, (Commute.refl J).mul_left hzJ⟩
      have := T.mul_mem (T.inv_mem hJT) h'
      rwa [← mul_assoc, inv_mul_cancel, one_mul] at this
  /- `H = C_T(J)`, `Y = H ∩ L′` -/
  obtain ⟨H, memH, hcardH⟩ : ∃ H : Subgroup G, (∀ w, w ∈ H ↔ w ∈ T ∧ Commute w J) ∧
      Nat.card H = rq a * (rq a ^ 2 - 1) := by
    refine ⟨(Subgroup.centralizer {DT.x₀}).map T.subtype, fun w => ⟨?_, ?_⟩, ?_⟩
    · rintro ⟨w', hw', rfl⟩
      refine ⟨w'.2, ?_⟩
      have := congrArg Subtype.val (Subgroup.mem_centralizer_singleton_iff.mp hw')
      rw [hJdef]
      exact this
    · rintro ⟨hwT, hwJ⟩
      refine ⟨⟨w, hwT⟩, Subgroup.mem_centralizer_singleton_iff.mpr (Subtype.ext ?_), rfl⟩
      rw [hJdef] at hwJ
      exact hwJ
    · rw [Subgroup.card_map_of_injective T.subtype_injective, DT.card_C]
  obtain ⟨Y, hY⟩ : ∃ Y : Subgroup G, Y = H ⊓ L' := ⟨_, rfl⟩
  have memY : ∀ w, w ∈ Y ↔ w ∈ H ∧ w ∈ L' := fun w => by rw [hY, Subgroup.mem_inf]
  have hYH : Y ≤ H := fun w hw => ((memY w).mp hw).1
  have hYL' : Y ≤ L' := fun w hw => ((memY w).mp hw).2
  have hYT : Y ≤ T := fun w hw => ((memH w).mp (hYH hw)).1
  have hYidx : (Y.subgroupOf H).index = 2 := by
    rw [Subgroup.index_eq_two_iff]
    refine ⟨⟨J, (memH J).mpr ⟨hJT, Commute.refl J⟩⟩, fun b => ?_⟩
    have hbH := (memH b).mp b.2
    simp only [Subgroup.mem_subgroupOf, Subgroup.coe_mul, memY]
    have hbJH : (b : G) * J ∈ H := H.mul_mem b.2 ((memH J).mpr ⟨hJT, Commute.refl J⟩)
    by_cases hb : (b : G) ∈ L'
    · refine Or.inr ⟨⟨b.2, hb⟩, fun h => hJL' ?_⟩
      have := L'.mul_mem (L'.inv_mem hb) h.2
      rwa [← mul_assoc, inv_mul_cancel, one_mul] at this
    · refine Or.inl ⟨⟨hbJH, ?_⟩, fun h => hb h.2⟩
      rcases hdec b hbH.2 with h | h
      · exact absurd h hb
      · rw [hbH.2.eq]; exact h
  have hcardY : Nat.card Y * 2 = rq a * (rq a ^ 2 - 1) := by
    have h := Subgroup.card_mul_index (Y.subgroupOf H)
    rw [hYidx, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hYH).toEquiv] at h
    rw [h, hcardH]
  /- `x` normalizes `Y` -/
  have hcl : ∀ u, u ∈ Subgroup.normalizer (T : Set G) → Commute u J → u ∈ L' → ∀ w ∈ Y, u * w * u⁻¹ ∈ Y := by
    intro u huN huJ huL w hw
    obtain ⟨hwH, hwL⟩ := (memY w).mp hw
    obtain ⟨hwT, hwJ⟩ := (memH w).mp hwH
    refine (memY _).mpr ⟨(memH _).mpr ⟨(Subgroup.mem_normalizer_iff.mp huN w).mp hwT, ?_⟩, ?_⟩
    · exact (huJ.mul_left hwJ).mul_left huJ.inv_left
    · exact L'.mul_mem (L'.mul_mem huL hwL) (L'.inv_mem huL)
  have hxN : x ∈ Subgroup.normalizer (T : Set G) := hMT ▸ hxM
  have hxNY : x ∈ Subgroup.normalizer (Y : Set G) := by
    rw [Subgroup.mem_normalizer_iff]
    intro w
    refine ⟨hcl x hxN hxJ hxL w, fun h => ?_⟩
    have := hcl x⁻¹ (Subgroup.inv_mem _ hxN) hxJ.inv_left (L'.inv_mem hxL) _ h
    simpa [mul_assoc] using this
  /- `X = N_{L′}(Y)` and its image in `L₂(q)` -/
  obtain ⟨X, hX⟩ : ∃ X : Subgroup G, X = L' ⊓ Subgroup.normalizer (Y : Set G) := ⟨_, rfl⟩
  have hXL : X ≤ L' := hX ▸ inf_le_left
  have hYX : Y ≤ X := hX ▸ le_inf hYL' Subgroup.le_normalizer
  have hYXn : (Y.subgroupOf X).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hYX).mpr (hX ▸ inf_le_right)
  have hxX : x ∈ X := by rw [hX]; exact ⟨hxL, hxNY⟩
  have eX : X ≃* (X.subgroupOf L').map φ'.toMonoidHom :=
    (Subgroup.subgroupOfEquivOfLe hXL).symm.trans
      (Subgroup.equivMapOfInjective _ φ'.toMonoidHom φ'.injective)
  have hYdvd : Nat.card Y ∣ Nat.card ((X.subgroupOf L').map φ'.toMonoidHom) :=
    (Nat.card_congr eX.toEquiv) ▸ Subgroup.card_dvd_of_le hYX
  /- arithmetic of `|Y| = s₀ (s₀² − 1) / 2`, `s₀ = 2u + 1` -/
  have hs27 : 27 ≤ rq a := by
    have := Nat.pow_le_pow_right (show 0 < 3 by norm_num) (show 3 ≤ 2 * a + 1 by
      have := hTa.one_le; omega)
    simpa using this
  have hs3 : 3 ∣ rq a := dvd_pow_self 3 (by omega)
  obtain ⟨u, hu⟩ : ∃ u, rq a = 2 * u + 1 := by
    have : rq a % 2 = 1 := Ree67.three_pow_mod_two (2 * a + 1)
    exact ⟨rq a / 2, by omega⟩
  have hYc : Nat.card Y = rq a * (2 * u * (u + 1)) := by
    have e : rq a ^ 2 - 1 = 4 * u * (u + 1) := by
      rw [hu]
      have : (2 * u + 1) ^ 2 = 4 * u * (u + 1) + 1 := by ring
      omega
    rw [e] at hcardY
    have : Nat.card Y * 2 = rq a * (2 * u * (u + 1)) * 2 := by rw [hcardY]; ring
    exact Nat.eq_of_mul_eq_mul_right (by norm_num) this
  have hY2 : 2 ∣ Nat.card Y := hYc ▸ Dvd.dvd.mul_left (dvd_mul_of_dvd_left (dvd_mul_right 2 u) _) _
  have hY3 : 3 ∣ Nat.card Y := hYc ▸ Dvd.dvd.mul_right hs3 _
  have hYu : u + 1 ∣ Nat.card Y := hYc ▸ Dvd.dvd.mul_left (dvd_mul_left _ _) _
  have hY60 : 60 < Nat.card Y := by
    rw [hYc]
    have hu13 : 13 ≤ u := by omega
    calc 60 < 27 * (2 * 13 * (13 + 1)) := by norm_num
      _ ≤ rq a * (2 * u * (u + 1)) := by gcongr
  have hu3 : ¬ 3 ∣ u + 1 := by omega
  have hq := not_three_dvd_q_pm_one (n := 2 * m + 1) (by omega)
  have hq1 := Ree67.one_le_three_pow (2 * m + 1)
  have hsq : u + 1 ∣ 3 ^ (2 * m + 1) + 1 :=
    (Dvd.intro_left 2 (by omega) : u + 1 ∣ rq a + 1).trans (rq_add_one_dvd hkn)
  have hdz3 : ∀ z : ℕ, 3 ∣ z → ¬ (z ∣ (3 ^ (2 * m + 1) + 1) / Nat.gcd 2 (3 ^ (2 * m + 1) - 1) ∨
      z ∣ (3 ^ (2 * m + 1) - 1) / Nat.gcd 2 (3 ^ (2 * m + 1) - 1)) := by
    intro z h3 hz
    rcases dvd_q_pm_one (by omega) hz with h | h
    · exact hq.1 (h3.trans h)
    · exact hq.2 (h3.trans h)
  /- Dickson -/
  have hF : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  rcases CFSG.Glauberman.Dickson.dickson_psl2_subgroup_list hF
      ((X.subgroupOf L').map φ'.toMonoidHom) with
    ⟨k, -, hc, -⟩ | ⟨z, hz, hc, -⟩ | ⟨z, -, hz, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ |
      ⟨k, t', -, -, -, ht', E, C, -, -, hE, -, hC, -, -, -, ψ, -, ⟨e⟩⟩ | ⟨j, hj, ⟨e⟩⟩ |
      ⟨j, hj, -⟩
  · -- `3`-group
    rw [hc] at hYdvd
    have := Nat.Prime.dvd_of_dvd_pow Nat.prime_two (hY2.trans hYdvd)
    omega
  · -- cyclic
    rw [hc] at hYdvd
    exact hdz3 z (hY3.trans hYdvd) hz
  · -- dihedral
    rw [Nat.card_congr e.toEquiv, DihedralGroup.nat_card] at hYdvd
    have : 3 ∣ z := by have := hY3.trans hYdvd; omega
    exact hdz3 z this hz
  · -- `A₄`
    rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup, Nat.card_fin] at hYdvd
    have := Nat.le_of_dvd (by decide) hYdvd
    norm_num [Nat.factorial] at this
    omega
  · -- `S₄`
    rw [Nat.card_congr e.toEquiv, Nat.card_perm, Nat.card_fin] at hYdvd
    have := Nat.le_of_dvd (by decide) hYdvd
    norm_num [Nat.factorial] at this
    omega
  · -- `A₅`
    rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup, Nat.card_fin] at hYdvd
    have := Nat.le_of_dvd (by decide) hYdvd
    norm_num [Nat.factorial] at this
    omega
  · -- Borel `3^k : t′`, `t′ ∣ (q − 1)/2`
    rw [Nat.card_congr e.toEquiv, SemidirectProduct.card, hE, hC] at hYdvd
    have hcop : Nat.Coprime (u + 1) (3 ^ k) :=
      Nat.Coprime.pow_right k ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hu3).symm
    have h1 : u + 1 ∣ 3 ^ (2 * m + 1) - 1 :=
      ((hcop.dvd_of_dvd_mul_left (hYu.trans hYdvd)).trans ht').trans
        (Nat.div_dvd_of_dvd (Nat.gcd_dvd_right _ _))
    have h2 := Nat.dvd_sub hsq h1
    rw [show 3 ^ (2 * m + 1) + 1 - (3 ^ (2 * m + 1) - 1) = 2 by omega] at h2
    have := Nat.le_of_dvd (by norm_num) h2
    omega
  · -- `L₂(3^j)`: simple, so `Y ⊴ X` gives `X = Y ∋ x`
    have hj0 : j ≠ 0 := by rintro rfl; rw [zero_dvd_iff] at hj; omega
    by_cases hj1 : j = 1
    · subst hj1
      have h := PSL2.card_PSL_galois 3 1 (by norm_num)
      rw [show Nat.gcd 2 (3 ^ 1 - 1) = 2 by norm_num,
        show 3 ^ 1 * (3 ^ (2 * 1) - 1) = 24 by norm_num] at h
      have h12 : Nat.card ((X.subgroupOf L').map φ'.toMonoidHom) * 2 = 24 := by
        rw [Nat.card_congr e.toEquiv]; exact h
      have := Nat.le_of_dvd (by omega) hYdvd
      omega
    · have h4 : 4 ≤ Nat.card (GaloisField 3 j) := by
        rw [GaloisField.card 3 j hj0]
        calc 4 ≤ 3 ^ 2 := by norm_num
          _ ≤ 3 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
      have : IsSimpleGroup PSL(2, GaloisField 3 j) :=
        Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard h4
      have : IsSimpleGroup X := (eX.trans e).isSimpleGroup
      have := hYXn
      rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (Y.subgroupOf X) with h | h
      · have h1 : Nat.card Y = 1 := by
          rw [← Nat.card_congr (Subgroup.subgroupOfEquivOfLe hYX).toEquiv, h, Subgroup.card_bot]
        omega
      · exact hxT (hYT (Subgroup.subgroupOf_eq_top.mp h hxX))
  · -- `PGL₂(3^j)` needs `2j ∣ 2m+1`
    have := (dvd_mul_right 2 j).trans hj
    omega

end B3

/-! ### (B4) assembly -/

/-- A non-local coatom `M` of `²G₂(3^(2m+1))` with socle
`T ≅ ²G₂(3^(2a+1))`, `a ≥ 1`, is `T` itself, of subfield type with `j = a`. -/
theorem reeSocleReeCase :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) (M T : Subgroup (ReeGroup m hv)), IsCoatom M →
      Subgroup.IsNonLocalIn M → T ≤ M → (T.subgroupOf M).Normal → IsSimpleGroup T →
      Subgroup.centralizer (T : Set (ReeGroup m hv)) = ⊥ → M = Subgroup.normalizer (T : Set (ReeGroup m hv)) →
      ∀ (a : ℕ) (K : Type) [Field K] [Finite K] [CharP K ReeTag.G2.prime], 1 ≤ a →
        Nat.card K = 3 ^ (2 * a + 1) → Nonempty (T ≃* ReeTag.G2.reeGamma K a) →
        IsReeSubfieldType m M := by
  intro m hv M T hM _ _ _ _ _ hMT a K _ _ _ ha hK ⟨e⟩
  have hA := reeAx m hv
  have := hA.finite
  have hTa : ReeAx T a := (reeAx_gamma ha hK).of_equiv e
  have hcard : Nat.card T ∣ Nat.card (ReeGroup m hv) := Subgroup.card_subgroup_dvd_card T
  rw [hTa.card_G, hA.card_G] at hcard
  have hkn := reeSocle_dvd_of_card_dvd hcard
  have hMeq : M = T := reeSocle_eq hA hTa hkn hMT
  have hlt : a < m := by
    rcases lt_or_ge a m with h | h
    · exact h
    exfalso
    have hle := Nat.le_of_dvd (by omega) hkn
    obtain rfl : a = m := by omega
    have hT : T = ⊤ := Subgroup.eq_top_of_card_eq T (by rw [hTa.card_G, hA.card_G])
    exact hM.1 (hMeq.trans hT)
  have hv' := reeG2_valid' ha
  obtain ⟨e'⟩ := ree_equiv_gamma_K a hv' K hK
  refine ⟨a, ⟨hkn, hlt⟩, ?_, Or.inl ⟨hv', ⟨(MulEquiv.subgroupCongr hMeq).trans (e.trans e'.symm)⟩⟩⟩
  rw [hMeq, hTa.card_G]

end CDCompact.ReeKleidman
