/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Carrier
import CFSG.LieType.Simplicity.ReeSmall

/-!
# `²G₂(3^(2m+1))`, `m ≥ 1`, is simple

`isSimpleGroup_ree`: TauCeti's carrier `ReeGroup m hv` is a simple group, from AxiomMath/CFSG
`CFSG.LieType.Simplicity.fam_2g2_simplicity` applied to the Ree–Tits model used in
`ReeStdProof.ree_equiv_gamma` (`reeG2Bridge`).
-/

open TauCeti CDCompact.RankOne CDCompact.ReeStdProof
open CFSG.Blueprint

namespace CDCompact.ReeKleidman

/-- **`²G₂(3^(2m+1))` is simple** (AxiomMath/CFSG `fam_2g2_simplicity`). -/
theorem isSimpleGroup_ree (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) :
    IsSimpleGroup (ReeGroup m hv) := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI := charP_gf m
  have ha := one_le_of_valid hv
  have hK : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  obtain ⟨φ⟩ := CFSG.TauCetiBridge.reeG2Bridge m hv (GaloisField 3 (2 * m + 1)) hK
  have hmod : ReeTitsModel (ReeGroup m hv) .twistedG2 3 (2 * m + 1) :=
    ⟨⟨Nat.prime_three, by omega, ⟨rfl, rfl, ⟨m, rfl⟩, by omega⟩⟩, m, rfl,
      ⟨GaloisField 3 (2 * m + 1), inferInstance, inferInstance, hK, ⟨φ.symm⟩⟩⟩
  exact (CFSG.LieType.Simplicity.fam_2g2_simplicity _ 3 (2 * m + 1) hmod).2

end CDCompact.ReeKleidman
