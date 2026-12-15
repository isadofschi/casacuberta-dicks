/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# The conjugation action of a group on its subgroups

`Subgroup.conjMulAction G` is the action `g • K = g K g⁻¹ = conjugateBy g K` of `G` on `Subgroup G`.
It is a `def` (not an instance, since `Subgroup G` carries other actions); use it with
`attribute [local instance] Subgroup.conjMulAction`. The lemmas in `Subgroup.ConjMulAction`
restate the `conjugateBy` API for `g • K`:

* membership, order and lattice operations (`mem_smul_iff`, `smul_le_smul`, `smul_lt_smul`,
  `smul_eq_top`, `isCoatom_smul`, `card_smul`);
* the stabilizer of `K` is its normalizer (`stabilizer_eq_normalizer`); a subgroup with full
  stabilizer is normal (`normal_of_stabilizer_eq_top`);
* in a finite group, `K ≤ g • K` forces `g • K = K` (`smul_eq_of_le`).

Also: conjugation as an order automorphism of the subgroup lattice (`conjugateByOrderIso`), and for
finite `G`, `H ≤ gHg⁻¹ ↔ g ∈ N(H)` (`le_conjugateBy_iff_mem_normalizer`) and a strictly larger
subgroup is never subconjugate (`not_le_conjugateBy_of_lt`); `[N(K) : K] · |K| = |N(K)|`
(`relIndex_normalizer_mul_card`), and `[N(K) : K]` is a conjugation invariant
(`relIndex_normalizer_conjugateBy`).
-/

open MulAction

variable {G : Type*} [Group G]

namespace Subgroup

/-- Conjugation by `g`, as an order automorphism of the subgroup lattice. -/
def conjugateByOrderIso (g : G) : Subgroup G ≃o Subgroup G where
  toFun K := conjugateBy g K
  invFun K := conjugateBy g⁻¹ K
  left_inv K := conjugateBy_inv_conjugateBy g K
  right_inv K := conjugateBy_conjugateBy_inv g K
  map_rel_iff' := conjugateBy_le_conjugateBy_iff

@[simp] theorem conjugateByOrderIso_apply (g : G) (K : Subgroup G) :
    conjugateByOrderIso g K = conjugateBy g K := rfl

/-- For finite `G`, `H ≤ gHg⁻¹` iff `g` normalizes `H`. -/
theorem le_conjugateBy_iff_mem_normalizer [Finite G] (H : Subgroup G) (g : G) :
    H ≤ conjugateBy g H ↔ g ∈ normalizer (H : Set G) :=
  ⟨fun h => mem_normalizer_of_conjugateBy_eq (conjugateBy_eq_of_le_conjugateBy h),
    fun h => (conjugateBy_eq_of_mem_normalizer h).ge⟩

/-- In a finite group, a strictly larger subgroup is not subconjugate to `H`. -/
theorem not_le_conjugateBy_of_lt [Finite G] {H L : Subgroup G} (hHL : H < L) (g : G) :
    ¬ L ≤ conjugateBy g H := by
  intro hle
  have h1 : Nat.card L ≤ Nat.card (conjugateBy g H) := card_le_of_le hle
  rw [card_conjugateBy] at h1
  exact (card_lt_of_lt hHL).not_ge h1

variable (G) in
/-- The conjugation action `g • K = g K g⁻¹` of `G` on its subgroups. -/
@[reducible] def conjMulAction : MulAction G (Subgroup G) where
  smul g K := conjugateBy g K
  one_smul K := conjugateBy_one K
  mul_smul g h K := conjugateBy_mul g h K

/-- `[N(K) : K] · |K| = |N(K)|`. -/
theorem relIndex_normalizer_mul_card (K : Subgroup G) :
    K.relIndex (normalizer (K : Set G)) * Nat.card K = Nat.card (normalizer (K : Set G)) := by
  have h := relIndex_mul_card (H := K) (K := normalizer (K : Set G))
  rwa [inf_eq_left.mpr le_normalizer] at h

/-- Conjugate subgroups have the same index in their normalizers. -/
theorem relIndex_normalizer_conjugateBy [Finite G] (g : G) (K : Subgroup G) :
    (conjugateBy g K).relIndex (normalizer ((conjugateBy g K : Subgroup G) : Set G)) =
      K.relIndex (normalizer (K : Set G)) := by
  have h1 := relIndex_normalizer_mul_card (conjugateBy g K)
  have e : Nat.card (normalizer ((conjugateBy g K : Subgroup G) : Set G)) =
      Nat.card (normalizer (K : Set G)) := by rw [normalizer_conjugateBy, card_conjugateBy]
  rw [card_conjugateBy, e, ← relIndex_normalizer_mul_card K] at h1
  exact Nat.eq_of_mul_eq_mul_right Nat.card_pos h1

namespace ConjMulAction

attribute [local instance] conjMulAction

theorem smul_def (g : G) (K : Subgroup G) : g • K = K.map (MulAut.conj g).toMonoidHom := rfl

theorem mem_smul_iff {g x : G} {K : Subgroup G} : x ∈ g • K ↔ g⁻¹ * x * g ∈ K := mem_conjugateBy

theorem smul_mem_smul {g x : G} {K : Subgroup G} (hx : x ∈ K) : g * x * g⁻¹ ∈ g • K :=
  conj_mem_conjugateBy hx

theorem smul_le_smul {g : G} {K L : Subgroup G} (h : K ≤ L) : g • K ≤ g • L := conjugateBy_mono h

theorem smul_lt_smul {g : G} {K L : Subgroup G} (h : K < L) : g • K < g • L :=
  conjugateBy_lt_conjugateBy h

theorem smul_top (g : G) : g • (⊤ : Subgroup G) = ⊤ := conjugateBy_top g

theorem smul_eq_top {g : G} {K : Subgroup G} : g • K = ⊤ ↔ K = ⊤ := conjugateBy_eq_top_iff

theorem isCoatom_smul {g : G} {M : Subgroup G} (hM : IsCoatom M) : IsCoatom (g • M) :=
  isCoatom_conjugateBy_iff.mpr hM

theorem smul_eq_self_of_mem {g : G} {K : Subgroup G} (hg : g ∈ normalizer (K : Set G)) :
    g • K = K :=
  conjugateBy_eq_of_mem_normalizer hg

theorem mem_normalizer_of_smul_eq {g : G} {K : Subgroup G} (h : g • K = K) :
    g ∈ normalizer (K : Set G) :=
  mem_normalizer_of_conjugateBy_eq h

/-- The stabilizer of `K` under conjugation is its normalizer. -/
theorem stabilizer_eq_normalizer (K : Subgroup G) : stabilizer G K = normalizer (K : Set G) := by
  ext g
  exact ⟨fun h => mem_normalizer_of_smul_eq h, fun h => smul_eq_self_of_mem h⟩

theorem normal_of_stabilizer_eq_top {K : Subgroup G} (h : stabilizer G K = ⊤) : K.Normal := by
  rw [← normalizer_eq_top_iff, ← stabilizer_eq_normalizer, h]

theorem card_smul (g : G) (K : Subgroup G) : Nat.card ↥(g • K) = Nat.card K := card_conjugateBy g K

theorem smul_eq_of_le [Finite G] {g : G} {K : Subgroup G} (h : K ≤ g • K) : g • K = K :=
  conjugateBy_eq_of_le_conjugateBy h

end ConjMulAction

end Subgroup
