/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Partition
import CDCompact.FiniteSimpleGroups.Suzuki.Subfield
import CDCompact.FiniteSimpleGroups.Data.OSListData
import CDCompact.Shared.GroupTheory.Subgroup.Closure

/-!
# `Sz(q)`: Suzuki's subgroup theorem and the rows of `SuzukiData`

**Abstract part** (namespace `CDCompact.Suzuki.Ovoid`, `G` any finite group with `IsSz f G`):
* `normalizer_le_normalizer_aniso`: `N(W) ≤ N(A)` for `1 ≠ W ≤ A` anisotropic;
* **`subgroup_classification`** ([Sz, Thm 9]): every subgroup `H` lies in some `N(Q)`
  (`Q ∈ Syl₂`), in some `N(tor P P')`, in some `N(A)` (`A` anisotropic), or is itself an `IsSz k`
  group with `k ∣ f`. Klein-four-containing subgroups: vendored `le_normalizer_or_isSz`;
  the others: vendored `exists_normal_odd_of_not_four` (a normal subgroup `W` of odd order
  containing all odd elements) and `odd_subgroup_le` (`W` lies in a torus).

**`G = Sz(q) = TauCeti.suzukiGroup n`** (namespace `CDCompact.Suzuki`, the S1 model
`S, T, B, N, ρ` of `Suzuki/Basic.lean`, `Suzuki/Borel.lean`):
* `exists_conj_ρ`: **every element of order `4` is conjugate to `ρ` or `ρ⁻¹`** (normal form
  `u(1, b)` by `T`- and `S`-conjugation; `c ↦ c + c^θ` has image of index `2` not containing
  `1`: `traceθ`, `exists_traceθ`);
* `exists_smul_pair` (`2`-transitivity), `nz_eq_cj_B`, `normalizer_tor_eq_cj_N`;
* `ToriData n` (`A₊`, `A₋` of orders `q ± r + 1`; `toriData hn` a choice), `Mp = N(A₊)`,
  `Mm = N(A₋)`, with the `SzSubgroupData` / `SuzukiData` clauses `card_Mp`, `card_Mm`,
  `Mp_solvable`, `Mm_solvable`, `M_C4_inside`, **`subgroups`**, `cover` (input of
  `MaxSolvable.SolvList`), `isMaxSolvable_cases`, `exists_MpR`, `exists_MmR` (rows of `ρ`),
  **`rho_above`**, **`sigma_above`**.
-/

open Subgroup (conjugateBy)
open Subgroup (IsMaxSolvable)
open Subgroup MulAction
open TauCeti TauCeti.Suzuki
open CDCompact.Suzuki.Points (nz tor mem_nz le_nz tor_comm cj_tor smul_ne_smul)

set_option linter.unusedSectionVars false

namespace CDCompact.Suzuki.Ovoid

variable {G : Type} [Group G] [Finite G] {f : ℕ}

theorem normalizer_le_normalizer_aniso (hG : CFSG.Quasithin.IsSz f G) {A W : Subgroup G}
    (hA : IsAniso A) (hWA : W ≤ A) (hW : W ≠ ⊥) :
    normalizer (W : Set G) ≤ normalizer (A : Set G) := by
  intro x hx
  obtain ⟨⟨w, hw⟩, hw1⟩ := (ne_bot_iff_exists_ne_one).mp hW
  have hw1' : w ≠ 1 := fun e => hw1 (Subtype.ext e)
  exact hA.mem_normalizer_of_conj_mem hG (hWA hw) hw1'
    (hWA ((mem_normalizer_iff.mp hx w).mp hw))

theorem isPGroup_of_forall_odd_mem (hG : CFSG.Quasithin.IsSz f G) {H : Subgroup G}
    (h : ∀ g ∈ H, Odd (orderOf g) → g = 1) : IsPGroup 2 H := by
  rw [IsPGroup.iff_orderOf]
  intro g
  rcases twoPow_or_odd hG (g : G) with ⟨k, hk⟩ | hodd
  · exact ⟨k, by rw [← Subgroup.orderOf_coe, hk]⟩
  · have := h g g.2 hodd
    exact ⟨0, by rw [← Subgroup.orderOf_coe, this, orderOf_one, pow_zero]⟩

/-- **Suzuki's subgroup theorem** (abstract form, [Sz, Thm 9]). -/
theorem subgroup_classification (hG : CFSG.Quasithin.IsSz f G) (H : Subgroup G) :
    (∃ Q : Sylow 2 G, H ≤ nz Q) ∨
      (∃ P P' : Sylow 2 G, P ≠ P' ∧ H ≤ normalizer ((tor P P' : Subgroup G) : Set G)) ∨
      (∃ A : Subgroup G, IsAniso A ∧ H ≤ normalizer (A : Set G)) ∨
      (∃ k, k ∣ f ∧ CFSG.Quasithin.IsSz k H) := by
  by_cases h4 : ∃ E : Subgroup G, E ≤ H ∧ CFSG.Open.IsElemAbelian 2 E ∧ Nat.card E = 4
  · obtain ⟨E, hEH, hE, hE4⟩ := h4
    by_cases htop : H = ⊤
    · subst htop
      obtain ⟨a, ha, hfa, ⟨e⟩⟩ := CFSG.LieType.SuzukiSubgroups.exists_mulEquiv_sz hG
      refine Or.inr (Or.inr (Or.inr ⟨f, dvd_rfl, ?_⟩))
      rw [hfa]
      exact CFSG.LieType.SuzukiSubgroups.isSz_of_mulEquiv ha (Subgroup.topEquiv.trans e)
    · rcases CFSG.LieType.SuzukiSubgroups.le_normalizer_or_isSz hG htop hEH hE hE4 with
        ⟨Q, hQ⟩ | ⟨k, hk, -, hk'⟩
      · exact Or.inl ⟨Q, hQ⟩
      · exact Or.inr (Or.inr (Or.inr ⟨k, hk, hk'⟩))
  · push Not at h4
    obtain ⟨W, hWH, hWn, hWo, hWodd⟩ :=
      CFSG.LieType.SuzukiSubgroups.exists_normal_odd_of_not_four hG h4
    have hHW : H ≤ normalizer (W : Set G) := Subgroup.le_normalizer_of_forall_conj_mem hWn
    by_cases hb : W = ⊥
    · left
      have hp : IsPGroup 2 H := isPGroup_of_forall_odd_mem hG fun g hg ho => by
        have := hWodd g hg ho
        rwa [hb, mem_bot] at this
      obtain ⟨Q, hQ⟩ := hp.exists_le_sylow
      exact ⟨Q, hQ.trans (le_nz Q)⟩
    rcases odd_subgroup_le hG hWo with hb' | ⟨P, P', hne, hWT⟩ | ⟨A, hA, hWA⟩
    · exact absurd hb' hb
    · have hq3 : 3 ≤ 2 ^ f := by have := eight_le_q hG; omega
      exact Or.inr (Or.inl ⟨P, P', hne, hHW.trans
        (CDCompact.Suzuki.Points.normalizer_le_normalizer_tor (torusData hG) hq3 hne hWT hb)⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨A, hA, hHW.trans
        (normalizer_le_normalizer_aniso hG hA hWA hb)⟩))

end CDCompact.Suzuki.Ovoid

noncomputable section

namespace CDCompact.Suzuki

variable {n : ℕ}

/-! ### The trace-like map `c ↦ c + c^θ` -/

/-- `c ↦ c + c^θ` on `𝔽_q` (additive). -/
def traceθ (n : ℕ) : Fq n →+ Fq n :=
  AddMonoidHom.id _ + (iterateFrobenius (Fq n) 2 (n + 1)).toAddMonoidHom

theorem traceθ_apply (c : Fq n) : traceθ n c = c + c ^ 2 ^ (n + 1) := by
  simp [traceθ, iterateFrobenius_def]

theorem theta_theta (c : Fq n) : (c ^ 2 ^ (n + 1)) ^ 2 ^ (n + 1) = c ^ 2 := by
  rw [← pow_mul, ← pow_add, show n + 1 + (n + 1) = (2 * n + 1) + 1 by ring, pow_succ, pow_mul,
    pow_q]

theorem eq_zero_or_one_of_theta (c : Fq n) (h : c ^ 2 ^ (n + 1) = c) : c = 0 ∨ c = 1 := by
  have h2 := theta_theta c
  rw [h, h] at h2
  have : c * (c - 1) = 0 := by rw [mul_sub, mul_one, ← sq, ← h2, sub_self]
  rcases mul_eq_zero.mp this with h | h
  · exact Or.inl h
  · exact Or.inr (sub_eq_zero.mp h)

theorem traceθ_ne_one (c : Fq n) : traceθ n c ≠ 1 := by
  rw [traceθ_apply]
  intro h
  have h1 : c ^ 2 ^ (n + 1) = c + 1 := by
    calc c ^ 2 ^ (n + 1) = (c + c ^ 2 ^ (n + 1)) + c := by
          rw [add_comm c, add_assoc, add_self, add_zero]
      _ = c + 1 := by rw [h, add_comm]
  have h2 := theta_theta c
  rw [h1, add_pow_char_pow, one_pow, h1, add_assoc, add_self, add_zero] at h2
  have hc : c = 0 ∨ c = 1 := by
    have : c * (c - 1) = 0 := by rw [mul_sub, mul_one, ← sq, ← h2, sub_self]
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h)
  rcases hc with rfl | rfl
  · rw [zero_pow (by positivity), zero_add] at h1; exact zero_ne_one h1
  · rw [one_pow, add_self] at h1; exact one_ne_zero h1

theorem card_ker_traceθ : Nat.card (traceθ n).ker = 2 := by
  have : ((traceθ n).ker : Set (Fq n)) = {0, 1} := by
    ext c
    simp only [SetLike.mem_coe, AddMonoidHom.mem_ker, traceθ_apply, Set.mem_insert_iff,
      Set.mem_singleton_iff]
    constructor
    · intro h
      apply eq_zero_or_one_of_theta
      calc c ^ 2 ^ (n + 1) = (c + c ^ 2 ^ (n + 1)) + c := by
            rw [add_comm c, add_assoc, add_self, add_zero]
        _ = c := by rw [h, zero_add]
    · rintro (rfl | rfl)
      · simp
      · rw [one_pow, add_self]
  rw [show Nat.card (traceθ n).ker = Nat.card ((traceθ n).ker : Set (Fq n)) from rfl, this,
    Nat.card_coe_set_eq, Set.ncard_pair zero_ne_one]

/-- Every `b` is `traceθ c` or `traceθ c + 1`. -/
theorem exists_traceθ (b : Fq n) : ∃ c, traceθ n c = b ∨ traceθ n c + 1 = b := by
  have hidx : (traceθ n).range.index = 2 := by
    have h1 := (traceθ n).ker.card_mul_index
    rw [AddSubgroup.index_ker, card_ker_traceθ, card_Fq] at h1
    have h2 := (traceθ n).range.card_mul_index
    rw [card_Fq] at h2
    have hpos : 0 < Nat.card (traceθ n).range := Nat.card_pos
    rw [← h1] at h2
    nlinarith
  obtain ⟨a, ha⟩ := AddSubgroup.index_eq_two_iff.mp hidx
  have h1a : 1 + a ∈ (traceθ n).range := by
    rcases ha 1 with ⟨h, -⟩ | ⟨h, -⟩
    · exact h
    · exact absurd h (by rintro ⟨c, hc⟩; exact traceθ_ne_one c hc)
  rcases ha b with ⟨h, -⟩ | ⟨h, -⟩
  · have : b + 1 ∈ (traceθ n).range := by
      have := add_mem h h1a
      rwa [show b + a + (1 + a) = b + 1 + (a + a) by ring, add_self, add_zero] at this
    obtain ⟨c, hc⟩ := this
    exact ⟨c, Or.inr (by rw [hc, add_assoc, add_self, add_zero])⟩
  · obtain ⟨c, hc⟩ := h
    exact ⟨c, Or.inl hc⟩

/-! ### One class of cyclic subgroups of order `4` -/

theorem u_conj_u (c d b : Fq n) :
    u n c d * u n 1 b * (u n c d)⁻¹ = u n 1 (b + traceθ n c) := by
  rw [u_inv, u_mul_u, u_mul_u, u_inj, traceθ_apply, one_pow, mul_one]
  have h2 : (2 : Fq n) = 0 := two_eq_zero
  constructor
  · linear_combination c * h2
  · linear_combination (d + c * c ^ 2 ^ (n + 1)) * h2

theorem ρ_inv : (ρ n)⁻¹ = u n 1 1 := by
  rw [ρ, u_inv, one_pow, mul_one, zero_add]

/-- **Every element of order `4` is conjugate to `ρ` or `ρ⁻¹`.** -/
theorem exists_conj_ρ (hn : 1 ≤ n) {y : G n} (hy : orderOf y = 4) :
    ∃ x : G n, x * y * x⁻¹ = ρ n ∨ x * y * x⁻¹ = (ρ n)⁻¹ := by
  obtain ⟨Q, hQ⟩ := Ovoid.exists_sylow_of_twoPow (k := 2) (by rw [hy]; norm_num)
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (G n) (sylowS hn) Q
  rw [← hg, Ovoid.mem_sylow_smul] at hQ
  obtain ⟨a, b, hab⟩ := mem_S.mp hQ
  have ha : a ≠ 0 := by
    rintro rfl
    have h1 : (g⁻¹ * y * g) ^ 2 = 1 := by
      rw [← hab, sq, u_mul_u, zero_mul, add_zero, add_self, add_zero, u_zero_zero]
    have h2 : orderOf (g⁻¹ * y * g) = 4 := by
      rw [show g⁻¹ * y * g = g⁻¹ * y * g⁻¹⁻¹ by rw [inv_inv], ← MulAut.conj_apply,
        MulEquiv.orderOf_eq, hy]
    have := orderOf_dvd_of_pow_eq_one h1
    rw [h2] at this
    norm_num at this
  obtain ⟨κ, hκ⟩ := exists_unit_theta_div_sq hn (Units.mk0 a ha)⁻¹
  have e1 : h n κ * u n a b * (h n κ)⁻¹ = u n 1 (b / (κ : Fq n) ^ 2 ^ (n + 1)) := by
    rw [h_conj_u, hκ, Units.val_inv_eq_inv_val, Units.val_mk0, inv_mul_cancel₀ ha]
  obtain ⟨c, hc⟩ := exists_traceθ (b / (κ : Fq n) ^ 2 ^ (n + 1))
  refine ⟨u n c 0 * h n κ * g⁻¹, ?_⟩
  have e0 : (u n c 0 * h n κ * g⁻¹) * y * (u n c 0 * h n κ * g⁻¹)⁻¹ =
      u n c 0 * (h n κ * (g⁻¹ * y * g) * (h n κ)⁻¹) * (u n c 0)⁻¹ := by group
  rw [e0, ← hab, e1, u_conj_u]
  rcases hc with hc | hc
  · left; rw [← hc, add_self]; rfl
  · right; rw [← hc, add_comm (traceθ n c) 1, add_assoc, add_self, add_zero, ρ_inv]

/-! ### Conjugacy of the point stabilizers -/


theorem exists_smul_pair (hn : 1 ≤ n) {P P' : Sylow 2 (G n)} (hne : P ≠ P') :
    ∃ g : G n, g • sylowS hn = P ∧ g • sylowS' hn = P' := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨g₁, hg₁⟩ := MulAction.exists_smul_eq (G n) (sylowS hn) P
  have hW : g₁ • sylowS' hn ≠ P := by
    rw [← hg₁]; exact smul_ne_smul (sylowS'_ne hn)
  obtain ⟨⟨v, hv⟩, hv', -⟩ := (torusData hn).regular P (g₁ • sylowS' hn) P' hW hne.symm
  refine ⟨v * g₁, ?_, by rw [mul_smul]; exact hv'⟩
  rw [mul_smul, hg₁]
  exact mem_nz.mp (le_nz P hv)

theorem nz_eq_cj_B (hn : 1 ≤ n) (Q : Sylow 2 (G n)) : ∃ g : G n, nz Q = conjugateBy g (B n) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (G n) (sylowS hn) Q
  exact ⟨g, by rw [B_eq_nz hn, Points.cj_nz, hg]⟩

theorem normalizer_tor_eq_cj_N (hn : 1 ≤ n) {P P' : Sylow 2 (G n)} (hne : P ≠ P') :
    ∃ g : G n, Subgroup.normalizer ((tor P P' : Subgroup (G n)) : Set (G n)) = conjugateBy g (N n) := by
  obtain ⟨g, h1, h2⟩ := exists_smul_pair hn hne
  exact ⟨g, by rw [N, T_eq_tor hn, ← Subgroup.normalizer_conjugateBy, cj_tor, h1, h2]⟩

/-! ### The anisotropic tori `A±` and `M± = N(A±)` -/

/-- The anisotropic tori `A₊`, `A₋` of `Sz(q)` (orders `q ± r + 1`), representing the two
classes. -/
structure ToriData (n : ℕ) where
  Ap : Subgroup (G n)
  Am : Subgroup (G n)
  isAniso_Ap : Ovoid.IsAniso Ap
  isAniso_Am : Ovoid.IsAniso Am
  card_Ap : Nat.card Ap = 2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1
  card_Am : Nat.card Am = 2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1
  classes : ∀ A, Ovoid.IsAniso A → (∃ x, A = conjugateBy x Ap) ∨ (∃ x, A = conjugateBy x Am)

theorem nonempty_toriData (hn : 1 ≤ n) : Nonempty (ToriData n) := by
  obtain ⟨Ap, Am, h1, h2, h3, h4, h5⟩ := Ovoid.aniso_classes (isSz hn)
  exact ⟨⟨Ap, Am, h1, h2, h3, h4, h5⟩⟩

/-- A choice of `A₊`, `A₋`. -/
def toriData (hn : 1 ≤ n) : ToriData n := (nonempty_toriData hn).some

namespace ToriData

variable (D : ToriData n)

/-- `M₊ = N(A₊)`. -/
abbrev Mp : Subgroup (G n) := Subgroup.normalizer ((D.Ap : Subgroup (G n)) : Set (G n))

/-- `M₋ = N(A₋)`. -/
abbrev Mm : Subgroup (G n) := Subgroup.normalizer ((D.Am : Subgroup (G n)) : Set (G n))

variable (hn : 1 ≤ n)
include hn

theorem card_Mp : Nat.card D.Mp = 4 * (2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1) := by
  rw [D.isAniso_Ap.card_normalizer_eq (isSz hn), D.card_Ap]

theorem card_Mm : Nat.card D.Mm = 4 * (2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1) := by
  rw [D.isAniso_Am.card_normalizer_eq (isSz hn), D.card_Am]

theorem Mp_solvable : Group.IsSolvable D.Mp := D.isAniso_Ap.isSolvable_normalizer (isSz hn)

theorem Mm_solvable : Group.IsSolvable D.Mm := D.isAniso_Am.isSolvable_normalizer (isSz hn)

/-- `N(A)` for an anisotropic torus `A` is a conjugate of `M₊` or `M₋`. -/
theorem normalizer_aniso {A : Subgroup (G n)} (hA : Ovoid.IsAniso A) :
    (∃ x, Subgroup.normalizer (A : Set (G n)) = conjugateBy x D.Mp) ∨
      (∃ x, Subgroup.normalizer (A : Set (G n)) = conjugateBy x D.Mm) := by
  rcases D.classes A hA with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · exact Or.inl ⟨x, Subgroup.normalizer_conjugateBy x D.Ap⟩
  · exact Or.inr ⟨x, Subgroup.normalizer_conjugateBy x D.Am⟩

theorem isAniso_of_cj {M : Subgroup (G n)} (hM : ∃ g : G n, M = conjugateBy g D.Mp ∨ M = conjugateBy g D.Mm) :
    ∃ A : Subgroup (G n), Ovoid.IsAniso A ∧ M = Subgroup.normalizer (A : Set (G n)) := by
  obtain ⟨g, rfl | rfl⟩ := hM
  · exact ⟨conjugateBy g D.Ap, D.isAniso_Ap.conj g, (Subgroup.normalizer_conjugateBy g D.Ap).symm⟩
  · exact ⟨conjugateBy g D.Am, D.isAniso_Am.conj g, (Subgroup.normalizer_conjugateBy g D.Am).symm⟩

/-- **`M_C4_inside`**: `2`-subgroups of conjugates of `M±` have order `≤ 4`. -/
theorem M_C4_inside : ∀ M : Subgroup (G n), (∃ g : G n, M = conjugateBy g D.Mp ∨ M = conjugateBy g D.Mm) →
    ∀ P : Subgroup (G n), P ≤ M → IsPGroup 2 P → Nat.card P ≤ 4 := by
  intro M hM P hPM hP
  obtain ⟨A, hA, rfl⟩ := D.isAniso_of_cj hn hM
  exact hA.card_le_four (isSz hn) hPM hP

/-- **Suzuki's subgroup theorem** ([Sz, Thm 9]; `SzSubgroupData.subgroups`). -/
theorem subgroups : ∀ H : Subgroup (G n),
    (∃ g : G n, H ≤ conjugateBy g (B n)) ∨ (∃ g : G n, H ≤ conjugateBy g (N n)) ∨ (∃ g : G n, H ≤ conjugateBy g D.Mp) ∨
    (∃ g : G n, H ≤ conjugateBy g D.Mm) ∨
    ∃ j, 1 ≤ j ∧ (2 * j + 1) ∣ (2 * n + 1) ∧ Nonempty (H ≃* TauCeti.suzukiGroup j) := by
  intro H
  rcases Ovoid.subgroup_classification (isSz hn) H with ⟨Q, hQ⟩ | ⟨P, P', hne, hH⟩ |
    ⟨A, hA, hH⟩ | ⟨k, hk, hSz⟩
  · obtain ⟨g, hg⟩ := nz_eq_cj_B hn Q
    exact Or.inl ⟨g, hg ▸ hQ⟩
  · obtain ⟨g, hg⟩ := normalizer_tor_eq_cj_N hn hne
    exact Or.inr (Or.inl ⟨g, hg ▸ hH⟩)
  · rcases D.normalizer_aniso hn hA with ⟨x, hx⟩ | ⟨x, hx⟩
    · exact Or.inr (Or.inr (Or.inl ⟨x, hx ▸ hH⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨x, hx ▸ hH⟩)))
  · obtain ⟨a, ha, rfl, ⟨e⟩⟩ := CFSG.LieType.SuzukiSubgroups.exists_mulEquiv_sz hSz
    exact Or.inr (Or.inr (Or.inr (Or.inr ⟨a, ha, hk, ⟨e.trans (mulEquivSz a).symm⟩⟩)))

/-- Every solvable subgroup lies in a conjugate of `B`, `N`, `M₊` or `M₋` (the `cover` input of
`MaxSolvable.SolvList`). -/
theorem cover : ∀ S : Subgroup (G n), Group.IsSolvable S →
    ∃ (i : Fin 4) (g : G n), S ≤ conjugateBy g (OSExamples.suzMax (B n) (N n) D.Mp D.Mm i) := by
  intro S hS
  rcases D.subgroups hn S with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨j, hj, -, ⟨e⟩⟩
  · exact ⟨0, g, hg⟩
  · exact ⟨1, g, hg⟩
  · exact ⟨2, g, hg⟩
  · exact ⟨3, g, hg⟩
  · exact absurd (Group.isSolvable_of_surjective (f := e.toMonoidHom) e.surjective) (not_isSolvable hj)

end ToriData

/-! ### The rows of `ρ` and `σ = ρ²` -/

/-- A nonidentity element of `S` normalizing `Q` forces `Q = S`. -/
theorem eq_sylowS_of_mem (hn : 1 ≤ n) {Q : Sylow 2 (G n)} {y : G n} (hyS : y ∈ S n)
    (hy1 : y ≠ 1) (hyQ : y ∈ nz Q) : Q = sylowS hn := by
  by_contra hne
  have hS : y ∈ nz (sylowS hn) := le_nz _ hyS
  exact hy1 (Ovoid.partition_unique_sylow_tor (isSz hn) (Ne.symm hne) (Q := sylowS hn) hyS
    ⟨hS, hyQ⟩)

theorem cj_B_eq (hn : 1 ≤ n) (g : G n) : conjugateBy g (B n) = nz (g • sylowS hn) := by
  rw [B_eq_nz hn, Points.cj_nz]

theorem card_zpowers_ρ : Nat.card (zpowers (ρ n)) = 4 := by
  rw [Nat.card_zpowers, orderOf_ρ]

theorem orderOf_ρ_sq : orderOf (ρ n ^ 2) = 2 := by
  rw [ρ_sq]; exact orderOf_u_zero_one

theorem ρ_ne_one : ρ n ≠ 1 := by
  intro h; have := orderOf_ρ (n := n); rw [h, orderOf_one] at this; norm_num at this

theorem ρ_sq_ne_one : ρ n ^ 2 ≠ 1 := by
  intro h; have := orderOf_ρ_sq (n := n); rw [h, orderOf_one] at this; norm_num at this

theorem not_dvd_of_odd_card {H : Subgroup (G n)} (hH : Odd (Nat.card H)) {y : G n} (hy : y ∈ H)
    (hy2 : 2 ∣ orderOf y) : False := by
  have : orderOf y ∣ Nat.card H := by
    rw [← Subgroup.orderOf_mk y hy]; exact orderOf_dvd_natCard _
  exact (Nat.not_even_iff_odd.mpr hH) (even_iff_two_dvd.mpr (hy2.trans this))

theorem odd_card_cj_T (g : G n) : Odd (Nat.card (conjugateBy g (T n))) := by
  rw [Ovoid.card_cnj, card_T]; exact odd_q_sub_one

namespace ToriData

variable (D : ToriData n) (hn : 1 ≤ n)
include hn

/-- Maximal solvable subgroups are conjugates of `B`, `N`, `M₊`, `M₋`. -/
theorem isMaxSolvable_cases {L : Subgroup (G n)} (hL : IsMaxSolvable L) :
    (∃ g, L = conjugateBy g (B n)) ∨ (∃ g, L = conjugateBy g (N n)) ∨ (∃ g, L = conjugateBy g D.Mp) ∨
      (∃ g, L = conjugateBy g D.Mm) := by
  obtain ⟨i, g, hi⟩ := D.cover hn L hL.1
  have hsol : ∀ i : Fin 4, Group.IsSolvable (OSExamples.suzMax (B n) (N n) D.Mp D.Mm i) := by
    intro i
    fin_cases i
    · exact B_solvable
    · exact N_solvable hn
    · exact D.Mp_solvable hn
    · exact D.Mm_solvable hn
  have he := hL.2 _ hi (Subgroup.isSolvable_conjugateBy g (hsol i))
  fin_cases i
  · exact Or.inl ⟨g, he.symm⟩
  · exact Or.inr (Or.inl ⟨g, he.symm⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨g, he.symm⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨g, he.symm⟩))

/-- `ρ` lies in a conjugate `M'` of `N(A)` with `M' ⊓ N(⟨ρ⟩) = ⟨ρ⟩`. -/
theorem exists_row_ρ {A : Subgroup (G n)} (hA : Ovoid.IsAniso A) :
    ∃ x : G n, ρ n ∈ conjugateBy x (Subgroup.normalizer (A : Set (G n))) ∧
      conjugateBy x (Subgroup.normalizer (A : Set (G n))) ⊓
        Subgroup.normalizer ((zpowers (ρ n) : Subgroup (G n)) : Set (G n)) = zpowers (ρ n) := by
  obtain ⟨y, hyN, hy4⟩ := hA.exists_orderOf_four_mem (isSz hn)
  obtain ⟨x, hx⟩ := exists_conj_ρ hn hy4
  have hρ : ρ n ∈ conjugateBy x (Subgroup.normalizer (A : Set (G n))) := by
    rw [Ovoid.mem_cnj]
    rcases hx with hx | hx
    · rw [← hx]; simpa [mul_assoc] using hyN
    · rw [show ρ n = (x * y * x⁻¹)⁻¹ by rw [hx, inv_inv]]
      simpa [mul_assoc] using inv_mem hyN
  refine ⟨x, hρ, ?_⟩
  have hle : zpowers (ρ n) ≤ conjugateBy x (Subgroup.normalizer (A : Set (G n))) ⊓
      Subgroup.normalizer ((zpowers (ρ n) : Subgroup (G n)) : Set (G n)) :=
    le_inf ((zpowers_le).mpr hρ) le_normalizer
  refine (Subgroup.eq_of_le_of_card_ge hle ?_).symm
  rw [card_zpowers_ρ]
  have hp : IsPGroup 2 ↥(conjugateBy x (Subgroup.normalizer (A : Set (G n))) ⊓
      Subgroup.normalizer ((zpowers (ρ n) : Subgroup (G n)) : Set (G n))) :=
    (sylowS hn).isPGroup.to_le (inf_le_right.trans (normalizer_ρ_le hn))
  rw [← Subgroup.normalizer_conjugateBy] at hp ⊢
  exact (hA.conj x).card_le_four (isSz hn) inf_le_left hp

/-- **The row of `ρ` in `M₊`** (`MpR`, `ρ_mem_MpR`, `MpR_cent`). -/
theorem exists_MpR : ∃ MpR : Subgroup (G n), (∃ g : G n, MpR = conjugateBy g D.Mp) ∧ ρ n ∈ MpR ∧
    MpR ⊓ Subgroup.normalizer ((zpowers (ρ n) : Subgroup (G n)) : Set (G n)) = zpowers (ρ n) := by
  obtain ⟨x, h1, h2⟩ := exists_row_ρ hn D.isAniso_Ap
  exact ⟨_, ⟨x, rfl⟩, h1, h2⟩

/-- **The row of `ρ` in `M₋`** (`MmR`, `ρ_mem_MmR`, `MmR_cent`). -/
theorem exists_MmR : ∃ MmR : Subgroup (G n), (∃ g : G n, MmR = conjugateBy g D.Mm) ∧ ρ n ∈ MmR ∧
    MmR ⊓ Subgroup.normalizer ((zpowers (ρ n) : Subgroup (G n)) : Set (G n)) = zpowers (ρ n) := by
  obtain ⟨x, h1, h2⟩ := exists_row_ρ hn D.isAniso_Am
  exact ⟨_, ⟨x, rfl⟩, h1, h2⟩

theorem not_four_dvd_card_N (g : G n) {y : G n} (hy : y ∈ conjugateBy g (N n)) (h4 : orderOf y = 4) :
    False := by
  have : orderOf y ∣ Nat.card (conjugateBy g (N n)) := by
    rw [← Subgroup.orderOf_mk y hy]; exact orderOf_dvd_natCard _
  rw [Ovoid.card_cnj, card_N hn, h4] at this
  have h2 : 2 ∣ 2 ^ (2 * n + 1) - 1 := by
    obtain ⟨k, hk⟩ := this
    exact ⟨k, by omega⟩
  exact (Nat.not_even_iff_odd.mpr odd_q_sub_one) (even_iff_two_dvd.mpr h2)

/-- **`rho_above`** (`SuzukiData`). -/
theorem rho_above : ∀ L : Subgroup (G n),
    (IsMaxSolvable L ∨ ∃ (j : Fin 3) (g : G n), L = conjugateBy g (OSExamples.suzCands (T n) (ρ n) j)) →
    zpowers (ρ n) < L →
    L ⊓ Subgroup.normalizer ((zpowers (ρ n) : Subgroup (G n)) : Set (G n)) = zpowers (ρ n) →
    (∃ g : G n, L = conjugateBy g D.Mp) ∨ ∃ g : G n, L = conjugateBy g D.Mm := by
  intro L hL hlt hcent
  have hρL : ρ n ∈ L := hlt.le (mem_zpowers _)
  have hcard : 4 < Nat.card L := by
    have := Subgroup.card_lt_of_lt hlt; rwa [card_zpowers_ρ] at this
  rcases hL with hL | ⟨j, g, rfl⟩
  · rcases D.isMaxSolvable_cases hn hL with ⟨g, rfl⟩ | ⟨g, rfl⟩ | h | h
    · exfalso
      rw [cj_B_eq hn] at hρL hcent
      have hQ := eq_sylowS_of_mem hn ρ_mem_S ρ_ne_one hρL
      rw [hQ] at hcent
      have hle : Subgroup.normalizer ((zpowers (ρ n) : Subgroup (G n)) : Set (G n)) ≤
          nz (sylowS hn) := (normalizer_ρ_le hn).trans (le_nz (sylowS hn))
      rw [inf_eq_right.mpr hle] at hcent
      exact (ρ_lt_normalizer hn).ne hcent.symm
    · exact absurd (not_four_dvd_card_N hn g hρL orderOf_ρ) id
    · exact Or.inl h
    · exact Or.inr h
  · exfalso
    fin_cases j
    · exact not_dvd_of_odd_card (odd_card_cj_T g) hρL (by rw [orderOf_ρ]; norm_num)
    · have : Nat.card (conjugateBy g (OSExamples.suzCands (T n) (ρ n) 1)) = 4 := by
        rw [Ovoid.card_cnj]; exact card_zpowers_ρ
      simp only [Fin.mk_one] at hcard
      omega
    · have : Nat.card (conjugateBy g (OSExamples.suzCands (T n) (ρ n) 2)) = 2 := by
        rw [Ovoid.card_cnj]
        change Nat.card (zpowers (ρ n ^ 2)) = 2
        rw [Nat.card_zpowers, orderOf_ρ_sq]
      simp only [Fin.reduceFinMk] at hcard
      omega

/-- A conjugate of `M₊` or `M₋` containing an involution `σ` contains an element of order `4`
whose powers contain `σ`. -/
theorem exists_four_above {A : Subgroup (G n)} (hA : Ovoid.IsAniso A) {σ : G n}
    (hσ : σ ∈ Subgroup.normalizer (A : Set (G n))) (hσ2 : orderOf σ = 2) :
    ∃ y ∈ Subgroup.normalizer (A : Set (G n)), orderOf y = 4 ∧ σ ∈ zpowers y := by
  set L := Subgroup.normalizer (A : Set (G n))
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hp : IsPGroup 2 (zpowers (⟨σ, hσ⟩ : L)) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, Subgroup.orderOf_mk, hσ2, pow_one])
  obtain ⟨P', hP'⟩ := hp.exists_le_sylow
  let P : Subgroup (G n) := (P' : Subgroup L).map L.subtype
  have hPL : P ≤ L := by rintro _ ⟨z, -, rfl⟩; exact z.2
  have hcP : Nat.card P = Nat.card P' := card_map_of_injective L.subtype_injective
  have hσP : σ ∈ P := ⟨⟨σ, hσ⟩, hP' (mem_zpowers _), rfl⟩
  have hPp : IsPGroup 2 P := P'.isPGroup.map L.subtype
  have hle4 := hA.card_le_four (isSz hn) hPL hPp
  have hP4 : Nat.card P = 4 := by
    obtain ⟨k, hk⟩ := P'.isPGroup.exists_card_eq
    have hidx := P'.card_mul_index
    have hnd := P'.not_dvd_index
    have hL4 : 4 ∣ Nat.card L := by rw [hA.card_normalizer_eq (isSz hn)]; exact Dvd.intro _ rfl
    rw [hcP, hk] at hle4 ⊢
    rw [hk] at hidx
    have hk2 : k ≤ 2 := by
      by_contra h
      have : 2 ^ 3 ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)
      omega
    interval_cases k
    · exfalso; rw [pow_zero, one_mul] at hidx; rw [← hidx] at hL4
      exact hnd ((by norm_num : 2 ∣ 4).trans hL4)
    · exfalso; rw [pow_one] at hidx; rw [← hidx] at hL4
      obtain ⟨c, hc⟩ := hL4
      exact hnd ⟨c, by omega⟩
    · rfl
  obtain ⟨y, hyP, hy4⟩ := hA.exists_orderOf_four (isSz hn) hPL hP4
  have hPy : P = zpowers y := by
    refine (Subgroup.eq_of_le_of_card_ge ((zpowers_le).mpr hyP) ?_).symm
    rw [Nat.card_zpowers, hy4, hP4]
  exact ⟨y, hPL hyP, hy4, hPy ▸ hσP⟩

/-- **`sigma_above`** (`SuzukiData`). -/
theorem sigma_above : ∀ L : Subgroup (G n),
    (IsMaxSolvable L ∨ ∃ (j : Fin 3) (g : G n), L = conjugateBy g (OSExamples.suzCands (T n) (ρ n) j)) →
    zpowers (ρ n ^ 2) < L →
    L ⊓ Subgroup.normalizer ((zpowers (ρ n ^ 2) : Subgroup (G n)) : Set (G n)) =
      zpowers (ρ n ^ 2) →
    ∃ g : G n, L = conjugateBy g (N n) := by
  intro L hL hlt hcent
  rw [normalizer_sq hn] at hcent
  have hσL : ρ n ^ 2 ∈ L := hlt.le (mem_zpowers _)
  have hσS : ρ n ^ 2 ∈ S n := pow_mem ρ_mem_S 2
  have hcard2 : Nat.card (zpowers (ρ n ^ 2)) = 2 := by rw [Nat.card_zpowers, orderOf_ρ_sq]
  -- an element `y ∈ L` whose powers contain `σ` lies in `S`, hence in `⟨σ⟩`
  have key : ∀ y ∈ L, ρ n ^ 2 ∈ zpowers y → orderOf y = 4 → False := by
    intro y hyL hσy hy4
    have hyC : y ∈ Subgroup.centralizer ({ρ n ^ 2} : Set (G n)) := by
      rw [Ovoid.mem_centralizer_singleton]
      obtain ⟨k, hk⟩ := mem_zpowers_iff.mp hσy
      rw [← hk]; exact (Commute.zpow_left (Commute.refl y) k).eq
    have hyS : y ∈ S n := by
      rw [← normalizer_sq hn, normalizer_zpowers_involution orderOf_ρ_sq]; exact hyC
    have hyσ : y ∈ zpowers (ρ n ^ 2) := hcent ▸ ⟨hyL, hyS⟩
    have : orderOf y ∣ Nat.card (zpowers (ρ n ^ 2)) := by
      rw [← Subgroup.orderOf_mk y hyσ]; exact orderOf_dvd_natCard _
    rw [hcard2, hy4] at this; norm_num at this
  rcases hL with hL | ⟨j, g, rfl⟩
  · rcases (toriData hn).isMaxSolvable_cases hn hL with ⟨g, rfl⟩ | h | ⟨g, rfl⟩ | ⟨g, rfl⟩
    · exfalso
      rw [cj_B_eq hn] at hσL hcent
      have hQ := eq_sylowS_of_mem hn hσS ρ_sq_ne_one hσL
      rw [hQ] at hcent
      have : S n ≤ zpowers (ρ n ^ 2) := hcent ▸ le_inf (le_nz (sylowS hn)) le_rfl
      have := Subgroup.card_le_of_le this
      rw [card_S, hcard2] at this
      have h8 := eight_le_q hn
      nlinarith
    · exact h
    · exfalso
      rw [← Subgroup.normalizer_conjugateBy] at hσL
      obtain ⟨y, hyL, hy4, hσy⟩ := exists_four_above hn ((toriData hn).isAniso_Ap.conj g) hσL orderOf_ρ_sq
      rw [Subgroup.normalizer_conjugateBy] at hyL
      exact key y hyL hσy hy4
    · exfalso
      rw [← Subgroup.normalizer_conjugateBy] at hσL
      obtain ⟨y, hyL, hy4, hσy⟩ := exists_four_above hn ((toriData hn).isAniso_Am.conj g) hσL orderOf_ρ_sq
      rw [Subgroup.normalizer_conjugateBy] at hyL
      exact key y hyL hσy hy4
  · exfalso
    fin_cases j
    · exact not_dvd_of_odd_card (odd_card_cj_T g) hσL (by rw [orderOf_ρ_sq])
    · have hL : conjugateBy g (OSExamples.suzCands (T n) (ρ n) 1) = zpowers (g * ρ n * g⁻¹) := by
        change (zpowers (ρ n)).map _ = _
        rw [MonoidHom.map_zpowers]; rfl
      simp only [Fin.mk_one] at hσL
      rw [hL] at hσL
      exact key _ (hL ▸ mem_zpowers _) hσL (by
        rw [show g * ρ n * g⁻¹ = MulAut.conj g (ρ n) from rfl, MulEquiv.orderOf_eq, orderOf_ρ])
    · have : Nat.card (conjugateBy g (OSExamples.suzCands (T n) (ρ n) 2)) = 2 := by
        rw [Ovoid.card_cnj]; exact hcard2
      have := Subgroup.card_lt_of_lt hlt
      simp only [Fin.reduceFinMk] at this
      omega

end ToriData

end CDCompact.Suzuki
