/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Rim.Statement
import Mathlib.RepresentationTheory.Basic
import CDCompact.OS.AppC.PropC4Simple
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.RingTheory.Flat.TorsionFree
import Mathlib.RingTheory.LocalRing.Module

/-!
# [OS02, Prop. C.4], the rank-one case for simple groups

The only use of [OS02, Prop. C.4] in [OS02] is the simple-group clause of [OS02, Lemma 3.2]
(`OSChain.osLemma32Simple`), for `G` simple and a stably free `ℤ[G]`-module of `ℤ`-rank `|G|`
(the `H₁` of a graph whose free `2`-cells form exactly one orbit). `osPropC4RankOne` is that
special case. The general Prop. C.4 (any rank, or `G` with no `G → SU(2)` with nonabelian image)
is not formalized.

* `osPropC4RankOne`, from Jacobinski cancellation for simple groups
  (`Jacobinski.free_of_isStablyFree_of_isSimpleGroup`, `OS/AppC/PropC4Simple.lean`).
-/

namespace CDCompact

/-- **[OS02, Prop. C.4], rank one, simple groups.** If `G` is a finite simple group, every finitely
generated stably free `ℤ[G]`-module of `ℤ`-rank `|G|` is free.

**Rank-one [OS02, Prop. C.4]**, proved (Jacobinski cancellation:
`Jacobinski.free_of_isStablyFree_of_isSimpleGroup`). -/
theorem osPropC4RankOne :
    ∀ (G : Type) [Group G] [Finite G], IsSimpleGroup G →
      ∀ (P : Type) [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P],
        Module.Finite (MonoidAlgebra ℤ G) P → Module.IsStablyFree (MonoidAlgebra ℤ G) P →
        Module.finrank ℤ P = Nat.card G → Module.Free (MonoidAlgebra ℤ G) P := by
  intro G _ _ hG P _ _ hfin hsf hrank
  haveI := hG
  haveI := hfin
  haveI := hsf
  exact Jacobinski.free_of_isStablyFree_of_isSimpleGroup G P hrank

end CDCompact
