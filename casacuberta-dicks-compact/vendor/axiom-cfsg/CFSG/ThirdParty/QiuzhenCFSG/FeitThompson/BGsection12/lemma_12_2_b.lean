/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection12/lemma_12_2_b.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_g
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_2_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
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
public import Mathlib.GroupTheory.Schreier

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-!
# Finished results from BG Section 12

This file contains the proved prefix of Section 12 of
`Local Analysis for the Odd Order Theorem`.
-/

section Section12

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

omit [IsMinCE G] in
public theorem CFSG.section12_eq_conjBy_inv_of_conjBy_eq_pre
    {H K : Subgroup G} {g : G} (h : H.conjBy g = K) :
    H = K.conjBy g⁻¹ := by
  calc
    H = (H.conjBy g).conjBy g⁻¹ := by
      rw [section8_conjBy_conjBy]
      simpa using (section8_conjBy_one H).symm
    _ = K.conjBy g⁻¹ := by rw [h]

omit [IsMinCE G] in
public theorem CFSG.section12_mem_conjugates_self_pre
    {M X : Subgroup G} (hXM : X ≤ M) :
    M ∈ section10ConjugatesContaining M X := by
  exact ⟨1, (section8_conjBy_one M).symm, hXM⟩

omit [IsMinCE G] in
public theorem CFSG.section12_mem_conjugates_of_conjBy_eq_pre
    {M N X : Subgroup G} {g : G} (hconj : N.conjBy g = M) (hXN : X ≤ N) :
    N ∈ section10ConjugatesContaining M X := by
  exact ⟨g⁻¹, section12_eq_conjBy_inv_of_conjBy_eq_pre hconj, hXN⟩

omit [Finite G] [IsMinCE G] in
public theorem CFSG.section12_mem_conjugates_forward_of_conjBy_eq_pre
    {M N X : Subgroup G} {g : G} (hconj : M.conjBy g = N) (hXN : X ≤ N) :
    N ∈ section10ConjugatesContaining M X := by
  exact ⟨g, hconj.symm, hXN⟩

omit [Finite G] [IsMinCE G] in
public theorem CFSG.section12_eq_of_conjugation_transitive_and_centralizer_le_pre
    {Ω : Set (Subgroup G)} {Q₁ Q₂ X : Subgroup G}
    (htrans : ConjugationActionTransitiveOn (Subgroup.centralizer (X : Set G)) Ω)
    (hQ₁ : Q₁ ∈ Ω) (hQ₂ : Q₂ ∈ Ω)
    (hC_le_Q₁ : Subgroup.centralizer (X : Set G) ≤ Q₁) :
    Q₂ = Q₁ := by
  rcases htrans Q₁ hQ₁ Q₂ hQ₂ with ⟨c, hc⟩
  have hcQ₁ : (c : G) ∈ Q₁ := hC_le_Q₁ c.property
  have hfix : Q₁.conjBy (c : G) = Q₁ := by
    ext x
    constructor
    · intro hx
      rw [Subgroup.conjBy, Subgroup.mem_map] at hx
      rcases hx with ⟨y, hy, rfl⟩
      exact (Subgroup.mem_normalizer_iff.mp (Subgroup.le_normalizer hcQ₁) y).1 hy
    · intro hx
      rw [Subgroup.conjBy, Subgroup.mem_map]
      have hc_inv_norm : (c : G)⁻¹ ∈ Subgroup.normalizer (Q₁ : Set G) :=
        (Subgroup.normalizer (Q₁ : Set G)).inv_mem (Subgroup.le_normalizer hcQ₁)
      refine ⟨(c : G)⁻¹ * x * (c : G), ?_, ?_⟩
      · simpa using (Subgroup.mem_normalizer_iff.mp hc_inv_norm x).1 hx
      · simp [mul_assoc]
  exact hc.trans hfix

omit [Finite G] [IsMinCE G] in
public theorem CFSG.section12_tau13_not_sigma
    {M : Subgroup G} {p : Nat.Primes}
    (hp : p ∈ section12Tau1Primes M ∪ section12Tau3Primes M) :
    p ∉ section10SigmaPrimes M := by
  rcases hp with hpτ1 | hpτ3
  · rcases (by simpa [section12Tau1Primes] using hpτ1) with ⟨hpσ, _hpD, _hrank⟩
    exact hpσ
  · rcases (by simpa [section12Tau3Primes] using hpτ3) with ⟨hpσ, _hpD, _hrank⟩
    exact hpσ

omit [Finite G] [IsMinCE G] in
public theorem CFSG.section12_tau13_primeRank_eq_one
    {M : Subgroup G} {p : Nat.Primes}
    (hp : p ∈ section12Tau1Primes M ∪ section12Tau3Primes M) :
    primeRank p.val M = 1 := by
  rcases hp with hpτ1 | hpτ3
  · rcases (by simpa [section12Tau1Primes] using hpτ1) with ⟨_hpσ, _hpD, hrank⟩
    exact hrank
  · rcases (by simpa [section12Tau3Primes] using hpτ3) with ⟨_hpσ, _hpD, hrank⟩
    exact hrank

omit [IsMinCE G] in
public theorem CFSG.section12_primeRank_conjBy_eq_pre
    (H : Subgroup G) (q : ℕ) (g : G) :
    primeRank q (H.conjBy g) = primeRank q H := by
  let e : H ≃* H.conjBy g :=
    Subgroup.equivMapOfInjective
      (f := (MulAut.conj g).toMonoidHom) H
      (EquivLike.injective (MulAut.conj g))
  exact le_antisymm
    (section12_primeRank_le_of_equiv (R := H) (S := H.conjBy g) q e)
    (section12_primeRank_le_of_equiv (R := H.conjBy g) (S := H) q e.symm)

/-- Lemma 12.2(b). -/
public theorem CFSG.lemma_12_2_b
    {M Mstar X : Subgroup G} {p : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G)
    (hpX : IsPGroup p.val X) (hXne : X ≠ ⊥) (hXM : X ≤ M)
    (hMstar : Mstar ∈ section9MaximalSubgroupsContaining (Subgroup.normalizer (X : Set G)))
    (hhyp :
      (p ∈ section10SigmaPrimes M ∧ M ≠ Mstar) ∨
        p ∈ section12Tau1Primes M ∪ section12Tau3Primes M) :
    section12NotConjugate Mstar M := by
  classical
  intro g hconj
  have hX_Mstar : X ≤ Mstar := Subgroup.le_normalizer.trans hMstar.2
  have hC_le_Mstar : Subgroup.centralizer (X : Set G) ≤ Mstar :=
    (centralizer_le_normalizer X).trans hMstar.2
  rcases hhyp with ⟨hpσM, hM_ne_Mstar⟩ | hpτ13
  · have htrans :
        ConjugationActionTransitiveOn (Subgroup.centralizer (X : Set G))
          (section10ConjugatesContaining M X) :=
      theorem_10_1_b (G := G) hM hpσM hXne hpX hXM
    have hMstar_mem : Mstar ∈ section10ConjugatesContaining M X :=
      section12_mem_conjugates_of_conjBy_eq_pre hconj hX_Mstar
    have hM_mem : M ∈ section10ConjugatesContaining M X :=
      section12_mem_conjugates_self_pre hXM
    have hM_eq_Mstar : M = Mstar :=
      section12_eq_of_conjugation_transitive_and_centralizer_le_pre
        htrans hMstar_mem hM_mem hC_le_Mstar
    exact hM_ne_Mstar hM_eq_Mstar
  · have hpσ_or_tau2 :=
      lemma_12_2_a (G := G) hM hpX hXne hXM hMstar
    rcases hpσ_or_tau2 with hpσstar | hpτ2star
    · have htrans :
          ConjugationActionTransitiveOn (Subgroup.centralizer (X : Set G))
            (section10ConjugatesContaining Mstar X) :=
        theorem_10_1_b (G := G) hMstar.1 hpσstar hXne hpX hX_Mstar
      have hMstar_mem : Mstar ∈ section10ConjugatesContaining Mstar X :=
        section12_mem_conjugates_self_pre hX_Mstar
      have hM_mem : M ∈ section10ConjugatesContaining Mstar X :=
        section12_mem_conjugates_forward_of_conjBy_eq_pre hconj hXM
      have hM_eq_Mstar : M = Mstar :=
        section12_eq_of_conjugation_transitive_and_centralizer_le_pre
          htrans hMstar_mem hM_mem hC_le_Mstar
      have hpσM : p ∈ section10SigmaPrimes M := by
        simpa [hM_eq_Mstar] using hpσstar
      exact (section12_tau13_not_sigma hpτ13) hpσM
    · rcases (by simpa [section12Tau2Primes] using hpτ2star) with ⟨_hpσstar, hrankstar⟩
      have hrankM : primeRank p.val M = 1 :=
        section12_tau13_primeRank_eq_one hpτ13
      have hrank_conj : primeRank p.val M = primeRank p.val Mstar := by
        have h := section12_primeRank_conjBy_eq_pre (H := Mstar) p.val g
        rw [hconj] at h
        exact h
      omega


end Section12
