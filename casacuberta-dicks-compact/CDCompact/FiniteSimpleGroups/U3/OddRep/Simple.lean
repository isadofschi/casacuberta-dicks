/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CFSG.Adapters.CatalogueFieldBridges.UnitarySU
import CFSG.LieType.Universal.Unitary.Clause0

/-!
# `U₃(q)`, `q` odd, is simple

AxiomMath/CFSG identifies the TauCeti carrier of `²A₂(q)` with `SU₃(q)/Z`
(`exists_twistedA_mulEquiv_centerQuotient_statedSU`, as in `LieRankTwo/TypeTwistedA`) and proves
`SU₃(q)` quasisimple for `q ≠ 2` (`isQuasisimple_statedSU_of_card`).
-/

open TauCeti CFSG.LieType.Universal.Unitary

namespace CDCompact.U3OddRep

open CDCompact.RankOne

/-- The carrier of `U₃(q)`, `q` odd, is a simple group. -/
theorem isSimpleGroup_u3Group (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid)
    (hp : q.p ≠ 2) : IsSimpleGroup (U3Group q hv) := by
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  have he := q.exponent_pos
  let K := GaloisField q.p (2 * q.exponent)
  let : Fintype K := Fintype.ofFinite K
  have hF : Nat.card K = (q.p ^ q.exponent) ^ 2 := by
    rw [GaloisField.card _ _ (by omega), ← pow_mul, mul_comm]
  have hcard : Fintype.card K = (q.p ^ q.exponent) ^ 2 := by
    rw [← Nat.card_eq_fintype_card, hF]
  have hne : ((3 : ℕ), q.p ^ q.exponent) ≠ (3, 2) := fun h => by
    simp only [Prod.mk.injEq, true_and] at h
    have hdvd : q.p ∣ 2 := h ▸ dvd_pow_self _ he.ne'
    exact hp ((Nat.prime_dvd_prime_iff_eq q.prime_p Nat.prime_two).mp hdvd)
  obtain ⟨q', hv', hp', hc', ⟨e⟩⟩ :=
    CFSG.Adapters.CatalogueFieldBridges.exists_twistedA_mulEquiv_centerQuotient_statedSU
      (m := 3) hcard le_rfl hne
  have hchar : ringChar K = q.p := ringChar.eq K q.p
  have hq : q' = q := by
    have hp : q'.p = q.p := hp'.trans hchar
    refine PrimePower.ext hp ?_
    rw [PrimePower.card_def, hp] at hc'
    exact Nat.pow_right_injective q.prime_p.two_le hc'
  subst hq
  have hQ := isQuasisimple_statedSU_of_card (F := K) hF (n := 3) le_rfl hne
  have : IsSimpleGroup (↥(CFSG.Open.StatedSU 3 (q'.p ^ q'.exponent) K) ⧸
      Subgroup.center ↥(CFSG.Open.StatedSU 3 (q'.p ^ q'.exponent) K)) := hQ.1.2.1
  exact e.symm.isSimpleGroup

end CDCompact.U3OddRep
