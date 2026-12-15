/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.A4

/-!
# Element orders in `PGL₂(q)` and `PSL₂(q)`

Every element `g` of `PGL₂(F)`, `F` a finite field of characteristic `p` with `q` elements, has
`orderOf g ∣ p`, `orderOf g ∣ q - 1` or `orderOf g ∣ q + 1`:

* `g` fixes a point `x` of `P¹(F)` (else it lies in a conjugate of the nonsplit torus, of order
  `q + 1`, `PGLTwo.fixes_or_mem_conj_nsTorus`, `PGLTwo.card_nsTorus`);
* conjugating `x` to `∞`, `g` becomes an affine map `z ↦ a z + b`: a translation (order `∣ p`,
  `PGLTwo.aff_one_pow_ringChar`) or an element with a second fixed point, so `g` lies in the
  two-point stabilizer, a conjugate of the split torus of order `q - 1`.

The same holds in `PSL₂(F)` (injective `h826_pslToPGL`) and in any group isomorphic to
`PGL₂(p^j)` or `PSL₂(p^j)` (with `q = p^j`); this is the form used in Lemma B,
where the Dickson case `X̃ ≅ PSL₂(p^j)` / `PGL₂(p^j)` is given by an abstract isomorphism.
-/

open Matrix MulAction OnePoint
open CFSG.Glauberman.Dickson
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PGLTwo


section Field

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

private lemma orderOf_dvd_of_mem_map_conj {S : Subgroup PGL(2, F)} {g y : PGL(2, F)}
    (hg : g ∈ S.map (MulAut.conj y).toMonoidHom) : orderOf g ∣ Nat.card S := by
  have h := Subgroup.orderOf_dvd_natCard _ hg
  rwa [Subgroup.card_map_of_injective (MulAut.conj y).injective] at h

/-- **Element orders in `PGL₂(q)`**: `orderOf g` divides `p`, `q - 1` or `q + 1`. -/
theorem orderOf_dvd_PGL (g : PGL(2, F)) :
    orderOf g ∣ ringChar F ∨ orderOf g ∣ Fintype.card F - 1 ∨
      orderOf g ∣ Fintype.card F + 1 := by
  rcases fixes_or_mem_conj_nsTorus g with ⟨x, hx⟩ | ⟨y, hy⟩
  · obtain ⟨h, hh⟩ := exists_smul_infty x
    have hb : h⁻¹ * g * h ∈ borel F := by
      rw [mem_borel_iff', mul_smul, mul_smul, hh, hx, ← hh, inv_smul_smul]
    rcases mem_unipotent_or_exists_fixed hb with hu | ⟨c, hc⟩
    · left
      obtain ⟨b, hbg⟩ := mem_unipotent_iff.mp hu
      apply orderOf_dvd_of_pow_eq_one
      have h1 : (h⁻¹ * g * h) ^ ringChar F = 1 := by rw [← hbg]; exact aff_one_pow_ringChar b
      have h2 : h⁻¹ * g * h = h⁻¹ * g * h⁻¹⁻¹ := by rw [inv_inv]
      rw [h2, conj_pow] at h1
      have := congrArg (fun z => h * z * h⁻¹) h1
      simpa [mul_assoc] using this
    · right; left
      have hne : x ≠ h • (c : OnePoint F) := by
        rw [← hh]
        intro he
        exact OnePoint.infty_ne_coe c (smul_left_cancel h he)
      obtain ⟨k, hk⟩ := exists_stab_inf_stab hne
      have hgc : g • (h • (c : OnePoint F)) = h • (c : OnePoint F) := by
        have := congrArg (fun z => h • z) hc
        simp only [mul_smul, smul_inv_smul] at this
        exact this
      have hmem : g ∈ stabilizer PGL(2, F) x ⊓ stabilizer PGL(2, F) (h • (c : OnePoint F)) :=
        ⟨hx, hgc⟩
      rw [hk] at hmem
      have := orderOf_dvd_of_mem_map_conj hmem
      rwa [card_splitTorus] at this
  · right; right
    have := orderOf_dvd_of_mem_map_conj hy
    rwa [card_nsTorus] at this

/-- **Element orders in `PSL₂(q)`**: `orderOf g` divides `p`, `q - 1` or `q + 1`. -/
theorem orderOf_dvd_PSL (g : PSL(2, F)) :
    orderOf g ∣ ringChar F ∨ orderOf g ∣ Fintype.card F - 1 ∨
      orderOf g ∣ Fintype.card F + 1 := by
  rw [← orderOf_injective (h826_pslToPGL (K := F)) h826_pslToPGL_injective g]
  exact orderOf_dvd_PGL _

end Field

/-! ### `q = p^j` and abstract isomorphisms -/

section Galois

variable {p j : ℕ} [Fact p.Prime]

private lemma galois_card (hj : j ≠ 0) [Fintype (GaloisField p j)] :
    Fintype.card (GaloisField p j) = p ^ j := by
  rw [← Nat.card_eq_fintype_card, GaloisField.card p j hj]

/-- Element orders in `PGL₂(p^j)`. -/
theorem orderOf_dvd_PGL_galois (hj : j ≠ 0) (g : PGL(2, GaloisField p j)) :
    orderOf g ∣ p ∨ orderOf g ∣ p ^ j - 1 ∨ orderOf g ∣ p ^ j + 1 := by
  classical
  let : Fintype (GaloisField p j) := Fintype.ofFinite _
  have h := orderOf_dvd_PGL g
  rwa [galois_card hj, ringChar.eq (GaloisField p j) p] at h

/-- Element orders in `PSL₂(p^j)`. -/
theorem orderOf_dvd_PSL_galois (hj : j ≠ 0) (g : PSL(2, GaloisField p j)) :
    orderOf g ∣ p ∨ orderOf g ∣ p ^ j - 1 ∨ orderOf g ∣ p ^ j + 1 := by
  classical
  let : Fintype (GaloisField p j) := Fintype.ofFinite _
  have h := orderOf_dvd_PSL g
  rwa [galois_card hj, ringChar.eq (GaloisField p j) p] at h

/-- Element orders in a group `H ≅ PGL₂(p^j)`. -/
theorem orderOf_dvd_of_mulEquiv_PGL {H : Type*} [Group H] (hj : j ≠ 0)
    (e : H ≃* PGL(2, GaloisField p j)) (h : H) :
    orderOf h ∣ p ∨ orderOf h ∣ p ^ j - 1 ∨ orderOf h ∣ p ^ j + 1 := by
  rw [← orderOf_injective e.toMonoidHom e.injective h]
  exact orderOf_dvd_PGL_galois hj _

/-- Element orders in a group `H ≅ PSL₂(p^j)`. -/
theorem orderOf_dvd_of_mulEquiv_PSL {H : Type*} [Group H] (hj : j ≠ 0)
    (e : H ≃* PSL(2, GaloisField p j)) (h : H) :
    orderOf h ∣ p ∨ orderOf h ∣ p ^ j - 1 ∨ orderOf h ∣ p ^ j + 1 := by
  rw [← orderOf_injective e.toMonoidHom e.injective h]
  exact orderOf_dvd_PSL_galois hj _

/-- The form of `PGLTwo.dickson_conj`'s last alternative: elements of a subgroup isomorphic to
`PSL₂(p^j)` or `PGL₂(p^j)` (`j ≥ 1`) have order dividing `p`, `p^j - 1` or `p^j + 1`. -/
theorem orderOf_dvd_of_dickson {H : Type*} [Group H] (hj : 1 ≤ j)
    (hH : Nonempty (H ≃* PSL(2, GaloisField p j)) ∨
      Nonempty (H ≃* Matrix.ProjGenLinGroup (Fin 2) (GaloisField p j))) (h : H) :
    orderOf h ∣ p ∨ orderOf h ∣ p ^ j - 1 ∨ orderOf h ∣ p ^ j + 1 := by
  rcases hH with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · exact orderOf_dvd_of_mulEquiv_PSL (by omega) e h
  · exact orderOf_dvd_of_mulEquiv_PGL (by omega) e h

end Galois

end PGLTwo
