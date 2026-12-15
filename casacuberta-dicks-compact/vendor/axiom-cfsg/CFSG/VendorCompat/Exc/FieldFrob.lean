/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file
`CFSG/LieType/Chevalley/EvenExceptionalActorCoverage.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Adapted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): `exists_pow_two_pow_apply`
copied; the helper `ringAut_pow_apply_of_frob` written here in place of the upstream helper.
-/
module

public import CFSG.LocalAnalysis.ComponentInitial.FieldFiniteAutomorphism

/-! VENDOR shim: every automorphism of `𝔽_{2^f}` is a power of Frobenius, under the upstream name
`EvenExceptionalActorCoverage.exists_pow_two_pow_apply` (AxiomMath/CFSG 965a077,
`CFSG/LieType/Chevalley/EvenExceptionalActorCoverage.lean`, Apache-2.0). Upstream it sits in a module
whose imports reach the classification hub (about 9000 modules); `EvenDegree` needs only this lemma. -/

public section

namespace CFSG.LieType.Chevalley.EvenExceptionalActorCoverage

theorem ringAut_pow_apply_of_frob {K : Type*} [Field K] {p : ℕ} {φ : K ≃+* K}
    (hφ : ∀ c, φ c = c ^ p) (n : ℕ) (c : K) : (φ ^ n) c = c ^ (p ^ n) := by
  induction n with
  | zero => rw [pow_zero, RingAut.one_apply, pow_zero, pow_one]
  | succ n ih => rw [pow_succ', RingAut.mul_apply, ih, hφ, ← pow_mul, ← pow_succ]

theorem exists_pow_two_pow_apply {f : ℕ} (hf : 1 ≤ f) {K : Type} [Field K]
    (hK : Nat.card K = 2 ^ f) (δ : K ≃+* K) : ∃ j : ℕ, ∀ c, δ c = c ^ 2 ^ j := by
  obtain ⟨fr, hfr, hord, hzp, -⟩ :=
    CFSG.LocalAnalysis.ComponentInitial.finite_field_automorphism_fixed_field_cardinality
      Nat.prime_two hf hK
  have hδ : δ ∈ Subgroup.zpowers fr := by rw [hzp]; exact Subgroup.mem_top δ
  have hfin : IsOfFinOrder fr := orderOf_pos_iff.mp (by rw [hord]; omega)
  obtain ⟨j, hj⟩ := (hfin.mem_powers_iff_mem_zpowers).mpr hδ
  exact ⟨j, fun c => by rw [← hj, ringAut_pow_apply_of_frob hfr j]⟩

end CFSG.LieType.Chevalley.EvenExceptionalActorCoverage
