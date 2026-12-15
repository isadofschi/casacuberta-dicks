/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE of cd-compact.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
/- Not part of upstream AxiomMath/CFSG: a compatibility shim written for cd-compact. -/
module

public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

/-! VENDOR shim: the instance `IsSimpleGroup (alternatingGroup (Fin 5))`, which Mathlib `0740637`
(AxiomMath/CFSG's pin) provided as `alternatingGroup.isSimpleGroup_five`; our Mathlib has only the
theorem `alternatingGroup.isSimpleGroup (hα : 5 ≤ Nat.card α)`. -/

public section

namespace CFSG.VendorCompat

instance alternatingGroup_fin_five_isSimpleGroup : IsSimpleGroup (alternatingGroup (Fin 5)) :=
  alternatingGroup.isSimpleGroup (by simp)

end CFSG.VendorCompat
