/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.M.MPaths
import CDCompact.FiniteSimpleGroups.Sporadic.Fi24.Fi24Kill
import CDCompact.FiniteSimpleGroups.WitnessFree.KillTools

/-!
# The Monster: the block groups have no witness-free simple quotient

`P1 = S4 × S4 × S4` is solvable. `P2 = S4 × S3 × S6`, `P3 = S3 × S4 × S6`,
`P4 = S2 × S2 × S3 × S6` contain `A6` in their last (`S6`) factor (`ι j`), and
`f j : P j → (small factors) × ℤˣ` (the small coordinates, sign of the `S6` coordinate) has kernel
inside `ι j (A6)` and solvable target. The generic tools (`killsWitnessFree_top_of_solvable`,
`noWitnessFreeQuotient_of_killsWitnessFree_top`, the `A6` witness `Fi24.killsWitnessFree_range_A6`, solvability of
`S2, S3, S4`) are those of `Fi24Kill`, as in `B/BKill`.
-/

namespace CDCompact.MonsterM

open Equiv

theorem noWitnessFreeQuotient_P1 : ∀ (N : Subgroup P1) [N.Normal], ¬ IsWitnessFreeSimple (P1 ⧸ N) :=
  noWitnessFreeQuotient_of_killsWitnessFree_top
    (killsWitnessFree_top_of_solvable (MonoidHom.id P1) (killsWitnessFree_bot.mono fun x hx => by simpa using hx))

/-! ### `P2 = S4 × S3 × S6` -/

/-- `A6 → P2`, `a ↦ (1, 1, a)`. -/
def ι2 : alternatingGroup (Fin 6) →* P2 :=
  (MonoidHom.inr _ _).comp ((MonoidHom.inr _ _).comp (alternatingGroup (Fin 6)).subtype)

/-- `P2 → S4 × S3 × ℤˣ`, `x ↦ (x₁, x₂, sign x₃)`. -/
def f2 : P2 →* Perm (Fin 4) × Perm (Fin 3) × ℤˣ :=
  (MonoidHom.fst _ _).prod (((MonoidHom.fst _ _).comp (MonoidHom.snd _ _)).prod
    (Perm.sign.comp ((MonoidHom.snd _ _).comp (MonoidHom.snd _ _))))

theorem ker_f2_le : f2.ker ≤ ι2.range := by
  rintro ⟨a, b, c⟩ h
  simp only [MonoidHom.mem_ker, f2, MonoidHom.prod_apply, MonoidHom.comp_apply,
    MonoidHom.coe_fst, MonoidHom.coe_snd, Prod.mk_eq_one] at h
  obtain ⟨rfl, rfl, hc⟩ := h
  exact ⟨⟨c, Perm.mem_alternatingGroup.2 hc⟩, rfl⟩

theorem noWitnessFreeQuotient_P2 : ∀ (N : Subgroup P2) [N.Normal], ¬ IsWitnessFreeSimple (P2 ⧸ N) :=
  noWitnessFreeQuotient_of_killsWitnessFree_top
    (killsWitnessFree_top_of_solvable f2 ((Fi24.killsWitnessFree_range_A6 ι2).mono ker_f2_le))

/-! ### `P3 = S3 × S4 × S6` -/

/-- `A6 → P3`, `a ↦ (1, 1, a)`. -/
def ι3 : alternatingGroup (Fin 6) →* P3 :=
  (MonoidHom.inr _ _).comp ((MonoidHom.inr _ _).comp (alternatingGroup (Fin 6)).subtype)

/-- `P3 → S3 × S4 × ℤˣ`, `x ↦ (x₁, x₂, sign x₃)`. -/
def f3 : P3 →* Perm (Fin 3) × Perm (Fin 4) × ℤˣ :=
  (MonoidHom.fst _ _).prod (((MonoidHom.fst _ _).comp (MonoidHom.snd _ _)).prod
    (Perm.sign.comp ((MonoidHom.snd _ _).comp (MonoidHom.snd _ _))))

theorem ker_f3_le : f3.ker ≤ ι3.range := by
  rintro ⟨a, b, c⟩ h
  simp only [MonoidHom.mem_ker, f3, MonoidHom.prod_apply, MonoidHom.comp_apply,
    MonoidHom.coe_fst, MonoidHom.coe_snd, Prod.mk_eq_one] at h
  obtain ⟨rfl, rfl, hc⟩ := h
  exact ⟨⟨c, Perm.mem_alternatingGroup.2 hc⟩, rfl⟩

theorem noWitnessFreeQuotient_P3 : ∀ (N : Subgroup P3) [N.Normal], ¬ IsWitnessFreeSimple (P3 ⧸ N) :=
  noWitnessFreeQuotient_of_killsWitnessFree_top
    (killsWitnessFree_top_of_solvable f3 ((Fi24.killsWitnessFree_range_A6 ι3).mono ker_f3_le))

/-! ### `P4 = S2 × S2 × S3 × S6` -/

/-- `A6 → P4`, `a ↦ (1, 1, 1, a)`. -/
def ι4 : alternatingGroup (Fin 6) →* P4 :=
  (MonoidHom.inr _ _).comp ((MonoidHom.inr _ _).comp
    ((MonoidHom.inr _ _).comp (alternatingGroup (Fin 6)).subtype))

/-- `P4 → S2 × S2 × S3 × ℤˣ`, `x ↦ (x₁, x₂, x₃, sign x₄)`. -/
def f4 : P4 →* Perm (Fin 2) × Perm (Fin 2) × Perm (Fin 3) × ℤˣ :=
  (MonoidHom.fst _ _).prod (((MonoidHom.fst _ _).comp (MonoidHom.snd _ _)).prod
    (((MonoidHom.fst _ _).comp ((MonoidHom.snd _ _).comp (MonoidHom.snd _ _))).prod
      (Perm.sign.comp ((MonoidHom.snd _ _).comp ((MonoidHom.snd _ _).comp
        (MonoidHom.snd _ _))))))

theorem ker_f4_le : f4.ker ≤ ι4.range := by
  rintro ⟨a, b, c, d⟩ h
  simp only [MonoidHom.mem_ker, f4, MonoidHom.prod_apply, MonoidHom.comp_apply,
    MonoidHom.coe_fst, MonoidHom.coe_snd, Prod.mk_eq_one] at h
  obtain ⟨rfl, rfl, rfl, hd⟩ := h
  exact ⟨⟨d, Perm.mem_alternatingGroup.2 hd⟩, rfl⟩

theorem noWitnessFreeQuotient_P4 : ∀ (N : Subgroup P4) [N.Normal], ¬ IsWitnessFreeSimple (P4 ⧸ N) :=
  noWitnessFreeQuotient_of_killsWitnessFree_top
    (killsWitnessFree_top_of_solvable f4 ((Fi24.killsWitnessFree_range_A6 ι4).mono ker_f4_le))

end CDCompact.MonsterM
