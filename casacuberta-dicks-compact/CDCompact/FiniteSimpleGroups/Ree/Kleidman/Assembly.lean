/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Dispatch
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Eight
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2PCase
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.ReeSocleRee
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2Three
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L28Case

/-!
# Assembly of [Kl, Thm C] for ²G₂(q)

This file collects the proved cases:

* `L₂(3^k)`: `reeSocleL2ThreeCase`, from `reeWP5ConjStd` and `reeWP5WeylStd`;
* `L₂(p^f)`: `reeSocleL2PCase`;
* `²G₂(K)`: `reeSocleReeCase`;
* the 2³ case of Prop 6.3: `reeEightNotCoatomExt`.

* `L₂(8)`: `L28.reeSocleL28Case`.

The four socle cases give the non-local case `reeNonLocalExt` (dispatch through
`simple_subgroup_cases`); with the local case `ree_localRow` they give the row coverage
`ree_max_cover_rows`, and with the cyclic tori `reeCyclicToriExt` they prove
`reeMaxCoverExt` ([Kl, Thm C] for ²G₂(q), both clauses), hence `reeStdExt`.
-/

open TauCeti CDCompact.RankOne CDCompact.ReeStdProof

namespace CDCompact.ReeKleidman

/-- **[Kl, Prop 6.4]**: a non-local coatom `M` of `²G₂(3^(2m+1))`, `m ≥ 1`, with socle
`T` (`T ⊴ M` nonabelian simple, `C(T) = 1`, `M = N(T)`; `ree_socle`) is of subfield type. The
dispatch through `simple_subgroup_cases` into the four socle cases. -/
theorem reeNonLocalExt :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) (M T : Subgroup (ReeGroup m hv)), IsCoatom M →
      Subgroup.IsNonLocalIn M → T ≤ M → (T.subgroupOf M).Normal → IsSimpleGroup T →
      (∃ x y : T, x * y ≠ y * x) → Subgroup.centralizer (T : Set (ReeGroup m hv)) = ⊥ →
      M = Subgroup.normalizer T → IsReeSubfieldType m M := by
  intro m hv M T hM hl hTM hTn hTs hnab hC hMT
  rcases simple_subgroup_cases (reeAx m hv) T hTs hnab with
    h | ⟨k, hk, hk3, h⟩ | ⟨p, f, hp, hp7, hf, hp8, hdvd, h⟩ | ⟨a, K, i1, i2, i3, ha, hK, h⟩
  · exact L28.reeSocleL28Case m hv M T hM hl hTM hTn hTs hC hMT h
  · exact reeSocleL2ThreeCase m hv M T hM hl hTM hTn hTs hC hMT k hk hk3 h
  · exact reeSocleL2PCase m hv M T hM hl hTM hTn hTs hC hMT p f hp7 hf hp8 hdvd h
  · exact reeSocleReeCase m hv M T hM hl hTM hTn hTs hC hMT a K ha hK h

variable (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid)

/-- **Row coverage**: every coatom of `²G₂(q)` is a row of
`ReeMaxCover`. -/
theorem ree_max_cover_rows (M : Subgroup (ReeGroup m hv)) (hM : IsCoatom M) :
    (∃ P : Subgroup (ReeGroup m hv), Nat.card P = (3 ^ (2 * m + 1)) ^ 3 ∧ M = Subgroup.normalizer P) ∨
    (∃ t : ReeGroup m hv, orderOf t = 2 ∧ M = Subgroup.centralizer {t}) ∨
    (∃ V : Subgroup (ReeGroup m hv), Nat.card V = 4 ∧ (∀ v ∈ V, v ^ 2 = 1) ∧ M = Subgroup.normalizer V) ∨
    (∃ A : Subgroup (ReeGroup m hv), (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) ∧
      (Nat.card A = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 ∨
        Nat.card A = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) ∧ M = Subgroup.normalizer A) ∨
    IsReeSubfieldType m M := by
  by_cases hl : Subgroup.IsNonLocalIn M
  · right; right; right; right
    obtain ⟨T, hTM, hTn, hTs, hTnc, hTc, hMT⟩ := ree_socle m hv hM hl
    exact reeNonLocalExt m hv M T hM hl hTM hTn hTs hTnc hTc hMT
  · unfold Subgroup.IsNonLocalIn at hl
    push_neg at hl
    obtain ⟨p, hp, P, hP, hPp, hMP⟩ := hl
    rcases ree_localRow m hv hM hp hP hPp hMP with h | h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr (Or.inl h)))

/-- **[Kl, Thm C] for ²G₂(q)**, both clauses: the max-cover rows and cyclic tori. -/
theorem reeMaxCoverExt : ReeMaxCover (ReeGroup m hv) m :=
  ⟨ree_max_cover_rows m hv, reeCyclicToriExt m hv⟩

/-- **Subgroup structure of the Ree groups**: `²G₂(3^(2m+1))`, `m ≥ 1`, carries `ReeStd`; from [Kl,
Thm C] (`reeMaxCoverExt`, with the tori cyclic) and AxiomMath/CFSG on TauCeti's carrier (`reeAx`,
`reeTorusFacts`, `reeThreeNormEven`). -/
theorem reeStdExt : Nonempty (ReeStd (ReeGroup m hv) m) :=
  haveI := (reeAx m hv).finite
  ⟨reeStd_of (reeAx m hv) (reeMaxCoverExt m hv)
    (TorusStd.of (reeTorusFacts m hv) (reeMaxCoverExt m hv).2) (reeThreeNormEven m hv)⟩

end CDCompact.ReeKleidman
