/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Quasithin/Background/Basic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.QuasithinDefs
public import CFSG.Quasithin.Background.TwoReduced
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
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Quasithin

open CFSG.Open

variable {G : Type*} [Group G]

@[expose] def omegaOneOf (X : Subgroup G) : Subgroup G := Subgroup.closure {x | x ∈ X ∧ x ^ 2 = 1}

@[expose] def omegaOneCenterOf (X : Subgroup G) : Subgroup G := omegaOneOf (centerOf X)

theorem omegaOneCenterOf_eq (T : Subgroup G) :
    omegaOneCenterOf T = quasithinOmegaOneCenter T := rfl

@[expose] def IsMaxElemAbelian (H A : Subgroup G) : Prop :=
  A ≤ H ∧ IsElemAbelian 2 A ∧
    ∀ B : Subgroup G, B ≤ H → IsElemAbelian 2 B → Nat.card B ≤ Nat.card A

@[expose] def thompsonJ (H : Subgroup G) : Subgroup G :=
  ⨆ (A : Subgroup G) (_ : IsMaxElemAbelian H A), A

@[expose] def baum (H : Subgroup G) : Subgroup G :=
  H ⊓ Subgroup.centralizer (omegaOneCenterOf (thompsonJ H) : Set G)

@[expose] def IsFFOffender (H V A : Subgroup G) : Prop :=
  IsMaxElemAbelian H A ∧ ¬ A ≤ Subgroup.centralizer (V : Set G)

@[expose] noncomputable def conjAct (V : Subgroup G) :
    Subgroup.normalizer (V : Set G) →* MulAut V :=
  (V.normalizerMonoidHom).comp (Subgroup.inclusion le_rfl)

@[expose] noncomputable def autOn (H V : Subgroup G) : Subgroup (MulAut V) :=
  ((H.subgroupOf (Subgroup.normalizer (V : Set G))).map (conjAct V))

@[expose] def CGS (S : Subgroup G) : Subgroup G :=
  ⨆ (C : Subgroup G) (_ : C ≤ S) (_ : C ≠ ⊥) (_ : (C.subgroupOf S).Characteristic),
    Subgroup.normalizer (C : Set G)

end CFSG.Quasithin
