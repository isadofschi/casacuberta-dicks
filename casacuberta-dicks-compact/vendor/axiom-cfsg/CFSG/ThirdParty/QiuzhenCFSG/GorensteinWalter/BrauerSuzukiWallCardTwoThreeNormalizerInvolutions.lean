/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallCardTwoThreeNormalizerInvolutions.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingIntersections
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.AlternatingFourThreeSubgroupNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoIntersection
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoStrongEmbedding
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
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
# Involutions normalizing the order-three intersection

For `T = N_G(H) ∩ N_G(H)^u`, right multiplication by the chosen outside
involution `u` identifies `T` with the involutions of `N_G(T)`.  Thus exactly
three involutions normalize `T`.
-/

open scoped Pointwise
open BenderSuzuki.PFchapter1section1
open BenderSuzuki.PFAppendixIII

namespace CFSG.GorensteinWalter

universe u

/-- In the `|K| = 2` branch, exactly three involutions normalize the
order-three intersection attached to an outside involution. -/
public theorem
    BrauerSuzukiWallHypotheses.involutions_normalizing_inf_rightConjugate_card_eq_three_of_card_K_eq_two
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (hk : Nat.card h.K = 2) {u : G}
    (huI : IsInvolution u)
    (huN : u ∉ Subgroup.normalizer (h.H : Set G)) :
    let N : Subgroup G := Subgroup.normalizer (h.H : Set G)
    let T : Subgroup G := N ⊓ rightConjugate N u
    Nat.card {v : G // IsInvolution v ∧
      v ∈ Subgroup.normalizer (T : Set G)} = 3 := by
  classical
  let N : Subgroup G := Subgroup.normalizer (h.H : Set G)
  let T : Subgroup G := N ⊓ rightConjugate N u
  let InvNorm := {v : G // IsInvolution v ∧
    v ∈ Subgroup.normalizer (T : Set G)}
  obtain ⟨hTcard, huNorm, huInv⟩ :=
    h.normalizer_inf_rightConjugate_card_eq_three_and_inverted_of_card_K_eq_two
      hk huI huN
  have hNne : N ≠ ⊤ := by
    intro htop
    apply huN
    change u ∈ N
    rw [htop]
    trivial
  have hstrong : BenderSuzuki.IsStronglyEmbedded N :=
    h.normalizer_H_isStronglyEmbedded_of_card_K_eq_two hk hNne
  have hTleN : T ≤ N := inf_le_left
  let TN : Subgroup N := T.subgroupOf N
  have hTNcard : Nat.card TN = 3 := by
    calc
      Nat.card TN = Nat.card T :=
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hTleN).toEquiv
      _ = 3 := hTcard
  have hNiso : Nonempty (N ≃* alternatingGroup (Fin 4)) :=
    h.normalizer_mulEquiv_alternatingGroup_four_of_card_K_eq_two hk
  have hTNnorm : Subgroup.normalizer (TN : Set N) = TN :=
    normalizer_eq_self_of_card_eq_three_of_mulEquiv_alternatingGroup_four
      TN hTNcard hNiso
  have hCent : Subgroup.centralizer (T : Set G) = T :=
    h.centralizer_inf_rightConjugate_eq_of_card_K_eq_two hk huI huN
  have huu : u * u = 1 := by
    simpa [pow_two] using huI.2
  have huInvSelf : u⁻¹ = u := inv_eq_of_mul_eq_one_right huu
  have hxuI : ∀ x : T, IsInvolution ((x : G) * u) := by
    intro x
    constructor
    · intro hxu
      apply huN
      have huEq : u = (x : G)⁻¹ := eq_inv_of_mul_eq_one_right hxu
      rw [huEq]
      exact hTleN (T.inv_mem x.property)
    · rw [pow_two]
      calc
        ((x : G) * u) * ((x : G) * u) =
            (x : G) * (u * (x : G) * u⁻¹) := by
          rw [huInvSelf]
          group
        _ = (x : G) * (x : G)⁻¹ := by rw [huInv (x : G) x.property]
        _ = 1 := by simp
  have hxuNorm : ∀ x : T,
      (x : G) * u ∈ Subgroup.normalizer (T : Set G) := by
    intro x
    exact (Subgroup.normalizer (T : Set G)).mul_mem
      (Subgroup.le_normalizer x.property) huNorm
  let toFun : T → InvNorm := fun x ↦
    ⟨(x : G) * u, hxuI x, hxuNorm x⟩
  have htoFunInjective : Function.Injective toFun := by
    intro x y hxy
    apply Subtype.ext
    have hxy' := congrArg Subtype.val hxy
    change (x : G) * u = (y : G) * u at hxy'
    exact mul_right_cancel hxy'
  have htoFunSurjective : Function.Surjective toFun := by
    intro v
    have hvI : IsInvolution (v : G) := v.property.1
    have hvNorm : (v : G) ∈ Subgroup.normalizer (T : Set G) := v.property.2
    have hvN : (v : G) ∉ N := by
      intro hvN
      let vN : N := ⟨(v : G), hvN⟩
      have hvSub : vN ∈ (Subgroup.normalizer (T : Set G)).subgroupOf N :=
        hvNorm
      rw [Subgroup.subgroupOf_normalizer_eq hTleN] at hvSub
      have hvTN : vN ∈ TN := by
        rw [← hTNnorm]
        exact hvSub
      have hvT : (v : G) ∈ T := hvTN
      exact hstrong.inf_rightConjugate_involutionFree huN hvT
        ⟨hvI.1, hvI.2⟩
    let Tv : Subgroup G := N ⊓ rightConjugate N (v : G)
    obtain ⟨hTvcard0, _hvNormTv, hvInvTv0⟩ :=
      h.normalizer_inf_rightConjugate_card_eq_three_and_inverted_of_card_K_eq_two
        hk hvI (by simpa [N] using hvN)
    have hTvcard : Nat.card Tv = 3 := by
      simpa [Tv, N] using hTvcard0
    have hvInvTv :
        ∀ x : G, x ∈ Tv → (v : G) * x * (v : G)⁻¹ = x⁻¹ := by
      simpa [Tv, N] using hvInvTv0
    have hTleTv : T ≤ Tv := by
      intro x hxT
      refine ⟨hxT.1, ?_⟩
      have hconjT : (v : G) * x * (v : G)⁻¹ ∈ T :=
        (Subgroup.mem_normalizer_iff.mp hvNorm x).mp hxT
      have hmem :=
        BenderSuzuki.rightConjugateElem_mem_rightConjugate
          (M := N) (g := (v : G)) (hTleN hconjT)
      simpa [rightConjugateElem, mul_assoc] using hmem
    have hTvEq : Tv = T :=
      (Subgroup.eq_of_le_of_card_ge hTleTv (by
        rw [hTvcard, hTcard])).symm
    have hvInvT :
        ∀ x : G, x ∈ T → (v : G) * x * (v : G)⁻¹ = x⁻¹ := by
      intro x hxT
      exact hvInvTv x (by rw [hTvEq]; exact hxT)
    have hvuC : (v : G) * u ∈ Subgroup.centralizer (T : Set G) := by
      rw [Subgroup.mem_centralizer_iff]
      intro x hxT
      have hvInvInv : (v : G) * x⁻¹ * (v : G)⁻¹ = x := by
        have hc := congrArg Inv.inv (hvInvT x hxT)
        simpa [mul_inv_rev, mul_assoc] using hc
      have hfix :
          ((v : G) * u) * x * ((v : G) * u)⁻¹ = x := by
        calc
          ((v : G) * u) * x * ((v : G) * u)⁻¹ =
              (v : G) * (u * x * u⁻¹) * (v : G)⁻¹ := by group
          _ = (v : G) * x⁻¹ * (v : G)⁻¹ := by
            rw [huInv x hxT]
          _ = x := hvInvInv
      have hmul := congrArg (fun z : G ↦ z * ((v : G) * u)) hfix
      have hvux : ((v : G) * u) * x = x * ((v : G) * u) := by
        simpa [mul_assoc] using hmul
      exact hvux.symm
    have hvuT : (v : G) * u ∈ T := by
      exact hCent.le hvuC
    let xT : T := ⟨(v : G) * u, hvuT⟩
    refine ⟨xT, ?_⟩
    apply Subtype.ext
    change ((v : G) * u) * u = (v : G)
    rw [mul_assoc, huu, mul_one]
  have hcard :=
    Nat.card_congr (Equiv.ofBijective toFun
      ⟨htoFunInjective, htoFunSurjective⟩)
  change Nat.card InvNorm = 3
  calc
    Nat.card InvNorm = Nat.card T := hcard.symm
    _ = 3 := hTcard

end CFSG.GorensteinWalter
