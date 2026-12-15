/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection10/lemma_10_12_b.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.corollary_10_9_a_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.lemma_10_12_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.lemma_10_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.proposition_10_11_c
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_2_b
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
# Lemma 10.12(b) from BG Section 10

This file contains Lemma 10.12(b) from BG Section 10.
-/

section Section10

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

private theorem CFSG.section10_maximal_le_normalizer_sigma_sylow_of_msigma_nilpotent
    {M : Subgroup G} (hM : M ∈ section9MaximalSubgroups G)
    {p : Nat.Primes} (hpσ : p ∈ section10SigmaPrimes M)
    (hMσnil : Group.IsNilpotent (section10Msigma M))
    (P : Sylow p.val M) :
    M ≤ Subgroup.normalizer (section10AmbientSylowSubgroup M P : Set G) := by
  classical
  have : Fact p.val.Prime := ⟨p.property⟩
  let PG : Subgroup G := section10AmbientSylowSubgroup M P
  have hP_le_S :
      (P : Subgroup M) ≤ section10MsigmaSubgroup M := by
    exact section10_sylow_le_normal_hall_of_mem
      (H := M) (π := section10SigmaPrimes M)
      (S := section10MsigmaSubgroup M)
      (section10_msigmaSubgroup_isHall hM) hpσ P
  have hPGp : IsPGroup p.val PG := by
    change IsPGroup p.val ((P : Subgroup M).map M.subtype)
    exact IsPGroup.map (p := p.val) (H := (P : Subgroup M)) P.isPGroup M.subtype
  have hPG_le_Sg : PG ≤ section10Msigma M := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨y, hyP, rfl⟩
    exact Subgroup.mem_map.mpr ⟨y, hP_le_S hyP, rfl⟩
  obtain ⟨T, hPGT⟩ := IsPGroup.exists_le_sylow (G := G) (p := p.val) hPGp
  have hT_eq_PG : (T : Subgroup G) = PG :=
    section10_sigma_ambient_sylow_eq_of_le_sylow hpσ P T (by simpa [PG] using hPGT)
  have hT_le_Sg : (T : Subgroup G) ≤ section10Msigma M := by
    intro x hx
    exact hPG_le_Sg (by simpa [hT_eq_PG] using hx)
  let Pσ : Sylow p.val (section10Msigma M) := T.subtype hT_le_Sg
  have hPσmap : (Pσ : Subgroup (section10Msigma M)).map (section10Msigma M).subtype = PG := by
    calc
      (Pσ : Subgroup (section10Msigma M)).map (section10Msigma M).subtype =
          (T : Subgroup G) := by
            change ((T : Subgroup G).subgroupOf (section10Msigma M)).map
              (section10Msigma M).subtype = (T : Subgroup G)
            exact Subgroup.map_subgroupOf_eq_of_le
              (G := G) (H := (T : Subgroup G)) (K := section10Msigma M) hT_le_Sg
      _ = PG := hT_eq_PG
  let : Group.IsNilpotent (section10Msigma M) := hMσnil
  have hPσnormal : (Pσ : Subgroup (section10Msigma M)).Normal :=
    Group.IsNilpotent.sylow_normal (p := p.val) inferInstance Pσ
  have hPσchar : (Pσ : Subgroup (section10Msigma M)).Characteristic :=
    Sylow.characteristic_of_normal Pσ hPσnormal
  let : (Pσ : Subgroup (section10Msigma M)).Characteristic := hPσchar
  have hnormSg_le_normPG :
      Subgroup.normalizer (section10Msigma M : Set G) ≤ Subgroup.normalizer (PG : Set G) := by
    have hnorm :=
      section10_normalizer_le_normalizer_map_subtype_of_characteristic_pre
        (G := G) (section10Msigma M) (Pσ : Subgroup (section10Msigma M))
    simpa [hPσmap] using hnorm
  simpa [PG] using (section10_le_normalizer_msigma (G := G) (M := M)).trans hnormSg_le_normPG

private theorem CFSG.section10_sigma_primes_disjoint_of_nonconj_nilpotent
    {M H : Subgroup G} (hM : M ∈ section9MaximalSubgroups G)
    (hH : H ∈ section9MaximalSubgroups G) (hconj : ∀ g : G, H.conjBy g ≠ M)
    (hMσnil : Group.IsNilpotent (section10Msigma M)) :
    Disjoint (section10SigmaPrimes M) (section10SigmaPrimes H) := by
  classical
  rw [Set.disjoint_left]
  intro p hpσM hpσH
  have : Fact p.val.Prime := ⟨p.property⟩
  let P : Sylow p.val M := Classical.choice (Sylow.nonempty (p := p.val) (G := M))
  let PG : Subgroup G := section10AmbientSylowSubgroup M P
  have hPGp : IsPGroup p.val PG := by
    change IsPGroup p.val ((P : Subgroup M).map M.subtype)
    exact IsPGroup.map (p := p.val) (H := (P : Subgroup M)) P.isPGroup M.subtype
  obtain ⟨T, hPGT⟩ := IsPGroup.exists_le_sylow (G := G) (p := p.val) hPGp
  have hT_eq_PG : (T : Subgroup G) = PG :=
    section10_sigma_ambient_sylow_eq_of_le_sylow hpσM P T (by simpa [PG] using hPGT)
  have hM_le_normPG :
      M ≤ Subgroup.normalizer (PG : Set G) := by
    simpa [PG] using
      section10_maximal_le_normalizer_sigma_sylow_of_msigma_nilpotent
        (G := G) hM hpσM hMσnil P
  rcases section10_exists_conjBy_le_of_isPGroup_of_sigma
      (G := G) (M := H) (Y := PG) hpσH hPGp with
    ⟨a, hPG_le_Ha⟩
  have hT_le_Ha : (T : Subgroup G) ≤ H.conjBy a := by
    intro x hx
    exact hPG_le_Ha (by simpa [hT_eq_PG] using hx)
  let THa : Sylow p.val (H.conjBy a) := T.subtype hT_le_Ha
  have hTHa_map :
      section10AmbientSylowSubgroup (H.conjBy a) THa = PG := by
    calc
      section10AmbientSylowSubgroup (H.conjBy a) THa =
          (T : Subgroup G) := by
            change ((T : Subgroup G).subgroupOf (H.conjBy a)).map
              (H.conjBy a).subtype = (T : Subgroup G)
            exact Subgroup.map_subgroupOf_eq_of_le
              (G := G) (H := (T : Subgroup G)) (K := H.conjBy a) hT_le_Ha
      _ = PG := hT_eq_PG
  have hnormPG_le_Ha : Subgroup.normalizer (PG : Set G) ≤ H.conjBy a := by
    have hpσHa : p ∈ section10SigmaPrimes (H.conjBy a) :=
      section10_sigma_conjBy hpσH a
    simpa [hTHa_map] using section10_sigma_sylow_normalizer_le hpσHa THa
  have hM_le_Ha : M ≤ H.conjBy a := hM_le_normPG.trans hnormPG_le_Ha
  have hHa : H.conjBy a ∈ section9MaximalSubgroups G :=
    section10_maximal_conjBy hH a
  have hHa_eq_M : H.conjBy a = M := (hM.le_iff_eq hHa.1).mp hM_le_Ha
  exact (hconj a) hHa_eq_M

/-- Lemma 10.12(b). -/
public theorem CFSG.lemma_10_12_b
    {M H : Subgroup G} (hM : M ∈ section9MaximalSubgroups G)
    (hH : H ∈ section9MaximalSubgroups G) (hconj : ∀ g : G, H.conjBy g ≠ M)
    (hMσnil : Group.IsNilpotent (section10Msigma M)) :
    Disjoint (section10Msigma M) (section10Msigma H) ∧
      Disjoint (section10SigmaPrimes M) (section10SigmaPrimes H) := by
  classical
  have hprimes : Disjoint (section10SigmaPrimes M) (section10SigmaPrimes H) :=
    section10_sigma_primes_disjoint_of_nonconj_nilpotent hM hH hconj hMσnil
  exact
    ⟨section10_disjoint_of_hall_disjoint_primes
        (theorem_10_2_b (G := G) hM).1 (theorem_10_2_b (G := G) hH).1 hprimes,
      hprimes⟩

end Section10
