/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file
`CFSG/LocalAnalysis/EvenBN/G2/Automorphisms.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Adapted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): the three Frobenius lemmas
copied unchanged into a standalone module; the instance `finite_ringEquiv_vendor` added.
-/
module

public import CFSG.LocalAnalysis.ComponentInitial.FieldFiniteAutomorphism
public import CFSG.LocalAnalysis.ComponentInitial.SuzukiTwoAAutomorphisms

/-! VENDOR shim: the three Frobenius lemmas of `CFSG.LocalAnalysis.EvenBN.G2.Automorphisms` (AxiomMath/CFSG
965a077, `CFSG/LocalAnalysis/EvenBN/G2/Automorphisms.lean`, section `Frobenius`, Apache-2.0), copied
verbatim, plus a `Finite (F ≃+* F)` instance. Upstream that module dominates about 4200 modules (G₂ BN-pair automorphism analysis);
`EvenF4AutomorphismNormalForm` needs only these lemmas. -/

public section

namespace CFSG.LocalAnalysis.EvenBN.G2

/-- Upstream this instance reached `EvenF4AutomorphismNormalForm` through the cut imports (e.g.
`GroupTheory.ABGDGroups.LinearStructure.finite_ringEquiv`); Mathlib has none. -/
instance finite_ringEquiv_vendor {F : Type*} [Semiring F] [Finite F] : Finite (F ≃+* F) :=
  Finite.of_injective (fun σ : F ≃+* F => (σ : F → F)) fun _ _ h => RingEquiv.ext (congrFun h)

section Frobenius

variable {K : Type} [Field K] [Finite K] [CharP K 2]

theorem frobeniusEquiv_pow_apply (k : ℕ) (c : K) : (frobeniusEquiv K 2 ^ k) c = c ^ 2 ^ k :=
  ComponentInitial.ringAut_pow_apply_of_sq (fun a => by
    rw [frobeniusEquiv_apply, frobenius_def]) k c

theorem orderOf_frobeniusEquiv {n : ℕ} (hK : Nat.card K = 2 ^ n) (hn : 1 ≤ n) :
    orderOf (frobeniusEquiv K 2) = n := by
  obtain ⟨σ, hσ, hord, -⟩ :=
    ComponentInitial.finite_field_automorphism_fixed_field_cardinality Nat.prime_two hn hK
  have : σ = frobeniusEquiv K 2 := RingEquiv.ext fun a => by
    rw [hσ, frobeniusEquiv_apply, frobenius_def]
  rwa [← this]

theorem exists_eq_frobeniusEquiv_pow {n : ℕ} (hK : Nat.card K = 2 ^ n) (hn : 1 ≤ n)
    (σ : K ≃+* K) : ∃ s < n, σ = frobeniusEquiv K 2 ^ s := by
  obtain ⟨s, hs, hσs, -⟩ := ComponentInitial.exists_frobenius_pow_eq hn hK σ
  exact ⟨s, hs, RingEquiv.ext fun c => by rw [hσs, frobeniusEquiv_pow_apply]⟩

end Frobenius

end CFSG.LocalAnalysis.EvenBN.G2
