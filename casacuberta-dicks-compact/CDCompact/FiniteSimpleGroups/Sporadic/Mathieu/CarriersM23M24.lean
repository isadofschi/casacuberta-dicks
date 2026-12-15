/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyThree
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.PermutationModel
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.StabM23
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.Main
import CDCompact.FiniteSimpleGroups.Sporadic.MathieuCarriers
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.Order
import Certificates.Certificate9121
import Certificates.Certificate9123

/-!
# `Stab(M₂₄, 0) ≅ M₂₃` and the `M₂₄` carrier

TauCeti's presentation groups `SporadicName.M23.Group`, `SporadicName.M24.Group` map onto the
permutation models `M23`, `M24` (`exists_surjective_M23`, `exists_surjective_M24`), which have
`10200960` and `244823040` elements (`card_M23`, `card_M24`). The upper bounds come from the
vendored AxiomMath/CFSG coset-enumeration certificates `Certificates.certificate9121` (`M₂₃`) and
`Certificates.certificate9123` (`M₂₄`): the presented groups are finite of at most these orders.
Both are kernel-checked (`decide`/`Eq.refl` on data read at elaboration time, no
`native_decide`). So the surjections are isomorphisms. Combined with
`Mathieu.stabilizer_M24_mulEquiv_M23` this gives `Stab_{M24}(0) ≅ M₂₃`.

Only the two upper-bound certificates are vendored: Axiom's own bridges
`Bridge.M23.nonempty_mulEquiv`/`Bridge.M24.nonempty_mulEquiv` also re-prove the lower bound
against Axiom's native models (relator certificates via `Kernel.Sporadic.MathieuRels`), which
TauCeti already provides.

## References

* M. Aschbacher, *Sporadic groups*, Cambridge Tracts in Mathematics 104, Cambridge University
  Press, 1994.
* [Griess] R. L. Griess, Jr., *Twelve sporadic groups*, Springer Monographs in Mathematics,
  Springer, 1998.
-/

namespace CDCompact

open TauCeti TauCeti.Sporadic

/-- A surjection from a finite group with at most `n` elements onto a group with `n` elements is
an isomorphism. -/
theorem nonempty_mulEquiv_of_surjective_of_card_le {G H : Type*} [Group G] [Group H] {n : ℕ}
    (hG : Finite G ∧ Nat.card G ≤ n) (f : G →* H) (hf : Function.Surjective f)
    (hH : Nat.card H = n) : Nonempty (G ≃* H) := by
  have := hG.1
  exact ⟨MulEquiv.ofBijective f (hf.bijective_of_nat_card_le (hH ▸ hG.2))⟩

/-- TauCeti's presentation group of `M₂₃` is its permutation model. -/
theorem nonempty_mulEquiv_M23 : Nonempty (SporadicName.M23.Group ≃* M23) := by
  obtain ⟨f, hf⟩ := exists_surjective_M23
  exact nonempty_mulEquiv_of_surjective_of_card_le Certificates.certificate9121 f hf card_M23

/-- **TauCeti's `M₂₄` presentation carrier is its permutation model** ([Atl]). Needed to apply
[OS02, Prop. E.3] (stated on the permutation models) to the CFSG carriers. -/
theorem m24CarrierIso : Nonempty (SporadicName.M24.Group ≃* M24) := by
  obtain ⟨f, hf⟩ := exists_surjective_M24
  exact nonempty_mulEquiv_of_surjective_of_card_le Certificates.certificate9123 f hf card_M24

/-- **`Stab(M₂₄, 0) ≅ M₂₃`** (TauCeti's presentation group). -/
theorem m24StabM23Iso :
    Nonempty (MulAction.stabilizer M24 (0 : Fin 24) ≃* TauCeti.SporadicName.M23.Group) := by
  obtain ⟨e⟩ := Mathieu.stabilizer_M24_mulEquiv_M23
  obtain ⟨e'⟩ := nonempty_mulEquiv_M23
  exact ⟨e.trans e'.symm⟩

/-- **Mathieu groups** ([Aschbacher, *Sporadic groups*, 18.9–10, 19.4], [Griess, 5.33, 6.18]), on
TauCeti's permutation models:
* `M₁₁ ≤ S₁₁` is `4`-transitive, and the stabilizer of a point (`M₁₀`) has an index-`2` subgroup
  isomorphic to `A₆`;
* `M₁₂ ≤ S₁₂` is `5`-transitive and the stabilizer of a point is isomorphic to `M₁₁`;
* `M₂₄ ≤ S₂₄` is `5`-transitive; a point stabilizer is isomorphic to `M₂₃` (TauCeti's
  presentation group) and a two-point stabilizer to `M₂₂ ≤ S₂₂`.

`5`-transitivity of `M_{n+1}` gives `4`-transitivity of the point stabilizer `M_n` on the
remaining points, which is the form used in [OS02, Prop. D.1]. Proof: the permutation clauses
`mathieuTransitivityPerm` and `m24StabM23Iso`. -/
theorem mathieuTransitivity :
    MulAction.IsMultiplyPretransitive M11 (Fin 11) 4 ∧
    (∃ K : Subgroup (MulAction.stabilizer M11 (0 : Fin 11)),
      K.index = 2 ∧ Nonempty (K ≃* alternatingGroup (Fin 6))) ∧
    MulAction.IsMultiplyPretransitive M12 (Fin 12) 5 ∧
    Nonempty (MulAction.stabilizer M12 (0 : Fin 12) ≃* M11) ∧
    MulAction.IsMultiplyPretransitive M24 (Fin 24) 5 ∧
    Nonempty (MulAction.stabilizer M24 (0 : Fin 24) ≃* TauCeti.SporadicName.M23.Group) ∧
    Nonempty ((MulAction.stabilizer M24 (0 : Fin 24) ⊓ MulAction.stabilizer M24 (1 : Fin 24) :
      Subgroup M24) ≃* M22) :=
  have h := mathieuTransitivityPerm
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, m24StabM23Iso, h.2.2.2.2.2⟩

/-- **TauCeti's Mathieu presentation carriers are the permutation models** for `M₁₂, M₂₂, M₂₄`
([Atl]; `M₁₁` is TauCeti's `TauCeti.Sporadic.M11.presentationEquiv`). -/
theorem mathieuCarrierIso :
    Nonempty (SporadicName.M12.Group ≃* M12) ∧ Nonempty (SporadicName.M22.Group ≃* M22) ∧
      Nonempty (SporadicName.M24.Group ≃* M24) :=
  ⟨m12CarrierIso, m22CarrierIso, m24CarrierIso⟩

end CDCompact
