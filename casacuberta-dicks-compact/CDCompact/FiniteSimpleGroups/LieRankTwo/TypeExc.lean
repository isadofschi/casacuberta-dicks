/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.GraphFixed
import CDCompact.FiniteSimpleGroups.LieRankTwo.Transport
import CFSG.Adapters.CatalogueFieldBridges.Exceptional
import CFSG.Adapters.TauCetiExceptional.EvenBridgeF4
import CFSG.LieType.Simplicity.Exceptional
import CFSG.LieType.Simplicity.TrialityD4
import CFSG.LieType.Chevalley.GraphFixedFinitePerfect
import CFSG.LieType.Chevalley.GraphFixedCenterTrivial
import CFSG.VendorCompat.Exc.DerivedCentralQuotient

/-!
# `lieRankTwoDataExc`: exceptional groups `G₂, F₄, E₆, E₇, E₈, ³D₄, ²E₆`

Fix a valid index with prime power `q = p^e` and let `K = 𝔽_{q}` (untwisted) or
`K = 𝔽_{q^r}` (`r = 3` for `³D₄`, `r = 2` for `²E₆`, with `σ = (x ↦ x^q)`).
* **Untwisted.** AxiomMath/CFSG identifies the TauCeti carrier with
  `AdjointQuotient τ K = adjointGroup τ K / Z` (`untwistedBridge_*` for `p` odd,
  `untwistedBridgeEven_*` for `p = 2`), the centre is
  trivial (`center_adjointGroup_eq_bot`) and `adjointGroup τ K` is quasisimple
  (`isQuasisimple_g2_of_three_le_card`, `isQuasisimple_f4`, `isQuasisimple_adjointGroup_e6/e7`,
  `isQuasisimple_e8`). Then `nonempty_rankTwoParabolicData_adjointGroup` (`Chevalley.lean`).
* **Twisted.** The bridges identify the carrier with `[G^σ, G^σ]/Z` for
  `G^σ = twistedFixedGroup t K σ`; `[G^σ, G^σ] = graphFixedRootGroup t K σ`
  (`finite_fixed_root_group_perfect`) has trivial centre, so the carrier is
  `≅ graphFixedRootGroup t K σ`, which is simple (quasisimplicity of `[G^σ, G^σ]`:
  `isQuasisimple_derived_twistedFixedGroup_D4`, `isQuasisimple_derived_twistedFixedGroup`).
  Then `nonempty_rankTwoParabolicData_graphFixedRootGroup` (`GraphFixed.lean`).
* `F₄(2^f)`: `lieRankTwoDataF4Even` (even `F₄` bridge vendored from Axiom);
  `lieRankTwoDataExc` assembles.
-/

open TauCeti CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

namespace CDCompact

namespace LieRankTwo

/-- Parabolic data on any group isomorphic to `AdjointQuotient τ K`, `adjointGroup τ K`
quasisimple, `τ` with two distinct simple roots. -/
theorem rankTwoParabolicData_of_adjointQuotient {τ : Tag} {G : Type} [Group G] (q : PrimePower)
    (K : Type) [Field K] [Finite K] (hK : Nat.card K = q.card)
    (hQ : CFSG.IsQuasisimple (adjointGroup τ K)) (e : AdjointQuotient τ K ≃* G)
    (s t : Fin τ.rank) (hts : t ≠ s) : Nonempty (RankTwoParabolicData G) := by
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  have hZ : Subgroup.center ↥(adjointGroup τ K) = ⊥ := center_adjointGroup_eq_bot
  let eA : ↥(adjointGroup τ K) ≃* AdjointQuotient τ K :=
    ((QuotientGroup.quotientMulEquivOfEq hZ).trans QuotientGroup.quotientBot).symm
  have : IsSimpleGroup ↥(adjointGroup τ K) :=
    CFSG.LieType.Simplicity.isSimpleGroup_of_mulEquiv hQ eA
  obtain ⟨D⟩ := nonempty_rankTwoParabolicData_adjointGroup τ K
    (hK.trans (PrimePower.card_def q)) s t hts
  exact ⟨D.ofMulEquiv (eA.trans e)⟩

/-- Parabolic data on any group isomorphic to `[G^σ, G^σ]/Z`, `G^σ = twistedFixedGroup t K σ`,
`K = 𝔽_{q^{|t|}}`, `σ = (x ↦ x^q)`, when `[G^σ, G^σ]` is quasisimple. -/
theorem rankTwoParabolicData_of_derivedCentralQuotient (t : TwistTag) {G : Type} [Group G]
    (q : PrimePower) (K : Type) [Field K] [Finite K] [CharP K q.p]
    (hK : Nat.card K = q.card ^ t.order) (σ : K ≃+* K) (hσ : ∀ c, σ c = c ^ q.card)
    (hQ : CFSG.IsQuasisimple ↥⁅twistedFixedGroup t K σ.toRingHom, twistedFixedGroup t K σ.toRingHom⁆)
    (e : CFSG.Blueprint.DerivedCentralQuotient (twistedFixedGroup t K σ.toRingHom) ≃* G)
    (s u : Fin t.foldedTag.rank) (hus : u ≠ s) : Nonempty (RankTwoParabolicData G) := by
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  have hσ' : ∀ c, σ.toRingHom c = c ^ (q.p ^ q.exponent) := fun c => by
    rw [← PrimePower.card_def]; exact hσ c
  have hK' : Nat.card K = (q.p ^ q.exponent) ^ t.order := by rw [hK, PrimePower.card_def]
  have hperf := finite_fixed_root_group_perfect t q.prime_p q.exponent_pos K hK' σ.toRingHom hσ'
  have hZ := center_graphFixedRootGroup_eq_bot (t := t) (K := K) (σ := σ.toRingHom) σ.surjective
  obtain ⟨ψ⟩ := CFSG.LieType.SeitzGeneration.nonempty_derivedCentralQuotient_equiv
    (twistedFixedGroup t K σ.toRingHom) (graphFixedRootGroup t K σ.toRingHom) hperf.2.2.1 hZ
  have : IsSimpleGroup
      (CFSG.Blueprint.DerivedCentralQuotient (twistedFixedGroup t K σ.toRingHom)) :=
    CFSG.LieType.Simplicity.isSimpleGroup_of_mulEquiv hQ (MulEquiv.refl _)
  have : IsSimpleGroup ↥(graphFixedRootGroup t K σ.toRingHom) := ψ.symm.isSimpleGroup
  obtain ⟨D⟩ := nonempty_rankTwoParabolicData_graphFixedRootGroup t K σ q.p (t.order * q.exponent)
    (by rw [hK', ← pow_mul, mul_comm]) s u hus
  exact ⟨D.ofMulEquiv (ψ.symm.trans e)⟩

/-- `𝔽_{q^r}` (as `GaloisField p (r e)`) and its `q`-Frobenius `σ`. -/
theorem exists_frobenius (q : PrimePower) [Fact q.p.Prime] (r : ℕ) :
    ∃ σ : GaloisField q.p (r * q.exponent) ≃+* GaloisField q.p (r * q.exponent),
      ∀ c, σ c = c ^ q.card := by
  let K := GaloisField q.p (r * q.exponent)
  have : ExpChar K q.p := ExpChar.prime q.prime_p
  let φ := iterateFrobenius K q.p q.exponent
  have hφ : Function.Bijective φ := Finite.injective_iff_bijective.mp φ.injective
  exact ⟨RingEquiv.ofBijective φ hφ, fun c => by
    rw [RingEquiv.ofBijective_apply, iterateFrobenius_def, PrimePower.card_def]⟩

theorem card_galoisField (q : PrimePower) [Fact q.p.Prime] (r : ℕ) (hr : r ≠ 0) :
    Nat.card (GaloisField q.p (r * q.exponent)) = q.card ^ r := by
  have he := q.exponent_pos
  rw [GaloisField.card _ _ (Nat.mul_ne_zero hr (by omega)), PrimePower.card_def, ← pow_mul,
    mul_comm]

end LieRankTwo

open LieRankTwo CFSG.TauCetiBridge

/-- The untwisted exceptional carriers, given the bridge `AdjointQuotient τ 𝔽_q ≅ carrier` and
quasisimplicity of `adjointGroup τ 𝔽_q`. -/
theorem rankTwoParabolicData_untwistedExc {τ : Tag} (c : PrimePower → LieTypeIndex)
    {q : PrimePower} (hv : (c q).Valid)
    (hB : ∀ (K : Type) [Field K] [Finite K], Nat.card K = q.card →
      Nonempty (AdjointQuotient τ K ≃* ValidLieTypeIndex.Group ⟨c q, hv⟩))
    (hQ : ∀ (K : Type) [Field K] [Finite K], Nat.card K = q.card →
      CFSG.IsQuasisimple (adjointGroup τ K))
    (s t : Fin τ.rank) (hts : t ≠ s) :
    Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨c q, hv⟩)) := by
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  let K := GaloisField q.p (1 * q.exponent)
  have hK : Nat.card K = q.card := (card_galoisField q 1 one_ne_zero).trans (pow_one _)
  obtain ⟨e⟩ := hB K hK
  exact rankTwoParabolicData_of_adjointQuotient q K hK (hQ K hK) e s t hts

/-- The twisted exceptional carriers `³D₄`, `²E₆`, given the bridge. -/
theorem rankTwoParabolicData_twistedExc (t : TwistTag) (c : PrimePower → LieTypeIndex)
    {q : PrimePower} (hv : (c q).Valid) (hB : Even.TwistedBridgeAll t c)
    (hQ : ∀ (K : Type) [Field K] [Finite K] (σ : K →+* K), Nat.card K = q.card ^ t.order →
      (∀ x, σ x = x ^ q.card) →
      CFSG.IsQuasisimple ↥⁅twistedFixedGroup t K σ, twistedFixedGroup t K σ⁆)
    (s u : Fin t.foldedTag.rank) (hus : u ≠ s) :
    Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨c q, hv⟩)) := by
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  have hr : t.order ≠ 0 := by cases t <;> decide
  let K := GaloisField q.p (t.order * q.exponent)
  have hK : Nat.card K = q.card ^ t.order := card_galoisField q t.order hr
  obtain ⟨σ, hσ⟩ := exists_frobenius q t.order
  obtain ⟨e⟩ := hB q hv K hK σ.toRingHom hσ
  exact rankTwoParabolicData_of_derivedCentralQuotient t q K hK σ hσ (hQ K σ.toRingHom hK hσ) e
    s u hus

/-- **`F₄(2^f)`**: the even-characteristic `F₄` carrier, via Axiom's `untwistedBridgeEven_F4`
(vendored) and quasisimplicity of `adjointGroup F₄ K` (any finite `K`). -/
theorem lieRankTwoDataF4Even :
    ∀ d : ValidLieTypeIndex, (match d.1 with | .F4 q => q.p = 2 | _ => False) →
      Nonempty (RankTwoParabolicData d.Group) := by
  rintro ⟨i, hv⟩ h2
  cases i with
  | F4 q =>
    exact rankTwoParabolicData_untwistedExc LieTypeIndex.F4 hv
      (fun K _ _ hK => Even.untwistedBridgeEven_F4 q hv h2 K hK)
      (fun K _ _ _ => CFSG.LieType.Steinberg.Adjoint.isQuasisimple_f4 K)
      ⟨0, by decide⟩ ⟨1, by decide⟩ (by decide)
  | _ => exact (h2 : False).elim

/-- **`lieRankTwoDataExc`**: every valid `G₂, F₄, E₆, E₇, E₈, ³D₄, ²E₆` index carries
`RankTwoParabolicData`. -/
theorem lieRankTwoDataExc :
    ∀ d : ValidLieTypeIndex,
      (match d.1 with
        | .G2 _ | .F4 _ | .E6 _ | .E7 _ | .E8 _ | .trialityD4 _ | .twistedE6 _ => True
        | _ => False) →
      IsHigherRankIndex d → Nonempty (RankTwoParabolicData d.Group) := by
  rintro ⟨i, hv⟩ hm hd
  cases i with
  | G2 q =>
    have h3 : 3 ≤ q.card := by
      have := ((LieTypeIndex.valid_iff _).mp hv).1
      simpa [LieTypeIndex.inStandardRange_iff] using this
    exact rankTwoParabolicData_untwistedExc LieTypeIndex.G2 hv
      (fun K _ _ hK => by
        by_cases h2 : q.p = 2
        · exact Even.untwistedBridgeEven_G2 q hv h2 K hK
        · exact untwistedBridge_G2 q hv h2 K hK)
      (fun K _ _ hK => CFSG.LieType.Steinberg.Adjoint.isQuasisimple_g2_of_three_le_card K
        (hK ▸ h3))
      ⟨0, by decide⟩ ⟨1, by decide⟩ (by decide)
  | F4 q =>
    by_cases h2 : q.p = 2
    · exact lieRankTwoDataF4Even ⟨_, hv⟩ h2
    · exact rankTwoParabolicData_untwistedExc LieTypeIndex.F4 hv
        (fun K _ _ hK => untwistedBridge_F4 q hv h2 K hK)
        (fun K _ _ _ => CFSG.LieType.Steinberg.Adjoint.isQuasisimple_f4 K)
        ⟨0, by decide⟩ ⟨1, by decide⟩ (by decide)
  | E6 q =>
    exact rankTwoParabolicData_untwistedExc LieTypeIndex.E6 hv
      (fun K _ _ hK => by
        by_cases h2 : q.p = 2
        · exact Even.untwistedBridgeEven_E6 q hv h2 K hK
        · exact untwistedBridge_E6 q hv h2 K hK)
      (fun K _ _ _ => CFSG.LieType.Simplicity.isQuasisimple_adjointGroup_e6 K)
      ⟨0, by decide⟩ ⟨1, by decide⟩ (by decide)
  | E7 q =>
    exact rankTwoParabolicData_untwistedExc LieTypeIndex.E7 hv
      (fun K _ _ hK => by
        by_cases h2 : q.p = 2
        · exact Even.untwistedBridgeEven_E7 q hv h2 K hK
        · exact untwistedBridge_E7 q hv h2 K hK)
      (fun K _ _ _ => CFSG.LieType.Simplicity.isQuasisimple_adjointGroup_e7 K)
      ⟨0, by decide⟩ ⟨1, by decide⟩ (by decide)
  | E8 q =>
    exact rankTwoParabolicData_untwistedExc LieTypeIndex.E8 hv
      (fun K _ _ hK => by
        by_cases h2 : q.p = 2
        · exact Even.untwistedBridgeEven_E8 q hv h2 K hK
        · exact untwistedBridge_E8 q hv h2 K hK)
      (fun K _ _ _ => CFSG.LieType.Steinberg.Adjoint.isQuasisimple_e8 K)
      ⟨0, by decide⟩ ⟨1, by decide⟩ (by decide)
  | trialityD4 q =>
    exact rankTwoParabolicData_twistedExc TwistTag.D4 LieTypeIndex.trialityD4 hv
      (Even.twistedBridgeAll_of Twisted.twistedBridge_trialityD4
        Even.twistedBridgeEven_trialityD4)
      (fun K _ _ σ hK hσ => by
        have hq : 2 ≤ q.card := by
          rw [PrimePower.card_def]
          exact le_trans q.prime_p.two_le (Nat.le_self_pow (by have := q.exponent_pos; omega) _)
        exact CFSG.LieType.Steinberg.TwistedD4.isQuasisimple_derived_twistedFixedGroup_D4 σ hq
          hK hσ)
      ⟨0, by decide⟩ ⟨1, by decide⟩ (by decide)
  | twistedE6 q =>
    exact rankTwoParabolicData_twistedExc TwistTag.E6 LieTypeIndex.twistedE6 hv
      (Even.twistedBridgeAll_of Twisted.twistedBridge_twistedE6
        Even.twistedBridgeEven_twistedE6)
      (fun K _ _ σ hK hσ => by
        have hK2 : Nat.card K = q.card ^ 2 := hK
        have hθ : ∀ c, σ (σ c) = c := fun c => by
          rw [hσ, hσ, CFSG.LieType.Simplicity.pow_pow_card_sq hK2]
        have h2 : 2 ≤ q.card := by
          rw [PrimePower.card_def]
          exact le_trans q.prime_p.two_le (Nat.le_self_pow (by have := q.exponent_pos; omega) _)
        have h4 : 4 ≤ Nat.card K := by rw [hK2]; nlinarith
        exact CFSG.LieType.Simplicity.isQuasisimple_derived_twistedFixedGroup σ hθ h4)
      ⟨0, by decide⟩ ⟨1, by decide⟩ (by decide)
  | _ => exact (hm : False).elim

end CDCompact
