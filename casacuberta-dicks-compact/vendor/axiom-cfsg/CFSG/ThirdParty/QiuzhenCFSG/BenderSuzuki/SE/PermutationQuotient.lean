/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/PermutationQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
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
import Mathlib.GroupTheory.SchurZassenhaus

namespace CFSG
end CFSG
open CFSG

/-!
# Quotient permutation actions for Theorem SE

This file collects generic facts about quotienting a finite group by an odd
normal subgroup and about factoring a permutation action through its pointwise
kernel.
-/

namespace CFSG.BenderSuzuki

open PFchapter1section1

universe u v

/-- Quotienting a finite group of 2-rank at most one by an odd normal subgroup
preserves the 2-rank bound. -/
public theorem not_twoRankAtLeastTwo_quotient_of_odd
    {G : Type*} [Group G] [Finite G]
    (N : Subgroup G) [N.Normal] (hNodd : Odd (Nat.card N))
    (hG : ¬ TwoRankAtLeastTwo G) :
    ¬ TwoRankAtLeastTwo (G ⧸ N) := by
  classical
  intro hquot
  rcases hquot with ⟨E, hEcard, hEsq⟩
  let pi : G →* G ⧸ N := QuotientGroup.mk' N
  let M : Subgroup G := E.comap pi
  have hN_le_M : N ≤ M := by
    intro n hn
    change pi n ∈ E
    have hpi : pi n = 1 := by
      exact (QuotientGroup.eq_one_iff (N := N) n).2 hn
    simp [hpi]
  let NM : Subgroup M := N.subgroupOf M
  let phi : M →* E :=
    (pi.domRestrict M).codRestrict E (by
      intro m
      exact m.property)
  have hphi_surj : Function.Surjective phi := by
    intro e
    obtain ⟨g, hg⟩ := QuotientGroup.mk'_surjective N (e : G ⧸ N)
    let m : M := ⟨g, by
      change pi g ∈ E
      rw [show pi g = e from hg]
      exact e.property⟩
    refine ⟨m, ?_⟩
    apply Subtype.ext
    change (pi g : G ⧸ N) = (e : G ⧸ N)
    exact hg
  have hphi_ker : phi.ker = NM := by
    ext m
    constructor
    · intro hm
      change (m : G) ∈ N
      apply (QuotientGroup.eq_one_iff (N := N) (m : G)).1
      have hm' : phi m = 1 := by
        simpa [MonoidHom.mem_ker] using hm
      exact congrArg Subtype.val hm'
    · intro hm
      rw [MonoidHom.mem_ker]
      apply Subtype.ext
      change pi (m : G) = 1
      exact (QuotientGroup.eq_one_iff (N := N) (m : G)).2 hm
  have : NM.Normal := (inferInstance : N.Normal).subgroupOf M
  have hNMcard : Nat.card NM = Nat.card N :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hN_le_M).toEquiv
  have hNModd : Odd (Nat.card NM) := hNMcard ▸ hNodd
  have hNMindex : NM.index = 4 := by
    calc
      NM.index = phi.ker.index := congrArg Subgroup.index hphi_ker.symm
      _ = Nat.card phi.range := Subgroup.index_ker phi
      _ = Nat.card E := by
        rw [phi.range_eq_top_of_surjective hphi_surj]
        simp
      _ = 4 := hEcard
  have hcoprime : Nat.Coprime (Nat.card NM) NM.index := by
    rw [hNMindex, show 4 = 2 ^ 2 by decide]
    exact hNModd.coprime_two_right.pow_right 2
  obtain ⟨K, hK⟩ := NM.exists_right_complement'_of_coprime hcoprime
  have hKcard : Nat.card K = 4 := by
    calc
      Nat.card K = NM.index := hK.symm.index_eq_card.symm
      _ = 4 := hNMindex
  have hKsq : ∀ x : K, (x : K) ^ 2 = 1 := by
    intro x
    apply Subtype.ext
    let xM : M := x
    let e : E := ⟨pi (xM : G), xM.property⟩
    have he2 : e ^ 2 = 1 := hEsq e
    have hpi2 : pi ((xM : G) ^ 2) = 1 := by
      simpa [e, map_pow] using congrArg Subtype.val he2
    have hx2_NM : xM ^ 2 ∈ NM := by
      change (xM : G) ^ 2 ∈ N
      exact (QuotientGroup.eq_one_iff (N := N) ((xM : G) ^ 2)).1 hpi2
    have hx2_K : xM ^ 2 ∈ K := K.pow_mem x.property 2
    have hx2_bot : xM ^ 2 ∈ (⊥ : Subgroup M) := by
      rw [← hK.disjoint.eq_bot]
      exact ⟨hx2_NM, hx2_K⟩
    simpa [xM] using hx2_bot
  let KG : Subgroup G := K.map M.subtype
  have hKGcard : Nat.card KG = 4 := by
    calc
      Nat.card KG = Nat.card K :=
        Subgroup.card_map_of_injective (K := K) (f := M.subtype) M.subtype_injective
      _ = 4 := hKcard
  apply hG
  refine ⟨KG, hKGcard, ?_⟩
  rintro ⟨g, hg⟩
  rcases hg with ⟨m, hmK, rfl⟩
  apply Subtype.ext
  simpa using congrArg (fun z : K => ((z : M) : G)) (hKsq ⟨m, hmK⟩)

/-- The intersection of all point stabilizers is the kernel of the associated
permutation representation. -/
public theorem pointStabilizerCore_eq_ker
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega] :
    pointStabilizerCore G Omega = (MulAction.toPermHom G Omega).ker := by
  ext g
  simp [pointStabilizerCore, MulAction.mem_stabilizer_iff, MonoidHom.mem_ker,
    Equiv.Perm.ext_iff]

/-- The pointwise kernel of a group action is normal. -/
public theorem pointStabilizerCore_normal
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega] :
    (pointStabilizerCore G Omega).Normal := by
  rw [pointStabilizerCore_eq_ker]
  infer_instance

/-- The pointwise kernel lies in every point stabilizer. -/
public theorem pointStabilizerCore_le_stabilizer
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega]
    (omega : Omega) :
    pointStabilizerCore G Omega ≤ MulAction.stabilizer G omega := by
  intro g hg
  have hg_all : ∀ w : Omega, g ∈ MulAction.stabilizer G w := by
    simpa [pointStabilizerCore] using hg
  exact hg_all omega

/-- In particular, the pointwise kernel lies in the intersection of any two
point stabilizers. -/
public theorem pointStabilizerCore_le_inf_stabilizers
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega]
    (omega₁ omega₂ : Omega) :
    pointStabilizerCore G Omega ≤
      MulAction.stabilizer G omega₁ ⊓ MulAction.stabilizer G omega₂ :=
  le_inf (pointStabilizerCore_le_stabilizer omega₁)
    (pointStabilizerCore_le_stabilizer omega₂)

/-- The permutation representation induced on the quotient by the pointwise
kernel. -/
@[expose] public def pointStabilizerCoreQuotientPermHom
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega]
    [(pointStabilizerCore G Omega).Normal] :
    G ⧸ pointStabilizerCore G Omega →* Equiv.Perm Omega :=
  QuotientGroup.lift (pointStabilizerCore G Omega) (MulAction.toPermHom G Omega) (by
    intro g hg
    rw [← pointStabilizerCore_eq_ker]
    exact hg)

/-- The canonical action of the quotient by the pointwise kernel. -/
@[reducible, expose] public def pointStabilizerCoreQuotientAction
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega]
    [(pointStabilizerCore G Omega).Normal] :
    MulAction (G ⧸ pointStabilizerCore G Omega) Omega :=
  MulAction.compHom Omega pointStabilizerCoreQuotientPermHom

/-- The canonical quotient action agrees with the original action on quotient
representatives. -/
public theorem pointStabilizerCoreQuotientAction_mk_smul
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega]
    [(pointStabilizerCore G Omega).Normal] (g : G) (omega : Omega) :
    @SMul.smul (G ⧸ pointStabilizerCore G Omega) Omega
        pointStabilizerCoreQuotientAction.toSMul
        (QuotientGroup.mk g) omega =
      g • omega := by
  change pointStabilizerCoreQuotientPermHom
      (QuotientGroup.mk g : G ⧸ pointStabilizerCore G Omega) omega = g • omega
  simp [pointStabilizerCoreQuotientPermHom, MulAction.toPermHom_apply]

/-- Double transitivity descends through the pointwise action kernel. -/
public theorem pointStabilizerCoreQuotientAction_twoPretransitive
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega]
    (htwo : MulAction.IsMultiplyPretransitive G Omega 2) :
    letI : (pointStabilizerCore G Omega).Normal := pointStabilizerCore_normal
    letI : MulAction (G ⧸ pointStabilizerCore G Omega) Omega :=
      pointStabilizerCoreQuotientAction
    MulAction.IsMultiplyPretransitive
      (G ⧸ pointStabilizerCore G Omega) Omega 2 := by
  let : (pointStabilizerCore G Omega).Normal := pointStabilizerCore_normal
  let : MulAction (G ⧸ pointStabilizerCore G Omega) Omega :=
    pointStabilizerCoreQuotientAction
  rw [MulAction.is_two_pretransitive_iff] at htwo ⊢
  intro a b c d hab hcd
  obtain ⟨g, hgac, hgbd⟩ := htwo hab hcd
  refine ⟨QuotientGroup.mk g, ?_, ?_⟩
  · exact (pointStabilizerCoreQuotientAction_mk_smul g a).trans hgac
  · exact (pointStabilizerCoreQuotientAction_mk_smul g b).trans hgbd

/-- Any quotient action by the pointwise kernel that agrees on representatives
is faithful. -/
public theorem faithfulSMul_quotient_pointStabilizerCore
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega]
    [(pointStabilizerCore G Omega).Normal]
    (quotientAction : MulAction (G ⧸ pointStabilizerCore G Omega) Omega)
    (hsmul : ∀ (g : G) (omega : Omega),
      @SMul.smul (G ⧸ pointStabilizerCore G Omega) Omega
        quotientAction.toSMul (QuotientGroup.mk g) omega = g • omega) :
    @FaithfulSMul (G ⧸ pointStabilizerCore G Omega) Omega
      quotientAction.toSMul := by
  let : MulAction (G ⧸ pointStabilizerCore G Omega) Omega := quotientAction
  refine { eq_of_smul_eq_smul := ?_ }
  intro a b hab
  obtain ⟨g, rfl⟩ :=
    QuotientGroup.mk'_surjective (pointStabilizerCore G Omega) a
  obtain ⟨h, rfl⟩ :=
    QuotientGroup.mk'_surjective (pointStabilizerCore G Omega) b
  apply QuotientGroup.eq_iff_div_mem.mpr
  simp only [pointStabilizerCore, Subgroup.mem_iInf,
    MulAction.mem_stabilizer_iff]
  intro w
  calc
    (g / h) • w = g • (h⁻¹ • w) := by simp [div_eq_mul_inv, mul_smul]
    _ = (QuotientGroup.mk g : G ⧸ pointStabilizerCore G Omega) •
        (h⁻¹ • w) := by exact (hsmul g (h⁻¹ • w)).symm
    _ = (QuotientGroup.mk h : G ⧸ pointStabilizerCore G Omega) •
        (h⁻¹ • w) := hab (h⁻¹ • w)
    _ = h • (h⁻¹ • w) := hsmul h (h⁻¹ • w)
    _ = w := by simp

/-- The canonical quotient action by the pointwise kernel is faithful. -/
public theorem faithfulSMul_pointStabilizerCoreQuotientAction
    {G : Type u} {Omega : Type v} [Group G] [MulAction G Omega]
    [(pointStabilizerCore G Omega).Normal] :
    @FaithfulSMul (G ⧸ pointStabilizerCore G Omega) Omega
      pointStabilizerCoreQuotientAction.toSMul :=
  faithfulSMul_quotient_pointStabilizerCore
    pointStabilizerCoreQuotientAction
    pointStabilizerCoreQuotientAction_mk_smul

/-! ## Centralizers in quotients -/

/-- Orbit--stabilizer for the conjugation action, with the stabilizer written
as the ordinary element centralizer. -/
public theorem conjugacyOrbit_ncard_mul_centralizer_card
    {G : Type u} [Group G] [Finite G] (x : G) :
    (MulAction.orbit (ConjAct G) x).ncard *
        Nat.card (Subgroup.centralizer ({x} : Set G)) = Nat.card G := by
  classical
  let : Fintype G := Fintype.ofFinite G
  have h :=
    MulAction.card_orbit_mul_card_stabilizer_eq_card_group (ConjAct G) x
  rw [← Nat.card_coe_set_eq,
    Subgroup.nat_card_centralizer_nat_card_stabilizer]
  simpa only [Nat.card_eq_fintype_card, ConjAct.card] using h

/-- `[IG; 9.16]`: the centralizer of the image of an element in a quotient
has cardinality at most that of the original element centralizer. -/
public theorem ig916_quotient_centralizer_card_le
    {G : Type u} [Group G] [Finite G]
    (N : Subgroup G) [N.Normal] (x : G) :
    Nat.card
        (Subgroup.centralizer
          ({QuotientGroup.mk' N x} : Set (G ⧸ N))) ≤
      Nat.card (Subgroup.centralizer ({x} : Set G)) := by
  classical
  let q : G →* G ⧸ N := QuotientGroup.mk' N
  let O : Set G := MulAction.orbit (ConjAct G) x
  let Obar : Set (G ⧸ N) :=
    MulAction.orbit (ConjAct (G ⧸ N)) (q x)
  have hOsubset : O ⊆ q ⁻¹' Obar := by
    intro y hy
    rw [ConjAct.mem_orbit_conjAct] at hy
    change q y ∈ MulAction.orbit (ConjAct (G ⧸ N)) (q x)
    rw [ConjAct.mem_orbit_conjAct]
    exact q.map_isConj hy
  have hOrbitLe : O.ncard ≤ Nat.card N * Obar.ncard := by
    calc
      O.ncard ≤ (q ⁻¹' Obar).ncard :=
        Set.ncard_le_ncard hOsubset
      _ = Nat.card N * Obar.ncard := by
        simpa [q] using QuotientGroup.card_preimage_mk N Obar
  have hGcard :
      O.ncard * Nat.card (Subgroup.centralizer ({x} : Set G)) =
        Nat.card G := by
    simpa [O] using conjugacyOrbit_ncard_mul_centralizer_card x
  have hQcard :
      Obar.ncard *
          Nat.card
            (Subgroup.centralizer ({q x} : Set (G ⧸ N))) =
        Nat.card (G ⧸ N) := by
    simpa [Obar] using
      conjugacyOrbit_ncard_mul_centralizer_card (q x)
  have hCardEq :
      (Nat.card N * Obar.ncard) *
          Nat.card
            (Subgroup.centralizer ({q x} : Set (G ⧸ N))) =
        O.ncard * Nat.card (Subgroup.centralizer ({x} : Set G)) := by
    calc
      (Nat.card N * Obar.ncard) *
          Nat.card
            (Subgroup.centralizer ({q x} : Set (G ⧸ N))) =
          Nat.card N *
            (Obar.ncard *
              Nat.card
                (Subgroup.centralizer ({q x} : Set (G ⧸ N)))) := by
            ac_rfl
      _ = Nat.card N * Nat.card (G ⧸ N) := by rw [hQcard]
      _ = Nat.card G := by
        rw [← N.index_eq_card]
        exact N.card_mul_index
      _ = O.ncard * Nat.card (Subgroup.centralizer ({x} : Set G)) :=
        hGcard.symm
  have hMulLe :
      (Nat.card N * Obar.ncard) *
          Nat.card
            (Subgroup.centralizer ({q x} : Set (G ⧸ N))) ≤
        (Nat.card N * Obar.ncard) *
          Nat.card (Subgroup.centralizer ({x} : Set G)) := by
    calc
      (Nat.card N * Obar.ncard) *
          Nat.card
            (Subgroup.centralizer ({q x} : Set (G ⧸ N))) =
          O.ncard * Nat.card (Subgroup.centralizer ({x} : Set G)) :=
        hCardEq
      _ ≤ (Nat.card N * Obar.ncard) *
          Nat.card (Subgroup.centralizer ({x} : Set G)) :=
        Nat.mul_le_mul_right _ hOrbitLe
  have hObarPos : 0 < Obar.ncard := by
    rw [Set.ncard_pos]
    exact ⟨q x, MulAction.mem_orbit_self (q x)⟩
  have hFactorPos : 0 < Nat.card N * Obar.ncard :=
    Nat.mul_pos Nat.card_pos hObarPos
  simpa [q] using Nat.le_of_mul_le_mul_left hMulLe hFactorPos

end CFSG.BenderSuzuki
