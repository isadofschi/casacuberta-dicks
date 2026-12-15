/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/FixedSubgroupData.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.WeylInversion
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ExceptionalAutomorphismData
public import CFSG.LieType.Ree.FixedWeylData
public import CFSG.LieType.Ree.ShortModule
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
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
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Ree

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

namespace ReeTag

variable (t : ReeTag) (K : Type) [Field K] [Finite K] [CharP K t.prime] (a : ℕ)

@[expose] def reeGamma :
    Subgroup (ModGL t.tag K) :=
  (t.finiteReeFixedGroup K a).map (adjointGroup t.tag K).subtype

@[expose] def reeFixedBorel
    : Subgroup (ModGL t.tag K) :=
  borelGroup t.tag K ⊓ t.reeGamma K a

@[expose] def reeFixedTorus
    : Subgroup (ModGL t.tag K) :=
  torusGroup t.tag K ⊓ t.reeGamma K a

@[expose] def reeFixedMonomial
    : Subgroup (ModGL t.tag K) :=
  monomialSubgroup t.tag K ⊓ t.reeGamma K a

@[expose] def reeFixedPosUnipotent
    : Subgroup (ModGL t.tag K) :=
  posUnipotent t.tag K ⊓ t.reeGamma K a

@[expose] def reeFixedNegUnipotent
    : Subgroup (ModGL t.tag K) :=
  negUnipotent t.tag K ⊓ t.reeGamma K a

@[expose] def reeFixedCellUnipotent
    (w : WeylGroup t.tag) : Subgroup (ModGL t.tag K) :=
  rootSpan t.tag K (inversionSet w) ⊓ t.reeGamma K a

@[expose] def reeFixedOrbitUnipotent
    (j : Fin t.fixedOrbitCount) : Subgroup (ModGL t.tag K) :=
  rootSpan t.tag K (t.fixedOrbitRoots j) ⊓ t.reeGamma K a

@[expose] def reeFixedOrbitComplementUnipotent
    (j : Fin t.fixedOrbitCount) :
    Subgroup (ModGL t.tag K) :=
  rootSpan t.tag K (t.fixedOrbitComplementRoots j) ⊓ t.reeGamma K a

variable {t K a}

theorem mem_reeGamma
    {g : ModGL t.tag K} :
    g ∈ t.reeGamma K a ↔
      ∃ hg : g ∈ adjointGroup t.tag K, t.finiteReeAut K a ⟨g, hg⟩ = ⟨g, hg⟩ := by
  rw [reeGamma, Subgroup.mem_map]
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x.2, hx⟩
  · rintro ⟨hg, h⟩
    exact ⟨⟨g, hg⟩, h, rfl⟩

theorem reeGamma_eq_reeFixedGroup :
    t.reeGamma K a = reeFixedGroup t.tag K t.perm (fun i => if i ∈ t.longSet then t.prime ^ a
      else t.prime ^ (a + 1)) :=
  map_subtype_finiteReeFixedGroup a

end ReeTag

end CFSG.LieType.Ree
