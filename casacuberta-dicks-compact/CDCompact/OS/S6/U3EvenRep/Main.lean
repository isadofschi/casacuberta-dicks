/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Small
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Zsig
import CDCompact.OS.S6.U3EvenRep.Cond2
import CDCompact.OS.S6.U3EvenRep.GammaMax
import CDCompact.OS.S6.U3EvenRep.GammaSlv
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Final

/-!
# The facts `U3EvenRep` on `U₃(2^k)`

`u3EvenRep_of`, `u3EvenRepExt`: every `U3EvenStd` on `U₃(2^k)` satisfies `U3EvenRep`, i.e. the
further facts used in the proof of [OS02, Prop. 6.6] hold. The proof uses the theorem
`U3EvenConcrete.u3EvenStdExt` for the subfield groups `U₃(2^j)`, `j < k`, in the
recursion `l3_all` (for `zsig`, `cond2_max`, `gamma_max`).

`U3EvenRep` contains [OS02]
conditions (`OS/S6/U3EvenRep/Defs.lean`). The group-theoretic clauses are proved in
`FiniteSimpleGroups/U3/EvenRep/` (`Small`, `Zsig`), the [OS02] ones in this directory.
-/

namespace CDCompact.U3EvenRep

open CDCompact.RankOne TauCeti

theorem u3EvenRep_of {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k) :
    U3EvenRep S where
  M4_one_solvable := M4_one_solvable S
  M4_M2L := M4_M2L S
  M2_odd := M2_odd S
  gamma_max := gamma_max_of S
  gamma_slv := gamma_slv S
  cond2_max := cond2_max_of S
  cond2_slv := cond2_slv_of S
  M5_three := M5_three S
  M5_gen := M5_gen S
  zsig := zsig_of S

/-- **`U3EvenRep` for `U₃(2^k)`**: every `U3EvenStd` on `U₃(2^k)` satisfies `U3EvenRep`
(by `u3EvenRep_of`). -/
theorem u3EvenRepExt :
    ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.p = 2 →
      ∀ S : U3EvenStd (U3Group q hv) q.exponent, U3EvenRep S :=
  fun _ _ _ S => u3EvenRep_of S

end CDCompact.U3EvenRep

open TauCeti in
/-- **`U3EvenData` for `U₃(2^k)`**: `U₃(2^k)`, `k ≥ 2`, carries `U3EvenData`. -/
theorem CDCompact.RankOne.u3EvenDataExt :
    ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.p = 2 →
      Nonempty (U3EvenData (U3Group q hv) q.exponent) :=
  fun q hv h2 => (CDCompact.U3EvenConcrete.u3EvenStdExt q hv h2).elim fun S =>
    ⟨{ toU3EvenStd := S, rep := CDCompact.U3EvenRep.u3EvenRepExt q hv h2 S }⟩
