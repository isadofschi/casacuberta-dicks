/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.ZeroAut
import CDCompact.FiniteSimpleGroups.Ree.Rep.NormEvenCases
import CDCompact.FiniteSimpleGroups.Ree.Rep.NormEvenBase
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Assembly

/-!
# `ReeRep.coatom_norm_even`

By strong induction on `m`, for every group `G` with `ReeStd G m`: every maximal subgroup `M` is
conjugate to `M1, M2, M3, Mp, Mm` (`NormEvenCases`), or of subfield type (`IsReeSubfieldType`).
For `q₀ = 3`, `M ≅ PΓL₂(8)` carries `L2FieldAutData` (`m5ZeroAut`) and `NormEvenBase`
applies; for `j ≥ 1`, `M ≅ ²G₂(3^(2j+1))`, `j < m`, and the statement for a `ReeStd` on
`ReeGroup j` (from `ReeKleidman.reeStdExt`) gives "every element of odd prime order has a
normalizer of even order" in `ReeGroup j`.
-/

open TauCeti CDCompact.RankOne

namespace CDCompact.ReeRep

variable {G : Type} [Group G] {m : ℕ}

/-- `²G₂(q)` is not cyclic of prime order. -/
lemma zpowers_ne_top [Finite G] (S : ReeStd G m) (x : G) (hp : (orderOf x).Prime) :
    Subgroup.zpowers x ≠ ⊤ := by
  intro h
  have hc : Nat.card G = orderOf x := by rw [← Nat.card_zpowers, h, Subgroup.card_top]
  have hq2 := Ree67.three_pow_mod_two (2 * m + 1)
  have hq1 := one_lt_q m
  have h2 : 2 ∣ Nat.card G := by
    rw [S.card_G]; exact Dvd.dvd.mul_left (by omega) _
  have h3 : 3 ∣ Nat.card G := by
    rw [S.card_G]
    exact Dvd.dvd.mul_right (Dvd.dvd.mul_right
      (dvd_pow (dvd_pow_self 3 (by omega)) (by norm_num)) _) _
  rw [hc] at h2 h3
  have e2 := (Nat.prime_dvd_prime_iff_eq Nat.prime_two hp).mp h2
  have e3 := (Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp h3
  omega

/-- **`coatom_norm_even` for every `ReeStd`** (any group `G`). -/
theorem coatomNormEvenAll (m : ℕ) :
    ∀ {G : Type} [Group G], ReeStd G m → ∀ M : Subgroup G, IsCoatom M → CoNE M := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro G _ S M hM
  have := S.finite
  rcases S.max_cover M hM with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ |
      ⟨j, hj, hcard, ⟨hv, ⟨e⟩⟩ | ⟨rfl, hP⟩⟩
  · exact (coNE_mapE (MulAut.conj g)).mpr (coNE_M1 S)
  · exact (coNE_mapE (MulAut.conj g)).mpr (coNE_M2 S)
  · exact (coNE_mapE (MulAut.conj g)).mpr (coNE_M3 S)
  · exact (coNE_mapE (MulAut.conj g)).mpr (coNE_Mp S)
  · exact (coNE_mapE (MulAut.conj g)).mpr (coNE_Mm S)
  · rw [coNE_iff]
    obtain ⟨S'⟩ := ReeKleidman.reeStdExt j hv
    have hlt : j < m := lt_of_reeSubIndex hj
    have := S'.finite
    exact normEvenGrp_of_equiv e
      (normEvenGrp_of_coatoms (ih j hlt S') (fun x hp => zpowers_ne_top S' x hp))
  · rw [coNE_iff]
    obtain ⟨D, -⟩ := m5ZeroAut S M hP
    exact normEvenGrp_pgaml D (by rw [hcard]; norm_num)

/-- **`ReeRep.coatom_norm_even`** for every `ReeStd` on `²G₂(3^(2m+1))`. -/
theorem coatomNormEven {m : ℕ}
    {hv : (LieTypeIndex.reeG2 m).Valid} (S : ReeStd (ReeGroup m hv) m) :
    ∀ M : Subgroup (ReeGroup m hv), IsCoatom M → ∀ x ∈ M, (orderOf x).Prime →
      Odd (orderOf x) → Even (Nat.card ↥(M ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set (ReeGroup m hv)))) :=
  fun M hM => coatomNormEvenAll m S M hM

end CDCompact.ReeRep
