/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThWit4L1

/-!
# `Th` in dimension `248`: literals of `ThWit4`, part 2/2

Literal matrices and equations checked by `decide +kernel` for `ThWit4` (split into modules of
about 450 products to bound the memory of one module).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Th248

open TauCeti

theorem W4.nfeq2_X3_y412 : X3 * Y_4_1_2 * X3⁻¹ = Y_4_1_2 := by decide +kernel

theorem W4.nfeq2_X3_y413 : X3 * Y_4_1_3 * X3⁻¹ = Y_4_1_3 := by decide +kernel

theorem W4.nfeq2_X3_y414 : X3 * Y_4_1_4 * X3⁻¹ = Y_4_1_4 := by decide +kernel

theorem W4.nfeq2_X3_y421 : X3 * Y_4_2_1 * X3⁻¹ = Y_4_2_1 := by decide +kernel

theorem W4.nfeq2_X3_y422 : X3 * Y_4_2_2 * X3⁻¹ = Y_4_2_2 := by decide +kernel

theorem W4.nfeq2_X3_y423 : X3 * Y_4_2_3 * X3⁻¹ = Y_4_2_3 := by decide +kernel

theorem W4.nfeq2_X3_y424 : X3 * Y_4_2_4 * X3⁻¹ = Y_4_2_4 := by decide +kernel

theorem W4.nfeq2_X3_y425 : X3 * Y_4_2_5 * X3⁻¹ = Y_4_2_5 := by decide +kernel

theorem W4.nfeq2_X4_y411 : X4 * Y_4_1_1 * X4⁻¹ = Y_4_1_1 := by decide +kernel

theorem W4.nfeq2_X4_y412 : X4 * Y_4_1_2 * X4⁻¹ = Y_4_1_1 * Y_4_1_3 := by decide +kernel

theorem W4.nfeq2_X4_y413 : X4 * Y_4_1_3 * X4⁻¹ = Y_4_1_1 * Y_4_1_2 := by decide +kernel

theorem W4.nfeq2_X4_y414 : X4 * Y_4_1_4 * X4⁻¹ = Y_4_1_1 * Y_4_1_4 := by decide +kernel

theorem W4.nfeq2_X4_y421 : X4 * Y_4_2_1 * X4⁻¹ = Y_4_2_2 * Y_4_2_3⁻¹ := by decide +kernel

theorem W4.nfeq2_X4_y422 : X4 * Y_4_2_2 * X4⁻¹ = Y_4_2_2 := by decide +kernel

theorem W4.nfeq2_X4_y423 : X4 * Y_4_2_3 * X4⁻¹ = Y_4_2_2 * Y_4_2_1 := by decide +kernel

theorem W4.nfeq2_X4_y424 : X4 * Y_4_2_4 * X4⁻¹ = Y_4_2_2 * Y_4_2_1 * Y_4_2_3 * Y_4_2_5 := by decide +kernel

theorem W4.nfeq2_X4_y425 : X4 * Y_4_2_5 * X4⁻¹ = Y_4_2_1 * Y_4_2_4 * Y_4_2_2 * Y_4_2_3⁻¹ := by decide +kernel

theorem W4.nbeq2_X1_y411 : X1⁻¹ * Y_4_1_1 * X1 = Y_4_1_3 := by decide +kernel

theorem W4.nbeq2_X1_y412 : X1⁻¹ * Y_4_1_2 * X1 = Y_4_1_1 := by decide +kernel

theorem W4.nbeq2_X1_y413 : X1⁻¹ * Y_4_1_3 * X1 = Y_4_1_1 * Y_4_1_2 := by decide +kernel

theorem W4.nbeq2_X1_y414 : X1⁻¹ * Y_4_1_4 * X1 = Y_4_1_4 := by decide +kernel

theorem W4.nbeq2_X1_y421 : X1⁻¹ * Y_4_2_1 * X1 = Y_4_2_1 := by decide +kernel

theorem W4.nbeq2_X1_y422 : X1⁻¹ * Y_4_2_2 * X1 = Y_4_2_2 := by decide +kernel

theorem W4.nbeq2_X1_y423 : X1⁻¹ * Y_4_2_3 * X1 = Y_4_2_1 * Y_4_2_5 := by decide +kernel

theorem W4.nbeq2_X1_y424 : X1⁻¹ * Y_4_2_4 * X1 = Y_4_2_1 * Y_4_2_3 := by decide +kernel

theorem W4.nbeq2_X1_y425 : X1⁻¹ * Y_4_2_5 * X1 = Y_4_1_3 * Y_4_2_1 * Y_4_2_2 * Y_4_2_3 * Y_4_2_4 := by decide +kernel

theorem W4.nbeq2_X2_y411 : X2⁻¹ * Y_4_1_1 * X2 = Y_4_1_1 := by decide +kernel

theorem W4.nbeq2_X2_y412 : X2⁻¹ * Y_4_1_2 * X2 = Y_4_1_2 := by decide +kernel

theorem W4.nbeq2_X2_y413 : X2⁻¹ * Y_4_1_3 * X2 = Y_4_1_3 := by decide +kernel

theorem W4.nbeq2_X2_y414 : X2⁻¹ * Y_4_1_4 * X2 = Y_4_1_4 := by decide +kernel

theorem W4.nbeq2_X2_y421 : X2⁻¹ * Y_4_2_1 * X2 = Y_4_2_1 := by decide +kernel

theorem W4.nbeq2_X2_y422 : X2⁻¹ * Y_4_2_2 * X2 = Y_4_1_4 * Y_4_2_2 := by decide +kernel

theorem W4.nbeq2_X2_y423 : X2⁻¹ * Y_4_2_3 * X2 = Y_4_2_3⁻¹ := by decide +kernel

theorem W4.nbeq2_X2_y424 : X2⁻¹ * Y_4_2_4 * X2 = Y_4_1_2 * Y_4_1_4 * Y_4_2_4 := by decide +kernel

theorem W4.nbeq2_X2_y425 : X2⁻¹ * Y_4_2_5 * X2 = Y_4_1_3 * Y_4_1_4 * Y_4_2_5 := by decide +kernel

theorem W4.nbeq2_X3_y411 : X3⁻¹ * Y_4_1_1 * X3 = Y_4_1_1 := by decide +kernel

theorem W4.nbeq2_X3_y412 : X3⁻¹ * Y_4_1_2 * X3 = Y_4_1_2 := by decide +kernel

theorem W4.nbeq2_X3_y413 : X3⁻¹ * Y_4_1_3 * X3 = Y_4_1_3 := by decide +kernel

theorem W4.nbeq2_X3_y414 : X3⁻¹ * Y_4_1_4 * X3 = Y_4_1_4 := by decide +kernel

theorem W4.nbeq2_X3_y421 : X3⁻¹ * Y_4_2_1 * X3 = Y_4_2_1 := by decide +kernel

theorem W4.nbeq2_X3_y422 : X3⁻¹ * Y_4_2_2 * X3 = Y_4_2_2 := by decide +kernel

theorem W4.nbeq2_X3_y423 : X3⁻¹ * Y_4_2_3 * X3 = Y_4_2_3 := by decide +kernel

theorem W4.nbeq2_X3_y424 : X3⁻¹ * Y_4_2_4 * X3 = Y_4_2_4 := by decide +kernel

theorem W4.nbeq2_X3_y425 : X3⁻¹ * Y_4_2_5 * X3 = Y_4_2_5 := by decide +kernel

theorem W4.nbeq2_X4_y411 : X4⁻¹ * Y_4_1_1 * X4 = Y_4_1_1 := by decide +kernel

theorem W4.nbeq2_X4_y412 : X4⁻¹ * Y_4_1_2 * X4 = Y_4_1_1 * Y_4_1_3 := by decide +kernel

theorem W4.nbeq2_X4_y413 : X4⁻¹ * Y_4_1_3 * X4 = Y_4_1_1 * Y_4_1_2 := by decide +kernel

theorem W4.nbeq2_X4_y414 : X4⁻¹ * Y_4_1_4 * X4 = Y_4_1_1 * Y_4_1_4 := by decide +kernel

theorem W4.nbeq2_X4_y421 : X4⁻¹ * Y_4_2_1 * X4 = Y_4_2_2 * Y_4_2_3 := by decide +kernel

theorem W4.nbeq2_X4_y422 : X4⁻¹ * Y_4_2_2 * X4 = Y_4_2_2 := by decide +kernel

theorem W4.nbeq2_X4_y423 : X4⁻¹ * Y_4_2_3 * X4 = Y_4_2_1 * Y_4_2_2 := by decide +kernel

theorem W4.nbeq2_X4_y424 : X4⁻¹ * Y_4_2_4 * X4 = Y_4_2_1 * Y_4_2_3 * Y_4_2_5 * Y_4_2_2 := by decide +kernel

theorem W4.nbeq2_X4_y425 : X4⁻¹ * Y_4_2_5 * X4 = Y_4_2_2 * Y_4_2_1 * Y_4_2_4 * Y_4_2_3 := by decide +kernel

end CDCompact.Th248
