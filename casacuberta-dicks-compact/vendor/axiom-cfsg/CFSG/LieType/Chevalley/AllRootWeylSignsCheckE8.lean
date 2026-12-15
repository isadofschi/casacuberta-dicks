/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/AllRootWeylSignsCheckE8.lean`.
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

theorem pinnedSignTable_E8
    : pinnedSignTable .E8 =
    (List.range (Tag.witnesses .E8).roots.length).map (pinnedSignW .E8) := by
  decide +kernel

theorem witnessCertTable_E8 : witnessCertTable .E8 =
    (List.range (Tag.witnesses .E8).roots.length).map (witnessCertPos .E8) := by
  decide +kernel

theorem certWitnessTable_E8 : certWitnessTable .E8 =
    (List.range (Tag.rootCertificate .E8).roots.length).map (certWitnessPos .E8) := by
  decide +kernel

theorem allRootWeylSigns_E8_row0 : (allRootWeylSigns .E8).getD 0 [] =
    (List.range (Tag.witnesses .E8).roots.length).map (weylSignT .E8 ⟨0, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E8_row1 : (allRootWeylSigns .E8).getD 1 [] =
    (List.range (Tag.witnesses .E8).roots.length).map (weylSignT .E8 ⟨1, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E8_row2 : (allRootWeylSigns .E8).getD 2 [] =
    (List.range (Tag.witnesses .E8).roots.length).map (weylSignT .E8 ⟨2, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E8_row3 : (allRootWeylSigns .E8).getD 3 [] =
    (List.range (Tag.witnesses .E8).roots.length).map (weylSignT .E8 ⟨3, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E8_row4 : (allRootWeylSigns .E8).getD 4 [] =
    (List.range (Tag.witnesses .E8).roots.length).map (weylSignT .E8 ⟨4, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E8_row5 : (allRootWeylSigns .E8).getD 5 [] =
    (List.range (Tag.witnesses .E8).roots.length).map (weylSignT .E8 ⟨5, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E8_row6 : (allRootWeylSigns .E8).getD 6 [] =
    (List.range (Tag.witnesses .E8).roots.length).map (weylSignT .E8 ⟨6, by decide⟩) := by
  decide +kernel

theorem allRootWeylSigns_E8_row7 : (allRootWeylSigns .E8).getD 7 [] =
    (List.range (Tag.witnesses .E8).roots.length).map (weylSignT .E8 ⟨7, by decide⟩) := by
  decide +kernel

end CFSG.LieType.Chevalley
