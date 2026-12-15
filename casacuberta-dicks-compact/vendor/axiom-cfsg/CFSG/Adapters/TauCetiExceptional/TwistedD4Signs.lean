/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/TwistedD4Signs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjSigns
public import CFSG.Adapters.TauCetiExceptional.TwistedD4Data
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
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic

public section

namespace CFSG.TauCetiBridge.Twisted

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule CFSG.TauCetiBridge.Minuscule

@[expose] def d4tSigns : AdjSigns .D4 where
  eps := [false, false, true, false]
  sgn := [true, true, false, true, false, true, false, true, true, false, false, true, true, true,
    true, true, false, false, false, true, false, true, true, false]

theorem d4tSigns_check : d4tSigns.check d4tData = true := by decide +kernel

end CFSG.TauCetiBridge.Twisted
