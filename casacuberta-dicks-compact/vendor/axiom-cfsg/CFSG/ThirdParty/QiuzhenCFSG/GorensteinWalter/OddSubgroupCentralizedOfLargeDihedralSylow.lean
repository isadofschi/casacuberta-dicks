/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/OddSubgroupCentralizedOfLargeDihedralSylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralRotationIndexTwo
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralUniqueCentralInvolution
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.OddSubgroupLeNormalIndexTwo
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
public import Mathlib.Algebra.Group.Subgroup.Ker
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
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Odd subgroups and the central involution of a large dihedral subgroup

Suppose a subgroup `M` has a finite dihedral model and contains a dihedral
`2`-subgroup `S` of order at least eight.  The central involution of `S` lies
in `S'`, hence in `M'` and in the cyclic rotation subgroup of `M`.  Every
odd-order subgroup of `M` also lies in that rotation subgroup, so the central
involution centralizes it.
-/

namespace CFSG.GorensteinWalter

universe u

/-- An odd-order subgroup of a dihedral subgroup is centralized by the
central involution of every contained dihedral `2`-subgroup of order at least
eight. -/
public theorem odd_subgroup_le_centralizer_of_large_dihedral_sylow_in_dihedral_subgroup
    {G : Type u} [Group G] [Finite G]
    (S M P : Subgroup G) {m z : ℕ}
    (hm : 2 ≤ m)
    (eS : S ≃* DihedralGroup (2 ^ m))
    (eM : M ≃* DihedralGroup z)
    (hMcard : Nat.card M = 2 * z)
    (hSM : S ≤ M) (hPM : P ≤ M)
    (hPodd : Odd (Nat.card P))
    {t : G} (htS : t ∈ S)
    (htcenter : (⟨t, htS⟩ : S) ∈ Subgroup.center S)
    (ht : IsInvolution t) :
    P ≤ Subgroup.centralizer ({t} : Set G) := by
  classical
  let tS : S := ⟨t, htS⟩
  have hetcenter : eS tS ∈
      Subgroup.center (DihedralGroup (2 ^ m)) :=
    MulEquivClass.apply_mem_center eS htcenter
  have hetpow : (eS tS) ^ 2 = 1 := by
    calc
      (eS tS) ^ 2 = eS (tS ^ 2) :=
        (eS.toMonoidHom.map_pow tS 2).symm
      _ = 1 := by
        rw [show tS ^ 2 = 1 by
          apply Subtype.ext
          exact ht.2]
        simp
  have hetne : eS tS ≠ 1 := by
    intro hone
    apply ht.1
    exact congrArg Subtype.val (eS.injective (by simpa using hone))
  have heteq : eS tS = DihedralGroup.r
      (2 ^ (m - 1) : ZMod (2 ^ m)) :=
    unique_central_involution_of_dihedral_two_pow
      hm (eS tS) hetcenter hetpow hetne
  have hetrotation : eS tS ∈ dihedralRotationSubgroup m 0 := by
    rw [heteq, dihedralRotationSubgroup_def]
    simpa [show (2 ^ 0 : ZMod (2 ^ m)) = 1 by norm_num] using
      (r_mem_zpowers_r_one (2 ^ (m - 1) : ZMod (2 ^ m)))
  have heteven : eS tS ∈ dihedralRotationSubgroup m 1 :=
    central_rotation_mem_even hm (eS tS) hetrotation hetcenter
  have htScomm : tS ∈ commutator S := by
    rw [commutator_eq_dihedral_even_rotations_comap S eS]
    exact heteven
  let iSM : S →* M := Subgroup.inclusion hSM
  let tM : M := ⟨t, hSM htS⟩
  have htMcomm : tM ∈ commutator M := by
    have htmap : iSM tS ∈ (commutator S).map iSM :=
      Subgroup.mem_map.mpr ⟨tS, htScomm, rfl⟩
    have hmaple : (commutator S).map iSM ≤ commutator M := by
      rw [map_commutator_eq]
      exact Subgroup.commutator_mono le_top le_top
    have hit : iSM tS = tM := Subtype.ext rfl
    rw [← hit]
    exact hmaple htmap
  have hz : z ≠ 0 := by
    intro hz0
    have hMpos : 0 < Nat.card M := Nat.card_pos
    rw [hMcard, hz0] at hMpos
    simp at hMpos
  let : NeZero z := ⟨hz⟩
  let RD : Subgroup (DihedralGroup z) :=
    Subgroup.zpowers (DihedralGroup.r 1)
  let RM : Subgroup M := RD.comap eM.toMonoidHom
  have hRMindex : RM.index = 2 := by
    calc
      RM.index = RD.index :=
        Subgroup.index_comap_of_surjective RD eM.surjective
      _ = 2 := dihedral_rotation_index_two
  have hRMnormal : RM.Normal :=
    Subgroup.normal_of_index_eq_two hRMindex
  have hcommle : commutator M ≤ RM :=
    commutator_le_of_normal_index_two RM hRMnormal hRMindex
  have htRM : tM ∈ RM := hcommle htMcomm
  let PM : Subgroup M := P.subgroupOf M
  have hPModd : Odd (Nat.card PM) := by
    have hcard : Nat.card PM = Nat.card P :=
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPM).toEquiv
    rwa [hcard]
  have hPMleRM : PM ≤ RM :=
    odd_card_subgroup_le_normal_index_two
      RM PM hRMnormal hRMindex hPModd
  intro x hxP
  let xM : M := ⟨x, hPM hxP⟩
  have hxPM : xM ∈ PM := Subgroup.mem_subgroupOf.mpr hxP
  have hxRM : xM ∈ RM := hPMleRM hxPM
  have htRD : eM tM ∈ RD := htRM
  have hxRD : eM xM ∈ RD := hxRM
  let tR : RD := ⟨eM tM, htRD⟩
  let xR : RD := ⟨eM xM, hxRD⟩
  let : IsCyclic RD := by
    dsimp [RD]
    infer_instance
  have hcommR : tR * xR = xR * tR := mul_comm' tR xR
  have hcommM : (tM : M) * xM = xM * tM := by
    apply eM.injective
    simpa [tR, xR] using congrArg Subtype.val hcommR
  rw [Subgroup.mem_centralizer_iff]
  intro y hy
  have hyt : y = t := Set.mem_singleton_iff.mp hy
  subst y
  exact congrArg Subtype.val hcommM

end CFSG.GorensteinWalter
