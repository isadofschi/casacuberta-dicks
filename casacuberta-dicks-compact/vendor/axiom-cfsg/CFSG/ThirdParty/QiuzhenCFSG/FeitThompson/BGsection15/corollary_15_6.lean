/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection15/corollary_15_6.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.proposition_14_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection15.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection15.corollary_15_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection15.lemma_15_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection15.theorem_15_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.lemma_6_3_a_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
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
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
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
import Mathlib.Algebra.Group.Subgroup.Order
import Mathlib.GroupTheory.Schreier

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-! # Corollary 15 6 from BG Section 15 -/

section Section15

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]
/-- Corollary 15.6: for `M ∈ 𝓜_P`, `K*` is a nonidentity cyclic
subgroup of both `M_F` and `M''`, and `M_F` is not cyclic. -/
private theorem CFSG.section15_corollary15_6_Kstar_nontrivial_cyclic
    {M K : Subgroup G}
    (hM : M ∈ section14MFamilyP G)
    (hK : section12HallSubgroupIn (section14KappaPrimes M) K M) :
    section14KStar M K ≠ ⊥ ∧ IsCyclic (section14KStar M K) := by
  have hKstar_ne : section14KStar M K ≠ ⊥ :=
    (proposition_14_2_c (G := G) (M := M) (K := K) hM hK).1
  have hKstar_cyclic : IsCyclic (section14KStar M K) := by
    have hZcyclic : IsCyclic (section14Z M K) :=
      (theorem_14_7_d (G := G) (M := M) (K := K) hM hK).2.1
    let : IsCyclic (section14Z M K) := hZcyclic
    exact Subgroup.isCyclic_of_le (show section14KStar M K ≤ section14Z M K by
      change section14KStar M K ≤ K ⊔ section14KStar M K
      exact le_sup_right)
  exact ⟨hKstar_ne, hKstar_cyclic⟩

/-- Corollary 15.6 source step from Theorem 14.7(h) and Lemma 6.3:
`K*` lies in the second derived subgroup. -/
private theorem CFSG.section15_corollary15_6_Kstar_le_secondDerived
    {M K : Subgroup G}
    (hM : M ∈ section14MFamilyP G)
    (hK : section12HallSubgroupIn (section14KappaPrimes M) K M) :
    section14KStar M K ≤ section15SecondDerivedSubgroup M := by
  classical
  let D : Subgroup G := ambientDerivedSubgroup M
  let Hloc : Subgroup M := D.subgroupOf M
  let Kloc : Subgroup M := K.subgroupOf M
  have hDnormM : section10NormalIn D M := by
    simpa [D] using (section15_ambientDerived_normalIn (M := M))
  have hcompAmb : section12ComplementIn M K D := by
    simpa [D] using theorem_14_7_h (G := G) (M := M) (K := K) hM hK
  have hcompKloc : Kloc.IsComplement' Hloc := by
    simpa [D, Hloc, Kloc] using
      section15_normal_complementIn_isComplement'
        (M := M) (K := K) (N := D) hcompAmb hDnormM
  have hCompl : IsCompl Hloc Kloc := by
    refine IsCompl.of_eq ?_ ?_
    · simpa [inf_comm] using hcompKloc.disjoint.eq_bot
    · simpa [sup_comm] using hcompKloc.sup_eq_top
  have hKlocHall : IsHallSubgroup (section14KappaPrimes M) Kloc := by
    simpa [Kloc] using hK.2
  have hHcop : Nat.Coprime (Nat.card Hloc) Hloc.index := by
    simpa [Hloc, Kloc, hcompKloc.index_eq_card, hcompKloc.symm.index_eq_card]
      using hKlocHall.card_coprime_index.symm
  have hHlocHall : IsHallSubgroup (subgroupPrimeSet Hloc) Hloc := by
    refine isHallSubgroup_of (G := M) (π := subgroupPrimeSet Hloc) (H := Hloc) ?_ ?_
    · intro p hp
      simpa [subgroupPrimeSet] using hp
    · intro p hpH hpidx
      exact (Nat.not_coprime_of_dvd_of_dvd p.property.one_lt
        (by simpa [subgroupPrimeSet] using hpH) hpidx) hHcop
  have hsolvM : Group.IsSolvable M :=
    IsMinCE.proper_subgroups_solvable M (lt_top_iff_ne_top.2 hM.1.1)
  let : Group.IsSolvable M := hsolvM
  have : Hloc.Normal := by
    simpa [D, Hloc] using hDnormM.2
  have hHleDerived : Hloc ≤ derivedSubgroup M := by
    intro x hx
    have hx' : x ∈ (ambientDerivedSubgroup M).subgroupOf M := by
      simpa [D, Hloc] using hx
    simpa [section15_ambientDerived_subgroupOf_eq] using hx'
  have hcentral_le : subgroupCentralizerIn Hloc Kloc ≤ ⁅Hloc, Hloc⁆ :=
    lemma_6_3_a_2 (G := M) (H := Hloc) (K := Kloc)
      ⟨subgroupPrimeSet Hloc, hHlocHall⟩ hCompl hHleDerived
  have hHloc_map : Hloc.map M.subtype = D := by
    simpa [D, Hloc] using
      (Subgroup.map_subgroupOf_eq_of_le (G := G) (H := D) (K := M)
        (section15_ambientDerived_le (M := M)))
  have hcomm_map :
      (⁅Hloc, Hloc⁆).map M.subtype = section15SecondDerivedSubgroup M := by
    calc
      (⁅Hloc, Hloc⁆).map M.subtype =
          ⁅Hloc.map M.subtype, Hloc.map M.subtype⁆ := by
        simpa using
          (Subgroup.map_commutator (H₁ := Hloc) (H₂ := Hloc) M.subtype)
      _ = ⁅D, D⁆ := by
        rw [hHloc_map]
      _ = section15SecondDerivedSubgroup M := by
        simpa [section15SecondDerivedSubgroup, D] using
          (section12_ambientDerivedSubgroup_eq_commutator
            (G := G) (H := ambientDerivedSubgroup M)).symm
  intro x hx
  change x ∈ subgroupCentralizerIn (section10Msigma M) K at hx
  have hxS : x ∈ section10Msigma M := hx.1
  have hxCentK : x ∈ Subgroup.centralizer (K : Set G) := hx.2
  have hxD : x ∈ D := by
    simpa [D] using (section15_msigma_le_ambientDerived hM.1 hxS)
  have hxM : x ∈ M := by
    exact hDnormM.1 hxD
  let xM : M := ⟨x, hxM⟩
  have hxHloc : xM ∈ Hloc := by
    simpa [xM, Hloc, D, Subgroup.mem_subgroupOf] using hxD
  have hxCentLoc : xM ∈ Subgroup.centralizer (Kloc : Set M) := by
    rw [Subgroup.mem_centralizer_iff]
    intro y hyKloc
    apply Subtype.ext
    have hyK : (y : G) ∈ K := by
      simpa [Kloc, Subgroup.mem_subgroupOf] using hyKloc
    have hcomm : (y : G) * x = x * (y : G) :=
      (Subgroup.mem_centralizer_iff.mp hxCentK) (y : G) hyK
    simpa [xM] using hcomm
  have hxCentral : xM ∈ subgroupCentralizerIn Hloc Kloc := ⟨hxHloc, hxCentLoc⟩
  have hxComm : xM ∈ ⁅Hloc, Hloc⁆ := hcentral_le hxCentral
  have hxMap : x ∈ (⁅Hloc, Hloc⁆).map M.subtype :=
    Subgroup.mem_map.mpr ⟨xM, hxComm, rfl⟩
  simpa [hcomm_map] using hxMap

/-- Corollary 15.6 source step from Theorem 15.2(b,c): `K*` lies in `M_F`. -/
private theorem CFSG.section15_corollary15_6_Kstar_le_MF
    {M MF K : Subgroup G}
    (hM : M ∈ section14MFamilyP G)
    (hMF : section15MFSubgroup M MF)
    (hK : section12HallSubgroupIn (section14KappaPrimes M) K M) :
    section14KStar M K ≤ MF := by
  by_cases hEq : MF = section10Msigma M
  · rw [hEq]
    exact inf_le_left
  · rcases section15_kstar_prime_and_normal_sylow
      hM.1 hMF hK hEq with
      ⟨_q, _hq, _Q, _hQ, _hQnormal, hKstarQ, hQMF⟩
    exact hKstarQ.trans hQMF

omit [IsMinCE G] in
private theorem CFSG.section15_K_ne_bot_of_MFamilyP
    {M K : Subgroup G}
    (hM : M ∈ section14MFamilyP G)
    (hK : section12HallSubgroupIn (section14KappaPrimes M) K M) :
    K ≠ ⊥ := by
  classical
  rcases hM.2 with ⟨p, hpκ⟩
  intro hKbot
  have hpM : p ∈ subgroupPrimeSet M :=
    (section15_kappa_subset_primeSet_diff_sigma (G := G) (M := M) hpκ).1
  have hpidx : p.val ∣ (K.subgroupOf M).index := by
    simpa [hKbot, subgroupPrimeSet, Subgroup.index_bot] using hpM
  exact (hK.2.p_in_pi_of_p_dvd_index p hpidx) hpκ

public theorem CFSG.section15_ambientDerived_hallSubgroup_of_MFamilyP
    {M K : Subgroup G}
    (hM : M ∈ section14MFamilyP G)
    (hK : section12HallSubgroupIn (section14KappaPrimes M) K M) :
    IsHallSubgroup (subgroupPrimeSet (ambientDerivedSubgroup M))
      ((ambientDerivedSubgroup M).subgroupOf M) := by
  classical
  let D : Subgroup G := ambientDerivedSubgroup M
  let Hloc : Subgroup M := D.subgroupOf M
  let Kloc : Subgroup M := K.subgroupOf M
  have hDnormM : section10NormalIn D M := by
    simpa [D] using (section15_ambientDerived_normalIn (M := M))
  have hcompAmb : section12ComplementIn M K D := by
    simpa [D] using theorem_14_7_h (G := G) (M := M) (K := K) hM hK
  have hcompKloc : Kloc.IsComplement' Hloc := by
    simpa [D, Hloc, Kloc] using
      section15_normal_complementIn_isComplement'
        (M := M) (K := K) (N := D) hcompAmb hDnormM
  have hKlocHall : IsHallSubgroup (section14KappaPrimes M) Kloc := by
    simpa [Kloc] using hK.2
  have hHcop : Nat.Coprime (Nat.card Hloc) Hloc.index := by
    simpa [Hloc, Kloc, hcompKloc.index_eq_card, hcompKloc.symm.index_eq_card]
      using hKlocHall.card_coprime_index.symm
  have hHlocHall : IsHallSubgroup (subgroupPrimeSet Hloc) Hloc := by
    refine isHallSubgroup_of (G := M) (π := subgroupPrimeSet Hloc) (H := Hloc) ?_ ?_
    · intro p hp
      simpa [subgroupPrimeSet] using hp
    · intro p hpH hpidx
      exact (Nat.not_coprime_of_dvd_of_dvd p.property.one_lt
        (by simpa [subgroupPrimeSet] using hpH) hpidx) hHcop
  have hprime_eq : subgroupPrimeSet Hloc = subgroupPrimeSet D := by
    exact section8_subgroupPrimeSet_subgroupOf_eq
      (G := G) (H := D) (K := M)
      (by simpa [D] using (section15_ambientDerived_le (M := M)))
  simpa [D, Hloc] using (by simpa [hprime_eq] using hHlocHall)

/-- Corollary 15.6 final contradiction: if `M_F` were cyclic, Corollary 15.5
would force `F(M)` cyclic and hence `M''=1`, contradicting nontrivial `K*`. -/
private theorem CFSG.section15_corollary15_6_MF_not_cyclic
    {M MF K : Subgroup G}
    (hM : M ∈ section14MFamilyP G)
    (hMF : section15MFSubgroup M MF)
    (hK : section12HallSubgroupIn (section14KappaPrimes M) K M)
    (hKstar_ne : section14KStar M K ≠ ⊥)
    (hKstar_le_second : section14KStar M K ≤ section15SecondDerivedSubgroup M) :
    ¬ IsCyclic MF := by
  classical
  intro hMFcyc
  let D : Subgroup G := ambientDerivedSubgroup M
  let F : Subgroup G := section8FittingSubgroup M
  let C : Subgroup G := subgroupCentralizerIn M MF
  rcases hMF.1 with ⟨hMFM, hMFnormM, _hMFnil, _hMFHall⟩
  have hDcentMF : D ≤ Subgroup.centralizer (MF : Set G) := by
    simpa [D] using
      section15_ambientDerived_le_centralizer_of_cyclic_normal
        (M := M) (Z := MF) hMFM hMFnormM hMFcyc
  have hDleC : D ≤ C := by
    intro x hxD
    exact ⟨section15_ambientDerived_le (M := M) hxD, hDcentMF hxD⟩
  have hF_eq : F = C ⊔ MF := by
    simpa [F, C] using (corollary_15_5_b (M := M) (MF := MF) hM.1 hMF).2.1
  have hCleF : C ≤ F := by
    intro x hxC
    rw [hF_eq]
    exact Subgroup.mem_sup_left hxC
  have hDleF : D ≤ F := hDleC.trans hCleF
  have hKne : K ≠ ⊥ := section15_K_ne_bot_of_MFamilyP hM hK
  have hFleD : F ≤ D := by
    simpa [D, F] using
      corollary_15_5_d (M := M) (MF := MF) (K := K) hM.1 hMF hK hKne
  have hD_eq_F : D = F := le_antisymm hDleF hFleD
  have hDnil : Group.IsNilpotent D := by
    rw [hD_eq_F]
    exact section8FittingSubgroup_isNilpotent M
  have hDhall : IsHallSubgroup (subgroupPrimeSet D) (D.subgroupOf M) := by
    simpa [D] using
      section15_ambientDerived_hallSubgroup_of_MFamilyP
        (M := M) (K := K) hM hK
  have hDnilHall : section15NilpotentNormalHallIn D M :=
    ⟨by simpa [D] using (section15_ambientDerived_le (M := M)),
      by simpa [D] using (section15_ambientDerived_normalIn (M := M)).2,
      hDnil, hDhall⟩
  have hDleMF : D ≤ MF := hMF.2 D hDnilHall
  have hDcyc : IsCyclic D := by
    let : IsCyclic MF := hMFcyc
    exact Subgroup.isCyclic_of_le hDleMF
  have hDcomm : IsMulCommutative D := by
    let : IsCyclic D := hDcyc
    infer_instance
  have hSecond_bot : section15SecondDerivedSubgroup M = ⊥ := by
    simpa [section15SecondDerivedSubgroup, D] using
      section15_ambientDerived_eq_bot_of_isMulCommutative (M := D) hDcomm
  have hKstar_bot : section14KStar M K = ⊥ := by
    apply le_bot_iff.mp
    intro x hx
    simpa [hSecond_bot] using hKstar_le_second hx
  exact hKstar_ne hKstar_bot

/-- Corollary 15.6: for `M ∈ 𝓜_P`, `K*` is a nonidentity cyclic
subgroup of both `M_F` and `M''`, and `M_F` is not cyclic. -/
public theorem CFSG.corollary_15_6
    {M MF K : Subgroup G}
    (hM : M ∈ section14MFamilyP G)
    (hMF : section15MFSubgroup M MF)
    (hK : section12HallSubgroupIn (section14KappaPrimes M) K M) :
    section14KStar M K ≠ ⊥ ∧ IsCyclic (section14KStar M K) ∧
      section14KStar M K ≤ MF ∧
        section14KStar M K ≤ section15SecondDerivedSubgroup M ∧
          ¬ IsCyclic MF := by
  have hbasic : section14KStar M K ≠ ⊥ ∧ IsCyclic (section14KStar M K) :=
    section15_corollary15_6_Kstar_nontrivial_cyclic hM hK
  have hleMF : section14KStar M K ≤ MF :=
    section15_corollary15_6_Kstar_le_MF hM hMF hK
  have hleSecond : section14KStar M K ≤ section15SecondDerivedSubgroup M :=
    section15_corollary15_6_Kstar_le_secondDerived hM hK
  have hnotCyclic : ¬ IsCyclic MF :=
    section15_corollary15_6_MF_not_cyclic
      hM hMF hK hbasic.1 hleSecond
  exact ⟨hbasic.1, hbasic.2, hleMF, hleSecond, hnotCyclic⟩

end Section15
