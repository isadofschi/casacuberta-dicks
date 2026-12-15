/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.NormEven
import CDCompact.FiniteSimpleGroups.Ree.Rep.Hull

/-!
# The facts `ReeRep` on `²G₂(q)`

`reeRepExt`: every `ReeStd` on `²G₂(3^(2m+1))` satisfies `ReeRep`, i.e. the further facts used in
the proof of [OS02, Prop. 6.7] (`pgaml_aut`, `coatom_norm_even`, `MpC_hull`, `MmC_hull`) follow
from the theorems `ReeKleidman.reeStdExt` and `autPrimeIndexL2Sz` (only for
`pgaml_aut`, the `PΓL₂(8)` data, and through it for `coatom_norm_even`). Hence `reeDataExt`:
`²G₂(3^(2m+1))` carries `ReeData`.
-/

namespace CDCompact.ReeRep

open CDCompact.RankOne

/-- **The facts `ReeRep` for `²G₂(q)`**: every `ReeStd` on `²G₂(3^(2m+1))`, `m ≥ 1`,
satisfies `ReeRep`. -/
theorem reeRepExt :
    ∀ (m : ℕ) (hv : (TauCeti.LieTypeIndex.reeG2 m).Valid) (S : ReeStd (ReeGroup m hv) m),
      ReeRep S :=
  fun _ _ S =>
    { pgaml_aut := m5ZeroAut S
      coatom_norm_even := coatomNormEven S
      MpC_hull := mpCHull S
      MmC_hull := mmCHull S }

/-- **Data of the Ree groups**: `²G₂(3^(2m+1))`, `m ≥ 1`, carries `ReeData`. -/
theorem reeDataExt (m : ℕ) (hv : (TauCeti.LieTypeIndex.reeG2 m).Valid) :
    Nonempty (ReeData (ReeGroup m hv) m) :=
  (ReeKleidman.reeStdExt m hv).elim fun S => ⟨{ toReeStd := S, rep := reeRepExt m hv S }⟩

end CDCompact.ReeRep
