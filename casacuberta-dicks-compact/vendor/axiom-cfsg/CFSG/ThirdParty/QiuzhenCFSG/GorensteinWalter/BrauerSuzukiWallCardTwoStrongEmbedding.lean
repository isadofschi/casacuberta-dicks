/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallCardTwoStrongEmbedding.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoInvolutionCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoKleinFour
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallDefs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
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
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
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
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Strong embedding in the order-two branch

When `|K| = 2`, the normalizer of `H` is isomorphic to `A₄`.  Its normal
copy of the Klein four group `H` is therefore the unique Sylow `2`-subgroup.
Every normalizer involution lies in `H`, and equality of the centralizers of
two such involutions recovers any conjugator between them.
-/

open scoped Pointwise
open BenderSuzuki.PFchapter1section1

namespace CFSG.GorensteinWalter

universe u

/-- If the normalizer of `H` is proper in the `|K| = 2` branch of the
Brauer--Suzuki--Wall hypotheses, then it is strongly embedded. -/
public theorem
    BrauerSuzukiWallHypotheses.normalizer_H_isStronglyEmbedded_of_card_K_eq_two
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (hk : Nat.card h.K = 2)
    (hNne : Subgroup.normalizer (h.H : Set G) ≠ ⊤) :
    BenderSuzuki.IsStronglyEmbedded
      (Subgroup.normalizer (h.H : Set G)) := by
  classical
  let N : Subgroup G := Subgroup.normalizer (h.H : Set G)
  have hHleN : h.H ≤ N := Subgroup.le_normalizer
  let HN : Subgroup N := h.H.subgroupOf N
  have hHNcard : Nat.card HN = 4 := by
    calc
      Nat.card HN = Nat.card h.H :=
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hHleN).toEquiv
      _ = 4 := (h.isKleinFour_H_of_card_K_eq_two hk).card_four
  have hNcard : Nat.card N = 12 := by
    obtain ⟨e⟩ :=
      h.normalizer_mulEquiv_alternatingGroup_four_of_card_K_eq_two hk
    calc
      Nat.card N = Nat.card (alternatingGroup (Fin 4)) :=
        Nat.card_congr e.toEquiv
      _ = 12 := alternatingGroup.card_of_card_eq_four (by simp)
  have hHNindex : HN.index = 3 := by
    have hmul := HN.card_mul_index
    rw [hHNcard, hNcard] at hmul
    omega
  have hHNp : IsPGroup 2 HN := by
    apply IsPGroup.of_card (n := 2)
    simpa using hHNcard
  let P : Sylow 2 N := hHNp.toSylow (by rw [hHNindex]; norm_num)
  have hHNnormal : HN.Normal := by
    apply (Subgroup.normal_subgroupOf_iff hHleN).2
    intro x n hxH hnN
    exact (Subgroup.mem_normalizer_iff.mp hnN x).mp hxH
  have hPnormal : (P : Subgroup N).Normal := by
    simpa [P, IsPGroup.toSylow_coe] using hHNnormal
  let : Unique (Sylow 2 N) := Sylow.unique_of_normal P hPnormal
  have hInvMemH : ∀ {x : G}, x ∈ N → IsInvolution x → x ∈ h.H := by
    intro x hxN hxI
    let xN : N := ⟨x, hxN⟩
    have hxNI : IsInvolution xN :=
      BenderSuzuki.IsInvolution.subtype hxI hxN
    have hxOrder : orderOf xN = 2 :=
      orderOf_eq_prime hxNI.2 hxNI.1
    let Z : Subgroup N := Subgroup.zpowers xN
    have hZp : IsPGroup 2 Z := by
      apply IsPGroup.of_card (n := 1)
      simp [Z, Nat.card_zpowers, hxOrder]
    obtain ⟨Q, hZQ⟩ := hZp.exists_le_sylow
    have hQP : Q = P := Subsingleton.elim Q P
    have hxP : xN ∈ (P : Subgroup N) := by
      rw [← hQP]
      exact hZQ (Subgroup.mem_zpowers xN)
    have hxHN : xN ∈ HN := by
      simpa [P, IsPGroup.toSylow_coe] using hxP
    exact hxHN
  have hKleH : h.K ≤ h.H := by
    rw [h.H_eq_join]
    exact le_sup_left
  have htH : h.t ∈ h.H := hKleH h.t_mem_K
  refine ⟨hNne, ⟨h.t, hHleN htH, h.t_involution⟩, ?_⟩
  intro g hgN x hxN hxright hxI
  have hxIroot : IsInvolution x := ⟨hxI.1, hxI.2⟩
  have hxH : x ∈ h.H := hInvMemH hxN hxIroot
  rw [rightConjugate, Subgroup.conjBy, Subgroup.mem_map] at hxright
  rcases hxright with ⟨y, hyN, hxy⟩
  have hgy : g * x * g⁻¹ = y := by
    rw [← hxy]
    change g * (g⁻¹ * y * (g⁻¹)⁻¹) * g⁻¹ = y
    group
  have hyI : IsInvolution y := by
    have hyIconj : BenderSuzuki.PFAppendixIII.IsInvolution y := by
      have hyIconj' :=
        BenderSuzuki.PFAppendixIII.isInvolution_rightConjugateElem
          (g := g⁻¹) hxI
      simpa [BenderSuzuki.PFAppendixIII.rightConjugateElem, hgy] using
        hyIconj'
    exact ⟨hyIconj.1, hyIconj.2⟩
  have hyH : y ∈ h.H := hInvMemH hyN hyI
  apply hgN
  rw [Subgroup.mem_normalizer_iff]
  intro z
  constructor
  · intro hzH
    have hzC : z ∈ Subgroup.centralizer ({x} : Set G) := by
      rw [h.centralizer_eq_H_of_mem_H_isInvolution_of_card_K_eq_two
        hk hxH hxIroot]
      exact hzH
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hzC
    rw [← h.centralizer_eq_H_of_mem_H_isInvolution_of_card_K_eq_two
      hk hyH hyI, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    rw [← hgy]
    calc
      (g * z * g⁻¹) * (g * x * g⁻¹) =
          g * (z * x) * g⁻¹ := by group
      _ = g * (x * z) * g⁻¹ := by rw [hzC]
      _ = (g * x * g⁻¹) * (g * z * g⁻¹) := by group
  · intro hgzH
    have hgzC : g * z * g⁻¹ ∈
        Subgroup.centralizer ({y} : Set G) := by
      rw [h.centralizer_eq_H_of_mem_H_isInvolution_of_card_K_eq_two
        hk hyH hyI]
      exact hgzH
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hgzC
    have hzcomm : z * x = x * z := by
      have hc := congrArg (fun q : G ↦ g⁻¹ * q * g) hgzC
      rw [← hgy] at hc
      simpa [mul_assoc] using hc
    rw [← h.centralizer_eq_H_of_mem_H_isInvolution_of_card_K_eq_two
      hk hxH hxIroot]
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hzcomm

end CFSG.GorensteinWalter
