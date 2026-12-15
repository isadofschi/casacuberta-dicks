/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.SubgroupConj
import CDCompact.Shared.GroupTheory.MaxSolvable

/-!
# Group data for the Oliver–Segev examples

Hypothesis structures collecting the group-theoretic facts about `PSL₂(2ⁿ)`, `PSL₂(q)` (`q` odd,
`q ≡ ±3 mod 8`) and `Sz(q)` that are used in the orbit-connection analysis of `XOS(G)`.
Each structure is discharged on the concrete group by one theorem
(`psl2EvenDataExt`, `psl2OddDataExt`, `suzukiDataExt`).

Sources: Dickson / [Hu, II.8.27] for subgroups of `PSL₂`, [Hu, II.8.3–8.5] for Borel
subgroups, tori and normalizers, [Dornhoff, Thms. 38.1, 38.2] for conjugacy classes,
Schur–Zassenhaus [Hu, I.18.1], [OS02, Props. 3.3, 3.6], [Sz, Thm 9, Prop 1, §17, Lemmas 1, 5].

Conjugation is `Subgroup.conjugateBy g H = g H g⁻¹`; maximal solvable subgroups are
`Subgroup.IsMaxSolvable`.
-/

open Subgroup (conjugateBy)
open Subgroup (IsMaxSolvable)

namespace CDCompact.OSExamples


variable {G : Type} [Group G]
/-- **Common fields**. `B` is the Borel subgroup, `M : Fin n → Subgroup G` the
representatives of the classes of maximal solvable subgroups, `Hc : Fin k → Subgroup G` the
candidate intersections. -/
structure OSGroupCore (G : Type) [Group G] (B : Subgroup G) {n k : ℕ}
    (M : Fin n → Subgroup G) (Hc : Fin k → Subgroup G) : Prop where
  simple : IsSimpleGroup G
  not_solv : ¬ Group.IsSolvable G
  /-- one class of involutions ([SC25, Remark one-class], [Dornhoff, §38]) -/
  inv_conj : ∀ x y : G, orderOf x = 2 → orderOf y = 2 → ∃ g, g * x * g⁻¹ = y
  /-- Dickson; [Sz, Thm 9] -/
  B_coatom : IsCoatom B
  maxSolv : ∀ i, IsMaxSolvable (M i)
  cover : ∀ L : Subgroup G, IsMaxSolvable L → ∃ i g, L = conjugateBy g (M i)
  nonconj : ∀ (g : G) (i j : Fin n), conjugateBy g (M i) = M j → i = j
  inter : ∀ 𝓜 : Set (Subgroup G), 𝓜.Nonempty → (∀ L ∈ 𝓜, IsMaxSolvable L) →
    ¬ IsMaxSolvable (sInf 𝓜) → sInf 𝓜 = ⊥ ∨ ∃ (j : Fin k) (g : G), sInf 𝓜 = conjugateBy g (Hc j)
  Hc_comm : ∀ (j : Fin k) (x y : G), x ∈ Hc j → y ∈ Hc j → x * y = y * x

/-- Candidates for `PSL₂(2ⁿ)`: `T` and `⟨c⟩`. -/
def evenCands (T : Subgroup G) (c : G) : Fin 2 → Subgroup G := ![T, Subgroup.zpowers c]

/-- Maximal representatives for `PSL₂(2ⁿ)`: `B, Dm, Dp`. -/
def evenMax (B Dm Dp : Subgroup G) : Fin 3 → Subgroup G := ![B, Dm, Dp]

/-- **`PSL₂(q)`, `q = 2ⁿ`, `n ≥ 2`** (Dickson, [Hu, II.8.27], [OS02, Prop 3.3]). -/
structure PSL2EvenData (G : Type) [Group G] (q : ℕ) where
  B : Subgroup G
  U : Subgroup G
  T : Subgroup G
  Dm : Subgroup G
  Dp : Subgroup G
  c : G
  -- 1. orders
  card_B : Nat.card B = q * (q - 1)
  card_U : Nat.card U = q
  card_T : Nat.card T = q - 1
  card_Dm : Nat.card Dm = 2 * (q - 1)
  card_Dp : Nat.card Dp = 2 * (q + 1)
  order_c : orderOf c = 2
  -- 2.
  U_le_B : U ≤ B
  T_le_B : T ≤ B
  c_mem_U : c ∈ U
  normalizer_T : Subgroup.normalizer (T : Set G) = Dm
  normalizer_c : Subgroup.normalizer (Subgroup.zpowers c : Set G) = U
  -- 3.
  B_inf_Dm : B ⊓ Dm = T
  -- 4.
  Dm_unique : ∀ g : G, T ≤ conjugateBy g Dm → conjugateBy g Dm = Dm
  -- 5. a transvection fixes a unique line
  B_c : ∀ g : G, c ∈ conjugateBy g B → U ≤ conjugateBy g B
  -- 6. Schur–Zassenhaus
  hallT : ∀ L : Subgroup G, L ≤ B → (∃ g, L = conjugateBy g T) → ∃ b ∈ B, conjugateBy b T = L
  -- 7.
  Dm_inv : ∀ x y : G, x ∈ Dm → y ∈ Dm → orderOf x = 2 → orderOf y = 2 →
    ∃ d ∈ Dm, d * x * d⁻¹ = y
  Dp_inv : ∀ x y : G, x ∈ Dp → y ∈ Dp → orderOf x = 2 → orderOf y = 2 →
    ∃ d ∈ Dp, d * x * d⁻¹ = y
  -- 8.
  T_comm : ∀ x y : G, x ∈ T → y ∈ T → x * y = y * x
  /-- the torus is cyclic -/
  T_cyclic : IsCyclic T
  -- 9. maximal reps `(B, Dm, Dp)`, candidates `(T, ⟨c⟩)`
  core : OSGroupCore G B (evenMax B Dm Dp) (evenCands T c)

/-- Candidates for `PSL₂(q)`, `q` odd: `T, W, Y, ⟨c⟩`. -/
def oddCands (T W Y : Subgroup G) (c : G) : Fin 4 → Subgroup G :=
  ![T, W, Y, Subgroup.zpowers c]

/-- Maximal representatives for `PSL₂(q)`, `q` odd: `B, Dm, Dp, Tet`. -/
def oddMax (B Dm Dp Tet : Subgroup G) : Fin 4 → Subgroup G := ![B, Dm, Dp, Tet]

/-- `D₊ = Dp` if `q ≡ 3 (8)`, else `Dm`. -/
def dplus (q : ℕ) (Dm Dp : Subgroup G) : Subgroup G := if q % 8 = 3 then Dp else Dm

/-- `D₋`, the other dihedral type. -/
def dminus (q : ℕ) (Dm Dp : Subgroup G) : Subgroup G := if q % 8 = 3 then Dm else Dp

/-- **`PSL₂(q)`, `q = pᵏ ≥ 11`, `p` odd, `q % 8 ∈ {3, 5}`** (Dickson,
[Hu, II.8.27], [OS02, Props 3.3, 3.6]). -/
structure PSL2OddData (G : Type) [Group G] (p q : ℕ) where
  B : Subgroup G
  U : Subgroup G
  T : Subgroup G
  Dm : Subgroup G
  Dp : Subgroup G
  Tet : Subgroup G
  W : Subgroup G
  Y : Subgroup G
  c : G
  -- 1. orders
  card_B : 2 * Nat.card B = q * (q - 1)
  card_T : 2 * Nat.card T = q - 1
  card_Dm : Nat.card Dm = q - 1
  card_Dp : Nat.card Dp = q + 1
  card_Tet : Nat.card Tet = 12
  card_W : Nat.card W = 4
  card_Y : Nat.card Y = 3
  order_c : orderOf c = 2
  -- 2.
  U_le_B : U ≤ B
  T_le_B : T ≤ B
  W_le_Tet : W ≤ Tet
  Y_le_Tet : Y ≤ Tet
  c_mem_W : c ∈ W
  normalizer_T : Subgroup.normalizer (T : Set G) = Dm
  normalizer_W : Subgroup.normalizer (W : Set G) = Tet
  normalizer_c : ∃ g : G, Subgroup.normalizer (Subgroup.zpowers c : Set G) = conjugateBy g (dplus q Dm Dp)
  normalizer_Y_solv : Group.IsSolvable (Subgroup.normalizer (Y : Set G))
  Y_lt_normalizer : Y < Subgroup.normalizer (Y : Set G)
  -- 3.
  B_inf_Dm : B ⊓ Dm = T
  Dm_unique : ∀ g : G, T ≤ conjugateBy g Dm → conjugateBy g Dm = Dm
  hallT : ∀ L : Subgroup G, L ≤ B → (∃ g, L = conjugateBy g T) → ∃ b ∈ B, conjugateBy b T = L
  -- 4.
  T_not_le_Tet : ∀ g : G, ¬ T ≤ conjugateBy g Tet
  -- 5. row `W`
  DW : Subgroup G
  DW_conj : ∃ g : G, DW = conjugateBy g (dplus q Dm Dp)
  W_le_DW : W ≤ DW
  DW_inf_Tet : DW ⊓ Tet = W
  DW_klein : ∀ L : Subgroup G, L ≤ DW → (∃ g, L = conjugateBy g W) → ∃ x ∈ DW, conjugateBy x W = L
  Tet_unique_W : ∀ g : G, W ≤ conjugateBy g Tet → conjugateBy g Tet = Tet
  -- 6. row `Y`
  Tet_inf_normalizer_Y : Tet ⊓ Subgroup.normalizer (Y : Set G) = Y
  Tet_syl3 : ∀ L : Subgroup G, L ≤ Tet → (∃ g, L = conjugateBy g Y) → ∃ x ∈ Tet, conjugateBy x Y = L
  Y_above : ∀ L : Subgroup G,
    (IsMaxSolvable L ∨ ∃ (j : Fin 4) (g : G), L = conjugateBy g (oddCands T W Y c j)) →
    Y < L → L ⊓ Subgroup.normalizer (Y : Set G) = Y → ∃ g : G, L = conjugateBy g Tet
  -- 7. row `c`
  Dminus_cent : ∀ x : G, x ∈ dminus q Dm Dp → orderOf x = 2 →
    dminus q Dm Dp ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set G) = Subgroup.zpowers x
  Dminus_inv : ∀ x y : G, x ∈ dminus q Dm Dp → y ∈ dminus q Dm Dp →
    orderOf x = 2 → orderOf y = 2 → ∃ d ∈ dminus q Dm Dp, d * x * d⁻¹ = y
  c_above : ∀ L : Subgroup G,
    (IsMaxSolvable L ∨ ∃ (j : Fin 4) (g : G), L = conjugateBy g (oddCands T W Y c j)) →
    Subgroup.zpowers c < L → L ⊓ Subgroup.normalizer (Subgroup.zpowers c : Set G) = Subgroup.zpowers c →
    ∃ g : G, L = conjugateBy g (dminus q Dm Dp)
  -- 8.
  Yloc : (3 ∣ (q - 1) / 2 ∧ ∃ g : G, Y ≤ conjugateBy g T) ∨
    (3 ∣ (q + 1) / 2 ∧ ∃ g : G, Y ≤ conjugateBy g Dp) ∨ (p = 3 ∧ ∃ g : G, Y ≤ conjugateBy g U)
  -- 9. `nonconj` of maximal reps is in `core`; `T`, `W` commutative (also in `core`)
  T_comm : ∀ x y : G, x ∈ T → y ∈ T → x * y = y * x
  /-- the torus is cyclic -/
  T_cyclic : IsCyclic T
  -- 10. maximal reps `(B, Dm, Dp, Tet)`, candidates `(T, W, Y, ⟨c⟩)`
  core : OSGroupCore G B (oddMax B Dm Dp Tet) (oddCands T W Y c)

/-- Candidates for `Sz(q)`: `T, ⟨ρ⟩, ⟨ρ²⟩`. -/
def suzCands (T : Subgroup G) (ρ : G) : Fin 3 → Subgroup G :=
  ![T, Subgroup.zpowers ρ, Subgroup.zpowers (ρ ^ 2)]

/-- Maximal representatives for `Sz(q)`: `B, N, Mp, Mm`. -/
def suzMax (B N Mp Mm : Subgroup G) : Fin 4 → Subgroup G := ![B, N, Mp, Mm]

/-- **`Sz(q)`, `q = 2^(2k+1) ≥ 8`, `r = 2^(k+1)`** ([Sz, Thm 9, Prop 1,
§17, Lemmas 1, 5]; [OS02, Prop 3.6]). Here `r` is an explicit parameter with `r² = 2q`. -/
structure SuzukiData (G : Type) [Group G] (q r : ℕ) where
  B : Subgroup G
  S : Subgroup G
  T : Subgroup G
  N : Subgroup G
  Mp : Subgroup G
  Mm : Subgroup G
  ρ : G
  -- 1. orders
  card_B : Nat.card B = q ^ 2 * (q - 1)
  card_S : Nat.card S = q ^ 2
  card_T : Nat.card T = q - 1
  card_N : Nat.card N = 2 * (q - 1)
  card_Mp : Nat.card Mp = 4 * (q + r + 1)
  card_Mm : Nat.card Mm = 4 * (q - r + 1)
  order_ρ : orderOf ρ = 4
  -- 2.
  S_le_B : S ≤ B
  T_le_B : T ≤ B
  ρ_mem_S : ρ ∈ S
  normalizer_T : Subgroup.normalizer (T : Set G) = N
  normalizer_sq : Subgroup.normalizer (Subgroup.zpowers (ρ ^ 2) : Set G) = S
  normalizer_ρ_le : Subgroup.normalizer (Subgroup.zpowers ρ : Set G) ≤ S
  ρ_lt_normalizer : Subgroup.zpowers ρ < Subgroup.normalizer (Subgroup.zpowers ρ : Set G)
  -- 3.
  B_inf_N : B ⊓ N = T
  N_unique : ∀ g : G, T ≤ conjugateBy g N → conjugateBy g N = N
  hallT : ∀ L : Subgroup G, L ≤ B → (∃ g, L = conjugateBy g T) → ∃ b ∈ B, conjugateBy b T = L
  -- 4. [OS02, 3.6(f)]
  coprime_p : Nat.Coprime (q - 1) (q + r + 1)
  coprime_m : Nat.Coprime (q - 1) (q - r + 1)
  -- 6. row `ρ`
  MpR : Subgroup G
  MmR : Subgroup G
  MpR_conj : ∃ g : G, MpR = conjugateBy g Mp
  MmR_conj : ∃ g : G, MmR = conjugateBy g Mm
  ρ_mem_MpR : ρ ∈ MpR
  ρ_mem_MmR : ρ ∈ MmR
  MpR_cent : MpR ⊓ Subgroup.normalizer (Subgroup.zpowers ρ : Set G) = Subgroup.zpowers ρ
  MmR_cent : MmR ⊓ Subgroup.normalizer (Subgroup.zpowers ρ : Set G) = Subgroup.zpowers ρ
  /-- Sylow-2 subgroups of `M±` are cyclic of order `4`. -/
  M_C4_inside : ∀ M : Subgroup G, (∃ g : G, M = conjugateBy g Mp ∨ M = conjugateBy g Mm) →
    ∀ P : Subgroup G, P ≤ M → IsPGroup 2 P → Nat.card P ≤ 4
  rho_above : ∀ L : Subgroup G,
    (IsMaxSolvable L ∨ ∃ (j : Fin 3) (g : G), L = conjugateBy g (suzCands T ρ j)) →
    Subgroup.zpowers ρ < L → L ⊓ Subgroup.normalizer (Subgroup.zpowers ρ : Set G) = Subgroup.zpowers ρ →
    (∃ g : G, L = conjugateBy g Mp) ∨ ∃ g : G, L = conjugateBy g Mm
  -- 7. row `σ = ρ²`
  N_inv : ∀ x y : G, x ∈ N → y ∈ N → orderOf x = 2 → orderOf y = 2 → ∃ d ∈ N, d * x * d⁻¹ = y
  sigma_above : ∀ L : Subgroup G,
    (IsMaxSolvable L ∨ ∃ (j : Fin 3) (g : G), L = conjugateBy g (suzCands T ρ j)) →
    Subgroup.zpowers (ρ ^ 2) < L →
    L ⊓ Subgroup.normalizer (Subgroup.zpowers (ρ ^ 2) : Set G) = Subgroup.zpowers (ρ ^ 2) →
    ∃ g : G, L = conjugateBy g N
  -- 9.
  T_comm : ∀ x y : G, x ∈ T → y ∈ T → x * y = y * x
  /-- the torus is cyclic -/
  T_cyclic : IsCyclic T
  core : OSGroupCore G B (suzMax B N Mp Mm) (suzCands T ρ)

example {G : Type} [Group G] (D : PSL2EvenData G 8) : IsCoatom D.B := D.core.B_coatom
example {G : Type} [Group G] {p q : ℕ} (D : PSL2OddData G p q) : ¬ Group.IsSolvable G :=
  D.core.not_solv
example {G : Type} [Group G] {q r : ℕ} (D : SuzukiData G q r) : Nat.card D.T = q - 1 := D.card_T

end CDCompact.OSExamples
