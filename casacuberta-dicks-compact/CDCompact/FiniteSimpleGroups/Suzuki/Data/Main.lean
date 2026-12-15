/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Intersections
import CDCompact.FiniteSimpleGroups.Suzuki.Between
import CDCompact.FiniteSimpleGroups.Data.OSListData
import CDCompact.FiniteSimpleGroups.Data.Groups
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Eleven
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Basic
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyThree
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.PermutationModel

/-!
# `suzukiDataExt` proved

For `k ≥ 1`, `Sz(q) = TauCeti.suzukiGroup k` (`q = 2^(2k+1)`, `r = 2^(k+1)`) carries
`OSExamples.SuzukiData` with
* `B, S, T, N, ρ` the Borel level of `Shared/GroupTheory/Suzuki/{Basic,Borel}` (S1),
* `M₊ = N(A₊)`, `M₋ = N(A₋)` for the anisotropic tori of `toriData` (S2), the `ρ` rows
  `exists_MpR`/`exists_MmR`, `M_C4_inside`, `rho_above`, `sigma_above` (S2),
* `core` from `CDCompact.Suzuki.osGroupCore` (`Suzuki/Intersections.lean`: P3's `SolvList`
  and `InterList` for `suzMax B N M₊ M₋`, `suzCands T ρ`).
-/

open Subgroup
open CDCompact.Suzuki

namespace CDCompact.Suzuki

/-- **`Sz(2^(2n+1))` carries `SuzukiData`** (`n ≥ 1`). -/
theorem nonempty_suzukiData {n : ℕ} (hn : 1 ≤ n) :
    Nonempty (OSExamples.SuzukiData (G n) (2 ^ (2 * n + 1)) (2 ^ (n + 1))) := by
  let D := toriData hn
  obtain ⟨MpR, hMpR, hρp, hcp⟩ := D.exists_MpR hn
  obtain ⟨MmR, hMmR, hρm, hcm⟩ := D.exists_MmR hn
  exact ⟨{
    B := B n
    S := S n
    T := T n
    N := N n
    Mp := D.Mp
    Mm := D.Mm
    ρ := ρ n
    card_B := card_B
    card_S := card_S
    card_T := card_T
    card_N := card_N hn
    card_Mp := D.card_Mp hn
    card_Mm := D.card_Mm hn
    order_ρ := orderOf_ρ
    S_le_B := S_le_B
    T_le_B := T_le_B
    ρ_mem_S := ρ_mem_S
    normalizer_T := rfl
    normalizer_sq := normalizer_sq hn
    normalizer_ρ_le := normalizer_ρ_le hn
    ρ_lt_normalizer := ρ_lt_normalizer hn
    B_inf_N := B_inf_N hn
    N_unique := N_unique hn
    hallT := hallT hn
    coprime_p := coprime_p n
    coprime_m := coprime_m n
    MpR := MpR
    MmR := MmR
    MpR_conj := hMpR
    MmR_conj := hMmR
    ρ_mem_MpR := hρp
    ρ_mem_MmR := hρm
    MpR_cent := hcp
    MmR_cent := hcm
    M_C4_inside := D.M_C4_inside hn
    rho_above := D.rho_above hn
    N_inv := N_inv hn
    sigma_above := ToriData.sigma_above hn
    T_comm := T_comm
    T_cyclic := T_cyclic hn
    core := osGroupCore hn D }⟩

end CDCompact.Suzuki

/-- **Data of the Suzuki groups** ([Sz, Thm 9, Prop 1, §17, Lemmas 1, 5]; [OS02, Prop 3.6]). For
every `k ≥ 1`, `Sz(2^(2k+1))` carries `SuzukiData` with `q = 2^(2k+1)`, `r = 2^(k+1)`. -/
theorem CDCompact.suzukiDataExt :
    ∀ k : ℕ, 1 ≤ k →
      Nonempty (OSExamples.SuzukiData (TauCeti.suzukiGroup k) (2 ^ (2 * k + 1)) (2 ^ (k + 1))) :=
  fun _ hk => CDCompact.Suzuki.nonempty_suzukiData hk
