/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Basic
import CDCompact.FiniteSimpleGroups.Suzuki.Points
import CDCompact.FiniteSimpleGroups.PSL2.Involutions
import CDCompact.FiniteSimpleGroups.PSL2.Intersections
import TauCeti.Algebra.Group.Subgroup.ZPowers
import CDCompact.Shared.GroupTheory.Subgroup.Dihedral

/-!
# `Sz(q)`: the Borel level ("G0" of the P10 study)

`G = Sz(q) = TauCeti.suzukiGroup n`, `n ≥ 1`, `q = 2^(2n+1)`, `θ = 2^(n+1)`. With
`S = {u(a,b)}`, `T = {h(κ)}`, `B = T S` (`Suzuki/Basic.lean`) and `N = N(T)`:

* `sylowS`: `S` is a Sylow `2`-subgroup; `B_eq_normalizer`: `B = N(S)`; `T_eq_tor`:
  `T = N(S) ⊓ N(S^w)` (a two-point stabilizer, `Suzuki/Points.lean`);
* orders `|N| = 2(q-1)`, `T` cyclic and commutative, `B ⊓ N = T`, `N_unique`, `hallT`,
  `N_dihedral` (`N = T ∪ T w`, `w` inverts `T`), `N_inv` (involutions of `N` are `N`-conjugate),
  `B_solvable`, `N_solvable`, `S_TI` (`S ⊓ S^g = 1` or `S`);
* `Z = S ⊓ C(S) = {u(0,b)}` (`mem_Z`), every involution of `S` lies in `Z` (`involution_mem_Z`),
  `T` is transitive on `Z^#`; **one class of involutions** (`inv_conj`);
* `ρ = u(1,0)` of order `4`: `N(⟨ρ²⟩) = S`, `N(⟨ρ⟩) ≤ S`, `⟨ρ⟩ < N(⟨ρ⟩)`;
* **subgroups between `T` and `B`** (`T_between`): `T`, `R = Z ⊔ T`, `B`; `|R| = q(q-1)`;
* arithmetic: `gcd(q-1, q ± r + 1) = 1` (`coprime_p`, `coprime_m`).
-/

open Subgroup (conjugateBy mem_conjugateBy)
open TauCeti TauCeti.Suzuki
open CDCompact.Suzuki.Points

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.Suzuki

variable {n : ℕ}

/-! ### Field facts -/

theorem two_eq_zero : (2 : Fq n) = 0 := CharTwo.two_eq_zero

theorem add_self (a : Fq n) : a + a = 0 := CharTwo.add_self_eq_zero a

theorem eight_le_q (hn : 1 ≤ n) : 8 ≤ 2 ^ (2 * n + 1) := by
  calc 8 = 2 ^ 3 := by norm_num
    _ ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)

theorem odd_q_sub_one : Odd (2 ^ (2 * n + 1) - 1) := by
  have : 2 ≤ 2 ^ (2 * n + 1) := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have he : Even (2 ^ (2 * n + 1)) := (Nat.even_pow' (by omega)).mpr even_two
  exact Nat.Even.sub_odd (by omega) he odd_one

theorem exists_ne_zero_ne_one (hn : 1 ≤ n) : ∃ c : Fq n, c ≠ 0 ∧ c ≠ 1 := by
  by_contra hc
  push Not at hc
  have hs : Function.Surjective (fun b : Bool => if b then (1 : Fq n) else 0) := by
    intro c
    by_cases h0 : c = 0
    · exact ⟨false, by simp [h0]⟩
    · exact ⟨true, by simp [hc c h0]⟩
  have := Nat.card_le_card_of_surjective _ hs
  rw [card_Fq, Nat.card_eq_fintype_card, Fintype.card_bool] at this
  have := eight_le_q hn
  omega

theorem theta_bijective : Function.Bijective (fun x : Fq n => x ^ 2 ^ (n + 1)) := by
  have := bijective_iterateFrobenius (Fq n) 2 (n + 1)
  convert this using 1
  funext x
  rw [iterateFrobenius_def]

/-- `κ ↦ κ^θ` is surjective on units. -/
theorem exists_unit_pow_theta (μ : (Fq n)ˣ) : ∃ κ : (Fq n)ˣ, (κ : Fq n) ^ 2 ^ (n + 1) = μ := by
  obtain ⟨b, hb⟩ := theta_bijective.2 (μ : Fq n)
  have hb0 : b ≠ 0 := by
    rintro rfl
    exact μ.ne_zero (by simpa using hb.symm)
  exact ⟨Units.mk0 b hb0, hb⟩

theorem coprime_card_units_theta_sub_two (hn : 1 ≤ n) :
    (Nat.card (Fq n)ˣ).Coprime (2 ^ (n + 1) - 2) := by
  rw [card_units_Fq]
  have h2 : 2 ^ (n + 1) - 2 = 2 * (2 ^ n - 1) := by
    rw [pow_succ]
    have : 1 ≤ 2 ^ n := Nat.one_le_two_pow
    omega
  rw [h2]
  refine Nat.Coprime.mul_right ?_ ?_
  · exact Nat.coprime_two_right.mpr odd_q_sub_one
  · rw [Nat.Coprime, Nat.pow_sub_one_gcd_pow_sub_one]
    have : (2 * n + 1).gcd n = 1 := by
      rw [Nat.gcd_comm, Nat.gcd_rec, show (2 * n + 1) % n = 1 % n by
        rw [Nat.add_mod, Nat.mul_mod_left, zero_add, Nat.mod_mod]]
      rcases Nat.lt_or_ge 1 n with h | h
      · rw [Nat.mod_eq_of_lt h, Nat.gcd_one_left]
      · have : n = 1 := by omega
        subst this; rfl
    rw [this]; norm_num

/-- `κ ↦ κ^θ / κ²` is surjective on units. -/
theorem exists_unit_theta_div_sq (hn : 1 ≤ n) (μ : (Fq n)ˣ) :
    ∃ κ : (Fq n)ˣ, (κ : Fq n) ^ 2 ^ (n + 1) / (κ : Fq n) ^ 2 = μ := by
  let e := powCoprime (coprime_card_units_theta_sub_two hn)
  refine ⟨e.symm μ, ?_⟩
  have he : (e.symm μ) ^ (2 ^ (n + 1) - 2) = μ := e.apply_symm_apply μ
  have hsplit : 2 ^ (n + 1) = (2 ^ (n + 1) - 2) + 2 := by
    have : 2 ≤ 2 ^ (n + 1) := by
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ (n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  have hne : ((e.symm μ : (Fq n)ˣ) : Fq n) ^ 2 ≠ 0 := pow_ne_zero _ (Units.ne_zero _)
  rw [hsplit, pow_add, mul_div_assoc, div_self hne, mul_one, ← Units.val_pow_eq_pow_val, he]

/-! ### Unipotent computations -/

theorem u_sq (a b : Fq n) : u n a b * u n a b = u n 0 (a * a ^ 2 ^ (n + 1)) := by
  rw [u_mul_u, add_self, add_self, zero_add]

theorem u_zero_mul_u_zero (b d : Fq n) : u n 0 b * u n 0 d = u n 0 (b + d) := by
  rw [u_mul_u, add_zero, zero_mul, add_zero]

theorem u_mul_u_zero (a b d : Fq n) : u n a b * u n 0 d = u n a (b + d) := by
  rw [u_mul_u, add_zero, zero_pow (by positivity), mul_zero, add_zero]

theorem u_zero_commute (b : Fq n) (x : G n) (hx : x ∈ S n) : x * u n 0 b = u n 0 b * x := by
  obtain ⟨c, d, rfl⟩ := mem_S.mp hx
  rw [u_mul_u_zero, u_mul_u, zero_add, zero_mul, add_zero, add_comm d b]

theorem h_conj_u_zero (κ : (Fq n)ˣ) (b : Fq n) :
    h n κ * u n 0 b * (h n κ)⁻¹ = u n 0 (b / (κ : Fq n) ^ 2 ^ (n + 1)) := by
  rw [h_conj_u, mul_zero]

/-! ### `S` is Sylow, `B = N(S)` -/

variable (hn : 1 ≤ n)
include hn

/-- `S` as a Sylow `2`-subgroup. -/
def sylowS : Sylow 2 (G n) where
  toSubgroup := S n
  maximal_isPGroup := ⟨isPGroup_unipotentSubgroupOf n, fun Q hQ hSQ => by
    obtain ⟨P, hP⟩ := hQ.exists_le_sylow
    have hc := (torusData hn).card_sylow P
    refine (Subgroup.eq_of_le_of_card_ge hSQ ?_).symm.le
    calc Nat.card Q ≤ Nat.card P := Subgroup.card_le_of_le hP
      _ = Nat.card (S n) := by rw [hc, card_S]⟩

@[simp] theorem coe_sylowS : ((sylowS hn : Sylow 2 (G n)) : Subgroup (G n)) = S n := rfl

theorem B_eq_normalizer : B n = Subgroup.normalizer ((S n : Subgroup (G n)) : Set (G n)) := by
  refine Subgroup.eq_of_le_of_card_ge B_le_normalizer_S ?_
  have := card_normalizer_sylow hn (sylowS hn)
  rw [coe_sylowS] at this
  rw [this, card_B]

theorem B_eq_nz : B n = nz (sylowS hn) := B_eq_normalizer hn

/-- The second fixed point `S^w` of `T`. -/
def sylowS' : Sylow 2 (G n) := w n • sylowS hn

theorem sylowS'_ne : sylowS' hn ≠ sylowS hn := by
  intro h
  apply w_not_mem_B (n := n)
  rw [B_eq_nz hn, mem_nz]
  exact h

theorem w_smul_sylowS' : w n • sylowS' hn = sylowS hn := by
  rw [sylowS', ← mul_smul, w_mul_w, one_smul]

theorem w_conj_mem_T {x : G n} (hx : x ∈ T n) : w n * x * w n ∈ T n := by
  obtain ⟨κ, rfl⟩ := mem_T.mp hx
  rw [w_mul_h_mul_w]
  exact h_mem_T _

omit hn in
theorem w_mem_normalizer_T : w n ∈ Subgroup.normalizer ((T n : Subgroup (G n)) : Set (G n)) := by
  rw [Subgroup.mem_normalizer_iff]
  intro x
  constructor
  · intro hx
    rw [w_inv]
    -- `w_conj_mem_T` does not need `hn`
    obtain ⟨κ, rfl⟩ := mem_T.mp hx
    rw [w_mul_h_mul_w]
    exact h_mem_T _
  · intro hx
    rw [w_inv] at hx
    obtain ⟨κ, hκ⟩ := mem_T.mp hx
    have : x = w n * (w n * x * w n) * w n := by
      rw [show w n * (w n * x * w n) * w n = (w n * w n) * x * (w n * w n) by group, w_mul_w]
      group
    rw [this, ← hκ, w_mul_h_mul_w]
    exact h_mem_T _

theorem T_eq_tor : T n = tor (sylowS hn) (sylowS' hn) := by
  refine Subgroup.eq_of_le_of_card_ge (le_inf ?_ ?_) ?_
  · rw [← B_eq_nz hn]
    exact T_le_B
  · intro x hx
    rw [sylowS', ← cj_nz, mem_conjugateBy, ← B_eq_nz hn, w_inv]
    exact T_le_B (w_conj_mem_T hn hx)
  · rw [card_tor (torusData hn) (sylowS'_ne hn).symm, card_T]

/-! ### `N = N(T)` -/

variable (n) in
/-- `N = N(T)`. -/
abbrev N : Subgroup (G n) := Subgroup.normalizer ((T n : Subgroup (G n)) : Set (G n))

theorem three_le_q : 3 ≤ 2 ^ (2 * n + 1) := by have := eight_le_q hn; omega

theorem card_N : Nat.card (N n) = 2 * (2 ^ (2 * n + 1) - 1) := by
  rw [N, T_eq_tor hn, card_normalizer_tor (torusData hn) (three_le_q hn) (sylowS'_ne hn).symm]

theorem B_inf_N : B n ⊓ N n = T n := by
  rw [N, T_eq_tor hn, B_eq_nz hn,
    nz_inf_normalizer_tor (torusData hn) (three_le_q hn) (sylowS'_ne hn).symm]

theorem N_unique (g : G n) (hg : T n ≤ conjugateBy g (N n)) : conjugateBy g (N n) = N n := by
  rw [N, T_eq_tor hn] at hg ⊢
  exact cj_normalizer_tor_eq (torusData hn) (three_le_q hn) odd_q_sub_one
    (sylowS'_ne hn).symm hg

theorem hallT (L : Subgroup (G n)) (hL : L ≤ B n) (hLg : ∃ g, L = conjugateBy g (T n)) :
    ∃ b ∈ B n, conjugateBy b (T n) = L := by
  obtain ⟨g, hg⟩ := hLg
  rw [T_eq_tor hn] at hg ⊢
  rw [B_eq_nz hn] at hL
  obtain ⟨b, hb, hbL⟩ := exists_cj_tor_eq (torusData hn) (three_le_q hn) (sylowS'_ne hn).symm hL hg
  exact ⟨b, (B_eq_nz hn).symm ▸ le_nz _ hb, hbL⟩

omit hn in
theorem T_comm (x y : G n) (hx : x ∈ T n) (hy : y ∈ T n) : x * y = y * x := by
  obtain ⟨κ, rfl⟩ := mem_T.mp hx
  obtain ⟨μ, rfl⟩ := mem_T.mp hy
  rw [← h_mul, ← h_mul, mul_comm]

theorem T_cyclic : IsCyclic (T n) := by
  rw [T_eq_tor hn]
  exact (torusData hn).inf_normalizer_isCyclic _ _ (sylowS'_ne hn).symm

omit hn in
theorem T_le_N : T n ≤ N n := Subgroup.le_normalizer

omit hn in
theorem odd_card_T : Odd (Nat.card (T n)) := by rw [card_T]; exact odd_q_sub_one

omit hn in
/-- `w` inverts `T`. -/
theorem w_inverts (a : G n) (ha : a ∈ T n) : w n * a * (w n)⁻¹ = a⁻¹ := by
  obtain ⟨κ, rfl⟩ := mem_T.mp ha
  rw [w_inv, w_mul_h_mul_w, h_inv]

/-- `N = T ∪ T w`. -/
theorem N_dihedral (x : G n) (hx : x ∈ N n) : x ∈ T n ∨ x * w n ∈ T n := by
  have hne := (sylowS'_ne hn).symm
  rw [N, T_eq_tor hn] at hx
  rw [T_eq_tor hn]
  rcases (mem_normalizer_tor_iff (torusData hn) (three_le_q hn) hne).mp hx with
    ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨mem_nz.mpr h1, mem_nz.mpr h2⟩
  · refine Or.inr ⟨mem_nz.mpr ?_, mem_nz.mpr ?_⟩
    · rw [mul_smul, ← sylowS', h2]
    · rw [mul_smul, w_smul_sylowS', h1]

/-- Involutions of `N` are `N`-conjugate. -/
theorem N_inv (x y : G n) (hx : x ∈ N n) (hy : y ∈ N n) (hx2 : orderOf x = 2)
    (hy2 : orderOf y = 2) : ∃ d ∈ N n, d * x * d⁻¹ = y :=
  Subgroup.exists_conj_eq_of_orderOf_eq_two_of_odd_card w_inverts odd_card_T T_le_N
    (N_dihedral hn) hx hy hx2 hy2

theorem N_solvable : Group.IsSolvable (N n) :=
  Subgroup.isSolvable_of_comm_of_card_eq_two_mul T_le_N (by rw [card_N hn, card_T])
    fun x hx y hy => T_comm x y hx hy

/-! ### TI -/

/-- **`S` is a TI subgroup.** -/
theorem S_TI (g : G n) : S n ⊓ conjugateBy g (S n) = ⊥ ∨ conjugateBy g (S n) = S n := by
  by_cases hg : g • sylowS hn = sylowS hn
  · right
    rw [← coe_sylowS hn, cj_sylow, hg]
  · left
    rw [← coe_sylowS hn, cj_sylow]
    exact inf_eq_bot (torusData hn) hg

/-! ### `Z = S ⊓ C(S)` and involutions -/

omit hn

variable (n) in
/-- `Z = Z(S) = S ⊓ C(S)`. -/
abbrev Z : Subgroup (G n) := S n ⊓ Subgroup.centralizer ((S n : Subgroup (G n)) : Set (G n))

theorem mem_Z (hn : 1 ≤ n) {x : G n} : x ∈ Z n ↔ ∃ b, u n 0 b = x := by
  constructor
  · rintro ⟨hS, hC⟩
    obtain ⟨a, b, rfl⟩ := mem_S.mp hS
    refine ⟨b, ?_⟩
    have comm : ∀ c : Fq n, c * a ^ 2 ^ (n + 1) = a * c ^ 2 ^ (n + 1) := by
      intro c
      have := Subgroup.mem_centralizer_iff.mp hC (u n c 0) (u_mem_S c 0)
      rw [u_mul_u, u_mul_u, u_inj] at this
      linear_combination this.2
    by_cases ha : a = 0
    · rw [ha]
    exfalso
    have h1 := comm 1
    rw [one_mul, one_pow, mul_one] at h1
    obtain ⟨c, hc0, hc1⟩ := exists_ne_zero_ne_one hn
    have hc := comm c
    rw [h1] at hc
    have hcθ : c ^ 2 ^ (n + 1) = c := by
      have := mul_left_cancel₀ ha (hc.symm.trans (mul_comm c a))
      exact this
    have hsq : c ^ 2 = c := by
      rw [← pow_two_pow_succ_pow_two_pow_succ n c, hcθ, hcθ]
    have : c * (c - 1) = 0 := by linear_combination hsq
    rcases mul_eq_zero.mp this with h | h
    · exact hc0 h
    · exact hc1 (sub_eq_zero.mp h)
  · rintro ⟨b, rfl⟩
    refine ⟨u_mem_S 0 b, Subgroup.mem_centralizer_iff.mpr fun x hx => ?_⟩
    exact u_zero_commute b x hx

theorem u_zero_mem_Z (hn : 1 ≤ n) (b : Fq n) : u n 0 b ∈ Z n := (mem_Z hn).mpr ⟨b, rfl⟩

/-- Every involution of `S` lies in `Z(S)`. -/
theorem involution_mem_Z (hn : 1 ≤ n) {x : G n} (hx : x ∈ S n) (hx2 : x * x = 1) : x ∈ Z n := by
  obtain ⟨a, b, rfl⟩ := mem_S.mp hx
  rw [u_sq, u_eq_one_iff] at hx2
  have ha : a = 0 := by
    rcases mul_eq_zero.mp hx2.2 with h | h
    · exact h
    · exact pow_eq_zero_iff (by positivity) |>.mp h
  rw [ha]
  exact u_zero_mem_Z hn b

/-- `T` is transitive on `Z^#`: `u(0, b)` is conjugate to `u(0, 1)` for `b ≠ 0`. -/
theorem exists_h_conj_u_zero {b : Fq n} (hb : b ≠ 0) :
    ∃ κ : (Fq n)ˣ, h n κ * u n 0 b * (h n κ)⁻¹ = u n 0 1 := by
  obtain ⟨κ, hκ⟩ := exists_unit_pow_theta (Units.mk0 b hb)
  refine ⟨κ, ?_⟩
  rw [h_conj_u_zero, hκ, Units.val_mk0, div_self hb]

theorem orderOf_eq_two_iff_mul_self {x : G n} (hx1 : x ≠ 1) : orderOf x = 2 ↔ x * x = 1 := by
  rw [← sq, orderOf_eq_prime_iff]
  exact ⟨fun h => h.1, fun h => ⟨h, hx1⟩⟩

/-- **One class of involutions**: every involution of `Sz(q)` is conjugate to `u(0, 1)`. -/
theorem exists_conj_u_zero_one (hn : 1 ≤ n) {x : G n} (hx : orderOf x = 2) :
    ∃ g : G n, g * x * g⁻¹ = u n 0 1 := by
  have hp : IsPGroup 2 (Subgroup.zpowers x) :=
    IsPGroup.of_card (by rw [Nat.card_zpowers, hx, pow_one])
  obtain ⟨P, hP⟩ := hp.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (G n) P (sylowS hn)
  have hxP : x ∈ (P : Subgroup (G n)) := hP (Subgroup.mem_zpowers x)
  have hgx : g * x * g⁻¹ ∈ S n := by
    rw [← coe_sylowS hn, ← hg, ← cj_sylow]
    exact ⟨x, hxP, rfl⟩
  have hx1 : x ≠ 1 := by
    rintro rfl
    rw [orderOf_one] at hx
    exact absurd hx (by norm_num)
  have hxx : x * x = 1 := by
    have h := pow_orderOf_eq_one x
    rwa [hx, sq] at h
  have hgxx : (g * x * g⁻¹) * (g * x * g⁻¹) = 1 := by
    rw [show g * x * g⁻¹ * (g * x * g⁻¹) = g * (x * x) * g⁻¹ by group, hxx]; group
  obtain ⟨b, hb⟩ := (mem_Z hn).mp (involution_mem_Z hn hgx hgxx)
  have hb0 : b ≠ 0 := by
    rintro rfl
    rw [u_zero_zero] at hb
    apply hx1
    have : x = g⁻¹ * (g * x * g⁻¹) * g := by group
    rw [this, ← hb]; group
  obtain ⟨κ, hκ⟩ := exists_h_conj_u_zero hb0
  refine ⟨h n κ * g, ?_⟩
  rw [← hκ, hb]
  group

theorem inv_conj (hn : 1 ≤ n) (x y : G n) (hx : orderOf x = 2) (hy : orderOf y = 2) :
    ∃ g, g * x * g⁻¹ = y := by
  obtain ⟨g, hg⟩ := exists_conj_u_zero_one hn hx
  obtain ⟨g', hg'⟩ := exists_conj_u_zero_one hn hy
  refine ⟨g'⁻¹ * g, ?_⟩
  calc g'⁻¹ * g * x * (g'⁻¹ * g)⁻¹ = g'⁻¹ * (g * x * g⁻¹) * g' := by group
    _ = y := by rw [hg, ← hg']; group

/-! ### Solvability of `B` -/

/-- The `(0,0)` entry is multiplicative on `B`. -/
theorem entry_mul_of_mem_B {x : G n} (hx : x ∈ B n) (y : G n) :
    (((x * y : G n) : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0 =
      (((x : G n) : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0 *
      (((y : G n) : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0 := by
  obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hx
  simp [Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply]

theorem mem_S_of_mem_B_of_entry {x : G n} (hx : x ∈ B n)
    (h1 : (((x : G n) : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0 = 1) :
    x ∈ S n := by
  obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hx
  rw [h_mul_u_mem_S_iff]
  simp only [Subgroup.coe_mul, coe_h, coe_u, torus_mul_unipotent_apply_zero_zero] at h1
  exact Units.ext h1

theorem commutator_mem_S {x y : G n} (hx : x ∈ B n) (hy : y ∈ B n) :
    x * y * x⁻¹ * y⁻¹ ∈ S n := by
  refine mem_S_of_mem_B_of_entry ((B n).mul_mem ((B n).mul_mem ((B n).mul_mem hx hy)
    ((B n).inv_mem hx)) ((B n).inv_mem hy)) ?_
  have e : ∀ z ∈ B n, (((z * z⁻¹ : G n) : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0
      = 1 := fun z _ => by simp
  have ex := e x hx
  have ey := e y hy
  rw [entry_mul_of_mem_B hx] at ex
  rw [entry_mul_of_mem_B hy] at ey
  rw [entry_mul_of_mem_B ((B n).mul_mem ((B n).mul_mem hx hy) ((B n).inv_mem hx)),
    entry_mul_of_mem_B ((B n).mul_mem hx hy), entry_mul_of_mem_B hx]
  linear_combination
    ((((y : G n) : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0 *
      (((y⁻¹ : G n) : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0) * ex + ey

theorem isSolvable_S : Group.IsSolvable (S n) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have := (isPGroup_unipotentSubgroupOf n).isNilpotent
  infer_instance

theorem B_solvable : Group.IsSolvable (B n) :=
  Subgroup.isSolvable_of_commutator_mem_of_isSolvable isSolvable_S
    fun _ hx _ hy => commutator_mem_S hx hy

/-! ### The element `ρ = u(1, 0)` of order `4` -/

variable (n) in
/-- `ρ = u(1, 0)`, an element of order `4` of `S`. -/
def ρ : G n := u n 1 0

theorem ρ_sq : ρ n ^ 2 = u n 0 1 := by
  rw [sq, ρ, u_sq, one_mul, one_pow]

theorem ρ_mem_S : ρ n ∈ S n := u_mem_S 1 0

theorem u_zero_one_ne_one : u n 0 1 ≠ 1 := by
  rw [Ne, u_eq_one_iff]
  exact fun h => one_ne_zero h.2

theorem orderOf_u_zero_one : orderOf (u n 0 1) = 2 := by
  rw [orderOf_eq_two_iff_mul_self u_zero_one_ne_one, u_zero_mul_u_zero, add_self, u_zero_zero]

theorem orderOf_ρ : orderOf (ρ n) = 4 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h1 : ¬ ρ n ^ 2 ^ 1 = 1 := by rw [pow_one, ρ_sq]; exact u_zero_one_ne_one
  have h2 : ρ n ^ 2 ^ (1 + 1) = 1 := by
    rw [show 2 ^ (1 + 1) = 2 * 2 by norm_num, pow_mul, ρ_sq]
    have h := pow_orderOf_eq_one (u n 0 1)
    rwa [orderOf_u_zero_one] at h
  rw [orderOf_eq_prime_pow h1 h2]; norm_num

theorem mem_zpowers_involution {σ x : G n} (hσ : orderOf σ = 2) :
    x ∈ Subgroup.zpowers σ ↔ x = 1 ∨ x = σ :=
  Subgroup.mem_zpowers_iff_of_sq_eq_one (by have h := pow_orderOf_eq_one σ; rwa [hσ] at h)

/-- `N(⟨σ⟩) = C(σ)` for an involution `σ`. -/
theorem normalizer_zpowers_involution {σ : G n} (hσ : orderOf σ = 2) :
    Subgroup.normalizer ((Subgroup.zpowers σ : Subgroup (G n)) : Set (G n)) =
      Subgroup.centralizer ({σ} : Set (G n)) := by
  have hσ1 : σ ≠ 1 := by
    rintro rfl
    rw [orderOf_one] at hσ
    exact absurd hσ (by norm_num)
  ext y
  rw [Subgroup.mem_centralizer_singleton_iff]
  constructor
  · intro hy
    have h := (Subgroup.mem_normalizer_iff.mp hy σ).mp (Subgroup.mem_zpowers σ)
    rcases (mem_zpowers_involution hσ).mp h with h1 | h1
    · exfalso
      apply hσ1
      have : σ = y⁻¹ * (y * σ * y⁻¹) * y := by group
      rw [this, h1]; group
    · have : y * σ = σ * y := by
        calc y * σ = (y * σ * y⁻¹) * y := by group
          _ = σ * y := by rw [h1]
      exact this
  · intro hy
    rw [Subgroup.mem_normalizer_iff]
    intro x
    rw [mem_zpowers_involution hσ, mem_zpowers_involution hσ]
    have hy' : y * σ * y⁻¹ = σ := by rw [hy.eq]; group
    have hy'' : y⁻¹ * σ * y = σ := by
      rw [mul_assoc, ← hy.eq, ← mul_assoc, inv_mul_cancel, one_mul]
    constructor
    · rintro (rfl | rfl)
      · left; group
      · right; exact hy'
    · rintro (h1 | h1)
      · left
        have : x = y⁻¹ * (y * x * y⁻¹) * y := by group
        rw [this, h1]; group
      · right
        have : x = y⁻¹ * (y * x * y⁻¹) * y := by group
        rw [this, h1, hy'']

theorem centralizer_u_zero_one (hn : 1 ≤ n) :
    Subgroup.centralizer ({u n 0 1} : Set (G n)) = S n := by
  have hp := isPGroup_centralizer hn (orderOf_u_zero_one (n := n))
  have hle : S n ≤ Subgroup.centralizer ({u n 0 1} : Set (G n)) := fun x hx => by
    rw [Subgroup.mem_centralizer_singleton_iff]
    exact u_zero_commute 1 x hx
  exact (sylowS hn).maximal_isPGroup.eq_of_ge hp hle

/-- **`N(⟨ρ²⟩) = S`.** -/
theorem normalizer_sq (hn : 1 ≤ n) :
    Subgroup.normalizer ((Subgroup.zpowers (ρ n ^ 2) : Subgroup (G n)) : Set (G n)) = S n := by
  rw [ρ_sq, normalizer_zpowers_involution orderOf_u_zero_one, centralizer_u_zero_one hn]

/-- **`N(⟨ρ⟩) ≤ S`.** -/
theorem normalizer_ρ_le (hn : 1 ≤ n) :
    Subgroup.normalizer ((Subgroup.zpowers (ρ n) : Subgroup (G n)) : Set (G n)) ≤ S n := by
  rw [← normalizer_sq hn]
  intro y hy
  rw [Subgroup.mem_normalizer_iff]
  intro x
  have key : ∀ z : G n, z ∈ Subgroup.normalizer
      ((Subgroup.zpowers (ρ n) : Subgroup (G n)) : Set (G n)) →
      ∀ x ∈ Subgroup.zpowers (ρ n ^ 2), z * x * z⁻¹ ∈ Subgroup.zpowers (ρ n ^ 2) := by
    intro z hz x hx
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    obtain ⟨m, hm⟩ := Subgroup.mem_zpowers_iff.mp
      ((Subgroup.mem_normalizer_iff.mp hz (ρ n)).mp (Subgroup.mem_zpowers _))
    refine Subgroup.mem_zpowers_iff.mpr ⟨m * k, ?_⟩
    rw [← conj_zpow, ← conj_pow, ← hm, zpow_mul, ← zpow_natCast, ← zpow_natCast, ← zpow_mul,
      ← zpow_mul, ← zpow_mul, ← zpow_mul]
    congr 1
    ring
  constructor
  · exact key y hy x
  · intro hx
    have := key y⁻¹ (Subgroup.inv_mem _ hy) _ hx
    simpa [mul_assoc] using this

/-- **`⟨ρ⟩ < N(⟨ρ⟩)`.** -/
theorem ρ_lt_normalizer (hn : 1 ≤ n) :
    Subgroup.zpowers (ρ n) <
      Subgroup.normalizer ((Subgroup.zpowers (ρ n) : Subgroup (G n)) : Set (G n)) := by
  classical
  refine lt_of_le_of_ne Subgroup.le_normalizer fun heq => ?_
  obtain ⟨c, hc0, hc1⟩ := exists_ne_zero_ne_one hn
  have hmem : u n 0 c ∈ Subgroup.normalizer
      ((Subgroup.zpowers (ρ n) : Subgroup (G n)) : Set (G n)) := by
    refine Subgroup.centralizer_le_normalizer _ (Subgroup.mem_centralizer_iff.mpr fun x hx => ?_)
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    have : Commute (ρ n) (u n 0 c) := u_zero_commute c (ρ n) ρ_mem_S
    exact (this.zpow_left k).eq
  rw [← heq, mem_zpowers_iff_mem_range_orderOf, orderOf_ρ] at hmem
  simp only [Finset.mem_image, Finset.mem_range] at hmem
  obtain ⟨k, hk, hkc⟩ := hmem
  interval_cases k
  · rw [pow_zero, ← u_zero_zero, u_inj] at hkc
    exact hc0 hkc.2.symm
  · rw [pow_one, ρ, u_inj] at hkc
    exact one_ne_zero hkc.1
  · rw [ρ_sq, u_inj] at hkc
    exact hc1 hkc.2.symm
  · rw [pow_succ, ρ_sq, ρ, u_mul_u, u_inj, zero_add] at hkc
    exact one_ne_zero hkc.1

end CDCompact.Suzuki
