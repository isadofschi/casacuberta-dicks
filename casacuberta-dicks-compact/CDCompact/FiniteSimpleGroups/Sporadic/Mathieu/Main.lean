/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.StabM12
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.StabM24
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.A6

/-!
# The permutation facts about the Mathieu groups, proved

All six clauses on TauCeti's permutation models:
* `D11.isMultiplyPretransitive_four`, `D12.isMultiplyPretransitive_five`,
  `D24.isMultiplyPretransitive_five` (transversal lists + `coverCheck`);
* `exists_index_two_alternating` (`A₆` acting on the ten bisections of `Fin 6`);
* `stabilizer_M12_mulEquiv`, `stabilizer_inf_M24_mulEquiv` (`extendDomain` along offline
  bijections, onto by orders).
-/

namespace CDCompact

open TauCeti.Sporadic in
/-- **Mathieu groups, permutation facts**: `mathieuTransitivity` without the clause
`Stab(M₂₄, 0) ≅ M₂₃`. -/
theorem mathieuTransitivityPerm :
    MulAction.IsMultiplyPretransitive M11 (Fin 11) 4 ∧
    (∃ K : Subgroup (MulAction.stabilizer M11 (0 : Fin 11)),
      K.index = 2 ∧ Nonempty (K ≃* alternatingGroup (Fin 6))) ∧
    MulAction.IsMultiplyPretransitive M12 (Fin 12) 5 ∧
    Nonempty (MulAction.stabilizer M12 (0 : Fin 12) ≃* M11) ∧
    MulAction.IsMultiplyPretransitive M24 (Fin 24) 5 ∧
    Nonempty ((MulAction.stabilizer M24 (0 : Fin 24) ⊓ MulAction.stabilizer M24 (1 : Fin 24) :
      Subgroup M24) ≃* M22) :=
  ⟨Mathieu.D11.isMultiplyPretransitive_four, Mathieu.exists_index_two_alternating,
    Mathieu.D12.isMultiplyPretransitive_five, Mathieu.stabilizer_M12_mulEquiv,
    Mathieu.D24.isMultiplyPretransitive_five, Mathieu.stabilizer_inf_M24_mulEquiv⟩

end CDCompact
