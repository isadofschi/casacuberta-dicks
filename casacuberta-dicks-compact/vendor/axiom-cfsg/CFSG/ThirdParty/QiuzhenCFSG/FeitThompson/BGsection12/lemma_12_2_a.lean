/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection12/lemma_12_2_a.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_g
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
import Mathlib.GroupTheory.Schreier

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-!
# lemma_12_2_a
-/

section Section12

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

omit [Group G] [Finite G] [IsMinCE G] in
public theorem CFSG.section12_subgroup_characteristic_of_cyclic
    {H : Type*} [Group H] [Finite H] [IsCyclic H] (K : Subgroup H) :
    K.Characteristic := by
  classical
  rw [Subgroup.characteristic_iff_map_le]
  intro φ x hx
  rcases Subgroup.mem_map.mp hx with ⟨y, hyK, rfl⟩
  have hxpow : (φ y) ^ Nat.card K = 1 := by
    let yK : K := ⟨y, hyK⟩
    have hyKpow : yK ^ Nat.card K = 1 := @pow_card_eq_one' K _ yK
    have hypow : y ^ Nat.card K = 1 :=
      congrArg Subtype.val hyKpow
    calc
      (φ y) ^ Nat.card K = φ (y ^ Nat.card K) := by simp
      _ = φ 1 := by rw [hypow]
      _ = 1 := by simp
  have hset_le : {y : H | y ^ Nat.card K = 1} ⊆ K := by
    intro y hy
    have hKcard_pos : 0 < Nat.card K := Nat.card_pos
    have hcard_roots : Nat.card {y : H | y ^ Nat.card K = 1} ≤ Nat.card K := by
      let : Fintype H := Fintype.ofFinite H
      have hle := IsCyclic.card_pow_eq_one_le (α := H) (n := Nat.card K) hKcard_pos
      rw [Nat.card_eq_fintype_card]
      simpa [Fintype.card_subtype] using hle
    have hK_subset : (K : Set H) ⊆ {y : H | y ^ Nat.card K = 1} := by
      intro z hz
      let zK : K := ⟨z, hz⟩
      have hzKpow : zK ^ Nat.card K = 1 := @pow_card_eq_one' K _ zK
      exact congrArg Subtype.val hzKpow
    have hsets_eq : (K : Set H) = {y : H | y ^ Nat.card K = 1} := by
      exact Set.Finite.eq_of_subset_of_card_le
        (Set.toFinite ({y : H | y ^ Nat.card K = 1} : Set H)) hK_subset hcard_roots
    exact hsets_eq.symm ▸ hy
  exact hset_le (by simpa using hxpow)

private theorem CFSG.section12_lemma_10_5_nontrivial_pSubgroup_rank
    {M X : Subgroup G} {p : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G)
    (hpσ : p ∉ section10SigmaPrimes M)
    (hpX : IsPGroup p.val X) (hXne : X ≠ ⊥) (hXM : X ≤ M)
    (hNX : Subgroup.normalizer (X : Set G) ≤ M) :
    primeRank p.val M = 2 := by
  classical
  have hXsub_p : IsPGroup p.val (X.subgroupOf M) :=
    hpX.of_equiv (Subgroup.subgroupOfEquivOfLe hXM).symm
  have hXsub_ne : X.subgroupOf M ≠ ⊥ := by
    intro hbot
    apply hXne
    ext x
    constructor
    · intro hx
      have hxsub : (⟨x, hXM hx⟩ : M) ∈ X.subgroupOf M := by
        simpa [Subgroup.mem_subgroupOf] using hx
      have : (⟨x, hXM hx⟩ : M) = 1 := by
        simpa [hbot] using hxsub
      simpa using congrArg Subtype.val this
    · intro hx
      rw [Subgroup.mem_bot] at hx
      rw [hx]
      exact X.one_mem
  have hpM : p ∈ subgroupPrimeSet M :=
    section8_prime_mem_subgroupPrimeSet_of_nontrivial_pSubgroup
      (A := M) (B := X.subgroupOf M) hXsub_p hXsub_ne
  have hpos : 1 ≤ primeRank p.val M :=
    section12_primeRank_pos_of_mem_subgroupPrimeSet (R := M) hpM
  have hle_two : primeRank p.val M ≤ 2 := by
    by_contra hnot
    have hgt : 2 < primeRank p.val M := by omega
    exact hpσ (section12_sigmaPrimes_mem_of_alphaPrimes_mem hM ⟨hpM, hgt⟩)
  by_contra hne
  have hrank1 : primeRank p.val M = 1 := by omega
  obtain ⟨P, hXsub_le_P⟩ := IsPGroup.exists_le_sylow (G := M) (p := p.val) hXsub_p
  have hPcyc : IsCyclic (P : Subgroup M) := by
    have hpG : p.val ∣ Nat.card G := hpM.trans (Subgroup.card_subgroup_dvd_card M)
    have hpodd : p.val ≠ 2 := Odd.ne_two_of_dvd_nat IsMinCE.odd_order hpG
    exact section12_sylow_cyclic_of_primeRank_le_one hpodd (by simp [hrank1]) P
  let XG : Subgroup G := X
  have hXG_eq : XG = X := rfl
  have hXG_le_Pamb : XG ≤ section10AmbientSylowSubgroup M P := by
    intro x hx
    have hxsub : (⟨x, hXM hx⟩ : M) ∈ X.subgroupOf M := by
      simpa [Subgroup.mem_subgroupOf] using hx
    exact Subgroup.mem_map.mpr ⟨⟨x, hXM hx⟩, hXsub_le_P hxsub, rfl⟩
  have hPamb_cyc : IsCyclic (section10AmbientSylowSubgroup M P) := by
    let e : (P : Subgroup M) ≃* section10AmbientSylowSubgroup M P :=
      Subgroup.equivMapOfInjective (f := M.subtype) (P : Subgroup M) M.subtype_injective
    exact e.isCyclic.mp hPcyc
  have : IsCyclic (section10AmbientSylowSubgroup M P) := hPamb_cyc
  have hXGsub_char :
      (XG.subgroupOf (section10AmbientSylowSubgroup M P)).Characteristic :=
    section12_subgroup_characteristic_of_cyclic
      (XG.subgroupOf (section10AmbientSylowSubgroup M P))
  have hnormP_le_normX :
      Subgroup.normalizer (section10AmbientSylowSubgroup M P : Set G) ≤
        Subgroup.normalizer (X : Set G) := by
    have hnormP_le_normXp :
        Subgroup.normalizer (section10AmbientSylowSubgroup M P : Set G) ≤
          Subgroup.normalizer
            ((XG.subgroupOf (section10AmbientSylowSubgroup M P)).map
              (section10AmbientSylowSubgroup M P).subtype : Set G) := by
      simpa [section10AmbientSylowSubgroup, XG] using
        (section8_normalizer_map_subtype_le_of_characteristic
          (H := section10AmbientSylowSubgroup M P)
          (K := XG.subgroupOf (section10AmbientSylowSubgroup M P)))
    have hXGsub_map_eq :
        (XG.subgroupOf (section10AmbientSylowSubgroup M P)).map
            (section10AmbientSylowSubgroup M P).subtype = X := by
      simpa [hXG_eq] using Subgroup.map_subgroupOf_eq_of_le hXG_le_Pamb
    simpa [hXGsub_map_eq] using hnormP_le_normXp
  have hpσ_mem : p ∈ section10SigmaPrimes M := by
    refine ⟨hpM, P, ?_⟩
    exact hnormP_le_normX.trans hNX
  exact hpσ hpσ_mem

/-- Lemma 12.2(a). -/
public theorem CFSG.lemma_12_2_a
    {M Mstar X : Subgroup G} {p : Nat.Primes}
    (_hM : M ∈ section9MaximalSubgroups G)
    (hpX : IsPGroup p.val X) (hXne : X ≠ ⊥) (_hXM : X ≤ M)
    (hMstar : Mstar ∈ section9MaximalSubgroupsContaining (Subgroup.normalizer (X : Set G))) :
    p ∈ section10SigmaPrimes Mstar ∪ section12Tau2Primes Mstar := by
  by_cases hpσstar : p ∈ section10SigmaPrimes Mstar
  · exact Or.inl hpσstar
  · right
    have hX_Mstar : X ≤ Mstar := by
      exact Subgroup.le_normalizer.trans hMstar.2
    have hprank : primeRank p.val Mstar = 2 :=
      section12_lemma_10_5_nontrivial_pSubgroup_rank
        (M := Mstar) (X := X) (p := p) hMstar.1 hpσstar hpX hXne hX_Mstar hMstar.2
    simpa [section12Tau2Primes] using ⟨hpσstar, hprank⟩

end Section12
