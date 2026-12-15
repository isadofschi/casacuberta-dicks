/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.LieType.SuzukiSubgroups.Main
import CFSG.LieType.SuzukiSubgroups.Torus
import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorSuzukiCommutant
import CFSG.VendorCompat.Sz.CardIsSz
import CFSG.VendorCompat.Sz.PointAction
import CDCompact.FiniteSimpleGroups.Suzuki.Points

/-!
# `Sz(q)`: the anisotropic tori

`G` is any finite group with `IsSz f G` (Axiom's recognition predicate: `G ≅ Sz(2^f)`), acting by
conjugation on the ovoid `Sylow 2 G` (`q² + 1` points, `q = 2^f`). Everything here is abstract
(no matrices): the inputs are the vendored Axiom facts `SuzukiTorusData` (`torusData`),
`|G| = q²(q²+1)(q-1)`, `|N(P)| = q²(q-1)`, involution centralizers are `2`-groups, and, for
`x ≠ 1` with `ord x ∣ q² + 1` (through `Sz a ≃* SuzukiMatrixGroup a`), `C(x)` is cyclic of odd
order with `|N(C(x)) : C(x)| ∣ 4` (`centralizer_facts`).

Main results (namespace `CDCompact.Suzuki.Ovoid`; `IsFPF g`: `g` fixes no point;
`IsAniso A`: `A = C(g)` for a fixed-point-free `g`):
* element classification: `card_fix_eq_two_of_prime`, `twoPow_or_odd` (no elements of mixed
  order), `fpf_odd`, `fpf_pow`, `fpf_iff` (`g` is fixed-point-free iff `g ≠ 1`, `ord g ∣ q²+1`);
* `two_mul_card_fpf`: **`2·#{fixed-point-free elements} = q³(q-1)²`** (double counting
  `Σ|Fix g|` and `Σ|Fix g|²`);
* anisotropic tori: `IsAniso.eq_centralizer` (`C(a) = A` for `1 ≠ a ∈ A`), `IsAniso.eq_of_mem`
  (TI), `IsAniso.conj`, `IsAniso.coprime` (Hall divisor of `q²+1`), the generic count
  `card_cov_mul` (`|⋃ (A^x)^#|·|N(A)| = |G|(|A|-1)` for TI subgroups, also relative to a
  subgroup `K`);
* **`aniso_classes`**: exactly two classes of anisotropic tori, of orders `q + r + 1` and
  `q - r + 1` (`r = 2^(n+1)`, `f = 2n+1`), from `aniso_classes_aux` (`a₁a₂ = q²+1`,
  `a₁ + a₂ = 2q+2`); `IsAniso.conj_of_card_eq`, `coprime_plus_minus`;
* `M = N(A)`: `IsAniso.card_normalizer_eq` (`|M| = 4|A|`), `IsAniso.relIndex_eq_four`,
  `IsAniso.isSolvable_normalizer`, `IsAniso.mem_of_commute` (Frobenius action),
  `IsAniso.card_le_four` (`2`-subgroups of `M` have order `≤ 4`), `IsAniso.exists_orderOf_four`
  (a subgroup of order `4` of `M` is cyclic), `IsAniso.exists_orderOf_four_mem`,
  `IsAniso.exists_inverting` (an involution of `M` inverts `A`; `inverts_of_fixedPointFree`).

Conjugation is `conjugateBy g H = g H g⁻¹` (`Subgroup.conjugateBy`).
-/

open Subgroup (conjugateBy)
open Subgroup MulAction
set_option linter.unusedSectionVars false

namespace CDCompact.Suzuki.Ovoid

variable {G : Type} [Group G] [Finite G] {f : ℕ}

section Generic

theorem eq_or_eq_of_card_le_two {α : Type*} [Finite α] {p : α → Prop}
    (h2 : Nat.card {x // p x} ≤ 2) {a b c : α} (ha : p a) (hb : p b) (hc : p c) :
    a = b ∨ a = c ∨ b = c := by
  classical
  by_contra h
  push Not at h
  have : Fintype {x // p x} := Fintype.ofFinite _
  have hlt : 2 < Nat.card {x // p x} := by
    rw [Nat.card_eq_fintype_card, Fintype.two_lt_card_iff]
    exact ⟨⟨a, ha⟩, ⟨b, hb⟩, ⟨c, hc⟩, fun e => h.1 (congrArg Subtype.val e),
      fun e => h.2.1 (congrArg Subtype.val e), fun e => h.2.2 (congrArg Subtype.val e)⟩
  omega

variable {X : Type} [MulAction G X]

theorem smul_mem_fix_of_commute {g a : G} (hc : Commute g a) {P : X} (hP : a • P = P) :
    a • (g • P) = g • P := by
  rw [smul_smul, ← hc.eq, mul_smul, hP]

theorem sq_smul_eq_of_commute [Finite X] {g a : G} (hc : Commute g a) {P : X}
    (hP : a • P = P) (h2 : Nat.card {Q : X // a • Q = Q} ≤ 2) : (g ^ 2) • P = P := by
  have h1 := smul_mem_fix_of_commute hc hP
  have h2' : a • ((g ^ 2) • P) = (g ^ 2) • P := smul_mem_fix_of_commute (hc.pow_left 2) hP
  rcases eq_or_eq_of_card_le_two (p := fun Q : X => a • Q = Q) h2 hP h1 h2' with h | h | h
  · rw [pow_two, mul_smul, ← h, ← h]
  · exact h.symm
  · rw [pow_two, mul_smul] at h ⊢
    have := smul_left_cancel g h
    rw [← this, ← this]

theorem smul_eq_of_sq_smul_eq {g : G} (hg : Odd (orderOf g)) {P : X} (h : (g ^ 2) • P = P) :
    g • P = P := by
  obtain ⟨k, hk⟩ := hg
  have hmem : g ^ 2 ∈ stabilizer G P := h
  have : (g ^ 2) ^ (k + 1) ∈ stabilizer G P := pow_mem hmem _
  have hg' : (g ^ 2) ^ (k + 1) = g := by
    rw [← pow_mul, show 2 * (k + 1) = orderOf g + 1 by omega, pow_succ, pow_orderOf_eq_one,
      one_mul]
  rw [hg'] at this
  exact this

theorem fix_of_commute [Finite X] {g h : G} (hc : Commute g h) {P : X} (hgP : g • P = P)
    (hhP : h • P = P) (h2 : Nat.card {Q : X // h • Q = Q} ≤ 2) {Q : X} (hQ : h • Q = Q) :
    g • Q = Q := by
  have h1 := smul_mem_fix_of_commute hc hQ
  rcases eq_or_eq_of_card_le_two (p := fun Q : X => h • Q = Q) h2 hhP hQ h1 with e | e | e
  · rw [← e]; exact hgP
  · rw [← hgP] at e
    have := smul_left_cancel g e
    rw [← this]; exact hgP
  · exact e.symm

theorem card_fix_modEq [Finite X] {g : G} {p : ℕ} [Fact p.Prime] (hg : orderOf g = p) :
    Nat.card X ≡ Nat.card {P : X // g • P = P} [MOD p] := by
  have hpg : IsPGroup p (zpowers g) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hg, pow_one])
  have h := hpg.card_modEq_card_fixedPoints X
  have he : Nat.card (fixedPoints (zpowers g) X) = Nat.card {P : X // g • P = P} := by
    refine Nat.card_congr (Equiv.subtypeEquivRight fun P => ⟨fun hP => hP ⟨g, mem_zpowers g⟩, ?_⟩)
    rintro hP ⟨k, hk⟩
    exact ((zpowers_le).mpr hP : zpowers g ≤ stabilizer G P) hk
  rwa [he] at h

end Generic

section Sz

/-- `g` fixes no point of the ovoid `Sylow 2 G`. -/
def IsFPF (g : G) : Prop := ∀ P : Sylow 2 G, g • P ≠ P

theorem torusData (hG : CFSG.Quasithin.IsSz f G) :
    CFSG.GroupTheory.SuzukiTorusData G (2 ^ f) :=
  CFSG.LocalAnalysis.UniquenessCase.UC22.szPointActionFacts_holds G f
    (CFSG.GH74.Filter.lieModel_of_suzuki hG)

theorem odd_three_le (hG : CFSG.Quasithin.IsSz f G) : Odd f ∧ 3 ≤ f :=
  CFSG.LocalAnalysis.WeakClosure81.SevenK.odd_and_three_le_of_isSz hG

theorem eight_le_q (hG : CFSG.Quasithin.IsSz f G) : 8 ≤ 2 ^ f := by
  have := (odd_three_le hG).2
  calc 8 = 2 ^ 3 := by norm_num
    _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) this

theorem card_eq (hG : CFSG.Quasithin.IsSz f G) :
    Nat.card G = ((2 ^ f) ^ 2 + 1) * (2 ^ f) ^ 2 * (2 ^ f - 1) :=
  CFSG.Quasithin.card_of_isSz hG

theorem card_sylow (hG : CFSG.Quasithin.IsSz f G) : Nat.card (Sylow 2 G) = (2 ^ f) ^ 2 + 1 :=
  (torusData hG).card_points

theorem not_two_dvd_q2 (hG : CFSG.Quasithin.IsSz f G) : ¬ 2 ∣ (2 ^ f) ^ 2 + 1 := by
  have h8 := eight_le_q hG
  have : 2 ∣ (2 ^ f) ^ 2 := dvd_pow (dvd_pow_self 2 (by have := (odd_three_le hG).2; omega)) (by norm_num)
  omega

theorem not_two_dvd_q1 (hG : CFSG.Quasithin.IsSz f G) : ¬ 2 ∣ 2 ^ f - 1 := by
  have h8 := eight_le_q hG
  have : 2 ∣ 2 ^ f := dvd_pow_self 2 (by have := (odd_three_le hG).2; omega)
  omega

theorem prime_dvd_cases (hG : CFSG.Quasithin.IsSz f G) {p : ℕ} (hp : p.Prime)
    (h : p ∣ Nat.card G) (h2 : p ≠ 2) : p ∣ (2 ^ f) ^ 2 + 1 ∨ p ∣ 2 ^ f - 1 := by
  rw [card_eq hG] at h
  rcases (Nat.Prime.dvd_mul hp).mp h with h | h
  · rcases (Nat.Prime.dvd_mul hp).mp h with h | h
    · exact Or.inl h
    · rw [← pow_mul] at h
      exact absurd ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp
        (hp.dvd_of_dvd_pow h)) h2
  · exact Or.inr h

theorem fpf_of_prime (hG : CFSG.Quasithin.IsSz f G) {g : G} {p : ℕ} (hp : p.Prime)
    (hg : orderOf g = p) (hpq : p ∣ (2 ^ f) ^ 2 + 1) : IsFPF g := by
  have := Fact.mk hp
  intro P hP
  have hne : g ≠ 1 := by
    rintro rfl
    rw [orderOf_one] at hg
    exact hp.one_lt.ne hg
  have h2 := (torusData hG).fixes_le_two g hne
  have hpos : 0 < Nat.card {Q : Sylow 2 G // g • Q = Q} :=
    have : Nonempty {Q : Sylow 2 G // g • Q = Q} := ⟨⟨P, hP⟩⟩; Nat.card_pos
  have hmod := card_fix_modEq (X := Sylow 2 G) hg
  rw [card_sylow hG] at hmod
  have hdvd : p ∣ Nat.card {Q : Sylow 2 G // g • Q = Q} := by
    have h0 : ((2 ^ f) ^ 2 + 1) % p = 0 := Nat.mod_eq_zero_of_dvd hpq
    unfold Nat.ModEq at hmod
    exact Nat.dvd_of_mod_eq_zero (by omega)
  have hle := Nat.le_of_dvd hpos hdvd
  have hp2 : p = 2 := by have := hp.two_le; omega
  exact not_two_dvd_q2 hG (hp2 ▸ hpq)

theorem card_fix_eq_two_of_prime (hG : CFSG.Quasithin.IsSz f G) {g : G} {p : ℕ}
    (hp : p.Prime) (hg : orderOf g = p) (hpq : p ∣ 2 ^ f - 1) :
    Nat.card {P : Sylow 2 G // g • P = P} = 2 := by
  have := Fact.mk hp
  have hne : g ≠ 1 := by
    rintro rfl
    rw [orderOf_one] at hg
    exact hp.one_lt.ne hg
  have h2 := (torusData hG).fixes_le_two g hne
  have hmod := card_fix_modEq (X := Sylow 2 G) hg
  rw [card_sylow hG] at hmod
  have hp3 : 3 ≤ p := by
    have := hp.two_le
    rcases Nat.lt_or_ge p 3 with h | h
    · have : p = 2 := by omega
      exact absurd (this ▸ hpq) (not_two_dvd_q1 hG)
    · exact h
  obtain ⟨k, hk⟩ := hpq
  have h8 := eight_le_q hG
  have hq : 2 ^ f = p * k + 1 := by omega
  have h2mod : ((2 ^ f) ^ 2 + 1) % p = 2 := by
    rw [hq, show (p * k + 1) ^ 2 + 1 = 2 + p * (p * k * k + 2 * k) by ring,
      Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
  have hc : Nat.card {P : Sylow 2 G // g • P = P} % p = Nat.card {P : Sylow 2 G // g • P = P} :=
    Nat.mod_eq_of_lt (by omega)
  unfold Nat.ModEq at hmod
  omega

theorem twoPow_or_odd (hG : CFSG.Quasithin.IsSz f G) (g : G) :
    (∃ k, orderOf g = 2 ^ k) ∨ Odd (orderOf g) := by
  by_cases h : Odd (orderOf g)
  · exact Or.inr h
  left
  obtain ⟨m, hm⟩ := Nat.not_odd_iff_even.mp h
  have hpos := orderOf_pos g
  have hm0 : m ≠ 0 := by omega
  have ht : orderOf (g ^ m) = 2 := by
    rw [orderOf_pow_of_dvd hm0 ⟨2, by omega⟩, hm, ← two_mul, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hm0)]
  have hC := CFSG.LieType.SuzukiSubgroups.isPGroup_centralizer_of_isSz hG ht
  have hmem : g ∈ centralizer ({g ^ m} : Set G) := by
    rw [mem_centralizer_iff]
    rintro _ rfl
    exact (Commute.self_pow g m).eq.symm
  obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp hC) ⟨g, hmem⟩
  exact ⟨k, by rw [← hk, Subgroup.orderOf_mk]⟩

theorem fpf_odd (hG : CFSG.Quasithin.IsSz f G) {g : G} (hg : IsFPF g) : Odd (orderOf g) := by
  rcases twoPow_or_odd hG g with ⟨k, hk⟩ | h
  · exfalso
    have : IsPGroup 2 (zpowers g) := IsPGroup.of_card (by rw [Nat.card_zpowers, hk])
    obtain ⟨Q, hQ⟩ := IsPGroup.exists_le_sylow this
    exact hg Q (Sylow.smul_eq_iff_mem_normalizer.mpr (le_normalizer (hQ (mem_zpowers g))))
  · exact h

theorem fpf_pow (hG : CFSG.Quasithin.IsSz f G) {g : G} (hg : IsFPF g) {k : ℕ}
    (hk : g ^ k ≠ 1) : IsFPF (g ^ k) := by
  intro P hP
  have h2 := (torusData hG).fixes_le_two (g ^ k) hk
  exact hg P (smul_eq_of_sq_smul_eq (fpf_odd hG hg)
    (sq_smul_eq_of_commute (Commute.self_pow g k) hP h2))

theorem orderOf_pow_div {g : G} {k : ℕ} (hk : k ∣ orderOf g) :
    orderOf (g ^ (orderOf g / k)) = k := by
  have hpos := orderOf_pos g
  have hk0 : k ≠ 0 := by rintro rfl; rw [zero_dvd_iff] at hk; omega
  rw [orderOf_pow_of_dvd (Nat.div_pos (Nat.le_of_dvd hpos hk) (Nat.pos_of_ne_zero hk0)).ne'
    (Nat.div_dvd_of_dvd hk), Nat.div_div_self hk hpos.ne']

theorem fpf_orderOf_dvd (hG : CFSG.Quasithin.IsSz f G) {g : G} (hg : IsFPF g) :
    orderOf g ∣ (2 ^ f) ^ 2 + 1 := by
  have hdvd : orderOf g ∣ ((2 ^ f) ^ 2 + 1) * ((2 ^ f) ^ 2 * (2 ^ f - 1)) := by
    rw [← mul_assoc, ← card_eq hG]; exact orderOf_dvd_natCard g
  refine Nat.Coprime.dvd_of_dvd_mul_right (Nat.coprime_of_dvd fun k hk hkg hkq => ?_) hdvd
  have hodd := fpf_odd hG hg
  have hk2 : k ≠ 2 := by
    rintro rfl
    exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr hkg)
  rcases (Nat.Prime.dvd_mul hk).mp hkq with h | h
  · rw [← pow_mul] at h
    exact hk2 ((Nat.prime_dvd_prime_iff_eq hk Nat.prime_two).mp (hk.dvd_of_dvd_pow h))
  · have hord := orderOf_pow_div hkg
    have hne : g ^ (orderOf g / k) ≠ 1 := by
      intro h1; rw [h1, orderOf_one] at hord; exact hk.one_lt.ne hord
    have hc := card_fix_eq_two_of_prime hG hk hord h
    obtain ⟨⟨P, hP⟩⟩ := (Nat.card_pos_iff.mp (by omega : 0 < Nat.card {P : Sylow 2 G //
      g ^ (orderOf g / k) • P = P})).1
    exact fpf_pow hG hg hne P hP

theorem fpf_of_prime_dvd (hG : CFSG.Quasithin.IsSz f G) {g : G} {p : ℕ} (hp : p.Prime)
    (hpg : p ∣ orderOf g) (hpq : p ∣ (2 ^ f) ^ 2 + 1) : IsFPF g := by
  intro P hP
  have hh := fpf_of_prime hG hp (orderOf_pow_div hpg) hpq
  have : g ∈ stabilizer G P := hP
  exact hh P (pow_mem this _)

theorem fpf_iff (hG : CFSG.Quasithin.IsSz f G) {g : G} :
    IsFPF g ↔ g ≠ 1 ∧ orderOf g ∣ (2 ^ f) ^ 2 + 1 := by
  constructor
  · intro hg
    refine ⟨?_, fpf_orderOf_dvd hG hg⟩
    rintro rfl
    obtain ⟨P⟩ := (inferInstance : Nonempty (Sylow 2 G))
    exact hg P (one_smul _ _)
  · rintro ⟨h1, hd⟩
    have : orderOf g ≠ 1 := fun h => h1 (orderOf_eq_one_iff.mp h)
    exact fpf_of_prime_dvd hG (Nat.minFac_prime this) (Nat.minFac_dvd _)
      ((Nat.minFac_dvd _).trans hd)


/-! ### Centralizers of fixed-point-free elements -/

theorem mem_centralizer_singleton {g x : G} : x ∈ centralizer ({g} : Set G) ↔ g * x = x * g := by
  rw [mem_centralizer_iff]
  exact ⟨fun h => h g rfl, fun h _ hy => (Set.mem_singleton_iff.mp hy) ▸ h⟩

theorem map_centralizer_singleton {H : Type*} [Group H] (e : G ≃* H) (x : G) :
    (centralizer ({x} : Set G)).map e.toMonoidHom = centralizer ({e x} : Set H) := by
  ext y
  rw [mem_map, mem_centralizer_iff]
  constructor
  · rintro ⟨z, hz, rfl⟩ _ hh
    rw [Set.mem_singleton_iff.mp hh]
    have := mem_centralizer_singleton.mp hz
    change e x * e z = e z * e x
    rw [← map_mul, ← map_mul, this]
  · intro hy
    refine ⟨e.symm y, mem_centralizer_singleton.mpr ?_, by simp⟩
    have := hy (e x) rfl
    apply e.injective
    rw [map_mul, map_mul, MulEquiv.apply_symm_apply, this]

theorem commute_of_isCyclic {H : Subgroup G} [IsCyclic H] {x y : G} (hx : x ∈ H) (hy : y ∈ H) :
    x * y = y * x := by
  obtain ⟨c, hc⟩ := IsCyclic.exists_generator (α := H)
  obtain ⟨i, hi⟩ := hc ⟨x, hx⟩
  obtain ⟨j, hj⟩ := hc ⟨y, hy⟩
  have hx' : x = (c : G) ^ i := by have := congrArg Subtype.val hi; simpa using this.symm
  have hy' : y = (c : G) ^ j := by have := congrArg Subtype.val hj; simpa using this.symm
  rw [hx', hy', ← zpow_add, ← zpow_add, add_comm]


theorem centralizer_facts (hG : CFSG.Quasithin.IsSz f G) {g : G} (hg : IsFPF g) :
    IsCyclic (centralizer ({g} : Set G)) ∧ Odd (Nat.card (centralizer ({g} : Set G))) ∧
      (centralizer ({g} : Set G)).relIndex (normalizer (centralizer ({g} : Set G) : Set G)) ∣ 4 := by
  obtain ⟨hne, hdiv⟩ := (fpf_iff hG).mp hg
  obtain ⟨a, ha, rfl, ⟨e₀⟩⟩ := CFSG.LieType.SuzukiSubgroups.exists_mulEquiv_sz hG
  let e := e₀.trans (CFSG.SignalizerFunctorTheorem.McBride.SzModel.szEquiv a)
  have hx : e g ≠ 1 := by
    intro h; apply hne; apply e.injective; rw [h, map_one]
  have hxd : orderOf (e g) ∣ (2 ^ (2 * a + 1)) ^ 2 + 1 := by rwa [MulEquiv.orderOf_eq]
  obtain ⟨hcyc, hodd⟩ :=
    CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator.suzuki_degree_divisor_centralizer_cyclic_odd
      a ha (e g) hx hxd
  have hidx :=
    CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator.suzuki_degree_divisor_full_normalizer_index_dvd_four
      a ha (e g) hx hxd
  have hmap := map_centralizer_singleton e g
  let φ : centralizer ({g} : Set G) ≃* centralizer ({e g} : Set _) :=
    ((centralizer ({g} : Set G)).equivMapOfInjective e.toMonoidHom e.injective).trans
      (MulEquiv.subgroupCongr hmap)
  refine ⟨?_, ?_, ?_⟩
  · exact isCyclic_of_surjective φ.symm.toMonoidHom φ.symm.surjective
  · rwa [Nat.card_congr φ.toEquiv]
  · rw [← relIndex_map_map_of_injective (f := e.toMonoidHom) _ _ e.injective,
      map_equiv_normalizer_eq, hmap]
    exact hidx

/-! ### Anisotropic tori -/

/-- An *anisotropic torus*: the centralizer of a fixed-point-free element. -/
def IsAniso (A : Subgroup G) : Prop := ∃ g : G, IsFPF g ∧ A = centralizer ({g} : Set G)

theorem not_three_dvd_q2 (f : ℕ) : ¬ 3 ∣ (2 ^ f) ^ 2 + 1 := by
  rw [← pow_mul, mul_comm, pow_mul]
  norm_num [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, Nat.pow_mod]

theorem IsAniso.fpf (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) {a : G}
    (ha : a ∈ A) (h1 : a ≠ 1) : IsFPF a := by
  obtain ⟨g, hg, rfl⟩ := hA
  intro P hP
  have h2 := (torusData hG).fixes_le_two a h1
  have hc : Commute g a := mem_centralizer_singleton.mp ha
  exact hg P (smul_eq_of_sq_smul_eq (fpf_odd hG hg) (sq_smul_eq_of_commute hc hP h2))

theorem IsAniso.isCyclic (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) :
    IsCyclic A := by
  obtain ⟨g, hg, rfl⟩ := hA
  exact (centralizer_facts hG hg).1

theorem IsAniso.eq_centralizer (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A)
    {a : G} (ha : a ∈ A) (h1 : a ≠ 1) : A = centralizer ({a} : Set G) := by
  have haf := hA.fpf hG ha h1
  have hcA := hA.isCyclic hG
  obtain ⟨g, hg, rfl⟩ := hA
  have hcyc := (centralizer_facts hG haf).1
  have hga : g ∈ centralizer ({a} : Set G) :=
    mem_centralizer_singleton.mpr (mem_centralizer_singleton.mp ha).symm
  ext y
  constructor
  · intro hy
    exact mem_centralizer_singleton.mpr (commute_of_isCyclic ha hy)
  · intro hy
    exact mem_centralizer_singleton.mpr (commute_of_isCyclic hga hy)

theorem IsAniso.eq_of_mem (hG : CFSG.Quasithin.IsSz f G) {A A' : Subgroup G} (hA : IsAniso A)
    (hA' : IsAniso A') {a : G} (ha : a ∈ A) (ha' : a ∈ A') (h1 : a ≠ 1) : A = A' := by
  rw [hA.eq_centralizer hG ha h1, hA'.eq_centralizer hG ha' h1]

theorem isAniso_centralizer {g : G} (hg : IsFPF g) : IsAniso (centralizer ({g} : Set G)) :=
  ⟨g, hg, rfl⟩

theorem IsFPF.conj {g : G} (hg : IsFPF g) (x : G) : IsFPF (x * g * x⁻¹) := by
  intro P hP
  apply hg (x⁻¹ • P)
  have : g * x⁻¹ = x⁻¹ * (x * g * x⁻¹) := by group
  rw [smul_smul, this, mul_smul, hP]

theorem IsAniso.conj {A : Subgroup G} (hA : IsAniso A) (x : G) :
    IsAniso (A.map (MulAut.conj x).toMonoidHom) := by
  obtain ⟨g, hg, rfl⟩ := hA
  refine ⟨x * g * x⁻¹, hg.conj x, ?_⟩
  rw [map_centralizer_singleton (MulAut.conj x) g]
  rfl

theorem IsAniso.ne_bot {A : Subgroup G} (hA : IsAniso A) : A ≠ ⊥ := by
  obtain ⟨g, hg, rfl⟩ := hA
  intro h
  have : g ∈ centralizer ({g} : Set G) := mem_centralizer_singleton.mpr rfl
  rw [h, mem_bot] at this
  obtain ⟨P⟩ := (inferInstance : Nonempty (Sylow 2 G))
  exact hg P (by rw [this, one_smul])

theorem IsAniso.odd_card (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) :
    Odd (Nat.card A) := by
  obtain ⟨g, hg, rfl⟩ := hA
  exact (centralizer_facts hG hg).2.1

theorem IsAniso.relIndex_dvd (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) :
    A.relIndex (normalizer (A : Set G)) ∣ 4 := by
  obtain ⟨g, hg, rfl⟩ := hA
  exact (centralizer_facts hG hg).2.2

theorem IsAniso.card_dvd (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) :
    Nat.card A ∣ (2 ^ f) ^ 2 + 1 := by
  have := hA.isCyclic hG
  obtain ⟨c, hc⟩ := IsCyclic.exists_ofOrder_eq_natCard (α := A)
  have hne : (c : G) ≠ 1 := by
    intro h
    have hc1 : c = 1 := Subtype.ext h
    rw [hc1, orderOf_one] at hc
    have : A = ⊥ := (Subgroup.card_eq_one).mp hc.symm
    exact hA.ne_bot this
  rw [← hc, ← Subgroup.orderOf_coe]
  exact fpf_orderOf_dvd hG (hA.fpf hG c.2 hne)

theorem IsAniso.five_le_card (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) :
    5 ≤ Nat.card A := by
  have hodd := hA.odd_card hG
  have hd := hA.card_dvd hG
  have h1 : Nat.card A ≠ 1 := fun h => hA.ne_bot ((Subgroup.card_eq_one).mp h)
  have h3 : Nat.card A ≠ 3 := fun h => not_three_dvd_q2 f (h ▸ hd)
  have hpos : 0 < Nat.card A := Nat.card_pos
  obtain ⟨k, hk⟩ := hodd
  omega


/-! ### Counting conjugates of TI subgroups -/

/-- Nonidentity elements of `Y ⊓ K`, conjugated by elements of `K`. -/
def cov (K Y : Subgroup G) : Set G :=
  {y | ∃ x ∈ K, ∃ a ∈ Y, a ∈ K ∧ a ≠ 1 ∧ y = x * a * x⁻¹}

theorem card_ne_one_sub (H : Subgroup G) : Nat.card {a : H // a ≠ 1} = Nat.card H - 1 := by
  classical
  have : Fintype H := Fintype.ofFinite _
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_subtype_compl,
    Fintype.card_subtype_eq]

theorem card_cov_mul (K Y : Subgroup G)
    (hTI : ∀ a ∈ Y, a ∈ K → a ≠ 1 → ∀ x ∈ K, x * a * x⁻¹ ∈ Y → x ∈ normalizer (Y : Set G)) :
    Nat.card (cov K Y) * Nat.card ↥(K ⊓ normalizer (Y : Set G)) =
      Nat.card K * (Nat.card ↥(Y ⊓ K) - 1) := by
  classical
  let α := K × {a : ↥(Y ⊓ K) // a ≠ 1}
  have hα : Nat.card α = Nat.card K * (Nat.card ↥(Y ⊓ K) - 1) := by
    rw [Nat.card_prod, card_ne_one_sub]
  let φ : α → cov K Y := fun p => ⟨(p.1 : G) * p.2.1 * (p.1 : G)⁻¹, p.1, p.1.2, p.2.1,
    (mem_inf.mp p.2.1.2).1, (mem_inf.mp p.2.1.2).2, fun h => p.2.2 (Subtype.ext h), rfl⟩
  have hfib : ∀ y : cov K Y, Nat.card {p : α // φ p = y} =
      Nat.card ↥(K ⊓ normalizer (Y : Set G)) := by
    rintro ⟨y, x₀, hx₀, a₀, ha₀Y, ha₀K, ha₀1, rfl⟩
    set y₀ : cov K Y := ⟨x₀ * a₀ * x₀⁻¹, x₀, hx₀, a₀, ha₀Y, ha₀K, ha₀1, rfl⟩ with hy₀
    have key : ∀ p : α, φ p = y₀ →
        (x₀⁻¹ * p.1) * p.2.1 * (x₀⁻¹ * p.1)⁻¹ = a₀ := by
      intro p hp
      have h : (p.1 : G) * p.2.1 * (p.1 : G)⁻¹ = x₀ * a₀ * x₀⁻¹ := congrArg Subtype.val hp
      calc (x₀⁻¹ * p.1) * p.2.1 * (x₀⁻¹ * p.1)⁻¹
          = x₀⁻¹ * ((p.1 : G) * p.2.1 * (p.1 : G)⁻¹) * x₀ := by group
        _ = a₀ := by rw [h]; group
    have memN : ∀ p : {p : α // φ p = y₀}, x₀⁻¹ * (p.1.1 : G) ∈ K ⊓ normalizer (Y : Set G) := by
      intro p
      have hK : x₀⁻¹ * (p.1.1 : G) ∈ K := mul_mem (inv_mem hx₀) p.1.1.2
      refine mem_inf.mpr ⟨hK, hTI _ (mem_inf.mp p.1.2.1.2).1 (mem_inf.mp p.1.2.1.2).2 ?_ _ hK ?_⟩
      · intro h; exact p.1.2.2 (Subtype.ext h)
      · rw [key p.1 p.2]; exact ha₀Y
    have memA : ∀ n : ↥(K ⊓ normalizer (Y : Set G)), (n : G)⁻¹ * a₀ * n ∈ Y ⊓ K := by
      intro n
      have hnK := (mem_inf.mp n.2).1
      have hn' : (n : G)⁻¹ ∈ normalizer (Y : Set G) := inv_mem (mem_inf.mp n.2).2
      refine mem_inf.mpr ⟨?_, mul_mem (mul_mem (inv_mem hnK) ha₀K) hnK⟩
      have := (mem_normalizer_iff.mp hn' a₀).mp ha₀Y
      rwa [inv_inv] at this
    have ne1 : ∀ n : ↥(K ⊓ normalizer (Y : Set G)), (⟨_, memA n⟩ : ↥(Y ⊓ K)) ≠ 1 := by
      intro n h
      have h' : (n : G)⁻¹ * a₀ * n = 1 := congrArg Subtype.val h
      apply ha₀1
      have : a₀ = n * ((n : G)⁻¹ * a₀ * n) * (n : G)⁻¹ := by group
      rw [this, h']; group
    let ψ : ↥(K ⊓ normalizer (Y : Set G)) → α := fun n =>
      (⟨x₀ * n, mul_mem hx₀ (mem_inf.mp n.2).1⟩, ⟨⟨_, memA n⟩, ne1 n⟩)
    have hψ : ∀ n, φ (ψ n) = y₀ := by
      intro n
      apply Subtype.ext
      change x₀ * n * ((n : G)⁻¹ * a₀ * n) * (x₀ * n)⁻¹ = x₀ * a₀ * x₀⁻¹
      group
    refine Nat.card_congr
      { toFun := fun p => ⟨_, memN p⟩
        invFun := fun n => ⟨ψ n, hψ n⟩
        left_inv := ?_
        right_inv := ?_ }
    · rintro ⟨⟨⟨x, hx⟩, ⟨⟨a, ha⟩, ha1⟩⟩, hp⟩
      have hk := key _ hp
      simp only at hk
      apply Subtype.ext
      apply Prod.ext
      · apply Subtype.ext
        change x₀ * (x₀⁻¹ * x) = x
        group
      · apply Subtype.ext; apply Subtype.ext
        change (x₀⁻¹ * x)⁻¹ * a₀ * (x₀⁻¹ * x) = a
        rw [← hk]; group
    · rintro ⟨n, hn⟩
      apply Subtype.ext
      change x₀⁻¹ * (x₀ * n) = n
      group
  have : Fintype (cov K Y) := Fintype.ofFinite _
  rw [← hα, ← Nat.card_congr (Equiv.sigmaFiberEquiv φ), Nat.card_sigma]
  simp only [hfib, Finset.sum_const, Finset.card_univ, smul_eq_mul, Nat.card_eq_fintype_card]

/-! ### The number of fixed-point-free elements -/

theorem sum_card_fix_eq [Fintype G] {X : Type} [Fintype X] [MulAction G X] :
    ∑ g : G, Nat.card {x : X // g • x = x} = ∑ x : X, Nat.card (stabilizer G x) := by
  classical
  simp_rw [Nat.card_eq_fintype_card, Fintype.card_subtype, Finset.card_filter]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  rfl
theorem stabilizer_sylow_eq (P : Sylow 2 G) :
    stabilizer G P = normalizer ((P : Subgroup G) : Set G) := by
  ext g; exact Sylow.smul_eq_iff_mem_normalizer

theorem two_mul_card_fpf (hG : CFSG.Quasithin.IsSz f G) :
    2 * Nat.card {g : G // IsFPF g} = (2 ^ f) ^ 3 * (2 ^ f - 1) ^ 2 := by
  classical
  have : Fintype G := Fintype.ofFinite G
  have : Fintype (Sylow 2 G) := Fintype.ofFinite _
  have T := torusData hG
  have h8 := eight_le_q hG
  obtain ⟨m, hm⟩ : ∃ m, 2 ^ f = m + 1 := ⟨2 ^ f - 1, by omega⟩
  have hcardG := card_eq hG
  have hX : Fintype.card (Sylow 2 G) = (2 ^ f) ^ 2 + 1 := by
    rw [← Nat.card_eq_fintype_card]; exact card_sylow hG
  have hN : ∀ P : Sylow 2 G, Nat.card (stabilizer G P) = (2 ^ f) ^ 2 * (2 ^ f - 1) := by
    intro P
    rw [stabilizer_sylow_eq, CFSG.LieType.SuzukiSubgroups.card_normalizer_sylow_of_isSz hG P]
  let c : G → ℕ := fun g => Nat.card {P : Sylow 2 G // g • P = P}
  have hcard_c : ∀ g : G, Nat.card {P : Sylow 2 G // g • P = P} = c g := by
    intro g; rfl
  have hS1 : ∑ g : G, c g = Nat.card G := by
    change ∑ g : G, Nat.card {P : Sylow 2 G // g • P = P} = _
    rw [sum_card_fix_eq, Finset.sum_congr rfl (fun P _ => hN P), Finset.sum_const,
      Finset.card_univ, hX, hcardG, smul_eq_mul]; ring
  have hS2 : ∑ g : G, c g ^ 2 = 2 * Nat.card G := by
    have h1 : ∀ g : G, c g ^ 2 = Nat.card {x : Sylow 2 G × Sylow 2 G // g • x = x} := by
      intro g
      rw [sq, ← Nat.card_prod]
      symm
      exact Nat.card_congr
        { toFun := fun x => (⟨x.1.1, (Prod.ext_iff.mp x.2).1⟩, ⟨x.1.2, (Prod.ext_iff.mp x.2).2⟩)
          invFun := fun y => ⟨(y.1.1, y.2.1), Prod.ext y.1.2 y.2.2⟩
          left_inv := fun x => rfl
          right_inv := fun y => rfl }
    rw [Finset.sum_congr rfl (fun g _ => h1 g), sum_card_fix_eq, Fintype.sum_prod_type]
    have h2 : ∀ P P' : Sylow 2 G, Nat.card (stabilizer G (P, P')) =
        if P' = P then (2 ^ f) ^ 2 * (2 ^ f - 1) else 2 ^ f - 1 := by
      intro P P'
      split_ifs with h
      · subst h
        rw [← hN P']
        have : stabilizer G (P', P') = stabilizer G P' := by
          ext g
          rw [mem_stabilizer_iff, mem_stabilizer_iff, Prod.smul_mk, Prod.ext_iff, and_self]
        rw [this]
      · rw [← T.inf_normalizer_card P P' (Ne.symm h)]
        have : stabilizer G (P, P') =
            normalizer ((P : Subgroup G) : Set G) ⊓ normalizer ((P' : Subgroup G) : Set G) := by
          ext g
          rw [mem_stabilizer_iff, Prod.smul_mk, Prod.ext_iff, mem_inf,
            Sylow.smul_eq_iff_mem_normalizer, Sylow.smul_eq_iff_mem_normalizer]
          exact Iff.rfl
        rw [this]
    simp_rw [h2]
    have h3 : ∀ P : Sylow 2 G, (∑ P' : Sylow 2 G,
        if P' = P then (2 ^ f) ^ 2 * (2 ^ f - 1) else 2 ^ f - 1) =
        (2 ^ f) ^ 2 * (2 ^ f - 1) + (2 ^ f) ^ 2 * (2 ^ f - 1) := by
      intro P
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ P), ite_eq_left rfl,
        Finset.sum_congr rfl (fun P' hP' => ite_eq_right (Finset.ne_of_mem_erase hP')),
        Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ P), Finset.card_univ, hX,
        smul_eq_mul, Nat.add_sub_cancel]
    rw [Finset.sum_congr rfl (fun P _ => h3 P), Finset.sum_const, Finset.card_univ, hX, hcardG,
      smul_eq_mul]; ring
  -- termwise identity
  have hterm : ∀ g : G, ((c g : ℤ) ^ 2 - 3 * c g + 2) =
      (if g = 1 then ((2 ^ f) ^ 2 * ((2 ^ f) ^ 2 - 1) : ℤ) else 0) + (if IsFPF g then 2 else 0) := by
    intro g
    by_cases h1 : g = 1
    · subst h1
      have : c 1 = (2 ^ f) ^ 2 + 1 := by
        rw [← hcard_c, ← card_sylow hG]
        exact Nat.card_congr (Equiv.subtypeUnivEquiv (fun P => one_smul G P))
      have hnf : ¬ IsFPF (1 : G) := fun h => by
        obtain ⟨P⟩ := (inferInstance : Nonempty (Sylow 2 G))
        exact h P (one_smul _ _)
      rw [this, ite_eq_left rfl, ite_eq_right hnf]
      push_cast
      ring
    · rw [ite_eq_right h1, zero_add]
      have hle : c g ≤ 2 := hcard_c g ▸ T.fixes_le_two g h1
      by_cases hf : IsFPF g
      · have : c g = 0 := by
          rw [← hcard_c]
          have : IsEmpty {P : Sylow 2 G // g • P = P} := ⟨fun ⟨P, hP⟩ => hf P hP⟩
          exact Nat.card_of_isEmpty
        rw [ite_eq_left hf, this]
        norm_num
      · have : c g ≠ 0 := by
          rw [← hcard_c]
          intro h0
          apply hf
          intro P hP
          exact (Finite.card_eq_zero_iff.mp h0).false ⟨P, hP⟩
        rw [ite_eq_right hf]
        have : c g = 1 ∨ c g = 2 := by omega
        rcases this with h | h <;> rw [h] <;> norm_num
  have hL : ∑ g : G, ((c g : ℤ) ^ 2 - 3 * c g + 2) = (Nat.card G : ℤ) := by
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const,
      Finset.card_univ, ← Nat.card_eq_fintype_card]
    have hS1' : ∑ g : G, (c g : ℤ) = Nat.card G := by exact_mod_cast hS1
    have hS2' : ∑ g : G, (c g : ℤ) ^ 2 = 2 * Nat.card G := by exact_mod_cast hS2
    rw [hS1', hS2', nsmul_eq_mul]
    ring
  have hR : ∑ g : G, ((if g = 1 then ((2 ^ f) ^ 2 * ((2 ^ f) ^ 2 - 1) : ℤ) else 0) +
      (if IsFPF g then 2 else 0)) =
      (2 ^ f) ^ 2 * ((2 ^ f) ^ 2 - 1) + 2 * Nat.card {g : G // IsFPF g} := by
    rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ (1 : G), ite_eq_left (Finset.mem_univ _),
      ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, Nat.card_eq_fintype_card,
      Fintype.card_subtype]
    ring
  rw [Finset.sum_congr rfl (fun g _ => hterm g), hR, hcardG] at hL
  rw [hm] at hL ⊢
  simp only [Nat.add_sub_cancel] at hL ⊢
  push_cast at hL
  have hmz : (2 : ℤ) ^ f = m + 1 := by exact_mod_cast hm
  rw [hmz] at hL
  have hz : (2 * Nat.card {g : G // IsFPF g} : ℤ) = (m + 1) ^ 3 * m ^ 2 := by linear_combination hL
  exact_mod_cast hz


/-! ### Conjugation of subgroups -/


theorem mem_cnj {x z : G} {H : Subgroup G} : z ∈ conjugateBy x H ↔ x⁻¹ * z * x ∈ H := by
  constructor
  · rintro ⟨a, ha, rfl⟩
    simpa [mul_assoc] using ha
  · intro h
    exact ⟨x⁻¹ * z * x, h, by simp [mul_assoc]⟩

theorem cnj_mul (x y : G) (H : Subgroup G) : conjugateBy x (conjugateBy y H) = conjugateBy (x * y) H := by
  ext z; simp only [mem_cnj, mul_inv_rev, mul_assoc]

theorem cnj_one (H : Subgroup G) : conjugateBy 1 H = H := by
  ext z; simp

theorem card_cnj (x : G) (H : Subgroup G) : Nat.card (conjugateBy x H) = Nat.card H :=
  card_map_of_injective (MulAut.conj x).injective

theorem mem_normalizer_of_cnj_eq {x : G} {H : Subgroup G} (h : conjugateBy x H = H) :
    x ∈ normalizer (H : Set G) := by
  rw [mem_normalizer_iff]
  intro z
  constructor
  · intro hz
    rw [← h, mem_cnj]; simpa [mul_assoc] using hz
  · intro hz
    rw [← h, mem_cnj] at hz; simpa [mul_assoc] using hz

theorem cnj_eq_of_mem_normalizer {x : G} {H : Subgroup G} (h : x ∈ normalizer (H : Set G)) :
    conjugateBy x H = H := by
  have h' : x⁻¹ ∈ normalizer (H : Set G) := inv_mem h
  ext z
  rw [mem_cnj, mem_normalizer_iff] at *
  rw [h' z, inv_inv]

theorem centralizer_conj (x y : G) :
    centralizer ({x * y * x⁻¹} : Set G) = conjugateBy x (centralizer ({y} : Set G)) :=
  (map_centralizer_singleton (MulAut.conj x) y).symm

theorem IsAniso.mem_normalizer_of_conj_mem (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) {a : G} (ha : a ∈ A) (h1 : a ≠ 1) {x : G} (hx : x * a * x⁻¹ ∈ A) :
    x ∈ normalizer (A : Set G) := by
  apply mem_normalizer_of_cnj_eq
  have hmem : x * a * x⁻¹ ∈ conjugateBy x A := mem_cnj.mpr (by simpa [mul_assoc] using ha)
  have hne : x * a * x⁻¹ ≠ 1 := by
    intro h; apply h1
    have : a = x⁻¹ * (x * a * x⁻¹) * x := by group
    rw [this, h]; group
  exact (hA.conj x).eq_of_mem hG hA hmem hx hne

/-! ### The conjugates of an anisotropic torus -/

/-- The nonidentity elements of the conjugates of `A`. -/
abbrev covA (A : Subgroup G) : Set G := cov ⊤ A

theorem IsAniso.card_covA (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) :
    Nat.card (covA A) * Nat.card (normalizer (A : Set G)) = Nat.card G * (Nat.card A - 1) := by
  have h := card_cov_mul ⊤ A (fun a ha _ h1 x _ hx => hA.mem_normalizer_of_conj_mem hG ha h1 hx)
  rwa [top_inf_eq, inf_top_eq, Subgroup.card_top] at h

theorem IsAniso.mem_covA_iff (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A)
    {y : G} : y ∈ covA A ↔ IsFPF y ∧ ∃ x : G, centralizer ({y} : Set G) = conjugateBy x A := by
  constructor
  · rintro ⟨x, -, a, ha, -, h1, rfl⟩
    exact ⟨(hA.fpf hG ha h1).conj x, x, by rw [centralizer_conj, ← hA.eq_centralizer hG ha h1]⟩
  · rintro ⟨hy, x, hx⟩
    have hyy : y ∈ centralizer ({y} : Set G) := mem_centralizer_singleton.mpr rfl
    rw [hx, mem_cnj] at hyy
    have hy1 : y ≠ 1 := ((fpf_iff hG).mp hy).1
    refine ⟨x, mem_top x, x⁻¹ * y * x, hyy, mem_top _, ?_, by group⟩
    intro h; apply hy1
    have : y = x * (x⁻¹ * y * x) * x⁻¹ := by group
    rw [this, h]; group

theorem IsAniso.covA_cnj (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A)
    (x : G) : covA (conjugateBy x A) = covA A := by
  ext y
  rw [(hA.conj x).mem_covA_iff hG, hA.mem_covA_iff hG]
  constructor
  · rintro ⟨hy, z, hz⟩; exact ⟨hy, z * x, by rw [hz, cnj_mul]⟩
  · rintro ⟨hy, z, hz⟩; exact ⟨hy, z * x⁻¹, by rw [hz, cnj_mul, inv_mul_cancel_right]⟩

theorem IsAniso.disjoint_covA (hG : CFSG.Quasithin.IsSz f G) {A A' : Subgroup G}
    (hA : IsAniso A) (hA' : IsAniso A') (h : ¬ ∃ x : G, A' = conjugateBy x A) :
    Disjoint (covA A) (covA A') := by
  rw [Set.disjoint_left]
  intro y hy hy'
  obtain ⟨-, x, hx⟩ := (hA.mem_covA_iff hG).mp hy
  obtain ⟨-, x', hx'⟩ := (hA'.mem_covA_iff hG).mp hy'
  apply h
  refine ⟨x'⁻¹ * x, ?_⟩
  rw [← cnj_mul, ← hx, hx', cnj_mul, inv_mul_cancel, cnj_one]

theorem IsAniso.covA_subset (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) :
    covA A ⊆ {g : G | IsFPF g} := fun _ hy => ((hA.mem_covA_iff hG).mp hy).1

theorem mem_covA_centralizer (hG : CFSG.Quasithin.IsSz f G) {y : G} (hy : IsFPF y) :
    y ∈ covA (centralizer ({y} : Set G)) :=
  ((isAniso_centralizer hy).mem_covA_iff hG).mpr ⟨hy, 1, (cnj_one _).symm⟩

theorem card_normalizer_eq_relIndex_mul (A : Subgroup G) :
    Nat.card (normalizer (A : Set G)) = A.relIndex (normalizer (A : Set G)) * Nat.card A := by
  rw [← relIndex_mul_card A (normalizer (A : Set G)), inf_eq_left.mpr le_normalizer]

theorem IsAniso.five_mul_card_covA (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) : Nat.card G ≤ 5 * Nat.card (covA A) := by
  have h1 := hA.card_covA hG
  have h2 := card_normalizer_eq_relIndex_mul A
  have h5 := hA.five_le_card hG
  have he := Nat.le_of_dvd (by norm_num) (hA.relIndex_dvd hG)
  rw [h2] at h1
  have key : Nat.card (covA A) * (4 * Nat.card A) ≥ Nat.card G * (Nat.card A - 1) := by
    rw [← h1]; exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ he)
  generalize Nat.card A = a at key h5
  generalize Nat.card (covA A) = c at key ⊢
  generalize Nat.card G = N at key ⊢
  obtain ⟨b, rfl⟩ : ∃ b, a = b + 5 := ⟨a - 5, by omega⟩
  have hb : b + 5 - 1 = b + 4 := by omega
  rw [hb] at key
  nlinarith


/-! ### Hall property of the anisotropic tori -/

theorem mem_sylow_smul {p : ℕ} {P : Sylow p G} {x y : G} :
    y ∈ (x • P : Sylow p G) ↔ x⁻¹ * y * x ∈ P := by
  change y ∈ ((x • P : Sylow p G) : Subgroup G) ↔ x⁻¹ * y * x ∈ (P : Subgroup G)
  rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem]
  simp [MulAut.smul_def, mul_assoc]

/-- A Sylow `p`-subgroup meeting an anisotropic torus nontrivially lies in it. -/
theorem IsAniso.sylow_le (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A)
    {p : ℕ} [Fact p.Prime] (P : Sylow p G) {y : G} (hyA : y ∈ A) (hyP : y ∈ P) (hy1 : y ≠ 1) :
    (P : Subgroup G) ≤ A := by
  have : Nontrivial P := nontrivial_of_ne ⟨y, hyP⟩ 1 (fun h => hy1 (congrArg Subtype.val h))
  have hc := P.isPGroup.center_nontrivial
  obtain ⟨z, hz⟩ := exists_ne (1 : center P)
  have hz1 : ((z : P) : G) ≠ 1 := fun h => hz (Subtype.ext (Subtype.ext h))
  -- `p` divides `q² + 1`
  have hyf := hA.fpf hG hyA hy1
  obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp P.isPGroup) ⟨y, hyP⟩
  have hk0 : k ≠ 0 := by
    rintro rfl
    rw [pow_zero, orderOf_eq_one_iff] at hk
    exact hy1 (congrArg Subtype.val hk)
  have hpy : p ∣ orderOf y := by
    rw [← Subgroup.orderOf_mk y hyP, hk]; exact dvd_pow_self p hk0
  have hpq : p ∣ (2 ^ f) ^ 2 + 1 := hpy.trans (fpf_orderOf_dvd hG hyf)
  obtain ⟨j, hj⟩ := (IsPGroup.iff_orderOf.mp P.isPGroup) (z : P)
  have hj0 : j ≠ 0 := by
    rintro rfl
    rw [pow_zero, orderOf_eq_one_iff] at hj
    exact hz1 (by rw [hj]; rfl)
  have hpz : p ∣ orderOf ((z : P) : G) := by
    rw [Subgroup.orderOf_coe, hj]; exact dvd_pow_self p hj0
  have hzf := fpf_of_prime_dvd hG (Fact.out) hpz hpq
  have hPC : (P : Subgroup G) ≤ centralizer ({((z : P) : G)} : Set G) := by
    intro w hw
    rw [mem_centralizer_singleton]
    have := congrArg Subtype.val ((Subgroup.mem_center_iff.mp z.2) ⟨w, hw⟩)
    exact this.symm
  have hAeq := hA.eq_of_mem hG (isAniso_centralizer hzf) hyA (hPC hyP) hy1
  rw [hAeq]; exact hPC

theorem IsAniso.exists_sylow_le (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A)
    {p : ℕ} [Fact p.Prime] (hp : p ∣ Nat.card A) :
    ∃ y ∈ A, orderOf y = p ∧ ∀ P : Sylow p G, y ∈ P → (P : Subgroup G) ≤ A := by
  obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card' (G := A) p hp
  have hy1 : (y : G) ≠ 1 := by
    intro h
    have : y = 1 := Subtype.ext h
    rw [this, orderOf_one] at hy
    exact (Fact.out : p.Prime).one_lt.ne hy
  refine ⟨y, y.2, by rw [Subgroup.orderOf_coe, hy], fun P hP => hA.sylow_le hG P y.2 hP hy1⟩

theorem exists_sylow_mem (p : ℕ) [Fact p.Prime] {y : G} (hy : orderOf y = p) :
    ∃ P : Sylow p G, y ∈ P := by
  have : IsPGroup p (zpowers y) := IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hy, pow_one])
  obtain ⟨P, hP⟩ := this.exists_le_sylow
  exact ⟨P, hP (mem_zpowers y)⟩

/-- The order of an anisotropic torus is a Hall divisor of `q² + 1`. -/
theorem IsAniso.coprime (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) :
    Nat.Coprime (Nat.card A) (((2 ^ f) ^ 2 + 1) / Nat.card A) := by
  refine Nat.coprime_of_dvd fun k hk hkA hkb => ?_
  have := Fact.mk hk
  obtain ⟨y, hyA, hyo, hP⟩ := hA.exists_sylow_le hG hkA
  obtain ⟨P, hyP⟩ := exists_sylow_mem k hyo
  have hPA := hP P hyP
  have hPa : Nat.card P ∣ Nat.card A := Subgroup.card_dvd_of_le hPA
  obtain ⟨c, hc⟩ := hPa
  obtain ⟨b', hb'⟩ := hkb
  have hqa : (2 ^ f) ^ 2 + 1 = Nat.card A * (k * b') := by
    rw [← hb', Nat.mul_div_cancel' (hA.card_dvd hG)]
  have hcard : Nat.card G = Nat.card (P : Subgroup G) *
      (c * (k * b') * ((2 ^ f) ^ 2 * (2 ^ f - 1))) := by
    rw [card_eq hG, hqa, hc]; ring
  have hidx : (P : Subgroup G).index = c * (k * b') * ((2 ^ f) ^ 2 * (2 ^ f - 1)) := by
    have h := (P : Subgroup G).card_mul_index
    rw [hcard] at h
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h
  exact P.not_dvd_index (by rw [hidx]; exact ⟨c * b' * ((2 ^ f) ^ 2 * (2 ^ f - 1)), by ring⟩)

/-- Every prime divisor of `q² + 1` divides the order of some anisotropic torus. -/
theorem exists_aniso_dvd (hG : CFSG.Quasithin.IsSz f G) {k : ℕ} (hk : k.Prime)
    (hkq : k ∣ (2 ^ f) ^ 2 + 1) :
    ∃ y : G, IsFPF y ∧ k ∣ Nat.card (centralizer ({y} : Set G)) := by
  have := Fact.mk hk
  have hkG : k ∣ Nat.card G := by
    rw [card_eq hG, mul_assoc]; exact Dvd.dvd.mul_right hkq _
  obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card' k hkG
  refine ⟨y, fpf_of_prime hG hk hy hkq, ?_⟩
  have hyy : y ∈ centralizer ({y} : Set G) := mem_centralizer_singleton.mpr rfl
  rw [← hy, ← Subgroup.orderOf_mk y hyy]
  exact orderOf_dvd_natCard _

theorem exists_fpf (hG : CFSG.Quasithin.IsSz f G) : ∃ y : G, IsFPF y := by
  have h1 : (2 ^ f) ^ 2 + 1 ≠ 1 := by
    have : 0 < (2 ^ f) ^ 2 := by positivity
    omega
  obtain ⟨y, hy, -⟩ := exists_aniso_dvd hG (Nat.minFac_prime h1) (Nat.minFac_dvd _)
  exact ⟨y, hy⟩

theorem alg_one {q e : ℕ} (hq : 8 ≤ q) (he : e ∣ 4) (h : 2 * q = e * (q - 1)) : False := by
  have he4 : e ≤ 4 := Nat.le_of_dvd (by norm_num) he
  interval_cases e <;> omega

theorem alg_two {q a₁ a₂ e₁ e₂ : ℕ} (hq : 8 ≤ q) (h5₁ : 5 ≤ a₁) (h5₂ : 5 ≤ a₂)
    (hP : a₁ * a₂ = q ^ 2 + 1) (he₁ : e₁ ∣ 4) (he₂ : e₂ ∣ 4)
    (heq : 2 * e₂ * a₂ * (a₁ - 1) + 2 * e₁ * a₁ * (a₂ - 1) = e₁ * e₂ * (q * (q - 1))) :
    e₁ = 4 ∧ e₂ = 4 ∧ a₁ + a₂ = 2 * q + 2 := by
  have h1 : e₁ ≤ 4 := Nat.le_of_dvd (by norm_num) he₁
  have h2 : e₂ ≤ 4 := Nat.le_of_dvd (by norm_num) he₂
  obtain ⟨x, rfl⟩ : ∃ x, a₁ = x + 5 := ⟨a₁ - 5, by omega⟩
  obtain ⟨y, rfl⟩ : ∃ y, a₂ = y + 5 := ⟨a₂ - 5, by omega⟩
  obtain ⟨z, rfl⟩ : ∃ z, q = z + 8 := ⟨q - 8, by omega⟩
  have e1 : x + 5 - 1 = x + 4 := by omega
  have e2 : y + 5 - 1 = y + 4 := by omega
  have e3 : z + 8 - 1 = z + 7 := by omega
  rw [e1, e2, e3] at heq
  have c1 : e₁ = 1 ∨ e₁ = 2 ∨ e₁ = 4 := by
    interval_cases e₁ <;> omega
  have c2 : e₂ = 1 ∨ e₂ = 2 ∨ e₂ = 4 := by
    interval_cases e₂ <;> omega
  rcases c1 with rfl | rfl | rfl <;> rcases c2 with rfl | rfl | rfl <;>
    first | exact ⟨rfl, rfl, by nlinarith⟩ | (exfalso; nlinarith)

theorem alg_quad {n a₁ a₂ : ℕ} (hs : a₁ + a₂ = 2 * 2 ^ (2 * n + 1) + 2)
    (hP : a₁ * a₂ = (2 ^ (2 * n + 1)) ^ 2 + 1) :
    (a₁ = 2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1 ∧ a₂ = 2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1) ∨
      (a₁ = 2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1 ∧ a₂ = 2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1) := by
  have hr : (2 ^ (n + 1)) ^ 2 = 2 * 2 ^ (2 * n + 1) := by
    rw [← pow_mul, ← pow_succ']; ring_nf
  have hrq : 2 ^ (n + 1) ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  set q := 2 ^ (2 * n + 1)
  set r := 2 ^ (n + 1)
  have hz : ((a₁ : ℤ) - q - 1 - r) * ((a₁ : ℤ) - q - 1 + r) = 0 := by
    have hs' : (a₂ : ℤ) = 2 * q + 2 - a₁ := by
      have : (a₁ : ℤ) + a₂ = 2 * q + 2 := by exact_mod_cast hs
      linarith
    have hP' : (a₁ : ℤ) * a₂ = q ^ 2 + 1 := by exact_mod_cast hP
    have hr' : (r : ℤ) ^ 2 = 2 * q := by exact_mod_cast hr
    rw [hs'] at hP'
    nlinarith
  rcases mul_eq_zero.mp hz with h | h
  · left; constructor <;> omega
  · right; constructor <;> omega

/-! ### The two classes of anisotropic tori -/

theorem ncard_fpf (hG : CFSG.Quasithin.IsSz f G) :
    2 * ({g : G | IsFPF g} : Set G).ncard = (2 ^ f) ^ 3 * (2 ^ f - 1) ^ 2 := by
  rw [← Nat.card_coe_set_eq]; exact two_mul_card_fpf hG

theorem IsAniso.ncard_covA_eq (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A) :
    (covA A).ncard * (A.relIndex (normalizer (A : Set G)) * Nat.card A) =
      Nat.card G * (Nat.card A - 1) := by
  rw [← Nat.card_coe_set_eq, ← card_normalizer_eq_relIndex_mul A]; exact hA.card_covA hG

theorem IsAniso.five_mul_ncard_covA (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) : Nat.card G ≤ 5 * (covA A).ncard := by
  rw [← Nat.card_coe_set_eq]; exact hA.five_mul_card_covA hG

theorem two_mul_ncard_fpf_lt (hG : CFSG.Quasithin.IsSz f G) :
    2 * ({g : G | IsFPF g} : Set G).ncard < Nat.card G := by
  rw [ncard_fpf hG, card_eq hG]
  have h8 := eight_le_q hG
  obtain ⟨m, hm⟩ : ∃ m, 2 ^ f = m + 1 := ⟨2 ^ f - 1, by omega⟩
  rw [hm, Nat.add_sub_cancel]
  have hpos : 0 < (m + 1) ^ 2 * m := by have : 0 < m := by omega
                                        positivity
  have hlt : (m + 1) * m < (m + 1) ^ 2 + 1 := by nlinarith
  calc (m + 1) ^ 3 * m ^ 2 = ((m + 1) ^ 2 * m) * ((m + 1) * m) := by ring
    _ < ((m + 1) ^ 2 * m) * ((m + 1) ^ 2 + 1) := Nat.mul_lt_mul_of_pos_left hlt hpos
    _ = ((m + 1) ^ 2 + 1) * (m + 1) ^ 2 * m := by ring

theorem not_dvd_of_coprime {a b k : ℕ} (hk : k.Prime) (hc : Nat.Coprime a b) (ha : k ∣ a)
    (hb : k ∣ b) : False := by
  have := Nat.dvd_gcd ha hb
  rw [hc.gcd_eq_one] at this
  exact hk.one_lt.ne' (Nat.dvd_one.mp this)

/-- **The anisotropic tori** ([Sz, §§ 6–10]): there are exactly two conjugacy classes of
anisotropic tori, with orders `a₁, a₂` satisfying `a₁ a₂ = q² + 1`, `a₁ + a₂ = 2q + 2`, and
`|N(Aᵢ) : Aᵢ| = 4`. The proof counts fixed-point-free elements (`two_mul_card_fpf`). -/
theorem aniso_classes_aux (hG : CFSG.Quasithin.IsSz f G) :
    ∃ A₁ A₂ : Subgroup G, IsAniso A₁ ∧ IsAniso A₂ ∧ (¬ ∃ x, A₂ = conjugateBy x A₁) ∧
      Nat.card A₁ * Nat.card A₂ = (2 ^ f) ^ 2 + 1 ∧
      Nat.card A₁ + Nat.card A₂ = 2 * 2 ^ f + 2 ∧
      A₁.relIndex (normalizer (A₁ : Set G)) = 4 ∧ A₂.relIndex (normalizer (A₂ : Set G)) = 4 ∧
      ∀ A, IsAniso A → (∃ x, A = conjugateBy x A₁) ∨ (∃ x, A = conjugateBy x A₂) := by
  classical
  have h8 := eight_le_q hG
  have hF := ncard_fpf hG
  have hFlt := two_mul_ncard_fpf_lt hG
  have hcardG := card_eq hG
  obtain ⟨m, hm⟩ : ∃ m, 2 ^ f = m + 1 := ⟨2 ^ f - 1, by omega⟩
  have hm7 : 7 ≤ m := by omega
  obtain ⟨y₁, hy₁⟩ := exists_fpf hG
  have hA₁ : IsAniso (centralizer ({y₁} : Set G)) := isAniso_centralizer hy₁
  generalize centralizer ({y₁} : Set G) = A₁ at hA₁
  by_cases hone : ∀ A, IsAniso A → ∃ x, A = conjugateBy x A₁
  · exfalso
    have hFeq : {g : G | IsFPF g} = covA A₁ := by
      refine Set.Subset.antisymm (fun y hy => ?_) (hA₁.covA_subset hG)
      obtain ⟨x, hx⟩ := hone _ (isAniso_centralizer hy)
      exact (hA₁.mem_covA_iff hG).mpr ⟨hy, x, hx⟩
    have hd := hA₁.card_dvd hG
    have hc := hA₁.coprime hG
    have ha₁ : Nat.card A₁ = (2 ^ f) ^ 2 + 1 := by
      by_contra hne
      have hb1 : ((2 ^ f) ^ 2 + 1) / Nat.card A₁ ≠ 1 := by
        intro h
        apply hne
        have := Nat.div_mul_cancel hd
        rw [h, one_mul] at this
        exact this
      have hk := Nat.minFac_prime hb1
      have hkb := Nat.minFac_dvd (((2 ^ f) ^ 2 + 1) / Nat.card A₁)
      have hkq := hkb.trans (Nat.div_dvd_of_dvd hd)
      obtain ⟨y, hy, hky⟩ := exists_aniso_dvd hG hk hkq
      obtain ⟨x, hx⟩ := hone _ (isAniso_centralizer hy)
      rw [hx, card_cnj] at hky
      exact not_dvd_of_coprime hk hc hky hkb
    have h1 := hA₁.ncard_covA_eq hG
    have he := hA₁.relIndex_dvd hG
    rw [← hFeq, ha₁, hcardG] at h1
    generalize ({g : G | IsFPF g} : Set G).ncard = F at h1 hF
    generalize A₁.relIndex (normalizer (A₁ : Set G)) = e at h1 he
    rw [hm] at h1 hF h8
    simp only [Nat.add_sub_cancel] at h1 hF
    apply alg_one h8 he
    rw [Nat.add_sub_cancel]
    have hq0 : 0 < (m + 1) ^ 2 + 1 := by positivity
    have hFe : F * e = (m + 1) ^ 4 * m := by
      apply Nat.eq_of_mul_eq_mul_left hq0
      calc ((m + 1) ^ 2 + 1) * (F * e) = F * (e * ((m + 1) ^ 2 + 1)) := by ring
        _ = _ := h1
        _ = ((m + 1) ^ 2 + 1) * ((m + 1) ^ 4 * m) := by ring
    have hpos : 0 < (m + 1) ^ 3 * m := by positivity
    apply Nat.eq_of_mul_eq_mul_left hpos
    calc (m + 1) ^ 3 * m * (2 * (m + 1)) = 2 * (F * e) := by rw [hFe]; ring
      _ = e * (2 * F) := by ring
      _ = (m + 1) ^ 3 * m * (e * m) := by rw [hF]; ring
  push Not at hone
  obtain ⟨A₂, hA₂, hA₂ne⟩ := hone
  have h12 : ¬ ∃ x, A₂ = conjugateBy x A₁ := fun ⟨x, hx⟩ => hA₂ne x hx
  have d12 := hA₁.disjoint_covA hG hA₂ h12
  by_cases htwo : ∀ A, IsAniso A → (∃ x, A = conjugateBy x A₁) ∨ (∃ x, A = conjugateBy x A₂)
  swap
  · exfalso
    push Not at htwo
    obtain ⟨A₃, hA₃, h31, h32⟩ := htwo
    have d13 := hA₁.disjoint_covA hG hA₃ (fun ⟨x, hx⟩ => h31 x hx)
    have d23 := hA₂.disjoint_covA hG hA₃ (fun ⟨x, hx⟩ => h32 x hx)
    have hsub : covA A₁ ∪ covA A₂ ∪ covA A₃ ⊆ {g : G | IsFPF g} :=
      Set.union_subset (Set.union_subset (hA₁.covA_subset hG) (hA₂.covA_subset hG))
        (hA₃.covA_subset hG)
    have hle := Set.ncard_le_ncard hsub
    rw [Set.ncard_union_eq (Set.disjoint_union_left.mpr ⟨d13, d23⟩),
      Set.ncard_union_eq d12] at hle
    have e1 := hA₁.five_mul_ncard_covA hG
    have e2 := hA₂.five_mul_ncard_covA hG
    have e3 := hA₃.five_mul_ncard_covA hG
    omega
  -- exactly two classes
  have hFeq : {g : G | IsFPF g} = covA A₁ ∪ covA A₂ := by
    refine Set.Subset.antisymm (fun y hy => ?_)
      (Set.union_subset (hA₁.covA_subset hG) (hA₂.covA_subset hG))
    rcases htwo _ (isAniso_centralizer hy) with ⟨x, hx⟩ | ⟨x, hx⟩
    · exact Or.inl ((hA₁.mem_covA_iff hG).mpr ⟨hy, x, hx⟩)
    · exact Or.inr ((hA₂.mem_covA_iff hG).mpr ⟨hy, x, hx⟩)
  have hd₁ := hA₁.card_dvd hG
  have hd₂ := hA₂.card_dvd hG
  have hc₁ := hA₁.coprime hG
  have hc₂ := hA₂.coprime hG
  have hcop : Nat.Coprime (Nat.card A₁) (Nat.card A₂) := by
    refine Nat.coprime_of_dvd fun k hk hk1 hk2 => ?_
    have := Fact.mk hk
    obtain ⟨z₁, -, hz₁o, hP₁⟩ := hA₁.exists_sylow_le hG hk1
    obtain ⟨z₂, hz₂A, hz₂o, -⟩ := hA₂.exists_sylow_le hG hk2
    obtain ⟨P₁, hP₁m⟩ := exists_sylow_mem k hz₁o
    obtain ⟨P₂, hP₂m⟩ := exists_sylow_mem k hz₂o
    obtain ⟨x, hx⟩ := MulAction.exists_smul_eq G P₁ P₂
    have hz₂1 : z₂ ≠ 1 := by
      intro h; rw [h, orderOf_one] at hz₂o; exact hk.one_lt.ne hz₂o
    have hmem : z₂ ∈ conjugateBy x A₁ := by
      rw [← hx, mem_sylow_smul] at hP₂m
      exact mem_cnj.mpr (hP₁ P₁ hP₁m hP₂m)
    exact h12 ⟨x, ((hA₁.conj x).eq_of_mem hG hA₂ hmem hz₂A hz₂1).symm⟩
  have hprod : Nat.card A₁ * Nat.card A₂ = (2 ^ f) ^ 2 + 1 := by
    have hdvd := Nat.Coprime.mul_dvd_of_dvd_of_dvd hcop hd₁ hd₂
    obtain ⟨b, hb⟩ := hdvd
    by_contra hne
    have hb1 : b ≠ 1 := by rintro rfl; rw [mul_one] at hb; exact hne hb.symm
    have hk := Nat.minFac_prime hb1
    have hkb := Nat.minFac_dvd b
    have hkq : Nat.minFac b ∣ (2 ^ f) ^ 2 + 1 := hkb.trans (Dvd.intro_left _ hb.symm)
    obtain ⟨y, hy, hky⟩ := exists_aniso_dvd hG hk hkq
    have hpos₁ : 0 < Nat.card A₁ := Nat.card_pos
    have hpos₂ : 0 < Nat.card A₂ := Nat.card_pos
    rcases htwo _ (isAniso_centralizer hy) with ⟨x, hx⟩ | ⟨x, hx⟩
    · rw [hx, card_cnj] at hky
      have : ((2 ^ f) ^ 2 + 1) / Nat.card A₁ = Nat.card A₂ * b := by
        rw [hb, mul_assoc, Nat.mul_div_cancel_left _ hpos₁]
      exact not_dvd_of_coprime hk hc₁ hky (this ▸ Dvd.dvd.mul_left hkb _)
    · rw [hx, card_cnj] at hky
      have : ((2 ^ f) ^ 2 + 1) / Nat.card A₂ = Nat.card A₁ * b := by
        rw [hb, mul_comm (Nat.card A₁), mul_assoc, Nat.mul_div_cancel_left _ hpos₂]
      exact not_dvd_of_coprime hk hc₂ hky (this ▸ Dvd.dvd.mul_left hkb _)
  have final : A₁.relIndex (normalizer (A₁ : Set G)) = 4 ∧ A₂.relIndex (normalizer (A₂ : Set G)) = 4 ∧
      Nat.card A₁ + Nat.card A₂ = 2 * 2 ^ f + 2 := by
    have k₁ := hA₁.ncard_covA_eq hG
    have k₂ := hA₂.ncard_covA_eq hG
    have he₁ := hA₁.relIndex_dvd hG
    have he₂ := hA₂.relIndex_dvd hG
    have h5₁ := hA₁.five_le_card hG
    have h5₂ := hA₂.five_le_card hG
    rw [hFeq, Set.ncard_union_eq d12] at hF
    rw [hcardG, ← hprod] at k₁ k₂
    generalize (covA A₁).ncard = c₁ at k₁ hF
    generalize (covA A₂).ncard = c₂ at k₂ hF
    generalize A₁.relIndex (normalizer (A₁ : Set G)) = e₁ at k₁ he₁ ⊢
    generalize A₂.relIndex (normalizer (A₂ : Set G)) = e₂ at k₂ he₂ ⊢
    generalize Nat.card A₁ = a₁ at k₁ k₂ h5₁ hprod ⊢
    generalize Nat.card A₂ = a₂ at k₁ k₂ h5₂ hprod ⊢
    rw [hm] at hF k₁ k₂ hprod h8 ⊢
    rw [Nat.add_sub_cancel] at hF k₁ k₂
    set D := (m + 1) ^ 2 * m with hD
    have hDpos : 0 < D := by positivity
    have k₁' : c₁ * e₁ = a₂ * D * (a₁ - 1) := by
      apply Nat.eq_of_mul_eq_mul_left (by omega : 0 < a₁)
      calc a₁ * (c₁ * e₁) = c₁ * (e₁ * a₁) := by ring
        _ = _ := k₁
        _ = a₁ * (a₂ * D * (a₁ - 1)) := by rw [hD]; ring
    have k₂' : c₂ * e₂ = a₁ * D * (a₂ - 1) := by
      apply Nat.eq_of_mul_eq_mul_left (by omega : 0 < a₂)
      calc a₂ * (c₂ * e₂) = c₂ * (e₂ * a₂) := by ring
        _ = _ := k₂
        _ = a₂ * (a₁ * D * (a₂ - 1)) := by rw [hD]; ring
    have heq : 2 * e₂ * a₂ * (a₁ - 1) + 2 * e₁ * a₁ * (a₂ - 1) =
        e₁ * e₂ * ((m + 1) * (m + 1 - 1)) := by
      rw [Nat.add_sub_cancel]
      apply Nat.eq_of_mul_eq_mul_left hDpos
      calc D * (2 * e₂ * a₂ * (a₁ - 1) + 2 * e₁ * a₁ * (a₂ - 1))
          = 2 * e₂ * (a₂ * D * (a₁ - 1)) + 2 * e₁ * (a₁ * D * (a₂ - 1)) := by ring
        _ = e₁ * e₂ * (2 * (c₁ + c₂)) := by rw [← k₁', ← k₂']; ring
        _ = D * (e₁ * e₂ * ((m + 1) * m)) := by rw [hF, hD]; ring
    exact alg_two h8 h5₁ h5₂ hprod he₁ he₂ heq
  exact ⟨A₁, A₂, hA₁, hA₂, h12, hprod, final.2.2, final.1, final.2.1, htwo⟩


/-! ### The orders `q ± r + 1` and the normalizers `M± = N(A±)` -/

theorem relIndex_cnj (A : Subgroup G) (x : G) :
    (conjugateBy x A).relIndex (normalizer (conjugateBy x A : Set G)) = A.relIndex (normalizer (A : Set G)) := by
  simp only [conjugateBy]
  rw [← map_equiv_normalizer_eq A (MulAut.conj x)]
  exact relIndex_map_map_of_injective _ _ (MulAut.conj x).injective

theorem IsAniso.relIndex_eq_four (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) : A.relIndex (normalizer (A : Set G)) = 4 := by
  obtain ⟨A₁, A₂, -, -, -, -, -, h₁, h₂, hcl⟩ := aniso_classes_aux hG
  rcases hcl A hA with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · rw [relIndex_cnj, h₁]
  · rw [relIndex_cnj, h₂]

/-- `|N(A) : A| = 4` for every anisotropic torus `A`. -/
theorem IsAniso.card_normalizer_eq (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) : Nat.card (normalizer (A : Set G)) = 4 * Nat.card A := by
  rw [card_normalizer_eq_relIndex_mul, hA.relIndex_eq_four hG]

variable {n : ℕ}

theorem one_le_n (hG : CFSG.Quasithin.IsSz (2 * n + 1) G) : 1 ≤ n := by
  have := (odd_three_le hG).2; omega

theorem r_lt_q (hn : 1 ≤ n) : 2 ^ (n + 1) < 2 ^ (2 * n + 1) :=
  Nat.pow_lt_pow_right (by norm_num) (by omega)

/-- **The two classes of anisotropic tori** `A₊`, `A₋` of orders `q + r + 1`, `q - r + 1`
(`q = 2^(2n+1)`, `r = 2^(n+1)`); every anisotropic torus is conjugate to one of them. -/
theorem aniso_classes (hG : CFSG.Quasithin.IsSz (2 * n + 1) G) :
    ∃ Ap Am : Subgroup G, IsAniso Ap ∧ IsAniso Am ∧
      Nat.card Ap = 2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1 ∧
      Nat.card Am = 2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1 ∧
      ∀ A, IsAniso A → (∃ x, A = conjugateBy x Ap) ∨ (∃ x, A = conjugateBy x Am) := by
  obtain ⟨A₁, A₂, h₁, h₂, -, hP, hs, -, -, hcl⟩ := aniso_classes_aux hG
  rcases alg_quad hs hP with ⟨e₁, e₂⟩ | ⟨e₁, e₂⟩
  · exact ⟨A₁, A₂, h₁, h₂, e₁, e₂, hcl⟩
  · exact ⟨A₂, A₁, h₂, h₁, e₂, e₁, fun A hA => (hcl A hA).symm⟩

theorem IsAniso.card_cases (hG : CFSG.Quasithin.IsSz (2 * n + 1) G) {A : Subgroup G}
    (hA : IsAniso A) :
    Nat.card A = 2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1 ∨
      Nat.card A = 2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1 := by
  obtain ⟨Ap, Am, -, -, hp, hm, hcl⟩ := aniso_classes hG
  rcases hcl A hA with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · left; rw [card_cnj, hp]
  · right; rw [card_cnj, hm]

/-- Anisotropic tori of the same order are conjugate. -/
theorem IsAniso.conj_of_card_eq (hG : CFSG.Quasithin.IsSz (2 * n + 1) G) {A A' : Subgroup G}
    (hA : IsAniso A) (hA' : IsAniso A') (h : Nat.card A = Nat.card A') :
    ∃ x : G, A' = conjugateBy x A := by
  obtain ⟨Ap, Am, -, -, hp, hm, hcl⟩ := aniso_classes hG
  have hr := r_lt_q (one_le_n hG)
  have hne : Nat.card Ap ≠ Nat.card Am := by
    have : 0 < 2 ^ (n + 1) := by positivity
    rw [hp, hm]; omega
  rcases hcl A hA with ⟨x, rfl⟩ | ⟨x, rfl⟩ <;> rcases hcl A' hA' with ⟨y, rfl⟩ | ⟨y, rfl⟩
  · exact ⟨y * x⁻¹, by rw [cnj_mul, inv_mul_cancel_right]⟩
  · rw [card_cnj, card_cnj] at h; exact absurd h hne
  · rw [card_cnj, card_cnj] at h; exact absurd h.symm hne
  · exact ⟨y * x⁻¹, by rw [cnj_mul, inv_mul_cancel_right]⟩

theorem coprime_plus_minus (n : ℕ) :
    Nat.Coprime (2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1) (2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1) := by
  have hr : 2 ^ (n + 1) ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h2r : 2 ∣ 2 ^ (n + 1) := dvd_pow_self 2 (by omega)
  have h2q : 2 ∣ 2 ^ (2 * n + 1) := dvd_pow_self 2 (by omega)
  refine Nat.coprime_of_dvd fun k hk h1 h2 => ?_
  have hd : k ∣ 2 ^ (n + 2) := by
    have := Nat.dvd_sub h1 h2
    rwa [show 2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1 - (2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1) =
      2 ^ (n + 2) by
        rw [pow_succ 2 (n + 1)]; generalize 2 ^ (2 * n + 1) = q at *
        generalize 2 ^ (n + 1) = r at *; omega] at this
  have hk2 : k = 2 := (Nat.prime_dvd_prime_iff_eq hk Nat.prime_two).mp (hk.dvd_of_dvd_pow hd)
  subst hk2
  omega

theorem coprime_q2_q2q1 (hG : CFSG.Quasithin.IsSz f G) :
    Nat.Coprime ((2 ^ f) ^ 2 + 1) ((2 ^ f) ^ 2 * (2 ^ f - 1)) := by
  have h8 := eight_le_q hG
  refine Nat.coprime_of_dvd fun k hk h1 h2 => ?_
  rcases (Nat.Prime.dvd_mul hk).mp h2 with h | h
  · rw [← pow_mul] at h
    have := (Nat.prime_dvd_prime_iff_eq hk Nat.prime_two).mp (hk.dvd_of_dvd_pow h)
    subst this
    exact not_two_dvd_q2 hG h1
  · have h3 : k ∣ (2 ^ f - 1) * (2 ^ f + 1) := Dvd.dvd.mul_right h _
    have h4 : (2 ^ f) ^ 2 + 1 = (2 ^ f - 1) * (2 ^ f + 1) + 2 := by
      obtain ⟨m, hm⟩ : ∃ m, 2 ^ f = m + 1 := ⟨2 ^ f - 1, by omega⟩
      rw [hm, Nat.add_sub_cancel]; ring
    have h5 : k ∣ 2 := by
      rw [h4] at h1; exact (Nat.dvd_add_right h3).mp h1
    have := (Nat.prime_dvd_prime_iff_eq hk Nat.prime_two).mp h5
    subst this
    exact not_two_dvd_q1 hG h

theorem IsAniso.mem_of_commute (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A)
    {a m : G} (ha : a ∈ A) (h1 : a ≠ 1) (hm : a * m = m * a) : m ∈ A := by
  rw [hA.eq_centralizer hG ha h1]; exact mem_centralizer_singleton.mpr hm

/-- `M = N(A)` is solvable: `A` is abelian and `M / A` has order `4`. -/
theorem IsAniso.isSolvable_normalizer (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) : Group.IsSolvable (normalizer (A : Set G)) := by
  have hcA := hA.isCyclic hG
  let K := A.subgroupOf (normalizer (A : Set G))
  have : K.Normal := normal_in_normalizer
  have hK : Group.IsSolvable K := Group.isSolvable_of_comm fun a b =>
    Subtype.ext (Subtype.ext (commute_of_isCyclic (H := A) a.2 b.2))
  have hQ : Nat.card (normalizer (A : Set G) ⧸ K) = 2 ^ 2 := by
    rw [← index_eq_card]
    exact hA.relIndex_eq_four hG
  have : Group.IsSolvable (normalizer (A : Set G) ⧸ K) := by
    have := (IsPGroup.of_card hQ).isNilpotent
    infer_instance
  refine Group.isSolvable_of_ker_le_range K.subtype (QuotientGroup.mk' K) ?_
  rw [QuotientGroup.ker_mk', range_subtype]

/-- `2`-subgroups of `N(A)` have order at most `4`. -/
theorem IsAniso.card_le_four (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G} (hA : IsAniso A)
    {P : Subgroup G} (hPM : P ≤ normalizer (A : Set G)) (hP : IsPGroup 2 P) : Nat.card P ≤ 4 := by
  obtain ⟨k, hk⟩ := hP.exists_card_eq
  have hdvd : Nat.card P ∣ 4 * Nat.card A := by
    rw [← hA.card_normalizer_eq hG]; exact card_dvd_of_le hPM
  have hcop : Nat.Coprime (2 ^ k) (Nat.card A) :=
    Nat.Coprime.pow_left _ (Nat.coprime_two_left.mpr (hA.odd_card hG))
  rw [hk] at hdvd ⊢
  exact Nat.le_of_dvd (by norm_num) (hcop.dvd_of_dvd_mul_right hdvd)

theorem IsAniso.normalizer_ne_top (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) : normalizer (A : Set G) ≠ ⊤ := by
  intro h
  have h1 := hA.card_normalizer_eq hG
  rw [h, card_top, card_eq hG] at h1
  have hd := Nat.le_of_dvd (by positivity) (hA.card_dvd hG)
  have h8 := eight_le_q hG
  have hD : 5 ≤ (2 ^ f) ^ 2 * (2 ^ f - 1) := by
    have : 7 ≤ 2 ^ f - 1 := by omega
    have : 64 ≤ (2 ^ f) ^ 2 := by nlinarith
    nlinarith
  have : ((2 ^ f) ^ 2 + 1) * ((2 ^ f) ^ 2 * (2 ^ f - 1)) ≤ ((2 ^ f) ^ 2 + 1) * 4 := by
    rw [← mul_assoc, h1]; omega
  have := Nat.le_of_mul_le_mul_left this (by positivity)
  omega

/-- A subgroup of order `4` of `N(A)` is cyclic: otherwise it is a Klein four group, and
Suzuki's theorem for Klein-four-containing subgroups (`le_normalizer_or_isSz`) puts `N(A)` in a
Borel subgroup or makes it a Suzuki group, both impossible by orders. -/
theorem IsAniso.exists_orderOf_four (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) {P : Subgroup G} (hPM : P ≤ normalizer (A : Set G)) (hP4 : Nat.card P = 4) :
    ∃ x ∈ P, orderOf x = 4 := by
  by_contra hno
  push Not at hno
  have hsq : ∀ x ∈ P, x ^ 2 = 1 := by
    intro x hx
    have hd : orderOf x ∣ 4 := by
      rw [← hP4, ← Subgroup.orderOf_mk x hx]; exact orderOf_dvd_natCard _
    have h4 := hno x hx
    have : orderOf x ∣ 2 := by
      have hle := Nat.le_of_dvd (by norm_num) hd
      interval_cases h : orderOf x <;> simp_all
    exact orderOf_dvd_iff_pow_eq_one.mp this
  have hcomm : IsMulCommutative P := IsMulCommutative.of_comm fun a b => by
    apply Subtype.ext
    have ha := hsq a a.2
    have hb := hsq b b.2
    have hab := hsq (a * b) (mul_mem a.2 b.2)
    have ha' : (a : G)⁻¹ = a := inv_eq_of_mul_eq_one_left (by rw [← sq, ha])
    have hb' : (b : G)⁻¹ = b := inv_eq_of_mul_eq_one_left (by rw [← sq, hb])
    have hab' : ((a : G) * b)⁻¹ = a * b := inv_eq_of_mul_eq_one_left (by rw [← sq, hab])
    change (a : G) * b = b * a
    rw [← hab', mul_inv_rev, ha', hb']
  have hE : CFSG.Open.IsElemAbelian 2 P := ⟨hcomm, hsq⟩
  rcases CFSG.LieType.SuzukiSubgroups.le_normalizer_or_isSz hG (hA.normalizer_ne_top hG) hPM hE
    hP4 with ⟨Q, hQ⟩ | ⟨k, -, -, hk⟩
  · have hAQ : A ≤ normalizer ((Q : Subgroup G) : Set G) := le_normalizer.trans hQ
    have hd := card_dvd_of_le hAQ
    rw [CFSG.LieType.SuzukiSubgroups.card_normalizer_sylow_of_isSz hG Q] at hd
    have h1 : Nat.card A = 1 :=
      Nat.Coprime.eq_one_of_dvd ((coprime_q2_q2q1 hG).coprime_dvd_left (hA.card_dvd hG)) hd
    exact hA.ne_bot (card_eq_one.mp h1)
  · have hc := CFSG.Quasithin.card_of_isSz hk
    rw [hA.card_normalizer_eq hG] at hc
    have hk3 := (CFSG.LocalAnalysis.WeakClosure81.SevenK.odd_and_three_le_of_isSz hk).2
    have h64 : 16 ∣ Nat.card A := by
      have : 64 ∣ (2 ^ k) ^ 2 := by
        rw [← pow_mul]
        exact (by norm_num : 64 ∣ 2 ^ 6).trans (Nat.pow_dvd_pow 2 (by omega : 6 ≤ k * 2))
      have h64' : 64 ∣ 4 * Nat.card A := by
        rw [hc]; exact Dvd.dvd.mul_right (Dvd.dvd.mul_left this _) _
      omega
    exact (Nat.not_even_iff_odd.mpr (hA.odd_card hG)) (even_iff_two_dvd.mpr ((by norm_num : 2 ∣ 16).trans h64))

theorem IsAniso.exists_card_four (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) : ∃ P : Subgroup G, P ≤ normalizer (A : Set G) ∧ Nat.card P = 4 := by
  have hd : 2 ^ 2 ∣ Nat.card (normalizer (A : Set G)) := by
    rw [hA.card_normalizer_eq hG]; exact Dvd.intro _ rfl
  obtain ⟨P', hP'⟩ := Sylow.exists_subgroup_card_pow_prime (G := normalizer (A : Set G)) 2 hd
  refine ⟨P'.map (normalizer (A : Set G)).subtype, ?_, ?_⟩
  · rintro _ ⟨x, -, rfl⟩; exact x.2
  · rw [card_map_of_injective (normalizer (A : Set G)).subtype_injective, hP']; rfl

/-- `N(A)` contains an element of order `4`. -/
theorem IsAniso.exists_orderOf_four_mem (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) : ∃ y ∈ normalizer (A : Set G), orderOf y = 4 := by
  obtain ⟨P, hPM, hP4⟩ := hA.exists_card_four hG
  obtain ⟨y, hy, hy4⟩ := hA.exists_orderOf_four hG hPM hP4
  exact ⟨y, hPM hy, hy4⟩

/-- A fixed-point-free involutory automorphism (conjugation by `t`) of a finite abelian
subgroup `A` inverts it. -/
theorem inverts_of_fixedPointFree {A : Subgroup G}
    {t : G} (ht2 : t * t = 1) (htA : ∀ a ∈ A, t * a * t⁻¹ ∈ A)
    (hfree : ∀ a ∈ A, t * a * t⁻¹ = a → a = 1) : ∀ a ∈ A, t * a * t⁻¹ = a⁻¹ := by
  let φ : A → A := fun a => ⟨a⁻¹ * (t * a * t⁻¹), mul_mem (inv_mem a.2) (htA a a.2)⟩
  have hinj : Function.Injective φ := by
    intro a b hab
    have h : (a : G)⁻¹ * (t * a * t⁻¹) = (b : G)⁻¹ * (t * b * t⁻¹) := congrArg Subtype.val hab
    have hba : b * (a : G)⁻¹ ∈ A := mul_mem b.2 (inv_mem a.2)
    have hv : t * b * t⁻¹ = b * (a : G)⁻¹ * (t * a * t⁻¹) := by
      calc t * b * t⁻¹ = b * ((b : G)⁻¹ * (t * b * t⁻¹)) := by group
        _ = b * ((a : G)⁻¹ * (t * a * t⁻¹)) := by rw [h]
        _ = _ := by group
    have hfix : t * (b * (a : G)⁻¹) * t⁻¹ = b * (a : G)⁻¹ := by
      calc t * (b * (a : G)⁻¹) * t⁻¹ = (t * b * t⁻¹) * (t * a * t⁻¹)⁻¹ := by group
        _ = b * (a : G)⁻¹ := by rw [hv]; group
    have h1 := hfree _ hba hfix
    apply Subtype.ext
    calc (a : G) = (b * (a : G)⁻¹)⁻¹ * b := by group
      _ = b := by rw [h1, inv_one, one_mul]
  have hsurj : Function.Surjective φ := Finite.injective_iff_surjective.mp hinj
  intro x hx
  obtain ⟨a, ha⟩ := hsurj ⟨x, hx⟩
  have hx' : x = (a : G)⁻¹ * (t * a * t⁻¹) := (congrArg Subtype.val ha).symm
  rw [hx']
  have htinv : t⁻¹ = t := inv_eq_of_mul_eq_one_right ht2
  calc t * ((a : G)⁻¹ * (t * a * t⁻¹)) * t⁻¹ = t * (a : G)⁻¹ * t * a * (t⁻¹ * t⁻¹) := by group
    _ = t * (a : G)⁻¹ * t * a := by rw [htinv, ht2, mul_one]
    _ = t * (a : G)⁻¹ * t⁻¹ * a := by rw [htinv]
    _ = ((a : G)⁻¹ * (t * a * t⁻¹))⁻¹ := by group

/-- **`M = N(A)` inverts `A`**: some involution `t ∈ N(A)` satisfies `t a t⁻¹ = a⁻¹` for all
`a ∈ A` (the square of an element of order `4` of `N(A)`). -/
theorem IsAniso.exists_inverting (hG : CFSG.Quasithin.IsSz f G) {A : Subgroup G}
    (hA : IsAniso A) : ∃ t ∈ normalizer (A : Set G), orderOf t = 2 ∧
      ∀ a ∈ A, t * a * t⁻¹ = a⁻¹ := by
  obtain ⟨y, hyN, hy4⟩ := hA.exists_orderOf_four_mem hG
  have hcA := hA.isCyclic hG
  refine ⟨y ^ 2, pow_mem hyN 2, ?_, ?_⟩
  · rw [orderOf_pow' _ (by norm_num), hy4]; norm_num
  have ht2 : y ^ 2 * y ^ 2 = 1 := by
    rw [← pow_add, show 2 + 2 = orderOf y by rw [hy4], pow_orderOf_eq_one]
  refine inverts_of_fixedPointFree ht2
    (fun a ha => (mem_normalizer_iff.mp (pow_mem hyN 2) a).mp ha) ?_
  intro a ha hfix
  by_contra h1
  have hyA : y ^ 2 ∈ A := hA.mem_of_commute hG ha h1 (by
    calc a * y ^ 2 = (y ^ 2 * a * (y ^ 2)⁻¹) * y ^ 2 := by rw [hfix]
      _ = y ^ 2 * a := by group)
  have hd : orderOf (y ^ 2) ∣ Nat.card A := by
    rw [← Subgroup.orderOf_mk _ hyA]; exact orderOf_dvd_natCard _
  rw [orderOf_pow' _ (by norm_num), hy4] at hd
  norm_num at hd
  exact (Nat.not_even_iff_odd.mpr (hA.odd_card hG)) (even_iff_two_dvd.mpr hd)

end Sz

end CDCompact.Suzuki.Ovoid
