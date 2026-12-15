/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/LocalRank/ThetaPlaneAlpha.lean`.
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
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlane
import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlaneProduct
import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlaneTransport
public import CFSG.RankThree.LocalRank.SolvablePrimeComplementCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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

namespace CFSG.RankThree.LocalRank

open CFSG CFSG.RankThreeEvenClassification.Helpers
open scoped Pointwise

@[expose] noncomputable def thetaT (p : ℕ) {X : Type*} [Group X] (B : Subgroup X) : Subgroup X :=
  ⨅ (b : X) (_ : b ∈ B) (_ : b ≠ 1),
    inSubgroup (aschbacherSolvableCore p) (Subgroup.centralizer ({b} : Set X))

@[expose] noncomputable def thetaJ (p : ℕ) {X : Type*} [Group X] (B : Subgroup X) : Subgroup X :=
  ⨆ (b : X) (_ : b ∈ B) (_ : b ≠ 1),
    ⁅inSubgroup (aschbacherSolvableCore p) (Subgroup.centralizer ({b} : Set X)), B⁆

@[expose] noncomputable def thetaAlpha (p : ℕ) {X : Type*} [Group X] (B : Subgroup X) :
    Subgroup X :=
  thetaJ p B ⊔ thetaT p B

theorem thetaT_eq_thetaPlaneIntersection {p : ℕ} (hp : p.Prime) {X : Type*} [Group X] [Finite X]
    (B : Subgroup X) : thetaT p B = thetaPlaneIntersection p B := by
  simp only [thetaT, thetaPlaneIntersection, inSubgroup_aschbacherSolvableCore_eq_thetaCoreOf hp]

theorem thetaJ_eq_thetaPlaneCommutators {p : ℕ} (hp : p.Prime) {X : Type*} [Group X] [Finite X]
    (B : Subgroup X) : thetaJ p B = thetaPlaneCommutators p B := by
  simp only [thetaJ, thetaPlaneCommutators, inSubgroup_aschbacherSolvableCore_eq_thetaCoreOf hp]

theorem thetaAlpha_eq_thetaPlaneAlpha {p : ℕ} (hp : p.Prime) {X : Type*} [Group X] [Finite X]
    (B : Subgroup X) : thetaAlpha p B = thetaPlaneAlpha p B := by
  rw [thetaAlpha, thetaPlaneAlpha, thetaT_eq_thetaPlaneIntersection hp,
    thetaJ_eq_thetaPlaneCommutators hp]

theorem theta_plane_alpha_product_equivariance {X : Type*} [Group X] [Finite X] {p : ℕ}
    (hp : p.Prime) (B : Subgroup X) (hBcard : Nat.card B = p ^ 2) :
    Group.IsSolvable (thetaT p B) ∧ ¬p ∣ Nat.card (thetaT p B) ∧
    thetaT p B ≤ Subgroup.centralizer (B : Set X) ∧
    ((thetaT p B).subgroupOf (Subgroup.centralizer (B : Set X))).Normal ∧
    thetaT p B ≤ inSubgroup (aschbacherSolvableCore p) (Subgroup.centralizer (B : Set X)) ∧
    Subgroup.centralizer (B : Set X) ≤ Subgroup.normalizer (thetaJ p B : Set X) ∧
    Subgroup.centralizer (B : Set X) ≤ Subgroup.normalizer (thetaAlpha p B : Set X) ∧
    thetaAlpha p B = thetaJ p B ⊔ thetaT p B ∧
    (thetaAlpha p B : Set X) = (thetaJ p B : Set X) * (thetaT p B : Set X) := by
  have hne : B ≠ ⊥ := by
    intro hbot
    rw [hbot, Subgroup.card_bot] at hBcard
    have := Nat.one_lt_pow (by norm_num : 2 ≠ 0) hp.one_lt
    omega
  obtain ⟨⟨b, hb⟩, hb1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hne
  have hb1' : b ≠ 1 := fun h => hb1 (Subtype.ext h)
  rw [thetaAlpha_eq_thetaPlaneAlpha hp, thetaT_eq_thetaPlaneIntersection hp,
    thetaJ_eq_thetaPlaneCommutators hp, inSubgroup_aschbacherSolvableCore_eq_thetaCoreOf hp]
  have hle := thetaPlaneIntersection_le_centralizer p B
  exact ⟨thetaPlaneIntersection_solvable p hp B b hb hb1',
    thetaPlaneIntersection_prime_complement p hp B b hb hb1', hle,
    (Subgroup.normal_subgroupOf_iff_le_normalizer hle).mpr
      (centralizer_plane_normalizes_intersection p hp B),
    thetaPlaneIntersection_le_fixed_theta p hp B b hb hb1',
    centralizer_plane_normalizes_commutators p hp B, centralizer_plane_normalizes_alpha p hp B,
    rfl, thetaPlaneAlpha_coe_product p hp B⟩

theorem thetaT_map_equiv {p : ℕ} (hp : p.Prime) {X Y : Type*} [Group X] [Group Y] [Finite X]
    [Finite Y] (φ : X ≃* Y) (B : Subgroup X) :
    (thetaT p B).map φ.toMonoidHom = thetaT p (B.map φ.toMonoidHom) := by
  rw [thetaT_eq_thetaPlaneIntersection hp, thetaT_eq_thetaPlaneIntersection hp]
  exact thetaPlaneIntersection_map_equiv p hp φ B

theorem thetaJ_map_equiv {p : ℕ} (hp : p.Prime) {X Y : Type*} [Group X] [Group Y] [Finite X]
    [Finite Y] (φ : X ≃* Y) (B : Subgroup X) :
    (thetaJ p B).map φ.toMonoidHom = thetaJ p (B.map φ.toMonoidHom) := by
  rw [thetaJ_eq_thetaPlaneCommutators hp, thetaJ_eq_thetaPlaneCommutators hp]
  exact thetaPlaneCommutators_map_equiv p hp φ B

theorem thetaAlpha_map_equiv {p : ℕ} (hp : p.Prime) {X Y : Type*} [Group X] [Group Y]
    [Finite X] [Finite Y] (φ : X ≃* Y) (B : Subgroup X) :
    (thetaAlpha p B).map φ.toMonoidHom = thetaAlpha p (B.map φ.toMonoidHom) := by
  rw [thetaAlpha_eq_thetaPlaneAlpha hp, thetaAlpha_eq_thetaPlaneAlpha hp]
  exact thetaPlaneAlpha_map_equiv p hp φ B

theorem thetaAlpha_conjugate {p : ℕ} (hp : p.Prime) {X : Type*} [Group X] [Finite X]
    (B : Subgroup X) (g : X) : conjugate (thetaAlpha p B) g = thetaAlpha p (conjugate B g) := by
  simp only [conjugate]
  exact thetaAlpha_map_equiv hp (MulAut.conj g⁻¹) B

end CFSG.RankThree.LocalRank
