/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Tits.TitsTab

/-!
# The Tits group: `K4` has no witness-free simple quotient

`K4 = ⟨X_k : k ≠ 4⟩` (in the adjoint group of type `F₄`) has the abelian series of `cert4`
(`TitsTab`). The certificate is checked on packed matrices (`eqT`) by one `decide +kernel` per
layer and part (normality, commutators), which keeps the kernel's memory low; then
`LayerCert.killTop_of_check`. Generated data.
-/

namespace CDCompact.Tits

open CFSG.Blueprint.Chevalley CFSG.LieType.Ree LayerCert

theorem cert4_mem : memOK (eqT tab) cert4 = true := by decide +kernel

theorem cert4_n1 : normOK (eqT tab) cert4 [] [30, 31, 32, 33, 34] = true := by decide +kernel

theorem cert4_c1 : commOK (eqT tab) cert4 [] [30, 31, 32, 33, 34] = true := by decide +kernel

theorem cert4_n2 : normOK (eqT tab) cert4 [30, 31, 32, 33, 34] [35, 36, 37, 38] = true := by decide +kernel

theorem cert4_c2 : commOK (eqT tab) cert4 [30, 31, 32, 33, 34] [35, 36, 37, 38] = true := by decide +kernel

theorem cert4_n3 : normOK (eqT tab) cert4 [30, 31, 32, 33, 34, 35, 36, 37, 38] [39] = true := by decide +kernel

theorem cert4_c3 : commOK (eqT tab) cert4 [30, 31, 32, 33, 34, 35, 36, 37, 38] [39] = true := by decide +kernel

theorem cert4_t4 : topOK cert4 [30, 31, 32, 33, 34, 35, 36, 37, 38, 39] [0, 1, 2] = true := by decide +kernel

theorem cert4_c4 : commOK (eqT tab) cert4 [30, 31, 32, 33, 34, 35, 36, 37, 38, 39] [0, 1, 2] = true := by decide +kernel

theorem cert4_check : check (eqT tab) cert4 = true := by
  refine check_of _ _ (Ls := [[30, 31, 32, 33, 34], [35, 36, 37, 38], [39], [0, 1, 2]]) rfl cert4_mem ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert4_n1 cert4_c1) ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert4_n2 cert4_c2) ?_
  refine layersOK_cons _ _ (layerOK_of_norm _ _ cert4_n3 cert4_c3) ?_
  refine layersOK_cons _ _ (layerOK_of_top _ _ cert4_t4 cert4_c4) ?_
  decide +kernel

/-- `K4` is killed by every surjection onto a witness-free simple group. -/
theorem killTop_K4 {K : Type} [Field K] [CharP K 2] :
    KillTop ↥(span (vG K tab) cert4.gens) :=
  killTop_of_check (fun a b h => eqT_sound a b h) cert4 cert4_check

end CDCompact.Tits
