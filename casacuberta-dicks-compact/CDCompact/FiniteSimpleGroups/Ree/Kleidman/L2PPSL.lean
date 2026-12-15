/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Dickson
import CDCompact.FiniteSimpleGroups.PSL2.SubfieldOrders
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2PArith
import CDCompact.Shared.GroupTheory.Subgroup.Card
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer

/-!
# `reeSocleL2PCase`: group-theoretic and `L₂(p^f)` lemmas

General groups: `odd_image_cyclic` (an injective hom carries a cyclic subgroup `D₀` of index `2`
in `D₁` to a cyclic subgroup containing the images of the odd-order elements of `D₁`).

`L₂(F)`, `|F| = p^f`, `u = upperRightHom 1`:
* `card_eq_of_unipotent_le_cyclic`: if an injective `ι : L₂(F) → G` maps the unipotent group into
  a cyclic subgroup, then `|F| = p` (Lemma "f = 1");
* `exists_y`: for `|F| = p ≡ ±3 (mod 8)`, an element `y ∈ N(⟨u⟩)` of odd order `o`,
  `p ∈ {2o+1, 4o+1}`, with `y^k` centralizing `u` only for `y^k = 1`.
-/

open Matrix Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

namespace CDCompact.ReeKleidman.L2P

section General

variable {G : Type*} [Group G]

/-- An injective hom carries a cyclic subgroup `D₀` of index `2` in `D₁` (pushed through a
conjugation) to a cyclic subgroup containing the images of the odd-order elements of `D₁`. -/
lemma odd_image_cyclic {P : Type*} [Group P] [Finite P] (ψ : P →* G) (H₀ H₁ : Subgroup P)
    (hle : H₀ ≤ H₁) (hc : Nat.card H₁ = 2 * Nat.card H₀) [IsCyclic H₀] (g : P) :
    IsCyclic ((H₀.map (MulAut.conj g).toMonoidHom).map ψ) ∧
      ∀ w ∈ H₁.map (MulAut.conj g).toMonoidHom, Odd (orderOf w) →
        ψ w ∈ (H₀.map (MulAut.conj g).toMonoidHom).map ψ := by
  set c := (MulAut.conj g).toMonoidHom
  have hcinj : Function.Injective c := (MulAut.conj g).injective
  have : IsCyclic (H₀.map c) :=
    isCyclic_of_surjective (c.subgroupMap H₀) (c.subgroupMap_surjective H₀)
  refine ⟨isCyclic_of_surjective (ψ.subgroupMap _) (ψ.subgroupMap_surjective _), ?_⟩
  intro w hw hodd
  refine ⟨w, Subgroup.mem_of_odd_orderOf_of_card_eq_two_mul (Subgroup.map_mono hle) ?_ hw hodd, rfl⟩
  rw [Subgroup.card_map_of_injective hcinj, Subgroup.card_map_of_injective hcinj, hc]

end General

section PSL

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F] {p : ℕ} [CharP F p]

lemma upperRightHom_pow_p (x : F) : (upperRightHom x : PSL(2, F)) ^ p = 1 := by
  rw [← AddChar.map_nsmul_eq_pow, nsmul_eq_mul, CharP.cast_eq_zero, zero_mul,
    AddChar.map_zero_eq_one]

lemma orderOf_upperRightHom_one (hp : p.Prime) : orderOf (upperRightHom (1 : F) : PSL(2, F)) = p := by
  have : Fact p.Prime := ⟨hp⟩
  refine orderOf_eq_prime (upperRightHom_pow_p 1) ?_
  intro h
  rw [← AddChar.map_zero_eq_one upperRightHom] at h
  exact one_ne_zero (upperRightHom_injective h)

/-- **"f = 1"**: if `ι` (injective) maps every translation into a cyclic subgroup, then `|F| ∣ p`. -/
lemma card_dvd_of_unipotent_le_cyclic {G : Type*} [Group G] (ι : PSL(2, F) →* G)
    (hι : Function.Injective ι) (Z : Subgroup G) [IsCyclic Z]
    (hZ : ∀ x : F, ι (upperRightHom x) ∈ Z) : Fintype.card F ∣ p := by
  set H := (PSL2.unipotent F).map ι
  have hHZ : H ≤ Z := by
    rintro _ ⟨v, hv, rfl⟩
    obtain ⟨x, rfl⟩ := PSL2.mem_unipotent_iff.mp hv
    exact hZ x
  have : IsCyclic H := Subgroup.isCyclic_of_le hHZ
  obtain ⟨g, hg⟩ := IsCyclic.exists_ofOrder_eq_natCard (α := H)
  rw [Subgroup.card_map_of_injective hι, PSL2.card_unipotent] at hg
  rw [← hg]
  apply orderOf_dvd_of_pow_eq_one
  obtain ⟨v, hv, hgv⟩ := Subgroup.mem_map.mp g.2
  obtain ⟨x, rfl⟩ := PSL2.mem_unipotent_iff.mp hv
  apply Subtype.ext
  rw [Subgroup.coe_pow, ← hgv, ← map_pow, upperRightHom_pow_p, map_one, OneMemClass.coe_one]

/-- `|F| = p^f`, `f > 0`, `|F| ∣ p` ⇒ `|F| = p`. -/
lemma card_eq_of_dvd {f : ℕ} (hp : p.Prime) (hF : Fintype.card F = p ^ f) (hf : 0 < f)
    (h : Fintype.card F ∣ p) : Fintype.card F = p := by
  rw [hF] at h ⊢
  have : f ≤ 1 := (Nat.pow_dvd_pow_iff_le_right hp.one_lt).mp (by simpa using h)
  rw [show f = 1 by omega, pow_one]

/-- **Step (1) of Theorem A**: for `|F| = p ≡ ±3 (mod 8)` there is `y ∈ N(⟨u⟩)` of odd order
`o`, `p ∈ {2o+1, 4o+1}`, such that `y^k` centralizes `u` only if `y^k = 1`. -/
lemma exists_y (hp : p.Prime) (hF : Fintype.card F = p) (h8 : p % 8 = 3 ∨ p % 8 = 5) :
    ∃ o : ℕ, Odd o ∧ (p = 2 * o + 1 ∨ p = 4 * o + 1) ∧ ∃ y : PSL(2, F),
      y ∈ Subgroup.normalizer (Subgroup.zpowers (upperRightHom (1 : F)) : Set PSL(2, F)) ∧
      orderOf y = o ∧ ∀ k : ℕ, y ^ k * upperRightHom (1 : F) = upperRightHom 1 * y ^ k →
        y ^ k = 1 := by
  obtain ⟨o, ho, hdvd, hpo⟩ := exists_o h8
  refine ⟨o, ho, hpo, ?_⟩
  have hp1 : p - 1 ≠ 0 := by have := hp.two_le; omega
  -- `b ∈ Fˣ` of order `2o`
  have hcardU : Nat.card Fˣ = p - 1 := by
    rw [Nat.card_eq_fintype_card, Fintype.card_units, hF]
  obtain ⟨g, hg⟩ := IsCyclic.exists_ofOrder_eq_natCard (α := Fˣ)
  rw [hcardU] at hg
  have hn0 : (p - 1) / (2 * o) ≠ 0 := by
    intro h
    rw [Nat.div_eq_zero_iff] at h
    rcases h with h | h
    · exact hp1 (by obtain ⟨c, hc⟩ := hdvd; rw [hc, h, zero_mul])
    · exact absurd (Nat.le_of_dvd (Nat.pos_of_ne_zero hp1) hdvd) (by omega)
  set b := g ^ ((p - 1) / (2 * o))
  have hb : orderOf b = 2 * o := by
    rw [orderOf_pow_of_dvd hn0 (by rw [hg]; exact Nat.div_dvd_of_dvd hdvd), hg, Nat.div_div_self hdvd hp1]
  set y := PSL2.diagHom F b
  have hyk : ∀ k : ℕ, y ^ k = 1 ↔ o ∣ k := by
    intro k
    rw [← map_pow, ← MonoidHom.mem_ker, PSL2.ker_diagHom, MonoidHom.mem_ker, powMonoidHom_apply,
      ← pow_mul, orderOf_dvd_iff_pow_eq_one.symm, hb, mul_comm k 2]
    exact Nat.mul_dvd_mul_iff_left two_pos
  -- `⟨u⟩ = unipotent`
  set u : PSL(2, F) := upperRightHom 1
  have hu : orderOf u = p := orderOf_upperRightHom_one hp
  have hZU : Subgroup.zpowers u = PSL2.unipotent F := by
    apply Subgroup.eq_of_le_of_card_ge
    · rw [Subgroup.zpowers_le]; exact PSL2.upperRightHom_mem_unipotent 1
    · rw [PSL2.card_unipotent, Nat.card_zpowers, hu, hF]
  refine ⟨y, ?_, ?_, ?_⟩
  · rw [hZU, PSL2.normalizer_unipotent]
    exact PSL2.splitTorus_le_borel (by rw [PSL2.splitTorus_eq_range]; exact ⟨b, rfl⟩)
  · apply Nat.dvd_antisymm
    · exact orderOf_dvd_of_pow_eq_one ((hyk o).mpr dvd_rfl)
    · exact (hyk _).mp (pow_orderOf_eq_one y)
  · intro k hk
    have hconj : y ^ k * u * (y ^ k)⁻¹ = u := by rw [hk, mul_inv_cancel_right]
    rw [← map_pow, PSL2.diagHom_conj_upperRightHom, mul_one] at hconj
    have h1 := upperRightHom_injective hconj
    rw [← map_pow, ← MonoidHom.mem_ker, PSL2.ker_diagHom, MonoidHom.mem_ker, powMonoidHom_apply,
      Units.ext_iff, Units.val_pow_eq_pow_val, Units.val_one]
    exact h1

end PSL

end CDCompact.ReeKleidman.L2P
