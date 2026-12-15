/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Open/GorensteinWalterLBalanceMilestoneDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.Defs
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
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Open
variable {G : Type*} [Group G]

@[expose] def lBalanceIsKGroup (X : Type*) [Group X] : Prop :=
  IsKGroup X

@[expose] def lBalancePrimeCore (p : ℕ) (Y : Subgroup G) : Subgroup G :=
  sSup {N | N ≤ Y ∧ (N.subgroupOf Y).Normal ∧ Nat.Coprime p (Nat.card N)}

@[expose] def lBalanceIsComponentLift (p : ℕ) (Y K : Subgroup G) : Prop :=
  lBalancePrimeCore p Y ≤ K ∧ IsSubnormal K Y ∧
    ∃ _ : ((lBalancePrimeCore p Y).subgroupOf K).Normal,
      IsQuasisimple (K ⧸ (lBalancePrimeCore p Y).subgroupOf K)

@[expose] def lBalanceIsPComponent (p : ℕ) (Y L : Subgroup G) : Prop :=
  IsSubnormal L Y ∧ lBalanceIsComponentLift p Y (L ⊔ lBalancePrimeCore p Y) ∧
    ∀ J : Subgroup G, J < L → IsSubnormal J Y →
      J ⊔ lBalancePrimeCore p Y ≠ L ⊔ lBalancePrimeCore p Y

@[expose] def lBalancePLayer (p : ℕ) (Y : Subgroup G) : Subgroup G :=
  sSup {L | lBalanceIsPComponent p Y L}

@[expose] def LBalanceStatement : Prop :=
  ∀ (X : Type) [Group X] [Finite X] (_ : lBalanceIsKGroup X)
    (p : ℕ) (_ : p.Prime) (P : Subgroup X) (_ : IsPGroup p P),
    lBalancePLayer p (Subgroup.normalizer (P : Set X)) ≤ lBalancePLayer p ⊤ ∧
      lBalancePLayer p (Subgroup.centralizer (P : Set X)) ≤ lBalancePLayer p ⊤ ∧
      (lBalancePrimeCore p (⊤ : Subgroup X) = ⊥ →
        ∀ a ∈ lBalancePLayer p (Subgroup.normalizer (P : Set X)),
          ∀ b ∈ lBalancePrimeCore p (Subgroup.normalizer (P : Set X)), a * b = b * a)

end CFSG.Open
