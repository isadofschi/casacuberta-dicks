/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection12/theorem_12_7_e.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_6_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_6_c
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_6_d
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_e
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_3_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.theorem_12_7_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.theorem_12_7_c
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.theorem_12_7_d
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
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
public import Mathlib.GroupTheory.Schreier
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
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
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

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

section Section12

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

/-- Theorem 12.7(e). -/
public theorem CFSG.theorem_12_7_e
    {M E E₁₂ E₁ E₂ E₃ A : Subgroup G} {p : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G)
    (hE : section12EData M E E₁₂ E₁ E₂ E₃)
    (hp : p ∈ section12Tau2Primes M)
    (hA : A ∈ section12RankTwoElementaryAbelianIn p E)
    (hSylow : section12HasNonabelianSylowSubgroup p G) :
    ∃ E₀ : Subgroup G,
      section12ComplementIn E (subgroupCentralizerIn A (section10Msigma M)) E₀ ∧
        ∀ x : G, x ∈ section10Msigma M → x ≠ 1 →
          subgroupPrimeSet (elementCentralizerIn E₀ x) ⊆ section12Tau1Primes M := by
  classical
  obtain ⟨E₀, hE₀comp⟩ := theorem_12_7_d hM hE hp hA hSylow
  refine ⟨E₀, hE₀comp, ?_⟩
  intro x hxσ hxne q hqC
  have hE₀E : E₀ ≤ E := hE₀comp.2.1
  have hC_le_E₀ : elementCentralizerIn E₀ x ≤ E₀ := inf_le_left
  obtain ⟨z, hzC, hzne, hZq⟩ :=
    section12_exists_primeOrder_zpowers_of_prime_dvd_card_pre
      (B := elementCentralizerIn E₀ x) (q := q) hqC
  have hzE₀ : z ∈ E₀ := hC_le_E₀ hzC
  have hzE : z ∈ E := hE₀E hzE₀
  have hZ_E : Subgroup.zpowers z ∈ section10PrimeOrderSubgroupsIn q E := by
    rcases (show Subgroup.zpowers z ≤ elementCentralizerIn E₀ x ∧
        Nat.card (Subgroup.zpowers z) = q.val from hZq) with ⟨hZC, hZcard⟩
    exact ⟨hZC.trans (hC_le_E₀.trans hE₀E), hZcard⟩
  have hqτ :
      q ∈ section12Tau1Primes M ∪ section12Tau2Primes M ∪ section12Tau3Primes M := by
    have hqE : q ∈ subgroupPrimeSet E := by
      rcases (show Subgroup.zpowers z ≤ E ∧
          Nat.card (Subgroup.zpowers z) = q.val from hZ_E) with ⟨hZE, hZcard⟩
      have hqZ : q.val ∣ Nat.card (Subgroup.zpowers z) := by rw [hZcard]
      exact hqZ.trans (Subgroup.card_dvd_of_le hZE)
    exact section12_prime_mem_tau_union_of_mem_E hM hE.1 hqE
  rcases hqτ with hqτ12 | hqτ3
  · rcases hqτ12 with hqτ1 | hqτ2
    · exact hqτ1
    · have hτ2_single : section12Tau2Primes M = {p} :=
        theorem_12_7_a hM hE hp hA hSylow
      have hq_eq_p : q = p := by
        have hq_single : q ∈ ({p} : Set Nat.Primes) := by
          simpa [hτ2_single] using hqτ2
        simpa using hq_single
      have hZ_ne_A0 : Subgroup.zpowers z ≠ subgroupCentralizerIn A (section10Msigma M) := by
        intro hZ_eq_A0
        have hzA0 : z ∈ subgroupCentralizerIn A (section10Msigma M) := by
          rw [← hZ_eq_A0]
          exact Subgroup.mem_zpowers z
        have hzA : z ∈ A := hzA0.1
        have hzE₀' : z ∈ E₀ := hzE₀
        have hzbot : z ∈ (⊥ : Subgroup G) := by
          have hzinf : z ∈ subgroupCentralizerIn A (section10Msigma M) ⊓ E₀ :=
            ⟨hzA0, hzE₀'⟩
          simpa [hE₀comp.2.2.2.eq_bot] using hzinf
        exact hzne (by simpa using hzbot)
      have hZ_Msigma_bot :
          subgroupCentralizerIn (section10Msigma M) (Subgroup.zpowers z) = ⊥ :=
        (theorem_12_7_c (G := G) (M := M) (E := E) (E₁₂ := E₁₂)
          (E₁ := E₁) (E₂ := E₂) (E₃ := E₃) (A := A) (p := p)
          hM hE hp hA hSylow (Subgroup.zpowers z)
          (by simpa [hq_eq_p] using hZ_E) hZ_ne_A0).1
      have hxCz : x ∈ subgroupCentralizerIn (section10Msigma M) (Subgroup.zpowers z) := by
        refine ⟨hxσ, ?_⟩
        have hzCentX : z ∈ Subgroup.centralizer ({x} : Set G) := hzC.2
        change x ∈ Subgroup.centralizer (Subgroup.zpowers z : Set G)
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        rcases Subgroup.mem_zpowers_iff.mp hy with ⟨n, rfl⟩
        have hxz : x * z = z * x := by
          exact (Subgroup.mem_centralizer_iff.mp hzCentX) x (by simp)
        exact (Commute.zpow_right hxz n).eq.symm
      have hxbot : x ∈ (⊥ : Subgroup G) := by
        simpa [hZ_Msigma_bot] using hxCz
      exact False.elim (hxne (by simpa using hxbot))
  · have hCx_bot :
        elementCentralizerIn (section10Msigma M) z = ⊥ :=
      corollary_12_6_d hM hE hp hA z ?_ hzne
    · have hxCz : x ∈ elementCentralizerIn (section10Msigma M) z := by
        refine ⟨hxσ, ?_⟩
        have hzCentX : z ∈ Subgroup.centralizer ({x} : Set G) := hzC.2
        change x ∈ Subgroup.centralizer ({z} : Set G)
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        rw [Set.mem_singleton_iff] at hy
        subst y
        exact ((Subgroup.mem_centralizer_iff.mp hzCentX) x (by simp)).symm
      have hxbot : x ∈ (⊥ : Subgroup G) := by
        simpa [hCx_bot] using hxCz
      exact False.elim (hxne (by simpa using hxbot))
    · rcases (show Subgroup.zpowers z ≤ E ∧
          Nat.card (Subgroup.zpowers z) = q.val from hZ_E) with ⟨hZE, hZcard⟩
      have hzE3 : z ∈ E₃ := by
        have hqZ : q.val ∣ Nat.card (Subgroup.zpowers z) := by rw [hZcard]
        have hZp : IsPGroup q.val (Subgroup.zpowers z) := by
          refine IsPGroup.of_card (p := q.val) (G := Subgroup.zpowers z) (n := 1) ?_
          simpa [pow_one] using hZcard
        have hZsubE : (Subgroup.zpowers z).subgroupOf E ≤ E₃.subgroupOf E := by
          have hE3norm : section10NormalIn E₃ E := (lemma_12_1_b hM hE).2
          rcases hE with ⟨_hcomp, _hE12, _hE1, _hE2, hE3Hall⟩
          rcases hE3Hall with ⟨hE3E, hHallE3⟩
          have hZsub_p : IsPGroup q.val ((Subgroup.zpowers z).subgroupOf E) :=
            hZp.of_equiv
              (Subgroup.subgroupOfEquivOfLe (H := Subgroup.zpowers z) (K := E) hZE).symm
          have : (E₃.subgroupOf E).Normal := hE3norm.2
          exact section12_pSubgroup_le_normal_hall_of_prime_mem hHallE3 hqτ3 hZsub_p
        have hzsub : (⟨z, hzE⟩ : E) ∈ (Subgroup.zpowers z).subgroupOf E := by
          simp [Subgroup.mem_subgroupOf]
        exact hZsubE hzsub
      exact hzE3

public theorem CFSG.section12_E2_global_hall_of_abelian_sylow_pre
    {M E E₁₂ E₁ E₂ E₃ A : Subgroup G} {p : Nat.Primes} {S : Sylow p.val G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hE : section12EData M E E₁₂ E₁ E₂ E₃)
    (hp : p ∈ section12Tau2Primes M)
    (_hA : A ∈ section12RankTwoElementaryAbelianIn p E)
    (_hAS : A ≤ (S : Subgroup G)) (hScomm : IsMulCommutative (S : Subgroup G)) :
    IsHallSubgroup (section12Tau2Primes M) E₂ := by
  classical
  have : Fact p.val.Prime := ⟨p.2⟩
  have hE2HallIn :
      section12HallSubgroupIn (section12Tau2Primes M) E₂ E :=
    section12_E2_hall_in_E hE.2.1 hE.2.2.2.1
  rcases hE2HallIn with ⟨hE2E, hHallE2E⟩
  refine isHallSubgroup_of (G := G) (section12Tau2Primes M) E₂ ?_ ?_
  · intro q hqcard
    have hqcard_sub : q.val ∣ Nat.card (E₂.subgroupOf E) := by
      simpa [natCard_subgroupOf_eq _ _ hE2E] using hqcard
    exact hHallE2E.p_in_pi_of_p_dvd_card q hqcard_sub
  · intro q hqτ2 hqidx
    have hmul : E₂.relIndex E * E.index = E₂.index :=
      Subgroup.relIndex_mul_index hE2E
    have hprod : q.val ∣ E₂.relIndex E * E.index := by
      simpa [hmul] using hqidx
    rcases q.2.dvd_mul.mp hprod with hqrel | hqEidx
    · exact (hHallE2E.p_in_pi_of_p_dvd_index q
        (by simpa [Subgroup.relIndex] using hqrel)) hqτ2
    · obtain ⟨B, hB⟩ :=
        section12_exists_rankTwo_in_E_of_tau2
          (G := G) (M := M) (E := E) (E₁₂ := E₁₂) (E₁ := E₁)
          (E₂ := E₂) (E₃ := E₃) hM hE hqτ2
      have : Fact q.val.Prime := ⟨q.2⟩
      have hBq : IsPGroup q.val B := by
        have hElem := (section12_rankTwo_elementary hB).2
        have : IsElementaryAbelian q.val B := hElem
        exact IsElementaryAbelian.isPGroup q.val B
      obtain ⟨Q, hB_le_Q⟩ :=
        IsPGroup.exists_le_sylow (G := G) (p := q.val) hBq
      have hQcomm : IsMulCommutative (Q : Subgroup G) := by
        by_contra hQnoncomm
        have hτ2_single : section12Tau2Primes M = {q} :=
          theorem_12_7_a (G := G) (M := M) (E := E) (E₁₂ := E₁₂)
            (E₁ := E₁) (E₂ := E₂) (E₃ := E₃) (A := B) (p := q)
            hM hE hqτ2 hB ⟨Q, hQnoncomm⟩
        have hpq : p = q := by
          have hp_single : p ∈ ({q} : Set Nat.Primes) := by
            simpa [hτ2_single] using hp
          simpa using hp_single
        have hq_eq_p : q = p := hpq.symm
        subst q
        obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G S Q
        have hconj_comm :
            IsMulCommutative ((g • S : Sylow p.val G) : Subgroup G) := by
          let : IsMulCommutative (S : Subgroup G) := hScomm
          rw [Sylow.coe_subgroup_smul]
          exact Subgroup.map_isMulCommutative
            (f := (MulAut.conj g).toMonoidHom) (H := (S : Subgroup G))
        have hQcomm : IsMulCommutative (Q : Subgroup G) := by
          rw [← hg]
          exact hconj_comm
        exact hQnoncomm hQcomm
      have hQ_le_CB : (Q : Subgroup G) ≤ Subgroup.centralizer (B : Set G) := by
        intro x hx
        rw [Subgroup.mem_centralizer_iff]
        intro b hb
        exact (setLike_mul_comm
          (s := (Q : Subgroup G)) hx (hB_le_Q hb)).symm
      have hCB_le_E : Subgroup.centralizer (B : Set G) ≤ E := by
        have h6B :=
          corollary_12_6_b (G := G) (M := M) (E := E) (E₁₂ := E₁₂)
            (E₁ := E₁) (E₂ := E₂) (E₃ := E₃) (A := B) (p := q)
            hM hE hqτ2 hB
        simpa [h6B.2.1] using h6B.1
      have hQ_le_E : (Q : Subgroup G) ≤ E := hQ_le_CB.trans hCB_le_E
      exact Q.not_dvd_index
        (hqEidx.trans (Subgroup.index_dvd_of_le hQ_le_E))

public theorem CFSG.section12_tau2_sylow_comm_of_abelian_sylow_pre
    {M E E₁₂ E₁ E₂ E₃ A : Subgroup G} {p q : Nat.Primes}
    {S : Sylow p.val G} (Q : Sylow q.val G)
    (hM : M ∈ section9MaximalSubgroups G)
    (hE : section12EData M E E₁₂ E₁ E₂ E₃)
    (hp : p ∈ section12Tau2Primes M)
    (_hA : A ∈ section12RankTwoElementaryAbelianIn p E)
    (_hAS : A ≤ (S : Subgroup G)) (hScomm : IsMulCommutative (S : Subgroup G))
    (hq : q ∈ section12Tau2Primes M) :
    IsMulCommutative (Q : Subgroup G) := by
  classical
  have : Fact p.val.Prime := ⟨p.2⟩
  by_contra hQnoncomm
  obtain ⟨B, hB⟩ :=
    section12_exists_rankTwo_in_E_of_tau2
      (G := G) (M := M) (E := E) (E₁₂ := E₁₂) (E₁ := E₁)
      (E₂ := E₂) (E₃ := E₃) hM hE hq
  have hτ2_single : section12Tau2Primes M = {q} :=
    theorem_12_7_a (G := G) (M := M) (E := E) (E₁₂ := E₁₂)
      (E₁ := E₁) (E₂ := E₂) (E₃ := E₃) (A := B) (p := q)
      hM hE hq hB ⟨Q, hQnoncomm⟩
  have hpq : p = q := by
    have hp_single : p ∈ ({q} : Set Nat.Primes) := by
      simpa [hτ2_single] using hp
    simpa using hp_single
  have hq_eq_p : q = p := hpq.symm
  subst q
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G S Q
  have hconj_comm :
      IsMulCommutative ((g • S : Sylow p.val G) : Subgroup G) := by
    let : IsMulCommutative (S : Subgroup G) := hScomm
    rw [Sylow.coe_subgroup_smul]
    exact Subgroup.map_isMulCommutative
      (f := (MulAut.conj g).toMonoidHom) (H := (S : Subgroup G))
  have hQcomm : IsMulCommutative (Q : Subgroup G) := by
    rw [← hg]
    exact hconj_comm
  exact hQnoncomm hQcomm


end Section12
