/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection12/lemma_12_17.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_2_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_2_c
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.lemma_11_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_10_d
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_14
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_16_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.corollary_12_16_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_3_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.proposition_12_15_d
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.proposition_12_4_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.theorem_12_12_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.lemma_6_3_a_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.lemma_6_3_a_2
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
# lemma_12_17
-/

section Section12

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

private theorem CFSG.section12_lemma_12_17_coprime_action
    {M E E₁₂ E₁ E₂ E₃ : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hE : section12EData M E E₁₂ E₁ E₂ E₃) :
    subgroupCentralizerIn (section10Msigma M) E ≤ ambientDerivedSubgroup (section10Msigma M) ∧
      ⁅section10Msigma M, E⁆ = section10Msigma M := by
  classical
  let Hloc : Subgroup M := section10MsigmaSubgroup M
  let Kloc : Subgroup M := E.subgroupOf M
  have hMsolv : Group.IsSolvable M :=
    IsMinCE.proper_subgroups_solvable M (lt_top_iff_ne_top.mpr hM.1)
  let : Group.IsSolvable M := hMsolv
  have hHnorm : Hloc.Normal := by
    dsimp [Hloc]
    infer_instance
  let : Hloc.Normal := hHnorm
  have hHall : IsHallSubgroup (section10SigmaPrimes M) Hloc := by
    simpa [Hloc] using (theorem_10_2_b (G := G) hM).2
  have hcomp' : Kloc.IsComplement' Hloc := by
    simpa [Hloc, Kloc] using
      section12_complement_to_msigma_isComplement' (G := G) (M := M) (E := E) hE.1
  have hCompl : IsCompl Hloc Kloc := by
    simpa using hcomp'.symm.isCompl
  have hld : Hloc ≤ derivedSubgroup M := by
    simpa [Hloc] using (theorem_10_2_c (G := G) hM).2
  have hHloc_map : Hloc.map M.subtype = section10Msigma M := by
    simpa [Hloc, section12Msigma_subgroupOf_eq (G := G) (M := M)] using
      (Subgroup.map_subgroupOf_eq_of_le (G := G) (H := section10Msigma M)
        (K := M) (section12_Msigma_le (G := G) M))
  have hKloc_map : Kloc.map M.subtype = E := by
    simpa [Kloc] using
      (Subgroup.map_subgroupOf_eq_of_le (G := G) (H := E) (K := M) hE.1.2.1)
  have hcent_local : subgroupCentralizerIn Hloc Kloc ≤ ⁅Hloc, Hloc⁆ :=
    lemma_6_3_a_2 (G := M) (H := Hloc) (K := Kloc)
      ⟨section10SigmaPrimes M, hHall⟩ hCompl hld
  have hcomm_local : Hloc = ⁅Hloc, Kloc⁆ :=
    lemma_6_3_a_1 (G := M) (H := Hloc) (K := Kloc)
      ⟨section10SigmaPrimes M, hHall⟩ hCompl hld
  have hHH_comm_map :
      (⁅Hloc, Hloc⁆).map M.subtype =
        ambientDerivedSubgroup (section10Msigma M) := by
    calc
      (⁅Hloc, Hloc⁆).map M.subtype =
          ⁅Hloc.map M.subtype, Hloc.map M.subtype⁆ := by
            simpa using
              (Subgroup.map_commutator (H₁ := Hloc) (H₂ := Hloc) M.subtype)
      _ = ⁅section10Msigma M, section10Msigma M⁆ := by rw [hHloc_map]
      _ = ambientDerivedSubgroup (section10Msigma M) := by
            rw [section12_ambientDerivedSubgroup_eq_commutator]
  have hHK_comm_map :
      (⁅Hloc, Kloc⁆).map M.subtype = ⁅section10Msigma M, E⁆ := by
    calc
      (⁅Hloc, Kloc⁆).map M.subtype =
          ⁅Hloc.map M.subtype, Kloc.map M.subtype⁆ := by
            simpa using
              (Subgroup.map_commutator (H₁ := Hloc) (H₂ := Kloc) M.subtype)
      _ = ⁅section10Msigma M, E⁆ := by rw [hHloc_map, hKloc_map]
  constructor
  · intro x hx
    have hxσ : x ∈ section10Msigma M := hx.1
    have hxCentE : x ∈ Subgroup.centralizer (E : Set G) := hx.2
    have hxM : x ∈ M := section12_Msigma_le (G := G) M hxσ
    let xM : M := ⟨x, hxM⟩
    have hxHloc : xM ∈ Hloc := by
      have hxSub : xM ∈ (section10Msigma M).subgroupOf M := by
        simpa [xM, Subgroup.mem_subgroupOf] using hxσ
      simpa [Hloc, section12Msigma_subgroupOf_eq (G := G) (M := M)] using hxSub
    have hxCentLoc : xM ∈ Subgroup.centralizer (Kloc : Set M) := by
      rw [Subgroup.mem_centralizer_iff]
      intro y hyKloc
      apply Subtype.ext
      have hyE : (y : G) ∈ E := by
        simpa [Kloc, Subgroup.mem_subgroupOf] using hyKloc
      have hcomm : (y : G) * x = x * (y : G) :=
        (Subgroup.mem_centralizer_iff.mp hxCentE) (y : G) hyE
      simpa [xM] using hcomm
    have hxCentral : xM ∈ subgroupCentralizerIn Hloc Kloc := ⟨hxHloc, hxCentLoc⟩
    have hxComm : xM ∈ ⁅Hloc, Hloc⁆ := hcent_local hxCentral
    have hxMap : x ∈ (⁅Hloc, Hloc⁆).map M.subtype :=
      Subgroup.mem_map.mpr ⟨xM, hxComm, rfl⟩
    simpa [hHH_comm_map] using hxMap
  · have hmap_eq :
        Hloc.map M.subtype = (⁅Hloc, Kloc⁆).map M.subtype :=
      congrArg (fun L : Subgroup M => L.map M.subtype) hcomm_local
    have hEq : section10Msigma M = ⁅section10Msigma M, E⁆ := by
      simpa [hHloc_map, hHK_comm_map] using hmap_eq
    exact hEq.symm

private theorem CFSG.section12_lemma_12_17_not_centralizer_le
    {M X : Subgroup G} {p : Nat.Primes} {g : G}
    (hM : M ∈ section9MaximalSubgroups G) (hg : g ∉ M)
    (hXI : X ≤ section10Msigma M ⊓ M.conjBy g)
    (hXne : X ≠ ⊥) (hXp : IsPGroup p.val X) :
    ¬ Subgroup.centralizer (X : Set G) ≤ M := by
  classical
  have : Fact p.val.Prime := ⟨p.property⟩
  have hXσ : X ≤ section10Msigma M := hXI.trans inf_le_left
  have hXM : X ≤ M := hXσ.trans (section12_Msigma_le (G := G) M)
  have hXMg : X ≤ M.conjBy g := hXI.trans inf_le_right
  have hpσ : p ∈ section10SigmaPrimes M := by
    have hXsub_ne : X.subgroupOf (section10Msigma M) ≠ ⊥ := by
      intro hbot
      exact hXne ((Subgroup.subgroupOf_eq_bot.mp hbot).eq_bot_of_le hXσ)
    have hXsub_p : IsPGroup p.val (X.subgroupOf (section10Msigma M)) :=
      hXp.of_equiv
        (Subgroup.subgroupOfEquivOfLe (H := X) (K := section10Msigma M) hXσ).symm
    have hpMsigma : p ∈ subgroupPrimeSet (section10Msigma M) :=
      section8_prime_mem_subgroupPrimeSet_of_nontrivial_pSubgroup
        (A := section10Msigma M) (B := X.subgroupOf (section10Msigma M))
        hXsub_p hXsub_ne
    exact (theorem_10_2_b (G := G) hM).1.p_in_pi_of_p_dvd_card p hpMsigma
  have hXginvM : X.conjBy g⁻¹ ≤ M := by
    have hmap : X.conjBy g⁻¹ ≤ (M.conjBy g).conjBy g⁻¹ :=
      Subgroup.map_mono hXMg
    simpa [section11_conjBy_inv] using hmap
  intro hCXM
  rcases theorem_10_1_a
      (G := G) (M := M) (X := X) (p := p)
      hM hpσ hXne hXp hXM hXginvM with
    ⟨m, c, hginv⟩
  have hcM : (c : G) ∈ M := hCXM c.property
  have hginvM : g⁻¹ ∈ M := by
    rw [hginv]
    exact M.mul_mem m.property hcM
  exact hg (by simpa using M.inv_mem hginvM)

private theorem CFSG.section12_lemma_12_17_prime_order_exclusions
    {M X : Subgroup G} {p : Nat.Primes} {g : G}
    (hM : M ∈ section9MaximalSubgroups G) (hg : g ∉ M)
    (hX : X ∈ section10PrimeOrderSubgroupsIn p (section10Msigma M ⊓ M.conjBy g)) :
    p ∉ section10BetaPrimes M ∧
      ¬ X ≤ ambientDerivedSubgroup (section10Msigma M) := by
  classical
  have : Fact p.val.Prime := ⟨p.property⟩
  rcases (by simpa [section10PrimeOrderSubgroupsIn] using hX) with
    ⟨hXI, hXcard⟩
  have hXne : X ≠ ⊥ := by
    intro hbot
    have hcard_bot : Nat.card X = 1 := (Subgroup.card_eq_one (H := X)).2 hbot
    have hp_one : p.val = 1 := by simpa [hXcard] using hcard_bot
    exact p.property.ne_one hp_one
  have hXp : IsPGroup p.val X := by
    refine IsPGroup.of_card (p := p.val) (G := X) (n := 1) ?_
    simpa [pow_one] using hXcard
  have hXI_inf : X ≤ section10Msigma M ⊓ M.conjBy g := by
    intro x hx
    exact ⟨hXI.1 hx, hXI.2 hx⟩
  have hXσ : X ≤ section10Msigma M := hXI.1
  have hXM : X ∈ section10PrimeOrderSubgroupsIn p M :=
    ⟨hXσ.trans (section12_Msigma_le (G := G) M), hXcard⟩
  have hpMsigma : p ∈ subgroupPrimeSet (section10Msigma M) := by
    have hpX : p ∈ subgroupPrimeSet X := by
      change p.val ∣ Nat.card X
      rw [hXcard]
    exact section8_subgroupPrimeSet_mono hXσ hpX
  have hpσ : p ∈ section10SigmaPrimes M :=
    (theorem_10_2_b (G := G) hM).1.p_in_pi_of_p_dvd_card p hpMsigma
  have hnotC :
      ¬ Subgroup.centralizer (X : Set G) ≤ M :=
    section12_lemma_12_17_not_centralizer_le
      (G := G) (M := M) (X := X) (p := p) (g := g)
      hM hg hXI_inf hXne hXp
  let P : Sylow p.val (section10Msigma M) :=
    Classical.choice (Sylow.nonempty (p := p.val) (G := section10Msigma M))
  constructor
  · intro hpβ
    have hsingle :
        section9MaximalSubgroupsContaining (Subgroup.centralizer (X : Set G)) = {M} :=
      (corollary_12_14
        (G := G) (M := M) (X := X) (p := p) P
        hM hpσ hXM (Or.inl hpβ)).1
    have hMcont :
        M ∈ section9MaximalSubgroupsContaining (Subgroup.centralizer (X : Set G)) := by
      rw [hsingle]
      simp
    exact hnotC hMcont.2
  · intro hXder
    have hsingle :
        section9MaximalSubgroupsContaining (Subgroup.centralizer (X : Set G)) = {M} :=
      (corollary_12_14
        (G := G) (M := M) (X := X) (p := p) P
        hM hpσ hXM (Or.inr hXder)).1
    have hMcont :
        M ∈ section9MaximalSubgroupsContaining (Subgroup.centralizer (X : Set G)) := by
      rw [hsingle]
      simp
    exact hnotC hMcont.2

private theorem CFSG.section12_lemma_12_17_primeRank_le_one
    {M : Subgroup G} {p : Nat.Primes} {g : G}
    (hM : M ∈ section9MaximalSubgroups G) (hg : g ∉ M) :
    primeRank p.val ↥(section10Msigma M ⊓ M.conjBy g) ≤ 1 := by
  classical
  by_contra hnot
  have hrank : 2 ≤ primeRank p.val ↥(section10Msigma M ⊓ M.conjBy g) := by
    omega
  obtain ⟨A, hA⟩ :=
    section12_exists_rankTwo_in_subgroup_of_two_le_primeRank
      (G := G) (N := section10Msigma M ⊓ M.conjBy g) (p := p) hrank
  have hA_le_I : A ≤ section10Msigma M ⊓ M.conjBy g :=
    section12_rankTwo_le hA
  have hAne : A ≠ ⊥ := section12_rankTwo_ne_bot hA
  have hAp : IsPGroup p.val A := by
    rcases section12_rankTwo_elementary hA with ⟨_hcard, hElem⟩
    have : IsElementaryAbelian p.val A := hElem
    exact IsElementaryAbelian.isPGroup p.val A
  have hAnoncyc : ¬ IsCyclic A :=
    section12_rankTwo_noncyclic (G := G) (H := section10Msigma M ⊓ M.conjBy g) hA
  have hAσ : A ≤ section10Msigma M := hA_le_I.trans inf_le_left
  have hAM : A ≤ M := hAσ.trans (section12_Msigma_le (G := G) M)
  have hpσ : p ∈ section10SigmaPrimes M := by
    have hpI : p ∈ subgroupPrimeSet (section10Msigma M ⊓ M.conjBy g) :=
      section12_rankTwo_prime_mem hA
    have hpMsigma : p ∈ subgroupPrimeSet (section10Msigma M) :=
      section8_subgroupPrimeSet_mono inf_le_left hpI
    exact (theorem_10_2_b (G := G) hM).1.p_in_pi_of_p_dvd_card p hpMsigma
  have hnotC :
      ¬ Subgroup.centralizer (A : Set G) ≤ M :=
    section12_lemma_12_17_not_centralizer_le
      (G := G) (M := M) (X := A) (p := p) (g := g)
      hM hg hA_le_I hAne hAp
  have hnorm_le : Subgroup.normalizer (A : Set G) ≤ M :=
    corollary_12_10_d (G := G) (M := M) (P := A) (p := p)
      hM hpσ hAp hAM hAnoncyc
  exact hnotC ((centralizer_le_normalizer A).trans hnorm_le)

private theorem CFSG.section12_lemma_12_17_beta_compl
    {M : Subgroup G} {g : G}
    (hM : M ∈ section9MaximalSubgroups G) (hg : g ∉ M) :
    IsPiSubgroup (section10BetaPrimes M)ᶜ (section10Msigma M ⊓ M.conjBy g) := by
  classical
  intro p hpI
  obtain ⟨z, _hzI, _hzne, hZp⟩ :=
    section12_exists_primeOrder_zpowers_of_prime_dvd_card
      (G := G) (B := section10Msigma M ⊓ M.conjBy g) (q := p) hpI
  have hp_not_beta :
      p ∉ section10BetaPrimes M :=
    (section12_lemma_12_17_prime_order_exclusions
      (G := G) (M := M) (X := Subgroup.zpowers z) (p := p) (g := g)
      hM hg hZp).1
  simpa [Set.mem_compl_iff] using hp_not_beta

private theorem CFSG.section12_lemma_12_17_disjoint_derived
    {M : Subgroup G} {g : G}
    (hM : M ∈ section9MaximalSubgroups G) (hg : g ∉ M) :
    Disjoint (section10Msigma M ⊓ M.conjBy g)
      (ambientDerivedSubgroup (section10Msigma M)) := by
  classical
  let I : Subgroup G := section10Msigma M ⊓ M.conjBy g
  let D : Subgroup G := ambientDerivedSubgroup (section10Msigma M)
  rw [Subgroup.disjoint_def]
  intro x hxI hxD
  by_contra hxne
  let J : Subgroup G := I ⊓ D
  have hJne : J ≠ ⊥ := by
    intro hJbot
    have hxJ : x ∈ J := ⟨hxI, hxD⟩
    have hxbot : x ∈ (⊥ : Subgroup G) := by
      simpa [J, hJbot] using hxJ
    exact hxne (by simpa using hxbot)
  have hJcard_ne_one : Nat.card J ≠ 1 := by
    intro hcard
    exact hJne ((Subgroup.card_eq_one (H := J)).mp hcard)
  obtain ⟨q0, hq0prime, hq0dvd⟩ := Nat.exists_prime_and_dvd hJcard_ne_one
  let q : Nat.Primes := ⟨q0, hq0prime⟩
  obtain ⟨z, _hzJ, _hzne, hZq⟩ :=
    section12_exists_primeOrder_zpowers_of_prime_dvd_card
      (G := G) (B := J) (q := q) hq0dvd
  have hZ_I :
      Subgroup.zpowers z ∈ section10PrimeOrderSubgroupsIn q I := by
    rcases (show Subgroup.zpowers z ≤ J ∧
        Nat.card (Subgroup.zpowers z) = q.val from hZq) with
      ⟨hZJ, hZcard⟩
    exact ⟨hZJ.trans inf_le_left, hZcard⟩
  have hZ_D : Subgroup.zpowers z ≤ D := by
    rcases (show Subgroup.zpowers z ≤ J ∧
        Nat.card (Subgroup.zpowers z) = q.val from hZq) with
      ⟨hZJ, _hZcard⟩
    exact hZJ.trans inf_le_right
  have hnotZ_D :
      ¬ Subgroup.zpowers z ≤ D :=
    (section12_lemma_12_17_prime_order_exclusions
      (G := G) (M := M) (X := Subgroup.zpowers z) (p := q) (g := g)
      hM hg (by simpa [I] using hZ_I)).2
  exact hnotZ_D hZ_D

private theorem CFSG.section12_lemma_12_17_inf_cyclic
    {M : Subgroup G} {g : G}
    (hM : M ∈ section9MaximalSubgroups G) (hg : g ∉ M) :
    IsCyclic ↥(section10Msigma M ⊓ M.conjBy g) := by
  classical
  let I : Subgroup G := section10Msigma M ⊓ M.conjBy g
  let D : Subgroup G := ambientDerivedSubgroup (section10Msigma M)
  have hdisj : Disjoint I D :=
    section12_lemma_12_17_disjoint_derived (G := G) (M := M) (g := g) hM hg
  have hInf_bot : I ⊓ D = ⊥ := hdisj.eq_bot
  have hcomm_le_I : ⁅I, I⁆ ≤ I := Subgroup.commutator_le_self I
  have hcomm_le_D : ⁅I, I⁆ ≤ D := by
    dsimp [I, D]
    rw [section12_ambientDerivedSubgroup_eq_commutator]
    exact Subgroup.commutator_mono inf_le_left inf_le_left
  have hcomm_bot : ⁅I, I⁆ = ⊥ := by
    have hcomm_le_inf : ⁅I, I⁆ ≤ I ⊓ D := le_inf hcomm_le_I hcomm_le_D
    have hcomm_le_bot : ⁅I, I⁆ ≤ ⊥ := by
      simpa [hInf_bot] using hcomm_le_inf
    exact le_bot_iff.mp hcomm_le_bot
  have hIcomm : IsMulCommutative I := by
    rw [Subgroup.commutator_eq_bot_iff_le_centralizer] at hcomm_bot
    refine ⟨⟨fun x y => Subtype.ext ?_⟩⟩
    have hyc : (y : G) ∈ Subgroup.centralizer (I : Set G) := hcomm_bot y.property
    have hxy : (x : G) * y = y * x := by
      simpa [Subgroup.mem_centralizer_iff] using hyc x x.property
    exact hxy
  have hIZ : IsZGroup I := by
    refine ⟨fun q hq Q => ?_⟩
    let p : Nat.Primes := ⟨q, hq⟩
    have : Fact p.val.Prime := ⟨p.2⟩
    by_cases hdiv : p.val ∣ Nat.card I
    · have hpodd : p.val ≠ 2 :=
        Odd.ne_two_of_dvd_nat IsMinCE.odd_order
          (hdiv.trans (Subgroup.card_subgroup_dvd_card I))
      have hrank : primeRank p.val I ≤ 1 :=
        by simpa [I] using
          section12_lemma_12_17_primeRank_le_one
            (G := G) (M := M) (p := p) (g := g) hM hg
      exact section12_sylow_cyclic_of_primeRank_le_one
        (G := G) (E := I) (p := p) hpodd hrank Q
    · have hQbot : (Q : Subgroup I) = ⊥ := by
        by_contra hQne
        have : Nontrivial (Q : Subgroup I) :=
          (Subgroup.nontrivial_iff_ne_bot (H := (Q : Subgroup I))).2 hQne
        have hpQ : p.val ∣ Nat.card (Q : Subgroup I) :=
          section12_prime_dvd_card_of_nontrivial_pSubgroup
            (p := p) (B := (Q : Subgroup I)) Q.isPGroup inferInstance
        exact hdiv (hpQ.trans (Subgroup.card_subgroup_dvd_card (Q : Subgroup I)))
      have : Subsingleton (Q : Subgroup I) := by
        rw [hQbot]
        infer_instance
      exact isCyclic_of_subsingleton (α := (Q : Subgroup I))
  let : IsZGroup I := hIZ
  let : IsMulCommutative I := hIcomm
  let : CommGroup I := IsMulCommutative.instCommGroup
  exact inferInstance

/-- Lemma 12.17. -/
public theorem CFSG.lemma_12_17
    {M E E₁₂ E₁ E₂ E₃ : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hE : section12EData M E E₁₂ E₁ E₂ E₃) :
    subgroupCentralizerIn (section10Msigma M) E ≤ ambientDerivedSubgroup (section10Msigma M) ∧
      ⁅section10Msigma M, E⁆ = section10Msigma M ∧
        ∀ g : G, g ∉ M →
          IsCyclic ↥(section10Msigma M ⊓ M.conjBy g) ∧
            IsPiSubgroup (section10BetaPrimes M)ᶜ (section10Msigma M ⊓ M.conjBy g) ∧
              Disjoint (section10Msigma M ⊓ M.conjBy g)
                (ambientDerivedSubgroup (section10Msigma M)) := by
  classical
  rcases section12_lemma_12_17_coprime_action
      (G := G) (M := M) (E := E) (E₁₂ := E₁₂) (E₁ := E₁)
      (E₂ := E₂) (E₃ := E₃) hM hE with
    ⟨hcentral, hcomm⟩
  refine ⟨hcentral, hcomm, ?_⟩
  intro g hg
  exact ⟨
    section12_lemma_12_17_inf_cyclic (G := G) (M := M) (g := g) hM hg,
    section12_lemma_12_17_beta_compl (G := G) (M := M) (g := g) hM hg,
    section12_lemma_12_17_disjoint_derived (G := G) (M := M) (g := g) hM hg⟩

end Section12
