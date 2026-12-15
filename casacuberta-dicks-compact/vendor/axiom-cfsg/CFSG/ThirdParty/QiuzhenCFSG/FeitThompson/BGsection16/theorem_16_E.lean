/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection16/theorem_16_E.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.corollary_10_7_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection13.theorem_13_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.corollary_14_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.theorem_16_C
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.theorem_16_D
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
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
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar
import Mathlib.GroupTheory.Schreier
import Mathlib.Order.Preorder.Finite

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-! # Theorem 16 e from BG Section 16 -/

section MainResults

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]
omit [Finite G] [IsMinCE G] in
private theorem CFSG.section16_conjugatesOfSetBySet_univ_eq_section14ConjugacyClosure
    (X : Set G) :
    section16ConjugatesOfSetBySet X Set.univ = section14ConjugacyClosure X := by
  ext z
  constructor
  · rintro ⟨x, hx, g, _hg, rfl⟩
    refine ⟨x, hx, g⁻¹, ?_⟩
    simp [mul_assoc]
  · rintro ⟨x, hx, g, rfl⟩
    refine ⟨x, hx, g⁻¹, by simp, ?_⟩
    simp [mul_assoc]

private theorem CFSG.section16_tildeM_section14R_eq
    (M : Subgroup G) :
    section16TildeM M (fun x : G => section14R x) = section14Tilde M := by
  ext y
  constructor
  · rintro ⟨x, hxMσ, hxne, r, hr, rfl⟩
    exact ⟨x, hxMσ, hxne, r, hr, rfl⟩
  · rintro ⟨x, hxMσ, hxne, r, hr, rfl⟩
    exact ⟨x, hxMσ, hxne, r, hr, rfl⟩

omit [Finite G] [IsMinCE G] in
private theorem CFSG.section16_conjugacyClassRepresentatives_of_list
    {Ms : List (Subgroup G)}
    (hMs : section16MaximalConjugacyRepresentatives (G := G) Ms) :
    section14ConjugacyClassRepresentatives (fun i : Fin Ms.length => Ms.get i) := by
  classical
  constructor
  · intro i
    exact hMs.1 (Ms.get i) (List.get_mem Ms i)
  · intro H hH
    rcases hMs.2.2 H hH with ⟨M0, hM0, huniq⟩
    rcases List.mem_iff_get.mp hM0.1 with ⟨i0, hi0⟩
    refine ⟨i0, ?_, ?_⟩
    · change section14ConjugateSubgroups H (Ms.get i0)
      rw [hi0]
      simpa [section14ConjugateSubgroups] using hM0.2
    · intro j hj
      have hMj :
          Ms.get j ∈ Ms ∧ ∃ g : G, H = (Ms.get j).conjBy g := by
        exact ⟨List.get_mem Ms j, by simpa [section14ConjugateSubgroups] using hj⟩
      have hget_j : Ms.get j = M0 := huniq (Ms.get j) hMj
      have hget_i : Ms.get i0 = M0 := by
        simpa [hi0]
      exact (hMs.2.1.get_inj_iff).1 (hget_j.trans hget_i.symm)

private theorem CFSG.section16_tildeGForRepresentatives_section14_iUnion_eq
    (Ms : List (Subgroup G)) :
    section16TildeGForRepresentatives Ms (fun _ x => section14R x) =
      ⋃ i : Fin Ms.length, section14ConjugacyClosure (section14Tilde (Ms.get i)) := by
  ext y
  constructor
  · rintro ⟨M, hMmem, hyM⟩
    rcases List.mem_iff_get.mp hMmem with ⟨i, hi⟩
    rw [section16_conjugatesOfSetBySet_univ_eq_section14ConjugacyClosure,
      section16_tildeM_section14R_eq] at hyM
    exact Set.mem_iUnion.mpr ⟨i, by rw [hi]; exact hyM⟩
  · intro hy
    rcases Set.mem_iUnion.mp hy with ⟨i, hyi⟩
    refine ⟨Ms.get i, List.get_mem Ms i, ?_⟩
    rw [section16_conjugatesOfSetBySet_univ_eq_section14ConjugacyClosure,
      section16_tildeM_section14R_eq]
    exact hyi


/-- Theorem E(2): the prime divisors of `G` are the disjoint union of the
sets `sigma(M_i)` for maximal subgroup conjugacy-class representatives. -/
public theorem CFSG.theorem_16_E_2
    (Ms : List (Subgroup G))
    (hMs : section16MaximalConjugacyRepresentatives (G := G) Ms) :
    section16ListDisjointUnion (Ms.map section10SigmaPrimes)
      (subgroupPrimeSet (⊤ : Subgroup G)) := by
  classical
  refine ⟨?_, ?_⟩
  · intro q
    constructor
    · intro hq
      have : Fact q.val.Prime := ⟨q.property⟩
      let P : Sylow q.val G := Classical.choice (Sylow.nonempty (p := q.val) (G := G))
      have hPne : (P : Subgroup G) ≠ ⊥ := by
        intro hPbot
        have hqG : q.val ∣ Nat.card G := by
          simpa [subgroupPrimeSet] using hq
        have hqIndex : q.val ∣ (P : Subgroup G).index := by
          simpa [hPbot, Subgroup.index_bot] using hqG
        exact P.not_dvd_index hqIndex
      have hPnontrivial : Nontrivial (P : Subgroup G) :=
        (Subgroup.nontrivial_iff_ne_bot (H := (P : Subgroup G))).2 hPne
      have hnorm_proper : Subgroup.normalizer ((P : Subgroup G) : Set G) ≠ ⊤ :=
        section10_sylow_normalizer_ne_top_of_ne_bot (G := G) P hPne
      rcases section9_exists_maximalSubgroupsContaining_of_ne_top (G := G) hnorm_proper with
        ⟨M, hMcont⟩
      have hM : M ∈ section9MaximalSubgroups G := hMcont.1
      have hP_le_M : (P : Subgroup G) ≤ M :=
        (Subgroup.le_normalizer : (P : Subgroup G) ≤
          Subgroup.normalizer ((P : Subgroup G) : Set G)).trans hMcont.2
      let PM : Sylow q.val M := P.subtype hP_le_M
      have hPMmap : section10AmbientSylowSubgroup M PM = (P : Subgroup G) := by
        change Subgroup.map M.subtype ((P : Subgroup G).subgroupOf M) = (P : Subgroup G)
        exact Subgroup.map_subgroupOf_eq_of_le hP_le_M
      have hqP : q ∈ subgroupPrimeSet (P : Subgroup G) := by
        rcases (IsPGroup.nontrivial_iff_card (p := q.val) (G := P) (hG := P.isPGroup)).mp
            hPnontrivial with ⟨n, hnpos, hcard⟩
        rw [subgroupPrimeSet, hcard]
        exact dvd_pow_self _ hnpos.ne'
      have hqM : q ∈ subgroupPrimeSet M :=
        section8_subgroupPrimeSet_mono hP_le_M hqP
      have hpσM : q ∈ section10SigmaPrimes M := by
        refine ⟨hqM, PM, ?_⟩
        simpa [hPMmap] using hMcont.2
      rcases hMs.2.2 M hM with ⟨R, hR, huniq⟩
      rcases hR with ⟨hRmem, ⟨g, hMg⟩⟩
      have hpσR : q ∈ section10SigmaPrimes R := by
        rw [hMg, section16_sigmaPrimes_conjBy (G := G) R g] at hpσM
        exact hpσM
      rcases List.mem_iff_get.mp hRmem with ⟨iM, hiM⟩
      let i : Fin (Ms.map section10SigmaPrimes).length :=
        ⟨iM.1, by simp [List.length_map]⟩
      refine ⟨i, ?_⟩
      have hpσMi : q ∈ section10SigmaPrimes (Ms.get iM) := by
        simpa [hiM.symm] using hpσR
      simpa [i, List.length_map] using hpσMi
    · rintro ⟨i, hqi⟩
      let iM : Fin Ms.length := ⟨i.1, by simpa [List.length_map] using i.2⟩
      have hqiM : q ∈ section10SigmaPrimes (Ms.get iM) := by
        simpa [iM, List.length_map] using hqi
      exact section8_subgroupPrimeSet_mono
        (le_top : Ms.get iM ≤ (⊤ : Subgroup G)) hqiM.1
  · intro i j hij
    let iM : Fin Ms.length := ⟨i.1, by simpa [List.length_map] using i.2⟩
    let jM : Fin Ms.length := ⟨j.1, by simpa [List.length_map] using j.2⟩
    let Mi : Subgroup G := Ms.get iM
    let Mj : Subgroup G := Ms.get jM
    have hMi_mem : Mi ∈ Ms := by
      simp [Mi]
    have hMj_mem : Mj ∈ Ms := by
      simp [Mj]
    have hMi : Mi ∈ section9MaximalSubgroups G := hMs.1 Mi hMi_mem
    have hMj : Mj ∈ section9MaximalSubgroups G := hMs.1 Mj hMj_mem
    have hnotconj : section12NotConjugate Mj Mi := by
      intro g hconj
      rcases hMs.2.2 Mi hMi with ⟨R, hR, huniq⟩
      have hMi_eq_R : Mi = R := huniq Mi
        ⟨hMi_mem, ⟨1, by simpa using (section8_conjBy_one (G := G) Mi).symm⟩⟩
      have hMj_eq_R : Mj = R := huniq Mj ⟨hMj_mem, ⟨g, hconj.symm⟩⟩
      have hget_eq : Mi = Mj := hMi_eq_R.trans hMj_eq_R.symm
      have hlist_eq : Ms.get iM = Ms.get jM := by
        simpa [Mi, Mj] using hget_eq
      have hidx : iM = jM := (hMs.2.1.get_inj_iff).1 hlist_eq
      have hij' : i = j := by
        apply Fin.ext
        simpa [iM, jM] using congrArg Fin.val hidx
      exact hij hij'
    have hdis := theorem_13_9 (G := G) hMi hMj hnotconj
    simpa [Mi, Mj, iM, jM, List.length_map] using hdis


/-- The no-Type-`P` cover component of Theorem E(3), split out so PF8 can use
it without choosing a Type-`P` representative. -/
public theorem CFSG.theorem_16_E_3_noP_nonidentity_eq_tildeG
    (Ms : List (Subgroup G))
    (hMs : section16MaximalConjugacyRepresentatives (G := G) Ms)
    (hNoP : ∀ H : Subgroup G, ¬ section16MaximalTypeP H) :
    section16NonidentityElements (Set.univ : Set G) =
      section16TildeGForRepresentatives Ms (fun _ x => section14R x) := by
  classical
  let Ms14 : Fin Ms.length → Subgroup G := fun i => Ms.get i
  have hMs14 : section14ConjugacyClassRepresentatives (G := G) Ms14 := by
    simpa [Ms14] using section16_conjugacyClassRepresentatives_of_list (G := G) hMs
  have hTildeUnion :
      section16TildeGForRepresentatives Ms (fun _ x => section14R x) =
        ⋃ i : Fin Ms.length, section14ConjugacyClosure (section14Tilde (Ms14 i)) := by
    simpa [Ms14] using
      section16_tildeGForRepresentatives_section14_iUnion_eq (G := G) Ms
  have hPempty : section14MFamilyP G = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro H hH
    exact hNoP H (by simpa [section16MaximalTypeP] using hH)
  have hcover :=
    (corollary_14_9_a (G := G) (Ms := Ms14) hMs14 hPempty).2
  calc
    section16NonidentityElements (Set.univ : Set G) = ({g : G | g ≠ 1} : Set G) := by
      ext g
      simp [section16NonidentityElements]
    _ = ⋃ i : Fin Ms.length, section14ConjugacyClosure (section14Tilde (Ms14 i)) := hcover
    _ = section16TildeGForRepresentatives Ms (fun _ x => section14R x) :=
      hTildeUnion.symm


end MainResults
