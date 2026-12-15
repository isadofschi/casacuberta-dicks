/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GroupTheory/Fitting/CharacteristicP.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.Fitting.WholeGroupConstruction
public import CFSG.GroupTheory.PCore.Defs
import CFSG.GroupTheory.PCore.Transport
public import CFSG.LocalAnalysis.ComponentClassification.Components
public import CFSG.LocalAnalysis.ComponentClassification.Fitting
public import CFSG.LocalAnalysis.ComponentClassification.FixedCentralPreimage
public import CFSG.LocalAnalysis.ComponentClassification.GeneralizedFitting
public import CFSG.LocalAnalysis.ComponentClassification.Helpers
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.PrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.SolvableKernelContainment
public import CFSG.LocalAnalysis.ComponentClassification.SolvableRadical
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.TwoResidual
import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
import CFSG.LocalAnalysis.RankThreeCoreUniqueness.CharacteristicPrimeInheritance
import CFSG.LocalAnalysis.RankThreeCoreUniqueness.LocalCore
import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.Open.Defs
public import CFSG.Open.LocalVocabulary
import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.Ring.Subring.Basic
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

variable {G : Type*} [Group G]

theorem isComponent_iff_open (L : Subgroup G) :
    IsComponent L ↔ Open.IsComponentOf L ⊤ := by
  constructor
  · rintro ⟨⟨hperfect, hsimple, _⟩, hsubnormal⟩
    exact ⟨le_top, ComponentClassification.Components.chain_of_mathlib_subnormal hsubnormal,
      hperfect.commutator_eq_top, hsimple⟩
  · rintro ⟨_, hsubnormal, hperfect, hsimple⟩
    have hquasisimple : Open.IsQuasisimple L := ⟨hperfect, hsimple⟩
    exact ⟨⟨⟨hperfect⟩, hsimple,
        ComponentClassification.Helpers.quasisimple_central_quotient_nonabelian L hquasisimple⟩,
      ComponentClassification.Components.mathlib_subnormal_of_chain hsubnormal
        Subgroup.IsSubnormal.top⟩

theorem layer_eq_componentClassification (G : Type*) [Group G] :
    layer G = ComponentClassification.Layer.subgroup G :=
  WholeGroup.layerOf_congr isComponent_iff_open

theorem generalizedFitting_eq_componentClassification (G : Type*) [Group G] :
    generalizedFitting G = ComponentClassification.GeneralizedFitting.subgroup G := by
  rw [generalizedFitting, ComponentClassification.GeneralizedFitting.subgroup,
    layer_eq_componentClassification]
  rfl

theorem centralizer_generalizedFitting_le (G : Type*) [Group G] [Finite G] :
    Subgroup.centralizer (generalizedFitting G : Set G) ≤ generalizedFitting G := by
  rw [generalizedFitting_eq_componentClassification]
  exact ComponentClassification.GeneralizedFitting.centralizer_le G

theorem isCharacteristicP_of_pPrimeCore_eq_bot_of_layer_eq_bot
    (G : Type*) [Group G] [Finite G] (p : ℕ) [Fact p.Prime]
    (hcore : pPrimeCore p G = ⊥) (hlayer : layer G = ⊥) : IsCharacteristicP p G := by
  have hgeneralized : generalizedFitting G = pCore p G := by
    rw [generalizedFitting, hlayer, sup_bot_eq, Fitting_eq_pcore G p hcore]
  change Subgroup.centralizer (pCore p G : Set G) ≤ pCore p G
  rw [← hgeneralized]
  exact centralizer_generalizedFitting_le G

theorem pCore_eq_open (G : Type*) [Group G] (p : ℕ) :
    pCore p G = Open.pCore p G := (Open.pCore_eq_pCore p G).symm

theorem pPrimeCore_eq_bot_of_isCharacteristicP
    (G : Type*) [Group G] [Finite G] (p : ℕ) [Fact p.Prime]
    (hchar : IsCharacteristicP p G) : pPrimeCore p G = ⊥ := by
  have hopen : Subgroup.centralizer (Open.pCore p G : Set G) ≤ Open.pCore p G := by
    exact (show Subgroup.centralizer (pCore p G : Set G) ≤ pCore p G from hchar)
  exact RankThreeCoreUniqueness.Helpers.self_centralizing_pCore_primeComplementCore_eq_bot
    p Fact.out hopen

theorem layer_eq_bot_of_isCharacteristicP
    (G : Type*) [Group G] [Finite G] (p : ℕ) [Fact p.Prime]
    (hchar : IsCharacteristicP p G) : layer G = ⊥ := by
  let : (pCore p G).Normal := pCore_normal (p := p)
  let : Group.IsNilpotent (pCore p G) := (pCore_isPGroup (p := p)).isNilpotent
  let : Group.IsSolvable (pCore p G) := inferInstance
  have hsubnormal : Open.IsSubnormal (pCore p G) ⊤ :=
    ComponentClassification.Components.chain_of_mathlib_subnormal
      (inferInstance : (pCore p G).Normal).isSubnormal
  have hcommutes := ComponentClassification.Layer.commutes_with_solvable_subnormal
    (pCore p G) hsubnormal
  have hbound : ComponentClassification.Layer.subgroup G ≤ pCore p G :=
    (Subgroup.commutator_eq_bot_iff_le_centralizer.mp hcommutes).trans hchar
  let : Group.IsSolvable (ComponentClassification.Layer.subgroup G) :=
    Group.isSolvable_of_isSolvable_injective (Subgroup.inclusion_injective hbound)
  let : Group.IsPerfect (ComponentClassification.Layer.subgroup G) :=
    ComponentClassification.Layer.perfect G
  let : Subsingleton (ComponentClassification.Layer.subgroup G) :=
    ComponentClassification.SolvableKernelContainment.perfect_solvable_subsingleton
  rw [layer_eq_componentClassification]
  exact Subgroup.eq_bot_of_subsingleton _

theorem isCharacteristicP_iff_generalizedFitting_eq_pCore
    (G : Type*) [Group G] [Finite G] (p : ℕ) [Fact p.Prime] :
    IsCharacteristicP p G ↔ generalizedFitting G = pCore p G := by
  constructor
  · intro hchar
    rw [generalizedFitting, layer_eq_bot_of_isCharacteristicP G p hchar, sup_bot_eq,
      Fitting_eq_pcore G p (pPrimeCore_eq_bot_of_isCharacteristicP G p hchar)]
  · intro heq
    change Subgroup.centralizer (pCore p G : Set G) ≤ pCore p G
    rw [← heq]
    exact centralizer_generalizedFitting_le G

end CFSG
