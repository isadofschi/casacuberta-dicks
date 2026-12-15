/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.L2Class

/-!
# [OS02, Lemma 6.1], Case 2 (`p ≥ 5`): group theory

Pure group-theoretic inputs of [OS02, Lemma 6.1], Case 2 (no reference to separating families):
* orders of `Σ₄`, `A₄`, `A₅`, and inverting involutions for elements of odd prime order in `Σ₄`
  and `A₅` (`S4_witness`, `A5_witness`); `A₅` contains `A₄` (`exists_A4_le`);
* arithmetic of primes `p ≥ 5` (`prime_not_dvd_small`, `prime_dvd_sixty`);
* `even_of_inv_witness`, `even_of_iso_witness`: an involution inverting `x` makes `N_M(⟨x⟩)` even.

The classification of the members of a separating family (`classify`, `borel_of_dvd`,
`A4_not_maximal`, `cond1a`, `odd_maximal`) is [OS02] material: `OS/S6/Lemma61P5Members.lean`.
-/
open Subgroup (conjugateBy_zpowers mem_normalizer_of_conjugateBy_eq)
open scoped MatrixGroups
open TauCeti Equiv Equiv.Perm

namespace CDCompact.RankOne

/-! ### Small permutation groups -/

section Perm

lemma card_S4 : Nat.card (Perm (Fin 4)) = 24 := by
  rw [Nat.card_eq_fintype_card, Fintype.card_perm, Fintype.card_fin]; rfl

lemma card_A4 : Nat.card (alternatingGroup (Fin 4)) = 12 := by
  have := two_mul_nat_card_alternatingGroup (α := Fin 4)
  rw [card_S4] at this; omega

lemma card_A5 : Nat.card (alternatingGroup (Fin 5)) = 60 := by
  have := two_mul_nat_card_alternatingGroup (α := Fin 5)
  rw [Nat.card_eq_fintype_card (α := Perm (Fin 5)), Fintype.card_perm, Fintype.card_fin] at this
  have h : (5 : ℕ).factorial = 120 := rfl
  omega

/-- A permutation of prime order `r` on `n < 2r` points is conjugate to any cycle of length `r`;
transport an inverting involution. -/
lemma inv_witness_of_cycle {n : ℕ} (σ c τ₀ : Perm (Fin n)) (hσ : σ.IsCycle) (hc : c.IsCycle)
    (hcard : σ.support.card = c.support.card) (hτ₀ : τ₀ * c * τ₀⁻¹ = c⁻¹) :
    ∃ π : Perm (Fin n), (MulAut.conj π τ₀) * σ * (MulAut.conj π τ₀)⁻¹ = σ⁻¹ := by
  obtain ⟨π, hπ⟩ := isConj_iff.mp (hc.isConj hσ hcard.symm)
  refine ⟨π, ?_⟩
  rw [← hπ]
  simp only [MulAut.conj_apply]
  have : π * τ₀ * π⁻¹ * (π * c * π⁻¹) * (π * τ₀ * π⁻¹)⁻¹ = π * (τ₀ * c * τ₀⁻¹) * π⁻¹ := by group
  rw [this, hτ₀]; group

lemma orderOf_prime_le {n : ℕ} (σ : Perm (Fin n)) (h : (orderOf σ).Prime) : orderOf σ ≤ n := by
  have hd := orderOf_dvd_card (x := σ)
  rw [Fintype.card_perm, Fintype.card_fin] at hd
  exact (h.dvd_factorial).mp hd

/-- In `Σ₄`, an element of odd prime order is inverted by an involution. -/
lemma S4_witness (σ : Perm (Fin 4)) (h : (orderOf σ).Prime) (hodd : Odd (orderOf σ)) :
    ∃ τ : Perm (Fin 4), orderOf τ = 2 ∧ τ * σ * τ⁻¹ = σ⁻¹ := by
  have hle := orderOf_prime_le σ h
  have h3 : orderOf σ = 3 := by
    have := h.two_le
    interval_cases h' : orderOf σ
    · exact absurd hodd (by decide)
    · rfl
    · exact absurd h (by decide)
  have hσ : σ.IsCycle := isCycle_of_prime_order' h (by rw [h3, Fintype.card_fin]; norm_num)
  set c : Perm (Fin 4) := swap 0 1 * swap 0 2
  have hc3 : c.IsThreeCycle := isThreeCycle_swap_mul_swap_same (by decide) (by decide) (by decide)
  obtain ⟨π, hπ⟩ := inv_witness_of_cycle σ c (swap 1 2) hσ hc3.isCycle
    (by rw [← hσ.orderOf, h3, hc3.card_support]) (by decide)
  refine ⟨MulAut.conj π (swap 1 2), ?_, hπ⟩
  rw [MulEquiv.orderOf_eq]
  exact orderOf_eq_prime (by decide) (by decide)

/-- In `A₅`, an element of odd prime order is inverted by an involution of `A₅`. -/
lemma A5_witness (σ : alternatingGroup (Fin 5)) (h : (orderOf σ).Prime) (hodd : Odd (orderOf σ)) :
    ∃ τ : alternatingGroup (Fin 5), orderOf τ = 2 ∧ τ * σ * τ⁻¹ = σ⁻¹ := by
  have hos : orderOf (σ : Perm (Fin 5)) = orderOf σ := Subgroup.orderOf_coe σ
  rw [← hos] at h hodd
  have hle := orderOf_prime_le (σ : Perm (Fin 5)) h
  have hσ : (σ : Perm (Fin 5)).IsCycle :=
    isCycle_of_prime_order' h (by
      rw [Fintype.card_fin]
      have := h.two_le
      have : orderOf (σ : Perm (Fin 5)) ≠ 2 := fun h2 => by
        rw [h2] at hodd; exact absurd hodd (by decide)
      omega)
  have key : ∃ π : Perm (Fin 5), ∃ τ₀ : Perm (Fin 5), τ₀ ∈ alternatingGroup (Fin 5) ∧
      τ₀ ^ 2 = 1 ∧ τ₀ ≠ 1 ∧
      (MulAut.conj π τ₀) * σ * (MulAut.conj π τ₀)⁻¹ = (σ : Perm (Fin 5))⁻¹ := by
    have hr : orderOf (σ : Perm (Fin 5)) = 3 ∨ orderOf (σ : Perm (Fin 5)) = 5 := by
      have := h.two_le
      interval_cases h' : orderOf (σ : Perm (Fin 5))
      · exact absurd hodd (by decide)
      · exact Or.inl rfl
      · exact absurd h (by decide)
      · exact Or.inr rfl
    rcases hr with h3 | h5
    · set c : Perm (Fin 5) := swap 0 1 * swap 0 2
      have hc3 : c.IsThreeCycle :=
        isThreeCycle_swap_mul_swap_same (by decide) (by decide) (by decide)
      obtain ⟨π, hπ⟩ := inv_witness_of_cycle (σ : Perm (Fin 5)) c (swap 1 2 * swap 3 4) hσ
        hc3.isCycle (by rw [← hσ.orderOf, h3, hc3.card_support]) (by decide)
      exact ⟨π, _, by rw [mem_alternatingGroup]; decide, by decide, by decide, hπ⟩
    · obtain ⟨π, hπ⟩ := inv_witness_of_cycle (σ : Perm (Fin 5)) (finRotate 5)
        (swap 0 4 * swap 1 3) hσ (isCycle_finRotate (n := 3))
        (by rw [← hσ.orderOf, h5, support_finRotate]; rfl) (by decide)
      exact ⟨π, _, by rw [mem_alternatingGroup]; decide, by decide, by decide, hπ⟩
  obtain ⟨π, τ₀, hτA, hτ2, hτ1, hπ⟩ := key
  have hmem : MulAut.conj π τ₀ ∈ alternatingGroup (Fin 5) := by
    rw [mem_alternatingGroup, MulAut.conj_apply, map_mul, map_mul, map_inv,
      (mem_alternatingGroup).mp hτA]
    simp
  refine ⟨⟨_, hmem⟩, ?_, Subtype.ext ?_⟩
  · rw [← Subgroup.orderOf_coe]
    show orderOf (MulAut.conj π τ₀) = 2
    rw [MulEquiv.orderOf_eq]
    exact orderOf_eq_prime hτ2 hτ1
  · simpa using hπ

/-- `A₄` embeds in `A₅` (point stabilizer). -/
lemma exists_A4_le {G : Type} [Group G] {H : Subgroup G} (e : H ≃* alternatingGroup (Fin 5)) :
    ∃ K : Subgroup G, K ≤ H ∧ Nonempty (K ≃* alternatingGroup (Fin 4)) := by
  classical
  let f : Fin 4 ≃ Set.range (Fin.castSucc : Fin 4 → Fin 5) :=
    Equiv.ofInjective _ (Fin.castSucc_injective 4)
  let ι₀ : alternatingGroup (Fin 4) →* alternatingGroup (Fin 5) :=
    MonoidHom.codRestrict ((Perm.extendDomainHom f).comp (alternatingGroup (Fin 4)).subtype)
      (alternatingGroup (Fin 5)) (fun σ => by
        rw [mem_alternatingGroup]
        show Perm.sign ((σ : Perm (Fin 4)).extendDomain f) = 1
        rw [Perm.sign_extendDomain]; exact (mem_alternatingGroup).mp σ.2)
  have hι₀ : Function.Injective ι₀ := by
    intro a b hab
    have := congrArg Subtype.val hab
    exact Subtype.ext (Perm.extendDomainHom_injective f this)
  let ι : alternatingGroup (Fin 4) →* G := H.subtype.comp (e.symm.toMonoidHom.comp ι₀)
  have hι : Function.Injective ι :=
    H.subtype_injective.comp (e.symm.injective.comp hι₀)
  refine ⟨ι.range, ?_, ⟨(MonoidHom.ofInjective hι).symm⟩⟩
  rintro _ ⟨x, rfl⟩
  exact (e.symm (ι₀ x)).2

end Perm

lemma prime_not_dvd_small {p : ℕ} (hp : p.Prime) (hp5 : 5 ≤ p) (n : ℕ)
    (hn : n = 2 ∨ n = 12 ∨ n = 24) : ¬ p ∣ n := by
  intro h
  have h24 : p ∣ 24 := by rcases hn with rfl | rfl | rfl <;> [exact h.trans (by norm_num); exact h.trans (by norm_num); exact h]
  have : p ≤ 24 := Nat.le_of_dvd (by norm_num) h24
  rcases hn with rfl | rfl | rfl <;> interval_cases p <;> first | omega | (norm_num at hp)

lemma prime_dvd_sixty {p : ℕ} (hp : p.Prime) (hp5 : 5 ≤ p) (h : p ∣ 60) : p = 5 := by
  have : p ≤ 60 := Nat.le_of_dvd (by norm_num) h
  interval_cases p <;> first | rfl | omega | (norm_num at hp)

/-! ### Inverting involutions -/

section Witness

variable {G : Type} [Group G] [Finite G]

/-- An involution of `M` inverting `x` gives an even `N_M(⟨x⟩)`. -/
lemma even_of_inv_witness {M : Subgroup G} {x y : G} (hyM : y ∈ M) (hy2 : orderOf y = 2)
    (hyx : y * x * y⁻¹ = x⁻¹) :
    Even (Nat.card ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G))) := by
  have hyN : y ∈ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G) := by
    apply mem_normalizer_of_conjugateBy_eq
    rw [conjugateBy_zpowers, hyx, Subgroup.zpowers_inv]
  rw [even_iff_two_dvd]
  have := orderOf_dvd_natCard (⟨y, hyM, hyN⟩ :
    ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G)))
  have h2 : orderOf (⟨y, hyM, hyN⟩ :
      ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G))) = 2 := by
    rw [← Subgroup.orderOf_coe]; exact hy2
  rwa [h2] at this

/-- Transport of an inverting involution along `M ≃* P`. -/
lemma even_of_iso_witness {P : Type*} [Group P] {M : Subgroup G} (e : M ≃* P)
    (hW : ∀ σ : P, (orderOf σ).Prime → Odd (orderOf σ) →
      ∃ τ : P, orderOf τ = 2 ∧ τ * σ * τ⁻¹ = σ⁻¹)
    {x : G} (hx : x ∈ M) (hpr : (orderOf x).Prime) (hodd : Odd (orderOf x)) :
    Even (Nat.card ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G))) := by
  have hox : orderOf (e ⟨x, hx⟩) = orderOf x := by
    rw [MulEquiv.orderOf_eq, Subgroup.orderOf_mk]
  obtain ⟨τ, hτ2, hτ⟩ := hW (e ⟨x, hx⟩) (hox ▸ hpr) (hox ▸ hodd)
  refine even_of_inv_witness (e.symm τ).2 ?_ ?_
  · rw [Subgroup.orderOf_coe, MulEquiv.orderOf_eq, hτ2]
  · have := congrArg (fun z => ((e.symm z : M) : G)) hτ
    simpa using this

end Witness

end CDCompact.RankOne
