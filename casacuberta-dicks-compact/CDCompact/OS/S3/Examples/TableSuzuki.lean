/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Examples.TableEven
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
import CDCompact.FiniteSimpleGroups.Suzuki.Data.Main
import CDCompact.Shared.Data.Fin.Cases
import CDCompact.Shared.GroupTheory.Sylow

/-!
# `Sz(q)`: [OS02, Example 3.7] from the abstract group data

* `SuzukiData.tableData`: the `TableData` of `Sz(q)` (rows of Table 3: `T`, `⟨ρ⟩`, `⟨ρ²⟩`) from
  `SuzukiData`, with the group-theoretic facts derived locally: orders, Cauchy + one class
  of involutions (choice of the `N`-conjugate containing `σ = ρ²`), Lagrange for
  `N' ⊓ S = ⟨σ⟩` (`gcd(q², 2(q-1)) = 2`), the cardinalities of the candidates, and the Sylow
  conjugacy of the cyclic Sylow-2 subgroups of `M±` (`Inside ⟨ρ⟩ M±`, from `M_C4_inside`).
* `example37`: the combinatorial complex (four vertex orbits `B, N, Mp, Mm`; edge orbits: one
  of type `T`, two of type `⟨ρ⟩`, one of type `⟨ρ²⟩`; one free `2`-cell orbit).
* `example37_concrete`: for `Sz(2^(2k+1))` from `suzukiDataExt`.

No hypothesis beyond `SuzukiData`, `hq : 8 ≤ q`, `[Finite G]` is used (`q` even is derived
from `ρ ∈ S`, `|S| = q²`).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mul conjugateBy_one mem_conjugateBy)
open Subgroup (IsMaxSolvable isMaxSolvable_conjugateBy isSolvable_of_le)
open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain

namespace CDCompact.OSExamples


variable {G : Type} [Group G]

/-! ### The data -/

namespace SuzukiData

variable {q r : ℕ} (D : SuzukiData G q r)
include D

@[simp] lemma M0 : suzMax D.B D.N D.Mp D.Mm 0 = D.B := rfl
@[simp] lemma M1 : suzMax D.B D.N D.Mp D.Mm 1 = D.N := rfl
@[simp] lemma M2 : suzMax D.B D.N D.Mp D.Mm 2 = D.Mp := rfl
@[simp] lemma M3 : suzMax D.B D.N D.Mp D.Mm 3 = D.Mm := rfl
@[simp] lemma C0 : suzCands D.T D.ρ 0 = D.T := rfl
@[simp] lemma C1 : suzCands D.T D.ρ 1 = Subgroup.zpowers D.ρ := rfl
@[simp] lemma C2 : suzCands D.T D.ρ 2 = Subgroup.zpowers (D.ρ ^ 2) := rfl

lemma B_max : IsMaxSolvable D.B := D.core.maxSolv 0
lemma N_max : IsMaxSolvable D.N := D.core.maxSolv 1
lemma Mp_max : IsMaxSolvable D.Mp := D.core.maxSolv 2
lemma Mm_max : IsMaxSolvable D.Mm := D.core.maxSolv 3

lemma order_σ : orderOf (D.ρ ^ 2) = 2 := by
  rw [orderOf_pow_of_dvd (by norm_num) (by rw [D.order_ρ]; norm_num), D.order_ρ]

lemma ρ_ne_one : D.ρ ≠ 1 := by
  intro h
  have := D.order_ρ
  rw [h, orderOf_one] at this
  omega

lemma σ_ne_one : D.ρ ^ 2 ≠ 1 := by
  intro h
  have := D.order_σ
  rw [h, orderOf_one] at this
  omega

lemma card_zρ : Nat.card (Subgroup.zpowers D.ρ) = 4 := by rw [Nat.card_zpowers, D.order_ρ]

lemma card_zσ : Nat.card (Subgroup.zpowers (D.ρ ^ 2)) = 2 := by
  rw [Nat.card_zpowers, D.order_σ]

lemma zρ_le_S : Subgroup.zpowers D.ρ ≤ D.S := Subgroup.zpowers_le.mpr D.ρ_mem_S

lemma σ_mem_S : D.ρ ^ 2 ∈ D.S := D.S.pow_mem D.ρ_mem_S 2

lemma zσ_le_S : Subgroup.zpowers (D.ρ ^ 2) ≤ D.S := Subgroup.zpowers_le.mpr D.σ_mem_S

lemma zρ_le_B : Subgroup.zpowers D.ρ ≤ D.B := D.zρ_le_S.trans D.S_le_B

lemma zσ_le_B : Subgroup.zpowers (D.ρ ^ 2) ≤ D.B := D.zσ_le_S.trans D.S_le_B

lemma zσ_le_zρ : Subgroup.zpowers (D.ρ ^ 2) ≤ Subgroup.zpowers D.ρ :=
  Subgroup.zpowers_le.mpr (Subgroup.pow_mem _ (Subgroup.mem_zpowers _) 2)

lemma T_le_N : D.T ≤ D.N := by
  have : D.T ≤ D.B ⊓ D.N := D.B_inf_N ▸ le_rfl
  exact fun x hx => (this hx).2

lemma two_dvd_q : 2 ∣ q := by
  have h := Subgroup.orderOf_dvd_natCard D.S D.ρ_mem_S
  rw [D.order_ρ, D.card_S] at h
  exact Nat.prime_two.dvd_of_dvd_pow (dvd_trans (by norm_num : 2 ∣ 4) h)

lemma not_max_of_le_B {H : Subgroup G} (hH : H ≤ D.B) (hne : H ≠ D.B) : ¬ IsMaxSolvable H :=
  fun h => hne (h.2 D.B hH D.B_max.1).symm

lemma ne_B_of_card (hq : 8 ≤ q) {H : Subgroup G} (hH : Nat.card H ≤ q - 1) : H ≠ D.B := by
  intro h
  have h1 := D.card_B
  rw [← h] at h1
  have h7 : 7 ≤ q - 1 := by omega
  have h64 : 64 ≤ q ^ 2 := by nlinarith
  generalize q - 1 = m at *
  nlinarith

lemma T_ne_bot (hq : 8 ≤ q) : D.T ≠ ⊥ := by
  intro h
  have := D.card_T
  rw [h, Subgroup.card_bot] at this
  omega

lemma zρ_ne_bot : Subgroup.zpowers D.ρ ≠ ⊥ := by
  rw [Ne, Subgroup.zpowers_eq_bot]; exact D.ρ_ne_one

lemma zσ_ne_bot : Subgroup.zpowers (D.ρ ^ 2) ≠ ⊥ := by
  rw [Ne, Subgroup.zpowers_eq_bot]; exact D.σ_ne_one

lemma MpR_max : IsMaxSolvable D.MpR := by
  obtain ⟨g, hg⟩ := D.MpR_conj
  rw [hg]; exact isMaxSolvable_conjugateBy D.Mp_max g

lemma MmR_max : IsMaxSolvable D.MmR := by
  obtain ⟨g, hg⟩ := D.MmR_conj
  rw [hg]; exact isMaxSolvable_conjugateBy D.Mm_max g

lemma MpR_not_conj (g : G) : conjugateBy g D.MpR ≠ D.MmR := by
  intro hg
  obtain ⟨a, ha⟩ := D.MpR_conj
  obtain ⟨b, hb⟩ := D.MmR_conj
  have := D.core.nonconj (b⁻¹ * g * a) 2 3 (by
    show conjugateBy (b⁻¹ * g * a) D.Mp = D.Mm
    rw [conjugateBy_mul, conjugateBy_mul, ← ha, hg, hb, conjugateBy_inv_conjugateBy])
  exact absurd this (by decide)

lemma MmR_not_conj (g : G) : conjugateBy g D.MmR ≠ D.MpR := by
  intro hg
  obtain ⟨a, ha⟩ := D.MpR_conj
  obtain ⟨b, hb⟩ := D.MmR_conj
  have := D.core.nonconj (a⁻¹ * g * b) 3 2 (by
    show conjugateBy (a⁻¹ * g * b) D.Mm = D.Mp
    rw [conjugateBy_mul, conjugateBy_mul, ← hb, hg, ha, conjugateBy_inv_conjugateBy])
  exact absurd this (by decide)

lemma MpR_ne_MmR : D.MpR ≠ D.MmR := by
  intro h
  exact D.MpR_not_conj 1 (by rw [conjugateBy_one]; exact h)

lemma σ_mem_cj_ex [Finite G] {X : Subgroup G} (hX : 2 ∣ Nat.card X) :
    ∃ g : G, D.ρ ^ 2 ∈ conjugateBy g X := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := X) 2 hX
  obtain ⟨g, hg⟩ := D.core.inv_conj (x : G) (D.ρ ^ 2)
    (by rw [Subgroup.orderOf_coe]; exact hx) D.order_σ
  refine ⟨g, mem_conjugateBy.mpr ?_⟩
  have : g⁻¹ * D.ρ ^ 2 * g = x := by rw [← hg]; group
  rw [this]; exact x.2

/-- the `N`-conjugate containing `σ = ρ²` -/
noncomputable def gN [Finite G] : G :=
  Classical.choose (D.σ_mem_cj_ex (X := D.N) ⟨q - 1, D.card_N⟩)

lemma σ_mem_gN [Finite G] : D.ρ ^ 2 ∈ conjugateBy D.gN D.N :=
  Classical.choose_spec (D.σ_mem_cj_ex (X := D.N) ⟨q - 1, D.card_N⟩)

lemma NR_max [Finite G] : IsMaxSolvable (conjugateBy D.gN D.N) := isMaxSolvable_conjugateBy D.N_max _

open scoped Classical in
/-- The rows of Table 3: `above T = {B}`, `above ⟨ρ⟩ = {M₊', M₋'}`, `above ⟨ρ²⟩ = {N'}`. -/
noncomputable def aboveSuz [Finite G] : Fin 3 → Finset (Subgroup G) :=
  ![{D.B}, {D.MpR, D.MmR}, {conjugateBy D.gN D.N}]

section Rows

variable [Finite G]

lemma mem_above0 {K : Subgroup G} : K ∈ D.aboveSuz 0 ↔ K = D.B := by simp [aboveSuz]

lemma mem_above1 {K : Subgroup G} : K ∈ D.aboveSuz 1 ↔ K = D.MpR ∨ K = D.MmR := by
  simp [aboveSuz]

lemma mem_above2 {K : Subgroup G} : K ∈ D.aboveSuz 2 ↔ K = conjugateBy D.gN D.N := by
  simp [aboveSuz]

lemma card_above0 : (D.aboveSuz 0).card = 1 := by
  have : D.aboveSuz 0 = {D.B} := by ext K; simp [mem_above0]
  rw [this]; simp

lemma card_above1 : (D.aboveSuz 1).card = 2 := by
  classical
  have : D.aboveSuz 1 = {D.MpR, D.MmR} := by ext K; simp [mem_above1]
  rw [this]; exact Finset.card_pair D.MpR_ne_MmR

lemma card_above2 : (D.aboveSuz 2).card = 1 := by
  have : D.aboveSuz 2 = {conjugateBy D.gN D.N} := by ext K; simp [mem_above2]
  rw [this]; simp

/-! ### Fields -/

variable (hq : 8 ≤ q)
include hq

lemma inter_N_S {X : Subgroup G} (hc : D.ρ ^ 2 ∈ X) (hX : Nat.card X = 2 * (q - 1)) :
    X ⊓ D.S = Subgroup.zpowers (D.ρ ^ 2) := by
  have hle : Subgroup.zpowers (D.ρ ^ 2) ≤ X ⊓ D.S :=
    le_inf (Subgroup.zpowers_le.mpr hc) D.zσ_le_S
  refine le_antisymm ?_ hle
  have h1 : Nat.card (X ⊓ D.S : Subgroup G) ∣ q ^ 2 := by
    have := Subgroup.card_dvd_of_le (inf_le_right : X ⊓ D.S ≤ D.S)
    rwa [D.card_S] at this
  have h2 : Nat.card (X ⊓ D.S : Subgroup G) ∣ 2 * (q - 1) := by
    have := Subgroup.card_dvd_of_le (inf_le_left : X ⊓ D.S ≤ X)
    rwa [hX] at this
  have hc' : Nat.Coprime (q ^ 2) (q - 1) := by
    apply Nat.Coprime.pow_left
    have : q = (q - 1) + 1 := by omega
    conv_lhs => rw [this]
    simp
  have hcop : Nat.Coprime (Nat.card (X ⊓ D.S : Subgroup G)) (q - 1) :=
    Nat.Coprime.coprime_dvd_left h1 hc'
  have h3 : Nat.card (X ⊓ D.S : Subgroup G) ∣ 2 := hcop.dvd_of_dvd_mul_right h2
  have h4 := Nat.le_of_dvd (by norm_num) h3
  exact (Subgroup.eq_of_le_of_card_ge hle (by rw [D.card_zσ]; exact h4)).ge

lemma adj01 : ClassAdj (suzMax D.B D.N D.Mp D.Mm) 0 1 :=
  ⟨1, 1, by
    show conjugateBy 1 D.B ⊓ conjugateBy 1 D.N ≠ ⊥
    rw [conjugateBy_one, conjugateBy_one, D.B_inf_N]
    exact D.T_ne_bot hq⟩

lemma adj12 : ClassAdj (suzMax D.B D.N D.Mp D.Mm) 1 2 := by
  obtain ⟨a, ha⟩ := D.MpR_conj
  refine ⟨D.gN, a, ?_⟩
  show conjugateBy D.gN D.N ⊓ conjugateBy a D.Mp ≠ ⊥
  intro h
  have hmem : D.ρ ^ 2 ∈ conjugateBy D.gN D.N ⊓ conjugateBy a D.Mp :=
    ⟨D.σ_mem_gN, by rw [← ha]; exact D.MpR.pow_mem D.ρ_mem_MpR 2⟩
  rw [h, Subgroup.mem_bot] at hmem
  exact D.σ_ne_one hmem

lemma adj13 : ClassAdj (suzMax D.B D.N D.Mp D.Mm) 1 3 := by
  obtain ⟨a, ha⟩ := D.MmR_conj
  refine ⟨D.gN, a, ?_⟩
  show conjugateBy D.gN D.N ⊓ conjugateBy a D.Mm ≠ ⊥
  intro h
  have hmem : D.ρ ^ 2 ∈ conjugateBy D.gN D.N ⊓ conjugateBy a D.Mm :=
    ⟨D.σ_mem_gN, by rw [← ha]; exact D.MmR.pow_mem D.ρ_mem_MmR 2⟩
  rw [h, Subgroup.mem_bot] at hmem
  exact D.σ_ne_one hmem

lemma classConn : ∀ i i' : Fin 4, Relation.EqvGen (ClassAdj (suzMax D.B D.N D.Mp D.Mm)) i i' := by
  have key : ∀ i : Fin 4, Relation.EqvGen (ClassAdj (suzMax D.B D.N D.Mp D.Mm)) i 0 := by
    intro i
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · exact .refl _
    · exact .symm _ _ (.rel _ _ (D.adj01 hq))
    · exact .trans _ _ _ (.symm _ _ (.rel _ _ (D.adj12 hq)))
        (.symm _ _ (.rel _ _ (D.adj01 hq)))
    · exact .trans _ _ _ (.symm _ _ (.rel _ _ (D.adj13 hq)))
        (.symm _ _ (.rel _ _ (D.adj01 hq)))
  intro i i'
  exact .trans _ _ _ (key i) (.symm _ _ (key i'))

lemma card_cand (j : Fin 3) :
    Nat.card (suzCands D.T D.ρ j) = ![q - 1, 4, 2] j := by
  rcases Fin.three_cases j with rfl | rfl | rfl
  · exact D.card_T
  · exact D.card_zρ
  · exact D.card_zσ

lemma Hc_nonconj (g : G) (j j' : Fin 3) (h : conjugateBy g (suzCands D.T D.ρ j) = suzCands D.T D.ρ j') :
    j = j' := by
  have hc : Nat.card (suzCands D.T D.ρ j) = Nat.card (suzCands D.T D.ρ j') := by
    rw [← h, card_conjugateBy]
  rw [D.card_cand hq, D.card_cand hq] at hc
  rcases Fin.three_cases j with rfl | rfl | rfl <;> rcases Fin.three_cases j' with rfl | rfl |
      rfl <;>
    first | rfl | (exfalso; simp at hc <;> omega)

lemma complete_T (K : Subgroup G)
    (hK : IsMaxSolvable K ∨ ∃ (j' : Fin 3) (g : G), K = conjugateBy g (suzCands D.T D.ρ j'))
    (hlt : D.T < K) (hsn : K ⊓ Subgroup.normalizer (D.T : Set G) = D.T) : ∃ g : G, conjugateBy g D.B = K := by
  rcases hK with hm | ⟨j', g, rfl⟩
  · obtain ⟨i, g, rfl⟩ := D.core.cover K hm
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · exact ⟨g, rfl⟩
    · exfalso
      have hlt' : D.T < conjugateBy g D.N := hlt
      have hsn' : conjugateBy g D.N ⊓ Subgroup.normalizer (D.T : Set G) = D.T := hsn
      have h1 := D.N_unique g hlt'.le
      rw [h1, D.normalizer_T, inf_idem] at hsn'
      have h2 : Nat.card D.N = Nat.card D.T := by rw [hsn']
      rw [D.card_N, D.card_T] at h2
      omega
    · exfalso
      have hlt' : D.T < conjugateBy g D.Mp := hlt
      have hd := Subgroup.card_dvd_of_le hlt'.le
      rw [card_conjugateBy, D.card_Mp, D.card_T] at hd
      have h4 : q - 1 ∣ 4 := D.coprime_p.dvd_of_dvd_mul_right hd
      have h5 := Nat.le_of_dvd (by norm_num) h4
      omega
    · exfalso
      have hlt' : D.T < conjugateBy g D.Mm := hlt
      have hd := Subgroup.card_dvd_of_le hlt'.le
      rw [card_conjugateBy, D.card_Mm, D.card_T] at hd
      have h4 : q - 1 ∣ 4 := D.coprime_m.dvd_of_dvd_mul_right hd
      have h5 := Nat.le_of_dvd (by norm_num) h4
      omega
  · exfalso
    rcases Fin.three_cases j' with rfl | rfl | rfl
    · have hlt' : D.T < conjugateBy g D.T := hlt
      have := Subgroup.eq_of_le_of_card_ge hlt'.le (by rw [card_conjugateBy])
      exact hlt'.ne this
    · have hlt' : D.T < conjugateBy g (Subgroup.zpowers D.ρ) := hlt
      have := Subgroup.card_le_of_le hlt'.le
      rw [card_conjugateBy, D.card_zρ, D.card_T] at this
      omega
    · have hlt' : D.T < conjugateBy g (Subgroup.zpowers (D.ρ ^ 2)) := hlt
      have := Subgroup.card_le_of_le hlt'.le
      rw [card_conjugateBy, D.card_zσ, D.card_T] at this
      omega

lemma complete_ρ (K : Subgroup G)
    (hK : IsMaxSolvable K ∨ ∃ (j' : Fin 3) (g : G), K = conjugateBy g (suzCands D.T D.ρ j'))
    (hlt : Subgroup.zpowers D.ρ < K) (hsn : K ⊓ Subgroup.normalizer (Subgroup.zpowers D.ρ : Set G) = Subgroup.zpowers D.ρ) :
    ∃ K₀ ∈ D.aboveSuz 1, ∃ g : G, conjugateBy g K₀ = K := by
  rcases D.rho_above K hK hlt hsn with ⟨g, hg⟩ | ⟨g, hg⟩
  · obtain ⟨a, ha⟩ := D.MpR_conj
    refine ⟨D.MpR, D.mem_above1.mpr (Or.inl rfl), g * a⁻¹, ?_⟩
    rw [conjugateBy_mul, ha, conjugateBy_inv_conjugateBy]; exact hg.symm
  · obtain ⟨a, ha⟩ := D.MmR_conj
    refine ⟨D.MmR, D.mem_above1.mpr (Or.inr rfl), g * a⁻¹, ?_⟩
    rw [conjugateBy_mul, ha, conjugateBy_inv_conjugateBy]; exact hg.symm

lemma complete_σ (K : Subgroup G)
    (hK : IsMaxSolvable K ∨ ∃ (j' : Fin 3) (g : G), K = conjugateBy g (suzCands D.T D.ρ j'))
    (hlt : Subgroup.zpowers (D.ρ ^ 2) < K)
    (hsn : K ⊓ Subgroup.normalizer (Subgroup.zpowers (D.ρ ^ 2) : Set G) = Subgroup.zpowers (D.ρ ^ 2)) :
    ∃ K₀ ∈ D.aboveSuz 2, ∃ g : G, conjugateBy g K₀ = K := by
  obtain ⟨g, hg⟩ := D.sigma_above K hK hlt hsn
  refine ⟨conjugateBy D.gN D.N, D.mem_above2.mpr rfl, g * D.gN⁻¹, ?_⟩
  rw [conjugateBy_mul, conjugateBy_inv_conjugateBy]; exact hg.symm

lemma inside_ρ {K : Subgroup G} (hK : ∃ g : G, K = conjugateBy g D.Mp ∨ K = conjugateBy g D.Mm)
    (hρ : D.ρ ∈ K) : Inside (Subgroup.zpowers D.ρ) K := by
  rintro L hLK ⟨g, hg⟩
  have hle : Subgroup.zpowers D.ρ ≤ K := Subgroup.zpowers_le.mpr hρ
  have hP : IsPGroup 2 (Subgroup.zpowers D.ρ) :=
    IsPGroup.of_card (n := 2) (by rw [D.card_zρ]; norm_num)
  have hL : IsPGroup 2 L := IsPGroup.of_card (n := 2) (by rw [hg, card_conjugateBy, D.card_zρ]; norm_num)
  exact Subgroup.exists_mem_conjugateBy_eq_of_isPGroup hle hLK hP hL 4
    (fun Q hQ hQp => D.M_C4_inside K hK Q hQ hQp)
    (by rw [D.card_zρ]) (by rw [hg, card_conjugateBy, D.card_zρ]) |>.imp fun x hx => hx

lemma inside_above (j : Fin 3) : ∀ K ∈ D.aboveSuz j, Inside (suzCands D.T D.ρ j) K := by
  rcases Fin.three_cases j with rfl | rfl | rfl
  · intro K hK L hL hLc
    rw [D.mem_above0] at hK
    subst hK
    obtain ⟨b, hb, hbL⟩ := D.hallT L hL hLc
    exact ⟨b, hb, hbL⟩
  · intro K hK
    rcases D.mem_above1.mp hK with rfl | rfl
    · obtain ⟨g, hg⟩ := D.MpR_conj
      exact D.inside_ρ hq ⟨g, Or.inl hg⟩ D.ρ_mem_MpR
    · obtain ⟨g, hg⟩ := D.MmR_conj
      exact D.inside_ρ hq ⟨g, Or.inr hg⟩ D.ρ_mem_MmR
  · intro K hK
    rw [D.mem_above2.mp hK]
    exact inside_zpowers (inv_cj D.N_inv _) D.σ_mem_gN D.order_σ

theorem tableData : TableData G D.B (suzMax D.B D.N D.Mp D.Mm) (suzCands D.T D.ρ) D.aboveSuz where
  core := D.core
  B_adj := ⟨0, 1, rfl, by decide, D.adj01 hq⟩
  classConn := D.classConn hq
  Hc_ne_bot := by
    intro j
    rcases Fin.three_cases j with rfl | rfl | rfl
    · exact D.T_ne_bot hq
    · exact D.zρ_ne_bot
    · exact D.zσ_ne_bot
  Hc_solv := by
    intro j
    rcases Fin.three_cases j with rfl | rfl | rfl
    · exact isSolvable_of_le D.T_le_B D.B_max.1
    · exact isSolvable_of_le D.zρ_le_B D.B_max.1
    · exact isSolvable_of_le D.zσ_le_B D.B_max.1
  Hc_not_max := by
    intro j
    rcases Fin.three_cases j with rfl | rfl | rfl
    · exact D.not_max_of_le_B D.T_le_B (D.ne_B_of_card hq (le_of_eq D.card_T))
    · exact D.not_max_of_le_B D.zρ_le_B (D.ne_B_of_card hq (H := Subgroup.zpowers D.ρ) (by rw [D.card_zρ]; omega))
    · exact D.not_max_of_le_B D.zσ_le_B (D.ne_B_of_card hq (H := Subgroup.zpowers (D.ρ ^ 2)) (by rw [D.card_zσ]; omega))
  Hc_nonconj := fun g j j' h => D.Hc_nonconj hq g j j' h
  nrm_solv := by
    intro j
    rcases Fin.three_cases j with rfl | rfl | rfl
    · show Group.IsSolvable (Subgroup.normalizer (D.T : Set G))
      rw [D.normalizer_T]; exact D.N_max.1
    · show Group.IsSolvable (Subgroup.normalizer (Subgroup.zpowers D.ρ : Set G))
      exact isSolvable_of_le D.normalizer_ρ_le (isSolvable_of_le D.S_le_B D.B_max.1)
    · show Group.IsSolvable (Subgroup.normalizer (Subgroup.zpowers (D.ρ ^ 2) : Set G))
      rw [D.normalizer_sq]; exact isSolvable_of_le D.S_le_B D.B_max.1
  lt_nrm := by
    intro j
    rcases Fin.three_cases j with rfl | rfl | rfl
    · show D.T < Subgroup.normalizer (D.T : Set G)
      rw [D.normalizer_T]
      refine lt_of_le_of_ne D.T_le_N fun e => ?_
      have h2 : Nat.card D.T = Nat.card D.N := by rw [e]
      rw [D.card_N, D.card_T] at h2
      omega
    · exact D.ρ_lt_normalizer
    · show Subgroup.zpowers (D.ρ ^ 2) < Subgroup.normalizer (Subgroup.zpowers (D.ρ ^ 2) : Set G)
      rw [D.normalizer_sq]
      refine lt_of_le_of_ne D.zσ_le_S fun e => ?_
      have h2 : Nat.card (Subgroup.zpowers (D.ρ ^ 2)) = Nat.card D.S := by rw [e]
      rw [D.card_S, D.card_zσ] at h2
      have : 64 ≤ q ^ 2 := by nlinarith
      omega
  above_max := by
    intro j
    rcases Fin.three_cases j with rfl | rfl | rfl
    · intro K hK; rw [D.mem_above0.mp hK]; exact D.B_max
    · intro K hK
      rcases D.mem_above1.mp hK with rfl | rfl
      · exact D.MpR_max
      · exact D.MmR_max
    · intro K hK; rw [D.mem_above2.mp hK]; exact D.NR_max
  above_le := by
    intro j
    rcases Fin.three_cases j with rfl | rfl | rfl
    · intro K hK; rw [D.mem_above0.mp hK]; exact D.T_le_B
    · intro K hK
      rcases D.mem_above1.mp hK with rfl | rfl
      · exact Subgroup.zpowers_le.mpr D.ρ_mem_MpR
      · exact Subgroup.zpowers_le.mpr D.ρ_mem_MmR
    · intro K hK; rw [D.mem_above2.mp hK]; exact Subgroup.zpowers_le.mpr D.σ_mem_gN
  above_sn := by
    intro j
    rcases Fin.three_cases j with rfl | rfl | rfl
    · intro K hK
      rw [D.mem_above0.mp hK]
      show D.B ⊓ Subgroup.normalizer (D.T : Set G) = D.T
      rw [D.normalizer_T, D.B_inf_N]
    · intro K hK
      rcases D.mem_above1.mp hK with rfl | rfl
      · exact D.MpR_cent
      · exact D.MmR_cent
    · intro K hK
      rw [D.mem_above2.mp hK]
      show conjugateBy D.gN D.N ⊓ Subgroup.normalizer (Subgroup.zpowers (D.ρ ^ 2) : Set G) = Subgroup.zpowers (D.ρ ^ 2)
      rw [D.normalizer_sq]
      exact D.inter_N_S hq D.σ_mem_gN (by rw [card_conjugateBy, D.card_N])
  above_inside := fun j K hK => D.inside_above hq j K hK
  above_nonconj := by
    intro j
    rcases Fin.three_cases j with rfl | rfl | rfl
    · intro K hK K' hK' g _
      rw [D.mem_above0.mp hK, D.mem_above0.mp hK']
    · intro K hK K' hK' g hg
      rcases D.mem_above1.mp hK with rfl | rfl <;> rcases D.mem_above1.mp hK' with rfl | rfl
      · rfl
      · exact absurd hg (D.MpR_not_conj g)
      · exact absurd hg (D.MmR_not_conj g)
      · rfl
    · intro K hK K' hK' g _
      rw [D.mem_above2.mp hK, D.mem_above2.mp hK']
  above_complete := by
    intro j K hK hlt hsn
    rcases Fin.three_cases j with rfl | rfl | rfl
    · obtain ⟨g, hg⟩ := D.complete_T hq K hK hlt hsn
      exact ⟨D.B, D.mem_above0.mpr rfl, g, hg⟩
    · exact D.complete_ρ hq K hK hlt hsn
    · exact D.complete_σ hq K hK hlt hsn
  card_sum := by
    rw [Fin.sum_univ_three, D.card_above0, D.card_above1, D.card_above2]

end Rows

end SuzukiData

/-- The conclusion of [OS02, Example 3.7] for `Sz(q)`, `q = 2^(2k+1)`. -/
def Example37Concl {q r : ℕ} (D : SuzukiData G q r) (K : Comb.CombComplex G) : Prop :=
  Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.Acyclic ∧ ¬ K.HasFixedVertex ∧
    K.perm.HUniv (SLV G) ∧ AllStabD K (R32s (SLV G)) ∧
    Comb.CombComplex.IsOSGraph (Comb.CombComplex.oneSkel K) ∧
    -- four vertex orbits, of types `B`, `N`, `Mp`, `Mm`
    (∀ v : K.V, ∃ (i : Fin 4) (g : G), stabilizer G v = conjugateBy g (suzMax D.B D.N D.Mp D.Mm i)) ∧
    orbTypeCount K.perm D.B 0 = 1 ∧ orbTypeCount K.perm D.N 0 = 1 ∧
    orbTypeCount K.perm D.Mp 0 = 1 ∧ orbTypeCount K.perm D.Mm 0 = 1 ∧
    -- edge orbits: one of type `T`, two of type `⟨ρ⟩`, one of type `⟨ρ²⟩`
    (∀ e : K.E, ∃ (j : Fin 3) (g : G), stabilizer G e = conjugateBy g (suzCands D.T D.ρ j)) ∧
    orbTypeCount K.perm D.T 1 = 1 ∧ orbTypeCount K.perm (Subgroup.zpowers D.ρ) 1 = 2 ∧
    orbTypeCount K.perm (Subgroup.zpowers (D.ρ ^ 2)) 1 = 1 ∧
    -- one orbit of free `2`-cells
    (∀ σ : K.F, stabilizer G σ = ⊥) ∧ Nat.card (orbitRel.Quotient G K.F) = 1

/-- **[OS02, Example 3.7] in combinatorial form** from the abstract data `SuzukiData`. -/
theorem example37 {q r : ℕ} (D : SuzukiData G q r)
    (hq : 8 ≤ q) [Finite G] : ∃ K : Comb.CombComplex G, Example37Concl D K := by
  obtain ⟨K, hV, hE, hF, hA, hfix, hU, hD, hOS, hv, hM, he, hH, hfr, hF1⟩ :=
    exampleOfData (D.tableData hq)
  refine ⟨K, hV, hE, hF, hA, hfix, hU, hD, hOS, hv, hM 0, hM 1, hM 2, hM 3, he, ?_, ?_, ?_,
    hfr, hF1⟩
  · have := hH 0
    rwa [SuzukiData.card_above0] at this
  · have := hH 1
    rwa [SuzukiData.card_above1] at this
  · have := hH 2
    rwa [SuzukiData.card_above2] at this

/-- **Example 3.7 for `Sz(2^(2k+1))`**, `k ≥ 1`, from `suzukiDataExt`. -/
theorem example37_concrete (k : ℕ) (hk : 1 ≤ k) :
    ∃ (D : SuzukiData (TauCeti.suzukiGroup k) (2 ^ (2 * k + 1)) (2 ^ (k + 1))),
      ∃ K : Comb.CombComplex (TauCeti.suzukiGroup k), Example37Concl D K := by
  obtain ⟨D⟩ := suzukiDataExt k hk
  have hq : 8 ≤ 2 ^ (2 * k + 1) := by
    calc 8 = 2 ^ 3 := by norm_num
      _ ≤ 2 ^ (2 * k + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  exact ⟨D, example37 D hq⟩

end CDCompact.OSExamples
