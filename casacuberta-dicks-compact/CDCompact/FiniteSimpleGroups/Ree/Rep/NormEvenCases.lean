/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.Basic
import CDCompact.FiniteSimpleGroups.RankOne.Prop67Arith
import CDCompact.FiniteSimpleGroups.PSL2.OddRows
import CDCompact.Shared.GroupTheory.Subgroup.Commute

/-!
# `coatom_norm_even` on `M1`, `M2`, `M3`, `Mp`, `Mm`

For `x` of odd prime order `r` in the maximal subgroup `M`, an element of even order of `M`
normalizing `⟨x⟩`:
* `M2`: the central `M2Z` (`coNE_M2`);
* `M1 = P ⋊ T`: `r ≠ 3`, `⟨x⟩` is conjugate into the cyclic `T` of even order; `r = 3`,
  `x ∈ P`, `three_norm_even` gives an involution normalizing `⟨x⟩`, which lies in `M1` by `M1_TI`
  (`coNE_M1`);
* `M± = C ⋊ ⟨c⟩`: `r ≠ 3`, `x ∈ C` and `c` normalizes `⟨x⟩`; `r = 3`, `⟨x⟩` is conjugate to
  `⟨c²⟩` (`coNE_torus`);
* `M3 = N(V)`, `|V| = 4`: `x` centralizes `V`, or `r = 3`, `x` fixes a Sylow `2`-subgroup `E`
  of `C(V)` (`3 ∤ |C(V)|`), which has order `8` and is elementary abelian, and `x` centralizes
  one of its involutions (`exists_comm_inv_of_four`, `coNE_M3`).
-/

open Subgroup (conjugateBy mem_conjugateBy)
open CDCompact.RankOne
open scoped Pointwise

namespace CDCompact.ReeRep

variable {G : Type} [Group G] {m : ℕ}

lemma q_mod_eight (m : ℕ) : 3 ^ (2 * m + 1) % 8 = 3 := by
  rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]; norm_num

lemma q_mod_three (m : ℕ) : 3 ^ (2 * m + 1) % 3 = 0 := Ree67.three_pow_mod_three (by omega)

lemma coprime_six_of_prime {r : ℕ} (hp : r.Prime) (ho : Odd r) (h3 : r ≠ 3) :
    Nat.Coprime r 6 := by
  rw [show (6 : ℕ) = 2 * 3 by norm_num]
  refine Nat.Coprime.mul_right ((Nat.coprime_primes hp Nat.prime_two).mpr ?_)
    ((Nat.coprime_primes hp Nat.prime_three).mpr h3)
  rintro rfl; exact (Nat.not_even_iff_odd.mpr ho) even_two

/-! ### `M2` -/

theorem coNE_M2 [Finite G] (S : ReeStd G m) : CoNE S.M2 := by
  intro x hx _ _
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card' (G := S.M2Z) 2 (by rw [S.card_M2Z])
  have hx' : x ∈ Subgroup.centralizer (S.M2Z : Set G) := by rw [S.M2_centralizer]; exact hx
  exact even_inf_nrm_of_comm (S.M2Z_le t.2) (by rw [Subgroup.orderOf_coe, ht])
    (Subgroup.mem_centralizer_iff.mp hx' t t.2)

/-! ### `M1` -/

theorem coNE_M1 [Finite G] (S : ReeStd G m) : CoNE S.M1 := by
  intro x hx hp ho
  have hq1 := Ree67.one_le_three_pow (2 * m + 1)
  have hq3 := q_mod_three m
  have hq2 := Ree67.three_pow_mod_two (2 * m + 1)
  have hqq : 3 < 3 ^ (2 * m + 1) := by
    calc 3 = 3 ^ 1 := by norm_num
      _ < 3 ^ (2 * m + 1) := Nat.pow_lt_pow_right (by norm_num) (by have := S.one_le; omega)
  by_cases h3 : orderOf x = 3
  · -- `x ∈ P`
    have hPp : IsPGroup 3 S.M1P := IsPGroup.of_card (n := 3 * (2 * m + 1))
      (by rw [S.card_M1P, ← pow_mul, mul_comm])
    obtain ⟨g, hg, hxg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 3) S.M1P_le hPp (k := 3 ^ (2 * m + 1) - 1)
      (by rw [S.card_M1, S.card_M1P]) (by omega)
      (IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, h3, pow_one]))
      ((Subgroup.zpowers_le).mpr hx)
    rw [Subgroup.conjugateBy_eq_of_normal_subgroupOf S.M1P_normal S.M1P_le hg] at hxg
    have hxP : x ∈ S.M1P := hxg (Subgroup.mem_zpowers x)
    have hev := S.three_norm_even x h3
    obtain ⟨j, hj⟩ := exists_prime_orderOf_dvd_card' (G := Subgroup.normalizer (Subgroup.zpowers x : Set G)) 2
      (even_iff_two_dvd.mp hev)
    have hj2 : orderOf (j : G) = 2 := by rw [Subgroup.orderOf_coe, hj]
    have hjx : (j : G) * x * (j : G)⁻¹ ∈ Subgroup.zpowers x :=
      (Subgroup.mem_normalizer_iff.mp j.2 x).mp (Subgroup.mem_zpowers x)
    have hjinv : (j : G)⁻¹ = j := by
      rw [inv_eq_iff_mul_eq_one, ← sq, ← hj2, pow_orderOf_eq_one]
    have hjM : (j : G) ∈ S.M1 := by
      apply S.M1_TI
      intro hbot
      have hx1 : x ≠ 1 := by
        intro h; rw [h, orderOf_one] at h3; omega
      apply hx1
      have : x ∈ S.M1P ⊓ conjugateBy (j : G) S.M1P := by
        refine ⟨hxP, ?_⟩
        show x ∈ conjugateBy (j : G) S.M1P
        have e1 : (j : G)⁻¹ * x * j = j * x * (j : G)⁻¹ := by rw [hjinv]
        rw [mem_conjugateBy, e1]
        exact (Subgroup.zpowers_le.mpr hxP) hjx
      rw [hbot] at this
      exact Subgroup.mem_bot.mp this
    exact even_inf_nrm_of_inv hjM hj2 hjx
  · -- `x` is conjugate into the cyclic `T`
    set r := orderOf x with hr
    have : Fact r.Prime := ⟨hp⟩
    obtain ⟨Sy⟩ := (inferInstance : Nonempty (Sylow r S.M1T))
    set P : Subgroup G := (Sy : Subgroup S.M1T).map S.M1T.subtype
    have hPc : Nat.card P = r ^ (Nat.card S.M1T).factorization r := by
      rw [Subgroup.card_map_of_injective S.M1T.subtype_injective, Sy.card_eq_multiplicity]
    have hPp : IsPGroup r P := IsPGroup.of_card hPc
    have hPT : P ≤ S.M1T := Subgroup.map_subtype_le _
    have hTc := S.card_M1T
    have hT0 : Nat.card S.M1T ≠ 0 := Nat.card_pos.ne'
    obtain ⟨g, hg, hxg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := r) (hPT.trans S.M1T_le) hPp
      (k := (3 ^ (2 * m + 1)) ^ 3 * ordCompl[r] (Nat.card S.M1T))
      (by
        rw [S.card_M1, hPc, ← hTc]
        conv_lhs => rw [← Nat.ordProj_mul_ordCompl_eq_self (Nat.card S.M1T) r]
        ring)
      (by
        intro hd
        rcases (Nat.Prime.dvd_mul hp).mp hd with h | h
        · have := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp
            (hp.dvd_of_dvd_pow (hp.dvd_of_dvd_pow h))
          exact h3 this
        · exact Nat.not_dvd_ordCompl hp hT0 h)
      (IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, pow_one]))
      ((Subgroup.zpowers_le).mpr hx)
    obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card' (G := S.M1T) 2 (by rw [hTc]; omega)
    exact even_of_conj_comm hg (Subgroup.map_mono hPT (hxg (Subgroup.mem_zpowers x)))
      (S.M1T_le t.2) (by rw [Subgroup.orderOf_coe, ht])
      (fun y hy => S.M1T_comm _ t.2 _ hy)

/-! ### `M4± = C ⋊ ⟨c⟩` -/

theorem coNE_torus [Finite G] {M C : Subgroup G} (hCle : C ≤ M) (hCn : (C.subgroupOf M).Normal)
    (hcard : Nat.card M = 6 * Nat.card C) (hcop : Nat.Coprime (Nat.card C) 6) {c : G}
    (hc : c ∈ M) (hc6 : orderOf c = 6) {Q : ℕ} (hact : ∀ y ∈ C, c * y * c⁻¹ = y ^ Q) :
    CoNE M := by
  intro x hx hp ho
  have h3C : ¬ 3 ∣ Nat.card C := fun h =>
    (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mp
      (Nat.Coprime.coprime_dvd_right (show 3 ∣ 6 by norm_num) hcop).symm h
  by_cases h3 : orderOf x = 3
  · have hc2 : orderOf (c ^ 2) = 3 := by
      rw [orderOf_pow_of_dvd (by norm_num) (by rw [hc6]; norm_num), hc6]
    obtain ⟨g, hg, hxg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 3) (St := M)
      ((Subgroup.zpowers_le).mpr (M.pow_mem hc 2))
      (IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hc2, pow_one]))
      (k := 2 * Nat.card C) (by rw [hcard, Nat.card_zpowers, hc2]; ring)
      (by
        intro h
        rcases (Nat.Prime.dvd_mul Nat.prime_three).mp h with h | h
        · norm_num at h
        · exact h3C h)
      (IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, h3, pow_one]))
      ((Subgroup.zpowers_le).mpr hx)
    refine even_of_conj_comm hg (hxg (Subgroup.mem_zpowers x)) hc (by rw [hc6]; norm_num) ?_
    intro y hy
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    exact ((Commute.self_pow c 2).zpow_right k).eq
  · have hxC : x ∈ C := by
      set N := C.subgroupOf M
      have hNc : Nat.card N = Nat.card C :=
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hCle).toEquiv
      have hQc : Nat.card (M ⧸ N) = 6 := by
        have := Subgroup.card_eq_card_quotient_mul_card_subgroup N
        rw [hcard, hNc] at this
        have hpos : 0 < Nat.card C := Nat.card_pos
        nlinarith
      set y : M ⧸ N := QuotientGroup.mk (⟨x, hx⟩ : M)
      have h1 : orderOf y ∣ 6 := hQc ▸ orderOf_dvd_natCard y
      have h2 : orderOf y ∣ orderOf x := by
        have := orderOf_map_dvd (QuotientGroup.mk' N) (⟨x, hx⟩ : M)
        rwa [Subgroup.orderOf_mk] at this
      have hcop' := coprime_six_of_prime hp ho h3
      have hy1 : orderOf y = 1 := Nat.eq_one_of_dvd_coprimes hcop' h2 h1
      rw [orderOf_eq_one_iff, QuotientGroup.eq_one_iff] at hy1
      exact hy1
    refine Subgroup.even_card_of_two_dvd_orderOf (t := c) ⟨hc, Subgroup.mem_normalizer_zpowers_of_conj_mem ?_⟩ (by rw [hc6]; norm_num)
    rw [hact x hxC]
    exact Subgroup.npow_mem_zpowers x Q

theorem coNE_Mp [Finite G] (S : ReeStd G m) : CoNE S.Mp := by
  obtain ⟨c, hc, hc6, Q, -, hact, -⟩ := S.Mp_action
  exact coNE_torus S.MpC_le S.MpC_normal (by rw [S.card_Mp, S.card_MpC])
    (by rw [S.card_MpC]; exact Ree67.coprime_six_plus m) hc hc6 hact

theorem coNE_Mm [Finite G] (S : ReeStd G m) : CoNE S.Mm := by
  obtain ⟨c, hc, hc6, Q, -, hact, -⟩ := S.Mm_action
  exact coNE_torus S.MmC_le S.MmC_normal (by rw [S.card_Mm, S.card_MmC])
    (by rw [S.card_MmC]; exact Ree67.coprime_six_minus m) hc hc6 hact

/-! ### `M3 = N(V)` -/

section Four

variable {X : Type} [Group X] [Finite X]

/-- **The `M3` step** in the abstract group `X = N(V)`: an element of odd prime order commutes
with an involution. -/
theorem exists_comm_inv_of_four (V : Subgroup X) [hVn : V.Normal] (hV : Nat.card V = 4)
    (h8 : 8 ∣ Nat.card X) (h16 : ¬ 16 ∣ Nat.card X) (h9 : ¬ 9 ∣ Nat.card X)
    (helem : ∀ E : Subgroup X, Nat.card E = 8 → ∀ e ∈ E, e ^ 2 = 1) (x : X)
    (hp : (orderOf x).Prime) (ho : Odd (orderOf x)) :
    ∃ t : X, orderOf t = 2 ∧ t * x = x * t := by
  by_cases hc : ∀ v ∈ V, v * x = x * v
  · obtain ⟨v, hv⟩ := exists_prime_orderOf_dvd_card' (G := V) 2 (by rw [hV]; norm_num)
    exact ⟨v, by rw [Subgroup.orderOf_coe, hv], hc v v.2⟩
  -- `x` acts nontrivially on `V`, so `|x| = 3`
  have hr3 : orderOf x = 3 := by
    let φ : Equiv.Perm V :=
      { toFun := fun v => ⟨x * v * x⁻¹, hVn.conj_mem _ v.2 x⟩
        invFun := fun v => ⟨x⁻¹ * v * x⁻¹⁻¹, hVn.conj_mem _ v.2 x⁻¹⟩
        left_inv := fun v => Subtype.ext (by simp [mul_assoc])
        right_inv := fun v => Subtype.ext (by simp [mul_assoc]) }
    have hpow : ∀ n : ℕ, ∀ v : V, ((φ ^ n) v : X) = x ^ n * v * (x ^ n)⁻¹ := by
      intro n
      induction n with
      | zero => intro v; simp
      | succ n ih =>
        intro v
        rw [pow_succ', Equiv.Perm.mul_apply]
        show x * ((φ ^ n) v : X) * x⁻¹ = _
        rw [ih, pow_succ']
        group
    have hφr : φ ^ orderOf x = 1 := by
      ext v
      rw [hpow, pow_orderOf_eq_one]
      simp
    have hd := orderOf_dvd_of_pow_eq_one hφr
    rcases (Nat.dvd_prime hp).mp hd with h1 | h1
    · exfalso
      apply hc
      intro v hv
      have hφ1 : φ = 1 := orderOf_eq_one_iff.mp h1
      have h' := congrArg (fun f : Equiv.Perm V => (f ⟨v, hv⟩ : X)) hφ1
      change x * v * x⁻¹ = v at h'
      calc v * x = (x * v * x⁻¹) * x := by rw [h']
        _ = x * v := by group
    · have h24 := orderOf_dvd_natCard φ
      rw [h1, Nat.card_perm, hV] at h24
      rw [show Nat.factorial 4 = 2 ^ 3 * 3 from rfl] at h24
      rcases (Nat.Prime.dvd_mul hp).mp h24 with h | h
      · have := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp (hp.dvd_of_dvd_pow h)
        exact absurd (this ▸ ho) (by decide)
      · exact (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp h
  have hx3 : x ^ 3 = 1 := by rw [← hr3]; exact pow_orderOf_eq_one x
  have hX0 : Nat.card X ≠ 0 := Nat.card_pos.ne'
  have hfX : (Nat.card X).factorization 2 = 3 :=
    factorization_eq_of_dvd Nat.prime_two hX0 h8 h16
  -- `C = C_X(V)`
  set C := Subgroup.centralizer (V : Set X) with hCdef
  have hxC : x ∉ C := fun h => hc (fun v hv => Subgroup.mem_centralizer_iff.mp h v hv)
  have h3C : ¬ 3 ∣ Nat.card C := by
    intro h3
    obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card' (G := C) 3 h3
    obtain ⟨g, hg⟩ := Subgroup.exists_conj_of_card_prime (p := 3) (G := X) (by norm_num; exact h9)
      (P := Subgroup.zpowers (y : X)) (Q := Subgroup.zpowers x)
      (by rw [Nat.card_zpowers, Subgroup.orderOf_coe, hy]) (by rw [Nat.card_zpowers, hr3])
    apply hxC
    have hxm : x ∈ (Subgroup.zpowers (y : X)).map (MulAut.conj g).toMonoidHom :=
      hg ▸ Subgroup.mem_zpowers x
    obtain ⟨z, hz, hzx⟩ := hxm
    have hzC : z ∈ C := (Subgroup.zpowers_le.mpr y.2) hz
    rw [← hzx]
    exact (inferInstance : C.Normal).conj_mem z hzC g
  -- a Sylow `2`-subgroup of `X` lies in `C`
  obtain ⟨S2⟩ := (inferInstance : Nonempty (Sylow 2 X))
  have hS2 : Nat.card S2 = 8 := by rw [S2.card_eq_multiplicity, hfX]; norm_num
  have hVS : V ≤ S2 :=
    (IsPGroup.of_card (n := 2) (by rw [hV]; norm_num) : IsPGroup 2 V).le_sylow_of_normal S2
  have hSC : (S2 : Subgroup X) ≤ C := by
    intro s hs
    rw [Subgroup.mem_centralizer_iff]
    intro v hv
    exact Subgroup.mul_comm_of_forall_sq_eq_one (helem _ hS2) (hVS hv) hs
  have hC0 : Nat.card C ≠ 0 := Nat.card_pos.ne'
  have hfC : (Nat.card C).factorization 2 = 3 := by
    refine factorization_eq_of_dvd Nat.prime_two hC0 ?_ ?_
    · rw [show (2 : ℕ) ^ 3 = 8 from rfl, ← hS2]; exact Subgroup.card_dvd_of_le hSC
    · intro h; exact h16 (h.trans (Subgroup.card_subgroup_dvd_card C))
  -- `x` fixes a Sylow `2`-subgroup `E` of `C`
  let ψ : MulAut C := MulAut.conjNormal x
  have hψ3 : ψ ^ 3 = 1 := by
    show (MulAut.conjNormal x) ^ 3 = 1
    rw [← map_pow, hx3, map_one]
  have hPψ : IsPGroup 3 (Subgroup.zpowers ψ) := IsPGroup.zpowers_of_pow_eq_one ψ hψ3
  have hSyl : ¬ 3 ∣ Nat.card (Sylow 2 C) := by
    obtain ⟨E0⟩ := (inferInstance : Nonempty (Sylow 2 C))
    rw [Sylow.card_eq_index_normalizer E0]
    exact fun h => h3C (h.trans (Subgroup.index_dvd_card _))
  obtain ⟨E, hE⟩ := hPψ.nonempty_fixed_point_of_prime_not_dvd_card (Sylow 2 C) hSyl
  have hψE : ψ • E = E := MulAction.mem_fixedPoints.mp hE ⟨ψ, Subgroup.mem_zpowers ψ⟩
  set E' : Subgroup X := (E : Subgroup C).map C.subtype with hE'def
  have hE'c : Nat.card E' = 8 := by
    rw [hE'def, Subgroup.card_map_of_injective C.subtype_injective, E.card_eq_multiplicity, hfC]
    norm_num
  have hEe := helem E' hE'c
  have hxE : ∀ e ∈ E', x * e * x⁻¹ ∈ E' := by
    rintro _ ⟨e0, he0, rfl⟩
    have h1 : ψ • e0 ∈ ψ • (E : Subgroup C) := Subgroup.smul_mem_pointwise_smul e0 ψ _ he0
    rw [← Sylow.pointwise_smul_def, hψE] at h1
    exact ⟨_, h1, rfl⟩
  have hxinv : x⁻¹ = x * x :=
    inv_eq_of_mul_eq_one_right (by rw [← mul_assoc, ← pow_three']; exact hx3)
  have hxE' : ∀ e ∈ E', x⁻¹ * e * x⁻¹⁻¹ ∈ E' := by
    intro e he
    have := hxE _ (hxE e he)
    rw [hxinv]
    convert this using 1
    group
  -- `x` centralizes an involution of `E`
  let ψ' : MulAut E' :=
    { toFun := fun e => ⟨x * e * x⁻¹, hxE _ e.2⟩
      invFun := fun e => ⟨x⁻¹ * e * x⁻¹⁻¹, hxE' _ e.2⟩
      left_inv := fun e => Subtype.ext (by simp [mul_assoc])
      right_inv := fun e => Subtype.ext (by simp [mul_assoc])
      map_mul' := fun a b => Subtype.ext (by simp [mul_assoc]) }
  have hψ'3 : ψ' ^ 3 = 1 := by
    ext e
    show x * (x * (x * (e : X) * x⁻¹) * x⁻¹) * x⁻¹ = e
    have : x * (x * (x * (e : X) * x⁻¹) * x⁻¹) * x⁻¹ = x ^ 3 * e * (x ^ 3)⁻¹ := by
      rw [pow_three]; group
    rw [this, hx3]; group
  have hPψ' : IsPGroup 3 (Subgroup.zpowers ψ') := IsPGroup.zpowers_of_pow_eq_one ψ' hψ'3
  obtain ⟨e, he1, hefix⟩ := IsPGroup.exists_fixed_point_ne hPψ' (1 : E') (fun g => smul_one _)
    (by rw [hE'c]; decide)
  have hψ'e : ψ' e = e := hefix ⟨ψ', Subgroup.mem_zpowers ψ'⟩
  have hxe : x * (e : X) * x⁻¹ = e := congrArg Subtype.val hψ'e
  refine ⟨e, orderOf_eq_prime (hEe e e.2) (fun h => he1 (Subtype.ext h)), ?_⟩
  calc (e : X) * x = (x * e * x⁻¹) * x := by rw [hxe]
    _ = x * e := by group

end Four

theorem coNE_M3 [Finite G] (S : ReeStd G m) : CoNE S.M3 := by
  intro x hx hp ho
  have hVle : S.M3V ≤ S.M3 := S.nrm_M3V ▸ Subgroup.le_normalizer
  set V : Subgroup S.M3 := S.M3V.subgroupOf S.M3 with hVdef
  have hVn : V.Normal := ⟨fun v hv g => by
    rw [hVdef, Subgroup.mem_subgroupOf] at hv ⊢
    have hg : (g : G) ∈ Subgroup.normalizer S.M3V := by rw [S.nrm_M3V]; exact g.2
    simpa using (Subgroup.mem_normalizer_iff.mp hg v).mp hv⟩
  have hVc : Nat.card V = 4 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hVle).toEquiv, S.card_M3V]
  have hq8 := q_mod_eight m
  have hq3 := q_mod_three m
  have hc := S.card_M3
  have helem : ∀ E : Subgroup S.M3, Nat.card E = 8 → ∀ e ∈ E, e ^ 2 = 1 := by
    intro E hE e he
    have := S.syl2_elem (E.map S.M3.subtype)
      (by rw [Subgroup.card_map_of_injective S.M3.subtype_injective, hE]) e ⟨e, he, rfl⟩
    exact Subtype.ext (by simpa using this)
  obtain ⟨t, ht2, htc⟩ := exists_comm_inv_of_four V hVc (by rw [hc]; omega) (by rw [hc]; omega)
    (by rw [hc]; omega) helem ⟨x, hx⟩ (by rwa [Subgroup.orderOf_mk])
    (by rwa [Subgroup.orderOf_mk])
  exact even_inf_nrm_of_comm t.2 (by rw [Subgroup.orderOf_coe, ht2]) (congrArg Subtype.val htc)

end CDCompact.ReeRep
