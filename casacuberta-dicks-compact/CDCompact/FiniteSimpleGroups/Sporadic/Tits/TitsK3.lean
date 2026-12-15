/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Tits.TitsTab

/-!
# The Tits group: `K3` has no witness-free simple quotient

`K3 = ⟨X_k : k ≠ 3⟩` (in the adjoint group of type `F₄`) has the abelian series of `cert3`
(`TitsTab`). The certificate is checked on packed matrices (`eqT`) by one `decide +kernel` per
layer and part (normality, commutators), which keeps the kernel's memory low; then
`LayerCert.killTop_of_check`. Generated data.
-/

namespace CDCompact.Tits

open CFSG.Blueprint.Chevalley CFSG.LieType.Ree LayerCert

theorem cert3_mem : memOK (eqT tab) cert3 = true := by decide +kernel

theorem cert3_n1 : normOK (eqT tab) cert3 [] [26] = true := by decide +kernel

theorem cert3_c1 : commOK (eqT tab) cert3 [] [26] = true := by decide +kernel

theorem cert3_n2 : normOK (eqT tab) cert3 [26] [27, 28] = true := by decide +kernel

theorem cert3_c2 : commOK (eqT tab) cert3 [26] [27, 28] = true := by decide +kernel

theorem cert3_n3 : normOK (eqT tab) cert3 [26, 27, 28] [29] = true := by decide +kernel

theorem cert3_c3 : commOK (eqT tab) cert3 [26, 27, 28] [29] = true := by decide +kernel

theorem cert3_t4 : topOK cert3 [26, 27, 28, 29] [0, 1, 3] = true := by decide +kernel

theorem cert3_c4 : commOK (eqT tab) cert3 [26, 27, 28, 29] [0, 1, 3] = true := by decide +kernel

theorem cert3_check : check (eqT tab) cert3 = true := by
  refine check_of _ _ (Ls := [[26], [27, 28], [29], [0, 1, 3]]) rfl cert3_mem ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert3_n1 cert3_c1) ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert3_n2 cert3_c2) ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert3_n3 cert3_c3) ?_
  refine layersOK_cons _ _ (layerOK_of_top _ _ cert3_t4 cert3_c4) ?_
  decide +kernel

/-- `K3` is killed by every surjection onto a witness-free simple group. -/
theorem killTop_K3 {K : Type} [Field K] [CharP K 2] :
    KillTop ↥(span (vG K tab) cert3.gens) :=
  killTop_of_check (fun a b h => eqT_sound a b h) cert3 cert3_check

end CDCompact.Tits
