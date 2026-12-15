/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Reduce
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Singer

/-!
# Weights of a diagonalized subgroup ((N-b))

Let `E ≤ G = PSUJ K 2 k` and `H ≤ N_G(E)`. Suppose `Ẽ = proj⁻¹ E` is diagonal in a basis
`f₀, f₁, f₂` of `K³`: `x fᵢ = eig x i • fᵢ` for `x ∈ Ẽ`. Then `N` permutes the common eigenspaces
(`mulVec_conj_eigen`, `eig_eq_of_repr_ne_zero`), so:

* `eq_bot_of_eig_const`: if all three weights agree on `Ẽ`, then `E = ⊥`;
* `fixesLine_of_weights` (pattern `2 + 1`): if weights `i, j` agree on `Ẽ` and weight `l` differs, then
  `H̃` fixes the line `f l`;
* `permutes_of_weights` (pattern `1 + 1 + 1`): if all weights are pairwise distinct (as functions on
  `Ẽ`), then every `n ∈ H̃` permutes the lines `fᵢ`.
-/

open Subgroup (conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

section Weights

variable {E H : Subgroup (PSUJ K 2 k)} (hH : H ≤ Subgroup.normalizer (E : Set (PSUJ K 2 k)))
variable {f : Fin 3 → Fin 3 → K} (hf : LinearIndependent K f)
variable {eig : SUJ K 2 k → Fin 3 → K}
variable (heig : ∀ x, proj K 2 k x ∈ E → ∀ i, mx x *ᵥ f i = eig x i • f i)

include hH in
theorem proj_conj_mem {n x : SUJ K 2 k} (hn : proj K 2 k n ∈ H) (hx : proj K 2 k x ∈ E) :
    proj K 2 k (n⁻¹ * x * n) ∈ E := by
  have := (Subgroup.mem_normalizer_iff''.mp (hH hn) (proj K 2 k x)).mp hx
  simpa [map_mul, map_inv] using this

include hH in
theorem proj_conj_mem' {n x : SUJ K 2 k} (hn : proj K 2 k n ∈ H) (hx : proj K 2 k x ∈ E) :
    proj K 2 k (n * x * n⁻¹) ∈ E := by
  have := proj_conj_mem hH (n := n⁻¹) (by rw [map_inv]; exact H.inv_mem hn) hx
  simpa using this

include hH heig in
/-- `n fₘ` is a common eigenvector of `Ẽ`, with weight `x ↦ eig (n⁻¹ x n) m`. -/
theorem mulVec_conj_eigen {n x : SUJ K 2 k} (hn : proj K 2 k n ∈ H) (hx : proj K 2 k x ∈ E)
    (m : Fin 3) : mx x *ᵥ (mx n *ᵥ f m) = eig (n⁻¹ * x * n) m • (mx n *ᵥ f m) := by
  have e : mx x * mx n = mx n * mx (n⁻¹ * x * n) := by
    rw [← mx_mul, ← mx_mul]; congr 1; group
  rw [mulVec_mulVec, e, ← mulVec_mulVec, heig _ (proj_conj_mem hH hn hx), mulVec_smul]

/-- The basis `f`. -/
def fBasis : Module.Basis (Fin 3) K (Fin 3 → K) :=
  basisOfLinearIndependentOfCardEqFinrank hf (Module.finrank_fintype_fun_eq_card K).symm

theorem fBasis_apply (i : Fin 3) : fBasis hf i = f i := by
  simp [fBasis]

include heig in
/-- A common eigenvector of `Ẽ` with weight `ψ` only involves basis vectors of weight `ψ`. -/
theorem eig_eq_of_repr_ne_zero {v : Fin 3 → K} {ψ : SUJ K 2 k → K}
    (hv : ∀ x, proj K 2 k x ∈ E → mx x *ᵥ v = ψ x • v) {m : Fin 3}
    (hm : (fBasis hf).repr v m ≠ 0) {x : SUJ K 2 k} (hx : proj K 2 k x ∈ E) : eig x m = ψ x := by
  set b := fBasis hf
  set c := b.repr v
  have hsum : v = ∑ j, c j • b j := (b.sum_repr v).symm
  have e1 : mx x *ᵥ v = ∑ j, (c j * eig x j) • b j := by
    conv_lhs => rw [hsum]
    rw [mulVec_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [mulVec_smul, fBasis_apply, heig x hx j, smul_smul]
  have e2 : mx x *ᵥ v = ∑ j, (ψ x * c j) • b j := by
    rw [hv x hx]
    conv_lhs => rw [hsum]
    rw [Finset.smul_sum]
    simp only [smul_smul]
  have := congrArg (fun w => b.repr w m) (e1.symm.trans e2)
  simp only [Module.Basis.repr_sum_self] at this
  exact mul_left_cancel₀ hm (by rw [this, mul_comm])

include hf in
theorem eq_smul_of_repr {v : Fin 3 → K} {l : Fin 3} (h : ∀ m, m ≠ l → (fBasis hf).repr v m = 0) :
    v = (fBasis hf).repr v l • f l := by
  conv_lhs => rw [← (fBasis hf).sum_repr v]
  rw [Finset.sum_eq_single l (fun m _ hm => by rw [h m hm, zero_smul]) (by simp), fBasis_apply]

private theorem fin3_cases {i j l : Fin 3} (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l) (m : Fin 3) :
    m = i ∨ m = j ∨ m = l := by
  omega

include hH hf heig in
/-- **Pattern `2 + 1`**: if the weights `i, j` agree on `Ẽ` and the weight `l` does not, then `H̃`
fixes the line `f l`. -/
theorem fixesLine_of_weights {i j l : Fin 3} (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l)
    (heq : ∀ x, proj K 2 k x ∈ E → eig x i = eig x j)
    (hne : ∃ x, proj K 2 k x ∈ E ∧ eig x i ≠ eig x l) : FixesLine H (f l) := by
  intro n hn
  obtain ⟨y, hy, hyne⟩ := hne
  set b := fBasis hf
  -- weights of `n fₘ`
  have hce : ∀ m, ∀ x, proj K 2 k x ∈ E →
      mx x *ᵥ (mx n *ᵥ f m) = eig (n⁻¹ * x * n) m • (mx n *ᵥ f m) :=
    fun m x hx => mulVec_conj_eigen hH heig hn hx m
  have hconj : n⁻¹ * (n * y * n⁻¹) * n = y := by group
  have hy' : proj K 2 k (n * y * n⁻¹) ∈ E := proj_conj_mem' hH hn hy
  -- if `n f_l` involves `i` or `j`, then the weight of `n f_l` is `eig · i`
  by_contra hfix
  have hsupp : ∃ m, m ≠ l ∧ b.repr (mx n *ᵥ f l) m ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hfix ⟨_, eq_smul_of_repr hf hall⟩
  obtain ⟨m, hml, hm⟩ := hsupp
  have hwl : ∀ x, proj K 2 k x ∈ E → eig (n⁻¹ * x * n) l = eig x i := by
    intro x hx
    have := eig_eq_of_repr_ne_zero hf heig (hce l) hm hx
    rcases fin3_cases hij hil hjl m with rfl | rfl | rfl
    · exact this.symm
    · exact this.symm.trans (heq x hx).symm
    · exact absurd rfl hml
  -- then `n f_i` and `n f_j` only involve `f_l`
  have honly : ∀ a, (a = i ∨ a = j) → ∀ m', m' ≠ l → b.repr (mx n *ᵥ f a) m' = 0 := by
    intro a ha m' hm'
    by_contra h0
    have hwa := eig_eq_of_repr_ne_zero hf heig (hce a) h0 hy'
    rw [hconj] at hwa
    have hwa' : eig (n * y * n⁻¹) i = eig y a := by
      rcases fin3_cases hij hil hjl m' with rfl | rfl | rfl
      · exact hwa
      · exact (heq _ hy').trans hwa
      · exact absurd rfl hm'
    have hl := hwl _ hy'
    rw [hconj] at hl
    rcases ha with rfl | rfl
    · exact hyne (hwa'.symm.trans hl.symm)
    · exact hyne ((heq y hy).trans (hwa'.symm.trans hl.symm))
  have hi := eq_smul_of_repr hf (honly i (Or.inl rfl))
  have hj := eq_smul_of_repr hf (honly j (Or.inr rfl))
  -- `n (c_j f_i - c_i f_j) = 0`, contradicting independence
  set ci := b.repr (mx n *ᵥ f i) l
  set conjugateBy := b.repr (mx n *ᵥ f j) l
  have hz : mx n *ᵥ (conjugateBy • f i - ci • f j) = 0 := by
    rw [mulVec_sub, mulVec_smul, mulVec_smul, hi, hj, smul_smul, smul_smul, mul_comm, sub_self]
  have hinj : conjugateBy • f i - ci • f j = 0 := by
    have := congrArg (mx n⁻¹ *ᵥ ·) hz
    simpa [mulVec_mulVec, ← mx_mul, mx_one] using this
  have hci : ci ≠ 0 := by
    intro h0
    have : mx n *ᵥ f i = 0 := by rw [hi, h0, zero_smul]
    have h2 := congrArg (mx n⁻¹ *ᵥ ·) this
    simp [mulVec_mulVec, ← mx_mul, mx_one] at h2
    exact hf.ne_zero i h2
  rw [← fBasis_apply hf i, ← fBasis_apply hf j] at hinj
  have := congrArg (fun w => b.repr w j) hinj
  simp [b, Finsupp.single_apply, hij] at this
  exact hci this

include hH hf heig in
/-- **Pattern `1 + 1 + 1`**: if the three weights are pairwise distinct on `Ẽ`, every `n ∈ H̃`
permutes the lines `fᵢ`. -/
theorem permutes_of_weights
    (hdist : ∀ i j, i ≠ j → ∃ x, proj K 2 k x ∈ E ∧ eig x i ≠ eig x j)
    {n : SUJ K 2 k} (hn : proj K 2 k n ∈ H) (i : Fin 3) :
    ∃ j, ∃ c : K, mx n *ᵥ f i = c • f j := by
  set b := fBasis hf
  have hne : mx n *ᵥ f i ≠ 0 := by
    intro h0
    have h2 := congrArg (mx n⁻¹ *ᵥ ·) h0
    simp [mulVec_mulVec, ← mx_mul, mx_one] at h2
    exact hf.ne_zero i h2
  obtain ⟨j, hj⟩ : ∃ j, b.repr (mx n *ᵥ f i) j ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hne (by rw [← b.sum_repr (mx n *ᵥ f i)]; simp [hall])
  refine ⟨j, _, eq_smul_of_repr hf fun m hm => ?_⟩
  by_contra h0
  obtain ⟨y, hy, hyne⟩ := hdist m j hm
  have hce : ∀ x, proj K 2 k x ∈ E →
      mx x *ᵥ (mx n *ᵥ f i) = eig (n⁻¹ * x * n) i • (mx n *ᵥ f i) :=
    fun x hx => mulVec_conj_eigen hH heig hn hx i
  have h1 := eig_eq_of_repr_ne_zero hf heig hce h0 hy
  have h2 := eig_eq_of_repr_ne_zero hf heig hce hj hy
  exact hyne (h1.trans h2.symm)

end Weights

end CDCompact.HartleyCover
