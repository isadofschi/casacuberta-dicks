/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Assembly.AssembleCore

/-!
# Assembly of Theorem B for `Sz(2^(2n+1))`, `n ≥ 1`

[OS02, Ex. 3.7] figure with `figureChoices_suzuki`: tree `treeChain` (shape (S1), `t = 3`), vertices
`B, N, M₊, M₋`, edges `T, ⟨ρ²⟩, ⟨ρ⟩, ⟨ρ⟩`. `N` plays the role of `Dm`: `|N| = 2(q − 1) = 2|T|`,
`|T| = q − 1` odd; the involution is `ρ²`. Representation: `FamilyRep.exists_familyRep_suzuki`.

## Source

[SC25, §10–§11] (proof of Theorem B) for `Sz(q)`.
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
  CDCompact.Criterion.ULShortcut

open MulAction IsGGraph CDCompact.Comb CDCompact.Comb.CombComplex CDCompact.OSExamples
  CDCompact.OSChain

namespace CDCompact.AssembleSuzuki

noncomputable section

set_option synthInstance.maxHeartbeats 400000

variable {G : Type} [Group G]

set_option maxHeartbeats 1600000 in
/-- **[SC25, Theorem B], combinatorial side, `Sz(2^(2n+1))`, `n ≥ 1`.** -/
theorem exists_isOSGraph_combRepThm_suzuki [Finite G] {n : ℕ} (hn : 1 ≤ n) (hG : IsSuzuki G n)
    (D : SuzukiData G (2 ^ (2 * n + 1)) (2 ^ (n + 1))) (hT : IsCyclic D.T) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  classical
  letI : Fintype G := Fintype.ofFinite G
  have hq : 8 ≤ 2 ^ (2 * n + 1) :=
    calc 8 = 2 ^ 3 := rfl
      _ ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  obtain ⟨K, hK, eT, eρ₁, eρ₂, eσ, hE, hFig⟩ := xos_suzuki D hq
  obtain ⟨vB, hvB, -⟩ := hK.stabParam.existsUnique D.B (D.core.maxSolv 0)
  obtain ⟨vN, hvN, -⟩ := hK.stabParam.existsUnique D.N (D.core.maxSolv 1)
  obtain ⟨vp, hvp, -⟩ := hK.stabParam.existsUnique D.Mp (D.core.maxSolv 2)
  obtain ⟨vm, hvm, -⟩ := hK.stabParam.existsUnique D.Mm (D.core.maxSolv 3)
  have hspec := figureChoices_suzuki D hK hE hvB hvN hvp hvm (hFig vB vN vp vm hvB hvN hvp hvm)
  obtain ⟨ρ, hρ⟩ := FamilyRep.exists_familyRep_suzuki hn hG D hT
  have hσ : orderOf (D.ρ ^ 2) = 2 := by
    rw [orderOf_pow_of_dvd (by norm_num) (by rw [D.order_ρ]; norm_num), D.order_ρ]
  have hTc : Nat.card D.T = 2 ^ (2 * n + 1) - 1 := D.card_T
  have hodd : Odd (Nat.card D.T) := hTc ▸ Nat.odd_two_pow_sub_one (by omega)
  exact AssembleCore.exists_isOSGraph_combRepThm_of_figure₄ hspec rfl (fun _ => rfl)
    (fun _ => rfl) (Or.inl (by decide)) D.core.exists_conj_mem ρ hρ hσ rfl
    (show D.T ≤ D.N from D.normalizer_T ▸ Subgroup.le_normalizer)
    (show Nat.card D.N = 2 * Nat.card D.T by rw [D.card_N, D.card_T]) hodd

end

end CDCompact.AssembleSuzuki
