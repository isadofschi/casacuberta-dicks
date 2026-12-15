/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Examples.ExampleOfData
import CDCompact.FiniteSimpleGroups.Data.OSListData
import CDCompact.FiniteSimpleGroups.Data.Groups
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Eleven
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Basic
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyThree
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.PermutationModel
import CDCompact.FiniteSimpleGroups.PSL2.Data.Even
import CDCompact.Shared.Data.Fin.Cases
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# `PSL₂(2ⁿ)`: [OS02, Example 3.4] from the abstract group data

* `PSL2EvenData.tableData`: the `TableData` of `PSL₂(q)` (rows of Table 1) from `PSL2EvenData`,
  with the group-theoretic facts derived (orders, Cauchy + `inv_conj`, Lagrange).
* `example34`: the combinatorial complex (three vertex orbits `B, Dm, Dp`; one edge orbit of
  type `T`, two of type `⟨c⟩`; one free `2`-cell orbit).
* `example34_concrete`: for `PSL(2, GF(2ⁿ))` from `psl2EvenDataExt`.

No hypothesis beyond `PSL2EvenData`, `hq : 4 ≤ q`, `[Finite G]` is used; that `q` is even is
derived from `c ∈ U`, `|U| = q`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mul conjugateBy_one conjugateBy_zpowers mem_conjugateBy)
open Subgroup (IsMaxSolvable isMaxSolvable_conjugateBy isSolvable_of_le)
open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain
open scoped MatrixGroups

namespace CDCompact.OSExamples


variable {G : Type} [Group G]

/-! ### Generic helpers -/
lemma inv_cj {K : Subgroup G}
    (hK : ∀ x y : G, x ∈ K → y ∈ K → orderOf x = 2 → orderOf y = 2 → ∃ d ∈ K, d * x * d⁻¹ = y)
    (g : G) :
    ∀ x y : G, x ∈ conjugateBy g K → y ∈ conjugateBy g K → orderOf x = 2 → orderOf y = 2 →
      ∃ d ∈ conjugateBy g K, d * x * d⁻¹ = y := by
  intro x y hx hy ox oy
  rw [mem_conjugateBy] at hx hy
  have ox' : orderOf (g⁻¹ * x * g) = 2 := by
    have := orderOf_conj g⁻¹ x
    simpa using this.trans ox
  have oy' : orderOf (g⁻¹ * y * g) = 2 := by
    have := orderOf_conj g⁻¹ y
    simpa using this.trans oy
  obtain ⟨d, hd, hdy⟩ := hK _ _ hx hy ox' oy'
  refine ⟨g * d * g⁻¹, mem_conjugateBy.mpr (by simpa [mul_assoc] using hd), ?_⟩
  calc g * d * g⁻¹ * x * (g * d * g⁻¹)⁻¹ = g * (d * (g⁻¹ * x * g) * d⁻¹) * g⁻¹ := by group
    _ = y := by rw [hdy]; group

lemma inside_zpowers {K : Subgroup G} {c : G}
    (hK : ∀ x y : G, x ∈ K → y ∈ K → orderOf x = 2 → orderOf y = 2 → ∃ d ∈ K, d * x * d⁻¹ = y)
    (hc : c ∈ K) (ho : orderOf c = 2) : Inside (Subgroup.zpowers c) K := by
  rintro L hL ⟨g, hg⟩
  rw [conjugateBy_zpowers] at hg
  have hy : g * c * g⁻¹ ∈ L := by rw [hg]; exact Subgroup.mem_zpowers _
  obtain ⟨d, hd, hdy⟩ := hK c (g * c * g⁻¹) hc (hL hy) ho (by rw [orderOf_conj]; exact ho)
  exact ⟨d, hd, by rw [conjugateBy_zpowers, hdy, hg]⟩

/-! ### The data -/

namespace PSL2EvenData

variable {q : ℕ} (D : PSL2EvenData G q)
include D

@[simp] lemma M0 : evenMax D.B D.Dm D.Dp 0 = D.B := rfl
@[simp] lemma M1 : evenMax D.B D.Dm D.Dp 1 = D.Dm := rfl
@[simp] lemma M2 : evenMax D.B D.Dm D.Dp 2 = D.Dp := rfl
@[simp] lemma C0 : evenCands D.T D.c 0 = D.T := rfl
@[simp] lemma C1 : evenCands D.T D.c 1 = Subgroup.zpowers D.c := rfl

lemma B_max : IsMaxSolvable D.B := D.core.maxSolv 0
lemma Dm_max : IsMaxSolvable D.Dm := D.core.maxSolv 1
lemma Dp_max : IsMaxSolvable D.Dp := D.core.maxSolv 2

lemma c_ne_one : D.c ≠ 1 := by
  intro h
  have := D.order_c
  rw [h, orderOf_one] at this
  omega

lemma card_zc : Nat.card (Subgroup.zpowers D.c) = 2 := by
  rw [Nat.card_zpowers, D.order_c]

lemma zc_le_U : Subgroup.zpowers D.c ≤ D.U := Subgroup.zpowers_le.mpr D.c_mem_U

lemma T_le_Dm : D.T ≤ D.Dm := by
  have : D.T ≤ D.B ⊓ D.Dm := D.B_inf_Dm ▸ le_rfl
  exact fun x hx => (this hx).2

lemma two_dvd_q : 2 ∣ q := by
  have := Subgroup.orderOf_dvd_natCard D.U D.c_mem_U
  rwa [D.order_c, D.card_U] at this

lemma T_ne_bot (hq : 4 ≤ q) : D.T ≠ ⊥ := by
  intro h
  have := D.card_T
  rw [h, Subgroup.card_bot] at this
  omega

lemma zc_ne_bot : Subgroup.zpowers D.c ≠ ⊥ := by
  rw [Ne, Subgroup.zpowers_eq_bot]; exact D.c_ne_one

lemma not_max_of_le_B {H : Subgroup G} (hH : H ≤ D.B) (hne : H ≠ D.B) : ¬ IsMaxSolvable H :=
  fun h => hne (h.2 D.B hH D.B_max.1).symm

lemma T_ne_B (hq : 4 ≤ q) : D.T ≠ D.B := by
  intro h
  have h1 := D.card_T
  rw [h, D.card_B] at h1
  have : 4 * (q - 1) ≤ q * (q - 1) := Nat.mul_le_mul_right _ hq
  omega

lemma zc_ne_B (hq : 4 ≤ q) : Subgroup.zpowers D.c ≠ D.B := by
  intro h
  have h1 := D.card_zc
  rw [h, D.card_B] at h1
  have : 4 * (q - 1) ≤ q * (q - 1) := Nat.mul_le_mul_right _ hq
  omega

lemma zc_mem_cj_Dm_ex [Finite G] {X : Subgroup G} (hX : 2 ∣ Nat.card X) : ∃ g : G, D.c ∈ conjugateBy g X := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := X) 2 hX
  obtain ⟨g, hg⟩ := D.core.inv_conj (x : G) D.c (by rw [Subgroup.orderOf_coe]; exact hx)
    D.order_c
  refine ⟨g, mem_conjugateBy.mpr ?_⟩
  have : g⁻¹ * D.c * g = x := by rw [← hg]; group
  rw [this]; exact x.2

/-- the `Dm`-conjugate containing `c` -/
noncomputable def gm [Finite G] : G :=
  Classical.choose (D.zc_mem_cj_Dm_ex (X := D.Dm) ⟨q - 1, D.card_Dm⟩)

/-- the `Dp`-conjugate containing `c` -/
noncomputable def gp [Finite G] : G :=
  Classical.choose (D.zc_mem_cj_Dm_ex (X := D.Dp) ⟨q + 1, D.card_Dp⟩)

lemma c_mem_gm [Finite G] : D.c ∈ conjugateBy D.gm D.Dm :=
  Classical.choose_spec (D.zc_mem_cj_Dm_ex (X := D.Dm) ⟨q - 1, D.card_Dm⟩)

lemma c_mem_gp [Finite G] : D.c ∈ conjugateBy D.gp D.Dp :=
  Classical.choose_spec (D.zc_mem_cj_Dm_ex (X := D.Dp) ⟨q + 1, D.card_Dp⟩)

lemma gm_ne_gp [Finite G] : conjugateBy D.gm D.Dm ≠ conjugateBy D.gp D.Dp := by
  intro h
  have := D.core.nonconj (D.gp⁻¹ * D.gm) 1 2 (by
    show conjugateBy (D.gp⁻¹ * D.gm) D.Dm = D.Dp
    rw [conjugateBy_mul, h, conjugateBy_inv_conjugateBy])
  exact absurd this (by decide)

open scoped Classical in
/-- The rows of Table 1: `above T = {B}`, `above ⟨c⟩ = {Dm', Dp'}` (conjugates containing `c`). -/
noncomputable def aboveEven [Finite G] : Fin 2 → Finset (Subgroup G) :=
  ![{D.B}, {conjugateBy D.gm D.Dm, conjugateBy D.gp D.Dp}]

lemma mem_above0 [Finite G] {K : Subgroup G} : K ∈ D.aboveEven 0 ↔ K = D.B := by
  simp [aboveEven]

lemma mem_above1 [Finite G] {K : Subgroup G} :
    K ∈ D.aboveEven 1 ↔ K = conjugateBy D.gm D.Dm ∨ K = conjugateBy D.gp D.Dp := by
  simp [aboveEven]

lemma card_above0 [Finite G] : (D.aboveEven 0).card = 1 := by
  have : D.aboveEven 0 = {D.B} := by ext K; simp [mem_above0]
  rw [this]; simp

lemma card_above1 [Finite G] : (D.aboveEven 1).card = 2 := by
  classical
  have : D.aboveEven 1 = {conjugateBy D.gm D.Dm, conjugateBy D.gp D.Dp} := by ext K; simp [mem_above1]
  rw [this]; exact Finset.card_pair D.gm_ne_gp

/-! ### Fields -/

section Fields

variable (hq : 4 ≤ q) [Finite G]
include hq

lemma inter_Dm_U {X : Subgroup G} (hc : D.c ∈ X) (hX : Nat.card X = 2 * (q - 1)) :
    X ⊓ D.U = Subgroup.zpowers D.c := by
  have hle : Subgroup.zpowers D.c ≤ X ⊓ D.U :=
    le_inf (Subgroup.zpowers_le.mpr hc) D.zc_le_U
  refine le_antisymm ?_ hle
  have h1 : Nat.card (X ⊓ D.U : Subgroup G) ∣ q := by
    have := Subgroup.card_dvd_of_le (inf_le_right : X ⊓ D.U ≤ D.U)
    rwa [D.card_U] at this
  have h2 : Nat.card (X ⊓ D.U : Subgroup G) ∣ 2 * (q - 1) := by
    have := Subgroup.card_dvd_of_le (inf_le_left : X ⊓ D.U ≤ X)
    rwa [hX] at this
  have hcop : Nat.Coprime (Nat.card (X ⊓ D.U : Subgroup G)) (q - 1) := by
    refine Nat.Coprime.coprime_dvd_left h1 ?_
    have : q = (q - 1) + 1 := by omega
    conv_lhs => rw [this]
    simp
  have h3 : Nat.card (X ⊓ D.U : Subgroup G) ∣ 2 := hcop.dvd_of_dvd_mul_right h2
  have h4 := Nat.le_of_dvd (by norm_num) h3
  exact (Subgroup.eq_of_le_of_card_ge hle (by rw [D.card_zc]; exact h4)).ge

lemma inter_Dp_U {X : Subgroup G} (hc : D.c ∈ X) (hX : Nat.card X = 2 * (q + 1)) :
    X ⊓ D.U = Subgroup.zpowers D.c := by
  have hle : Subgroup.zpowers D.c ≤ X ⊓ D.U :=
    le_inf (Subgroup.zpowers_le.mpr hc) D.zc_le_U
  refine le_antisymm ?_ hle
  have h1 : Nat.card (X ⊓ D.U : Subgroup G) ∣ q := by
    have := Subgroup.card_dvd_of_le (inf_le_right : X ⊓ D.U ≤ D.U)
    rwa [D.card_U] at this
  have h2 : Nat.card (X ⊓ D.U : Subgroup G) ∣ 2 * (q + 1) := by
    have := Subgroup.card_dvd_of_le (inf_le_left : X ⊓ D.U ≤ X)
    rwa [hX] at this
  have hcop : Nat.Coprime (Nat.card (X ⊓ D.U : Subgroup G)) (q + 1) := by
    refine Nat.Coprime.coprime_dvd_left h1 ?_
    simp
  have h3 : Nat.card (X ⊓ D.U : Subgroup G) ∣ 2 := hcop.dvd_of_dvd_mul_right h2
  have h4 := Nat.le_of_dvd (by norm_num) h3
  exact (Subgroup.eq_of_le_of_card_ge hle (by rw [D.card_zc]; exact h4)).ge

lemma adj01 : ClassAdj (evenMax D.B D.Dm D.Dp) 0 1 :=
  ⟨1, 1, by
    show conjugateBy 1 D.B ⊓ conjugateBy 1 D.Dm ≠ ⊥
    rw [conjugateBy_one, conjugateBy_one, D.B_inf_Dm]
    exact D.T_ne_bot hq⟩

lemma adj12 : ClassAdj (evenMax D.B D.Dm D.Dp) 1 2 :=
  ⟨D.gm, D.gp, by
    show conjugateBy D.gm D.Dm ⊓ conjugateBy D.gp D.Dp ≠ ⊥
    intro h
    have : D.c ∈ conjugateBy D.gm D.Dm ⊓ conjugateBy D.gp D.Dp := ⟨D.c_mem_gm, D.c_mem_gp⟩
    rw [h, Subgroup.mem_bot] at this
    exact D.c_ne_one this⟩

lemma classConn : ∀ i i' : Fin 3, Relation.EqvGen (ClassAdj (evenMax D.B D.Dm D.Dp)) i i' := by
  have key : ∀ i : Fin 3, Relation.EqvGen (ClassAdj (evenMax D.B D.Dm D.Dp)) i 0 := by
    intro i
    rcases Fin.three_cases i with rfl | rfl | rfl
    · exact .refl _
    · exact .symm _ _ (.rel _ _ (D.adj01 hq))
    · exact .trans _ _ _ (.symm _ _ (.rel _ _ (D.adj12 hq)))
        (.symm _ _ (.rel _ _ (D.adj01 hq)))
  intro i i'
  exact .trans _ _ _ (key i) (.symm _ _ (key i'))

lemma Hc_nonconj (g : G) (j j' : Fin 2) (h : conjugateBy g (evenCands D.T D.c j) = evenCands D.T D.c j') :
    j = j' := by
  have hc : Nat.card (evenCands D.T D.c j) = Nat.card (evenCands D.T D.c j') := by
    rw [← h, card_conjugateBy]
  rcases Fin.two_cases j with rfl | rfl <;> rcases Fin.two_cases j' with rfl | rfl
  · rfl
  · exfalso
    change Nat.card D.T = Nat.card (Subgroup.zpowers D.c) at hc
    rw [D.card_T, D.card_zc] at hc; omega
  · exfalso
    change Nat.card (Subgroup.zpowers D.c) = Nat.card D.T at hc
    rw [D.card_T, D.card_zc] at hc; omega
  · rfl

lemma complete_T (K : Subgroup G)
    (hK : IsMaxSolvable K ∨ ∃ (j' : Fin 2) (g : G), K = conjugateBy g (evenCands D.T D.c j'))
    (hlt : D.T < K) (hsn : K ⊓ Subgroup.normalizer (D.T : Set G) = D.T) : ∃ g : G, conjugateBy g D.B = K := by
  rcases hK with hm | ⟨j', g, rfl⟩
  · obtain ⟨i, g, rfl⟩ := D.core.cover K hm
    rcases Fin.three_cases i with rfl | rfl | rfl
    · exact ⟨g, rfl⟩
    · exfalso
      have hlt' : D.T < conjugateBy g D.Dm := hlt
      have hsn' : conjugateBy g D.Dm ⊓ Subgroup.normalizer (D.T : Set G) = D.T := hsn
      have h1 := D.Dm_unique g hlt'.le
      rw [h1, D.normalizer_T, inf_idem] at hsn'
      have h2 : Nat.card D.Dm = Nat.card D.T := by rw [hsn']
      rw [D.card_Dm, D.card_T] at h2
      omega
    · exfalso
      have hlt' : D.T < conjugateBy g D.Dp := hlt
      have hd := Subgroup.card_dvd_of_le hlt'.le
      rw [card_conjugateBy, D.card_Dp, D.card_T] at hd
      have h4 : q - 1 ∣ 4 := by
        have := Nat.dvd_sub hd (Dvd.intro_left 2 rfl : q - 1 ∣ 2 * (q - 1))
        have e : 2 * (q + 1) - 2 * (q - 1) = 4 := by omega
        rwa [e] at this
      have h5 := Nat.le_of_dvd (by norm_num) h4
      obtain ⟨k, hk⟩ := D.two_dvd_q
      have : q = 4 := by omega
      subst this
      norm_num at h4
  · rcases Fin.two_cases j' with rfl | rfl
    · exfalso
      have hlt' : D.T < conjugateBy g D.T := hlt
      have := Subgroup.eq_of_le_of_card_ge hlt'.le (by rw [card_conjugateBy])
      exact hlt'.ne this
    · exfalso
      have hlt' : D.T < conjugateBy g (Subgroup.zpowers D.c) := hlt
      have := Subgroup.card_le_of_le hlt'.le
      rw [card_conjugateBy, D.card_zc, D.card_T] at this
      omega

lemma complete_c (K : Subgroup G)
    (hK : IsMaxSolvable K ∨ ∃ (j' : Fin 2) (g : G), K = conjugateBy g (evenCands D.T D.c j'))
    (hlt : Subgroup.zpowers D.c < K) (hsn : K ⊓ Subgroup.normalizer (Subgroup.zpowers D.c : Set G) = Subgroup.zpowers D.c) :
    ∃ K₀ ∈ D.aboveEven 1, ∃ g : G, conjugateBy g K₀ = K := by
  have hcK : D.c ∈ K := hlt.le (Subgroup.mem_zpowers _)
  rcases hK with hm | ⟨j', g, rfl⟩
  · obtain ⟨i, g, rfl⟩ := D.core.cover K hm
    rcases Fin.three_cases i with rfl | rfl | rfl
    · exfalso
      have hlt' : D.c ∈ conjugateBy g D.B := hcK
      have hU := D.B_c g hlt'
      have hsn' : conjugateBy g D.B ⊓ Subgroup.normalizer (Subgroup.zpowers D.c : Set G) = Subgroup.zpowers D.c := hsn
      rw [D.normalizer_c, inf_eq_right.mpr hU] at hsn'
      have h2 : Nat.card D.U = Nat.card (Subgroup.zpowers D.c) := by rw [hsn']
      rw [D.card_U, D.card_zc] at h2
      omega
    · refine ⟨conjugateBy D.gm D.Dm, D.mem_above1.mpr (Or.inl rfl), g * D.gm⁻¹, ?_⟩
      show conjugateBy (g * D.gm⁻¹) (conjugateBy D.gm D.Dm) = conjugateBy g D.Dm
      rw [conjugateBy_mul, conjugateBy_inv_conjugateBy]
    · refine ⟨conjugateBy D.gp D.Dp, D.mem_above1.mpr (Or.inr rfl), g * D.gp⁻¹, ?_⟩
      show conjugateBy (g * D.gp⁻¹) (conjugateBy D.gp D.Dp) = conjugateBy g D.Dp
      rw [conjugateBy_mul, conjugateBy_inv_conjugateBy]
  · exfalso
    rcases Fin.two_cases j' with rfl | rfl
    · have h1 : D.c ∈ conjugateBy g D.T := hcK
      have := Subgroup.orderOf_dvd_natCard (conjugateBy g D.T) h1
      rw [D.order_c, card_conjugateBy, D.card_T] at this
      obtain ⟨k, hk⟩ := D.two_dvd_q
      omega
    · have hlt' : Subgroup.zpowers D.c < conjugateBy g (Subgroup.zpowers D.c) := hlt
      have := Subgroup.eq_of_le_of_card_ge hlt'.le (by rw [card_conjugateBy])
      exact hlt'.ne this

lemma inside_above (j : Fin 2) : ∀ K ∈ D.aboveEven j, Inside (evenCands D.T D.c j) K := by
  rcases Fin.two_cases j with rfl | rfl
  · intro K hK L hL hLc
    rw [D.mem_above0] at hK
    subst hK
    obtain ⟨b, hb, hbL⟩ := D.hallT L hL hLc
    exact ⟨b, hb, hbL⟩
  · intro K hK
    rcases D.mem_above1.mp hK with rfl | rfl
    · exact inside_zpowers (inv_cj D.Dm_inv _) D.c_mem_gm D.order_c
    · exact inside_zpowers (inv_cj D.Dp_inv _) D.c_mem_gp D.order_c

theorem tableData : TableData G D.B (evenMax D.B D.Dm D.Dp) (evenCands D.T D.c) D.aboveEven where
  core := D.core
  B_adj := ⟨0, 1, rfl, by decide, D.adj01 hq⟩
  classConn := D.classConn hq
  Hc_ne_bot := by
    intro j
    rcases Fin.two_cases j with rfl | rfl
    · exact D.T_ne_bot hq
    · exact D.zc_ne_bot
  Hc_solv := by
    intro j
    rcases Fin.two_cases j with rfl | rfl
    · exact isSolvable_of_le D.T_le_B D.B_max.1
    · exact isSolvable_of_le (D.zc_le_U.trans D.U_le_B) D.B_max.1
  Hc_not_max := by
    intro j
    rcases Fin.two_cases j with rfl | rfl
    · exact D.not_max_of_le_B D.T_le_B (D.T_ne_B hq)
    · exact D.not_max_of_le_B (D.zc_le_U.trans D.U_le_B) (D.zc_ne_B hq)
  Hc_nonconj := fun g j j' h => D.Hc_nonconj hq g j j' h
  nrm_solv := by
    intro j
    rcases Fin.two_cases j with rfl | rfl
    · show Group.IsSolvable (Subgroup.normalizer (D.T : Set G))
      rw [D.normalizer_T]; exact D.Dm_max.1
    · show Group.IsSolvable (Subgroup.normalizer (Subgroup.zpowers D.c : Set G))
      rw [D.normalizer_c]; exact isSolvable_of_le D.U_le_B D.B_max.1
  lt_nrm := by
    intro j
    rcases Fin.two_cases j with rfl | rfl
    · show D.T < Subgroup.normalizer (D.T : Set G)
      rw [D.normalizer_T]
      refine lt_of_le_of_ne D.T_le_Dm fun e => ?_
      have h2 : Nat.card D.T = Nat.card D.Dm := by rw [e]
      rw [D.card_Dm, D.card_T] at h2
      omega
    · show Subgroup.zpowers D.c < Subgroup.normalizer (Subgroup.zpowers D.c : Set G)
      rw [D.normalizer_c]
      refine lt_of_le_of_ne D.zc_le_U fun e => ?_
      have h2 : Nat.card (Subgroup.zpowers D.c) = Nat.card D.U := by rw [e]
      rw [D.card_U, D.card_zc] at h2
      omega
  above_max := by
    intro j
    rcases Fin.two_cases j with rfl | rfl
    · intro K hK; rw [D.mem_above0.mp hK]; exact D.B_max
    · intro K hK
      rcases D.mem_above1.mp hK with rfl | rfl
      · exact isMaxSolvable_conjugateBy D.Dm_max _
      · exact isMaxSolvable_conjugateBy D.Dp_max _
  above_le := by
    intro j
    rcases Fin.two_cases j with rfl | rfl
    · intro K hK; rw [D.mem_above0.mp hK]; exact D.T_le_B
    · intro K hK
      rcases D.mem_above1.mp hK with rfl | rfl
      · exact Subgroup.zpowers_le.mpr D.c_mem_gm
      · exact Subgroup.zpowers_le.mpr D.c_mem_gp
  above_sn := by
    intro j
    rcases Fin.two_cases j with rfl | rfl
    · intro K hK
      rw [D.mem_above0.mp hK]
      show D.B ⊓ Subgroup.normalizer (D.T : Set G) = D.T
      rw [D.normalizer_T, D.B_inf_Dm]
    · intro K hK
      show K ⊓ Subgroup.normalizer (Subgroup.zpowers D.c : Set G) = Subgroup.zpowers D.c
      rw [D.normalizer_c]
      rcases D.mem_above1.mp hK with rfl | rfl
      · exact D.inter_Dm_U hq D.c_mem_gm (by rw [card_conjugateBy, D.card_Dm])
      · exact D.inter_Dp_U hq D.c_mem_gp (by rw [card_conjugateBy, D.card_Dp])
  above_inside := fun j K hK => D.inside_above hq j K hK
  above_nonconj := by
    intro j
    rcases Fin.two_cases j with rfl | rfl
    · intro K hK K' hK' g _
      rw [D.mem_above0.mp hK, D.mem_above0.mp hK']
    · intro K hK K' hK' g hg
      rcases D.mem_above1.mp hK with rfl | rfl <;> rcases D.mem_above1.mp hK' with rfl | rfl
      · rfl
      · exfalso
        have := D.core.nonconj (D.gp⁻¹ * g * D.gm) 1 2 (by
          show conjugateBy (D.gp⁻¹ * g * D.gm) D.Dm = D.Dp
          rw [conjugateBy_mul, conjugateBy_mul, hg, conjugateBy_inv_conjugateBy])
        exact absurd this (by decide)
      · exfalso
        have := D.core.nonconj (D.gm⁻¹ * g * D.gp) 2 1 (by
          show conjugateBy (D.gm⁻¹ * g * D.gp) D.Dp = D.Dm
          rw [conjugateBy_mul, conjugateBy_mul, hg, conjugateBy_inv_conjugateBy])
        exact absurd this (by decide)
      · rfl
  above_complete := by
    intro j K hK hlt hsn
    rcases Fin.two_cases j with rfl | rfl
    · obtain ⟨g, hg⟩ := D.complete_T hq K hK hlt hsn
      exact ⟨D.B, D.mem_above0.mpr rfl, g, hg⟩
    · exact D.complete_c hq K hK hlt hsn
  card_sum := by
    rw [Fin.sum_univ_two, D.card_above0, D.card_above1]

end Fields

end PSL2EvenData

/-- The conclusion of [OS02, Example 3.4] for `PSL₂(q)`, `q = 2ⁿ`. -/
def Example34Concl {q : ℕ} (D : PSL2EvenData G q) (K : Comb.CombComplex G) : Prop :=
  Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.Acyclic ∧ ¬ K.HasFixedVertex ∧
    K.perm.HUniv (SLV G) ∧ AllStabD K (R32s (SLV G)) ∧
    Comb.CombComplex.IsOSGraph (Comb.CombComplex.oneSkel K) ∧
    -- three vertex orbits, of types `B`, `Dm`, `Dp`
    (∀ v : K.V, ∃ (i : Fin 3) (g : G), stabilizer G v = conjugateBy g (evenMax D.B D.Dm D.Dp i)) ∧
    orbTypeCount K.perm D.B 0 = 1 ∧ orbTypeCount K.perm D.Dm 0 = 1 ∧
    orbTypeCount K.perm D.Dp 0 = 1 ∧
    -- edge orbits: one of type `T`, two of type `⟨c⟩`
    (∀ e : K.E, ∃ (j : Fin 2) (g : G), stabilizer G e = conjugateBy g (evenCands D.T D.c j)) ∧
    orbTypeCount K.perm D.T 1 = 1 ∧ orbTypeCount K.perm (Subgroup.zpowers D.c) 1 = 2 ∧
    -- one orbit of free `2`-cells
    (∀ σ : K.F, stabilizer G σ = ⊥) ∧ Nat.card (orbitRel.Quotient G K.F) = 1

/-- **[OS02, Example 3.4] in combinatorial form** from the abstract data `PSL2EvenData`. -/
theorem example34 {q : ℕ} (D : PSL2EvenData G q)
    (hq : 4 ≤ q) [Finite G] : ∃ K : Comb.CombComplex G, Example34Concl D K := by
  obtain ⟨K, hV, hE, hF, hA, hfix, hU, hD, hOS, hv, hM, he, hH, hfr, hF1⟩ :=
    exampleOfData (D.tableData hq)
  refine ⟨K, hV, hE, hF, hA, hfix, hU, hD, hOS, hv, hM 0, hM 1, hM 2, he, ?_, ?_, hfr, hF1⟩
  · have := hH 0
    rwa [PSL2EvenData.card_above0] at this
  · have := hH 1
    rwa [PSL2EvenData.card_above1] at this

/-- **Example 3.4 for `PSL(2, GF(2ⁿ))`**, `n ≥ 2`, from `psl2EvenDataExt`. -/
theorem example34_concrete (n : ℕ) (hn : 2 ≤ n) :
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    ∃ (D : PSL2EvenData (PSL(2, GaloisField 2 n)) (2 ^ n)),
      ∃ K : Comb.CombComplex (PSL(2, GaloisField 2 n)), Example34Concl D K := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨D⟩ := psl2EvenDataExt n hn
  have hq : 4 ≤ 2 ^ n := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  exact ⟨D, example34 D hq⟩

end CDCompact.OSExamples
