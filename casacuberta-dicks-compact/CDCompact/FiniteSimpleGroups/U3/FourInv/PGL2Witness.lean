/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.A4
import CDCompact.FiniteSimpleGroups.WitnessFree.Simple

/-!
# `PGL₂(q)`, `q` odd, has no witness-free simple quotient

Let `F` be a finite field of odd characteristic with `|F| ≥ 4` (so `|F| ≥ 5`), and
`L = PGLTwo.pslRange F` the image of `PSL₂(F)`, of index `2` and simple. Witness in `PGL₂(F)`
(classes of):

* `c = [[1, 1], [-1, 1]]`, `c⁴ = -4 · 1`, so `c⁴ = 1` in `PGL₂`, and `c² ≠ 1`;
* `t = diag(1, -1)`, `t² = 1`, `t c t c = 2 · 1`, so `t c t⁻¹ = c⁻¹`;
* `r = [[0, -1], [1, -1]]`, `r³ = 1`, `r ≠ 1`.

`c² = c · c` and `r = (r²)²` are squares, hence lie in `L` (index `2`); `L` simple gives
`L ≤ ⟨⟨c²⟩⟩ ⊓ ⟨⟨r⟩⟩`, so `KillsWitnessFree L` (`killsWitnessFree_of_witness`), and
`noWitnessFreeQuotient_of_killsWitnessFree` with any
`g ∉ L` finishes.

* `PGL2_noWitnessFreeQuotient`: `∀ N ⊴ PGL₂(F), ¬ IsWitnessFreeSimple (PGL₂(F) ⧸ N)`;
* `noWitnessFreeQuotient_of_PGL2_mulEquiv`, `noWitnessFreeQuotient_range_of_PGL2`: the same for a
  group isomorphic
  to `PGL₂(F)` and for the range of an injective homomorphism out of `PGL₂(F)`.
-/

open Matrix
open CFSG.Glauberman.Dickson
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.U3FourInv

open PGLTwo

/-! ### The witness -/

section Witness

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

private lemma mk_eq_one_of_val {A : GL (Fin 2) F} (a : F) (h : (A : Matrix (Fin 2) (Fin 2) F) =
    Matrix.scalar (Fin 2) a) : PGLTwo.mk A = 1 :=
  Matrix.ProjGenLinGroup.mk_eq_one.mpr
    (Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar.mpr ⟨a, h.symm⟩)

private lemma mk_ne_one_of_val {A : GL (Fin 2) F} (h : (A : Matrix (Fin 2) (Fin 2) F) 0 1 ≠ 0) :
    PGLTwo.mk A ≠ 1 := by
  intro h1
  obtain ⟨a, ha⟩ := Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar.mp
    (Matrix.ProjGenLinGroup.mk_eq_one.mp h1)
  apply h
  rw [← ha]
  simp

variable (h2 : (2 : F) ≠ 0)
include h2

/-- `[[1, 1], [-1, 1]]` (determinant `2`). -/
private def cGL : GL (Fin 2) F :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![1, 1; -1, 1] (by
    rw [det_fin_two_of]; ring_nf; exact h2)

omit h2 in
/-- `diag(1, -1)`. -/
private def tGL : GL (Fin 2) F :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![1, 0; 0, -1] (by
    rw [det_fin_two_of]; norm_num)

omit h2 in
/-- `[[0, -1], [1, -1]]` (determinant `1`). -/
private def rGL : GL (Fin 2) F :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![0, -1; 1, -1] (by
    rw [det_fin_two_of]; norm_num)

private lemma c_pow_four : PGLTwo.mk (cGL h2) ^ 4 = 1 := by
  rw [← map_pow]
  apply mk_eq_one_of_val (-4)
  rw [Units.val_pow_eq_pow_val]
  simp only [cGL, Matrix.GeneralLinearGroup.val_mkOfDetNeZero]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num

private lemma c_sq_ne_one : PGLTwo.mk (cGL h2) ^ 2 ≠ 1 := by
  rw [← map_pow]
  apply mk_ne_one_of_val
  rw [Units.val_pow_eq_pow_val]
  simp only [cGL, Matrix.GeneralLinearGroup.val_mkOfDetNeZero]
  simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two]
  rwa [one_add_one_eq_two]

omit h2 in
private lemma t_sq : PGLTwo.mk (tGL (F := F)) ^ 2 = 1 := by
  rw [← map_pow]
  apply mk_eq_one_of_val 1
  rw [Units.val_pow_eq_pow_val]
  simp only [tGL, Matrix.GeneralLinearGroup.val_mkOfDetNeZero]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two]

private lemma tctc : PGLTwo.mk (tGL (F := F)) * PGLTwo.mk (cGL h2) * PGLTwo.mk tGL *
    PGLTwo.mk (cGL h2) = 1 := by
  simp only [← map_mul]
  apply mk_eq_one_of_val 2
  simp only [Units.val_mul, tGL, cGL, Matrix.GeneralLinearGroup.val_mkOfDetNeZero]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num

private lemma t_conj_c : PGLTwo.mk (tGL (F := F)) * PGLTwo.mk (cGL h2) *
    (PGLTwo.mk (tGL (F := F)))⁻¹ = (PGLTwo.mk (cGL h2))⁻¹ := by
  have ht : (PGLTwo.mk (tGL (F := F)))⁻¹ = PGLTwo.mk tGL :=
    inv_eq_of_mul_eq_one_right (by rw [← sq]; exact t_sq)
  rw [ht]
  exact eq_inv_of_mul_eq_one_left (tctc h2)

omit h2 in
private lemma r_cube : PGLTwo.mk (rGL (F := F)) ^ 3 = 1 := by
  rw [← map_pow]
  apply mk_eq_one_of_val 1
  rw [Units.val_pow_eq_pow_val]
  simp only [rGL, Matrix.GeneralLinearGroup.val_mkOfDetNeZero]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two]

omit h2 in
private lemma r_ne_one : PGLTwo.mk (rGL (F := F)) ≠ 1 := by
  apply mk_ne_one_of_val
  simp [rGL]

end Witness

/-! ### Simplicity of `L` and the main theorem -/

section Main

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

/-- `L = ι(PSL₂(F))` is simple for `|F| ≥ 4`. -/
theorem isSimpleGroup_pslRange (hq : 4 ≤ Fintype.card F) : IsSimpleGroup (pslRange F) := by
  have : IsSimpleGroup PSL(2, F) :=
    Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard
      (by rw [Nat.card_eq_fintype_card]; exact hq)
  exact (MonoidHom.ofInjective (h826_pslToPGL_injective (K := F))).symm.isSimpleGroup

/-- In a simple subgroup `H`, every nontrivial `x ∈ H` normally generates a subgroup containing
`H`. -/
theorem le_normalClosure_of_isSimpleGroup {G : Type*} [Group G] {H : Subgroup G}
    [IsSimpleGroup H] {x : G} (hx : x ∈ H) (hx1 : x ≠ 1) :
    H ≤ Subgroup.normalClosure {x} := by
  have hN : ((Subgroup.normalClosure {x}).subgroupOf H).Normal :=
    (Subgroup.normalClosure_normal).subgroupOf H
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal ((Subgroup.normalClosure {x}).subgroupOf H) with h | h
  · exfalso
    have hmem : (⟨x, hx⟩ : H) ∈ (Subgroup.normalClosure {x}).subgroupOf H :=
      Subgroup.mem_subgroupOf.mpr (Subgroup.subset_normalClosure rfl)
    rw [h, Subgroup.mem_bot] at hmem
    exact hx1 (congrArg Subtype.val hmem)
  · exact Subgroup.subgroupOf_eq_top.mp h

/-- **`L = ι(PSL₂(F))` is killed by every surjection onto a witness-free simple group** (`q` odd,
`q ≥ 4`). -/
theorem killsWitnessFree_pslRange (h2 : ringChar F ≠ 2) (hq : 4 ≤ Fintype.card F) :
    KillsWitnessFree (pslRange F) := by
  have h2F : (2 : F) ≠ 0 := Ring.two_ne_zero h2
  have := isSimpleGroup_pslRange hq
  have hidx := index_pslRange h2
  set c := PGLTwo.mk (cGL h2F)
  set t := PGLTwo.mk (tGL (F := F))
  set r := PGLTwo.mk (rGL (F := F))
  have hc2 : c ^ 2 ∈ pslRange F := by
    rw [sq]; exact Subgroup.mul_self_mem_of_index_two hidx c
  have hr : r ∈ pslRange F := by
    have h4 : (r ^ 2) * (r ^ 2) = r := by
      rw [← pow_add, show 2 + 2 = 3 + 1 by rfl, pow_succ, r_cube, one_mul]
    rw [← h4]
    exact Subgroup.mul_self_mem_of_index_two hidx _
  exact killsWitnessFree_of_witness (pslRange F) c t r (c_pow_four h2F) t_sq (t_conj_c h2F) r_cube
    (le_normalClosure_of_isSimpleGroup hc2 (c_sq_ne_one h2F))
    (le_normalClosure_of_isSimpleGroup hr r_ne_one)

/-- **`PGL₂(F)`, `F` finite of odd characteristic with `|F| ≥ 4` (so `|F| ≥ 5`), has no quotient
that is witness-free simple.** -/
theorem PGL2_noWitnessFreeQuotient (h2 : ringChar F ≠ 2) (hq : 4 ≤ Fintype.card F) :
    ∀ (N : Subgroup PGL(2, F)) [N.Normal], ¬ IsWitnessFreeSimple (PGL(2, F) ⧸ N) := by
  have hidx := index_pslRange (F := F) h2
  obtain ⟨g, hg⟩ : ∃ g, g ∉ pslRange F := by
    by_contra h
    push Not at h
    have : pslRange F = ⊤ := eq_top_iff.mpr fun x _ => h x
    rw [this, Subgroup.index_top] at hidx
    exact absurd hidx (by norm_num)
  apply noWitnessFreeQuotient_of_killsWitnessFree (pslRange F) g _ _
    (killsWitnessFree_pslRange h2 hq)
  · rw [eq_top_iff]
    intro x _
    by_cases hx : x ∈ pslRange F
    · exact Subgroup.mem_sup_left hx
    · have hxg : x * g⁻¹ ∈ pslRange F :=
        (Subgroup.mul_mem_iff_of_index_two hidx).mpr
          (iff_of_false hx (fun h => hg (by simpa using Subgroup.inv_mem _ h)))
      rw [show x = x * g⁻¹ * g by group]
      exact Subgroup.mul_mem _ (Subgroup.mem_sup_left hxg)
        (Subgroup.mem_sup_right (Subgroup.subset_closure rfl))
  · rw [sq]; exact Subgroup.mul_self_mem_of_index_two hidx g

/-- A group isomorphic to `PGL₂(F)` (`q` odd, `q ≥ 4`) has no witness-free simple quotient. -/
theorem noWitnessFreeQuotient_of_PGL2_mulEquiv {K : Type} [Group K] (h2 : ringChar F ≠ 2)
    (hq : 4 ≤ Fintype.card F) (e : PGL(2, F) ≃* K) :
    ∀ (N : Subgroup K) [N.Normal], ¬ IsWitnessFreeSimple (K ⧸ N) :=
  noWitnessFreeQuotient_of_mulEquiv e (PGL2_noWitnessFreeQuotient h2 hq)

/-- The range of an injective homomorphism out of `PGL₂(F)` (`q` odd, `q ≥ 4`) has no witness-free
simple quotient. -/
theorem noWitnessFreeQuotient_range_of_PGL2 {G : Type} [Group G] (h2 : ringChar F ≠ 2)
    (hq : 4 ≤ Fintype.card F) (ψ : PGL(2, F) →* G) (hψ : Function.Injective ψ) :
    ∀ (N : Subgroup ψ.range) [N.Normal], ¬ IsWitnessFreeSimple (ψ.range ⧸ N) :=
  noWitnessFreeQuotient_of_PGL2_mulEquiv h2 hq (MonoidHom.ofInjective hψ)

end Main

end CDCompact.U3FourInv
