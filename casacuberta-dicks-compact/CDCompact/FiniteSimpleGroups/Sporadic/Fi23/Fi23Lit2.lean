/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Lit1

/-!
# `Fi₂₃` in dimension `253`: literals and kernel equations, part 2/22

Literal packed matrices and the equations between words in them, all checked by `decide +kernel`
(about 55 matrix products in this part; the certificate is split into modules of at most 55
products to bound the memory of one module). The proof modules `Fi23Inv`, `Fi23Wit1`–`Fi23Wit4` use
these equations without further kernel computation.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

theorem V2_eq : V2 = Cg * Cj := by decide +kernel

theorem normf_X1_V2 : X1 * V2 * X1⁻¹ = V2 := by decide +kernel

theorem normb_X1_V2 : X1⁻¹ * V2 * X1 = V2 := by decide +kernel

theorem normf_X2_V2 : X2 * V2 * X2⁻¹ = V2 := by decide +kernel

theorem normb_X2_V2 : X2⁻¹ * V2 * X2 = V2 := by decide +kernel

theorem normf_X3_V2 : X3 * V2 * X3⁻¹ = V2 := by decide +kernel

theorem normb_X3_V2 : X3⁻¹ * V2 * X3 = V2 := by decide +kernel

theorem normf_X4_V2 : X4 * V2 * X4⁻¹ = V2 := by decide +kernel

theorem normb_X4_V2 : X4⁻¹ * V2 * X4 = V2 := by decide +kernel

theorem normf_X7_V2 : X7 * V2 * X7⁻¹ = V2 * V2 := by decide +kernel

theorem normb_X7_V2 : X7⁻¹ * V2 * X7 = V2 * V2 := by decide +kernel

theorem normf_X8_V2 : X8 * V2 * X8⁻¹ = V2 := by decide +kernel

theorem normb_X8_V2 : X8⁻¹ * V2 * X8 = V2 := by decide +kernel

theorem normf_X9_V2 : X9 * V2 * X9⁻¹ = V2 := by decide +kernel

theorem normb_X9_V2 : X9⁻¹ * V2 * X9 = V2 := by decide +kernel

theorem normf_X10_V2 : X10 * V2 * X10⁻¹ = V2 * V2 := by decide +kernel

theorem normb_X10_V2 : X10⁻¹ * V2 * X10 = V2 * V2 := by decide +kernel

end CDCompact.Fi23253
