/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.NonLocal
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Eight
import CFSG.Walter.Ree.Cyclic

/-!
# The tori `q ± s + 1` of `²G₂(q)` are cyclic

Clause (II) of `ReeMaxCover`: on TauCeti's `²G₂(3^(2m+1))`, `m ≥ 1`, every commutative subgroup
`A` of order `q ± s + 1` (`q = 3^(2m+1)`, `s = 3^(m+1)`) is cyclic.

Route: `(q + s + 1)(q − s + 1) = q² − q + 1` (`tori_mul`), so every prime `p ∣ |A|` divides
`q² − q + 1`, and the Sylow `p`-subgroups of Axiom's matrix model are cyclic
(`CFSG.Walter.Ree.reeGamma_isCyclic_sylow`, through `ree_equiv_gamma`). Hence `A` is a Z-group; an
abelian Z-group is cyclic (Mathlib `IsZGroup`).
-/

open TauCeti CDCompact.RankOne CDCompact.ReeStdProof
open CFSG.LieType.Ree CFSG.LieType.Ree.ReeTag

namespace CDCompact.ReeKleidman

/-- `(q + s + 1)(q − s + 1) = q² − q + 1` for `q = 3^(2m+1)`, `s = 3^(m+1)`. -/
lemma tori_mul (m : ℕ) :
    (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) * (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) =
      (3 ^ (2 * m + 1)) ^ 2 - 3 ^ (2 * m + 1) + 1 := by
  have h1 : 3 ^ (m + 1) ≤ 3 ^ (2 * m + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h2 : 3 ^ (2 * m + 1) ≤ (3 ^ (2 * m + 1)) ^ 2 := Nat.le_self_pow (by norm_num) _
  zify [h1, h2]
  ring

/-- **The tori `q ± s + 1` of `²G₂(3^(2m+1))` are cyclic.** -/
theorem reeCyclicToriExt :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) (A : Subgroup (ReeGroup m hv)),
      (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) →
      (Nat.card A = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 ∨
        Nat.card A = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) → IsCyclic A := by
  intro m hv A hc hA
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI := charP_gf m
  obtain ⟨e⟩ := ree_equiv_gamma m hv
  have hK : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  haveI := finite_gamma hK
  haveI : Finite (ReeGroup m hv) := Finite.of_equiv _ e.symm.toEquiv
  have hdvd : Nat.card A ∣ Nat.card (GaloisField 3 (2 * m + 1)) ^ 2 -
      Nat.card (GaloisField 3 (2 * m + 1)) + 1 := by
    rw [hK, ← tori_mul m]
    rcases hA with h | h
    · rw [h]; exact Dvd.intro _ rfl
    · rw [h]; exact Dvd.intro_left _ rfl
  let ψ : A →* G2.reeGamma (GaloisField 3 (2 * m + 1)) m := e.toMonoidHom.comp A.subtype
  have hψ : Function.Injective ψ := e.injective.comp A.subtype_injective
  haveI : IsZGroup A := by
    refine ⟨fun p hp P => ?_⟩
    haveI : Fact p.Prime := ⟨hp⟩
    by_cases hpA : p ∣ Nat.card A
    · have hPp : IsPGroup p ((P : Subgroup A).map ψ) := P.isPGroup.map ψ
      obtain ⟨Q, hQ⟩ := hPp.exists_le_sylow
      haveI := CFSG.Walter.Ree.reeGamma_isCyclic_sylow m (one_le_of_valid hv) _ hK p
        (hpA.trans hdvd) Q
      exact isCyclic_of_injective
        ((Subgroup.inclusion hQ).comp
          ((P : Subgroup A).equivMapOfInjective ψ hψ).toMonoidHom)
        ((Subgroup.inclusion_injective hQ).comp (MulEquiv.injective _))
    · have h1 : Nat.card (P : Subgroup A) = 1 := by
        rw [P.card_eq_multiplicity, Nat.factorization_eq_zero_of_not_dvd hpA, pow_zero]
      haveI := (Nat.card_eq_one_iff_unique.mp h1).1
      exact isCyclic_of_subsingleton
  letI : CommGroup A :=
    { (inferInstance : Group A) with mul_comm := fun x y => Subtype.ext (hc x x.2 y y.2) }
  infer_instance

end CDCompact.ReeKleidman
