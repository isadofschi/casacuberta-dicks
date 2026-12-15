/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/LocalRank/SolvablePrimeComplementCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.RankThreeEvenClassification.LocalCore
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SolvableCore
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaCore
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaIntersection
public import CFSG.Open.LocalVocabulary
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

namespace CFSG.RankThree.LocalRank

open CFSG

@[expose] noncomputable def aschbacherSolvableCore (p : ℕ) (H : Type*) [Group H] : Subgroup H :=
  inSubgroup (pPrimeCore p) (solvableRadical H)

theorem aschbacherSolvableCore_eq_aschbacherTheta {p : ℕ} (hp : p.Prime) (H : Type*) [Group H] :
    aschbacherSolvableCore p H = CFSG.RankThreeEvenClassification.Helpers.aschbacherTheta H p := by
  have hcore : pPrimeCore p (solvableRadical H) =
      CFSG.RankThreeEvenClassification.Helpers.primeComplementCore (solvableRadical H) p :=
    congrArg sSup (Set.ext fun N => and_congr_right fun _ => hp.coprime_iff_not_dvd)
  simp only [aschbacherSolvableCore, inSubgroup, hcore]
  rfl

theorem solvable_prime_complement_core_characterization {H : Type*} [Group H] [Finite H]
    {p : ℕ} (hp : p.Prime) :
    Group.IsSolvable (aschbacherSolvableCore p H) ∧
    (aschbacherSolvableCore p H).Characteristic ∧
    ¬p ∣ Nat.card (aschbacherSolvableCore p H) ∧
    (∀ N : Subgroup H, N.Normal → Group.IsSolvable N → ¬p ∣ Nat.card N →
      N ≤ aschbacherSolvableCore p H) ∧
    IsGreatest {N : Subgroup H | N.Normal ∧ Group.IsSolvable N ∧ ¬p ∣ Nat.card N}
      (aschbacherSolvableCore p H) ∧
    (∀ M : Subgroup H,
      IsGreatest {N : Subgroup H | N.Normal ∧ Group.IsSolvable N ∧ ¬p ∣ Nat.card N} M →
        M = aschbacherSolvableCore p H) ∧
    ∀ r : ℕ, r.Prime → r ≠ p → pCore r H ≤ aschbacherSolvableCore p H := by
  have hθ := aschbacherSolvableCore_eq_aschbacherTheta hp H
  obtain ⟨hnormal, hsolvable, hcomplement⟩ :=
    CFSG.RankThreeEvenClassification.Helpers.aschbacherTheta_properties H p hp
  have hmax : ∀ N : Subgroup H, N.Normal → Group.IsSolvable N → ¬p ∣ Nat.card N →
      N ≤ aschbacherSolvableCore p H := by
    intro N hN hNs hNp
    rw [hθ, CFSG.RankThreeEvenClassification.Helpers.aschbacherTheta_eq_solvablePrimeComplementCore
      H p hp]
    exact CFSG.RankThreeEvenClassification.Helpers.le_solvablePrimeComplementCore p N hN hNs hNp
  have hgreatest : IsGreatest {N : Subgroup H | N.Normal ∧ Group.IsSolvable N ∧ ¬p ∣ Nat.card N}
      (aschbacherSolvableCore p H) :=
    ⟨hθ ▸ ⟨hnormal, hsolvable, hcomplement⟩, fun N ⟨hN, hNs, hNp⟩ => hmax N hN hNs hNp⟩
  have hchar := CFSG.RankThreeEvenClassification.Helpers.aschbacherTheta_characteristic H p hp
  refine ⟨hθ ▸ hsolvable, hθ ▸ hchar, hθ ▸ hcomplement, hmax, hgreatest,
    fun M hM => hM.unique hgreatest, ?_⟩
  intro r hr hrp
  have : Fact r.Prime := ⟨hr⟩
  have hpg : IsPGroup r (pCore r H) := pCore_isPGroup
  have : Group.IsNilpotent (pCore r H) := hpg.isNilpotent
  apply hmax _ pCore_normal inferInstance
  intro hdvd
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hpg
  rw [hk] at hdvd
  exact hrp ((Nat.prime_dvd_prime_iff_eq hp hr).mp (hp.dvd_of_dvd_pow hdvd)).symm

instance aschbacherSolvableCore_normal (p : ℕ) (H : Type*) [Group H] :
    (aschbacherSolvableCore p H).Normal := by
  have : (solvableRadical H).Normal := Subgroup.sSup_normal _ fun _ hN => hN.1
  exact ConjAct.normal_of_characteristic_of_normal

theorem aschbacherSolvableCore_eq_solvablePrimeComplementCore {p : ℕ} (hp : p.Prime)
    (H : Type*) [Group H] [Finite H] :
    aschbacherSolvableCore p H =
      CFSG.RankThreeEvenClassification.Helpers.solvablePrimeComplementCore H p := by
  rw [aschbacherSolvableCore_eq_aschbacherTheta hp,
    CFSG.RankThreeEvenClassification.Helpers.aschbacherTheta_eq_solvablePrimeComplementCore H p hp]

theorem inSubgroup_aschbacherSolvableCore_eq_thetaCoreOf {p : ℕ} (hp : p.Prime) {X : Type*}
    [Group X] [Finite X] (K : Subgroup X) :
    inSubgroup (aschbacherSolvableCore p) K =
      CFSG.RankThreeEvenClassification.Helpers.thetaCoreOf p K := by
  simp only [inSubgroup, CFSG.RankThreeEvenClassification.Helpers.thetaCoreOf,
    aschbacherSolvableCore_eq_solvablePrimeComplementCore hp]

end CFSG.RankThree.LocalRank
