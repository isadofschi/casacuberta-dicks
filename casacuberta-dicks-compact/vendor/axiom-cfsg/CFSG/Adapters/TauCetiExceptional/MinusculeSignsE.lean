/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeSignsE.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjSigns
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Basic.Real.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.Order.SupIndep

public section

namespace CFSG.TauCetiBridge.Minuscule

open CFSG.LieType.Steinberg.Minuscule

@[expose] def e6Signs : AdjSigns .E6 where
  eps := [false, true, true, false, true, false]
  sgn := [
    true, false, false, true, false, true, false, true, true, false, true, false, false, true,
    true, false, false, false, true, true, false, false, true, false, false, true, true, true,
    true, true, false, false, false, false, false, false, true, false, false, true, true, true,
    true, false, false, true, true, true, true, true, false, false, false, false, false, true,
    true, true, false, true, true, true, true, false, false, false, true, true, true, false, true,
    true]

@[expose] def e7Signs : AdjSigns .E7 where
  eps := [false, true, true, false, true, false, true]
  sgn := [
    true, false, false, true, false, true, false, false, true, true, false, true, false, false,
    true, true, false, false, true, true, false, true, true, false, false, true, false, false,
    true, true, false, false, true, true, true, false, false, false, false, false, false, true,
    true, false, false, false, true, true, true, true, false, false, false, true, false, false,
    true, true, true, true, true, false, false, false, false, false, false, false, false, false,
    true, true, true, true, true, false, false, true, true, true, true, true, true, false, false,
    false, false, false, false, true, true, true, true, false, true, true, true, true, true, true,
    false, false, false, false, true, true, true, true, true, true, true, true, false, false,
    true, true, true, true, true, false, true, true, true, false, true, true]

theorem e6Signs_check : e6Signs.check e6Data = true := by
  decide +kernel

theorem e7Signs_check : e7Signs.check e7Data = true := by
  decide +kernel

end CFSG.TauCetiBridge.Minuscule
