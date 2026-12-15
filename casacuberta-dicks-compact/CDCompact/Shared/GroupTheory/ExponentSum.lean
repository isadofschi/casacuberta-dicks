/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Exponent sums in `G ∗ F(S)` and invertibility of the exponent-sum matrix

If `Q = (G ∗ F(S)) / ⟨⟨w_r⟩⟩` is perfect, the exponent-sum vectors `ε(w_r) ∈ ℤ^S` span `ℤ^S`;
for `|R| = |S|` the exponent-sum matrix has nonzero determinant.

`CDCompact.exponentSumOf w j` is the exponent sum of the generator `j` in a word of
`K ∗ F(n)` (used in the statements of Howie and Gerstenhaber–Rothaus).
-/

namespace CDCompact.ExponentSum

open Monoid Matrix

variable {G : Type*} [Group G] {S R : Type*} [Fintype S] [DecidableEq S] [Fintype R]

/-- Exponent sum `G ∗ F(S) →* Multiplicative (S → ℤ)`. -/
noncomputable def expSum (G : Type*) [Group G] (S : Type*) [DecidableEq S] :
    Monoid.Coprod G (FreeGroup S) →* Multiplicative (S → ℤ) :=
  Monoid.Coprod.lift (1 : G →* Multiplicative (S → ℤ))
    (FreeGroup.lift fun s => Multiplicative.ofAdd (Pi.single s (1 : ℤ)))

theorem expSum_inr_of (s : S) :
    expSum G S (Monoid.Coprod.inr (FreeGroup.of s)) =
      Multiplicative.ofAdd (Pi.single s (1 : ℤ)) := by
  simp [expSum]

/-- Surjectivity of the integer combination map `c ↦ Σ_r c_r ε(w r)`. -/
theorem exponentSum_surjective (w : R → Monoid.Coprod G (FreeGroup S))
    (hperf : commutator (Monoid.Coprod G (FreeGroup S) ⧸
      Subgroup.normalClosure (Set.range w)) = ⊤) (y : S → ℤ) :
    ∃ c : R → ℤ, ∑ r, c r • Multiplicative.toAdd (expSum G S (w r)) = y := by
  classical
  set v : R → (S → ℤ) := fun r => Multiplicative.toAdd (expSum G S (w r)) with hv
  let N : AddSubgroup (S → ℤ) := AddSubgroup.closure (Set.range v)
  let φ : Multiplicative (S → ℤ) →* Multiplicative ((S → ℤ) ⧸ N) :=
    AddMonoidHom.toMultiplicative (QuotientAddGroup.mk' N)
  let f := φ.comp (expSum G S)
  have hker : Subgroup.normalClosure (Set.range w) ≤ f.ker := by
    apply Subgroup.normalClosure_le_normal
    rintro _ ⟨r, rfl⟩
    show f (w r) = 1
    show (QuotientAddGroup.mk (Multiplicative.toAdd (expSum G S (w r))) : (S → ℤ) ⧸ N) = 0
    exact (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure ⟨r, rfl⟩)
  let g := QuotientGroup.lift _ f hker
  have hg : ∀ q, g q = 1 := fun q => by
    have hq : q ∈ commutator (Monoid.Coprod G (FreeGroup S) ⧸
      Subgroup.normalClosure (Set.range w)) := by rw [hperf]; trivial
    exact MonoidHom.mem_ker.1 (Abelianization.commutator_subset_ker g hq)
  have hf : ∀ x, f x = 1 := fun x => by
    simpa [g] using hg (x : Monoid.Coprod G (FreeGroup S) ⧸
      Subgroup.normalClosure (Set.range w))
  have hN : ∀ s, Pi.single s (1 : ℤ) ∈ N := by
    intro s
    have h := hf (Monoid.Coprod.inr (FreeGroup.of s))
    simp only [f, MonoidHom.comp_apply, expSum_inr_of] at h
    exact (QuotientAddGroup.eq_zero_iff _).1 h
  have htop : N = ⊤ := by
    rw [eq_top_iff]
    intro z _
    have : z = ∑ s, z s • Pi.single s (1 : ℤ) := by
      ext t; simp [Finset.sum_apply, Pi.single_apply]
    rw [this]
    exact N.sum_mem fun s _ => N.zsmul_mem (hN s) _
  have hy : y ∈ N := htop ▸ trivial
  let T : AddSubgroup (S → ℤ) :=
    { carrier := {y | ∃ c : R → ℤ, ∑ r, c r • v r = y}
      zero_mem' := ⟨0, by simp⟩
      add_mem' := by
        rintro _ _ ⟨c, rfl⟩ ⟨d, rfl⟩
        exact ⟨c + d, by simp [add_smul, Finset.sum_add_distrib]⟩
      neg_mem' := by
        rintro _ ⟨c, rfl⟩
        exact ⟨-c, by simp [Finset.sum_neg_distrib]⟩ }
  have hNT : N ≤ T := by
    rw [AddSubgroup.closure_le]
    rintro _ ⟨r, rfl⟩
    refine ⟨Pi.single r 1, ?_⟩
    simp [Pi.single_apply]
  exact hNT hy

/-- A square integer matrix whose rows span `ℤ^ι` has nonzero determinant. -/
theorem det_ne_zero_of_rows {ι : Type*} [Fintype ι] [DecidableEq ι] (B : Matrix ι ι ℤ)
    (h : ∀ y : ι → ℤ, ∃ c : ι → ℤ, c ᵥ* B = y) : B.det ≠ 0 := by
  choose C hC using fun i : ι => h (Pi.single i 1)
  have : Matrix.of C * B = 1 := by
    ext i j
    have := congrFun (hC i) j
    simpa [Matrix.mul_apply, Matrix.vecMul, dotProduct, Matrix.one_apply, Pi.single_apply, eq_comm]
      using this
  have hd := congrArg Matrix.det this
  rw [Matrix.det_mul, Matrix.det_one] at hd
  intro h0
  rw [h0] at hd
  simp at hd

/-- **Theorem 2** (general indexing). -/
theorem det_exponentSum_ne_zero (w : R → Monoid.Coprod G (FreeGroup S))
    (hperf : commutator (Monoid.Coprod G (FreeGroup S) ⧸
      Subgroup.normalClosure (Set.range w)) = ⊤)
    {n : ℕ} (e₁ : R ≃ Fin n) (e₂ : S ≃ Fin n) :
    (Matrix.of fun (i j : Fin n) =>
      ((Multiplicative.toAdd (expSum G S (w (e₁.symm i))) (e₂.symm j) : ℤ) : ℚ)).det ≠ 0 := by
  have hB : (Matrix.of fun (i j : Fin n) =>
      ((Multiplicative.toAdd (expSum G S (w (e₁.symm i))) (e₂.symm j) : ℤ) : ℚ)) =
      (Int.castRingHom ℚ).mapMatrix (Matrix.of fun (i j : Fin n) =>
        Multiplicative.toAdd (expSum G S (w (e₁.symm i))) (e₂.symm j)) := by
    ext i j; simp
  rw [hB, ← RingHom.map_det]
  have := det_ne_zero_of_rows (Matrix.of fun (i j : Fin n) =>
        Multiplicative.toAdd (expSum G S (w (e₁.symm i))) (e₂.symm j)) (by
    intro y
    obtain ⟨c, hc⟩ := exponentSum_surjective w hperf (fun s => y (e₂ s))
    refine ⟨fun i => c (e₁.symm i), ?_⟩
    ext j
    have := congrFun hc (e₂.symm j)
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Equiv.apply_symm_apply] at this
    simp only [Matrix.vecMul, dotProduct, Matrix.of_apply]
    rw [← this]
    exact (Equiv.sum_comp e₁.symm (fun r => c r * Multiplicative.toAdd (expSum G S (w r))
      (e₂.symm j)))) 
  simpa using this

/-- **Theorem 2** (CDCompact shape, `S = R = Fin n`). -/
theorem det_exponentSum_ne_zero_fin {n : ℕ} (w : Fin n → Monoid.Coprod G (FreeGroup (Fin n)))
    (hperf : commutator (Monoid.Coprod G (FreeGroup (Fin n)) ⧸
      Subgroup.normalClosure (Set.range w)) = ⊤) :
    (Matrix.of fun (i j : Fin n) =>
      (((Multiplicative.toAdd (Monoid.Coprod.lift (1 : G →* Multiplicative (Fin n → ℤ))
        (FreeGroup.lift fun i => Multiplicative.ofAdd (Pi.single i (1 : ℤ))) (w i))) j : ℤ) : ℚ)).det
      ≠ 0 := by
  have := det_exponentSum_ne_zero w hperf (Equiv.refl (Fin n)) (Equiv.refl (Fin n))
  simpa [expSum] using this

end CDCompact.ExponentSum

namespace CDCompact

/-- The exponent sum of the free generator `j` in a word of `K ∗ F(n)`, for any group `K`
(`CDCompact.exponentSum` is the case `K = U(m)`). -/
noncomputable def exponentSumOf {K : Type} [Group K] {n : ℕ}
    (w : Monoid.Coprod K (FreeGroup (Fin n))) (j : Fin n) : ℤ :=
  (Multiplicative.toAdd (Monoid.Coprod.lift (1 : K →* Multiplicative (Fin n → ℤ))
    (FreeGroup.lift fun i => Multiplicative.ofAdd (Pi.single i (1 : ℤ))) w)) j

end CDCompact
