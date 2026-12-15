/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallCardTwoNormalizerCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.AlternatingFourThreeSubgroupNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoIntersection
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoOutsideInvolutions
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
# The core of the normalizer in the order-two branch

In the proper `|K| = 2` branch, the normalizer `N=N_G(H)` is core-free.  An
outside involution `u` confines the normal core to the order-three subgroup
`N ∩ N^u`.  If the core were nontrivial, this intersection would be normal
in the ambient group, contradicting its being self-normalizing inside
`N ≃ A₄`.
-/

open scoped Pointwise
open BenderSuzuki.PFchapter1section1

namespace CFSG.GorensteinWalter

universe u

/-- In the proper `|K| = 2` branch, `N_G(H)` has trivial normal core. -/
public theorem
    BrauerSuzukiWallHypotheses.normalCore_normalizer_eq_bot_of_card_K_eq_two
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (hk : Nat.card h.K = 2)
    (hNne : Subgroup.normalizer (h.H : Set G) ≠ ⊤) :
    (Subgroup.normalizer (h.H : Set G)).normalCore = ⊥ := by
  classical
  let N : Subgroup G := Subgroup.normalizer (h.H : Set G)
  let C : Subgroup G := N.normalCore
  have hOutCard : Nat.card {v : G // IsInvolution v ∧ v ∉ N} = 12 := by
    simpa [N] using
      h.outside_involutions_card_eq_twelve_of_card_K_eq_two hk hNne
  have hOutNonempty : Nonempty {v : G // IsInvolution v ∧ v ∉ N} :=
    Finite.card_pos_iff.mp (by rw [hOutCard]; norm_num)
  let u : {v : G // IsInvolution v ∧ v ∉ N} := hOutNonempty.some
  have huI : IsInvolution (u : G) := u.property.1
  have huN : (u : G) ∉ N := u.property.2
  let T : Subgroup G := N ⊓ rightConjugate N (u : G)
  obtain ⟨hTcard0, _huNorm, _huInv⟩ :=
    h.normalizer_inf_rightConjugate_card_eq_three_and_inverted_of_card_K_eq_two
      hk huI (by simpa [N] using huN)
  have hTcard : Nat.card T = 3 := by
    simpa [T, N] using hTcard0
  have hCleT : C ≤ T := by
    intro x hxC
    refine ⟨Subgroup.normalCore_le N hxC, ?_⟩
    change x ∈ N.map (MulAut.conj (u : G)⁻¹).toMonoidHom
    rw [Subgroup.mem_map]
    refine ⟨(u : G) * x * (u : G)⁻¹, hxC (u : G), ?_⟩
    simp [mul_assoc]
  have hCdiv : Nat.card C ∣ 3 := by
    rw [← hTcard]
    exact Subgroup.card_dvd_of_le hCleT
  rcases (Nat.dvd_prime Nat.prime_three).mp hCdiv with hCone | hCthree
  · exact (Subgroup.eq_bot_iff_card C).2 hCone
  · exfalso
    have hCT : C = T :=
      Subgroup.eq_of_le_of_card_ge hCleT (by rw [hCthree, hTcard])
    have hTnormal : T.Normal := by
      rw [← hCT]
      exact Subgroup.normalCore_normal N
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
    have hTnormTop : Subgroup.normalizer (T : Set G) = ⊤ :=
      Subgroup.normalizer_eq_top_iff.mpr hTnormal
    have hNleT : N ≤ T := by
      intro x hxN
      let xN : N := ⟨x, hxN⟩
      have hxNorm : x ∈ Subgroup.normalizer (T : Set G) := by
        rw [hTnormTop]
        trivial
      have hxSub : xN ∈ (Subgroup.normalizer (T : Set G)).subgroupOf N :=
        hxNorm
      rw [Subgroup.subgroupOf_normalizer_eq hTleN, hTNnorm] at hxSub
      exact hxSub
    have hTN : T = N := le_antisymm hTleN hNleT
    have hNcard : Nat.card N = 12 := by
      calc
        Nat.card N = Nat.card (alternatingGroup (Fin 4)) :=
          Nat.card_congr hNiso.some.toEquiv
        _ = 12 := alternatingGroup.card_of_card_eq_four (by simp)
    rw [hTN, hNcard] at hTcard
    omega

end CFSG.GorensteinWalter
