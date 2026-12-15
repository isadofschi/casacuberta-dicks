/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/GroupTheory/SubnormalCores.lean`.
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
import CFSG.GroupTheory.LocalCores.Layer
import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
import CFSG.LocalAnalysis.ComponentClassification.Components
import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SolvableCore
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaCore
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaIntersection
public import CFSG.Open.Defs
import CFSG.Open.MatrixModelCore
import CFSG.Open.OrderForm
public import CFSG.RankThree.LocalRank.SolvablePrimeComplementCore
import CFSG.SignalizerFunctorTheorem.Nonsolvable.SolComponent.Radical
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

namespace CFSG.RankThree

open CFSG CFSG.RankThree.LocalRank

variable {G : Type*} [Group G] [Finite G]

theorem solvable_radical_subnormal_intersection {H : Subgroup G} (hH : H.IsSubnormal) :
    inSubgroup solvableRadical H = H ⊓ solvableRadical G ∧
      (Group.IsSolvable H → H ≤ solvableRadical G) :=
  ⟨CFSG.SignalizerFunctorTheorem.Nonsolvable.map_subtype_solvableRadical_eq_inf hH,
    CFSG.SignalizerFunctorTheorem.Nonsolvable.le_solvableRadical_of_isSubnormal hH⟩

omit [Finite G] in
theorem aschbacherSolvableCore_map_mulEquiv {A B : Type*} [Group A] [Group B] [Finite A]
    {p : ℕ} (hp : p.Prime) (φ : A ≃* B) :
    (aschbacherSolvableCore p A).map φ.toMonoidHom = aschbacherSolvableCore p B := by
  have : Finite B := Finite.of_equiv A φ.toEquiv
  rw [aschbacherSolvableCore_eq_solvablePrimeComplementCore hp,
    aschbacherSolvableCore_eq_solvablePrimeComplementCore hp]
  exact CFSG.RankThreeEvenClassification.Helpers.solvablePrimeComplementCore_map_equiv p hp φ

theorem inSubgroup_aschbacherSolvableCore_top {p : ℕ} (hp : p.Prime) :
    inSubgroup (aschbacherSolvableCore p) (⊤ : Subgroup G) = aschbacherSolvableCore p G :=
  aschbacherSolvableCore_map_mulEquiv hp Subgroup.topEquiv

theorem solvable_prime_complement_core_subnormal_intersection {p : ℕ} (hp : p.Prime)
    {H : Subgroup G} (hH : H.IsSubnormal) :
    inSubgroup (aschbacherSolvableCore p) H = H ⊓ aschbacherSolvableCore p G := by
  rw [inSubgroup_aschbacherSolvableCore_eq_thetaCoreOf hp,
    CFSG.RankThreeEvenClassification.Helpers.thetaCoreOf_subnormal_intersection p hp
      (CFSG.ComponentClassification.Components.chain_of_mathlib_subnormal hH),
    ← inSubgroup_aschbacherSolvableCore_eq_thetaCoreOf hp, inSubgroup_aschbacherSolvableCore_top hp]

end CFSG.RankThree
