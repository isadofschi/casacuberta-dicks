/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.Unitary
import CFSG.Adapters.CatalogueFieldBridges.UnitarySU
import CFSG.LieType.Universal.Unitary.Clause0
import CFSG.ClassicalGroups.Unitary.Finite

/-!
# `lieRankTwoDataTwistedA`: parabolic data for `PSU_{r+1}(q)`, `r ≥ 3`

Let `K = 𝔽_{q²}` (`GaloisField p (2e)`, `q = p^e`), `n = r + 1 ≥ 4`.
* AxiomMath/CFSG identifies the TauCeti carrier of `²A_r(q)` with `SU_n(q)/Z`
  (`exists_twistedA_mulEquiv_centerQuotient_statedSU`; its prime power `q'` has the same
  characteristic and cardinality as `q`, hence `q' = q`), and proves `SU_n(q)` quasisimple
  (`isQuasisimple_statedSU_of_card`), so the carrier is simple.
* `StatedSU n q K = SUid σ n` for `σ = (x ↦ x^q)` (`SUid_eq_statedSU`), a unitary involution
  (`isUnitaryInvolution_unitaryInvolution`), and a Witt matrix exists for any `u, ω` with
  `σ(u)u = -1`, `σ(ω)ω = 1 ≠ ω` (`exists_wittMatrix_of`).
* We transport `LieRankTwo.unitaryPreData` along `SUid σ n ≃ StatedSU ↠ SU/Z ≃ carrier` and
  conclude with `RankTwoPreData.toData`: each `U_J` contains a transvection `tv(e₀, τ)` that is
  not central (`exists_mem_unitaryPreData_U_not_mem_center`), so its image is nontrivial.
-/

open TauCeti Matrix CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary
  CFSG.LieType.BorelTits

namespace CDCompact

/-- Parabolic data on any group isomorphic to `SU_n(q)/Z`, `n ≥ 4`. -/
theorem rankTwoParabolicData_of_statedSU {G : Type} [Group G] (K : Type) [Field K] [Fintype K]
    (p f : ℕ) [Fact p.Prime] [CharP K p] (hF : Nat.card K = (p ^ f) ^ 2) {n : ℕ} (hn : 4 ≤ n)
    (e : ↥(CFSG.Open.StatedSU n (p ^ f) K) ⧸ Subgroup.center ↥(CFSG.Open.StatedSU n (p ^ f) K)
      ≃* G) : Nonempty (RankTwoParabolicData G) := by
  have hQ := isQuasisimple_statedSU_of_card (F := K) hF (n := n) (by omega)
    (fun h => by simp only [Prod.mk.injEq] at h; omega)
  have : IsSimpleGroup (↥(CFSG.Open.StatedSU n (p ^ f) K) ⧸
      Subgroup.center ↥(CFSG.Open.StatedSU n (p ^ f) K)) := by
    exact hQ.1.2.1
  have : IsSimpleGroup G := e.symm.isSimpleGroup
  set σ := unitaryInvolution K p f
  have hσ : IsUnitaryInvolution σ := isUnitaryInvolution_unitaryInvolution hF
  obtain ⟨u, hu⟩ := hσ.exists_norm_neg_one
  obtain ⟨ω, hω, hω1⟩ := hσ.exists_norm_one_ne_one
  obtain ⟨P, hP⟩ := exists_wittMatrix_of σ (n := n) hu hω hω1
  let D := LieRankTwo.unitaryPreData hn P hP hσ
  let ψ := MulEquiv.subgroupCongr (SUid_eq_statedSU hF n)
  let f := e.toMonoidHom.comp ((QuotientGroup.mk' (Subgroup.center _)).comp ψ.toMonoidHom)
  have hf : Function.Surjective f :=
    e.surjective.comp ((QuotientGroup.mk'_surjective _).comp ψ.surjective)
  refine ⟨(D.map f hf).toData fun i h => ?_⟩
  obtain ⟨g, hgU, hgc⟩ := LieRankTwo.exists_mem_unitaryPreData_U_not_mem_center hn hP hσ
  have hmem : f g ∈ (D.map f hf).U i ⊔ (D.map f hf).V i :=
    Subgroup.mem_sup_left (Subgroup.mem_map_of_mem f (hgU i))
  rw [h] at hmem
  have hx := Subgroup.mem_bot.mp hmem
  simp only [f, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom] at hx
  apply hgc
  exact (MulEquivClass.apply_mem_center_iff ψ).mp
    ((QuotientGroup.eq_one_iff _).mp ((MulEquiv.map_eq_one_iff _).mp hx))

/-- The carrier of `²A_r(q)`, `r ≥ 3`, has `RankTwoParabolicData`. -/
theorem rankTwoParabolicData_twistedA {r : ℕ} {q : PrimePower}
    (hv : (LieTypeIndex.twistedA r q).Valid) (hr : r ≠ 2) :
    Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨_, hv⟩)) := by
  have h2 : 2 ≤ r :=
    LieTypeIndex.two_le_of_twistedA_inStandardRange ((LieTypeIndex.valid_iff _).mp hv).1
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  have he := q.exponent_pos
  let K := GaloisField q.p (2 * q.exponent)
  let : Fintype K := Fintype.ofFinite K
  have hF : Nat.card K = (q.p ^ q.exponent) ^ 2 := by
    rw [GaloisField.card _ _ (by omega), ← pow_mul, mul_comm]
  have hcard : Fintype.card K = (q.p ^ q.exponent) ^ 2 := by
    rw [← Nat.card_eq_fintype_card, hF]
  obtain ⟨q', hv', hp', hc', ⟨e⟩⟩ :=
    CFSG.Adapters.CatalogueFieldBridges.exists_twistedA_mulEquiv_centerQuotient_statedSU
      (m := r + 1) hcard (by omega) (fun h => by simp only [Prod.mk.injEq] at h; omega)
  have hchar : ringChar K = q.p := ringChar.eq K q.p
  have hq : q' = q := by
    have hp : q'.p = q.p := hp'.trans hchar
    refine PrimePower.ext hp ?_
    rw [PrimePower.card_def, hp] at hc'
    exact Nat.pow_right_injective q.prime_p.two_le hc'
  subst hq
  exact rankTwoParabolicData_of_statedSU K q'.p q'.exponent hF (by omega) e

/-- **`lieRankTwoDataTwistedA`**: every `²A_r(q)`, `r ≥ 3`, carries `RankTwoParabolicData`. -/
theorem lieRankTwoDataTwistedA :
    ∀ d : ValidLieTypeIndex, (match d.1 with | .twistedA _ _ => True | _ => False) →
      IsHigherRankIndex d → Nonempty (RankTwoParabolicData d.Group) := by
  rintro ⟨i, hv⟩ hA hd
  cases i <;> first | exact hA.elim | exact rankTwoParabolicData_twistedA hv hd

end CDCompact
