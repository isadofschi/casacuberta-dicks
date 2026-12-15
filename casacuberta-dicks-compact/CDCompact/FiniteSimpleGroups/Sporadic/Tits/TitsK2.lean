/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Tits.TitsTab

/-!
# The Tits group: `K2` has no witness-free simple quotient

`K2 = ⟨X_k : k ≠ 2⟩` (in the adjoint group of type `F₄`) has the abelian series of `cert2`
(`TitsTab`). The certificate is checked on packed matrices (`eqT`) by one `decide +kernel` per
layer and part (normality, commutators), which keeps the kernel's memory low; then
`LayerCert.killTop_of_check`. Generated data.
-/

namespace CDCompact.Tits

open CFSG.Blueprint.Chevalley CFSG.LieType.Ree LayerCert

theorem cert2_mem : memOK (eqT tab) cert2 = true := by decide +kernel

theorem cert2_n1 : normOK (eqT tab) cert2 [] [16, 17, 18, 19, 20] = true := by decide +kernel

theorem cert2_c1 : commOK (eqT tab) cert2 [] [16, 17, 18, 19, 20] = true := by decide +kernel

theorem cert2_n2 : normOK (eqT tab) cert2 [16, 17, 18, 19, 20] [21, 22, 23, 24] = true := by decide +kernel

theorem cert2_c2 : commOK (eqT tab) cert2 [16, 17, 18, 19, 20] [21, 22, 23, 24] = true := by decide +kernel

theorem cert2_n3 : normOK (eqT tab) cert2 [16, 17, 18, 19, 20, 21, 22, 23, 24] [25] = true := by decide +kernel

theorem cert2_c3 : commOK (eqT tab) cert2 [16, 17, 18, 19, 20, 21, 22, 23, 24] [25] = true := by decide +kernel

theorem cert2_t4 : topOK cert2 [16, 17, 18, 19, 20, 21, 22, 23, 24, 25] [0, 2, 3] = true := by decide +kernel

theorem cert2_c4 : commOK (eqT tab) cert2 [16, 17, 18, 19, 20, 21, 22, 23, 24, 25] [0, 2, 3] = true := by decide +kernel

theorem cert2_check : check (eqT tab) cert2 = true := by
  refine check_of _ _ (Ls := [[16, 17, 18, 19, 20], [21, 22, 23, 24], [25], [0, 2, 3]]) rfl cert2_mem ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert2_n1 cert2_c1) ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert2_n2 cert2_c2) ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert2_n3 cert2_c3) ?_
  refine layersOK_cons _ _ (layerOK_of_top _ _ cert2_t4 cert2_c4) ?_
  decide +kernel

/-- `K2` is killed by every surjection onto a witness-free simple group. -/
theorem killTop_K2 {K : Type} [Field K] [CharP K 2] :
    KillTop ↥(span (vG K tab) cert2.gens) :=
  killTop_of_check (fun a b h => eqT_sound a b h) cert2 cert2_check

end CDCompact.Tits
