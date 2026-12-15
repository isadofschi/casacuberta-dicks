/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/AllRootWeylSignsCheckE7.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.AllRootWeylSignsData
public import CFSG.LieType.Chevalley.AllRootWeylSignsDefs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.RootSystem.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley

theorem pinnedSignTable_E7
    : pinnedSignTable .E7 =
    (List.range (Tag.witnesses .E7).roots.length).map (pinnedSignW .E7) := by
  decide +kernel

theorem witnessCertTable_E7 : witnessCertTable .E7 =
    (List.range (Tag.witnesses .E7).roots.length).map (witnessCertPos .E7) := by
  decide +kernel

theorem certWitnessTable_E7 : certWitnessTable .E7 =
    (List.range (Tag.rootCertificate .E7).roots.length).map (certWitnessPos .E7) := by
  decide +kernel

theorem allRootWeylSigns_E7_row0 : (allRootWeylSigns .E7).getD 0 [] =
    (List.range (Tag.witnesses .E7).roots.length).map (weylSignT .E7 ⟨0, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E7_row1 : (allRootWeylSigns .E7).getD 1 [] =
    (List.range (Tag.witnesses .E7).roots.length).map (weylSignT .E7 ⟨1, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E7_row2 : (allRootWeylSigns .E7).getD 2 [] =
    (List.range (Tag.witnesses .E7).roots.length).map (weylSignT .E7 ⟨2, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E7_row3 : (allRootWeylSigns .E7).getD 3 [] =
    (List.range (Tag.witnesses .E7).roots.length).map (weylSignT .E7 ⟨3, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E7_row4 : (allRootWeylSigns .E7).getD 4 [] =
    (List.range (Tag.witnesses .E7).roots.length).map (weylSignT .E7 ⟨4, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E7_row5 : (allRootWeylSigns .E7).getD 5 [] =
    (List.range (Tag.witnesses .E7).roots.length).map (weylSignT .E7 ⟨5, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E7_row6 : (allRootWeylSigns .E7).getD 6 [] =
    (List.range (Tag.witnesses .E7).roots.length).map (weylSignT .E7 ⟨6, by decide⟩) := by
  decide +kernel

end CFSG.LieType.Chevalley
