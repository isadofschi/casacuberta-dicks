/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection10/proposition_10_10_c.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.corollary_10_7_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.lemma_10_8_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.proposition_10_10_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.theorem_5_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.theorem_5_5_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Cardinalities
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.MinCE
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar
import Mathlib.GroupTheory.Schreier
import Mathlib.LinearAlgebra.Projectivization.Cardinality

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-!
# Statements from BG Section 10

This file records a statement-only scaffold for Section 10 of
`Local Analysis for the Odd Order Theorem`.

The local PDF extraction mangles the Greek letters used in the book. This
module imports the shared Section 10 notation from `FeitThompson.BGsection10.Defs`.
-/

section Section10

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

private theorem CFSG.section10_normalizer_ne_top_of_ne_bot_ne_top_for_10_10
    {Q : Subgroup G} (hQbot : Q ≠ ⊥) (hQtop : Q ≠ ⊤) :
    Subgroup.normalizer (Q : Set G) ≠ ⊤ := by
  intro hnorm_top
  have hQnormal : Q.Normal := Subgroup.normalizer_eq_top_iff.mp hnorm_top
  let : IsSimpleGroup G := IsMinCE.simple
  rcases (haveI := hQnormal; IsSimpleGroup.eq_bot_or_eq_top_of_normal Q) with hbot | htop
  · exact hQbot hbot
  · exact hQtop htop

omit [Group G] [Finite G] [IsMinCE G] in
private theorem CFSG.section10_derivedSubgroup_isPGroup_of_theorem_5_5_a
    {r : ℕ} [Fact r.Prime] (hrodd : r ≠ 2)
    {R : Type*} [Group R] [Finite R] (hnarrow : IsNarrowPGroup r R)
    {A : Subgroup (MulAut R)} [Group.IsSolvable A] (hoddA : Odd (Nat.card A)) :
    IsPGroup r (derivedSubgroup A) := by
  classical
  have hquot_comm : IsMulCommutative (A ⧸ pCore r A) :=
    (theorem_5_5_a (p := r) hrodd (R := R) hnarrow (A := A) hoddA).1
  have hder_le_pcore : derivedSubgroup A ≤ pCore r A := by
    have hcomm_le : _root_.commutator A ≤ pCore r A :=
      (Subgroup.Normal.quotient_commutative_iff_commutator_le
        (N := pCore r A)).1 hquot_comm
    change Subgroup.derivedSeries A 1 ≤ pCore r A
    rw [Subgroup.derivedSeries_one]
    exact hcomm_le
  let Dsub : Subgroup (pCore r A) := (derivedSubgroup A).subgroupOf (pCore r A)
  have hDsubp : IsPGroup r Dsub :=
    (pCore_isPGroup (G := A) (p := r)).to_subgroup Dsub
  simpa [Dsub] using
    hDsubp.of_equiv
      (Subgroup.subgroupOfEquivOfLe (H := derivedSubgroup A) (K := pCore r A)
        hder_le_pcore)

omit [Group G] [Finite G] [IsMinCE G] in
private theorem CFSG.section10_card_eq_one_of_isPGroup_isPGroup_ne
    {R : Type*} [Group R] [Finite R] {p q : ℕ} [Fact p.Prime] [Fact q.Prime]
    (hpq : p ≠ q) (hRp : IsPGroup p R) (hRq : IsPGroup q R) :
    Nat.card R = 1 := by
  rcases hRp.exists_card_eq with ⟨n, hn⟩
  have hq_not_dvd_p : ¬ q ∣ p := by
    intro hqp
    have hq_eq_p : q = p :=
      (Nat.prime_dvd_prime_iff_eq (Fact.out : Nat.Prime q)
        (Fact.out : Nat.Prime p)).mp hqp
    exact hpq hq_eq_p.symm
  have hq_not_dvd_card : ¬ q ∣ Nat.card R := by
    intro hqcard
    rw [hn] at hqcard
    exact hq_not_dvd_p ((Fact.out : Nat.Prime q).dvd_of_dvd_pow hqcard)
  rcases hRq.card_eq_or_dvd with hcard | hqdiv
  · exact hcard
  · exact False.elim (hq_not_dvd_card hqdiv)

public theorem CFSG.section10_le_centralizer_of_le_derived_normalizer_of_narrow
    {p q : Nat.Primes} (hpq : p ≠ q) {P Q : Subgroup G}
    (hPp : IsPGroup p.val P)
    (hPder : P ≤ ambientDerivedSubgroup (Subgroup.normalizer (Q : Set G)))
    (hQq : IsPGroup q.val Q) (hQnarrow : IsNarrowPGroup q.val Q) :
    P ≤ Subgroup.centralizer (Q : Set G) := by
  classical
  have : Fact p.val.Prime := ⟨p.property⟩
  have : Fact q.val.Prime := ⟨q.property⟩
  by_cases hQbot : Q = ⊥
  · intro x _hxP
    rw [Subgroup.mem_centralizer_iff_commutator_eq_one]
    intro y hyQ
    have hy_one : y = 1 := by simpa [hQbot] using hyQ
    simp [hy_one]
  · let N : Subgroup G := Subgroup.normalizer (Q : Set G)
    have hQ_le_N : Q ≤ N := by
      simpa [N] using (Subgroup.le_normalizer (H := Q))
    have hQtop : Q ≠ ⊤ :=
      section10_global_pSubgroup_proper_of_min_ce (G := G) (p := q.val) hQq
    have hNproper : N ≠ ⊤ :=
      section10_normalizer_ne_top_of_ne_bot_ne_top_for_10_10
        (G := G) hQbot hQtop
    have : Group.IsSolvable N :=
      IsMinCE.proper_subgroups_solvable N (lt_top_iff_ne_top.2 hNproper)
    have hNodd : Odd (Nat.card N) :=
      odd_of_card_dvd IsMinCE.odd_order (Subgroup.card_subgroup_dvd_card N)
    have hq_dvd_Q : q.val ∣ Nat.card Q := by
      rcases hQq.card_eq_or_dvd with hcard | hdiv
      · exact False.elim (hQbot ((Subgroup.card_eq_one (H := Q)).mp hcard))
      · exact hdiv
    have hq_dvd_G : q.val ∣ Nat.card G :=
      dvd_trans hq_dvd_Q (Subgroup.card_subgroup_dvd_card Q)
    have hqodd : q.val ≠ 2 := Odd.ne_two_of_dvd_nat IsMinCE.odd_order hq_dvd_G
    let QN : Subgroup N := Q.subgroupOf N
    have : QN.Normal := by
      exact
        (Subgroup.normal_subgroupOf_iff_le_normalizer
          (H := Q) (K := N) hQ_le_N).mpr (by simp [N])
    have hQNnarrow : IsNarrowPGroup q.val QN :=
      section10_isNarrowPGroup_of_equiv
        (p := q.val) (Subgroup.subgroupOfEquivOfLe (H := Q) (K := N) hQ_le_N)
        hQnarrow
    let φ : N →* MulAut QN := MulAut.conjNormal (H := QN)
    let A : Subgroup (MulAut QN) := φ.range
    have hAodd : Odd (Nat.card A) :=
      odd_of_card_dvd hNodd (Subgroup.card_range_dvd φ)
    have : Group.IsSolvable A :=
      Group.isSolvable_of_surjective (f := φ.rangeRestrict) φ.rangeRestrict_surjective
    have hderAq : IsPGroup q.val (derivedSubgroup A) :=
      section10_derivedSubgroup_isPGroup_of_theorem_5_5_a
        (r := q.val) hqodd (R := QN) hQNnarrow (A := A) hAodd
    let ψ : N →* A := φ.rangeRestrict
    have hψsurj : Function.Surjective ψ := φ.rangeRestrict_surjective
    have hmap_der : (derivedSubgroup N).map ψ = derivedSubgroup A := by
      simpa [derivedSubgroup, Subgroup.derivedSeries_one] using
        Subgroup.map_derivedSeries_eq (f := ψ) hψsurj 1
    have hP_le_N : P ≤ N := by
      intro x hxP
      have hxD : x ∈ ambientDerivedSubgroup N := hPder hxP
      rw [ambientDerivedSubgroup, Subgroup.mem_map] at hxD
      rcases hxD with ⟨d, _hdD, hd_eq⟩
      simp [← hd_eq]
    let ιPN : P →* N := {
      toFun := fun x => ⟨(x : G), hP_le_N x.property⟩
      map_one' := by
        ext
        simp
      map_mul' := by
        intro x y
        ext
        simp
    }
    let χ : P →* A := ψ.comp ιPN
    let R : Subgroup A := (⊤ : Subgroup P).map χ
    have htopPp : IsPGroup p.val (⊤ : Subgroup P) := by
      simpa using hPp.to_subgroup (⊤ : Subgroup P)
    have hRp : IsPGroup p.val R := by
      simpa [R] using
        IsPGroup.map (p := p.val) (H := (⊤ : Subgroup P)) htopPp χ
    have hR_le_der : R ≤ derivedSubgroup A := by
      intro a ha
      change a ∈ (⊤ : Subgroup P).map χ at ha
      rw [Subgroup.mem_map] at ha
      rcases ha with ⟨x, _hx, rfl⟩
      have hxD : ((x : P) : G) ∈ ambientDerivedSubgroup N := hPder x.property
      rw [ambientDerivedSubgroup, Subgroup.mem_map] at hxD
      rcases hxD with ⟨d, hdD, hd_eq⟩
      have hnd : (⟨((x : P) : G), hP_le_N x.property⟩ : N) = d :=
        Subtype.ext hd_eq.symm
      have hχ_eq : χ x = ψ d := by
        simpa [χ, ιPN] using congrArg ψ hnd
      rw [hχ_eq]
      have hψd : ψ d ∈ (derivedSubgroup N).map ψ :=
        Subgroup.mem_map_of_mem ψ hdD
      change ψ d ∈ derivedSubgroup A
      rw [← hmap_der]
      exact hψd
    let Rsub : Subgroup (derivedSubgroup A) := R.subgroupOf (derivedSubgroup A)
    have hRsubq : IsPGroup q.val Rsub := hderAq.to_subgroup Rsub
    have hRq : IsPGroup q.val R :=
      by
        simpa [Rsub] using
          hRsubq.of_equiv
            (Subgroup.subgroupOfEquivOfLe (H := R) (K := derivedSubgroup A) hR_le_der)
    have hpq_val : p.val ≠ q.val := by
      intro hpq_val
      exact hpq (Subtype.ext hpq_val)
    have hRcard_one : Nat.card R = 1 :=
      section10_card_eq_one_of_isPGroup_isPGroup_ne hpq_val hRp hRq
    have hRbot : R = ⊥ := Subgroup.card_eq_one.mp hRcard_one
    intro x hxP
    rw [Subgroup.mem_centralizer_iff]
    intro y hyQ
    let xP : P := ⟨x, hxP⟩
    have hxR : χ xP ∈ R := by
      change χ xP ∈ (⊤ : Subgroup P).map χ
      exact Subgroup.mem_map_of_mem χ (by simp)
    have hxRbot : χ xP ∈ (⊥ : Subgroup A) := by
      simpa [R, hRbot] using hxR
    have hχx_one : χ xP = 1 := Subgroup.mem_bot.mp hxRbot
    let xN : N := ⟨x, hP_le_N hxP⟩
    let yN : N := ⟨y, hQ_le_N hyQ⟩
    let yQN : QN := ⟨yN, by simpa [QN, Subgroup.mem_subgroupOf] using hyQ⟩
    have hfix : φ xN yQN = yQN := by
      have hψ_one : ψ xN = 1 := by
        simpa [χ, ιPN, xP, xN] using hχx_one
      have hval : ((ψ xN : A) : MulAut QN) = 1 :=
        congrArg (fun a : A => (a : MulAut QN)) hψ_one
      change ((ψ xN : A) : MulAut QN) yQN = yQN
      simp [hval]
    have hconj : x * y * x⁻¹ = y := by
      have hval := congrArg (fun z : QN => ((z : N) : G)) hfix
      simpa [φ, xN, yQN, yN, QN, MulAut.conjNormal_apply, MulAut.conj_apply,
        mul_assoc] using hval
    have hxy : x * y = y * x := by
      calc
        x * y = (x * y * x⁻¹) * x := by simp [mul_assoc]
        _ = y * x := by rw [hconj]
    exact hxy.symm

/-- Proposition 10.10(c). -/
public theorem CFSG.proposition_10_10_c
    {p q : Nat.Primes} (hpq : p ≠ q) {A Q : Subgroup G}
    (hA : A ∈ section10RankTwoMaximalElementaryAbelianSubgroups p G)
    (hQ : Q ∈ section7HStarFamily (⊤ : Subgroup G) A {q})
    (hqC : q ∈ subgroupPrimeSet (Subgroup.centralizer (A : Set G)))
    (hQshape :
      IsCyclic Q ∨ ∃ B : Subgroup Q, B ∈ section10RankTwoMaximalElementaryAbelianSubgroups q Q) :
    ∃ P : Sylow p.val G, A ≤ (P : Subgroup G) ∧
      (P : Subgroup G) ≤ Subgroup.centralizer (Q : Set G) := by
  classical
  have : Fact p.val.Prime := ⟨p.property⟩
  have : Fact q.val.Prime := ⟨q.property⟩
  obtain ⟨P, hAP, hPder⟩ := proposition_10_10_b (G := G) hpq hA hQ hqC
  have hQπ : IsPiSubgroup (G := G) ({q} : Set Nat.Primes) Q := hQ.1.2.1
  have hQq : IsPGroup q.val Q :=
    section8_isPGroup_of_isPiSubgroup_singleton (G := G) hQπ
  have hq_dvd_G : q.val ∣ Nat.card G :=
    dvd_trans hqC (Subgroup.card_subgroup_dvd_card (Subgroup.centralizer (A : Set G)))
  have hqodd : q.val ≠ 2 := Odd.ne_two_of_dvd_nat IsMinCE.odd_order hq_dvd_G
  have hQnarrow : IsNarrowPGroup q.val Q := by
    rcases hQshape with hQcyc | hQrank
    · let : IsCyclic Q := hQcyc
      refine ⟨hQq, Or.inl ?_⟩
      exact (groupRank_le_one_of_isCyclic Q).trans (by decide)
    · rcases hQrank with ⟨B, hB⟩
      by_cases hQr : groupRank Q ≤ 2
      · exact ⟨hQq, Or.inl hQr⟩
      · have hQr3 : 3 ≤ groupRank Q := by omega
        exact
          (theorem_5_3 (p := q.val) hqodd (R := Q) hQq hQr3).mpr
            ⟨B, hB.1, hB.2⟩
  exact ⟨P, hAP,
    section10_le_centralizer_of_le_derived_normalizer_of_narrow
      (G := G) hpq P.isPGroup hPder hQq hQnarrow⟩

end Section10
