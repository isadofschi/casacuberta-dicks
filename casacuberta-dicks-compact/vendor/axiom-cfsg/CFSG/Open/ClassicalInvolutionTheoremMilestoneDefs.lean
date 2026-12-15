/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Open/ClassicalInvolutionTheoremMilestoneDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.NativeSporadic
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.Defs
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

namespace CFSG.Open
open CFSG.Open

open scoped MatrixGroups

@[expose] def classicalInvolutionOddCore (H : Type*) [Group H] : Subgroup H :=
  sSup {N : Subgroup H | N.Normal ∧ Odd (Nat.card N)}

instance classicalInvolutionOddCore_normal (H : Type*) [Group H] :
    (classicalInvolutionOddCore H).Normal :=
  Subgroup.sSup_normal _ fun _ hN => hN.1

@[expose] def classicalInvolutionM12 : Subgroup (Equiv.Perm (Fin 12)) :=
  CFSG.Blueprint.NativeSporadic.M12

@[expose] def classicalInvolutionWitness {G : Type*} [Group G] (J : Subgroup G) : Prop :=
  (∃ p n : ℕ, ∃ _ : Fact p.Prime, p ≠ 2 ∧ 0 < n ∧
    Nonempty (J ⧸ classicalInvolutionOddCore J ≃* SL(2, GaloisField p n))) ∨
  (IsQuasisimple (J ⧸ classicalInvolutionOddCore J) ∧
    Nat.card (Subgroup.center (J ⧸ classicalInvolutionOddCore J)) = 2 ∧
    Nonempty ((J ⧸ classicalInvolutionOddCore J) ⧸
        Subgroup.center (J ⧸ classicalInvolutionOddCore J) ≃* alternatingGroup (Fin 7)))

@[expose] def classicalInvolutionTightlyEmbedded {G : Type*} [Group G] (J : Subgroup G) : Prop :=
  ∀ g : G, g ∉ Subgroup.normalizer (J : Set G) →
    Odd (Nat.card (J ⊓ J.map (MulAut.conj g).toMonoidHom : Subgroup G))

end CFSG.Open
