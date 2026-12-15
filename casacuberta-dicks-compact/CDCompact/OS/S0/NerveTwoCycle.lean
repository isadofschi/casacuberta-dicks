/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.OrderComplex.MonotoneChains
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Connected

/-!
# Detecting `2`-cycles in order complexes ([OS02, Lemma 0.5])

Let `m < M` in a poset, `m` minimal and `M` maximal, and `Q = (m, M)`. Let `z` be a `2`-chain of
`Δ(S)`, and `x₀ ∈ Q` with `z(m, x₀, M) ≠ 0`. Suppose no other `x` in the component of `x₀` in
`Δ(Q)` has `z(m, x, M) ≠ 0`. Then `z` is not a boundary (`not_boundary_of_isolated`).

Proof: the functional "sum of the coefficients of `(m, x, M)` over `x` in the component of
`x₀`" kills every boundary. A `3`-simplex `(m, x, y, M)` contributes
`(m, x, M) - (m, y, M)` with `x < y` in one component, and no other `3`-simplex has a face
`(m, ·, M)`. It does not kill `z`.
-/

open Finsupp

namespace CDCompact.Nerve

variable {α : Type} [PartialOrder α]

open Classical in
/-- Sum of the coefficients of `(m, x, M)` over `x` connected to `x₀` in `Δ((m, M))`. -/
noncomputable def triFun (m M x₀ : α) : (Chain α 2 →₀ ℤ) →ₗ[ℤ] ℤ :=
  linearCombination ℤ (fun σ => if σ.1 0 = m ∧ σ.1 2 = M ∧ qconn (Set.Ioo m M) x₀ (σ.1 1)
    then 1 else 0)

/-- **[OS02, Lemma 0.5].** -/
theorem not_boundary_of_isolated {m M x₀ : α} (hm : ∀ y, ¬ y < m) (hM : ∀ y, ¬ M < y)
    (h1 : m < x₀) (h2 : x₀ < M) (z : Chain α 2 →₀ ℤ) (hz : z (tri m x₀ M h1 h2) ≠ 0)
    (hiso : ∀ x (hx1 : m < x) (hx2 : x < M), qconn (Set.Ioo m M) x₀ x →
      z (tri m x M hx1 hx2) ≠ 0 → x = x₀) :
    ¬ ∃ w : Chain α 3 →₀ ℤ, od α 4 w = z := by
  classical
  rintro ⟨w, hw⟩
  -- the functional kills boundaries
  have hbd : ∀ τ : Chain α 3, triFun m M x₀ (bdChain τ) = 0 := by
    intro τ
    have h01 := τ.2 (show (0 : Fin 4) < 1 by decide)
    have h12 := τ.2 (show (1 : Fin 4) < 2 by decide)
    have h23 := τ.2 (show (2 : Fin 4) < 3 by decide)
    rw [triFun, linearCombination_bdChain_three (fun a b c => a = m ∧ c = M ∧ qconn (Set.Ioo m M) x₀ b)]
    have c0 : ¬ τ.1 1 = m := fun h => hm _ (h ▸ h01)
    have c3 : ¬ τ.1 2 = M := fun h => hM _ (h ▸ h23)
    simp only [c0, c3, false_and, and_false, if_false]
    by_cases hb : τ.1 0 = m ∧ τ.1 3 = M
    · obtain ⟨hb0, hb3⟩ := hb
      have hQ1 : τ.1 1 ∈ Set.Ioo m M := ⟨hb0 ▸ h01, hb3 ▸ h12.trans h23⟩
      have hQ2 : τ.1 2 ∈ Set.Ioo m M := ⟨hb0 ▸ h01.trans h12, hb3 ▸ h23⟩
      have hc : qconn (Set.Ioo m M) (τ.1 1) (τ.1 2) :=
        Relation.EqvGen.rel _ _ ⟨hQ1, hQ2, Or.inl h12⟩
      have hiff : qconn (Set.Ioo m M) x₀ (τ.1 2) ↔ qconn (Set.Ioo m M) x₀ (τ.1 1) :=
        ⟨fun h => Relation.EqvGen.trans _ _ _ h (Relation.EqvGen.symm _ _ hc),
         fun h => Relation.EqvGen.trans _ _ _ h hc⟩
      simp only [hb0, hb3, true_and, hiff]
      ring
    · rw [not_and_or] at hb
      rcases hb with hb | hb <;> simp [hb]
  have h0 : triFun m M x₀ (od α 4 w) = 0 := by
    rw [show od α 4 w = w.sum (fun τ c => c • bdChain τ) by
      conv_lhs => rw [← Finsupp.sum_single w]
      rw [map_finsuppSum]
      exact Finsupp.sum_congr fun τ _ => by rw [od_two_single]]
    rw [map_finsuppSum]
    exact Finset.sum_eq_zero fun τ _ => by
      change triFun m M x₀ (w τ • bdChain τ) = 0
      rw [map_zsmul, hbd, smul_zero]
  -- but it does not kill `z`
  have hzval : triFun m M x₀ z = z (tri m x₀ M h1 h2) := by
    rw [triFun, linearCombination_apply, Finsupp.sum, Finset.sum_eq_single (tri m x₀ M h1 h2)]
    · have : qconn (Set.Ioo m M) x₀ x₀ := Relation.EqvGen.refl _
      simp [tri, this]
    · intro σ hσ hne
      split_ifs with hc
      · exfalso
        obtain ⟨hσ0, hσ2, hconn⟩ := hc
        have hx1 : m < σ.1 1 := hσ0 ▸ σ.2 (show (0 : Fin 3) < 1 by decide)
        have hx2 : σ.1 1 < M := hσ2 ▸ σ.2 (show (1 : Fin 3) < 2 by decide)
        have hσt : σ = tri m (σ.1 1) M hx1 hx2 := by
          apply Subtype.ext; funext i
          fin_cases i
          · exact hσ0
          · rfl
          · exact hσ2
        have := hiso _ hx1 hx2 hconn (by rw [← hσt]; exact Finsupp.mem_support_iff.mp hσ)
        apply hne
        rw [hσt]
        congr 1
      · simp
    · intro h; rw [Finsupp.notMem_support_iff.mp h]; simp
  rw [hw, hzval] at h0
  exact hz h0

end CDCompact.Nerve
