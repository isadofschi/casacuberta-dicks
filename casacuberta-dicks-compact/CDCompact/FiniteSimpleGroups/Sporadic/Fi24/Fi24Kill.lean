/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi24.Fi24Blocks
import CDCompact.FiniteSimpleGroups.WitnessFree.AbelianLayer
import CDCompact.FiniteSimpleGroups.WitnessFree.Simple

/-!
# Fi₂₄′: the even block groups have no witness-free simple quotient

`E1 = (S6 × S3 × S2 × S3)⁺`, `E2 = (S4 × S8)⁺`, `E3 = (S6 × S3)⁺`, `E4 = (S8 × S3 × S2)⁺`
(`Fi24Blocks.lean`). Each `E j` contains the alternating group `A` (`A6` or `A8`) of its big
factor, embedded by `ι j` (other coordinates `1`), and the map
`f j : E j → ℤˣ × (small factors)` (sign of the big coordinate, the small coordinates) has
kernel `ι j (A)` and solvable target (`S2, S3, S4` are solvable).

* `killsWitnessFree_range_A6`, `killsWitnessFree_range_A8`: the image of `A6`, `A8` is killed
  (`killsWitnessFree_range_alternating` with the witness `c = (0 1 2 3)(4 5)`, `t = (0 3)(1 2)`,
  `r = (0 1 2)`);
* with `killsWitnessFree_top_of_solvable`: `noWitnessFreeQuotient_E1` … `noWitnessFreeQuotient_E4`.
-/

namespace CDCompact.Fi24

open Equiv

/-! ### Witnesses in `A6` and `A8` -/

/-- `c = (0 1 2 3)(4 5)`, `t = (0 3)(1 2)`, `r = (0 1 2)` in `A6`. -/
theorem killsWitnessFree_range_A6 {K : Type} [Group K] (ι : alternatingGroup (Fin 6) →* K) :
    KillsWitnessFree ι.range :=
  killsWitnessFree_range_alternating (by norm_num) ι (swap 0 1 * swap 1 2 * swap 2 3 * swap 4 5)
    (swap 0 3 * swap 1 2) (swap 0 1 * swap 1 2)
    (by simp [Perm.mem_alternatingGroup, Perm.sign_mul])
    (by simp [Perm.mem_alternatingGroup, Perm.sign_mul])
    (by simp [Perm.mem_alternatingGroup, Perm.sign_mul])
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

/-- `c = (0 1 2 3)(4 5)`, `t = (0 3)(1 2)`, `r = (0 1 2)` in `A8`. -/
theorem killsWitnessFree_range_A8 {K : Type} [Group K] (ι : alternatingGroup (Fin 8) →* K) :
    KillsWitnessFree ι.range :=
  killsWitnessFree_range_alternating (by norm_num) ι (swap 0 1 * swap 1 2 * swap 2 3 * swap 4 5)
    (swap 0 3 * swap 1 2) (swap 0 1 * swap 1 2)
    (by simp [Perm.mem_alternatingGroup, Perm.sign_mul])
    (by simp [Perm.mem_alternatingGroup, Perm.sign_mul])
    (by simp [Perm.mem_alternatingGroup, Perm.sign_mul])
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

instance : Group.IsSolvable (Perm (Fin 2)) := Perm.isSolvable (by simp)
instance : Group.IsSolvable (Perm (Fin 3)) := Perm.isSolvable (by simp)
instance : Group.IsSolvable (Perm (Fin 4)) := Perm.isSolvable (by simp)

/-! ### `E1 = (S6 × S3 × S2 × S3)⁺` -/

/-- `A6 → E1`, `a ↦ (a, 1, 1, 1)`. -/
def ι1 : alternatingGroup (Fin 6) →* E1 :=
  ((MonoidHom.inl _ _).comp (alternatingGroup (Fin 6)).subtype).codRestrict E1 fun a => by
    simpa [sign1] using Perm.mem_alternatingGroup.1 a.2

/-- `E1 → ℤˣ × S3 × S2 × S3`, `x ↦ (sign x₁, x₂, x₃, x₄)`. -/
def f1 : E1 →* ℤˣ × (Perm (Fin 3) × Perm (Fin 2) × Perm (Fin 3)) :=
  ((Perm.sign.comp (MonoidHom.fst _ _)).prod (MonoidHom.snd _ _)).comp E1.subtype

theorem ker_f1_le : f1.ker ≤ ι1.range := by
  rintro ⟨⟨a, b⟩, hx⟩ h
  simp only [MonoidHom.mem_ker, f1, MonoidHom.comp_apply, MonoidHom.prod_apply,
    Subgroup.coe_subtype, MonoidHom.coe_fst, MonoidHom.coe_snd, Prod.mk_eq_one] at h
  exact ⟨⟨a, Perm.mem_alternatingGroup.2 h.1⟩, Subtype.ext (Prod.ext rfl h.2.symm)⟩

theorem noWitnessFreeQuotient_E1 :
    ∀ (N : Subgroup E1) [N.Normal], ¬ IsWitnessFreeSimple (E1 ⧸ N) :=
  noWitnessFreeQuotient_of_killsWitnessFree_top (killsWitnessFree_top_of_solvable f1
    ((killsWitnessFree_range_A6 ι1).mono ker_f1_le))

/-! ### `E2 = (S4 × S8)⁺` -/

/-- `A8 → E2`, `a ↦ (1, a)`. -/
def ι2 : alternatingGroup (Fin 8) →* E2 :=
  ((MonoidHom.inr _ _).comp (alternatingGroup (Fin 8)).subtype).codRestrict E2 fun a => by
    simpa [sign2] using Perm.mem_alternatingGroup.1 a.2

/-- `E2 → S4 × ℤˣ`, `x ↦ (x₁, sign x₂)`. -/
def f2 : E2 →* Perm (Fin 4) × ℤˣ :=
  ((MonoidHom.fst _ _).prod (Perm.sign.comp (MonoidHom.snd _ _))).comp E2.subtype

theorem ker_f2_le : f2.ker ≤ ι2.range := by
  rintro ⟨⟨a, b⟩, hx⟩ h
  simp only [MonoidHom.mem_ker, f2, MonoidHom.comp_apply, MonoidHom.prod_apply,
    Subgroup.coe_subtype, MonoidHom.coe_fst, MonoidHom.coe_snd, Prod.mk_eq_one] at h
  exact ⟨⟨b, Perm.mem_alternatingGroup.2 h.2⟩, Subtype.ext (Prod.ext h.1.symm rfl)⟩

theorem noWitnessFreeQuotient_E2 :
    ∀ (N : Subgroup E2) [N.Normal], ¬ IsWitnessFreeSimple (E2 ⧸ N) :=
  noWitnessFreeQuotient_of_killsWitnessFree_top (killsWitnessFree_top_of_solvable f2
    ((killsWitnessFree_range_A8 ι2).mono ker_f2_le))

/-! ### `E3 = (S6 × S3)⁺` -/

/-- `A6 → E3`, `a ↦ (a, 1)`. -/
def ι3 : alternatingGroup (Fin 6) →* E3 :=
  ((MonoidHom.inl _ _).comp (alternatingGroup (Fin 6)).subtype).codRestrict E3 fun a => by
    simpa [sign3] using Perm.mem_alternatingGroup.1 a.2

/-- `E3 → ℤˣ × S3`, `x ↦ (sign x₁, x₂)`. -/
def f3 : E3 →* ℤˣ × Perm (Fin 3) :=
  ((Perm.sign.comp (MonoidHom.fst _ _)).prod (MonoidHom.snd _ _)).comp E3.subtype

theorem ker_f3_le : f3.ker ≤ ι3.range := by
  rintro ⟨⟨a, b⟩, hx⟩ h
  simp only [MonoidHom.mem_ker, f3, MonoidHom.comp_apply, MonoidHom.prod_apply,
    Subgroup.coe_subtype, MonoidHom.coe_fst, MonoidHom.coe_snd, Prod.mk_eq_one] at h
  exact ⟨⟨a, Perm.mem_alternatingGroup.2 h.1⟩, Subtype.ext (Prod.ext rfl h.2.symm)⟩

theorem noWitnessFreeQuotient_E3 :
    ∀ (N : Subgroup E3) [N.Normal], ¬ IsWitnessFreeSimple (E3 ⧸ N) :=
  noWitnessFreeQuotient_of_killsWitnessFree_top (killsWitnessFree_top_of_solvable f3
    ((killsWitnessFree_range_A6 ι3).mono ker_f3_le))

/-! ### `E4 = (S8 × S3 × S2)⁺` -/

/-- `A8 → E4`, `a ↦ (a, 1, 1)`. -/
def ι4 : alternatingGroup (Fin 8) →* E4 :=
  ((MonoidHom.inl _ _).comp (alternatingGroup (Fin 8)).subtype).codRestrict E4 fun a => by
    simpa [sign4] using Perm.mem_alternatingGroup.1 a.2

/-- `E4 → ℤˣ × S3 × S2`, `x ↦ (sign x₁, x₂, x₃)`. -/
def f4 : E4 →* ℤˣ × (Perm (Fin 3) × Perm (Fin 2)) :=
  ((Perm.sign.comp (MonoidHom.fst _ _)).prod (MonoidHom.snd _ _)).comp E4.subtype

theorem ker_f4_le : f4.ker ≤ ι4.range := by
  rintro ⟨⟨a, b⟩, hx⟩ h
  simp only [MonoidHom.mem_ker, f4, MonoidHom.comp_apply, MonoidHom.prod_apply,
    Subgroup.coe_subtype, MonoidHom.coe_fst, MonoidHom.coe_snd, Prod.mk_eq_one] at h
  exact ⟨⟨a, Perm.mem_alternatingGroup.2 h.1⟩, Subtype.ext (Prod.ext rfl h.2.symm)⟩

theorem noWitnessFreeQuotient_E4 :
    ∀ (N : Subgroup E4) [N.Normal], ¬ IsWitnessFreeSimple (E4 ⧸ N) :=
  noWitnessFreeQuotient_of_killsWitnessFree_top (killsWitnessFree_top_of_solvable f4
    ((killsWitnessFree_range_A8 ι4).mono ker_f4_le))

end CDCompact.Fi24
