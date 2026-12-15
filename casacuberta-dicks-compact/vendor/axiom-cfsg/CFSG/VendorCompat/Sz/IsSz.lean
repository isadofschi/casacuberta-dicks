/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file
`CFSG/Quasithin/Background/A3StructureDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Extracted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): the declarations below are
copied unchanged into a standalone module with fewer imports.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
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

/-! VENDOR shim: the definition `CFSG.Quasithin.IsSz`, copied from AxiomMath/CFSG 965a077
(`CFSG/Quasithin/Background/A3StructureDefs.lean`, Apache-2.0). That file defines the
quasithin-background vocabulary and imports the SQTK simple-group list (native sporadic carriers,
section-rank catalogues); the Suzuki subgroup files use only `IsSz`. -/

public section

namespace CFSG.Quasithin

@[expose] def IsSz (e : ℕ) (X : Type) [Group X] : Prop := CFSG.Blueprint.SuzukiModel X 2 e

end CFSG.Quasithin
