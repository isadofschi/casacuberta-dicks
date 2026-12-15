/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Stability.Injective

/-!
# Elementary matrices and block decompositions

* `TauCeti.map_compRingEquiv_mem_elementarySubgroup`: block matrices of elementary matrices are
  elementary, `E_k(M_n(R)) ↪ E_{k × n}(R)`.
* `TauCeti.map_mem_elementarySubgroup_of_diagonal` (blockwise injective stability): if
  `ψ : R → M_n(S)` is a ring map, `S` has stable range one, `|n| ≥ 2` and
  `diag(β, 1, …, 1) ∈ E_k(R)`, then `ψ(β) ∈ E_n(S)`.
* `TauCeti.map_eq_one_of_diagonal`: if `S` is commutative and `diag(β, 1, …, 1) ∈ E_k(R)`, then
  any ring map `ψ : R → S` sends `β` to `1` (the determinant).
-/

noncomputable section

namespace TauCeti

open Matrix

/-- Block matrices of elementary matrices are elementary: `E_k(M_n(R)) ↪ E_{k × n}(R)`. -/
theorem map_compRingEquiv_mem_elementarySubgroup {k n R : Type*} [Fintype k] [DecidableEq k]
    [Fintype n]
    [DecidableEq n] [Ring R] (g : GL k (Matrix n n R))
    (hg : g ∈ TauCeti.elementarySubgroup k (Matrix n n R)) :
    Units.map (Matrix.compRingEquiv k n R).toMonoidHom g ∈
      TauCeti.elementarySubgroup (k × n) R := by
  suffices h : elementarySubgroup k (Matrix n n R) ≤
      (elementarySubgroup (k × n) R).comap (Units.map (compRingEquiv k n R).toMonoidHom) from
    h hg
  refine elementarySubgroup_le_iff.2 fun i j hij a ↦ ?_
  rw [Subgroup.mem_comap]
  induction a using Matrix.induction_on' with
  | h_zero => rw [transvectionUnit_zero, map_one]; exact one_mem _
  | h_add a b ha hb => rw [transvectionUnit_add, map_mul]; exact mul_mem ha hb
  | h_std_basis p q x =>
    have hne : (i, p) ≠ (j, q) := fun h ↦ hij (congrArg Prod.fst h)
    convert transvectionUnit_mem_elementarySubgroup hne x using 1
    ext : 1
    show compRingEquiv k n R (1 + single i j (single p q x)) = _
    rw [map_add, map_one, compRingEquiv_apply, comp_single_single,
      coe_transvectionUnit_eq_one_add_single]

/-- **Blockwise injective stability.** Let `ψ : R → M_n(S)` be a ring map, `S` of stable range one
and `|n| ≥ 2`. If `diag(β, 1, …, 1) ∈ E_k(R)`, then `ψ(β) ∈ E_n(S)`. -/
theorem map_mem_elementarySubgroup_of_diagonal {R S : Type*} [Ring R] [Ring S]
    {n k : Type*} [Fintype n] [DecidableEq n] [Fintype k] [DecidableEq k]
    (ψ : R →+* Matrix n n S) (hS : HasStableRangeLE S 1) (hn : 2 ≤ Fintype.card n)
    (k₀ : k) (β : Rˣ) (g : GL k R)
    (hg : (g : Matrix k k R) = diagonal (Pi.mulSingle k₀ (β : R)))
    (hgE : g ∈ elementarySubgroup k R) :
    Units.map ψ.toMonoidHom β ∈ elementarySubgroup n S := by
  have h1 : Units.map (ψ.mapMatrix (m := k)).toMonoidHom g ∈
      elementarySubgroup k (Matrix n n S) :=
    ψ.map_elementarySubgroup_le ⟨g, hgE, rfl⟩
  have h2 := map_compRingEquiv_mem_elementarySubgroup _ h1
  set G2 := Units.map (compRingEquiv k n S).toMonoidHom
    (Units.map (ψ.mapMatrix (m := k)).toMonoidHom g) with hG2
  have hG2' : ∀ x y : k × n, (G2 : Matrix (k × n) (k × n) S) x y =
      ψ (diagonal (Pi.mulSingle k₀ (β : R)) x.1 y.1) x.2 y.2 := by
    intro x y
    show compRingEquiv k n S (ψ.mapMatrix (g : Matrix k k R)) x y = _
    rw [hg]; rfl
  let τ : n ⊕ ({x // x ≠ k₀} × n) → k × n :=
    Sum.elim (fun p ↦ (k₀, p)) (fun q ↦ (q.1.1, q.2))
  have hτ : Function.Bijective τ := by
    refine ⟨?_, fun ⟨x, p⟩ ↦ ?_⟩
    · rintro (p | ⟨⟨x, hx⟩, p⟩) (q | ⟨⟨y, hy⟩, q⟩) h <;>
        simp only [τ, Sum.elim_inl, Sum.elim_inr, Prod.mk.injEq] at h
      · rw [h.2]
      · exact absurd h.1.symm hy
      · exact absurd h.1 hx
      · obtain ⟨rfl, rfl⟩ := h; rfl
    · by_cases hx : x = k₀
      · exact ⟨Sum.inl p, by simp [τ, hx]⟩
      · exact ⟨Sum.inr (⟨x, hx⟩, p), rfl⟩
  let σ := (Equiv.ofBijective τ hτ).symm
  refine injective_stability 1 hS n ({x // x ≠ k₀} × n) hn (Units.map ψ.toMonoidHom β)
    (σ.reindexGL S G2) ?_ ((σ.reindexGL_mem_elementarySubgroup_iff).2 h2)
  ext (p | ⟨⟨x, hx⟩, p⟩) (q | ⟨⟨y, hy⟩, q⟩)
  · simp [σ, τ, hG2']
  · simp [σ, τ, hG2', Ne.symm hy]
  · simp [σ, τ, hG2', hx]
  · simp only [σ, τ, Equiv.coe_reindexGL, Equiv.symm_symm, submatrix_apply,
      Equiv.ofBijective_apply, Sum.elim_inr, hG2', fromBlocks_apply₂₂]
    by_cases hxy : x = y
    · subst hxy
      simp only [diagonal_apply, ite_true, Pi.mulSingle_apply, hx, ite_false, map_one]
      rw [Matrix.one_apply, Matrix.one_apply]
      simp
    · simp [hxy]

/-- **Commutative blocks.** If `S` is commutative and `diag(β, 1, …, 1) ∈ E_k(R)`, then any ring
map `ψ : R → S` sends `β` to `1` (the determinant). -/
theorem map_eq_one_of_diagonal {R S : Type*} [Ring R] [CommRing S]
    {k : Type*} [Fintype k] [DecidableEq k]
    (ψ : R →+* S) (k₀ : k) (β : Rˣ) (g : GL k R)
    (hg : (g : Matrix k k R) = diagonal (Pi.mulSingle k₀ (β : R)))
    (hgE : g ∈ elementarySubgroup k R) :
    Units.map ψ.toMonoidHom β = 1 := by
  have h1 : Units.map (ψ.mapMatrix (m := k)).toMonoidHom g ∈ elementarySubgroup k S :=
    ψ.map_elementarySubgroup_le ⟨g, hgE, rfl⟩
  have h2 := elementarySubgroup_le_ker_det h1
  rw [MonoidHom.mem_ker] at h2
  have h3 := congrArg Units.val h2
  ext
  simpa [Matrix.GeneralLinearGroup.val_det_apply, hg, Matrix.det_diagonal, Pi.mulSingle_apply,
    apply_ite ψ, Finset.prod_ite_eq'] using h3

end TauCeti
