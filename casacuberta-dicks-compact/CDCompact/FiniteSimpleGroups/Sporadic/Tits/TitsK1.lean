/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Tits.TitsTab

/-!
# The Tits group: `K1` has no witness-free simple quotient

`K1 = ⟨X_k : k ≠ 1⟩` (in the adjoint group of type `F₄`) has the abelian series of `cert1`
(`TitsTab`). The certificate is checked on packed matrices (`eqT`) by one `decide +kernel` per
layer and part (normality, commutators), which keeps the kernel's memory low; then
`LayerCert.killTop_of_check`. Generated data.
-/

namespace CDCompact.Tits

open CFSG.Blueprint.Chevalley CFSG.LieType.Ree LayerCert

theorem cert1_mem : memOK (eqT tab) cert1 = true := by decide +kernel

theorem cert1_n1 : normOK (eqT tab) cert1 [] [12] = true := by decide +kernel

theorem cert1_c1 : commOK (eqT tab) cert1 [] [12] = true := by decide +kernel

theorem cert1_n2 : normOK (eqT tab) cert1 [12] [13, 14] = true := by decide +kernel

theorem cert1_c2 : commOK (eqT tab) cert1 [12] [13, 14] = true := by decide +kernel

theorem cert1_n3 : normOK (eqT tab) cert1 [12, 13, 14] [15] = true := by decide +kernel

theorem cert1_c3 : commOK (eqT tab) cert1 [12, 13, 14] [15] = true := by decide +kernel

theorem cert1_t4 : topOK cert1 [12, 13, 14, 15] [1, 2, 3] = true := by decide +kernel

theorem cert1_c4 : commOK (eqT tab) cert1 [12, 13, 14, 15] [1, 2, 3] = true := by decide +kernel

theorem cert1_check : check (eqT tab) cert1 = true := by
  refine check_of _ _ (Ls := [[12], [13, 14], [15], [1, 2, 3]]) rfl cert1_mem ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert1_n1 cert1_c1) ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert1_n2 cert1_c2) ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert1_n3 cert1_c3) ?_
  refine layersOK_cons _ _ (layerOK_of_top _ _ cert1_t4 cert1_c4) ?_
  decide +kernel

/-- `K1` is killed by every surjection onto a witness-free simple group. -/
theorem killTop_K1 {K : Type} [Field K] [CharP K 2] :
    KillTop ↥(span (vG K tab) cert1.gens) :=
  killTop_of_check (fun a b h => eqT_sound a b h) cert1 cert1_check

end CDCompact.Tits
