/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/StandardParabolic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.WeylRoots
public import Mathlib
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley

@[expose] def parabolicWeylGroup
    (τ : Tag) (J : Set (Fin τ.rank)) : Subgroup (WeylGroup τ) :=
  Subgroup.closure (simple τ '' J)

@[expose] def parabolicSubgroup
    (τ : Tag) (K : Type*) [Field K] (J : Set (Fin τ.rank)) :
    Subgroup (Module.End K (RootModule τ K))ˣ :=
  borelGroup τ K ⊔ Subgroup.closure ((fun j => weylElt τ K j 1) '' J)

theorem parabolicSubgroup_le_adjointGroup
    (τ : Tag) (K : Type*) [Field K]
    (J : Set (Fin τ.rank)) : parabolicSubgroup τ K J ≤ adjointGroup τ K := by
  have hB : borelGroup τ K ≤ adjointGroup τ K :=
    ((triangular_borel_structure τ K).2.2.2.2.2.2.2.2.2.2.2 K).1
  refine sup_le hB ((Subgroup.closure_le _).2 ?_)
  rintro _ ⟨j, -, rfl⟩
  exact weylElt_mem_adjointGroup j 1

end CFSG.LieType.Chevalley
