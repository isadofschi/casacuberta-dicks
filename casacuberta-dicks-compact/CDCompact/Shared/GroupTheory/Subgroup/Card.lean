/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Coset.Card
import Mathlib.Algebra.Group.Subgroup.Finite
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.PGroup
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Group
import TauCeti.Algebra.Group.Subgroup.Finite

/-!
# Orders of subgroups

* `Subgroup.card_le_two_of_unique`: a subgroup with at most one nontrivial element has order at
  most `2`.
* `Subgroup.inf_eq_bot_or_eq_left_of_prime_card`: if `|H|` is prime, `H ⊓ K` is `⊥` or `H`.
* `Subgroup.card_quotient_subgroupOf_mul_card`: `|A / H| · |H| = |A|` for `H ⊴ A`.
* `Subgroup.card_eq_two_mul_of_xor`: `|K| = 2 |H|` when `H ≤ K` has the coset `H w` as complement.
* `Subgroup.card_subgroupOf_eq_card_inf`: `|A ⊓ M|` computed inside `M`.
* Parity: `Subgroup.even_card_of_orderOf_eq_two`, `Subgroup.even_card_of_two_dvd_orderOf`,
  `Subgroup.even_card_of_le`; `Subgroup.mem_of_odd_orderOf_of_card_eq_two_mul`: odd-order
  elements lie in every subgroup of index `2`.
* `Subgroup.card_subgroupOf_of_le`; `Subgroup.exists_mem_ne_ne_of_card_eq_four`.
* Coprimality: `Subgroup.pow_card_eq_one_of_mem` (`x^|H| = 1` for `x ∈ H`),
  `Subgroup.mem_of_pow_eq_one_of_coprime_index` (`x^n = 1`, `(n, |G : N|) = 1`, `N ⊴ G` ⇒
  `x ∈ N`), `Subgroup.le_of_le_of_coprime_card` (the same inside a subgroup `M`).
* Injective homomorphisms: `Subgroup.card_comap_of_le_range`, `Subgroup.comap_lt_comap_of_le_range`,
  `Subgroup.exists_injective_range_eq_of_mulEquiv` (a subgroup isomorphic to `X` is the range of
  an embedding of `X`).
* Conjugation orbits (orbit–stabilizer for `H` acting on `x` by conjugation, with stabilizer
  `H ⊓ C(x)`): `Subgroup.exists_card_eq_mul_card_inf_centralizer`,
  `Subgroup.card_eq_ncard_mul_card_inf_centralizer`, `Subgroup.exists_conj_eq_of_card_eq`.
* `p`-groups: `IsPGroup.zpowers_of_pow_eq_one`, `IsPGroup.le_of_odd_index` (a `2`-subgroup lies
  in every normal subgroup of odd index), and `IsPGroup.exists_fixed_point_ne` (a
  `p`-group acting on a set of size `≢ 1 (mod p)` with one fixed point has another).
* `Subgroup.instFinite`: a finite group has finitely many subgroups.
-/

namespace Subgroup

variable {G : Type*} [Group G]

/-- A finite group has finitely many subgroups. -/
instance instFinite [Finite G] : Finite (Subgroup G) :=
  Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective

/-- A subgroup with at most one nontrivial element has order at most `2`. -/
theorem card_le_two_of_unique {K : Subgroup G}
    (h : ∀ x ∈ K, ∀ y ∈ K, x ≠ 1 → y ≠ 1 → x = y) : Nat.card K ≤ 2 := by
  classical
  have hinj : Function.Injective (fun x : K => decide ((x : G) = 1)) := by
    intro x y hxy
    by_cases hx : (x : G) = 1
    · have hy : (y : G) = 1 := by simpa [hx] using hxy
      exact Subtype.ext (hx.trans hy.symm)
    · have hy : (y : G) ≠ 1 := by
        intro hy; simp [hx, hy] at hxy
      exact Subtype.ext (h _ x.2 _ y.2 hx hy)
  have := Nat.card_le_card_of_injective _ hinj
  simpa using this

/-- If `|H|` is prime, `H ⊓ K` is `⊥` or `H`. -/
theorem inf_eq_bot_or_eq_left_of_prime_card {H : Subgroup G} (hp : (Nat.card H).Prime)
    (K : Subgroup G) : H ⊓ K = ⊥ ∨ H ⊓ K = H := by
  have : Finite H := Nat.finite_of_card_ne_zero hp.ne_zero
  have hdvd : Nat.card (H ⊓ K : Subgroup G) ∣ Nat.card H :=
    Subgroup.card_dvd_of_le inf_le_left
  rcases (Nat.dvd_prime hp).mp hdvd with h1 | h1
  · exact Or.inl (Subgroup.card_eq_one.mp h1)
  · exact Or.inr (Subgroup.eq_of_le_of_card_ge inf_le_left h1.ge)

theorem card_subgroupOf_eq_card_inf (A M : Subgroup G) :
    Nat.card (A.subgroupOf M) = Nat.card ↥(M ⊓ A) := by
  have : A.subgroupOf M = (M ⊓ A).subgroupOf M := by
    ext y; simp [Subgroup.mem_subgroupOf]
  rw [this]
  exact Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_left).toEquiv

/-- A subgroup containing an element of even order has even order. -/
theorem even_card_of_two_dvd_orderOf [Finite G] {H : Subgroup G} {t : G} (ht : t ∈ H)
    (h2 : 2 ∣ orderOf t) : Even (Nat.card H) :=
  even_iff_two_dvd.mpr (h2.trans (Subgroup.orderOf_dvd_natCard H ht))

/-- A subgroup containing an involution has even order. -/
theorem even_card_of_orderOf_eq_two [Finite G] {H : Subgroup G} {t : G} (ht : t ∈ H)
    (h2 : orderOf t = 2) : Even (Nat.card H) :=
  even_card_of_two_dvd_orderOf ht (by rw [h2])

/-- Overgroups of subgroups of even order have even order. -/
theorem even_card_of_le [Finite G] {H K : Subgroup G} (hle : H ≤ K) (h : Even (Nat.card H)) :
    Even (Nat.card K) :=
  even_iff_two_dvd.mpr ((even_iff_two_dvd.mp h).trans (Subgroup.card_dvd_of_le hle))

/-- Odd-order elements of `K` lie in a subgroup `H ≤ K` with `|K| = 2|H|`. -/
theorem mem_of_odd_orderOf_of_card_eq_two_mul [Finite G] {H K : Subgroup G} (hle : H ≤ K)
    (hc : Nat.card K = 2 * Nat.card H) {x : G} (hx : x ∈ K) (hodd : Odd (orderOf x)) : x ∈ H := by
  have hidx : (H.subgroupOf K).index = 2 := by
    have h := Subgroup.card_mul_index (H.subgroupOf K)
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv, hc] at h
    have hpos : 0 < Nat.card H := Nat.card_pos
    nlinarith
  have h2 := Subgroup.mul_self_mem_of_index_two hidx ⟨x, hx⟩
  rw [Subgroup.mem_subgroupOf] at h2
  have h2' : x * x ∈ H := by simpa using h2
  obtain ⟨j, hj⟩ := hodd
  have : x = (x * x) ^ (j + 1) := by
    rw [← sq, ← pow_mul, show 2 * (j + 1) = orderOf x + 1 by omega, pow_succ,
      pow_orderOf_eq_one, one_mul]
  rw [this]
  exact H.pow_mem h2' _

/-- `|A / H| · |H| = |A|` for `H ≤ A` normal in `A`. -/
theorem card_quotient_subgroupOf_mul_card {H A : Subgroup G} (hHA : H ≤ A)
    [(H.subgroupOf A).Normal] : Nat.card (A ⧸ H.subgroupOf A) * Nat.card H = Nat.card A := by
  have := Subgroup.card_eq_card_quotient_mul_card_subgroup (H.subgroupOf A)
  rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hHA).toEquiv] at this
  exact this.symm

/-- If `H ≤ K` and `w ∈ K` with `b w ∈ H` xor `b ∈ H` for all `b ∈ K`, then `|K| = 2 |H|`. -/
theorem card_eq_two_mul_of_xor [Finite G] {H K : Subgroup G} (hHK : H ≤ K) {w : G} (hw : w ∈ K)
    (hx : ∀ b ∈ K, Xor (b * w ∈ H) (b ∈ H)) : Nat.card K = 2 * Nat.card H := by
  have hidx : (H.subgroupOf K).index = 2 := by
    rw [Subgroup.index_eq_two_iff]
    refine ⟨⟨w, hw⟩, fun b => ?_⟩
    simp only [Subgroup.mem_subgroupOf, Subgroup.coe_mul]
    exact hx b b.2
  have h := Subgroup.card_mul_index (H.subgroupOf K)
  rw [hidx, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hHK).toEquiv] at h
  omega

theorem card_subgroupOf_of_le {A B : Subgroup G} (h : A ≤ B) :
    Nat.card (A.subgroupOf B) = Nat.card A :=
  Nat.card_congr (Subgroup.subgroupOfEquivOfLe h).toEquiv

/-! ### Coprimality -/

theorem pow_card_eq_one_of_mem {H : Subgroup G} {x : G} (hx : x ∈ H) : x ^ Nat.card H = 1 := by
  have h : (⟨x, hx⟩ : H) ^ Nat.card H = 1 := pow_card_eq_one'
  have h' := congrArg Subtype.val h
  rwa [Subgroup.coe_pow, Subgroup.coe_one] at h'

/-- `x^n = 1` with `n` prime to the index of a normal subgroup `N` puts `x` in `N`. -/
theorem mem_of_pow_eq_one_of_coprime_index {N : Subgroup G} [N.Normal] {x : G} {n : ℕ}
    (hx : x ^ n = 1) (hc : Nat.Coprime n N.index) : x ∈ N := by
  have h1 : (x : G ⧸ N) ^ n = 1 := by rw [← QuotientGroup.mk_pow, hx]; rfl
  have h2 : (x : G ⧸ N) ^ N.index = 1 := by rw [Subgroup.index]; exact pow_card_eq_one'
  have h3 := pow_gcd_eq_one.mpr ⟨h1, h2⟩
  rw [hc, pow_one] at h3
  exact (QuotientGroup.eq_one_iff x).mp h3

/-- `H ≤ M`, `C ⊴ M` of index `k`, `(|H|, k) = 1` ⇒ `H ≤ C`. -/
theorem le_of_le_of_coprime_card [Finite G] {H M C : Subgroup G} (hHM : H ≤ M) (hCM : C ≤ M)
    (hn : (C.subgroupOf M).Normal) {k : ℕ} (hk : Nat.card M = k * Nat.card C)
    (hc : Nat.Coprime (Nat.card H) k) : H ≤ C := by
  intro x hx
  have hidx : (C.subgroupOf M).index = k := by
    have h := Subgroup.card_mul_index (C.subgroupOf M)
    rw [card_subgroupOf_of_le hCM, hk, mul_comm k] at h
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h
  have hm : (⟨x, hHM hx⟩ : M) ∈ C.subgroupOf M := by
    refine mem_of_pow_eq_one_of_coprime_index (n := Nat.card H) ?_ (hidx ▸ hc)
    exact Subtype.ext (by simpa using pow_card_eq_one_of_mem hx)
  exact Subgroup.mem_subgroupOf.mp hm

/-! ### Injective homomorphisms -/

section Injective

variable {G' : Type*} [Group G'] (ι : G' →* G)

theorem card_comap_of_le_range (hι : Function.Injective ι) {A : Subgroup G} (hA : A ≤ ι.range) :
    Nat.card (A.comap ι) = Nat.card A := by
  conv_rhs => rw [← Subgroup.map_comap_eq_self hA]
  exact (Subgroup.card_map_of_injective hι).symm

theorem comap_lt_comap_of_le_range {A B : Subgroup G} (hAB : A < B) (hB : B ≤ ι.range) :
    A.comap ι < B.comap ι := by
  refine lt_of_le_of_ne (Subgroup.comap_mono hAB.le) fun h => hAB.ne ?_
  rw [← Subgroup.map_comap_eq_self (hAB.le.trans hB), h, Subgroup.map_comap_eq_self hB]

end Injective

/-- `M ≅ X` gives an embedding `X ↪ G` with range `M`. -/
theorem exists_injective_range_eq_of_mulEquiv {X : Type*} [Group X] {M : Subgroup G}
    (e : M ≃* X) : ∃ ι : X →* G, Function.Injective ι ∧ ι.range = M := by
  refine ⟨M.subtype.comp e.symm.toMonoidHom, M.subtype_injective.comp e.symm.injective, ?_⟩
  rw [MonoidHom.range_comp, MonoidHom.range_eq_top.mpr e.symm.surjective,
    ← MonoidHom.range_eq_map, Subgroup.range_subtype]

/-! ### Conjugation orbits -/

/-- Orbit–stabilizer for conjugation: `|H| = o · |H ∩ C(x)|` with `o ≤ |T|` when `x^H ⊆ T`. -/
theorem exists_card_eq_mul_card_inf_centralizer [Finite G] (H : Subgroup G) (x : G) (T : Set G)
    (hT : ∀ h ∈ H, h * x * h⁻¹ ∈ T) :
    ∃ o, o ≤ T.ncard ∧ Nat.card H = o * Nat.card ↥(H ⊓ Subgroup.centralizer {x}) := by
  letI : MulAction H G := MulAction.compHom G (MulAut.conj.comp H.subtype)
  have hsmul : ∀ (h : H) (y : G), h • y = (h : G) * y * (h : G)⁻¹ := fun _ _ => rfl
  refine ⟨(MulAction.orbit H x).ncard, ?_, ?_⟩
  · apply Set.ncard_le_ncard _ (Set.toFinite _)
    rintro _ ⟨h, rfl⟩
    exact hT h h.2
  · have hstab : (MulAction.stabilizer H x).map H.subtype = H ⊓ Subgroup.centralizer {x} := by
      ext y
      simp only [Subgroup.mem_map, MulAction.mem_stabilizer_iff, Subgroup.mem_inf,
        Subgroup.mem_centralizer_singleton_iff, hsmul, Subgroup.coe_subtype]
      constructor
      · rintro ⟨h, hh, rfl⟩
        refine ⟨h.2, ?_⟩
        calc (h : G) * x = h * x * (h : G)⁻¹ * h := by group
          _ = x * h := by rw [hh]
      · rintro ⟨hy, hc⟩
        refine ⟨⟨y, hy⟩, ?_, rfl⟩
        show y * x * y⁻¹ = x
        rw [hc.eq]; group
    have h1 := (MulAction.stabilizer H x).card_mul_index
    rw [MulAction.index_stabilizer, ← Nat.card_coe_set_eq,
      ← Subgroup.card_map_of_injective H.subtype_injective, hstab] at h1
    rw [← h1, mul_comm, Nat.card_coe_set_eq]

/-- Orbit–stabilizer for conjugation with the orbit known exactly: `|H| = |T| · |H ∩ C(x)|`. -/
theorem card_eq_ncard_mul_card_inf_centralizer [Finite G] (H : Subgroup G) (x : G) (T : Set G)
    (hT : ∀ y, y ∈ T ↔ ∃ h ∈ H, h * x * h⁻¹ = y) :
    Nat.card H = T.ncard * Nat.card ↥(H ⊓ Subgroup.centralizer {x}) := by
  letI : MulAction H G := MulAction.compHom G (MulAut.conj.comp H.subtype)
  have hsmul : ∀ (h : H) (y : G), h • y = (h : G) * y * (h : G)⁻¹ := fun _ _ => rfl
  have horb : MulAction.orbit H x = T := by
    ext y
    rw [hT, MulAction.mem_orbit_iff]
    constructor
    · rintro ⟨h, rfl⟩; exact ⟨h, h.2, rfl⟩
    · rintro ⟨h, hh, rfl⟩; exact ⟨⟨h, hh⟩, rfl⟩
  have hstab : (MulAction.stabilizer H x).map H.subtype = H ⊓ Subgroup.centralizer {x} := by
    ext y
    simp only [Subgroup.mem_map, MulAction.mem_stabilizer_iff, Subgroup.mem_inf,
      Subgroup.mem_centralizer_singleton_iff, hsmul, Subgroup.coe_subtype]
    constructor
    · rintro ⟨h, hh, rfl⟩
      refine ⟨h.2, ?_⟩
      calc (h : G) * x = h * x * (h : G)⁻¹ * h := by group
        _ = x * h := by rw [hh]
    · rintro ⟨hy, hc⟩
      refine ⟨⟨y, hy⟩, ?_, rfl⟩
      show y * x * y⁻¹ = x
      rw [hc.eq]; group
  have h1 := (MulAction.stabilizer H x).card_mul_index
  rw [MulAction.index_stabilizer, ← Nat.card_coe_set_eq,
    ← Subgroup.card_map_of_injective H.subtype_injective, hstab, horb] at h1
  rw [← h1, mul_comm, Nat.card_coe_set_eq]

/-- If the conjugation orbit of `x` under `H` lies in `T` and `|H| = |T| |C_H(x)|`, the orbit
is all of `T`. -/
theorem exists_conj_eq_of_card_eq [Finite G] (H : Subgroup G) (x : G) (T : Set G)
    (hT : ∀ h ∈ H, h * x * h⁻¹ ∈ T)
    (hcard : Nat.card H = T.ncard * Nat.card ↥(H ⊓ Subgroup.centralizer {x}))
    {y : G} (hy : y ∈ T) : ∃ h ∈ H, h * x * h⁻¹ = y := by
  letI : MulAction H G := MulAction.compHom G (MulAut.conj.comp H.subtype)
  have hsmul : ∀ (h : H) (z : G), h • z = (h : G) * z * (h : G)⁻¹ := fun _ _ => rfl
  have hsub : MulAction.orbit H x ⊆ T := by
    rintro _ ⟨h, rfl⟩; exact hT h h.2
  have hstab : (MulAction.stabilizer H x).map H.subtype = H ⊓ Subgroup.centralizer {x} := by
    ext z
    simp only [Subgroup.mem_map, MulAction.mem_stabilizer_iff, Subgroup.mem_inf,
      Subgroup.mem_centralizer_singleton_iff, hsmul, Subgroup.coe_subtype]
    constructor
    · rintro ⟨h, hh, rfl⟩
      refine ⟨h.2, ?_⟩
      calc (h : G) * x = h * x * (h : G)⁻¹ * h := by group
        _ = x * h := by rw [hh]
    · rintro ⟨hz, hc⟩
      refine ⟨⟨z, hz⟩, ?_, rfl⟩
      show z * x * z⁻¹ = x
      rw [hc.eq]; group
  have h1 := (MulAction.stabilizer H x).card_mul_index
  rw [MulAction.index_stabilizer, ← Subgroup.card_map_of_injective H.subtype_injective, hstab,
    hcard] at h1
  have hpos : 0 < Nat.card ↥(H ⊓ Subgroup.centralizer {x}) := Nat.card_pos
  have heq : (MulAction.orbit H x).ncard = T.ncard := by
    rw [← Nat.card_coe_set_eq] at h1 ⊢
    nlinarith [h1]
  have := Set.eq_of_subset_of_ncard_le hsub (by rw [heq]) (Set.toFinite _)
  rw [← this] at hy
  obtain ⟨h, rfl⟩ := hy
  exact ⟨h, h.2, rfl⟩

/-- A subgroup of order `4` has an element outside any two given ones. -/
theorem exists_mem_ne_ne_of_card_eq_four {V : Subgroup G} (hV : Nat.card V = 4) (a b : G) :
    ∃ u ∈ V, u ≠ a ∧ u ≠ b := by
  by_contra h
  push Not at h
  have hsub : (V : Set G) ⊆ {a, b} := by
    intro u hu
    by_cases hua : u = a
    · exact Or.inl hua
    · exact Or.inr (h u hu hua)
  have h1 := Set.ncard_le_ncard hsub (Set.toFinite _)
  have h2 : ({a, b} : Set G).ncard ≤ 2 := by
    have := Set.ncard_insert_le a {b}
    rw [Set.ncard_singleton] at this
    exact this
  rw [← Nat.card_coe_set_eq, SetLike.coe_sort_coe, hV] at h1
  omega

end Subgroup

namespace IsPGroup

variable {G : Type*} [Group G]

theorem zpowers_of_pow_eq_one {p : ℕ} [hp : Fact p.Prime] (y : G) (h : y ^ p = 1) :
    IsPGroup p (Subgroup.zpowers y) := by
  have hd := orderOf_dvd_of_pow_eq_one h
  rcases (Nat.dvd_prime hp.out).mp hd with h1 | h1
  · exact IsPGroup.of_card (n := 0) (by rw [Nat.card_zpowers, h1, pow_zero])
  · exact IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, h1, pow_one])

/-- A `p`-group acting on a finite set of size `≢ 1 (mod p)` with a fixed point `a0` has another
fixed point. -/
theorem exists_fixed_point_ne {A α : Type*} [Group A] [MulAction A α] [Finite α] {p : ℕ}
    [Fact p.Prime] (hA : IsPGroup p A) (a0 : α) (h0 : ∀ g : A, g • a0 = a0)
    (h : ¬ Nat.card α ≡ 1 [MOD p]) : ∃ a, a ≠ a0 ∧ ∀ g : A, g • a = a := by
  by_contra hne
  push Not at hne
  have hfix : MulAction.fixedPoints A α = {a0} := by
    ext a
    rw [MulAction.mem_fixedPoints, Set.mem_singleton_iff]
    constructor
    · intro ha
      by_contra hne'
      obtain ⟨g, hg⟩ := hne a hne'
      exact hg (ha g)
    · rintro rfl; exact h0
  have := hA.card_modEq_card_fixedPoints α
  have h1 : Nat.card ({a0} : Set α) = 1 := by simp
  rw [hfix, h1] at this
  exact h this

/-- A `2`-subgroup lies in every normal subgroup of odd index. -/
theorem le_of_odd_index [Finite G] {P E : Subgroup G} [E.Normal] (hP : IsPGroup 2 P)
    (hE : Odd E.index) : P ≤ E := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hmap := hP.map (QuotientGroup.mk' E)
  obtain ⟨n, hn⟩ := hmap.exists_card_eq
  have hdvd : Nat.card (P.map (QuotientGroup.mk' E)) ∣ E.index := by
    rw [Subgroup.index_eq_card]; exact Subgroup.card_subgroup_dvd_card _
  have hn0 : n = 0 := by
    by_contra h0
    rw [hn] at hdvd
    exact (Nat.not_even_iff_odd.mpr hE) (even_iff_two_dvd.mpr ((dvd_pow_self 2 h0).trans hdvd))
  rw [hn0, pow_zero] at hn
  have hbot := Subgroup.card_eq_one.mp hn
  rw [Subgroup.map_eq_bot_iff, QuotientGroup.ker_mk'] at hbot
  exact hbot

end IsPGroup
