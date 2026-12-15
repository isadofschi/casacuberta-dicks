/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Certificates/Kernel/Bounds/M23/Binding.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: changes are marked `-- VENDOR:` (imports as upstream).
-/
module
-- VENDOR: TauCeti: `gens_eq` from `m23Presentation_generatorCount` (`…_generatorNames` removed).

public import CFSG.Certificates.Kernel.Bounds.M23.Route
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyThree
public import Std.Tactic.BVDecide.Normalize.Bool

open CFSG.Certificates

public section

namespace CFSG.KBRoute.M23

theorem rels_eq : TauCeti.Sporadic.m23Presentation.relatorLetters = rels := by
  rw [TauCeti.GroupPresentation.relatorLetters_def, TauCeti.GroupPresentation.relators_def,
    TauCeti.Sporadic.m23Presentation_transcribed]
  simp [FreeGroup.invRev, rels]

theorem gens_eq : TauCeti.Sporadic.m23Presentation.generatorCount = 2 := by
  exact TauCeti.Sporadic.m23Presentation_generatorCount

theorem rels_T1_tau : KB.relsOk CFSG.KBData.M23_T1v.R (nat_lit 9) T1.amap TauCeti.Sporadic.m23Presentation.relatorLetters = true := by
  rw [rels_eq]; exact T1.rels_ok

end CFSG.KBRoute.M23

end
