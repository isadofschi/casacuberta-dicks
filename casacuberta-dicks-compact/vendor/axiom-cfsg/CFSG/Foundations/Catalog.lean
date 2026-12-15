/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Foundations/Catalog.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.InCatalog
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG

@[expose] def IsKGroup (X : Type) [Group X] : Prop :=
  KCore.KGroupAllSimple Assembly.InCatalog X

@[expose] def IsKProper (X : Type) [Group X] : Prop :=
  ∀ H : Subgroup X, H ≠ ⊤ → IsKGroup H

@[expose] def IsSQTK (H : Type) [Group H] : Prop :=
  IsStronglyQuasithin H ∧ IsKGroup H

theorem isKGroup_iff_kGroupAllSimple {X : Type} [Group X] :
    IsKGroup X ↔ KCore.KGroupAllSimple Assembly.InCatalog X :=
  Iff.rfl

theorem isKProper_iff_kProperAllSimple {X : Type} [Group X] :
    IsKProper X ↔ KCore.KProperAllSimple Assembly.InCatalog X :=
  Iff.rfl

theorem isSQTK_iff_sQTKOver {H : Type} [Group H] :
    IsSQTK H ↔ KCore.SQTKOver Assembly.InCatalog IsStronglyQuasithin H :=
  Iff.rfl

theorem IsKGroup.subgroup {X : Type} [Group X] (hX : IsKGroup X) (H : Subgroup X) :
    IsKGroup H :=
  KCore.KGroupAllSimple.subgroup Assembly.inCatalog_isoInvariant hX H

theorem IsKGroup.quotient {X : Type} [Group X] (hX : IsKGroup X) (M : Subgroup X) [M.Normal] :
    IsKGroup (X ⧸ M) :=
  KCore.KGroupAllSimple.quotient Assembly.inCatalog_isoInvariant hX M

theorem IsKGroup.of_surjective {X Y : Type} [Group X] [Group Y] (hX : IsKGroup X) (f : X →* Y)
    (hf : Function.Surjective f) : IsKGroup Y :=
  KCore.KGroupAllSimple.of_surjective Assembly.inCatalog_isoInvariant hX f hf

theorem IsKGroup.of_injective {X Y : Type} [Group X] [Group Y] (hY : IsKGroup Y) (f : X →* Y)
    (hf : Function.Injective f) : IsKGroup X :=
  KCore.KGroupAllSimple.of_injective Assembly.inCatalog_isoInvariant hY f hf

theorem IsKGroup.of_mulEquiv {X Y : Type} [Group X] [Group Y] (hY : IsKGroup Y) (e : X ≃* Y) :
    IsKGroup X :=
  KCore.KGroupAllSimple.of_mulEquiv Assembly.inCatalog_isoInvariant hY e

theorem IsKGroup.inCatalog_of_surjective {X : Type} [Group X] (hX : IsKGroup X) (K : Subgroup X)
    {S : Type} [Group S] [IsSimpleGroup S] (φ : K →* S) (hφ : Function.Surjective φ) :
    Assembly.InCatalog S :=
  KCore.KGroupAllSimple.catalogue_of_surjective Assembly.inCatalog_isoInvariant hX K φ hφ

@[expose] def IsQTKE (G : Type) [Group G] : Prop :=
  IsKProper G ∧ IsEvenCharacteristic G ∧ twoLocalOddRank G ≤ 2

end CFSG
