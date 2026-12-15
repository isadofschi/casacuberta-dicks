/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import CDCompact.Shared.GroupTheory.Subgroup.Dihedral
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer

/-!
# Involutions

* `mul_self_eq_one_of_orderOf_eq_two`, `orderOf_eq_two_of_mul_self_eq_one`: `x` is an involution
  iff `x * x = 1` and `x ≠ 1`.
* `eq_one_of_mul_self_eq_one_of_orderOf_dvd_odd`,
  `Subgroup.eq_one_of_mem_of_mul_self_eq_one_of_odd_card`:
  there are no involutions of odd order, resp. in subgroups of odd order.
* `Subgroup.eq_one_or_eq_of_mem_zpowers_of_mul_self_eq_one`: if `c² = 1`, then `⟨c⟩ = {1, c}`;
  `Subgroup.conj_eq_of_mem_normalizer_zpowers_of_mul_self_eq_one`: elements normalizing `⟨c⟩`
  centralize the involution `c`.
* `Subgroup.even_card_of_mul_self_eq_one`: a finite subgroup containing an involution has even
  order.
* `Subgroup.eq_of_mem_of_isCyclic_of_mul_self_eq_one`: a finite cyclic subgroup has at most one
  involution.
* `Subgroup.inf_normalizer_zpowers_eq_of_forall_conj_eq_inv`: in a dihedral-type subgroup
  `D = A ∪ A w` (`w` an involution inverting `A`, `|A|` odd),
  `D ⊓ N(⟨x⟩) = ⟨x⟩` for every involution `x ∈ D`.
* `Subgroup.conj_eq_inv_of_coprime_natCard`: an involution normalizing an abelian `T` whose
  centralizer has exponent prime to `|T|` inverts `T`;
  `Subgroup.orderOf_dvd_natCard_of_commute_of_orderOf_eq_two`: if all involutions are conjugate to
  `c` and `N(⟨c⟩) ≤ K`, elements centralizing an involution have order dividing `|K|`.
-/

variable {G : Type*} [Group G]

theorem mul_self_eq_one_of_orderOf_eq_two {c : G} (hc : orderOf c = 2) : c * c = 1 := by
  rw [← sq, ← hc, pow_orderOf_eq_one]

theorem orderOf_eq_two_of_mul_self_eq_one {x : G} (hx : x * x = 1) (hx1 : x ≠ 1) :
    orderOf x = 2 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  exact orderOf_eq_prime (by rw [sq]; exact hx) hx1

/-- An element with `g² = 1` whose order divides an odd number is trivial. -/
theorem eq_one_of_mul_self_eq_one_of_orderOf_dvd_odd {g : G} (h : g * g = 1) {m : ℕ}
    (hm : Odd m)
    (hd : orderOf g ∣ m) : g = 1 := by
  have h2 : orderOf g ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact h)
  exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes (Nat.coprime_two_left.mpr hm) h2 hd)

namespace Subgroup

/-- If `c² = 1`, then `⟨c⟩ = {1, c}`. -/
theorem eq_one_or_eq_of_mem_zpowers_of_mul_self_eq_one {c x : G} (hc : c * c = 1)
    (hx : x ∈ Subgroup.zpowers c) :
    x = 1 ∨ x = c := by
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
  have h2 : c ^ (2 : ℤ) = 1 := by rw [zpow_two, hc]
  rcases Int.even_or_odd' n with ⟨m, rfl | rfl⟩
  · left
    rw [_root_.zpow_mul, h2, _root_.one_zpow]
  · right
    rw [_root_.zpow_add, _root_.zpow_mul, h2, _root_.one_zpow, one_mul, zpow_one]

/-- If `x` normalizes `⟨c⟩` and `c² = 1`, then `x` commutes with `c`. -/
theorem conj_eq_of_mem_normalizer_zpowers_of_mul_self_eq_one {c x : G} (hc : c * c = 1)
    (hc1 : c ≠ 1)
    (hx : x ∈ Subgroup.normalizer (Subgroup.zpowers c : Set G)) : x * c * x⁻¹ = c := by
  have hmem : x * c * x⁻¹ ∈ Subgroup.zpowers c :=
    (Subgroup.mem_normalizer_iff.mp hx c).mp (Subgroup.mem_zpowers c)
  rcases Subgroup.eq_one_or_eq_of_mem_zpowers_of_mul_self_eq_one hc hmem with h | h
  · exfalso
    apply hc1
    have : c = x⁻¹ * (x * c * x⁻¹) * x := by group
    rw [this, h]
    group
  · exact h

/-- In an odd-order subgroup, `s² = 1` forces `s = 1`. -/
theorem eq_one_of_mem_of_mul_self_eq_one_of_odd_card {A : Subgroup G} (hodd : Odd (Nat.card A))
    {s : G}
    (hs : s ∈ A) (hss : s * s = 1) : s = 1 := by
  have h1 : orderOf s ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact hss)
  have h2 : orderOf s ∣ Nat.card A := by
    rw [← Subgroup.orderOf_mk s hs]
    exact _root_.orderOf_dvd_natCard _
  have h3 : orderOf s ∣ Nat.gcd 2 (Nat.card A) := Nat.dvd_gcd h1 h2
  have h4 : Nat.gcd 2 (Nat.card A) = 1 := by
    rw [Nat.gcd_comm]
    exact Nat.coprime_two_right.mpr hodd
  rw [h4, Nat.dvd_one, orderOf_eq_one_iff] at h3
  exact h3

/-- A cyclic group has at most one involution. -/
theorem eq_of_mem_of_isCyclic_of_mul_self_eq_one [Finite G] {A : Subgroup G} [IsCyclic A]
    {a y : G}
    (ha : a ∈ A) (hy : y ∈ A) (ha2 : a * a = 1) (hy2 : y * y = 1) (ha1 : a ≠ 1)
    (hy1 : y ≠ 1) :
    y = a := by
  classical
  by_contra hya
  have := Fintype.ofFinite A
  have hle := IsCyclic.card_pow_eq_one_le (α := A) (n := 2) (by norm_num)
  have hsub : ({1, ⟨a, ha⟩, ⟨y, hy⟩} : Finset A) ⊆
      Finset.univ.filter (fun x : A => x ^ 2 = 1) := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, sq]
    rcases hx with rfl | rfl | rfl
    · simp
    · exact Subtype.ext ha2
    · exact Subtype.ext hy2
  have h3 : ({1, ⟨a, ha⟩, ⟨y, hy⟩} : Finset A).card = 3 := by
    rw [Finset.card_insert_of_notMem, Finset.card_pair]
    · intro h; exact hya (congrArg Subtype.val h).symm
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨fun h => ha1 (congrArg Subtype.val h).symm,
        fun h => hy1 (congrArg Subtype.val h).symm⟩
  have := Finset.card_le_card hsub
  omega

/-- **Centralizer of an involution in a dihedral group with odd rotation subgroup.** If
`D = A ∪ A w`, `w` inverts `A`, `w² = 1`, `|A|` odd, then `D ⊓ N(⟨x⟩) = ⟨x⟩` for every
involution `x ∈ D`. -/
theorem inf_normalizer_zpowers_eq_of_forall_conj_eq_inv {A D : Subgroup G} {w : G}
    (hw : ∀ a ∈ A, w * a * w⁻¹ = a⁻¹) (hw2 : w * w = 1) (hodd : Odd (Nat.card A))
    (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A) {x : G} (hx : x ∈ D) (hx2 : orderOf x = 2) :
    D ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set G) = Subgroup.zpowers x := by
  have hxx := mul_self_eq_one_of_orderOf_eq_two hx2
  have hx1 : x ≠ 1 := by
    rintro rfl
    rw [orderOf_one] at hx2
    exact absurd hx2 (by norm_num)
  have hxA : x ∉ A := fun h =>
    hx1 (Subgroup.eq_one_of_mem_of_mul_self_eq_one_of_odd_card hodd h hxx)
  have hxw : x * w ∈ A := (hD x hx).resolve_left hxA
  have hwi : w⁻¹ = w := inv_eq_of_mul_eq_one_right hw2
  -- `x` inverts `A`
  have hxinv : ∀ b ∈ A, x * b * x⁻¹ = b⁻¹ := by
    intro b hb
    have hb' := Subgroup.inv_mul_mul_eq_inv_of_forall_conj_eq_inv hw b hb
    have hc2 : (x * w) * b⁻¹ = b⁻¹ * (x * w) :=
      Subgroup.mul_comm_of_forall_conj_eq_inv hw hxw (A.inv_mem hb)
    calc x * b * x⁻¹ = (x * w) * (w⁻¹ * b * w) * (x * w)⁻¹ := by group
      _ = (x * w) * b⁻¹ * (x * w)⁻¹ := by rw [hb']
      _ = b⁻¹ := by rw [hc2]; group
  apply le_antisymm
  · rintro y ⟨hyD, hyN⟩
    have hyc : y * x * y⁻¹ = x :=
      Subgroup.conj_eq_of_mem_normalizer_zpowers_of_mul_self_eq_one hxx hx1 hyN
    rcases hD y hyD with hyA | hywA
    · -- `y x y⁻¹ = y² x`
      have h1 : x * y⁻¹ * x⁻¹ = y := by
        have := hxinv y⁻¹ (A.inv_mem hyA)
        rwa [inv_inv] at this
      have h2 : y * x * y⁻¹ = y * y * x := by
        calc y * x * y⁻¹ = y * (x * y⁻¹ * x⁻¹) * x := by group
          _ = y * y * x := by rw [h1]
      rw [h2] at hyc
      have hyy : y * y = 1 := mul_right_cancel (hyc.trans (one_mul x).symm)
      rw [Subgroup.eq_one_of_mem_of_mul_self_eq_one_of_odd_card hodd hyA hyy]
      exact Subgroup.one_mem _
    · -- `y = s x` with `s ∈ A`
      obtain ⟨s, hsA, rfl⟩ : ∃ s ∈ A, y = s * x :=
        ⟨(y * w) * (x * w)⁻¹, A.mul_mem hywA (A.inv_mem hxw), by group⟩
      have h1 : x * s⁻¹ * x⁻¹ = s := by
        have := hxinv s⁻¹ (A.inv_mem hsA)
        rwa [inv_inv] at this
      have h2 : s * x * x * (s * x)⁻¹ = s * s * x := by
        calc s * x * x * (s * x)⁻¹ = s * (x * s⁻¹ * x⁻¹) * x := by group
          _ = s * s * x := by rw [h1]
      rw [h2] at hyc
      have hss : s * s = 1 := mul_right_cancel (hyc.trans (one_mul x).symm)
      rw [Subgroup.eq_one_of_mem_of_mul_self_eq_one_of_odd_card hodd hsA hss, one_mul]
      exact Subgroup.mem_zpowers x
  · exact le_inf ((Subgroup.zpowers_le).mpr hx) Subgroup.le_normalizer

/-- A finite subgroup containing an involution has even order. -/
theorem even_card_of_mul_self_eq_one {H : Subgroup G} [Finite H] {t : G} (ht : t ∈ H)
    (htt : t * t = 1) (ht1 : t ≠ 1) : Even (Nat.card H) := by
  have hord : orderOf (⟨t, ht⟩ : H) = 2 := by
    rw [Subgroup.orderOf_mk]
    exact orderOf_eq_two_of_mul_self_eq_one htt ht1
  have hd := _root_.orderOf_dvd_natCard (⟨t, ht⟩ : H)
  rw [hord] at hd
  exact even_iff_two_dvd.mpr hd

/-- If all involutions are conjugate to `c` and `Subgroup.normalizer ⟨c⟩ ≤ K`, then every element commuting with an
involution has order dividing `|K|`. -/
theorem orderOf_dvd_natCard_of_commute_of_orderOf_eq_two {c : G} {K : Subgroup G} (hK : Subgroup.normalizer (Subgroup.zpowers c : Set G) ≤ K)
    (hconj : ∀ y : G, orderOf y = 2 → ∃ g, g * c * g⁻¹ = y) {y u : G} (hy : orderOf y = 2)
    (hu : u * y = y * u) : orderOf u ∣ Nat.card K := by
  obtain ⟨g, rfl⟩ := hconj y hy
  have hv : (g⁻¹ * u * g) * c = c * (g⁻¹ * u * g) := by
    calc (g⁻¹ * u * g) * c = g⁻¹ * (u * (g * c * g⁻¹)) * g := by group
      _ = g⁻¹ * ((g * c * g⁻¹) * u) * g := by rw [hu]
      _ = c * (g⁻¹ * u * g) := by group
  have hmem : g⁻¹ * u * g ∈ K := hK (mem_normalizer_zpowers_of_commute hv)
  have h1 : orderOf (g⁻¹ * u * g) = orderOf u := by
    have := MulEquiv.orderOf_eq (MulAut.conj g⁻¹) u
    simpa using this
  rw [← h1]
  exact Subgroup.orderOf_dvd_natCard K hmem

/-- An involution `y` normalizing an abelian `T`, whose centralizer consists of elements of order
dividing `M` with `gcd(|T|, M) = 1`, inverts `T`. -/
theorem conj_eq_inv_of_coprime_natCard {T : Subgroup G} (hTc : ∀ a b : G, a ∈ T → b ∈ T → a * b = b * a)
    {y : G} (hyT : y ∈ Subgroup.normalizer (T : Set G)) (hy2 : y * y = 1) {M : ℕ} (hcop : Nat.Coprime (Nat.card T) M)
    (hcent : ∀ u : G, u * y = y * u → orderOf u ∣ M) {t : G} (ht : t ∈ T) :
    y * t * y⁻¹ = t⁻¹ := by
  have hyi : y⁻¹ = y := inv_eq_of_mul_eq_one_right hy2
  have hs : y * t * y⁻¹ ∈ T := (Subgroup.mem_normalizer_iff.mp hyT t).mp ht
  have hc := hTc t (y * t * y⁻¹) ht hs
  rw [hyi] at hc hs ⊢
  have hu : (t * (y * t * y)) * y = y * (t * (y * t * y)) := by
    calc t * (y * t * y) * y = t * y * t * (y * y) := by group
      _ = t * y * t := by rw [hy2, mul_one]
      _ = (y * y) * (t * y * t) := by rw [hy2, one_mul]
      _ = y * ((y * t * y) * t) := by group
      _ = y * (t * (y * t * y)) := by rw [hc]
  have h1 := hcent _ hu
  have h2 := Subgroup.orderOf_dvd_natCard T (T.mul_mem ht hs)
  have h3 : orderOf (t * (y * t * y)) ∣ 1 := by
    rw [← hcop.gcd_eq_one]; exact Nat.dvd_gcd h2 h1
  have h4 : t * (y * t * y) = 1 := orderOf_eq_one_iff.mp (Nat.dvd_one.mp h3)
  exact eq_inv_of_mul_eq_one_right h4

end Subgroup
