/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Tits.TitsCert

/-!
# Data of the four-subgroup family of the Tits group

Generated data (found with GAP and re-checked there). `tab` lists the letter words
(Axiom's `x i`, `n i`)
of the named elements: `0..3 = X1..X4`, `4..7 = g₀, g₁, z₁, z₂`, `8..11 = Z1..Z4`, then the
layer elements `Yj_k`. `cert j` is the abelian-layer certificate (`LayerCert.Cert`) of
`K_j = ⟨X_k : k ≠ j⟩`; `normF` gives `s X_i s⁻¹` (`s = g₀, g₁, z₁, z₂`) as words in the `X`'s.
-/

namespace CDCompact.Tits

open CFSG.LieType.Simplicity.TitsBits LayerCert

/-- The letter words of the named elements. -/
def tab : List (List Letter) := [
  -- 0 X1
  [.n 1, .n 2, .x 1, .n 1, .x 1, .x 2, .n 2, .n 1],
  -- 1 X2
  [.n 0, .x 3, .n 3, .x 0, .x 3, .n 0],
  -- 2 X3
  [.x 1, .x 2, .x 1, .x 2],
  -- 3 X4
  [.x 0, .x 3],
  -- 4 g0
  [.x 0, .x 3],
  -- 5 g1
  [.x 2, .x 1, .n 2, .x 1, .n 2],
  -- 6 z1
  [.n 0, .n 3],
  -- 7 z2
  [.n 1, .n 2, .n 1, .n 2],
  -- 8 Z1
  [.n 1, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .n 0, .n 1, .n 2, .x 1, .x 3, .n 2, .n 1, .n 0, .n 1, .n 2, .n 3, .n 2, .n 1, .n 2, .n 1],
  -- 9 Z2
  [.n 0, .n 3, .n 1, .n 2, .n 1, .n 2, .n 3, .x 2, .n 0, .x 1, .x 2, .x 1, .n 3, .n 0, .n 2, .n 1, .n 2, .n 1, .n 3, .n 0],
  -- 10 Z3
  [.n 1, .n 2, .n 1, .n 0, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .n 0, .n 2, .x 0, .n 0, .x 2, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .n 2, .n 0, .n 1, .n 2, .n 1],
  -- 11 Z4
  [.n 0, .n 3, .n 1, .n 2, .n 1, .n 2, .n 3, .n 0, .n 1, .n 2, .x 2, .n 1, .x 1, .n 1, .n 2, .n 1, .n 0, .n 3, .n 2, .n 1, .n 2, .n 1, .n 3, .n 0],
  -- 12 Y1_1
  [.n 1, .n 2, .n 1, .n 0, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .x 2, .x 0, .n 1, .n 2, .n 3, .n 2, .n 1, .n 2, .n 0, .n 1, .n 2, .n 1],
  -- 13 Y1_2
  [.x 0, .x 3, .x 1, .x 2, .x 1, .x 2, .x 0, .x 3, .x 1, .x 2, .x 1, .x 2],
  -- 14 Y1_3
  [.n 0, .x 1, .x 2, .x 3, .x 2, .x 1, .n 0, .x 2, .x 3, .x 1, .x 2, .x 1],
  -- 15 Y1_4
  [.n 0, .n 3, .x 3, .x 0],
  -- 16 Y2_1
  [.n 3, .x 2, .n 0, .x 1, .x 2, .x 1, .n 3, .n 0],
  -- 17 Y2_2
  [.n 0, .n 1, .n 3, .n 2, .n 1, .n 0, .x 3, .n 2, .x 1, .n 2, .x 3, .n 2, .x 1, .n 2, .n 0, .n 1, .n 2, .n 3, .n 1, .n 0],
  -- 18 Y2_3
  [.n 0, .n 1, .n 2, .n 3, .n 2, .n 1, .x 2, .x 0, .n 1, .n 2, .n 3, .n 2, .n 1, .n 0],
  -- 19 Y2_4
  [.n 1, .n 2, .n 1, .n 0, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .x 2, .x 0, .n 1, .n 2, .n 3, .n 2, .n 1, .n 2, .n 0, .n 1, .n 2, .n 1],
  -- 20 Y2_5
  [.n 1, .n 2, .n 1, .n 0, .x 3, .n 2, .x 1, .n 2, .x 3, .n 2, .x 1, .n 2, .n 0, .n 1, .n 2, .n 1],
  -- 21 Y2_6
  [.x 0, .x 3],
  -- 22 Y2_7
  [.x 1, .x 2, .x 1, .x 2, .x 0, .x 3, .x 1, .x 2, .x 1, .x 2],
  -- 23 Y2_8
  [.n 1, .x 2, .x 1, .x 2, .x 0, .x 3, .x 2, .x 1, .x 2, .n 1],
  -- 24 Y2_9
  [.n 1, .n 2, .n 1, .x 0, .n 3, .x 2, .n 1, .n 3, .n 2, .n 1],
  -- 25 Y2_10
  [.n 2, .n 1, .x 1, .n 2, .x 2, .n 1],
  -- 26 Y3_1
  [.n 1, .n 2, .n 1, .n 0, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .n 0, .n 2, .x 0, .n 0, .x 2, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .n 2, .n 0, .n 1, .n 2, .n 1],
  -- 27 Y3_2
  [.n 0, .x 3, .n 3, .x 0, .x 3, .n 0, .n 1, .n 2, .x 1, .n 1, .x 1, .x 2, .n 2, .n 1, .n 0, .x 3, .n 3, .x 0, .x 3, .n 0, .n 1, .n 2, .x 1, .n 1, .x 1, .x 2, .n 2, .n 1],
  -- 28 Y3_3
  [.x 0, .x 3, .n 0, .x 3, .n 3, .x 0, .x 3, .n 0, .n 1, .n 2, .x 1, .n 1, .x 1, .x 2, .n 2, .n 1, .n 0, .x 3, .n 3, .x 0, .x 3, .n 0, .x 0, .x 3, .n 1, .n 2, .x 1, .n 1, .x 1, .x 2, .n 2, .n 1],
  -- 29 Y3_4
  [.n 0, .n 3, .x 3, .x 0],
  -- 30 Y4_1
  [.n 0, .n 1, .n 2, .n 3, .n 2, .n 1, .n 0, .n 2, .n 3, .n 1, .n 2, .x 2, .n 2, .x 1, .n 1, .n 3, .n 2, .n 0, .n 1, .n 2, .n 3, .n 2, .n 1, .n 0],
  -- 31 Y4_2
  [.n 1, .n 2, .n 1, .n 0, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .n 0, .n 2, .x 0, .n 0, .x 2, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .n 2, .n 0, .n 1, .n 2, .n 1],
  -- 32 Y4_3
  [.n 0, .n 1, .n 3, .n 2, .x 2, .x 1, .n 1, .x 1, .n 2, .n 3, .n 1, .n 0],
  -- 33 Y4_4
  [.n 0, .n 1, .n 2, .n 3, .n 2, .n 1, .n 0, .n 2, .x 0, .n 0, .x 2, .n 2, .n 1, .n 2, .n 3, .n 2, .n 1, .n 0],
  -- 34 Y4_5
  [.n 1, .n 2, .n 1, .n 0, .n 2, .n 1, .n 3, .n 2, .x 2, .x 1, .n 1, .x 1, .n 2, .n 3, .n 1, .n 2, .n 0, .n 1, .n 2, .n 1],
  -- 35 Y4_6
  [.n 0, .x 3, .n 3, .x 0, .x 3, .n 0],
  -- 36 Y4_7
  [.x 2, .n 2, .x 1, .n 1, .n 2, .x 3, .n 0, .n 1, .x 1, .n 1, .n 3, .x 0, .n 0, .x 3, .n 2, .n 1, .x 1, .n 2, .x 2],
  -- 37 Y4_8
  [.x 2, .n 2, .n 1, .x 2, .n 2, .n 3, .n 0, .n 1, .x 1, .n 1, .x 0, .n 0, .x 3, .n 3, .n 2, .x 2, .n 1, .n 2, .x 2],
  -- 38 Y4_9
  [.n 1, .n 2, .n 1, .x 0, .n 3, .n 2, .x 2, .n 2, .n 3, .n 0, .x 0, .n 1, .n 2, .n 1],
  -- 39 Y4_10
  [.n 2, .n 1, .x 1, .n 2, .x 2, .n 1]
]

/-- `s X_i s⁻¹` as words in `X1..X4`, keyed by `(s, i)`. -/
def normF : List ((ℕ × ℕ) × List Tok) := [
  ((4, 0), [(0, false)]),
  ((4, 1), [(3, false), (1, false), (3, false)]),
  ((4, 2), [(3, false), (2, false), (3, false)]),
  ((4, 3), [(3, false)]),
  ((5, 0), [(0, false), (2, false), (0, false)]),
  ((5, 1), [(1, false)]),
  ((5, 2), [(2, false)]),
  ((5, 3), [(2, false), (0, false), (2, false), (3, false), (2, false), (0, false), (2, false)]),
  ((6, 0), [(3, false), (1, false), (0, false), (1, false), (3, false)]),
  ((6, 1), [(3, false)]),
  ((6, 2), [(1, false), (3, false), (2, false), (3, false), (1, false)]),
  ((6, 3), [(1, false)]),
  ((7, 0), [(2, false)]),
  ((7, 1), [(2, false), (0, false), (2, false), (0, false), (1, false), (0, false), (2, false), (0, false), (2, false)]),
  ((7, 2), [(0, false)]),
  ((7, 3), [(0, false), (2, false), (0, false), (2, false), (3, false), (2, false), (0, false), (2, false), (0, false)])]

/-- The abelian-layer certificate of `K1 = ⟨X_k : k ≠ 1⟩`. -/
def cert1 : Cert where
  gens := [1, 2, 3]
  layers := [[12], [13, 14], [15], [1, 2, 3]]
  cK := [
    (12, [(3, false), (2, false), (3, false), (2, false), (3, false), (1, false), (3, false), (2, false), (3, false), (2, false), (3, false), (1, false), (3, false), (2, false), (3, false), (2, false), (3, false), (1, false)]),
    (13, [(3, false), (2, false), (3, false), (2, false)]),
    (14, [(1, false), (3, false), (2, false), (3, false), (2, false), (1, false)]),
    (15, [(3, false), (1, false)])]
  cF := [
    ((1, 12), [(12, false)]),
    ((2, 12), [(12, false)]),
    ((3, 12), [(12, false)]),
    ((1, 13), [(14, false)]),
    ((2, 13), [(13, true)]),
    ((3, 13), [(13, true)]),
    ((1, 14), [(13, false)]),
    ((2, 14), [(14, true)]),
    ((3, 14), [(14, false), (13, true)]),
    ((1, 15), [(15, true)]),
    ((2, 15), [(15, false), (14, false)]),
    ((3, 15), [(15, true)])]
  cB := [
    ((1, 12), [(12, false)]),
    ((2, 12), [(12, false)]),
    ((3, 12), [(12, false)]),
    ((1, 13), [(14, false)]),
    ((2, 13), [(13, true)]),
    ((3, 13), [(13, true)]),
    ((1, 14), [(13, false)]),
    ((2, 14), [(14, true)]),
    ((3, 14), [(14, false), (13, true)]),
    ((1, 15), [(15, true)]),
    ((2, 15), [(15, false), (14, false)]),
    ((3, 15), [(15, true)])]
  cC := [
    ((13, 14), [(12, false)]),
    ((1, 2), []),
    ((1, 3), [(15, false)]),
    ((2, 3), [(13, true)])]

/-- The abelian-layer certificate of `K2 = ⟨X_k : k ≠ 2⟩`. -/
def cert2 : Cert where
  gens := [0, 2, 3]
  layers := [[16, 17, 18, 19, 20], [21, 22, 23, 24], [25], [0, 2, 3]]
  cK := [
    (16, [(2, false), (3, false), (2, false), (3, false), (2, false), (3, false), (2, false), (0, false), (2, false), (3, false), (2, false), (3, false), (2, false), (3, false), (2, false), (0, false)]),
    (17, [(3, false), (2, false), (3, false), (0, false), (2, false), (3, false), (0, false), (2, false), (3, false), (0, false), (2, false), (3, false), (0, false), (2, false), (0, false)]),
    (18, [(3, false), (2, false), (3, false), (2, false), (0, false), (2, false), (3, false), (2, false), (3, false), (0, false), (2, false), (3, false), (2, false), (0, false), (2, false), (3, false), (2, false), (0, false)]),
    (19, [(0, false), (2, false), (3, false), (2, false), (3, false), (0, false), (2, false), (3, false), (2, false), (3, false), (2, false), (3, false), (2, false), (0, false), (2, false), (3, false), (2, false), (0, false)]),
    (20, [(2, false), (0, false), (2, false), (3, false), (0, false), (2, false), (3, false), (2, false), (3, false), (2, false), (0, false), (2, false), (3, false), (2, false), (3, false), (2, false), (3, false), (0, false), (2, false), (0, false)]),
    (21, [(3, false)]),
    (22, [(2, false), (3, false), (2, false)]),
    (23, [(2, false), (0, false), (2, false), (3, false), (2, false), (0, false), (2, false)]),
    (24, [(0, false), (2, false), (0, false), (2, false), (3, false), (2, false), (0, false), (2, false), (0, false)]),
    (25, [(2, false), (0, false), (2, false), (0, false)])]
  cF := [
    ((0, 16), [(16, false)]),
    ((2, 16), [(16, false), (20, false), (17, false), (19, false)]),
    ((3, 16), [(16, false)]),
    ((0, 17), [(17, false)]),
    ((2, 17), [(17, false)]),
    ((3, 17), [(17, false)]),
    ((0, 18), [(18, false)]),
    ((2, 18), [(18, false), (20, false)]),
    ((3, 18), [(18, false)]),
    ((0, 19), [(16, false), (19, false)]),
    ((2, 19), [(19, false)]),
    ((3, 19), [(19, false)]),
    ((0, 20), [(16, false), (18, false), (20, false), (17, false)]),
    ((2, 20), [(20, false)]),
    ((3, 20), [(20, false), (17, false)]),
    ((0, 21), [(21, false)]),
    ((2, 21), [(22, false)]),
    ((3, 21), [(21, false)]),
    ((0, 22), [(21, false), (23, false), (21, false), (24, false), (21, false), (16, false), (22, false)]),
    ((2, 22), [(21, false)]),
    ((3, 22), [(21, false), (22, false), (21, false)]),
    ((0, 23), [(24, false)]),
    ((2, 23), [(21, false), (23, false), (21, false), (24, false), (21, false), (16, false), (22, false)]),
    ((3, 23), [(21, false), (23, false), (21, false)]),
    ((0, 24), [(23, false)]),
    ((2, 24), [(24, false)]),
    ((3, 24), [(21, false), (24, false), (21, false)]),
    ((0, 25), [(25, true)]),
    ((2, 25), [(25, true)]),
    ((3, 25), [(21, false), (25, false), (21, false)])]
  cB := [
    ((0, 16), [(16, false)]),
    ((2, 16), [(16, false), (20, false), (17, false), (19, false)]),
    ((3, 16), [(16, false)]),
    ((0, 17), [(17, false)]),
    ((2, 17), [(17, false)]),
    ((3, 17), [(17, false)]),
    ((0, 18), [(18, false)]),
    ((2, 18), [(18, false), (20, false)]),
    ((3, 18), [(18, false)]),
    ((0, 19), [(16, false), (19, false)]),
    ((2, 19), [(19, false)]),
    ((3, 19), [(19, false)]),
    ((0, 20), [(16, false), (18, false), (20, false), (17, false)]),
    ((2, 20), [(20, false)]),
    ((3, 20), [(20, false), (17, false)]),
    ((0, 21), [(21, false)]),
    ((2, 21), [(22, false)]),
    ((3, 21), [(21, false)]),
    ((0, 22), [(21, false), (23, false), (21, false), (24, false), (21, false), (16, false), (22, false)]),
    ((2, 22), [(21, false)]),
    ((3, 22), [(21, false), (22, false), (21, false)]),
    ((0, 23), [(24, false)]),
    ((2, 23), [(21, false), (23, false), (21, false), (24, false), (21, false), (16, false), (22, false)]),
    ((3, 23), [(21, false), (23, false), (21, false)]),
    ((0, 24), [(23, false)]),
    ((2, 24), [(24, false)]),
    ((3, 24), [(21, false), (24, false), (21, false)]),
    ((0, 25), [(25, true)]),
    ((2, 25), [(25, true)]),
    ((3, 25), [(21, false), (25, false), (21, false)])]
  cC := [
    ((16, 17), []),
    ((16, 18), []),
    ((16, 19), []),
    ((16, 20), []),
    ((17, 18), []),
    ((17, 19), []),
    ((17, 20), []),
    ((18, 19), []),
    ((18, 20), []),
    ((19, 20), []),
    ((21, 22), [(17, false), (19, false)]),
    ((21, 23), [(16, false), (18, false), (19, false)]),
    ((21, 24), [(18, false), (19, false)]),
    ((22, 23), [(16, false), (20, false)]),
    ((22, 24), [(18, false), (20, false), (19, false)]),
    ((23, 24), [(18, false), (17, false)]),
    ((0, 2), [(25, true)]),
    ((0, 3), []),
    ((2, 3), [(22, false), (21, false)])]

/-- The abelian-layer certificate of `K3 = ⟨X_k : k ≠ 3⟩`. -/
def cert3 : Cert where
  gens := [0, 1, 3]
  layers := [[26], [27, 28], [29], [0, 1, 3]]
  cK := [
    (26, [(3, false), (1, false), (3, false), (0, false), (1, false), (3, false), (0, false), (1, false), (3, false), (0, false), (1, false), (3, false), (0, false), (1, false), (3, false), (0, false), (1, false), (0, false)]),
    (27, [(1, false), (0, false), (1, false), (0, false)]),
    (28, [(3, false), (1, false), (0, false), (1, false), (3, false), (0, false)]),
    (29, [(3, false), (1, false)])]
  cF := [
    ((0, 26), [(26, false)]),
    ((1, 26), [(26, false)]),
    ((3, 26), [(26, false)]),
    ((0, 27), [(27, true)]),
    ((1, 27), [(27, true)]),
    ((3, 27), [(28, false)]),
    ((0, 28), [(28, true)]),
    ((1, 28), [(28, false), (27, true)]),
    ((3, 28), [(27, false)]),
    ((0, 29), [(29, false), (27, false)]),
    ((1, 29), [(29, true)]),
    ((3, 29), [(29, true)])]
  cB := [
    ((0, 26), [(26, false)]),
    ((1, 26), [(26, false)]),
    ((3, 26), [(26, false)]),
    ((0, 27), [(27, true)]),
    ((1, 27), [(27, true)]),
    ((3, 27), [(28, false)]),
    ((0, 28), [(28, true)]),
    ((1, 28), [(28, false), (27, true)]),
    ((3, 28), [(27, false)]),
    ((0, 29), [(29, false), (27, false)]),
    ((1, 29), [(29, true)]),
    ((3, 29), [(29, true)])]
  cC := [
    ((27, 28), [(26, false)]),
    ((0, 1), [(27, true)]),
    ((0, 3), []),
    ((1, 3), [(29, false)])]

/-- The abelian-layer certificate of `K4 = ⟨X_k : k ≠ 4⟩`. -/
def cert4 : Cert where
  gens := [0, 1, 2]
  layers := [[30, 31, 32, 33, 34], [35, 36, 37, 38], [39], [0, 1, 2]]
  cK := [
    (30, [(2, false), (1, false), (0, false), (2, false), (1, false), (0, false), (2, false), (1, false), (0, false), (2, false), (1, false), (0, false), (2, false), (1, false), (0, false)]),
    (31, [(2, false), (0, false), (2, false), (1, false), (0, false), (2, false), (1, false), (0, false), (2, false), (1, false), (0, false), (2, false), (0, false), (1, false), (0, false), (1, false), (0, false)]),
    (32, [(2, false), (0, false), (1, false), (0, false), (1, false), (0, false), (1, false), (0, false), (2, false), (0, false), (1, false), (0, false), (1, false), (0, false), (1, false), (0, false)]),
    (33, [(2, false), (1, false), (0, false), (1, false), (0, false), (2, false), (0, false), (1, false), (0, false), (2, false), (1, false), (0, false), (1, false), (0, false), (2, false), (0, false), (1, false), (0, false)]),
    (34, [(2, false), (0, false), (2, false), (1, false), (0, false), (1, false), (0, false), (1, false), (0, false), (2, false), (0, false), (1, false), (0, false), (1, false), (0, false), (2, false), (1, false), (0, false), (2, false), (0, false)]),
    (35, [(1, false)]),
    (36, [(0, false), (1, false), (0, false)]),
    (37, [(2, false), (0, false), (1, false), (0, false), (2, false)]),
    (38, [(2, false), (0, false), (2, false), (0, false), (1, false), (0, false), (2, false), (0, false), (2, false)]),
    (39, [(2, false), (0, false), (2, false), (0, false)])]
  cF := [
    ((0, 30), [(30, false)]),
    ((1, 30), [(30, false)]),
    ((2, 30), [(30, false)]),
    ((0, 31), [(31, false)]),
    ((1, 31), [(31, false)]),
    ((2, 31), [(32, false), (31, false)]),
    ((0, 32), [(32, false), (34, false), (30, false), (31, false)]),
    ((1, 32), [(32, false)]),
    ((2, 32), [(32, false)]),
    ((0, 33), [(33, false), (34, false)]),
    ((1, 33), [(33, false)]),
    ((2, 33), [(33, false)]),
    ((0, 34), [(34, false)]),
    ((1, 34), [(34, false), (30, false)]),
    ((2, 34), [(32, false), (33, false), (34, false), (30, false)]),
    ((0, 35), [(36, false)]),
    ((1, 35), [(35, false)]),
    ((2, 35), [(35, false)]),
    ((0, 36), [(35, false)]),
    ((1, 36), [(35, false), (36, false), (35, false)]),
    ((2, 36), [(37, false)]),
    ((0, 37), [(38, false), (33, false), (36, false), (35, false), (37, false)]),
    ((1, 37), [(35, false), (37, false), (35, false)]),
    ((2, 37), [(36, false)]),
    ((0, 38), [(38, false)]),
    ((1, 38), [(35, false), (38, false), (35, false)]),
    ((2, 38), [(38, false), (33, false), (36, false), (35, false), (37, false)]),
    ((0, 39), [(39, true)]),
    ((1, 39), [(35, false), (39, false), (35, false)]),
    ((2, 39), [(39, true)])]
  cB := [
    ((0, 30), [(30, false)]),
    ((1, 30), [(30, false)]),
    ((2, 30), [(30, false)]),
    ((0, 31), [(31, false)]),
    ((1, 31), [(31, false)]),
    ((2, 31), [(32, false), (31, false)]),
    ((0, 32), [(32, false), (34, false), (30, false), (31, false)]),
    ((1, 32), [(32, false)]),
    ((2, 32), [(32, false)]),
    ((0, 33), [(33, false), (34, false)]),
    ((1, 33), [(33, false)]),
    ((2, 33), [(33, false)]),
    ((0, 34), [(34, false)]),
    ((1, 34), [(34, false), (30, false)]),
    ((2, 34), [(32, false), (33, false), (34, false), (30, false)]),
    ((0, 35), [(36, false)]),
    ((1, 35), [(35, false)]),
    ((2, 35), [(35, false)]),
    ((0, 36), [(35, false)]),
    ((1, 36), [(35, false), (36, false), (35, false)]),
    ((2, 36), [(37, false)]),
    ((0, 37), [(38, false), (33, false), (36, false), (35, false), (37, false)]),
    ((1, 37), [(35, false), (37, false), (35, false)]),
    ((2, 37), [(36, false)]),
    ((0, 38), [(38, false)]),
    ((1, 38), [(35, false), (38, false), (35, false)]),
    ((2, 38), [(38, false), (33, false), (36, false), (35, false), (37, false)]),
    ((0, 39), [(39, true)]),
    ((1, 39), [(35, false), (39, false), (35, false)]),
    ((2, 39), [(39, true)])]
  cC := [
    ((30, 31), []),
    ((30, 32), []),
    ((30, 33), []),
    ((30, 34), []),
    ((31, 32), []),
    ((31, 33), []),
    ((31, 34), []),
    ((32, 33), []),
    ((32, 34), []),
    ((33, 34), []),
    ((35, 36), [(30, false), (31, false)]),
    ((35, 37), [(32, false), (30, false), (31, false)]),
    ((35, 38), [(33, false), (31, false)]),
    ((36, 37), [(32, false), (33, false), (30, false)]),
    ((36, 38), [(33, false), (34, false), (31, false)]),
    ((37, 38), [(33, false), (34, false), (30, false)]),
    ((0, 1), [(36, false), (35, false)]),
    ((0, 2), [(39, true)]),
    ((1, 2), [])]

end CDCompact.Tits
