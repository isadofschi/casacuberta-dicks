/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection12/lemma_12_11_a.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_10_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_10_e
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_6_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_g
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_2_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_3_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.proposition_12_4_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.theorem_12_5_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.theorem_12_5_d
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.theorem_12_7_a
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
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

/-!
# lemma_12_11_a
-/

section Section12

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

private theorem CFSG.section12_not_tau2_of_normalizer_rankTwo_le
    {M A : Subgroup G} {p : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G)
    (hA : A ∈ section12RankTwoElementaryAbelianIn p M)
    (hNormA : Subgroup.normalizer (A : Set G) ≤ M) :
    p ∉ section12Tau2Primes M := by
  classical
  intro hpτ
  rcases theorem_12_5_b (G := G) (M := M) (A := A) (p := p)
      hM hpτ hA with
    ⟨_hSylowAb, hOmega⟩
  have hAsub_p : IsPGroup p.val (A.subgroupOf M) :=
    section12_rankTwo_subgroupOf_isPGroup hA
  obtain ⟨P, hA_le_P⟩ :=
    IsPGroup.exists_le_sylow (G := M) (p := p.val) hAsub_p
  have hA_le_Pamb : A ≤ section10AmbientSylowSubgroup M P := by
    intro a ha
    have haM : a ∈ M := section12_rankTwo_le hA ha
    exact Subgroup.mem_map.mpr
      ⟨⟨a, haM⟩, hA_le_P (by simpa [Subgroup.mem_subgroupOf] using ha), rfl⟩
  rcases hOmega P hA_le_Pamb with ⟨hOmega_eq, hNormP_not⟩
  have hNormP_le_NormA :
      Subgroup.normalizer ((section10AmbientSylowSubgroup M P : Subgroup G) : Set G) ≤
        Subgroup.normalizer (A : Set G) := by
    have hΩchar :
        (omega₁ (G := section10AmbientSylowSubgroup M P) (p := p.val)).Characteristic :=
      omega₁_characteristic (G := section10AmbientSylowSubgroup M P) (p := p.val)
    have hleΩ :
        Subgroup.normalizer ((section10AmbientSylowSubgroup M P : Subgroup G) : Set G) ≤
          Subgroup.normalizer
            (((omega₁ (G := section10AmbientSylowSubgroup M P) (p := p.val)).map
              (section10AmbientSylowSubgroup M P).subtype : Subgroup G) : Set G) :=
      section8_normalizer_map_subtype_le_of_characteristic
        (H := section10AmbientSylowSubgroup M P)
        (K := omega₁ (G := section10AmbientSylowSubgroup M P) (p := p.val))
    have hΩset_eq :
        (((omega₁ (G := section10AmbientSylowSubgroup M P) (p := p.val)).map
          (section10AmbientSylowSubgroup M P).subtype : Subgroup G) : Set G) = (A : Set G) := by
      simpa [section12OmegaOneSubgroup] using
        congrArg (fun K : Subgroup G => (K : Set G)) hOmega_eq
    simpa [hΩset_eq] using hleΩ
  exact hNormP_not (hNormP_le_NormA.trans hNormA)

/-- Lemma 12.11(a). -/
public theorem CFSG.lemma_12_11_a
    {M E E₁₂ E₁ E₂ E₃ A Mstar : Subgroup G} {p : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G)
    (hE : section12EData M E E₁₂ E₁ E₂ E₃)
    (hp : p ∈ section12Tau2Primes M)
    (hA : A ∈ section12RankTwoElementaryAbelianIn p E)
    (hMstar : Mstar ∈ section9MaximalSubgroupsContaining (Subgroup.normalizer (A : Set G))) :
    section12Tau2Primes M ⊆
      {q | q ∈ section10SigmaPrimes Mstar ∧ q ∉ section10BetaPrimes Mstar} := by
  classical
  have hAnormE : section10NormalIn A E :=
    (corollary_12_6_a (G := G) (M := M) (E := E) (E₁₂ := E₁₂)
      (E₁ := E₁) (E₂ := E₂) (E₃ := E₃) (A := A) (p := p)
      hM hE hp hA).1
  have hE_le_normA : E ≤ Subgroup.normalizer (A : Set G) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hAnormE.1).1 hAnormE.2
  have hE_le_Mstar : E ≤ Mstar := hE_le_normA.trans hMstar.2
  have hA_M : A ∈ section12RankTwoElementaryAbelianIn p M :=
    section12_rankTwo_of_EData hE hA
  have hA_Mstar : A ∈ section12RankTwoElementaryAbelianIn p Mstar :=
    section12_rankTwo_mono hA hE_le_Mstar
  have hp_not_tau2_star : p ∉ section12Tau2Primes Mstar :=
    section12_not_tau2_of_normalizer_rankTwo_le
      (G := G) (M := Mstar) (A := A) (p := p) hMstar.1 hA_Mstar hMstar.2
  have hAp : IsPGroup p.val A := by
    have hElem := (section12_rankTwo_elementary hA).2
    have : IsElementaryAbelian p.val A := hElem
    exact IsElementaryAbelian.isPGroup p.val A
  have hp_alt :
      p ∈ section10SigmaPrimes Mstar ∪ section12Tau2Primes Mstar :=
    lemma_12_2_a (G := G) (M := M) (Mstar := Mstar) (X := A) (p := p)
      hM hAp (section12_rankTwo_ne_bot hA) (section12_rankTwo_le hA_M) hMstar
  have hpσstar : p ∈ section10SigmaPrimes Mstar := by
    rcases hp_alt with hpσstar | hpτstar
    · exact hpσstar
    · exact False.elim (hp_not_tau2_star hpτstar)
  have hA_le_msigma_star : A ≤ section10Msigma Mstar :=
    section12_rankTwo_le_msigma_of_sigma
      (G := G) (M := Mstar) (A := A) (p := p) hMstar.1 hpσstar hA_Mstar
  intro q hq
  have hq_data :
      ∃ B : Subgroup G,
        B ∈ section12RankTwoElementaryAbelianIn q E ∧
          B ≤ Mstar ∧ A ≤ Subgroup.centralizer (B : Set G) := by
    by_cases hqp : q = p
    · subst q
      refine ⟨A, hA, (section12_rankTwo_le hA).trans hE_le_Mstar, ?_⟩
      have hElem := (section12_rankTwo_elementary hA).2
      have : IsElementaryAbelian p.val A := hElem
      have hAcomm : IsMulCommutative A := hElem.toIsMulCommutative
      intro x hx
      rw [Subgroup.mem_centralizer_iff]
      intro y hy
      exact (setLike_mul_comm
        (s := A) hx hy).symm
    · obtain ⟨B, hB⟩ :=
        section12_exists_rankTwo_in_E_of_tau2
          (G := G) (M := M) (E := E) (E₁₂ := E₁₂) (E₁ := E₁)
          (E₂ := E₂) (E₃ := E₃) hM hE hq
      have hBnormE : section10NormalIn B E :=
        (corollary_12_6_a (G := G) (M := M) (E := E) (E₁₂ := E₁₂)
          (E₁ := E₁) (E₂ := E₂) (E₃ := E₃) (A := B) (p := q)
          hM hE hq hB).1
      have hpq : p ≠ q := fun hpq => hqp hpq.symm
      have hAcentB : A ≤ Subgroup.centralizer (B : Set G) :=
        section12_normal_rankTwo_centralizes_of_ne
          (G := G) (E := E) (A := A) (B := B) (p := p) (q := q)
          hpq hA hB hAnormE hBnormE
      exact ⟨B, hB, (section12_rankTwo_le hB).trans hE_le_Mstar, hAcentB⟩
  rcases hq_data with ⟨B, hB, hB_le_Mstar, hAcentB⟩
  have hB_M : B ∈ section12RankTwoElementaryAbelianIn q M :=
    section12_rankTwo_of_EData hE hB
  have hB_Mstar : B ∈ section12RankTwoElementaryAbelianIn q Mstar :=
    section12_rankTwo_mono hB hE_le_Mstar
  have hq_not_tau2_star : q ∉ section12Tau2Primes Mstar := by
    intro hqτstar
    have hCbot :
        subgroupCentralizerIn (section10Msigma Mstar) B = ⊥ :=
      theorem_12_5_d (G := G) (M := Mstar) (A := B) (p := q)
        hMstar.1 hqτstar hB_Mstar
    have hA_le_C : A ≤ subgroupCentralizerIn (section10Msigma Mstar) B := by
      intro x hx
      exact ⟨hA_le_msigma_star hx, hAcentB hx⟩
    have hA_bot : A = ⊥ := by
      apply le_bot_iff.mp
      rw [← hCbot]
      exact hA_le_C
    exact (section12_rankTwo_ne_bot hA) hA_bot
  have hqσstar : q ∈ section10SigmaPrimes Mstar := by
    by_contra hq_not_sigma
    have hrank_ge : 2 ≤ primeRank q.val Mstar :=
      section12_primeRank_at_least_two_of_rankTwo hB_Mstar
    have hrank_le : primeRank q.val Mstar ≤ 2 := by
      by_contra hnot_le
      have hgt : 2 < primeRank q.val Mstar := by omega
      have hqMstar : q ∈ subgroupPrimeSet Mstar :=
        section12_rankTwo_prime_mem hB_Mstar
      exact hq_not_sigma
        (section12_sigmaPrimes_mem_of_alphaPrimes_mem hMstar.1 ⟨hqMstar, hgt⟩)
    have hrank_eq : primeRank q.val Mstar = 2 := le_antisymm hrank_le hrank_ge
    exact hq_not_tau2_star (by simpa [section12Tau2Primes] using ⟨hq_not_sigma, hrank_eq⟩)
  have hq_not_betaG : q ∉ section12BetaPrimesOfGroup G :=
    (lemma_12_1_g (G := G) (M := M) (E := E) (E₁₂ := E₁₂)
      (E₁ := E₁) (E₂ := E₂) (E₃ := E₃) (A := B) (p := q)
      hM hE hq hB_M).2
  have hq_not_beta_star : q ∉ section10BetaPrimes Mstar := by
    intro hqβ
    have hqIdeal : section10IdealPrime q G := by
      rcases (by simpa [section10BetaPrimes] using hqβ) with ⟨_hqα, hqIdeal⟩
      exact hqIdeal
    exact hq_not_betaG (by simpa [section12BetaPrimesOfGroup] using hqIdeal)
  exact ⟨hqσstar, hq_not_beta_star⟩

end Section12
