/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.U3EvenRep.GammaSlvMinus

/-!
# `U3EvenRep.gamma_slv`

For `x` of odd prime order `r`, split by `r ∣ q + 1` (`gs_plus`, §3.8.3 + §2) or not (`gs_minus`,
§3.8.2; the case `r ∣ (q² − q + 1)/d` has no vertex and is covered by both arguments, since every
vertex is classified by `gs_classify`).
-/

open CDCompact.RankOne

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G] {k : ℕ}

/-- **`U3EvenRep.gamma_slv`**. -/
theorem gamma_slv (S : U3EvenStd G k) :
    (∀ j, IsU3SubIndex k j → j = 1) → U3GammaConn {H : Subgroup G | Group.IsSolvable H} := by
  intro hall x hp hodd M M' hM heM hxM hM' heM' hxM'
  have hV : gsV x M := ⟨hM, heM, hxM⟩
  have hV' : gsV x M' := ⟨hM', heM', hxM'⟩
  by_cases hr : orderOf x ∣ 2 ^ k + 1
  · exact gs_plus S hall hp hodd hr hV hV'
  · exact gs_minus S hall hp hodd hr hV hV'

end CDCompact.U3EvenRep
