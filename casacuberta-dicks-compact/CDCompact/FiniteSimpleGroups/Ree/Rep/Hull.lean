/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.HullClaim

/-!
# `ReeRep.MpC_hull` and `ReeRep.MmC_hull` from `ReeStd`

Given the Claim (`HullClaim.claim`): `K` normalizes `E ≤ K` of order `8` and `|K| = 56`. Put
`K' = N_G(E)`, of order `168` (`syl2_nrm`), so `K < K'`. Every maximal `M ⊇ K` is a subfield
subgroup of subfield type (`IsReeSubfieldType`, `subfield_of_coatom`, which also excludes conjugates of `M2`), in which
`N_M(E)` has order `168` as well (`syl2_nrm` of `²G₂(q₀)`, resp. `base_nrm` for `PΓL₂(8)`), so
`N_G(E) = N_M(E) ≤ M`.

Only `ReeKleidman.reeStdExt` is used (for the subfield subgroups); `autPrimeIndexL2Sz` is not
needed.
-/

open Subgroup (conjugateBy)
open TauCeti
open scoped MatrixGroups

namespace CDCompact.ReeRep

open CDCompact.RankOne

variable {G : Type} [Group G] {m : ℕ}

/-- The hull statement for any `H` satisfying the intrinsic hypothesis `HullHyp`. -/
theorem hull_of (S : ReeStd G m) {H K : Subgroup G} (hH : HullHyp m H)
    (hHK : H < K) (hKt : K ≠ ⊤) (hKH : K ⊓ Subgroup.normalizer (H : Set G) = H) :
    ∃ K' : Subgroup G, K < K' ∧ ∀ M : Subgroup G, IsCoatom M → K ≤ M →
      K' ≤ M ∧ ∀ g : G, M ≠ conjugateBy g S.M2 := by
  have := S.finite
  obtain ⟨h56, E, hEK, hE8, hKE⟩ := claim m S H K hH hHK hKt hKH
  have h168 := S.syl2_nrm E hE8
  refine ⟨Subgroup.normalizer (E : Set G), lt_of_le_of_ne hKE fun h => by rw [← h, h56] at h168; omega, ?_⟩
  intro M hM hKM
  obtain ⟨hM2, j, -, -, ⟨hv, ⟨e⟩⟩ | ⟨rfl, L, hLle, hLn, hcard, -, ⟨eL⟩⟩⟩ :=
    subfield_of_coatom S hH hHK hKH hM hKM
  · refine ⟨?_, hM2⟩
    have hEM : E ≤ M := hEK.trans hKM
    obtain ⟨S'⟩ := ReeKleidman.reeStdExt j hv
    obtain ⟨ι, hι, hrange⟩ := Subgroup.exists_injective_range_eq_of_mulEquiv e
    have hEr : E ≤ ι.range := hrange ▸ hEM
    have hn := S'.syl2_nrm (E.comap ι) (by rw [Subgroup.card_comap_of_le_range ι hι hEr, hE8])
    rw [← hrange]
    exact nrm_le_range ι hι hEr (by rw [hn, h168])
  · refine ⟨?_, hM2⟩
    have hEM : E ≤ M := hEK.trans hKM
    obtain ⟨ι, hι, hrange⟩ := Subgroup.exists_injective_range_eq_of_mulEquiv (MulEquiv.refl M)
    have hEr : E ≤ ι.range := by rw [hrange]; exact hEM
    let L' : Subgroup M := L.subgroupOf M
    have hX : Nat.card M = 3 * Nat.card L' := by
      rw [Subgroup.card_subgroupOf_of_le hLle]; exact hcard
    let e' : L' ≃* PSL(2, GaloisField 2 3) := (Subgroup.subgroupOfEquivOfLe hLle).trans eL
    have hn := base_nrm L' hX e' (E.comap ι) (by rw [Subgroup.card_comap_of_le_range ι hι hEr, hE8])
    rw [← hrange]
    exact nrm_le_range ι hι hEr (by rw [hn, h168])

/-- `HullHyp` for a nontrivial subgroup of a torus. -/
lemma hullHyp_of_tor (S : ReeStd G m) {C : Subgroup G} (hCc : ∀ x ∈ C, ∀ y ∈ C, x * y = y * x)
    {H : Subgroup G} (hHC : H ≤ C) (hH : H ≠ ⊥) (hC : Nat.card C ∣ qq m) : HullHyp m H where
  ne_bot := hH
  comm x hx y hy := hCc x (hHC hx) y (hHC hy)
  dvd r _ hr := by
    have := S.finite
    exact (hr.trans (Subgroup.card_dvd_of_le hHC)).trans hC

/-- **`ReeRep.MpC_hull`** from `ReeStd`. -/
theorem mpCHull (S : ReeStd G m) :
    ∀ H K : Subgroup G, H ≠ ⊥ → H ≤ S.MpC → H < K → K ≠ ⊤ → K ⊓ S.Mp = H →
      ∃ K' : Subgroup G, K < K' ∧ ∀ M : Subgroup G, IsCoatom M → K ≤ M →
        K' ≤ M ∧ ∀ g : G, M ≠ conjugateBy g S.M2 := by
  intro H K hH hHC hHK hKt hKH
  have hHyp := hullHyp_of_tor S S.MpC_comm hHC hH (by rw [S.card_MpC, qq_eq]; exact dvd_mul_right _ _)
  exact hull_of S hHyp hHK hKt (by rw [S.Mp_normalizer H hHC hH]; exact hKH)

/-- **`ReeRep.MmC_hull`** from `ReeStd`. -/
theorem mmCHull (S : ReeStd G m) :
    ∀ H K : Subgroup G, H ≠ ⊥ → H ≤ S.MmC → H < K → K ≠ ⊤ → K ⊓ S.Mm = H →
      ∃ K' : Subgroup G, K < K' ∧ ∀ M : Subgroup G, IsCoatom M → K ≤ M →
        K' ≤ M ∧ ∀ g : G, M ≠ conjugateBy g S.M2 := by
  intro H K hH hHC hHK hKt hKH
  have hHyp := hullHyp_of_tor S S.MmC_comm hHC hH (by rw [S.card_MmC, qq_eq]; exact dvd_mul_left _ _)
  exact hull_of S hHyp hHK hKt (by rw [S.Mm_normalizer H hHC hH]; exact hKH)

/-- Sanity check: the two theorems have exactly the types of the `ReeRep` fields. -/
example (S : ReeStd G m) (R : ReeRep S) :
    ReeRep S := { R with MpC_hull := mpCHull S, MmC_hull := mmCHull S }

end CDCompact.ReeRep
