/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/ThetaPlaneProduct.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.NormalizedProduct
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaIntersection
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlane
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

open scoped Pointwise

namespace CFSG.RankThreeEvenClassification.Helpers

universe u

theorem thetaPlaneIntersection_le_centralizer {G : Type u} [Group G]
    (prime : ℕ) (plane : Subgroup G) :
    thetaPlaneIntersection prime plane ≤ Subgroup.centralizer (plane : Set G) := by
  intro element helement
  apply Subgroup.mem_centralizer_iff.mpr
  intro member hmember
  by_cases hidentity : member = 1
  · rw [hidentity, one_mul, mul_one]
  · have htheta := thetaPlaneIntersection_le prime plane member hmember hidentity helement
    exact (Subgroup.mem_centralizer_singleton_iff.mp (thetaCoreOf_le prime _ htheta)).symm

theorem centralizer_plane_normalizes_intersection {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (plane : Subgroup G) :
    Subgroup.centralizer (plane : Set G) ≤
      Subgroup.normalizer (thetaPlaneIntersection prime plane : Set G) := by
  apply normalizes_iInf
  intro element
  apply normalizes_iInf
  intro helement
  apply normalizes_iInf
  intro _
  exact ((Subgroup.centralizer_le (Set.singleton_subset_iff.mpr helement)).trans
    Subgroup.le_normalizer).trans (normalizer_le_normalizer_thetaCoreOf prime hprime _)

theorem thetaPlaneIntersection_le_fixed_theta {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (plane : Subgroup G)
    (element : G) (helement : element ∈ plane) (hne : element ≠ 1) :
    thetaPlaneIntersection prime plane ≤ thetaCoreOf prime (Subgroup.centralizer (plane : Set G)) := by
  have hle := thetaPlaneIntersection_le_centralizer prime plane
  exact normal_solvable_primeComplement_le_thetaCoreOf prime _ _ hle
    ((Subgroup.normal_subgroupOf_iff_le_normalizer hle).mpr
      (centralizer_plane_normalizes_intersection prime hprime plane))
    (thetaPlaneIntersection_solvable prime hprime plane element helement hne)
    (thetaPlaneIntersection_prime_complement prime hprime plane element helement hne)

theorem centralizer_plane_normalizes_commutators {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (plane : Subgroup G) :
    Subgroup.centralizer (plane : Set G) ≤
      Subgroup.normalizer (thetaPlaneCommutators prime plane : Set G) := by
  apply normalizes_iSup
  intro element
  apply normalizes_iSup
  intro helement
  apply normalizes_iSup
  intro _
  exact normalizes_commutator_of_normalizes_both _ _ _
    (((Subgroup.centralizer_le (Set.singleton_subset_iff.mpr helement)).trans
      Subgroup.le_normalizer).trans (normalizer_le_normalizer_thetaCoreOf prime hprime _))
    (Subgroup.centralizer_le_normalizer _)

theorem centralizer_plane_normalizes_alpha {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (plane : Subgroup G) :
    Subgroup.centralizer (plane : Set G) ≤
      Subgroup.normalizer (thetaPlaneAlpha prime plane : Set G) := by
  exact (le_inf (centralizer_plane_normalizes_commutators prime hprime plane)
    (centralizer_plane_normalizes_intersection prime hprime plane)).trans
    (Subgroup.inf_normalizer_le_normalizer_sup _ _)

theorem thetaPlaneAlpha_coe_product {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (plane : Subgroup G) :
    (thetaPlaneAlpha prime plane : Set G) =
      (thetaPlaneCommutators prime plane : Set G) * (thetaPlaneIntersection prime plane : Set G) := by
  exact Subgroup.coe_mul_of_right_le_normalizer_left _ _
    ((thetaPlaneIntersection_le_centralizer prime plane).trans
      (centralizer_plane_normalizes_commutators prime hprime plane))

end CFSG.RankThreeEvenClassification.Helpers
