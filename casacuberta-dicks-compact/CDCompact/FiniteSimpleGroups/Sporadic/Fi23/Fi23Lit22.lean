/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Lit21

/-!
# `Fi₂₃` in dimension `253`: literals and kernel equations, part 22/22

Literal packed matrices and the equations between words in them, all checked by `decide +kernel`
(about 54 matrix products in this part; the certificate is split into modules of at most 55
products to bound the memory of one module). The proof modules `Fi23Inv`, `Fi23Wit1`–`Fi23Wit4` use
these equations without further kernel computation.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

theorem Tyx_4_topeq : Tyx_4 = Ty_4 * Tx_4 * Ty_4⁻¹ * (Tx_4 ^ 1)⁻¹ := by decide +kernel

theorem Tyx_4_toph : Tyx_4 = 1 := by decide +kernel

theorem X1_dec_4 : X1 = Tx_4 := by decide +kernel

theorem X2_dec_4 : X2 = Hc_4_3 * Hc_4_1 * Hc_4_2 * Hc_4_3 * Hc_4_2 * Hc_4_3 * Tx_4 := by decide +kernel

theorem X3_dec_4 : X3 = Hc_4_1 * Hc_4_2 * Tx_4 := by decide +kernel

theorem X4_dec_4 : X4 = Hc_4_2 * Hc_4_3 * Hc_4_2 * Hc_4_3 * Hc_4_2 * Tx_4 := by decide +kernel

theorem X5_dec_4 : X5 = Hc_4_3 * Hc_4_2 * Hc_4_4 * Hc_4_3 * Hc_4_2 * Hc_4_4 * Tx_4 := by decide +kernel

theorem X6_dec_4 : X6 = Hc_4_4 * Hc_4_2 * Hc_4_5 * Hc_4_4 * Hc_4_2 * Hc_4_5 * Tx_4 := by decide +kernel

theorem X7_dec_4 : X7 = Hc_4_5 * Hc_4_2 * Hc_4_6 * Hc_4_5 * Hc_4_2 * Hc_4_6 * Tx_4 := by decide +kernel

theorem X8_dec_4 : X8 = Ty_4 := by decide +kernel

end CDCompact.Fi23253
