/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Overgroup

/-!
# `Sz(q)` carries `SzSubgroupData`

Assembly of `RankOne.SzSubgroupData (TauCeti.suzukiGroup n) n` from the shared Suzuki library
`Shared/GroupTheory/Suzuki/`: `S, T, B, N` (S1, `Basic`/`Borel`), `Mp, Mm` (S2, `ToriData`),
`G0 n j` (S1, `Subfield`), Suzuki's subgroup theorem `subgroups` (S2, `Subgroups`), and
`overgroup`, `G0_R_over` (`Overgroup`).
-/

noncomputable section

namespace CDCompact

open CDCompact.Suzuki

/-- `SzSubgroupData` for `Sz(2^(2n+1))`, `n ≥ 1`. -/
def szSubgroupData {n : ℕ} (hn : 1 ≤ n) : RankOne.SzSubgroupData (TauCeti.suzukiGroup n) n where
  S := S n
  T := T n
  B := B n
  N := N n
  Mp := (toriData hn).Mp
  Mm := (toriData hn).Mm
  card_T := card_T
  card_B := card_B
  card_N := card_N hn
  T_le_B := T_le_B
  B_inf_N := B_inf_N hn
  subgroups := (toriData hn).subgroups hn
  G0 := G0 n
  card_G0_T := card_G0_T' hn
  card_G0_B := card_G0_B' hn
  card_G0_N := card_G0_N' hn
  G0_B_coatom := G0_B_coatom' hn
  G0_T_between := G0_T_between' hn
  G0_R_over := Suzuki.G0_R_over hn
  G0_normalizers := G0_normalizers' hn
  card_G0 := card_G0' hn
  G0_nonsolvable := G0_nonsolvable' hn
  B_solvable := B_solvable
  N_solvable := N_solvable hn
  overgroup := Suzuki.overgroup hn
  Mp_solvable := (toriData hn).Mp_solvable hn
  Mm_solvable := (toriData hn).Mm_solvable hn
  card_R := card_R' hn

/-- **Subgroup data of the Suzuki groups**: `Sz(2^(2n+1))` (`n ≥ 1`) carries
`SzSubgroupData`. -/
theorem szSubgroupDataExt :
    ∀ n : ℕ, 1 ≤ n → Nonempty (RankOne.SzSubgroupData (TauCeti.suzukiGroup n) n) :=
  fun _ hn => ⟨szSubgroupData hn⟩

end CDCompact

end
