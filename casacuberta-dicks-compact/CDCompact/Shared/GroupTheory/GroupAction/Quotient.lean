/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Tactic.FieldSimp
import CDCompact.Shared.GroupTheory.Subgroup.ConjAction
import Mathlib.SetTheory.Cardinal.Finite

/-!
# Sums over orbits

`MulAction.sum_div_card_orbit`: for a function `F` on a finite `G`-set that is constant on orbits,
`∑ₓ F x / |G x|` is the sum of `F` over a set of orbit representatives.

# Fixed cosets

For the left action of `G` on `G ⧸ H`: `k` fixes the coset `q` iff `k ∈ q H q⁻¹`, computed with
the representative `q.out` (`QuotientGroup.smul_eq_self_iff_mem_map_conj_out`), so a subgroup `K`
fixes `q` iff `K ≤ q.out H q.out⁻¹` (`QuotientGroup.forall_smul_eq_self_iff_le_map_conj_out`);
for finite `G`, `H` fixes `q` iff `q.out` normalizes `H`
(`QuotientGroup.forall_smul_eq_self_iff_out_mem_normalizer`); the representative of the trivial
coset lies in `H` (`QuotientGroup.out_mk_one_mem`). Translating an `H`-fixed point by the
representatives `q.out` is equivariant (`QuotientGroup.out_smul_smul_eq_smul_out_smul`).
-/

open MulAction

namespace MulAction

/-- Summing a function constant on orbits against `1 / |orbit|` counts each orbit once. -/
theorem sum_div_card_orbit {G k : Type*} [Group G] [Field k] [CharZero k] (X : Type*)
    [MulAction G X] [Fintype X] (F : X → k) (hF : ∀ (a : G) x, F (a • x) = F x) :
    ∑ x : X, F x / (Nat.card (orbit G x) : k) = ∑ᶠ q : orbitRel.Quotient G X, F q.out := by
  classical
  haveI : Fintype (orbitRel.Quotient G X) := Fintype.ofFinite _
  rw [finsum_eq_sum_of_fintype]
  rw [← Finset.sum_fiberwise Finset.univ (fun x => (Quotient.mk (orbitRel G X) x))]
  refine Finset.sum_congr rfl fun q _ => ?_
  have hfib : ∀ x, Quotient.mk (orbitRel G X) x = q ↔ x ∈ orbit G q.out := by
    intro x
    constructor
    · intro hx
      have : Quotient.mk (orbitRel G X) x = Quotient.mk (orbitRel G X) q.out := by
        rw [hx]; exact q.out_eq.symm
      exact (Quotient.eq.1 this)
    · intro hx
      have : Quotient.mk (orbitRel G X) x = Quotient.mk (orbitRel G X) q.out := Quotient.eq.2 hx
      rw [this]; exact q.out_eq
  have hconst : ∀ x ∈ Finset.univ.filter (fun x => Quotient.mk (orbitRel G X) x = q),
      F x / (Nat.card (orbit G x) : k) = F q.out / (Nat.card (orbit G q.out) : k) := by
    intro x hx
    obtain ⟨a, rfl⟩ := mem_orbit_iff.1 ((hfib x).1 (Finset.mem_filter.1 hx).2)
    rw [hF, orbit_smul]
  rw [Finset.sum_congr rfl hconst, Finset.sum_const, nsmul_eq_mul]
  have hcard : (Finset.univ.filter (fun x => Quotient.mk (orbitRel G X) x = q)).card =
      Nat.card (orbit G q.out) := by
    rw [Nat.card_eq_fintype_card, ← Set.toFinset_card]
    congr 1
    ext x
    simp [hfib]
  rw [hcard]
  have hpos : (Nat.card (orbit G q.out) : k) ≠ 0 :=
    Nat.cast_ne_zero.2 (@Nat.card_pos _ ⟨⟨q.out, mem_orbit_self _⟩⟩ inferInstance).ne'
  field_simp

end MulAction

namespace QuotientGroup

variable {G : Type*} [Group G] {H : Subgroup G}

/-- `k` fixes the coset `q` iff it lies in the conjugate `q H q⁻¹`. -/
theorem smul_eq_self_iff_mem_map_conj_out (q : G ⧸ H) (k : G) :
    k • q = q ↔ k ∈ H.map (MulAut.conj q.out).toMonoidHom := by
  have hq : k • q = ((k * q.out : G) : G ⧸ H) := by
    conv_lhs => rw [← QuotientGroup.out_eq' q]
    rfl
  rw [hq, Subgroup.mem_map]
  constructor
  · intro h
    have h2 : ((k * q.out : G) : G ⧸ H) = ((q.out : G) : G ⧸ H) := by
      rw [h, QuotientGroup.out_eq']
    have h3 := H.inv_mem (QuotientGroup.eq.mp h2)
    exact ⟨q.out⁻¹ * k * q.out, by simpa [mul_assoc] using h3, by
      simp [MulAut.conj_apply, mul_assoc]⟩
  · rintro ⟨h, hh, rfl⟩
    have e : (MulAut.conj q.out).toMonoidHom h * q.out = q.out * h := by
      simp [MulAut.conj_apply, mul_assoc]
    rw [e]
    conv_rhs => rw [← QuotientGroup.out_eq' q]
    refine QuotientGroup.eq.mpr ?_
    rw [mul_inv_rev, mul_assoc, inv_mul_cancel, mul_one]
    exact H.inv_mem hh

/-- A subgroup fixes the coset `q` iff it lies in `q H q⁻¹`. -/
theorem forall_smul_eq_self_iff_le_map_conj_out (q : G ⧸ H) (K : Subgroup G) :
    (∀ k ∈ (K : Set G), k • q = q) ↔ K ≤ H.map (MulAut.conj q.out).toMonoidHom :=
  ⟨fun h k hk => (smul_eq_self_iff_mem_map_conj_out q k).mp (h k hk),
    fun h k hk => (smul_eq_self_iff_mem_map_conj_out q k).mpr (h hk)⟩

theorem out_mk_one_mem (H : Subgroup G) : (QuotientGroup.mk 1 : G ⧸ H).out ∈ H := by
  obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul (s := H) (1 : G)
  rw [hh, one_mul]
  exact h.2

/-- For finite `G`, the coset `q` is fixed by `H` iff `q.out` normalizes `H`. -/
theorem forall_smul_eq_self_iff_out_mem_normalizer [Finite G] (H : Subgroup G) (q : G ⧸ H) :
    (∀ h ∈ (H : Set G), h • q = q) ↔ q.out ∈ Subgroup.normalizer (H : Set G) := by
  rw [forall_smul_eq_self_iff_le_map_conj_out, Subgroup.le_conjugateBy_iff_mem_normalizer]

/-- Translating an `H`-fixed point by coset representatives is equivariant. -/
theorem out_smul_smul_eq_smul_out_smul {X : Type*} [MulAction G X] {H : Subgroup G} {x : X}
    (hx : ∀ h ∈ H, h • x = x) (g : G) (q : G ⧸ H) : (g • q).out • x = g • q.out • x := by
  have e : ((g * q.out : G) : G ⧸ H) = (((g • q).out : G) : G ⧸ H) := by
    rw [QuotientGroup.out_eq']
    conv_rhs => rw [← QuotientGroup.out_eq' q]
    rfl
  have hm := QuotientGroup.eq.mp e
  calc (g • q).out • x = (g * q.out) • ((g * q.out)⁻¹ * (g • q).out) • x := by
        rw [smul_smul, mul_inv_cancel_left]
    _ = g • q.out • x := by rw [hx _ hm, mul_smul]

end QuotientGroup
