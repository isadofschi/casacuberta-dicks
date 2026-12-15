/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Subgroups
import CDCompact.FiniteSimpleGroups.MaxSolvable.Core
import CDCompact.FiniteSimpleGroups.PSL2.Intersections

/-!
# `Sz(q)`: intersections of maximal solvable subgroups

The `OSGroupCore` inputs of `CDCompact.MaxSolvable` for `G = Sz(q) = TauCeti.suzukiGroup n`
(`q = 2^(2n+1)`, `n ≥ 1`) with maximal representatives `suzMax B N M₊ M₋` and candidates
`suzCands T ρ = (T, ⟨ρ⟩, ⟨ρ²⟩)`:

* `IsShape L`: `L` is a point stabilizer `N(Q)`, the normalizer `N(tor P P')` of a two-point
  stabilizer, or the normalizer `N(A)` of an anisotropic torus; every `conjugateBy g (suzMax … i)` is one
  (`isShape_cj`);
* `Good X`: `X = ⊥` or `X` is a conjugate of `T`, `⟨ρ⟩` or `⟨ρ²⟩`; `good_of_card_le_two`
  (one class of involutions), `good_of_isPGroup` (`2`-subgroups of `N(A)`: order `≤ 4`, cyclic
  if `4`, and one class of `C₄` up to inversion), `good_of_le_normalizer_tor`
  (`X ≤ N(tor)`, `X ⊓ tor = ⊥` ⇒ `|X| ≤ 2`);
* the TI facts `tor_inf_nz`, `normalizer_tor_eq_of_mem`, `tor_inf_normalizer_aniso`,
  `aniso_inf_nz`, `aniso_inf_normalizer_aniso` (from the point action: nonidentity elements of a
  two-point stabilizer fix exactly two points, anisotropic elements fix none, `|N(A) : A| = 4`,
  and the odd orders of the tori);
* **`good_inf`**: `L ⊓ L'` is `Good` for distinct shapes `L ≠ L'`; `T_inf_shape`
  (`T ⊓ L = ⊥` or `T ≤ L`);
* `solvList`, `interList` (P3 inputs), `card_good`, and **`osGroupCore`**.
-/

open Subgroup (conjugateBy conjugateBy_one conjugateBy_zpowers)
open Subgroup MulAction
open TauCeti TauCeti.Suzuki
open CDCompact.Suzuki.Points (nz tor mem_nz le_nz tor_comm cj_tor smul_ne_smul)

set_option linter.unusedSectionVars false

namespace CDCompact.Suzuki

variable {n : ℕ}

/-! ### Generic helpers -/

/-- An element of odd order with `t ^ (2 ^ k) = 1` is trivial. -/
theorem eq_one_of_odd_of_pow_two_pow {X : Type} [Group X] {t : X} (hodd : Odd (orderOf t))
    {k : ℕ} (hk : t ^ (2 ^ k) = 1) : t = 1 := by
  have hd : orderOf t ∣ 2 ^ k := orderOf_dvd_of_pow_eq_one hk
  obtain ⟨i, -, hi⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hd
  rcases i with _ | i
  · rw [pow_zero] at hi; exact orderOf_eq_one_iff.mp hi
  · exfalso
    rw [hi] at hodd
    exact (Nat.not_even_iff_odd.mpr hodd) (Nat.even_pow.mpr ⟨even_two, by omega⟩)

/-- Elements of a subgroup of odd order have odd order. -/
theorem odd_orderOf_of_mem {X : Type} [Group X] [Finite X] {H : Subgroup X}
    (hH : Odd (Nat.card H)) {t : X} (ht : t ∈ H) : Odd (orderOf t) := by
  have : orderOf t ∣ Nat.card H := by
    rw [← Subgroup.orderOf_mk t ht]; exact orderOf_dvd_natCard _
  exact Odd.of_dvd_nat hH this
/-! ### The shapes of maximal solvable subgroups and the good intersections -/

/-- `L` is `N(Q)`, `N(tor P P')` or `N(A)` (`A` anisotropic). -/
def IsShape (L : Subgroup (G n)) : Prop :=
  (∃ Q : Sylow 2 (G n), L = nz Q) ∨
    (∃ P P' : Sylow 2 (G n), P ≠ P' ∧ L = Subgroup.normalizer ((tor P P' : Subgroup (G n)) : Set (G n))) ∨
    (∃ A : Subgroup (G n), Ovoid.IsAniso A ∧ L = Subgroup.normalizer (A : Set (G n)))

/-- `X` is trivial or a conjugate of a candidate `T`, `⟨ρ⟩`, `⟨ρ²⟩`. -/
def Good (X : Subgroup (G n)) : Prop :=
  X = ⊥ ∨ ∃ (j : Fin 3) (g : G n), X = conjugateBy g (OSExamples.suzCands (T n) (ρ n) j)

variable (hn : 1 ≤ n)
include hn

theorem good_tor {P P' : Sylow 2 (G n)} (hne : P ≠ P') : Good (tor P P') := by
  obtain ⟨g, h1, h2⟩ := exists_smul_pair hn hne
  refine Or.inr ⟨0, g, ?_⟩
  change tor P P' = conjugateBy g (T n)
  rw [T_eq_tor hn, cj_tor, h1, h2]

/-- Subgroups of order `≤ 2` are good (one class of involutions). -/
theorem good_of_card_le_two {X : Subgroup (G n)} (hX : Nat.card X ≤ 2) : Good X := by
  have hpos : 0 < Nat.card X := Nat.card_pos
  rcases (by omega : Nat.card X = 1 ∨ Nat.card X = 2) with h1 | h2
  · exact Or.inl (Subgroup.card_eq_one.mp h1)
  · right
    obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := X) 2 (by rw [h2])
    have hx' : orderOf (x : G n) = 2 := by rw [Subgroup.orderOf_coe]; exact hx
    obtain ⟨g, hg⟩ := inv_conj hn (ρ n ^ 2) (x : G n) orderOf_ρ_sq hx'
    refine ⟨2, g, ?_⟩
    change X = conjugateBy g (zpowers (ρ n ^ 2))
    rw [conjugateBy_zpowers, hg]
    symm
    apply Subgroup.eq_of_le_of_card_ge
    · rw [Subgroup.zpowers_le]; exact x.2
    · rw [Nat.card_zpowers, hx', h2]

/-- A cyclic subgroup of order `4` is good (`exists_conj_ρ`). -/
theorem good_zpowers_four {y : G n} (hy : orderOf y = 4) : Good (zpowers y) := by
  obtain ⟨x, hx⟩ := exists_conj_ρ hn hy
  refine Or.inr ⟨1, x⁻¹, ?_⟩
  change zpowers y = conjugateBy x⁻¹ (zpowers (ρ n))
  rcases hx with hx | hx
  · rw [← hx, conjugateBy_zpowers]; congr 1; group
  · rw [show zpowers (ρ n) = zpowers (ρ n)⁻¹ from Subgroup.zpowers_inv.symm, ← hx,
      conjugateBy_zpowers]
    congr 1; group

/-- `2`-subgroups of `N(A)` are good. -/
theorem good_of_isPGroup {A X : Subgroup (G n)} (hA : Ovoid.IsAniso A)
    (hXA : X ≤ Subgroup.normalizer (A : Set (G n))) (hX : IsPGroup 2 X) : Good X := by
  have hle := hA.card_le_four (isSz hn) hXA hX
  obtain ⟨k, hk⟩ := hX.exists_card_eq
  by_cases h2 : Nat.card X ≤ 2
  · exact good_of_card_le_two hn h2
  · have h4 : Nat.card X = 4 := by
      rw [hk] at hle h2 ⊢
      have hk2 : k ≤ 2 := by
        by_contra h
        have : 2 ^ 3 ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)
        omega
      interval_cases k <;> simp_all
    obtain ⟨y, hyX, hy4⟩ := hA.exists_orderOf_four (isSz hn) hXA h4
    have hXy : X = zpowers y := by
      refine (Subgroup.eq_of_le_of_card_ge ((zpowers_le).mpr hyX) ?_).symm
      rw [Nat.card_zpowers, hy4, h4]
    rw [hXy]
    exact good_zpowers_four hn hy4

/-- A subgroup of `N(A)` meeting `A` trivially is a `2`-group. -/
theorem isPGroup_of_inf_eq_bot {A X : Subgroup (G n)} (hA : Ovoid.IsAniso A)
    (hXA : X ≤ Subgroup.normalizer (A : Set (G n))) (hbot : X ⊓ A = ⊥) : IsPGroup 2 X := by
  intro x
  have h4 : (x : G n) ^ 4 ∈ X ⊓ A :=
    ⟨pow_mem x.2 4, Ovoid.pow_four_mem_of_mem_normalizer (isSz hn) hA (hXA x.2)⟩
  rw [hbot, Subgroup.mem_bot] at h4
  exact ⟨2, by rw [show (2 : ℕ) ^ 2 = 4 by norm_num]; exact Subtype.ext (by simpa using h4)⟩

/-- `X ≤ N(tor P P')` with `X ⊓ tor P P' = ⊥` has order `≤ 2`, hence is good. -/
theorem good_of_le_normalizer_tor {P P' : Sylow 2 (G n)} (hne : P ≠ P') {X : Subgroup (G n)}
    (hXN : X ≤ Subgroup.normalizer ((tor P P' : Subgroup (G n)) : Set (G n)))
    (hbot : X ⊓ tor P P' = ⊥) : Good X := by
  have hX := torusData hn
  have hq := three_le_q hn
  obtain ⟨s, hs1, hs2⟩ := Points.exists_swap hX hne
  refine good_of_card_le_two hn (Subgroup.card_le_two_of_inf_eq_bot (w := s) ?_ hXN hbot)
  intro x hx
  rcases (Points.mem_normalizer_tor_iff hX hq hne).mp hx with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨mem_nz.mpr h1, mem_nz.mpr h2⟩
  · refine Or.inr ⟨mem_nz.mpr ?_, mem_nz.mpr ?_⟩
    · rw [mul_smul, hs1, h2]
    · rw [mul_smul, hs2, h1]

/-! ### TI facts -/

/-- A two-point stabilizer meets the stabilizer of a third point trivially. -/
theorem tor_inf_nz {P P' Q : Sylow 2 (G n)} (hne : P ≠ P') (hQP : Q ≠ P) (hQP' : Q ≠ P') :
    tor P P' ⊓ nz Q = ⊥ := by
  rw [eq_bot_iff]
  rintro t ⟨ht, htQ⟩
  by_contra h1
  rcases Points.eq_or_eq_of_fix (torusData hn) hne ht h1 (mem_nz.mp htQ) with h | h
  · exact hQP h
  · exact hQP' h

/-- A nonidentity element of `tor P P'` normalizing `tor R R'` forces `N(tor R R') = N(tor P P')`. -/
theorem normalizer_tor_eq_of_mem {P P' R R' : Sylow 2 (G n)} (hne : P ≠ P') (hne' : R ≠ R')
    {t : G n} (ht : t ∈ tor P P') (htN : t ∈ Subgroup.normalizer ((tor R R' : Subgroup (G n)) : Set (G n)))
    (h1 : t ≠ 1) :
    Subgroup.normalizer ((tor R R' : Subgroup (G n)) : Set (G n)) =
      Subgroup.normalizer ((tor P P' : Subgroup (G n)) : Set (G n)) := by
  have hX := torusData hn
  have hodd : Odd (orderOf t) := odd_orderOf_of_mem (Ovoid.odd_card_tor (isSz hn) hne) ht
  have ht2 : t ^ 2 ∈ tor R R' := by
    rcases (Points.mem_normalizer_tor_iff hX (three_le_q hn) hne').mp htN with ⟨a, b⟩ | ⟨a, b⟩
    · exact ⟨mem_nz.mpr (by rw [sq, mul_smul, a, a]), mem_nz.mpr (by rw [sq, mul_smul, b, b])⟩
    · exact ⟨mem_nz.mpr (by rw [sq, mul_smul, a, b]), mem_nz.mpr (by rw [sq, mul_smul, b, a])⟩
  have ht21 : t ^ 2 ≠ 1 := fun h => h1 (eq_one_of_odd_of_pow_two_pow hodd (k := 1) (by simpa using h))
  have ht2P : t ^ 2 ∈ tor P P' := pow_mem ht 2
  have hR := Points.eq_or_eq_of_fix hX hne ht2P ht21 (mem_nz.mp ht2.1)
  have hR' := Points.eq_or_eq_of_fix hX hne ht2P ht21 (mem_nz.mp ht2.2)
  rcases hR with rfl | rfl <;> rcases hR' with rfl | rfl
  · exact absurd rfl hne'
  · rfl
  · rw [tor_comm]
  · exact absurd rfl hne'

/-- A two-point stabilizer meets `N(A)` trivially. -/
theorem tor_inf_normalizer_aniso {P P' : Sylow 2 (G n)} (hne : P ≠ P') {A : Subgroup (G n)}
    (hA : Ovoid.IsAniso A) : tor P P' ⊓ Subgroup.normalizer (A : Set (G n)) = ⊥ := by
  rw [eq_bot_iff]
  rintro t ⟨ht, htA⟩
  have hodd : Odd (orderOf t) := odd_orderOf_of_mem (Ovoid.odd_card_tor (isSz hn) hne) ht
  have h4 : t ^ 4 ∈ A := Ovoid.pow_four_mem_of_mem_normalizer (isSz hn) hA htA
  have h4P : t ^ 4 • P = P := mem_nz.mp (pow_mem ht 4).1
  have h41 : t ^ 4 = 1 := by
    by_contra h
    exact hA.fpf (isSz hn) h4 h P h4P
  exact (Subgroup.mem_bot).mpr (eq_one_of_odd_of_pow_two_pow hodd (k := 2) (by simpa using h41))

/-- An anisotropic torus meets every point stabilizer trivially. -/
theorem aniso_inf_nz {A : Subgroup (G n)} (hA : Ovoid.IsAniso A) (Q : Sylow 2 (G n)) :
    A ⊓ nz Q = ⊥ := by
  rw [eq_bot_iff]
  rintro a ⟨ha, haQ⟩
  by_contra h
  exact hA.fpf (isSz hn) ha h Q (mem_nz.mp haQ)

/-- Distinct anisotropic tori: `A ⊓ N(A') = ⊥`. -/
theorem aniso_inf_normalizer_aniso {A A' : Subgroup (G n)} (hA : Ovoid.IsAniso A)
    (hA' : Ovoid.IsAniso A') (hne : A ≠ A') : A ⊓ Subgroup.normalizer (A' : Set (G n)) = ⊥ := by
  rw [eq_bot_iff]
  rintro a ⟨ha, haN⟩
  have hodd : Odd (orderOf a) := odd_orderOf_of_mem (hA.odd_card (isSz hn)) ha
  have h4 : a ^ 4 ∈ A' := Ovoid.pow_four_mem_of_mem_normalizer (isSz hn) hA' haN
  have h41 : a ^ 4 = 1 := by
    by_contra h
    exact hne (hA.eq_of_mem (isSz hn) hA' (pow_mem ha 4) h4 h)
  exact (Subgroup.mem_bot).mpr (eq_one_of_odd_of_pow_two_pow hodd (k := 2) (by simpa using h41))

/-! ### The rows -/

theorem good_nz_nz {Q Q' : Sylow 2 (G n)} (hne : nz Q ≠ nz Q') : Good (nz Q ⊓ nz Q') := by
  have hQ : Q ≠ Q' := fun h => hne (h ▸ rfl)
  exact good_tor hn hQ

theorem good_nz_ntor (Q : Sylow 2 (G n)) {P P' : Sylow 2 (G n)} (hne : P ≠ P') :
    Good (nz Q ⊓ Subgroup.normalizer ((tor P P' : Subgroup (G n)) : Set (G n))) := by
  have hX := torusData hn
  have hq := three_le_q hn
  by_cases hQP : Q = P
  · subst hQP
    rw [Points.nz_inf_normalizer_tor hX hq hne]
    exact good_tor hn hne
  by_cases hQP' : Q = P'
  · subst hQP'
    rw [tor_comm, Points.nz_inf_normalizer_tor hX hq (Ne.symm hne)]
    exact good_tor hn (Ne.symm hne)
  refine good_of_le_normalizer_tor hn hne inf_le_right ?_
  rw [eq_bot_iff, ← tor_inf_nz hn hne hQP hQP']
  rintro x ⟨⟨hxQ, -⟩, hxT⟩
  exact ⟨hxT, hxQ⟩

theorem good_nz_naniso (Q : Sylow 2 (G n)) {A : Subgroup (G n)} (hA : Ovoid.IsAniso A) :
    Good (nz Q ⊓ Subgroup.normalizer (A : Set (G n))) := by
  refine good_of_isPGroup hn hA inf_le_right (isPGroup_of_inf_eq_bot hn hA inf_le_right ?_)
  rw [eq_bot_iff, ← aniso_inf_nz hn hA Q]
  rintro x ⟨⟨hxQ, -⟩, hxA⟩
  exact ⟨hxA, hxQ⟩

theorem good_ntor_ntor {P P' R R' : Sylow 2 (G n)} (hne : P ≠ P') (hne' : R ≠ R')
    (hNe : Subgroup.normalizer ((tor P P' : Subgroup (G n)) : Set (G n)) ≠
      Subgroup.normalizer ((tor R R' : Subgroup (G n)) : Set (G n))) :
    Good (Subgroup.normalizer ((tor P P' : Subgroup (G n)) : Set (G n)) ⊓
      Subgroup.normalizer ((tor R R' : Subgroup (G n)) : Set (G n))) := by
  refine good_of_le_normalizer_tor hn hne inf_le_left ?_
  rw [eq_bot_iff]
  rintro t ⟨⟨-, htN⟩, ht⟩
  by_contra h1
  exact hNe (normalizer_tor_eq_of_mem hn hne hne' ht htN h1).symm

theorem good_ntor_naniso {P P' : Sylow 2 (G n)} (hne : P ≠ P') {A : Subgroup (G n)}
    (hA : Ovoid.IsAniso A) :
    Good (Subgroup.normalizer ((tor P P' : Subgroup (G n)) : Set (G n)) ⊓
      Subgroup.normalizer (A : Set (G n))) := by
  refine good_of_le_normalizer_tor hn hne inf_le_left ?_
  rw [eq_bot_iff, ← tor_inf_normalizer_aniso hn hne hA]
  rintro t ⟨⟨-, htA⟩, ht⟩
  exact ⟨ht, htA⟩

theorem good_naniso_naniso {A A' : Subgroup (G n)} (hA : Ovoid.IsAniso A) (hA' : Ovoid.IsAniso A')
    (hNe : Subgroup.normalizer (A : Set (G n)) ≠ Subgroup.normalizer (A' : Set (G n))) :
    Good (Subgroup.normalizer (A : Set (G n)) ⊓ Subgroup.normalizer (A' : Set (G n))) := by
  have hAA : A ≠ A' := fun h => hNe (h ▸ rfl)
  refine good_of_isPGroup hn hA inf_le_left (isPGroup_of_inf_eq_bot hn hA inf_le_left ?_)
  rw [eq_bot_iff, ← aniso_inf_normalizer_aniso hn hA hA' hAA]
  rintro x ⟨⟨-, hxA'⟩, hxA⟩
  exact ⟨hxA, hxA'⟩

/-- **The two-term rows**: distinct shapes meet in a good subgroup. -/
theorem good_inf {L L' : Subgroup (G n)} (hL : IsShape L) (hL' : IsShape L') (hne : L ≠ L') :
    Good (L ⊓ L') := by
  rcases hL with ⟨Q, rfl⟩ | ⟨P, P', hPP, rfl⟩ | ⟨A, hA, rfl⟩ <;>
    rcases hL' with ⟨Q', rfl⟩ | ⟨R, R', hRR, rfl⟩ | ⟨A', hA', rfl⟩
  · exact good_nz_nz hn hne
  · exact good_nz_ntor hn Q hRR
  · exact good_nz_naniso hn Q hA'
  · rw [inf_comm]; exact good_nz_ntor hn Q' hPP
  · exact good_ntor_ntor hn hPP hRR hne
  · exact good_ntor_naniso hn hPP hA'
  · rw [inf_comm]; exact good_nz_naniso hn Q' hA
  · rw [inf_comm]; exact good_ntor_naniso hn hRR hA
  · exact good_naniso_naniso hn hA hA' hne

/-- **The row of `T`**: `T ⊓ L = ⊥` or `T ≤ L` for every shape `L`. -/
theorem T_inf_shape {L : Subgroup (G n)} (hL : IsShape L) : T n ⊓ L = ⊥ ∨ T n ≤ L := by
  have hX := torusData hn
  have hne := (sylowS'_ne hn).symm
  rw [T_eq_tor hn]
  rcases hL with ⟨Q, rfl⟩ | ⟨R, R', hRR, rfl⟩ | ⟨A, hA, rfl⟩
  · by_cases hQ : Q = sylowS hn
    · exact Or.inr (hQ ▸ inf_le_left)
    by_cases hQ' : Q = sylowS' hn
    · exact Or.inr (hQ' ▸ inf_le_right)
    exact Or.inl (tor_inf_nz hn hne hQ hQ')
  · by_cases h : tor (sylowS hn) (sylowS' hn) ⊓
        Subgroup.normalizer ((tor R R' : Subgroup (G n)) : Set (G n)) = ⊥
    · exact Or.inl h
    · right
      obtain ⟨⟨t, ht, htN⟩, h1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp h
      rw [normalizer_tor_eq_of_mem hn hne hRR ht htN (fun e => h1 (Subtype.ext e))]
      exact Subgroup.le_normalizer
  · exact Or.inl (tor_inf_normalizer_aniso hn hne hA)

/-! ### The data for `Sz(q)` -/

variable (D : ToriData n)

/-- The maximal representatives `B, N, M₊, M₋`. -/
noncomputable abbrev Mx : Fin 4 → Subgroup (G n) := OSExamples.suzMax (B n) (N n) D.Mp D.Mm

/-- The candidates `T, ⟨ρ⟩, ⟨ρ²⟩`. -/
noncomputable abbrev Hc : Fin 3 → Subgroup (G n) := OSExamples.suzCands (T n) (ρ n)

theorem isShape_cj (i : Fin 4) (g : G n) : IsShape (conjugateBy g (Mx D i)) := by
  fin_cases i
  · exact Or.inl ⟨g • sylowS hn, cj_B_eq hn g⟩
  · refine Or.inr (Or.inl ⟨g • sylowS hn, g • sylowS' hn, smul_ne_smul (sylowS'_ne hn).symm, ?_⟩)
    change conjugateBy g (N n) = _
    rw [N, T_eq_tor hn, ← Subgroup.normalizer_conjugateBy, cj_tor]
  · exact Or.inr (Or.inr ⟨conjugateBy g D.Ap, D.isAniso_Ap.conj g, (Subgroup.normalizer_conjugateBy g D.Ap).symm⟩)
  · exact Or.inr (Or.inr ⟨conjugateBy g D.Am, D.isAniso_Am.conj g, (Subgroup.normalizer_conjugateBy g D.Am).symm⟩)

theorem isShape (i : Fin 4) : IsShape (Mx D i) := by
  have := isShape_cj hn D i 1
  rwa [conjugateBy_one] at this

/-- Orders of good subgroups. -/
theorem card_good {X : Subgroup (G n)} (hX : Good X) :
    Nat.card X = 1 ∨ Nat.card X = 2 ^ (2 * n + 1) - 1 ∨ Nat.card X = 4 ∨ Nat.card X = 2 := by
  rcases hX with rfl | ⟨j, g, rfl⟩
  · exact Or.inl Subgroup.card_bot
  · rw [Subgroup.card_conjugateBy]
    fin_cases j
    · exact Or.inr (Or.inl card_T)
    · exact Or.inr (Or.inr (Or.inl card_zpowers_ρ))
    · refine Or.inr (Or.inr (Or.inr ?_))
      change Nat.card (zpowers (ρ n ^ 2)) = 2
      rw [Nat.card_zpowers, orderOf_ρ_sq]

theorem card_Mx (i : Fin 4) : Nat.card (Mx D i) =
    ![Nat.card (B n), 2 * (2 ^ (2 * n + 1) - 1),
      4 * (2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1), 4 * (2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1)] i := by
  fin_cases i
  · rfl
  · exact card_N hn
  · exact D.card_Mp hn
  · exact D.card_Mm hn

omit hn in
/-- Arithmetic behind `card_Mx_facts`. -/
theorem card_list_facts {q r b : ℕ} (h8 : 8 ≤ q) (h2r : 2 * r ≤ q) (h4r : 4 ≤ r)
    (hev : q % 2 = 0) (hB : 8 * (q - 1) ≤ b) (hBm : b % 4 = 0) :
    (∀ i : Fin 4, ¬ (![b, 2 * (q - 1), 4 * (q + r + 1), 4 * (q - r + 1)] i = 1 ∨
      ![b, 2 * (q - 1), 4 * (q + r + 1), 4 * (q - r + 1)] i = q - 1 ∨
      ![b, 2 * (q - 1), 4 * (q + r + 1), 4 * (q - r + 1)] i = 4 ∨
      ![b, 2 * (q - 1), 4 * (q + r + 1), 4 * (q - r + 1)] i = 2)) ∧
    ∀ i j : Fin 4, i ≠ j → ![b, 2 * (q - 1), 4 * (q + r + 1), 4 * (q - r + 1)] i ≠
      ![b, 2 * (q - 1), 4 * (q + r + 1), 4 * (q - r + 1)] j := by
  refine ⟨fun i => ?_, fun i j hij => ?_⟩
  · fin_cases i <;> simp <;> omega
  · fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;> omega

/-- The orders of `B, N, M₊, M₋` are pairwise distinct and not orders of good subgroups. -/
theorem card_Mx_facts :
    (∀ i : Fin 4, ¬ (Nat.card (Mx D i) = 1 ∨ Nat.card (Mx D i) = 2 ^ (2 * n + 1) - 1 ∨
      Nat.card (Mx D i) = 4 ∨ Nat.card (Mx D i) = 2)) ∧
    ∀ i j : Fin 4, i ≠ j → Nat.card (Mx D i) ≠ Nat.card (Mx D j) := by
  have h8 : 8 ≤ 2 ^ (2 * n + 1) := eight_le_q hn
  have h2r : 2 * 2 ^ (n + 1) ≤ 2 ^ (2 * n + 1) := by
    rw [← pow_succ']
    exact Nat.pow_le_pow_right (by norm_num) (by omega)
  have h4r : 4 ≤ 2 ^ (n + 1) := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ (n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hev : 2 ^ (2 * n + 1) % 2 = 0 := by rw [pow_succ]; omega
  have hq2 : 64 ≤ (2 ^ (2 * n + 1)) ^ 2 := by nlinarith
  have hB : 8 * (2 ^ (2 * n + 1) - 1) ≤ Nat.card (B n) := by
    rw [card_B]; exact Nat.mul_le_mul_right _ (by omega)
  have hBm : Nat.card (B n) % 4 = 0 := by
    rw [card_B]
    have : (2 ^ (2 * n + 1)) ^ 2 % 4 = 0 := by
      obtain ⟨k, hk⟩ : 2 ∣ 2 ^ (2 * n + 1) := Nat.dvd_of_mod_eq_zero hev
      rw [hk]; ring_nf; omega
    rw [Nat.mul_mod, this, zero_mul, Nat.zero_mod]
  obtain ⟨h1, h2⟩ := card_list_facts h8 h2r h4r hev hB hBm
  refine ⟨fun i => ?_, fun i j hij => ?_⟩
  · rw [card_Mx hn D i]; exact h1 i
  · rw [card_Mx hn D i, card_Mx hn D j]; exact h2 i j hij

/-- The `SolvList` input of P3. -/
theorem solvList : MaxSolvable.SolvList (Mx D) where
  solv i := by
    fin_cases i
    · exact B_solvable
    · exact N_solvable hn
    · exact D.Mp_solvable hn
    · exact D.Mm_solvable hn
  cover := D.cover hn
  not_le i j g hij hle := by
    obtain ⟨hgood, hdist⟩ := card_Mx_facts hn D
    by_cases he : Mx D i = conjugateBy g (Mx D j)
    · exact hdist i j hij (by rw [he, Subgroup.card_conjugateBy])
    · have hg := good_inf hn (isShape hn D i) (isShape_cj hn D j g) he
      rw [inf_eq_left.mpr hle] at hg
      exact hgood i (card_good hn hg)

/-- The `InterList` input of P3. -/
theorem interList : MaxSolvable.InterList (Mx D) (Hc (n := n)) where
  max_max i i' g hne := by
    have hne' : Mx D i ≠ conjugateBy g (Mx D i') := fun h => hne h.le
    exact good_inf hn (isShape hn D i) (isShape_cj hn D i' g) hne'
  cand_max j i g hne := by
    fin_cases j
    · exact Or.inl ((T_inf_shape hn (isShape_cj hn D i g)).resolve_right hne)
    · -- a subgroup of `⟨ρ⟩` other than `⟨ρ⟩` has order `≤ 2`
      have hle : Hc 1 ⊓ conjugateBy g (Mx D i) ≤ zpowers (ρ n) := inf_le_left
      have hdvd : Nat.card (Hc 1 ⊓ conjugateBy g (Mx D i) : Subgroup (G n)) ∣ 4 := by
        have := Subgroup.card_dvd_of_le hle; rwa [card_zpowers_ρ] at this
      have hne4 : Nat.card (Hc 1 ⊓ conjugateBy g (Mx D i) : Subgroup (G n)) ≠ 4 := by
        intro h4
        apply hne
        have heq : Hc 1 ⊓ conjugateBy g (Mx D i) = zpowers (ρ n) :=
          Subgroup.eq_of_le_of_card_ge hle (by rw [card_zpowers_ρ, h4])
        change zpowers (ρ n) ≤ _
        rw [← heq]; exact inf_le_right
      have h2 : Nat.card (Hc 1 ⊓ conjugateBy g (Mx D i) : Subgroup (G n)) ≤ 2 := by
        have := Nat.le_of_dvd (by norm_num) hdvd
        interval_cases h : Nat.card (Hc 1 ⊓ conjugateBy g (Mx D i) : Subgroup (G n)) <;> simp_all
      exact good_of_card_le_two hn h2
    · rcases Subgroup.inf_eq_bot_or_eq_left_of_prime_card (H := Hc 2)
        (by change (Nat.card (zpowers (ρ n ^ 2))).Prime
            rw [Nat.card_zpowers, orderOf_ρ_sq]; exact Nat.prime_two) (conjugateBy g (Mx D i)) with h | h
      · exact Or.inl h
      · exact Or.inr ⟨2, 1, by rw [conjugateBy_one]; exact h⟩

/-- **`OSGroupCore` for `Sz(q)`** with representatives `B, N, M₊, M₋` and candidates
`T, ⟨ρ⟩, ⟨ρ²⟩`. -/
theorem osGroupCore : OSExamples.OSGroupCore (G n) (B n) (Mx D) (Hc (n := n)) := by
  refine MaxSolvable.osGroupCore_of (isSimpleGroup hn) (not_isSolvable hn) (inv_conj hn)
    (B_isCoatom hn) (solvList hn D) (interList hn D) ?_
  intro j x y hx hy
  fin_cases j
  · exact T_comm x y hx hy
  · obtain ⟨a, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    obtain ⟨b, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    exact zpow_mul_comm _ a b
  · obtain ⟨a, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    obtain ⟨b, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    exact zpow_mul_comm _ a b

end CDCompact.Suzuki
