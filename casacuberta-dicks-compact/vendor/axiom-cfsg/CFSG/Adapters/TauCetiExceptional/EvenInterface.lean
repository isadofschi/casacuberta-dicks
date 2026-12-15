/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/EvenInterface.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.SetTheory.Cardinal.Finite
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.TauCetiBridge.Even

open CFSG.Blueprint CFSG.Blueprint.Chevalley TauCeti

@[expose] def UntwistedBridgeEven (τ : Tag) (c : PrimePower → LieTypeIndex) : Prop :=
  ∀ (q : PrimePower) (hv : (c q).Valid), q.p = 2 →
    ∀ (K : Type) [Field K] [Finite K], Nat.card K = q.card →
      Nonempty (AdjointQuotient τ K ≃* ValidLieTypeIndex.Group ⟨c q, hv⟩)

@[expose] def TwistedBridgeEven (t : TwistTag) (c : PrimePower → LieTypeIndex) : Prop :=
  ∀ (q : PrimePower) (hv : (c q).Valid), q.p = 2 →
    ∀ (K : Type) [Field K] [Finite K], Nat.card K = q.card ^ t.order →
      ∀ σ : K →+* K, (∀ x, σ x = x ^ q.card) →
        Nonempty (CFSG.Blueprint.DerivedCentralQuotient (twistedFixedGroup t K σ) ≃*
          ValidLieTypeIndex.Group ⟨c q, hv⟩)

structure ChevalleyBridgesEven : Prop where
  g2 : UntwistedBridgeEven .G2 LieTypeIndex.G2
  f4 : UntwistedBridgeEven .F4 LieTypeIndex.F4
  e6 : UntwistedBridgeEven .E6 LieTypeIndex.E6
  e7 : UntwistedBridgeEven .E7 LieTypeIndex.E7
  e8 : UntwistedBridgeEven .E8 LieTypeIndex.E8
  twistedE6 : TwistedBridgeEven .E6 LieTypeIndex.twistedE6
  trialityD4 : TwistedBridgeEven .D4 LieTypeIndex.trialityD4

end CFSG.TauCetiBridge.Even
