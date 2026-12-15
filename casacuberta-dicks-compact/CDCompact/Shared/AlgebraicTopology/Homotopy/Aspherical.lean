/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Topology.Homotopy.HomotopyGroup

/-!
# Aspherical spaces

`IsAsphericalSpace Y`: all homotopy groups of `Y` in degrees `≥ 2` vanish, at every base point. Unlike
TauCeti's `TauCeti.IsAspherical X x` (based, and including path connectedness), this is unbased and says
nothing about `π₀`, `π₁`..
-/

namespace CDCompact

/-- A space is **aspherical** if all its homotopy groups in degrees `≥ 2` vanish, at every base point. -/
def IsAsphericalSpace (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ (n : ℕ) (y : Y), 2 ≤ n → Subsingleton (HomotopyGroup.Pi n Y y)

end CDCompact
