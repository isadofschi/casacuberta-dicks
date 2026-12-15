/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallCardTwoCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingCentralizerCosets
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingIntersections
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoCosetNormalizer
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
# The order-three centralizer in the order-two branch

Let `T = N_G(H) ∩ N_G(H)^u` for an involution `u` outside `N_G(H)`.  The
order-three subgroup `T` is self-normalizing inside `N_G(H)`.  A hypothetical
element of `C_G(T)` outside the normalizer would give a `T`-invariant right
coset of `H`; the unique involution in that coset would both centralize and
invert `T`, a contradiction.  Hence `C_G(T) = T`.
-/

open scoped Pointwise
open BenderSuzuki.PFchapter1section1
open BenderSuzuki.PFAppendixIII

namespace CFSG.GorensteinWalter

universe u

/-- In the `|K| = 2` branch, the order-three intersection attached to an
outside involution is self-centralizing in the ambient group. -/
public theorem
    BrauerSuzukiWallHypotheses.centralizer_inf_rightConjugate_eq_of_card_K_eq_two
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (hk : Nat.card h.K = 2) {u : G}
    (huI : IsInvolution u)
    (huN : u ∉ Subgroup.normalizer (h.H : Set G)) :
    let N : Subgroup G := Subgroup.normalizer (h.H : Set G)
    let T : Subgroup G := N ⊓ rightConjugate N u
    Subgroup.centralizer (T : Set G) = T := by
  classical
  let N : Subgroup G := Subgroup.normalizer (h.H : Set G)
  let T : Subgroup G := N ⊓ rightConjugate N u
  obtain ⟨hTcard, _huNorm, _huInv⟩ :=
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
  have hHleN : h.H ≤ N := Subgroup.le_normalizer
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
  have hcentralizer_inside_N :
      ∀ {c : G}, c ∈ Subgroup.centralizer (T : Set G) → c ∈ N → c ∈ T := by
    intro c hcC hcN
    have hcNorm : c ∈ Subgroup.normalizer (T : Set G) :=
      Subgroup.centralizer_le_normalizer (T : Set G) hcC
    let cN : N := ⟨c, hcN⟩
    have hcSub : cN ∈ (Subgroup.normalizer (T : Set G)).subgroupOf N :=
      hcNorm
    rw [Subgroup.subgroupOf_normalizer_eq hTleN] at hcSub
    have hcTN : cN ∈ TN := by
      rw [← hTNnorm]
      exact hcSub
    exact hcTN
  let : IsMulCommutative T :=
    (isCyclic_of_prime_card hTcard).isMulCommutative
  apply le_antisymm
  · intro c hcC
    by_cases hcN : c ∈ N
    · exact hcentralizer_inside_N hcC hcN
    · exfalso
      have htH : h.t ∈ h.H := by
        rw [h.H_eq_join]
        exact (show h.K ≤ h.K ⊔ Subgroup.zpowers h.s from le_sup_left)
          h.t_mem_K
      have htN : h.t ∈ N := hHleN htH
      have htIBS : BenderSuzuki.PFAppendixIII.IsInvolution h.t :=
        ⟨h.t_involution.1, h.t_involution.2⟩
      obtain ⟨v, hv, hvUnique⟩ :=
        hstrong.existsUnique_involution_in_centralizer_rightCoset
          htN htIBS hcN
      have hvCosetH : v * c⁻¹ ∈ h.H := by
        rw [h.H_eq_centralizer]
        exact hv.1
      have hvN : v ∉ N := by
        intro hvN
        apply hcN
        have hvcN : v * c⁻¹ ∈ N := hHleN hvCosetH
        have hcEq : c = (v * c⁻¹)⁻¹ * v := by group
        rw [hcEq]
        exact N.mul_mem (N.inv_mem hvcN) hvN
      have hvC : v ∈ Subgroup.centralizer (T : Set G) := by
        rw [Subgroup.mem_centralizer_iff]
        intro x hxT
        have hxc : x * c = c * x :=
          (Subgroup.mem_centralizer_iff.mp hcC) x hxT
        have hxcInv : x * c⁻¹ = c⁻¹ * x :=
          (show Commute x c from hxc).inv_right.eq
        have hxInvN : x⁻¹ ∈ N := N.inv_mem hxT.1
        have hconjH : x⁻¹ * (v * c⁻¹) * x ∈ h.H := by
          have hmem :=
            (Subgroup.mem_normalizer_iff.mp hxInvN (v * c⁻¹)).mp hvCosetH
          simpa using hmem
        have hcosetEq :
            rightConjugateElem v x * c⁻¹ =
              x⁻¹ * (v * c⁻¹) * x := by
          dsimp [rightConjugateElem]
          calc
            (x⁻¹ * v * x) * c⁻¹ =
                x⁻¹ * v * (x * c⁻¹) := by group
            _ = x⁻¹ * v * (c⁻¹ * x) := by rw [hxcInv]
            _ = x⁻¹ * (v * c⁻¹) * x := by group
        have hconjCoset :
            rightConjugateElem v x * c⁻¹ ∈
              Subgroup.centralizer ({h.t} : Set G) := by
          rw [← h.H_eq_centralizer, hcosetEq]
          exact hconjH
        have hconjEq : rightConjugateElem v x = v :=
          hvUnique _ ⟨hconjCoset,
            BenderSuzuki.PFAppendixIII.isInvolution_rightConjugateElem hv.2⟩
        have hmul := congrArg (fun z : G ↦ x * z) hconjEq
        have hvx : v * x = x * v := by
          simpa [rightConjugateElem, mul_assoc] using hmul
        exact hvx.symm
      have hvI : IsInvolution v := ⟨hv.2.1, hv.2.2⟩
      have hvv : v * v = 1 := by
        simpa [pow_two] using hvI.2
      have hvInvSelf : v⁻¹ = v := inv_eq_of_mul_eq_one_right hvv
      let Tv : Subgroup G := N ⊓ rightConjugate N v
      obtain ⟨hTvcard0, _hvNormTv, hvInvTv0⟩ :=
        h.normalizer_inf_rightConjugate_card_eq_three_and_inverted_of_card_K_eq_two
          hk hvI (by simpa [N] using hvN)
      have hTvcard : Nat.card Tv = 3 := by
        simpa [Tv, N] using hTvcard0
      have hvInvTv :
          ∀ x : G, x ∈ Tv → v * x * v⁻¹ = x⁻¹ := by
        simpa [Tv, N] using hvInvTv0
      have hTleTv : T ≤ Tv := by
        intro x hxT
        refine ⟨hxT.1, ?_⟩
        have hmem :=
          BenderSuzuki.rightConjugateElem_mem_rightConjugate
            (M := N) (g := v) hxT.1
        have hxv : x * v = v * x :=
          (Subgroup.mem_centralizer_iff.mp hvC) x hxT
        have hfix : rightConjugateElem x v = x := by
          dsimp [rightConjugateElem]
          calc
            v⁻¹ * x * v = v * x * v := by rw [hvInvSelf]
            _ = (x * v) * v := by rw [← hxv]
            _ = x := by rw [mul_assoc, hvv]; simp
        rw [hfix] at hmem
        exact hmem
      have hTvEq : Tv = T :=
        (Subgroup.eq_of_le_of_card_ge hTleTv (by
          rw [hTvcard, hTcard])).symm
      have haH : c * v ∈ h.H := by
        have hinv := h.H.inv_mem hvCosetH
        simpa [mul_inv_rev, hvInvSelf] using hinv
      have hcNormT : c ∈ Subgroup.normalizer (T : Set G) :=
        Subgroup.centralizer_le_normalizer (T : Set G) hcC
      have hcNormTv : c ∈ Subgroup.normalizer (Tv : Set G) := by
        rw [hTvEq]
        exact hcNormT
      have havNormTv : (c * v) * v ∈ Subgroup.normalizer (Tv : Set G) := by
        simpa [mul_assoc, hvv] using hcNormTv
      have haOne : c * v = 1 :=
        h.eq_one_of_mem_H_mul_involution_mem_normalizer_inf_rightConjugate_of_card_K_eq_two
          hk hvI (by simpa [N] using hvN) haH (by
            simpa [Tv, N] using havNormTv)
      have hcEqv : c = v := by
        have hmul := congrArg (fun z : G ↦ z * v) haOne
        simpa [mul_assoc, hvv] using hmul
      subst c
      have hTne : T ≠ ⊥ := by
        intro hbot
        have hcardOne : Nat.card T = 1 := by simp [hbot]
        rw [hTcard] at hcardOne
        norm_num at hcardOne
      obtain ⟨xT, hxTne⟩ :=
        Subgroup.ne_bot_iff_exists_ne_one.mp hTne
      have hxne : (xT : G) ≠ 1 := by
        intro hx
        apply hxTne
        apply Subtype.ext
        exact hx
      have hxTv : (xT : G) ∈ Tv := by
        rw [hTvEq]
        exact xT.property
      have hvinv : v * (xT : G) * v⁻¹ = (xT : G)⁻¹ :=
        hvInvTv (xT : G) hxTv
      have hvfix : v * (xT : G) * v⁻¹ = (xT : G) := by
        have hxv : (xT : G) * v = v * (xT : G) :=
          (Subgroup.mem_centralizer_iff.mp hvC) (xT : G) xT.property
        calc
          v * (xT : G) * v⁻¹ =
              ((xT : G) * v) * v⁻¹ := by rw [← hxv]
          _ = (xT : G) := by simp
      have hxEqInv : (xT : G) = (xT : G)⁻¹ :=
        hvfix.symm.trans hvinv
      have hxSq : (xT : G) ^ 2 = 1 := by
        rw [pow_two]
        calc
          (xT : G) * (xT : G) = (xT : G)⁻¹ * (xT : G) :=
            congrArg (fun z : G ↦ z * (xT : G)) hxEqInv
          _ = 1 := by simp
      exact hstrong.inf_rightConjugate_involutionFree hvN (by
        simpa [Tv] using hxTv) ⟨hxne, hxSq⟩
  · intro x hxT
    rw [Subgroup.mem_centralizer_iff]
    intro y hyT
    exact congrArg Subtype.val
      ((IsMulCommutative.is_comm (M := T)).comm
        (⟨y, hyT⟩ : T) (⟨x, hxT⟩ : T))

end CFSG.GorensteinWalter
