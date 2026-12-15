/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Assembly.AssembleCore

/-!
# Assembly of Theorem B for `PSL₂(q)`, `q ≡ 3, 19, 11 mod 24`

* `exists_isOSGraph_combRepThm_odd_3`, `_19`: [OS02, Ex. 3.5] figure, tree `treeChain`
  (shape (S1), `t = 3`);
* `exists_isOSGraph_combRepThm_odd_11`: tree `tree11` (shape (S2));
* `exists_isOSGraph_combRepThm_three_pow`: `q = 3ᵏ`, `k ≥ 3` odd (the `IsThmBGroup` clause).

Representation: `FamilyRep.exists_familyRep_odd` (`q ≡ 3 mod 8`, `q ≥ 11`). The dihedral bridge
uses `|Dm| = q − 1 = 2|T|` and `|T| = (q − 1)/2` odd (`FamilyRep.odd_arith`).

## Source

[SC25, §10–§11] (proof of Theorem B) for `PSL₂(q)`, `q ≡ 3, 19, 11 mod 24`.
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
  CDCompact.Criterion.ULShortcut

open MulAction IsGGraph CDCompact.Comb CDCompact.Comb.CombComplex CDCompact.OSExamples
  CDCompact.OSChain

namespace CDCompact.AssembleOdd

noncomputable section

set_option synthInstance.maxHeartbeats 400000

variable {G : Type} [Group G]

set_option maxHeartbeats 1600000 in
/-- **[SC25, Theorem B], combinatorial side, `PSL₂(q)`, `q ≡ 3 mod 24`, `q ≥ 11`.** -/
theorem exists_isOSGraph_combRepThm_odd_3 [Finite G] {p k : ℕ} (h24 : p ^ k % 24 = 3)
    (hq : 11 ≤ p ^ k) (hG : IsPSL2 G p k) (D : PSL2OddData G p (p ^ k)) (hT : IsCyclic D.T) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  classical
  letI : Fintype G := Fintype.ofFinite G
  obtain ⟨K, hK, eT, eW, eY, ec, hE, hFig⟩ := xos_odd_3 D hq h24
  obtain ⟨vB, hvB, -⟩ := hK.stabParam.existsUnique D.B (D.core.maxSolv 0)
  obtain ⟨vm, hvm, -⟩ := hK.stabParam.existsUnique D.Dm (D.core.maxSolv 1)
  obtain ⟨vp, hvp, -⟩ := hK.stabParam.existsUnique D.Dp (D.core.maxSolv 2)
  obtain ⟨vt, hvt, -⟩ := hK.stabParam.existsUnique D.Tet (D.core.maxSolv 3)
  have hspec := figureChoices_odd_3 D hK hE hvB hvm hvp hvt (hFig vB vm vp vt hvB hvm hvp hvt)
  obtain ⟨ρ, hρ⟩ := FamilyRep.exists_familyRep_odd (by omega) hq hG D hT
  obtain ⟨-, hodd, -, -⟩ := FamilyRep.odd_arith (by omega : p ^ k % 8 = 3) hq D.card_T
  exact AssembleCore.exists_isOSGraph_combRepThm_of_figure₄ hspec rfl (fun _ => rfl)
    (fun _ => rfl) (Or.inl (by decide)) D.core.exists_conj_mem ρ hρ D.order_c rfl
    (show D.T ≤ D.Dm from D.normalizer_T ▸ Subgroup.le_normalizer)
    (show Nat.card D.Dm = 2 * Nat.card D.T by rw [D.card_Dm, D.card_T]) hodd

set_option maxHeartbeats 1600000 in
/-- **[SC25, Theorem B], combinatorial side, `PSL₂(q)`, `q ≡ 19 mod 24`.** -/
theorem exists_isOSGraph_combRepThm_odd_19 [Finite G] {p k : ℕ} (h24 : p ^ k % 24 = 19)
    (hG : IsPSL2 G p k) (D : PSL2OddData G p (p ^ k)) (hT : IsCyclic D.T) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  classical
  letI : Fintype G := Fintype.ofFinite G
  have hq : 11 ≤ p ^ k := by omega
  obtain ⟨K, hK, eT, eW, eY, ec, hE, hFig⟩ := xos_odd_19 D hq h24
  obtain ⟨vB, hvB, -⟩ := hK.stabParam.existsUnique D.B (D.core.maxSolv 0)
  obtain ⟨vm, hvm, -⟩ := hK.stabParam.existsUnique D.Dm (D.core.maxSolv 1)
  obtain ⟨vp, hvp, -⟩ := hK.stabParam.existsUnique D.Dp (D.core.maxSolv 2)
  obtain ⟨vt, hvt, -⟩ := hK.stabParam.existsUnique D.Tet (D.core.maxSolv 3)
  have hspec := figureChoices_odd_19 D hK hE hvB hvm hvp hvt (hFig vB vm vp vt hvB hvm hvp hvt)
  obtain ⟨ρ, hρ⟩ := FamilyRep.exists_familyRep_odd (by omega) hq hG D hT
  obtain ⟨-, hodd, -, -⟩ := FamilyRep.odd_arith (by omega : p ^ k % 8 = 3) hq D.card_T
  exact AssembleCore.exists_isOSGraph_combRepThm_of_figure₄ hspec rfl (fun _ => rfl)
    (fun _ => rfl) (Or.inl (by decide)) D.core.exists_conj_mem ρ hρ D.order_c rfl
    (show D.T ≤ D.Dm from D.normalizer_T ▸ Subgroup.le_normalizer)
    (show Nat.card D.Dm = 2 * Nat.card D.T by rw [D.card_Dm, D.card_T]) hodd

set_option maxHeartbeats 1600000 in
/-- **[SC25, Theorem B], combinatorial side, `PSL₂(q)`, `q ≡ 11 mod 24`** (shape (S2)). -/
theorem exists_isOSGraph_combRepThm_odd_11 [Finite G] {p k : ℕ} (h24 : p ^ k % 24 = 11)
    (hG : IsPSL2 G p k) (D : PSL2OddData G p (p ^ k)) (hT : IsCyclic D.T) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  classical
  letI : Fintype G := Fintype.ofFinite G
  have hq : 11 ≤ p ^ k := by omega
  obtain ⟨K, hK, eT, eW, eY, ec, hE, hFig⟩ := xos_odd_11 D hq h24
  obtain ⟨vB, hvB, -⟩ := hK.stabParam.existsUnique D.B (D.core.maxSolv 0)
  obtain ⟨vm, hvm, -⟩ := hK.stabParam.existsUnique D.Dm (D.core.maxSolv 1)
  obtain ⟨vp, hvp, -⟩ := hK.stabParam.existsUnique D.Dp (D.core.maxSolv 2)
  obtain ⟨vt, hvt, -⟩ := hK.stabParam.existsUnique D.Tet (D.core.maxSolv 3)
  have hspec := figureChoices_odd_11 D hK hE hvB hvm hvp hvt (hFig vB vm vp vt hvB hvm hvp hvt)
  obtain ⟨ρ, hρ⟩ := FamilyRep.exists_familyRep_odd (by omega) hq hG D hT
  obtain ⟨-, hodd, -, -⟩ := FamilyRep.odd_arith (by omega : p ^ k % 8 = 3) hq D.card_T
  exact AssembleCore.exists_isOSGraph_combRepThm_of_figure₄ hspec rfl (fun _ => rfl)
    (fun _ => rfl) (Or.inr (by decide)) D.core.exists_conj_mem ρ hρ D.order_c rfl
    (show D.T ≤ D.Dm from D.normalizer_T ▸ Subgroup.le_normalizer)
    (show Nat.card D.Dm = 2 * Nat.card D.T by rw [D.card_Dm, D.card_T]) hodd

/-- **`q = 3ᵏ`, `k ≥ 3` odd** (the second clause of `IsThmBGroup`). -/
theorem exists_isOSGraph_combRepThm_three_pow [Finite G] {k : ℕ} (hk : 3 ≤ k) (hko : Odd k)
    (hG : IsPSL2 G 3 k) (D : PSL2OddData G 3 (3 ^ k)) (hT : IsCyclic D.T) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  have hq : 11 ≤ 3 ^ k :=
    calc 11 ≤ 3 ^ 3 := by norm_num
      _ ≤ 3 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  exact exists_isOSGraph_combRepThm_odd_3 (Nat.three_pow_mod_twentyFour_of_odd hko) hq hG D hT

end

end CDCompact.AssembleOdd
