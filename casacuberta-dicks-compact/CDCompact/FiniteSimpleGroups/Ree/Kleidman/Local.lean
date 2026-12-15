/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Main
import CDCompact.FiniteSimpleGroups.Ree.Std.Torus
import CDCompact.Shared.GroupTheory.Subgroup.Commute
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer

/-!
# [Kl, Prop 6.3]: the local maximal subgroups of `²G₂(q)`

Abstract form, on a group `G` with the Ree facts `ReeAx G m`, Ward's tori (`TorusFacts`),
Janko–Thompson's Theorem A for all involutions (`ReeJTA`) and `ReeEightNotCoatom`
("`N(E)`, `|E| = 8`, is not maximal"; [Kl] uses the subfield subgroup `²G₂(3) ⊇ N(E)`; proved
for `²G₂(q)` in `Eight.lean`).

`localRow`: let `M` be a coatom with `M ≤ N(P)` for a nontrivial `p`-subgroup `P`. Then `M` is
one of rows 1–4 of `ReeMaxCover` (`ReeLocalRow`):
* `p = 3` (`row_of_three`): `P` lies in a conjugate of the TI Sylow `U`, so `N(P) ≤ N(U^g)`;
* `p = 2` (`row_of_two`): `P` lies in an elementary abelian Sylow `2` (order `8`); `|P| = 2` gives
  `C(t)`, `|P| = 4` gives `N(V)`, `|P| = 8` contradicts `ReeEightNotCoatom`;
* `p ∣ q² − q + 1` (`row_of_torus`): `P` lies in a conjugate of Ward's torus `A`, `C(P) = A`, so
  `N(P) ≤ N(A)`;
* otherwise (`row_of_odd`, `p ≠ 2, 3`, so `p ∣ q² − 1`): `P` centralizes an involution `t`
  (Sylow); by JT Theorem A every involution of `C(P)` is central in `C(P)`, so the involutions of
  `C(P)` generate a nontrivial elementary abelian `2`-group `Ω` normalized by `M`; reduce to `p = 2`.
In every case the overgroup has order `< |G|`, so no simplicity of `G` is needed.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono
  mem_conjugateBy mul_comm_of_mem_conjugateBy normalizer_conjugateBy normalizer_le_conjugateBy_of_le_conjugateBy
  normalizer_le_normalizer_of_TI)
open TauCeti CDCompact.RankOne CDCompact.ReeRep CDCompact.ReeStdProof
open scoped Pointwise

namespace CDCompact.ReeKleidman

variable {G : Type} [Group G] {m : ℕ}

/-- Rows 1–4 of `ReeMaxCover` (the local rows of [Kl, Thm C]). -/
def ReeLocalRow (m : ℕ) (M : Subgroup G) : Prop :=
  (∃ P : Subgroup G, Nat.card P = (3 ^ (2 * m + 1)) ^ 3 ∧ M = Subgroup.normalizer (P : Set G)) ∨
  (∃ t : G, orderOf t = 2 ∧ M = Subgroup.centralizer {t}) ∨
  (∃ V : Subgroup G, Nat.card V = 4 ∧ (∀ v ∈ V, v ^ 2 = 1) ∧ M = Subgroup.normalizer (V : Set G)) ∨
  (∃ A : Subgroup G, (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) ∧
    (Nat.card A = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 ∨
      Nat.card A = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) ∧ M = Subgroup.normalizer (A : Set G))

/-- **Janko–Thompson, Theorem A** ([JT], vendored `JTHyp.jt_theoremA_of_ne_two`), for every
involution: `C(x) ≤ C(t)` for `1 ≠ x ∈ C(t)` of order prime to `6`. -/
def ReeJTA (G : Type) [Group G] : Prop :=
  ∀ t : G, orderOf t = 2 → ∀ x ∈ Subgroup.centralizer {t}, x ≠ 1 →
    Nat.Coprime (orderOf x) 6 → Subgroup.centralizer {x} ≤ Subgroup.centralizer {t}

/-- The normalizer of a subgroup of order `8` (a Sylow `2`-subgroup, `2³:7:3`) is not a maximal
subgroup ([Kl, Prop 6.3, Case 2]: for `q ≥ 27` it lies in a subfield subgroup `²G₂(3)`; proved
for `²G₂(q)` as `reeEightNotCoatomExt`). -/
def ReeEightNotCoatom (G : Type) [Group G] : Prop :=
  ∀ E : Subgroup G, Nat.card E = 8 → ¬ IsCoatom (Subgroup.normalizer (E : Set G))

/-! ### General helpers -/

lemma coatom_eq_of_le [Finite G] {M X : Subgroup G} (hM : IsCoatom M) (hle : M ≤ X)
    (hX : Nat.card X < Nat.card G) : M = X := by
  rcases hM.le_iff.mp hle with h | h
  · rw [h, Subgroup.card_top] at hX; exact absurd hX (lt_irrefl _)
  · exact h.symm

/-! ### Orders -/

section Orders

variable (hA : ReeAx G m)
include hA

lemma rq_ge_27 : 27 ≤ rq m := by
  have h1 := hA.one_le
  calc 27 = 3 ^ 3 := by norm_num
    _ ≤ 3 ^ (2 * m + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)

lemma lt_card_G {x : ℕ} (hx : x < rq m ^ 3) : x < Nat.card G := by
  have hq := rq_ge_27 hA
  rw [hA.card_G]
  calc x < rq m ^ 3 := hx
    _ ≤ rq m ^ 3 * (rq m ^ 3 + 1) := Nat.le_mul_of_pos_right _ (by positivity)
    _ ≤ rq m ^ 3 * (rq m ^ 3 + 1) * (rq m - 1) := Nat.le_mul_of_pos_right _ (by omega)

lemma card_C_lt : rq m * (rq m ^ 2 - 1) < rq m ^ 3 := by
  have hq := rq_ge_27 hA
  set q := rq m
  obtain ⟨r, hr⟩ : ∃ r, q ^ 2 = r + 1 := ⟨q ^ 2 - 1, by have : 1 ≤ q ^ 2 := (Nat.one_le_pow _ _ (by omega)); omega⟩
  rw [hr, Nat.add_sub_cancel]
  calc q * r < q * r + q := Nat.lt_add_of_pos_right (by omega)
    _ = q * (r + 1) := by ring
    _ = q ^ 3 := by rw [← hr]; ring

lemma cube_ge : 729 * rq m ≤ rq m ^ 3 := by
  have hq := rq_ge_27 hA
  have h1 : 27 * 27 ≤ rq m * rq m := Nat.mul_le_mul hq hq
  calc 729 * rq m = (27 * 27) * rq m := by norm_num
    _ ≤ (rq m * rq m) * rq m := Nat.mul_le_mul_right _ h1
    _ = rq m ^ 3 := by ring

lemma six_lt_cube : 6 * (rq m + 1) < rq m ^ 3 := by
  have hq := rq_ge_27 hA
  have := cube_ge hA
  omega

lemma card_B_lt : rq m ^ 3 * (rq m - 1) < Nat.card G := by
  have hq := rq_ge_27 hA
  rw [hA.card_G]
  have hpos : 0 < rq m ^ 3 * (rq m - 1) := Nat.mul_pos (by positivity) (by omega)
  calc rq m ^ 3 * (rq m - 1) < rq m ^ 3 * (rq m - 1) * (rq m ^ 3 + 1) :=
        lt_mul_of_one_lt_right hpos (by have : 0 < rq m ^ 3 := (by positivity); omega)
    _ = rq m ^ 3 * (rq m ^ 3 + 1) * (rq m - 1) := by ring

end Orders

/-! ### `p = 2` -/

/-- **Case `r = 2`** of [Kl, Prop 6.3]. -/
theorem row_of_two (hA : ReeAx G m) (h8 : ReeEightNotCoatom G) {M P : Subgroup G}
    (hM : IsCoatom M) (hP : P ≠ ⊥) (hP2 : IsPGroup 2 P) (hMP : M ≤ Subgroup.normalizer (P : Set G)) :
    ReeLocalRow m M := by
  haveI := hA.finite
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨E₀, hE₀, hE₀2⟩ := hA.elem8
  obtain ⟨k, hk, hk2⟩ := hA.card_eq_eight_mul
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 2) (St := ⊤) (P := E₀) (Q := P) le_top
    (IsPGroup.of_card (n := 3) (by rw [hE₀]; norm_num)) (k := k)
    (by rw [Subgroup.card_top, hk, hE₀]) hk2 hP2 le_top
  have hsq : ∀ v ∈ P, v ^ 2 = 1 := by
    intro v hv
    have h1 := hE₀2 _ (mem_conjugateBy.mp (hg hv))
    have : v = g * (g⁻¹ * v * g) * g⁻¹ := by group
    rw [this, conj_pow, h1, mul_one, mul_inv_cancel]
  have hdvd : Nat.card P ∣ 2 ^ 3 := by
    have := Subgroup.card_dvd_of_le hg
    rw [card_conjugateBy, hE₀] at this
    norm_num; exact this
  obtain ⟨i, hi, hPi⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hdvd
  have hcG := hA.card_G
  interval_cases i
  · exact absurd (Subgroup.eq_bot_of_card_eq P (by rw [hPi, pow_zero])) hP
  · -- `|P| = 2`: `N(P) = C(t)`
    right; left
    obtain ⟨⟨t, ht⟩, ht1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hP
    have ht1' : t ≠ 1 := fun h => ht1 (Subtype.ext h)
    have hto : orderOf t = 2 := orderOf_eq_prime (hsq t ht) ht1'
    have hzP : Subgroup.zpowers t = P :=
      Subgroup.eq_of_le_of_card_ge (Subgroup.zpowers_le.mpr ht)
        (by rw [Nat.card_zpowers, hto, hPi, pow_one])
    have hNC : Subgroup.normalizer (P : Set G) = Subgroup.centralizer {t} := by
      rw [← hzP]; exact (centralizer_eq_normalizer_of_involution hto).symm
    set D := hA.invData
    obtain ⟨g', hg'⟩ := D.conj t hto
    have ht' : t = g'⁻¹ * D.x₀ * g' := by rw [← hg']; group
    have hcard : Nat.card (Subgroup.centralizer {t}) = rq m * (rq m ^ 2 - 1) := by
      rw [ht', centralizer_conj]
      exact (card_conjugateBy _ _).trans D.card_C
    refine ⟨t, hto, coatom_eq_of_le hM (hNC ▸ hMP) ?_⟩
    rw [hcard]
    exact lt_card_G hA (card_C_lt hA)
  · -- `|P| = 4`: `N(V)`
    right; right; left
    have hP4 : Nat.card P = 4 := by rw [hPi]; norm_num
    refine ⟨P, hP4, hsq, coatom_eq_of_le hM hMP ?_⟩
    set D := hA.invData
    obtain ⟨F⟩ := exists_fourData hA D
    have hV4 : Subgroup.IsFourGroup P := ⟨hP4, fun v hv => by rw [← sq]; exact hsq v hv⟩
    obtain ⟨g', hg'⟩ := D.four_conj F.four_VL hV4
    rw [hg', show conjugateBy g' F.VL = conjugateBy g' F.VL from rfl, normalizer_conjugateBy, card_conjugateBy,
      F.card_nrm_VL hA]
    exact lt_card_G hA (six_lt_cube hA)
  · -- `|P| = 8`: excluded by `ReeEightNotCoatom`
    exfalso
    have hP8 : Nat.card P = 8 := by rw [hPi]; norm_num
    apply h8 P hP8
    have heq : M = Subgroup.normalizer (P : Set G) := coatom_eq_of_le hM hMP (by
      rw [card_nrm_eight hA P hP8]
      have hq := rq_ge_27 hA
      have := cube_ge hA
      exact lt_card_G hA (by omega))
    exact heq ▸ hM

/-! ### `p = 3` -/

/-- **Case `r = 3`** of [Kl, Prop 6.3]: `N(P) ≤ N(U^g)` (TI Sylow `3`). -/
theorem row_of_three (hA : ReeAx G m) {M P : Subgroup G} (hM : IsCoatom M) (hP : P ≠ ⊥)
    (hP3 : IsPGroup 3 P) (hMP : M ≤ Subgroup.normalizer (P : Set G)) : ReeLocalRow m M := by
  haveI := hA.finite
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  left
  obtain ⟨U, T, hU, hB, -, hTI, -⟩ := hA.borel
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 3) (St := ⊤) (P := U) (Q := P) le_top
    (IsPGroup.of_card (n := 3 * (2 * m + 1)) (by rw [hU, rq, ← pow_mul, mul_comm]))
    (k := ((rq m) ^ 3 + 1) * (rq m - 1))
    (by rw [Subgroup.card_top, hA.card_G, hU]; ring) (not_three_dvd m) hP3 le_top
  have hN : Subgroup.normalizer (P : Set G) ≤ conjugateBy g (Subgroup.normalizer (U : Set G)) :=
    normalizer_le_conjugateBy_of_le_conjugateBy
      (fun P' hP' hP'1 => normalizer_le_normalizer_of_TI hTI hP' hP'1) g hg hP
  refine ⟨conjugateBy g U, by rw [card_conjugateBy, hU], ?_⟩
  rw [normalizer_conjugateBy]
  refine coatom_eq_of_le hM (hMP.trans hN) ?_
  rw [card_conjugateBy, hB]
  exact card_B_lt hA

/-! ### `p ∣ q² − q + 1`: the tori -/

/-- **Case `r ∣ q² − q + 1`** of [Kl, Prop 6.3], for one of Ward's tori `A` of order `N`. -/
theorem row_of_torus [Finite G] {N k : ℕ} (hTF : TorusFacts G N) {p : ℕ} (hp : p.Prime)
    (hpN : p ∣ N) (hG : Nat.card G = N * k) (hpk : ¬ p ∣ k) (h6 : 6 < k) {M P : Subgroup G}
    (hM : IsCoatom M) (hP : P ≠ ⊥) (hPp : IsPGroup p P) (hMP : M ≤ Subgroup.normalizer (P : Set G)) :
    ∃ A : Subgroup G, (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) ∧ Nat.card A = N ∧ M = Subgroup.normalizer (A : Set G) := by
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨A, W, hc, hN, hC, -, hW6, -, hn, -⟩ := hTF
  have hN0 : N ≠ 0 := by rw [← hN]; exact Nat.card_pos.ne'
  obtain ⟨S⟩ : Nonempty (Sylow p A) := inferInstance
  set R := (S : Subgroup A).map A.subtype
  have hR : Nat.card R = p ^ N.factorization p := by
    rw [Subgroup.card_map_of_injective A.subtype_injective, Sylow.card_eq_multiplicity, hN]
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := p) (St := ⊤) (P := R) (Q := P) le_top
    (IsPGroup.of_card hR) (k := ordCompl[p] N * k)
    (by rw [Subgroup.card_top, hG, hR, ← mul_assoc, Nat.ordProj_mul_ordCompl_eq_self])
    (by
      intro hd
      rcases (Nat.Prime.dvd_mul hp).mp hd with h | h
      · exact Nat.not_dvd_ordCompl hp hN0 h
      · exact hpk h)
    hPp le_top
  have hPA : P ≤ conjugateBy g A := hg.trans (conjugateBy_mono (Subgroup.map_subtype_le _))
  have hNP : Subgroup.normalizer (P : Set G) ≤ conjugateBy g (Subgroup.normalizer (A : Set G)) :=
    normalizer_le_conjugateBy_of_le_conjugateBy
      (fun P' hP' hP'1 => Subgroup.normalizer_le_normalizer_of_centralizer_eq hc hC hP' hP'1) g hPA hP
  -- `|N(A)| ≤ 6 |A|`
  have hWN : W ≤ Subgroup.normalizer (A : Set G) := hn ▸ le_sup_right
  have hcardle : Nat.card (Subgroup.normalizer (A : Set G)) ≤ 6 * N := by
    have hset := Subgroup.coe_mul_of_left_le_normalizer_right W A hWN
    have hs : ((Subgroup.normalizer (A : Set G) : Subgroup G) : Set G) = (W : Set G) * (A : Set G) := by
      rw [hn, sup_comm, hset]
    have h1 : Nat.card (Subgroup.normalizer (A : Set G)) = Nat.card (((W : Set G) * (A : Set G) : Set G)) := by
      rw [← hs]; rfl
    rw [h1]
    calc _ ≤ Nat.card (W : Set G) * Nat.card (A : Set G) := Set.natCard_mul_le
      _ = 6 * N := by
        show Nat.card W * Nat.card A = 6 * N
        rw [hW6, hN]
  refine ⟨conjugateBy g A, mul_comm_of_mem_conjugateBy hc g, by rw [card_conjugateBy, hN], ?_⟩
  rw [normalizer_conjugateBy]
  refine coatom_eq_of_le hM (hMP.trans hNP) ?_
  rw [card_conjugateBy, hG]
  have hNpos : 0 < N := Nat.pos_of_ne_zero hN0
  nlinarith

/-! ### `p ≠ 2, 3`, `p ∤ q² − q + 1`: reduction to `p = 2` via JT Theorem A -/

lemma card_G_eq_C_mul (q : ℕ) (hq : 1 ≤ q) :
    q ^ 3 * (q ^ 3 + 1) * (q - 1) = q * (q ^ 2 - 1) * (q ^ 2 * (q ^ 2 - q + 1)) := by
  have h2 : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ hq
  have h3 : q ≤ q ^ 2 := Nat.le_self_pow two_ne_zero q
  zify [hq, h2, h3]
  ring

/-- **Case `r` odd, `r ∣ q² − 1`** of [Kl, Prop 6.3] (reduced to `r = 2` by JT Theorem A). -/
theorem row_of_odd (hA : ReeAx G m) (h8 : ReeEightNotCoatom G) (hJT : ReeJTA G) {p : ℕ}
    (hp : p.Prime) (hp2 : p ≠ 2) (hp3 : p ≠ 3) (hpqq : ¬ p ∣ qq m) {M P : Subgroup G}
    (hM : IsCoatom M) (hP : P ≠ ⊥) (hPp : IsPGroup p P) (hMP : M ≤ Subgroup.normalizer (P : Set G)) :
    ReeLocalRow m M := by
  haveI := hA.finite
  haveI : Fact p.Prime := ⟨hp⟩
  set D := hA.invData
  set C := Subgroup.centralizer ({D.x₀} : Set G)
  have hq1 : 1 ≤ rq m := Nat.one_le_pow _ _ (by norm_num)
  -- `P` centralizes a conjugate `t` of `x₀`
  have hGC : Nat.card G = Nat.card C * (rq m ^ 2 * qq m) := by
    rw [hA.card_G, D.card_C, card_G_eq_C_mul _ hq1]; rfl
  have hpk : ¬ p ∣ rq m ^ 2 * qq m := by
    intro hd
    rcases (Nat.Prime.dvd_mul hp).mp hd with h | h
    · rw [rq, ← pow_mul] at h
      exact hp3 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp (hp.dvd_of_dvd_pow h))
    · exact hpqq h
  have hC0 : Nat.card C ≠ 0 := Nat.card_pos.ne'
  obtain ⟨S⟩ : Nonempty (Sylow p C) := inferInstance
  set R := (S : Subgroup C).map C.subtype
  have hR : Nat.card R = p ^ (Nat.card C).factorization p := by
    rw [Subgroup.card_map_of_injective C.subtype_injective, Sylow.card_eq_multiplicity]
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := p) (St := ⊤) (P := R) (Q := P) le_top
    (IsPGroup.of_card hR) (k := ordCompl[p] (Nat.card C) * (rq m ^ 2 * qq m))
    (by rw [Subgroup.card_top, hGC, hR, ← mul_assoc (p ^ _), Nat.ordProj_mul_ordCompl_eq_self])
    (by
      intro hd
      rcases (Nat.Prime.dvd_mul hp).mp hd with h | h
      · exact Nat.not_dvd_ordCompl hp hC0 h
      · exact hpk h)
    hPp le_top
  have hPC : P ≤ conjugateBy g C := hg.trans (conjugateBy_mono (Subgroup.map_subtype_le _))
  set t := g * D.x₀ * g⁻¹ with ht
  have hto : orderOf t = 2 := by rw [ht, orderOf_conj, D.ord]
  have hPt : ∀ y ∈ P, y * t = t * y := by
    intro y hy
    have h1 := mem_conjugateBy.mp (hPC hy)
    have h2 : (g⁻¹ * y * g) * D.x₀ = D.x₀ * (g⁻¹ * y * g) :=
      (Subgroup.mem_centralizer_singleton_iff.mp h1).eq
    calc y * t = g * ((g⁻¹ * y * g) * D.x₀) * g⁻¹ := by rw [ht]; group
      _ = g * (D.x₀ * (g⁻¹ * y * g)) * g⁻¹ := by rw [h2]
      _ = t * y := by rw [ht]; group
  -- an element `x ≠ 1` of `P`, of order prime to `6`
  obtain ⟨⟨x, hx⟩, hx1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hP
  have hx1' : x ≠ 1 := fun h => hx1 (Subtype.ext h)
  have hcop : Nat.Coprime (orderOf x) 6 := by
    obtain ⟨n, hn⟩ := hPp ⟨x, hx⟩
    have hxn : x ^ (p ^ n) = 1 := by
      have := congrArg Subtype.val hn
      simpa using this
    have hp6 : Nat.Coprime p 6 := by
      rw [hp.coprime_iff_not_dvd]
      intro h6
      rcases (Nat.Prime.dvd_mul hp).mp (show p ∣ 2 * 3 by simpa using h6) with h | h
      · exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h)
      · exact hp3 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp h)
    exact (Nat.Coprime.pow_left n hp6).coprime_dvd_left (orderOf_dvd_of_pow_eq_one hxn)
  -- `CP = C(P)`; its involutions are central in it
  set CP := Subgroup.centralizer (P : Set G)
  have hcentral : ∀ s ∈ CP, orderOf s = 2 → ∀ c ∈ CP, c * s = s * c := by
    intro s hs hs2 c hc
    have hxs : x ∈ Subgroup.centralizer {s} :=
      Subgroup.mem_centralizer_singleton_iff.mpr
        (Subgroup.mem_centralizer_iff.mp hs x hx)
    have hle := hJT s hs2 x hxs hx1' hcop
    have hcx : c ∈ Subgroup.centralizer {x} :=
      Subgroup.centralizer_le (by simpa using hx) hc
    exact ((Subgroup.mem_centralizer_singleton_iff.mp (hle hcx)).eq)
  set Ω := Subgroup.closure {s : G | s ∈ CP ∧ orderOf s = 2}
  have hΩZ : Ω ≤ CP ⊓ Subgroup.centralizer (CP : Set G) := by
    rw [Subgroup.closure_le]
    rintro s ⟨hs, hs2⟩
    exact ⟨hs, Subgroup.mem_centralizer_iff.mpr (hcentral s hs hs2)⟩
  have hsqΩ : ∀ y ∈ Ω, y ^ 2 = 1 := by
    intro y hy
    induction hy using Subgroup.closure_induction with
    | mem s hs => rw [← hs.2]; exact pow_orderOf_eq_one s
    | one => exact one_pow 2
    | mul a b ha hb iha ihb =>
      have hab : Commute a b :=
        (Subgroup.mem_centralizer_iff.mp (hΩZ hb).2 a (hΩZ ha).1)
      rw [hab.mul_pow, iha, ihb, one_mul]
    | inv a ha iha => rw [inv_pow, iha, inv_one]
  have hΩ2 : IsPGroup 2 Ω := fun y => ⟨1, Subtype.ext (by
    simp only [pow_one, Subgroup.coe_pow, OneMemClass.coe_one]; exact hsqΩ y y.2)⟩
  have htCP : t ∈ CP := by
    rw [Subgroup.mem_centralizer_iff]; exact hPt
  have hΩ1 : Ω ≠ ⊥ := by
    intro h0
    have : t ∈ Ω := Subgroup.subset_closure ⟨htCP, hto⟩
    rw [h0, Subgroup.mem_bot] at this
    rw [this, orderOf_one] at hto
    omega
  -- `M` normalizes `Ω`
  have hconjCP : ∀ n ∈ Subgroup.normalizer (P : Set G), ∀ s ∈ CP, n * s * n⁻¹ ∈ CP := by
    intro n hn s hs
    rw [Subgroup.mem_centralizer_iff]
    intro h hh
    have hh' : n⁻¹ * h * n ∈ P := by
      have := (Subgroup.mem_normalizer_iff.mp ((Subgroup.normalizer (P : Set G)).inv_mem hn) h).mp hh
      simpa using this
    have := Subgroup.mem_centralizer_iff.mp hs _ hh'
    calc h * (n * s * n⁻¹) = n * ((n⁻¹ * h * n) * s) * n⁻¹ := by group
      _ = n * (s * (n⁻¹ * h * n)) * n⁻¹ := by rw [this]
      _ = n * s * n⁻¹ * h := by group
  have hconjΩ : ∀ n ∈ Subgroup.normalizer (P : Set G), ∀ y ∈ Ω, n * y * n⁻¹ ∈ Ω := by
    intro n hn
    have : Ω ≤ Ω.comap (MulAut.conj n).toMonoidHom := by
      rw [Subgroup.closure_le]
      rintro s ⟨hs, hs2⟩
      rw [SetLike.mem_coe, Subgroup.mem_comap]
      show n * s * n⁻¹ ∈ Ω
      exact Subgroup.subset_closure ⟨hconjCP n hn s hs, by rw [orderOf_conj, hs2]⟩
    intro y hy
    have := this hy
    rw [Subgroup.mem_comap] at this
    simpa using this
  have hMΩ : M ≤ Subgroup.normalizer Ω := by
    intro n hnM
    have hn := hMP hnM
    rw [Subgroup.mem_normalizer_iff]
    intro y
    refine ⟨hconjΩ n hn y, fun hy => ?_⟩
    have := hconjΩ n⁻¹ ((Subgroup.normalizer (P : Set G)).inv_mem hn) _ hy
    simpa [mul_assoc] using this
  exact row_of_two hA h8 hM hΩ1 hΩ2 hMΩ

/-! ### Assembly -/

/-- **[Kl, Prop 6.3]** a coatom `M` normalizing a nontrivial `p`-subgroup is one of rows
1–4 of `ReeMaxCover`. -/
theorem localRow (hA : ReeAx G m)
    (hT : TorusFacts G (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) ∧
      TorusFacts G (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1))
    (hJT : ReeJTA G) (h8 : ReeEightNotCoatom G) {M : Subgroup G} (hM : IsCoatom M) {p : ℕ}
    (hp : p.Prime) {P : Subgroup G} (hP : P ≠ ⊥) (hPp : IsPGroup p P) (hMP : M ≤ Subgroup.normalizer (P : Set G)) :
    ReeLocalRow m M := by
  haveI := hA.finite
  by_cases hp2 : p = 2
  · subst hp2; exact row_of_two hA h8 hM hP hPp hMP
  by_cases hp3 : p = 3
  · subst hp3; exact row_of_three hA hM hP hPp hMP
  by_cases hqq : p ∣ qq m
  · right; right; right
    have hq := rq_ge_27 hA
    have hk6 : ∀ x : ℕ, 1 ≤ x → 6 < (3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) + 1) *
        (3 ^ (2 * m + 1) - 1) * x := by
      intro x hx
      have hq' : 27 ≤ 3 ^ (2 * m + 1) := hq
      have h1 : 6 < (3 ^ (2 * m + 1)) ^ 3 := by
        show 6 < rq m ^ 3
        have := cube_ge hA
        omega
      calc 6 < (3 ^ (2 * m + 1)) ^ 3 := h1
        _ ≤ (3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) + 1) :=
            Nat.le_mul_of_pos_right _ (by positivity)
        _ ≤ (3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) + 1) * (3 ^ (2 * m + 1) - 1) :=
            Nat.le_mul_of_pos_right _ (by omega)
        _ ≤ _ := Nat.le_mul_of_pos_right _ hx
    rcases dvd_tor hp hqq with h1 | h1
    · obtain ⟨A, hAc, hAN, hMA⟩ := row_of_torus hT.1 hp h1
        (by rw [hA.card_G]; exact card_G_eq_plus m) (not_dvd_index_plus hp hqq h1)
        (hk6 _ (Nat.le_add_left _ _)) hM hP hPp hMP
      exact ⟨A, hAc, Or.inl hAN, hMA⟩
    · obtain ⟨A, hAc, hAN, hMA⟩ := row_of_torus hT.2 hp h1
        (by rw [hA.card_G]; exact card_G_eq_minus m) (not_dvd_index_minus hp hqq h1)
        (hk6 _ (Nat.le_add_left _ _)) hM hP hPp hMP
      exact ⟨A, hAc, Or.inr hAN, hMA⟩
  · exact row_of_odd hA h8 hJT hp hp2 hp3 hqq hM hP hPp hMP

end CDCompact.ReeKleidman
