/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallCardTwoOrder.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingConjugacy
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoKleinFour
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardTwoNormalizerInvolution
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
# The order-sixty endpoint in the order-two branch

When `N_G(H)` is proper, it contains the three nonidentity elements of the
Klein four subgroup `H` as its involutions, while twelve involutions lie
outside it.  Thus the global involution conjugacy class has cardinality
fifteen.  Since its centralizer is `H` of order four, the group has order
sixty.
-/

namespace CFSG.GorensteinWalter

universe u

/-- In the proper `|K| = 2` branch, the ambient group has order sixty. -/
public theorem
    BrauerSuzukiWallHypotheses.card_eq_sixty_of_card_K_eq_two_of_normalizer_ne_top
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (hk : Nat.card h.K = 2)
    (hNne : Subgroup.normalizer (h.H : Set G) ≠ ⊤) :
    Nat.card G = 60 := by
  classical
  let N : Subgroup G := Subgroup.normalizer (h.H : Set G)
  let AllInv := {v : G // IsInvolution v}
  let InN := {v : G // IsInvolution v ∧ v ∈ N}
  let OutInv := {v : G // IsInvolution v ∧ v ∉ N}
  let PunctH := {x : h.H // x ≠ 1}
  have hHleN : h.H ≤ N := Subgroup.le_normalizer
  let : IsKleinFour h.H := h.isKleinFour_H_of_card_K_eq_two hk
  have hHcard : Nat.card h.H = 4 :=
    (h.isKleinFour_H_of_card_K_eq_two hk).card_four
  let eIn : InN ≃ PunctH := by
    let toFun : InN → PunctH := fun v =>
      ⟨⟨(v : G),
        h.involution_mem_H_of_mem_normalizer_of_card_K_eq_two
          hk v.property.2 v.property.1⟩,
        by
          intro hvOne
          apply v.property.1.1
          exact congrArg Subtype.val hvOne⟩
    let invFun : PunctH → InN := fun x =>
      ⟨(x.1 : G),
        ⟨by
          constructor
          · intro hxOne
            apply x.property
            apply Subtype.ext
            exact hxOne
          · have hxSqH := IsKleinFour.mul_self x.1
            simpa [pow_two] using congrArg Subtype.val hxSqH,
          hHleN x.1.property⟩⟩
    exact
      { toFun := toFun
        invFun := invFun
        left_inv := by
          intro v
          apply Subtype.ext
          rfl
        right_inv := by
          intro x
          apply Subtype.ext
          rfl }
  have hPunctCard : Nat.card PunctH = 3 := by
    have hpunct : Nat.card PunctH = Nat.card h.H - 1 := by
      let : Fintype h.H := Fintype.ofFinite h.H
      let : Fintype PunctH := Fintype.ofFinite PunctH
      rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
      simp [PunctH]
    rw [hpunct, hHcard]
  have hInNCard : Nat.card InN = 3 := by
    calc
      Nat.card InN = Nat.card PunctH := Nat.card_congr eIn
      _ = 3 := hPunctCard
  have hOutCard : Nat.card OutInv = 12 := by
    simpa [OutInv, N] using
      h.outside_involutions_card_eq_twelve_of_card_K_eq_two hk hNne
  let eSplit : AllInv ≃ InN ⊕ OutInv := by
    let toFun : AllInv → InN ⊕ OutInv := fun v =>
      if hvN : (v : G) ∈ N then
        Sum.inl ⟨(v : G), v.property, hvN⟩
      else
        Sum.inr ⟨(v : G), v.property, hvN⟩
    let invFun : InN ⊕ OutInv → AllInv
      | Sum.inl v => ⟨(v : G), v.property.1⟩
      | Sum.inr v => ⟨(v : G), v.property.1⟩
    exact
      { toFun := toFun
        invFun := invFun
        left_inv := by
          intro v
          by_cases hvN : (v : G) ∈ N
          · simp [toFun, invFun, hvN]
          · simp [toFun, invFun, hvN]
        right_inv := by
          intro v
          cases v with
          | inl v =>
              dsimp [toFun, invFun]
              rw [dite_eq_left v.property.2]
          | inr v =>
              dsimp [toFun, invFun]
              rw [dite_eq_right v.property.2] }
  have hAllCard : Nat.card AllInv = 15 := by
    calc
      Nat.card AllInv = Nat.card (InN ⊕ OutInv) := Nat.card_congr eSplit
      _ = Nat.card InN + Nat.card OutInv := Nat.card_sum
      _ = 15 := by rw [hInNCard, hOutCard]
  have hAllSet :
      ({x : G | IsInvolution x} : Set G) =
        MulAction.orbit (ConjAct G) h.t := by
    ext x
    constructor
    · intro hx
      rw [ConjAct.mem_orbit_conjAct, isConj_iff]
      rcases h.involutions_conjugate x hx with ⟨g, hg⟩
      exact ⟨g, hg⟩
    · intro hx
      rw [ConjAct.mem_orbit_conjAct, isConj_iff] at hx
      rcases hx with ⟨g, hg⟩
      constructor
      · intro hone
        apply h.t_involution.1
        rw [← hg]
        simp [hone]
      · calc
          x ^ 2 = g⁻¹ * (h.t ^ 2) * g := by
            have hc := congrArg (fun z : G => g⁻¹ * z * g) hg
            have hx' : x = g⁻¹ * h.t * g := by
              simpa [mul_assoc] using hc
            rw [hx', pow_two, pow_two]
            group
          _ = 1 := by rw [h.t_involution.2]; simp
  let : Fintype G := Fintype.ofFinite G
  have horbit := MulAction.card_orbit_mul_card_stabilizer_eq_card_group
    (ConjAct G) h.t
  have horbit' :
      Nat.card ↑(MulAction.orbit (ConjAct G) h.t) *
          Nat.card (MulAction.stabilizer (ConjAct G) h.t) = Nat.card G := by
    simpa only [Nat.card_eq_fintype_card, ConjAct.card] using horbit
  have hstab : Nat.card (MulAction.stabilizer (ConjAct G) h.t) =
      Nat.card h.H := by
    rw [← Subgroup.nat_card_centralizer_nat_card_stabilizer h.t,
      ← h.H_eq_centralizer]
  have hmul : Nat.card AllInv * Nat.card h.H = Nat.card G := by
    change Nat.card ↑({x : G | IsInvolution x} : Set G) *
      Nat.card h.H = Nat.card G
    rw [hAllSet, ← hstab]
    exact horbit'
  rw [hAllCard, hHcard] at hmul
  omega

end CFSG.GorensteinWalter
