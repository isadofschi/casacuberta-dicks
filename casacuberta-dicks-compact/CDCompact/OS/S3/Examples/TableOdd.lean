/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Examples.TableEven
import CDCompact.FiniteSimpleGroups.PSL2.Data.Odd
import CDCompact.Shared.GroupTheory.Subgroup.Basic
import CDCompact.Shared.Data.Fin.Cases

/-!
# `PSL₂(q)`, `q` odd: [OS02, Example 3.5] from the abstract group data

* `PSL2OddData.tableData`: the `TableData` of `PSL₂(q)` (rows of Table 2) from `PSL2OddData`,
  with the group-theoretic facts derived (orders, Lagrange, Cauchy + `inv_conj`):
  `4 ∤ |B|`, `4 ∤ |D₋|`, `d ∤ q + 1`, class-graph edges, completeness of rows `T`, `W`,
  and `c_j = 1` for all `j`.
* `example35`: the combinatorial complex (four vertex orbits `B, Dm, Dp, Tet`; one edge orbit
  of each of the types `T, W, Y, ⟨c⟩`; one free `2`-cell orbit).
* `example35_concrete`: for `PSL(2, GF(pᵏ))` from `psl2OddDataExt`.

Hypotheses beyond `PSL2OddData G p q` and `[Finite G]`: `hq : 11 ≤ q` and
`hq8 : q % 8 = 3 ∨ q % 8 = 5`. They are not fields of `PSL2OddData` (they are hypotheses of
`psl2OddDataExt`). The fields `U`, `U_le_B`, `T_comm`, `Yloc` and the
prime `p` are not used here (`T_comm` is duplicated by `core.Hc_comm`; `Yloc` is only
needed for the orbit connections in the connection argument of [SC25, Prop. 3.10]).

**The case `q = 5`.** The group `PSL₂(5) ≅ PSL₂(4) ≅ A₅` is covered by [OS02, Ex. 3.4]
(`example34`), so `q ≥ 11` here (`q ≡ ±3 mod 8`, `q > 5`).
In the proof below `q ≥ 11` is used for `|T| = (q−1)/2 ≥ 5` (`T` is not conjugate to
`W, Y, ⟨c⟩` and does not lie in a `Dp`-conjugate).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inf conjugateBy_inv_conjugateBy conjugateBy_mul conjugateBy_one conjugateBy_zpowers mem_conjugateBy normalizer_conjugateBy)
open Subgroup (IsMaxSolvable isMaxSolvable_conjugateBy isSolvable_of_le)
open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain
open scoped MatrixGroups

namespace CDCompact.OSExamples


variable {G : Type} [Group G]

/-- Cauchy + one class of involutions: every subgroup of even order has a conjugate
containing a given involution. -/
lemma exists_inv_mem_cj [Finite G]
    (hinv : ∀ x y : G, orderOf x = 2 → orderOf y = 2 → ∃ g, g * x * g⁻¹ = y)
    {c : G} (hc : orderOf c = 2) {X : Subgroup G} (hX : 2 ∣ Nat.card X) :
    ∃ g : G, c ∈ conjugateBy g X := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := X) 2 hX
  obtain ⟨g, hg⟩ := hinv (x : G) c (by rw [Subgroup.orderOf_coe]; exact hx) hc
  refine ⟨g, mem_conjugateBy.mpr ?_⟩
  have : g⁻¹ * c * g = x := by rw [← hg]; group
  rw [this]; exact x.2

namespace PSL2OddData

variable {p q : ℕ} (D : PSL2OddData G p q)
include D

@[simp] lemma M0 : oddMax D.B D.Dm D.Dp D.Tet 0 = D.B := rfl
@[simp] lemma M1 : oddMax D.B D.Dm D.Dp D.Tet 1 = D.Dm := rfl
@[simp] lemma M2 : oddMax D.B D.Dm D.Dp D.Tet 2 = D.Dp := rfl
@[simp] lemma M3 : oddMax D.B D.Dm D.Dp D.Tet 3 = D.Tet := rfl
@[simp] lemma C0 : oddCands D.T D.W D.Y D.c 0 = D.T := rfl
@[simp] lemma C1 : oddCands D.T D.W D.Y D.c 1 = D.W := rfl
@[simp] lemma C2 : oddCands D.T D.W D.Y D.c 2 = D.Y := rfl
@[simp] lemma C3 : oddCands D.T D.W D.Y D.c 3 = Subgroup.zpowers D.c := rfl

lemma B_max : IsMaxSolvable D.B := D.core.maxSolv 0
lemma Dm_max : IsMaxSolvable D.Dm := D.core.maxSolv 1
lemma Dp_max : IsMaxSolvable D.Dp := D.core.maxSolv 2
lemma Tet_max : IsMaxSolvable D.Tet := D.core.maxSolv 3

lemma dplus_max : IsMaxSolvable (dplus q D.Dm D.Dp) := by
  unfold dplus; split_ifs
  · exact D.Dp_max
  · exact D.Dm_max

lemma dminus_max : IsMaxSolvable (dminus q D.Dm D.Dp) := by
  unfold dminus; split_ifs
  · exact D.Dm_max
  · exact D.Dp_max

lemma c_ne_one : D.c ≠ 1 := by
  intro h
  have := D.order_c
  rw [h, orderOf_one] at this
  omega

lemma card_zc : Nat.card (Subgroup.zpowers D.c) = 2 := by
  rw [Nat.card_zpowers, D.order_c]

lemma zc_le_W : Subgroup.zpowers D.c ≤ D.W := Subgroup.zpowers_le.mpr D.c_mem_W

lemma zc_le_Tet : Subgroup.zpowers D.c ≤ D.Tet := D.zc_le_W.trans D.W_le_Tet

lemma T_le_Dm : D.T ≤ D.Dm := by
  have : D.T ≤ D.B ⊓ D.Dm := D.B_inf_Dm ▸ le_rfl
  exact fun x hx => (this hx).2

lemma zc_ne_bot : Subgroup.zpowers D.c ≠ ⊥ := by
  rw [Ne, Subgroup.zpowers_eq_bot]; exact D.c_ne_one

/-! ### (d)-facts: orders -/

section Orders

variable (hq : 11 ≤ q) (hq8 : q % 8 = 3 ∨ q % 8 = 5)

include hq in
lemma five_le_T : 5 ≤ Nat.card D.T := by have := D.card_T; omega

include hq8 in
/-- `4 ∤ |B|`. -/
lemma four_not_dvd_B (h : 4 ∣ Nat.card D.B) : False := by
  obtain ⟨k, hk⟩ := h
  have e := D.card_B
  rw [hk] at e
  have hm := Nat.mul_mod q (q - 1) 8
  rw [← e] at hm
  rcases hq8 with h | h
  · have h' : (q - 1) % 8 = 2 := by omega
    rw [h, h'] at hm; omega
  · have h' : (q - 1) % 8 = 4 := by omega
    rw [h, h'] at hm; omega

include hq8 in
/-- `4 ∤ |T|`. -/
lemma four_not_dvd_T (h : 4 ∣ Nat.card D.T) : False := by
  have := D.card_T; omega

include hq8 in
/-- `4 ∤ |D₋|`. -/
lemma four_not_dvd_dminus (h : 4 ∣ Nat.card (dminus q D.Dm D.Dp)) : False := by
  unfold dminus at h; split_ifs at h with h3
  · rw [D.card_Dm] at h; omega
  · rw [D.card_Dp] at h; omega

include hq8 in
lemma two_dvd_dminus : 2 ∣ Nat.card (dminus q D.Dm D.Dp) := by
  unfold dminus; split_ifs with h3
  · rw [D.card_Dm]; omega
  · rw [D.card_Dp]; omega

include hq in
lemma ten_le_dplus : 10 ≤ Nat.card (dplus q D.Dm D.Dp) := by
  unfold dplus; split_ifs with h3
  · rw [D.card_Dp]; omega
  · rw [D.card_Dm]; omega

end Orders

/-! ### The rows -/



/-- a `D₋`-conjugate containing `c` exists (Cauchy + `inv_conj`) -/
lemma exists_c_mem_dminus [Finite G] (hq8 : q % 8 = 3 ∨ q % 8 = 5) :
    ∃ g : G, D.c ∈ conjugateBy g (dminus q D.Dm D.Dp) :=
  exists_inv_mem_cj D.core.inv_conj D.order_c (D.two_dvd_dminus hq8)

open scoped Classical in
/-- the `D₋`-conjugate containing `c` (row `⟨c⟩` of Table 2) -/
noncomputable def gc : G :=
  if h : ∃ g : G, D.c ∈ conjugateBy g (dminus q D.Dm D.Dp) then Classical.choose h else 1

lemma c_mem_gc [Finite G] (hq8 : q % 8 = 3 ∨ q % 8 = 5) : D.c ∈ conjugateBy D.gc (dminus q D.Dm D.Dp) := by
  have h := D.exists_c_mem_dminus hq8
  simp only [gc, h, ↓reduceDIte]
  exact Classical.choose_spec h

/-- The rows of Table 2: `above T = {B}`, `above W = {DW}`, `above Y = {Tet}`,
`above ⟨c⟩ = {D₋'}` with `c ∈ D₋'`. -/
noncomputable def aboveOdd : Fin 4 → Finset (Subgroup G) :=
  ![{D.B}, {D.DW}, {D.Tet}, {conjugateBy D.gc (dminus q D.Dm D.Dp)}]

lemma mem_above0 {K : Subgroup G} : K ∈ D.aboveOdd 0 ↔ K = D.B := by simp [aboveOdd]
lemma mem_above1 {K : Subgroup G} : K ∈ D.aboveOdd 1 ↔ K = D.DW := by simp [aboveOdd]
lemma mem_above2 {K : Subgroup G} : K ∈ D.aboveOdd 2 ↔ K = D.Tet := by simp [aboveOdd]
lemma mem_above3 {K : Subgroup G} :
    K ∈ D.aboveOdd 3 ↔ K = conjugateBy D.gc (dminus q D.Dm D.Dp) := by simp [aboveOdd]

lemma card_above (j : Fin 4) : (D.aboveOdd j).card = 1 := by
  rcases Fin.four_cases j with rfl | rfl | rfl | rfl <;> simp [aboveOdd]

lemma DW_max : IsMaxSolvable D.DW := by
  obtain ⟨g, hg⟩ := D.DW_conj
  rw [hg]; exact isMaxSolvable_conjugateBy D.dplus_max g

/-! ### Fields -/

section Fields
variable [Finite G]


omit [Finite G] in
lemma adj01 (hq : 11 ≤ q) : ClassAdj (oddMax D.B D.Dm D.Dp D.Tet) 0 1 :=
  ⟨1, 1, by
    show conjugateBy 1 D.B ⊓ conjugateBy 1 D.Dm ≠ ⊥
    rw [conjugateBy_one, conjugateBy_one, D.B_inf_Dm]
    exact Subgroup.ne_bot_of_one_lt_card (by have := D.five_le_T hq; omega)⟩

/-- two classes of even order are adjacent (they share a conjugate of `c`) -/
lemma adj_even {i i' : Fin 4} (hi : 2 ∣ Nat.card (oddMax D.B D.Dm D.Dp D.Tet i))
    (hi' : 2 ∣ Nat.card (oddMax D.B D.Dm D.Dp D.Tet i')) :
    ClassAdj (oddMax D.B D.Dm D.Dp D.Tet) i i' := by
  obtain ⟨g, hg⟩ := exists_inv_mem_cj D.core.inv_conj D.order_c hi
  obtain ⟨g', hg'⟩ := exists_inv_mem_cj D.core.inv_conj D.order_c hi'
  refine ⟨g, g', fun h => ?_⟩
  have : D.c ∈ conjugateBy g (oddMax D.B D.Dm D.Dp D.Tet i) ⊓ conjugateBy g' (oddMax D.B D.Dm D.Dp D.Tet i') :=
    ⟨hg, hg'⟩
  rw [h, Subgroup.mem_bot] at this
  exact D.c_ne_one this

lemma classConn (hq : 11 ≤ q) (hq8 : q % 8 = 3 ∨ q % 8 = 5) :
    ∀ i i' : Fin 4, Relation.EqvGen (ClassAdj (oddMax D.B D.Dm D.Dp D.Tet)) i i' := by
  have e1 : 2 ∣ Nat.card (oddMax D.B D.Dm D.Dp D.Tet 1) := by
    show 2 ∣ Nat.card D.Dm; rw [D.card_Dm]; omega
  have e2 : 2 ∣ Nat.card (oddMax D.B D.Dm D.Dp D.Tet 2) := by
    show 2 ∣ Nat.card D.Dp; rw [D.card_Dp]; omega
  have e3 : 2 ∣ Nat.card (oddMax D.B D.Dm D.Dp D.Tet 3) := by
    show 2 ∣ Nat.card D.Tet; rw [D.card_Tet]; omega
  have key : ∀ i : Fin 4, Relation.EqvGen (ClassAdj (oddMax D.B D.Dm D.Dp D.Tet)) i 1 := by
    intro i
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · exact .rel _ _ (D.adj01 hq)
    · exact .refl _
    · exact .rel _ _ (D.adj_even e2 e1)
    · exact .rel _ _ (D.adj_even e3 e1)
  intro i i'
  exact .trans _ _ _ (key i) (.symm _ _ (key i'))

omit [Finite G] in
lemma card_cand (j : Fin 4) :
    Nat.card (oddCands D.T D.W D.Y D.c j) = ![Nat.card D.T, 4, 3, 2] j := by
  rcases Fin.four_cases j with rfl | rfl | rfl | rfl
  · rfl
  · exact D.card_W
  · exact D.card_Y
  · exact D.card_zc

lemma Hc_nonconj (hq : 11 ≤ q) (g : G) (j j' : Fin 4)
    (h : conjugateBy g (oddCands D.T D.W D.Y D.c j) = oddCands D.T D.W D.Y D.c j') : j = j' := by
  have hc : Nat.card (oddCands D.T D.W D.Y D.c j) = Nat.card (oddCands D.T D.W D.Y D.c j') := by
    rw [← h, card_conjugateBy]
  rw [D.card_cand, D.card_cand] at hc
  have h5 := D.five_le_T hq
  rcases Fin.four_cases j with rfl | rfl | rfl | rfl <;>
    rcases Fin.four_cases j' with rfl | rfl | rfl | rfl <;>
    first | rfl | (exfalso; simp at hc; done) | (exfalso; simp at hc; omega)

lemma complete_T (hq : 11 ≤ q) (K : Subgroup G)
    (hK : IsMaxSolvable K ∨ ∃ (j' : Fin 4) (g : G), K = conjugateBy g (oddCands D.T D.W D.Y D.c j'))
    (hlt : D.T < K) (hsn : K ⊓ Subgroup.normalizer (D.T : Set G) = D.T) : ∃ g : G, conjugateBy g D.B = K := by
  have h5 := D.five_le_T hq
  rcases hK with hm | ⟨j', g, rfl⟩
  · obtain ⟨i, g, rfl⟩ := D.core.cover K hm
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · exact ⟨g, rfl⟩
    · exfalso
      have hlt' : D.T < conjugateBy g D.Dm := hlt
      have hsn' : conjugateBy g D.Dm ⊓ Subgroup.normalizer (D.T : Set G) = D.T := hsn
      rw [D.Dm_unique g hlt'.le, D.normalizer_T, inf_idem] at hsn'
      have h2 : Nat.card D.Dm = Nat.card D.T := by rw [hsn']
      have := D.card_T
      rw [D.card_Dm] at h2
      omega
    · exfalso
      have hlt' : D.T < conjugateBy g D.Dp := hlt
      have hd := Subgroup.card_dvd_of_le hlt'.le
      rw [card_conjugateBy, D.card_Dp] at hd
      -- `d ∣ q + 1 = 2d + 2` forces `d ∣ 2`
      have hT := D.card_T
      have e : q + 1 = Nat.card D.T * 2 + 2 := by omega
      rw [e] at hd
      have h2 : Nat.card D.T ∣ 2 := (Nat.dvd_add_right (Dvd.intro 2 rfl)).mp hd
      have := Nat.le_of_dvd (by norm_num) h2
      omega
    · exact absurd hlt.le (D.T_not_le_Tet g)
  · exfalso
    rcases Fin.four_cases j' with rfl | rfl | rfl | rfl
    · have hlt' : D.T < conjugateBy g D.T := hlt
      exact hlt'.ne (Subgroup.eq_of_le_of_card_ge hlt'.le (by rw [card_conjugateBy]))
    all_goals
      have := Subgroup.card_le_of_le hlt.le
      rw [card_conjugateBy] at this
      rw [D.card_cand] at this
      first | (simp at this; done) | (simp at this; omega)

lemma complete_W (hq8 : q % 8 = 3 ∨ q % 8 = 5) (K : Subgroup G)
    (hK : IsMaxSolvable K ∨ ∃ (j' : Fin 4) (g : G), K = conjugateBy g (oddCands D.T D.W D.Y D.c j'))
    (hlt : D.W < K) (hsn : K ⊓ Subgroup.normalizer (D.W : Set G) = D.W) : ∃ g : G, conjugateBy g D.DW = K := by
  obtain ⟨h, hh⟩ := D.DW_conj
  have hdiv := Subgroup.card_dvd_of_le hlt.le
  rw [D.card_W] at hdiv
  rcases hK with hm | ⟨j', g, rfl⟩
  · obtain ⟨i, g, rfl⟩ := D.core.cover K hm
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · exfalso
      change 4 ∣ Nat.card (conjugateBy g D.B) at hdiv
      rw [card_conjugateBy] at hdiv
      exact D.four_not_dvd_B hq8 hdiv
    · change 4 ∣ Nat.card (conjugateBy g D.Dm) at hdiv
      rw [card_conjugateBy, D.card_Dm] at hdiv
      have h5 : q % 8 = 5 := by omega
      have hd : dplus q D.Dm D.Dp = D.Dm := by simp [dplus, h5]
      refine ⟨g * h⁻¹, ?_⟩
      show conjugateBy (g * h⁻¹) D.DW = conjugateBy g D.Dm
      rw [hh, hd, conjugateBy_mul, conjugateBy_inv_conjugateBy]
    · change 4 ∣ Nat.card (conjugateBy g D.Dp) at hdiv
      rw [card_conjugateBy, D.card_Dp] at hdiv
      have h3 : q % 8 = 3 := by omega
      have hd : dplus q D.Dm D.Dp = D.Dp := by simp [dplus, h3]
      refine ⟨g * h⁻¹, ?_⟩
      show conjugateBy (g * h⁻¹) D.DW = conjugateBy g D.Dp
      rw [hh, hd, conjugateBy_mul, conjugateBy_inv_conjugateBy]
    · exfalso
      have hlt' : D.W < conjugateBy g D.Tet := hlt
      have hsn' : conjugateBy g D.Tet ⊓ Subgroup.normalizer (D.W : Set G) = D.W := hsn
      rw [D.Tet_unique_W g hlt'.le, D.normalizer_W, inf_idem] at hsn'
      have h2 : Nat.card D.Tet = Nat.card D.W := by rw [hsn']
      rw [D.card_Tet, D.card_W] at h2
      omega
  · exfalso
    rcases Fin.four_cases j' with rfl | rfl | rfl | rfl
    · change 4 ∣ Nat.card (conjugateBy g D.T) at hdiv
      rw [card_conjugateBy] at hdiv
      exact D.four_not_dvd_T hq8 hdiv
    · have hlt' : D.W < conjugateBy g D.W := hlt
      exact hlt'.ne (Subgroup.eq_of_le_of_card_ge hlt'.le (by rw [card_conjugateBy]))
    · have := Subgroup.card_le_of_le hlt.le
      change Nat.card D.W ≤ Nat.card (conjugateBy g D.Y) at this
      rw [card_conjugateBy, D.card_W, D.card_Y] at this
      omega
    · have := Subgroup.card_le_of_le hlt.le
      change Nat.card D.W ≤ Nat.card (conjugateBy g (Subgroup.zpowers D.c)) at this
      rw [card_conjugateBy, D.card_W, D.card_zc] at this
      omega

/-- `D₋' ⊓ C(c) = ⟨c⟩` for the `D₋`-conjugate containing `c` (transport of `Dminus_cent`). -/
lemma sn_c (hq8 : q % 8 = 3 ∨ q % 8 = 5) : conjugateBy D.gc (dminus q D.Dm D.Dp) ⊓ Subgroup.normalizer (Subgroup.zpowers D.c : Set G) =
    Subgroup.zpowers D.c := by
  set g := D.gc
  have hc := D.c_mem_gc hq8
  rw [mem_conjugateBy] at hc
  have ho : orderOf (g⁻¹ * D.c * g) = 2 := by
    have := orderOf_conj g⁻¹ D.c
    simpa using this.trans D.order_c
  have h := D.Dminus_cent _ hc ho
  have hz : conjugateBy g (Subgroup.zpowers (g⁻¹ * D.c * g)) = Subgroup.zpowers D.c := by
    rw [conjugateBy_zpowers]; congr 1; group
  have := congrArg (conjugateBy g) h
  rw [conjugateBy_inf, ← normalizer_conjugateBy, hz] at this
  exact this

lemma inside_above (hq8 : q % 8 = 3 ∨ q % 8 = 5) (j : Fin 4) :
    ∀ K ∈ D.aboveOdd j, Inside (oddCands D.T D.W D.Y D.c j) K := by
  rcases Fin.four_cases j with rfl | rfl | rfl | rfl
  · intro K hK L hL hLc
    rw [D.mem_above0.mp hK] at hL ⊢
    exact D.hallT L hL hLc
  · intro K hK L hL hLc
    rw [D.mem_above1.mp hK] at hL ⊢
    exact D.DW_klein L hL hLc
  · intro K hK L hL hLc
    rw [D.mem_above2.mp hK] at hL ⊢
    exact D.Tet_syl3 L hL hLc
  · intro K hK
    rw [D.mem_above3.mp hK]
    exact inside_zpowers (inv_cj D.Dminus_inv _) (D.c_mem_gc hq8) D.order_c

theorem tableData (hq : 11 ≤ q) (hq8 : q % 8 = 3 ∨ q % 8 = 5) :
    TableData G D.B (oddMax D.B D.Dm D.Dp D.Tet) (oddCands D.T D.W D.Y D.c) D.aboveOdd where
  core := D.core
  B_adj := ⟨0, 1, rfl, by decide, D.adj01 hq⟩
  classConn := D.classConn hq hq8
  Hc_ne_bot := by
    intro j
    apply Subgroup.ne_bot_of_one_lt_card
    rw [D.card_cand]
    have := D.five_le_T hq
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl <;> simp; omega
  Hc_solv := by
    intro j
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl
    · exact isSolvable_of_le D.T_le_B D.B_max.1
    · exact isSolvable_of_le D.W_le_Tet D.Tet_max.1
    · exact isSolvable_of_le D.Y_le_Tet D.Tet_max.1
    · exact isSolvable_of_le D.zc_le_Tet D.Tet_max.1
  Hc_not_max := by
    intro j
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl
    · refine D.B_max.not_isMaxSolvable_of_le_of_ne D.T_le_B fun e => ?_
      change D.T = D.B at e
      have h1 := D.card_B
      have h2 := D.card_T
      rw [← e] at h1
      have : 11 * (q - 1) ≤ q * (q - 1) := Nat.mul_le_mul_right _ hq
      omega
    · refine D.Tet_max.not_isMaxSolvable_of_le_of_ne D.W_le_Tet fun e => ?_
      change D.W = D.Tet at e
      have h1 := D.card_W
      rw [e, D.card_Tet] at h1; omega
    · refine D.Tet_max.not_isMaxSolvable_of_le_of_ne D.Y_le_Tet fun e => ?_
      change D.Y = D.Tet at e
      have h1 := D.card_Y
      rw [e, D.card_Tet] at h1; omega
    · refine D.Tet_max.not_isMaxSolvable_of_le_of_ne D.zc_le_Tet fun e => ?_
      change Subgroup.zpowers D.c = D.Tet at e
      have h1 := D.card_zc
      rw [e, D.card_Tet] at h1; omega
  Hc_nonconj := fun g j j' h => D.Hc_nonconj hq g j j' h
  nrm_solv := by
    intro j
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl
    · show Group.IsSolvable (Subgroup.normalizer (D.T : Set G))
      rw [D.normalizer_T]; exact D.Dm_max.1
    · show Group.IsSolvable (Subgroup.normalizer (D.W : Set G))
      rw [D.normalizer_W]; exact D.Tet_max.1
    · exact D.normalizer_Y_solv
    · show Group.IsSolvable (Subgroup.normalizer (Subgroup.zpowers D.c : Set G))
      obtain ⟨g, hg⟩ := D.normalizer_c
      rw [hg]; exact (isMaxSolvable_conjugateBy D.dplus_max g).1
  lt_nrm := by
    intro j
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl
    · show D.T < Subgroup.normalizer (D.T : Set G)
      rw [D.normalizer_T]
      refine lt_of_le_of_ne D.T_le_Dm fun e => ?_
      have h2 : Nat.card D.T = Nat.card D.Dm := by rw [e]
      have := D.card_T
      rw [D.card_Dm] at h2
      omega
    · show D.W < Subgroup.normalizer (D.W : Set G)
      rw [D.normalizer_W]
      refine lt_of_le_of_ne D.W_le_Tet fun e => ?_
      have h2 : Nat.card D.W = Nat.card D.Tet := by rw [e]
      rw [D.card_W, D.card_Tet] at h2
      omega
    · exact D.Y_lt_normalizer
    · show Subgroup.zpowers D.c < Subgroup.normalizer (Subgroup.zpowers D.c : Set G)
      refine lt_of_le_of_ne Subgroup.le_normalizer fun e => ?_
      have h2 : Nat.card (Subgroup.zpowers D.c) = Nat.card (Subgroup.normalizer (Subgroup.zpowers D.c : Set G)) := by
        rw [← e]
      obtain ⟨g, hg⟩ := D.normalizer_c
      rw [hg, card_conjugateBy, D.card_zc] at h2
      have := D.ten_le_dplus hq
      omega
  above_max := by
    intro j
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl
    · intro K hK; rw [D.mem_above0.mp hK]; exact D.B_max
    · intro K hK; rw [D.mem_above1.mp hK]; exact D.DW_max
    · intro K hK; rw [D.mem_above2.mp hK]; exact D.Tet_max
    · intro K hK; rw [D.mem_above3.mp hK]; exact isMaxSolvable_conjugateBy D.dminus_max _
  above_le := by
    intro j
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl
    · intro K hK; rw [D.mem_above0.mp hK]; exact D.T_le_B
    · intro K hK; rw [D.mem_above1.mp hK]; exact D.W_le_DW
    · intro K hK; rw [D.mem_above2.mp hK]; exact D.Y_le_Tet
    · intro K hK; rw [D.mem_above3.mp hK]; exact Subgroup.zpowers_le.mpr (D.c_mem_gc hq8)
  above_sn := by
    intro j
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl
    · intro K hK
      rw [D.mem_above0.mp hK]
      show D.B ⊓ Subgroup.normalizer (D.T : Set G) = D.T
      rw [D.normalizer_T, D.B_inf_Dm]
    · intro K hK
      rw [D.mem_above1.mp hK]
      show D.DW ⊓ Subgroup.normalizer (D.W : Set G) = D.W
      rw [D.normalizer_W, D.DW_inf_Tet]
    · intro K hK
      rw [D.mem_above2.mp hK]
      exact D.Tet_inf_normalizer_Y
    · intro K hK
      rw [D.mem_above3.mp hK]
      exact D.sn_c hq8
  above_inside := fun j K hK => D.inside_above hq8 j K hK
  above_nonconj := by
    intro j K hK K' hK' g _
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl
    · rw [D.mem_above0.mp hK, D.mem_above0.mp hK']
    · rw [D.mem_above1.mp hK, D.mem_above1.mp hK']
    · rw [D.mem_above2.mp hK, D.mem_above2.mp hK']
    · rw [D.mem_above3.mp hK, D.mem_above3.mp hK']
  above_complete := by
    intro j K hK hlt hsn
    rcases Fin.four_cases j with rfl | rfl | rfl | rfl
    · obtain ⟨g, hg⟩ := D.complete_T hq K hK hlt hsn
      exact ⟨D.B, D.mem_above0.mpr rfl, g, hg⟩
    · obtain ⟨g, hg⟩ := D.complete_W hq8 K hK hlt hsn
      exact ⟨D.DW, D.mem_above1.mpr rfl, g, hg⟩
    · obtain ⟨g, hg⟩ := D.Y_above K hK hlt hsn
      exact ⟨D.Tet, D.mem_above2.mpr rfl, g, hg.symm⟩
    · obtain ⟨g, hg⟩ := D.c_above K hK hlt hsn
      refine ⟨_, D.mem_above3.mpr rfl, g * D.gc⁻¹, ?_⟩
      rw [hg, conjugateBy_mul, conjugateBy_inv_conjugateBy]
  card_sum := by
    simp [D.card_above]

end Fields

end PSL2OddData

/-- The conclusion of [OS02, Example 3.5] for `PSL₂(q)`, `q` odd, `q ≡ ±3 mod 8`, `q ≥ 11`. -/
def Example35Concl {p q : ℕ} (D : PSL2OddData G p q) (K : Comb.CombComplex G) : Prop :=
  Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.Acyclic ∧ ¬ K.HasFixedVertex ∧
    K.perm.HUniv (SLV G) ∧ AllStabD K (R32s (SLV G)) ∧
    Comb.CombComplex.IsOSGraph (Comb.CombComplex.oneSkel K) ∧
    -- four vertex orbits, of types `B`, `Dm`, `Dp`, `Tet`
    (∀ v : K.V, ∃ (i : Fin 4) (g : G),
      stabilizer G v = conjugateBy g (oddMax D.B D.Dm D.Dp D.Tet i)) ∧
    orbTypeCount K.perm D.B 0 = 1 ∧ orbTypeCount K.perm D.Dm 0 = 1 ∧
    orbTypeCount K.perm D.Dp 0 = 1 ∧ orbTypeCount K.perm D.Tet 0 = 1 ∧
    -- edge orbits: one each of types `T`, `W`, `Y`, `⟨c⟩`
    (∀ e : K.E, ∃ (j : Fin 4) (g : G),
      stabilizer G e = conjugateBy g (oddCands D.T D.W D.Y D.c j)) ∧
    orbTypeCount K.perm D.T 1 = 1 ∧ orbTypeCount K.perm D.W 1 = 1 ∧
    orbTypeCount K.perm D.Y 1 = 1 ∧ orbTypeCount K.perm (Subgroup.zpowers D.c) 1 = 1 ∧
    -- one orbit of free `2`-cells
    (∀ σ : K.F, stabilizer G σ = ⊥) ∧ Nat.card (orbitRel.Quotient G K.F) = 1

/-- **[OS02, Example 3.5] in combinatorial form** from the abstract data `PSL2OddData`
(`q ≡ ±3 mod 8`, `q ≥ 11`; see the module docstring for `q = 5`). -/
theorem example35 {p q : ℕ} (D : PSL2OddData G p q)
    (hq : 11 ≤ q) (hq8 : q % 8 = 3 ∨ q % 8 = 5) [Finite G] :
    ∃ K : Comb.CombComplex G, Example35Concl D K := by
  obtain ⟨K, hV, hE, hF, hA, hfix, hU, hD, hOS, hv, hM, he, hH, hfr, hF1⟩ :=
    exampleOfData (D.tableData hq hq8)
  have hH' : ∀ j, orbTypeCount K.perm (oddCands D.T D.W D.Y D.c j) 1 = 1 := fun j => by
    rw [hH j, PSL2OddData.card_above]
  exact ⟨K, hV, hE, hF, hA, hfix, hU, hD, hOS, hv, hM 0, hM 1, hM 2, hM 3, he, hH' 0, hH' 1,
    hH' 2, hH' 3, hfr, hF1⟩

/-- **Example 3.5 for `PSL(2, GF(pᵏ))`**, `p` an odd prime, `pᵏ ≥ 11`, `pᵏ ≡ ±3 mod 8`, from
`psl2OddDataExt`. (`q = 5` is excluded; `PSL₂(5) ≅ PSL₂(4)` is `example34`.) -/
theorem example35_concrete (p k : ℕ) (hp : p.Prime) (hp2 : p ≠ 2) (hq : 11 ≤ p ^ k)
    (hq8 : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) :
    haveI : Fact p.Prime := ⟨hp⟩
    ∃ (D : PSL2OddData (PSL(2, GaloisField p k)) p (p ^ k)),
      ∃ K : Comb.CombComplex (PSL(2, GaloisField p k)), Example35Concl D K := by
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨D⟩ := psl2OddDataExt p k hp hp2 hq hq8
  exact ⟨D, example35 D hq hq8⟩

end CDCompact.OSExamples
