/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.Groups
import CFSG.LocalAnalysis.ComponentInitial.FieldNineAlternatingSix

/-!
# `A₆ ≅ PSL₂(9)` from the vendored AxiomMath/CFSG isomorphism `PSL₂(𝔽₉) ≅ A₆`

`CFSG.LocalAnalysis.ComponentInitial.unique_field_nine_projective_linear_alternating_six_isomorphism`
(vendored) gives `PSL₂(K) ≃* A₆` for every field `K` with nine elements.
-/

open scoped MatrixGroups

namespace CDCompact

/-- **`A₆ ≅ PSL₂(9)`**. Classical; used for the base case of
[OS02, Prop. E.3]. -/
theorem a6PSL29Iso :
    haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    Nonempty (alternatingGroup (Fin 6) ≃* PSL(2, GaloisField 3 2)) := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  letI : Fintype (GaloisField 3 2) := Fintype.ofFinite _
  have hK : Fintype.card (GaloisField 3 2) = 9 := by
    rw [← Nat.card_eq_fintype_card, GaloisField.card 3 2 (by norm_num)]; norm_num
  obtain ⟨φ⟩ := CFSG.LocalAnalysis.ComponentInitial.unique_field_nine_projective_linear_alternating_six_isomorphism
    (GaloisField 3 2) hK
  exact ⟨φ.symm⟩

end CDCompact
