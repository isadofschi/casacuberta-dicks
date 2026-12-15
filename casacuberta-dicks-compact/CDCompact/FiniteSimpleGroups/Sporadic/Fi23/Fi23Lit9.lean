/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Lit8

/-!
# `Fi₂₃` in dimension `253`: literals and kernel equations, part 9/22

Literal packed matrices and the equations between words in them, all checked by `decide +kernel`
(about 52 matrix products in this part; the certificate is split into modules of at most 55
products to bound the memory of one module). The proof modules `Fi23Inv`, `Fi23Wit1`–`Fi23Wit4` use
these equations without further kernel computation.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

theorem Tyx_2_topeq : Tyx_2 = Ty_2 * Tx_2 * Ty_2⁻¹ * (Tx_2 ^ 5)⁻¹ := by decide +kernel

theorem Tyx_2_toph : Tyx_2 = 1 := by decide +kernel

theorem X1_dec_2 : X1 = Tx_2 * Tx_2 * Tx_2 := by decide +kernel

theorem X2_dec_2 : X2 = Hc_2_3 * Hc_2_1 * Hc_2_2 * Hc_2_3 * Hc_2_2 * Hc_2_3 * Tx_2 * Tx_2 * Tx_2 := by decide +kernel

theorem X3_dec_2 : X3 = Hc_2_1 * Hc_2_2 * Tx_2 * Tx_2 * Tx_2 := by decide +kernel

theorem X4_dec_2 : X4 = Hc_2_2 * Hc_2_3 * Hc_2_2 * Hc_2_3 * Hc_2_2 * Tx_2 * Tx_2 * Tx_2 := by decide +kernel

theorem X7_dec_2 : X7 = Ty_2 := by decide +kernel

theorem X8_dec_2 : X8 = Hc_2_4 * Hc_2_2 * Hc_2_5 * Hc_2_4 * Hc_2_2 * Hc_2_5 * Tx_2 * Tx_2 * Tx_2 := by decide +kernel

end CDCompact.Fi23253
