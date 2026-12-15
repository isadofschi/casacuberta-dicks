/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection12/corollary_12_6_c.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_6_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_6_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_d
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_2_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_2_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_3_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.proposition_12_4_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.theorem_12_5_e
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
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

/-- Corollary 12.6(c). -/
public theorem CFSG.corollary_12_6_c
    {M E E₁₂ E₁ E₂ E₃ A : Subgroup G} {p : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G)
    (hE : section12EData M E E₁₂ E₁ E₂ E₃)
    (hp : p ∈ section12Tau2Primes M)
    (hA : A ∈ section12RankTwoElementaryAbelianIn p E) :
    ∀ X : Subgroup G, X ∈ section10PrimeOrderSubgroupsIn p A →
      subgroupCentralizerIn (section10Msigma M) X ≠ ⊥ →
        section9MaximalSubgroupsContaining (Subgroup.centralizer (X : Set G)) = {M} := by
  classical
  intro X hX hCX
  have hA_M : A ∈ section12RankTwoElementaryAbelianIn p M :=
    section12_rankTwo_of_EData hE hA
  have hCproper : Subgroup.centralizer (X : Set G) ≠ ⊤ := by
    intro hCtop
    have htop_le_norm :
        (⊤ : Subgroup G) ≤ Subgroup.normalizer (X : Set G) := by
      simpa [hCtop] using (centralizer_le_normalizer X)
    exact section12_normalizer_ne_top_of_ne_bot_ne_top_pre
      (section12_primeOrder_ne_bot hX) (section12_primeOrder_ne_top_pre hX)
      (top_le_iff.mp htop_le_norm)
  obtain ⟨M₀, hM₀⟩ :=
    section12_exists_maximalSubgroupsContaining_of_ne_top_pre (G := G) hCproper
  have huniq :
      ∀ L : Subgroup G,
        L ∈ section9MaximalSubgroupsContaining (Subgroup.centralizer (X : Set G)) →
          L = M := by
    intro L hL
    by_contra hLM
    have hA_le_L : A ≤ L := by
      intro a ha
      have haC : a ∈ Subgroup.centralizer (X : Set G) :=
        section12_rankTwo_le_centralizer_of_primeOrder_pre
          (section12_rankTwo_elementary hA_M) hX ha
      exact hL.2 haC
    have hL_A : L ∈ section9MaximalSubgroupsContaining A := ⟨hL.1, hA_le_L⟩
    have hSinf : section10Msigma M ⊓ L = ⊥ :=
      theorem_12_5_e hM hp hA_M L hL_A hLM
    have hCX_le_inf :
        subgroupCentralizerIn (section10Msigma M) X ≤ section10Msigma M ⊓ L := by
      intro x hx
      exact ⟨hx.1, hL.2 hx.2⟩
    have hCXbot : subgroupCentralizerIn (section10Msigma M) X = ⊥ :=
      le_bot_iff.mp (by
        rw [← hSinf]
        exact hCX_le_inf)
    exact hCX hCXbot
  have hM₀_eq : M₀ = M := huniq M₀ hM₀
  have hM_mem :
      M ∈ section9MaximalSubgroupsContaining (Subgroup.centralizer (X : Set G)) := by
    simpa [hM₀_eq] using hM₀
  ext L
  constructor
  · intro hL
    simpa using huniq L hL
  · intro hL
    simpa [Set.mem_singleton_iff.mp hL] using hM_mem

omit [IsMinCE G] in
public theorem CFSG.section12_exists_primeOrder_zpowers_in_pre
    {B : Subgroup G} {x : G} (hxB : x ∈ B) (hxne : x ≠ 1) :
    ∃ q : Nat.Primes, ∃ z : G,
      z ∈ Subgroup.zpowers x ∧ z ∈ B ∧ z ≠ 1 ∧
        Subgroup.zpowers z ∈ section10PrimeOrderSubgroupsIn q B := by
  classical
  have hcard_ne_one : Nat.card (Subgroup.zpowers x) ≠ 1 := by
    intro hcard
    have hzbot : Subgroup.zpowers x = ⊥ :=
      (Subgroup.card_eq_one (H := Subgroup.zpowers x)).1 hcard
    have hxbot : x ∈ (⊥ : Subgroup G) := by
      simpa [hzbot] using (Subgroup.mem_zpowers x)
    exact hxne (by simpa using hxbot)
  rcases Nat.exists_prime_and_dvd hcard_ne_one with ⟨q, hqprime, hqdiv⟩
  let q' : Nat.Primes := ⟨q, hqprime⟩
  have : Fact q.Prime := ⟨hqprime⟩
  obtain ⟨z₀, hz₀_order⟩ :=
    exists_prime_orderOf_dvd_card' (G := Subgroup.zpowers x) q hqdiv
  let z : G := z₀
  have hz_zpowx : z ∈ Subgroup.zpowers x := z₀.property
  have hzB : z ∈ B := (Subgroup.zpowers_le.2 hxB) hz_zpowx
  have hz_order : orderOf z = q := by
    simpa [z, Subgroup.orderOf_coe] using hz₀_order
  have hz_ne : z ≠ 1 := by
    intro hz1
    have hq_one : q = 1 := by
      rw [← hz_order, hz1, orderOf_one]
    exact hqprime.ne_one hq_one
  have hX_le_B : Subgroup.zpowers z ≤ B := Subgroup.zpowers_le.2 hzB
  have hX_card : Nat.card (Subgroup.zpowers z) = q'.val := by
    rw [Nat.card_zpowers]
    exact hz_order
  exact ⟨q', z, hz_zpowx, hzB, hz_ne,
    by simpa [section10PrimeOrderSubgroupsIn, Nat.card_zpowers] using ⟨hzB, hz_order⟩⟩

omit [IsMinCE G] in
public theorem CFSG.section12_exists_primeOrder_zpowers_of_prime_dvd_card_pre
    {B : Subgroup G} {q : Nat.Primes} (hqB : q.val ∣ Nat.card B) :
    ∃ z : G, z ∈ B ∧ z ≠ 1 ∧
      Subgroup.zpowers z ∈ section10PrimeOrderSubgroupsIn q B := by
  classical
  have : Fact q.val.Prime := ⟨q.property⟩
  obtain ⟨z₀, hz₀_order⟩ := exists_prime_orderOf_dvd_card' (G := B) q.val hqB
  let z : G := z₀
  have hzB : z ∈ B := z₀.property
  have hz_order : orderOf z = q.val := by
    simpa [z, Subgroup.orderOf_coe] using hz₀_order
  have hz_ne : z ≠ 1 := by
    intro hz1
    have hq_one : q.val = 1 := by
      rw [← hz_order, hz1, orderOf_one]
    exact q.property.ne_one hq_one
  have hX_card : Nat.card (Subgroup.zpowers z) = q.val := by
    rw [Nat.card_zpowers]
    exact hz_order
  exact ⟨z, hzB, hz_ne,
    by
      simpa [section10PrimeOrderSubgroupsIn] using
        (⟨Subgroup.zpowers_le.2 hzB, hX_card⟩ :
          Subgroup.zpowers z ≤ B ∧ Nat.card (Subgroup.zpowers z) = q.val)⟩

omit [Finite G] [IsMinCE G] in
public theorem CFSG.section12_elementCentralizerIn_le_subgroupCentralizerIn_zpowers_of_mem_zpowers_pre
    {H : Subgroup G} {x z : G} (hz : z ∈ Subgroup.zpowers x) :
    elementCentralizerIn H x ≤ subgroupCentralizerIn H (Subgroup.zpowers z) := by
  intro y hy
  rcases (by simpa [elementCentralizerIn] using hy) with ⟨hyH, hyCx⟩
  refine ⟨hyH, ?_⟩
  have hyCxpow : y ∈ Subgroup.centralizer (Subgroup.zpowers x : Set G) :=
    section12_centralizer_singleton_le_centralizer_zpowers_pre (G := G) (a := x) hyCx
  have hZle : (Subgroup.zpowers z : Set G) ⊆ (Subgroup.zpowers x : Set G) :=
    Subgroup.zpowers_le.2 hz
  exact (Subgroup.centralizer_le hZle) hyCxpow

public theorem CFSG.section12_not_normalizer_primeOrder_le_M_of_tau13_pre
    {M X : Subgroup G} {q : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G)
    (hXp : IsPGroup q.val X) (hXne : X ≠ ⊥) (hXM : X ≤ M)
    (hqτ13 : q ∈ section12Tau1Primes M ∪ section12Tau3Primes M) :
    ¬ Subgroup.normalizer (X : Set G) ≤ M := by
  intro hNXM
  have hMcont :
      M ∈ section9MaximalSubgroupsContaining (Subgroup.normalizer (X : Set G)) :=
    ⟨hM, hNXM⟩
  have hnot : section12NotConjugate M M :=
    lemma_12_2_b (G := G) (M := M) (Mstar := M) (X := X) (p := q)
      hM hXp hXne hXM hMcont (Or.inr hqτ13)
  exact hnot 1 (section8_conjBy_one M)

public theorem CFSG.section12_subgroupCentralizerIn_primeOrder_eq_bot_of_tau13_pre
    {M E E₁₂ E₁ E₂ E₃ A X : Subgroup G} {p q : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G)
    (hE : section12EData M E E₁₂ E₁ E₂ E₃)
    (hp : p ∈ section12Tau2Primes M)
    (hA : A ∈ section12RankTwoElementaryAbelianIn p E)
    (hXM : X ≤ M) (hXcard : Nat.card X = q.val)
    (hqτ13 : q ∈ section12Tau1Primes M ∪ section12Tau3Primes M)
    (hA_normX : A ≤ Subgroup.normalizer (X : Set G)) :
    subgroupCentralizerIn (section10Msigma M) X = ⊥ := by
  classical
  have : Fact q.val.Prime := ⟨q.2⟩
  have hX_M : X ∈ section10PrimeOrderSubgroupsIn q M := by
    simpa [section10PrimeOrderSubgroupsIn] using ⟨hXM, hXcard⟩
  have hXp : IsPGroup q.val X := by
    refine IsPGroup.of_card (p := q.val) (G := X) (n := 1) ?_
    simpa [pow_one] using hXcard
  have hXne : X ≠ ⊥ := section12_primeOrder_ne_bot hX_M
  have hXtop : X ≠ ⊤ := section12_primeOrder_ne_top_pre hX_M
  have hnotN :
      ¬ Subgroup.normalizer (X : Set G) ≤ M :=
    section12_not_normalizer_primeOrder_le_M_of_tau13_pre hM hXp hXne hXM hqτ13
  have hNproper : Subgroup.normalizer (X : Set G) ≠ ⊤ :=
    section12_normalizer_ne_top_of_ne_bot_ne_top_pre hXne hXtop
  obtain ⟨Mstar, hMstar⟩ :=
    section12_exists_maximalSubgroupsContaining_of_ne_top_pre (G := G) hNproper
  have hMstar_ne : Mstar ≠ M := by
    intro hEq
    apply hnotN
    simpa [hEq] using hMstar.2
  have hA_M : A ∈ section12RankTwoElementaryAbelianIn p M :=
    section12_rankTwo_of_EData hE hA
  have hA_le_Mstar : A ≤ Mstar := hA_normX.trans hMstar.2
  have hσinf :
      section10Msigma M ⊓ Mstar = ⊥ :=
    theorem_12_5_e hM hp hA_M Mstar ⟨hMstar.1, hA_le_Mstar⟩ hMstar_ne
  have hC_le_inf :
      subgroupCentralizerIn (section10Msigma M) X ≤ section10Msigma M ⊓ Mstar := by
    intro y hy
    exact ⟨hy.1, hMstar.2 ((centralizer_le_normalizer X) hy.2)⟩
  exact le_bot_iff.mp (by
    rw [← hσinf]
    exact hC_le_inf)

public theorem CFSG.section12_rankTwo_le_normalizer_of_le_E3_pre
    {M E E₁₂ E₁ E₂ E₃ A X : Subgroup G} {p : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G)
    (hE : section12EData M E E₁₂ E₁ E₂ E₃)
    (hA : A ∈ section12RankTwoElementaryAbelianIn p E)
    (hXE3 : X ≤ E₃) :
    A ≤ Subgroup.normalizer (X : Set G) := by
  classical
  have hE3cyc : IsCyclic E₃ := (lemma_12_1_d hM hE).2
  have : IsCyclic E₃ := hE3cyc
  have hXchar : (X.subgroupOf E₃).Characteristic :=
    section12_subgroup_characteristic_of_cyclic (X.subgroupOf E₃)
  have hNormE3_le_NormX :
      Subgroup.normalizer (E₃ : Set G) ≤ Subgroup.normalizer (X : Set G) := by
    have : (X.subgroupOf E₃).Characteristic := hXchar
    have hle :
        Subgroup.normalizer (E₃ : Set G) ≤
          Subgroup.normalizer ((X.subgroupOf E₃).map E₃.subtype : Set G) :=
      section8_normalizer_map_subtype_le_of_characteristic
        (H := E₃) (K := X.subgroupOf E₃)
    have hmap : (X.subgroupOf E₃).map E₃.subtype = X :=
      Subgroup.map_subgroupOf_eq_of_le hXE3
    simpa [hmap] using hle
  have hE3norm : section10NormalIn E₃ E := (lemma_12_1_b hM hE).2
  have hE_le_normE3 : E ≤ Subgroup.normalizer (E₃ : Set G) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hE3norm.1).1 hE3norm.2
  exact (section12_rankTwo_le hA).trans (hE_le_normE3.trans hNormE3_le_NormX)

omit [Finite G] [IsMinCE G] in
public theorem CFSG.section12_rankTwo_le_normalizer_of_le_centralizerIn_pre
    {E₁ A X : Subgroup G} (hX : X ≤ subgroupCentralizerIn E₁ A) :
    A ≤ Subgroup.normalizer (X : Set G) := by
  intro a ha
  apply centralizer_le_normalizer X
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  have hxCentA : x ∈ Subgroup.centralizer (A : Set G) := (hX hx).2
  exact (Subgroup.mem_centralizer_iff.mp hxCentA a ha).symm


end Section12
