/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Assembly/LowTwoRankDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.InCatalog
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Assembly.LowTwoRank

export CFSG.Open (StatedLieTag StatedLieTag.PSL StatedLieTag.PSU StatedLieTag.PSp
  StatedLieTag.POmegaOdd StatedLieTag.POmegaPlus StatedLieTag.POmegaMinus StatedLieTag.G2
  StatedLieTag.F4 StatedLieTag.E6 StatedLieTag.E7 StatedLieTag.E8 StatedLieTag.twistedE6
  StatedLieTag.trialityD4 StatedLieTag.twistedB2 StatedLieTag.twistedG2 StatedLieTag.twistedF4
  StatedLieTag.Tits StatedLieAdmissible StatedScalars StatedScalars.normal StatedProj StatedSL
  StatedSU StatedSp StatedOmega StatedQuadOdd StatedQuadPlus StatedQuadMinus StatedClassicalModel
  StatedCyclePerm StatedM11)

end CFSG.Assembly.LowTwoRank
