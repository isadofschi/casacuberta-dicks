/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/ThetaQuotientCriterion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ElementaryPlanes
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SolvableCore
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaIntersection
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlane
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaRankThree
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaSignalizer
public import CFSG.Open.Catalog
public import CFSG.Open.LocalVocabulary
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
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

open CFSG.Open
open CFSG.Open

namespace CFSG.RankThreeEvenClassification.Helpers

universe u

@[expose] def CentralLineThetaCriterion {G : Type u} [Group G] (prime : ℕ) (actor : Subgroup G) : Prop :=
  ∀ element ∈ actor, element ≠ 1 →
    ∀ (lineNormal : (Subgroup.zpowers (elementInCentralizer element)).Normal),
      let quotient := @QuotientGroup.mk' (Subgroup.centralizer ({element} : Set G))
        _ (Subgroup.zpowers (elementInCentralizer element)) lineNormal
      thetaPlaneAlpha prime ((actor.subgroupOf
        (Subgroup.centralizer ({element} : Set G))).map quotient) ≤
        solvablePrimeComplementCore
          ((Subgroup.centralizer ({element} : Set G)) ⧸
            Subgroup.zpowers (elementInCentralizer element)) prime

theorem CentralLineThetaCriterion.raw_plane_containment {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor : Subgroup G) (hab : IsElemAbelian prime actor)
    (hactorCard : Nat.card actor = prime ^ 3) (hcriterion : CentralLineThetaCriterion prime actor)
    (element : G) (hmem : element ∈ actor) (hne : element ≠ 1) (plane : Subgroup G)
    (hplaneLe : plane ≤ actor) (hplaneCard : Nat.card plane = prime ^ 2) :
    thetaPlaneAlpha prime (plane.subgroupOf (Subgroup.centralizer ({element} : Set G))) ≤
      solvablePrimeComplementCore (Subgroup.centralizer ({element} : Set G)) prime := by
  exact rank_three_central_line_raw_plane_containment prime hprime actor hab hactorCard
    element hmem hne plane hplaneLe hplaneCard (hcriterion element hmem hne)

theorem CentralLineThetaCriterion.mixed_balance {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor : Subgroup G) (hab : IsElemAbelian prime actor)
    (hactorCard : Nat.card actor = prime ^ 3) (hcriterion : CentralLineThetaCriterion prime actor)
    (first second : G) (hfirst : first ∈ actor) (hsecond : second ∈ actor)
    (hfirstNe : first ≠ 1) (hsecondNe : second ≠ 1) :
    ⁅Subgroup.centralizer ({second} : Set G) ⊓
      thetaCoreOf prime (Subgroup.centralizer ({first} : Set G)), actor⁆ ≤
        thetaCoreOf prime (Subgroup.centralizer ({second} : Set G)) := by
  exact theta_mixed_balance_of_rank_three_local_planes prime hprime actor hab hactorCard
    (CentralLineThetaCriterion.raw_plane_containment prime hprime actor hab hactorCard hcriterion)
    first second hfirst hsecond hfirstNe hsecondNe

theorem CentralLineThetaCriterion.solvable_signalizer {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor : Subgroup G) (hab : IsElemAbelian prime actor)
    (hactorCard : Nat.card actor = prime ^ 3) (hcriterion : CentralLineThetaCriterion prime actor) :
    IsSolvableSignalizerFunctor prime actor (thetaActorSignalizer prime actor) := by
  exact thetaActorSignalizer_of_rank_three_local_planes prime hprime actor hab hactorCard
    (CentralLineThetaCriterion.raw_plane_containment prime hprime actor hab hactorCard hcriterion)

end CFSG.RankThreeEvenClassification.Helpers
