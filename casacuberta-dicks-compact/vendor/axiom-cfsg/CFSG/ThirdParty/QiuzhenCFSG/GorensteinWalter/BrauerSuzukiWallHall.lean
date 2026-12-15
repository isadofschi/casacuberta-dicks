/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallHall.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_13
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# The involution centralizer is a Hall subgroup

This expands the sentence “Clearly, `H` is a Hall subgroup of `G`” in
`refs/bender-bsw.tex`.  For an odd prime, a Sylow subgroup of `H` lies in
`K`; relative TI then confines its normalizer to `H`, so it cannot grow in an
ambient Sylow subgroup.  At the prime two, a central involution of an ambient
Sylow subgroup can be conjugated to `t`, conjugating that whole Sylow subgroup
into `C_G(t) = H`.
-/

namespace CFSG.GorensteinWalter

universe u

open scoped Pointwise

/-- In the Brauer--Suzuki--Wall configuration, the involution centralizer
`H = C_G(t)` is a Hall subgroup of `G`. -/
public theorem BrauerSuzukiWallHypotheses.hall_H
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G) :
    Nat.Coprime (Nat.card h.H) h.H.index := by
  classical
  by_contra hcop
  rcases Nat.Prime.not_coprime_iff_dvd.mp hcop with
    ⟨p, hp, hpH, hpIndex⟩
  let : Fact (Nat.Prime p) := ⟨hp⟩
  by_cases hp2 : p = 2
  · subst p
    let T : Subgroup G := Subgroup.zpowers h.t
    have htOrder : orderOf h.t = 2 :=
      orderOf_eq_prime h.t_involution.2 h.t_involution.1
    have hTp : IsPGroup 2 T := by
      apply IsPGroup.of_card (n := 1)
      simp [T, Nat.card_zpowers, htOrder]
    obtain ⟨Q, hTQ⟩ := IsPGroup.exists_le_sylow hTp
    have htQ : h.t ∈ (Q : Subgroup G) :=
      hTQ (Subgroup.mem_zpowers h.t)
    let : Fact (IsPGroup 2 Q) := ⟨Q.isPGroup⟩
    have : Nontrivial Q := by
      refine ⟨⟨⟨h.t, htQ⟩, 1, ?_⟩⟩
      intro heq
      exact h.t_involution.1 (congrArg Subtype.val heq)
    obtain ⟨z, _hzTop, hzCenter, hzNe, hzSq⟩ :=
      exists_nontrivial_mem_center_of_normal_p_subgroup
        (G := Q) (p := 2) (⊤ : Subgroup Q) top_ne_bot
    have hzI : IsInvolution (z : G) := by
      constructor
      · intro hzOne
        apply hzNe
        apply Subtype.ext
        exact hzOne
      · exact congrArg Subtype.val hzSq
    obtain ⟨g, hgz⟩ := h.involutions_conjugate (z : G) hzI
    let S : Sylow 2 G := g • Q
    have hSleH : (S : Subgroup G) ≤ h.H := by
      intro x hxS
      change x ∈ ((g • Q : Sylow 2 G) : Subgroup G) at hxS
      rw [Sylow.coe_subgroup_smul] at hxS
      rcases Set.mem_smul_set.mp hxS with ⟨q, hqQ, rfl⟩
      rw [h.H_eq_centralizer, Subgroup.mem_centralizer_iff]
      intro y hy
      have hyt : y = h.t := by simpa using hy
      rw [hyt, ← hgz]
      have hcommQ := (Subgroup.mem_center_iff.mp hzCenter) ⟨q, hqQ⟩
      have hcommG : q * (z : G) = (z : G) * q :=
        congrArg Subtype.val hcommQ
      calc
        (g * (z : G) * g⁻¹) * (g * q * g⁻¹) =
            g * ((z : G) * q) * g⁻¹ := by group
        _ = g * (q * (z : G)) * g⁻¹ := by rw [hcommG]
        _ = (g * q * g⁻¹) * (g * (z : G) * g⁻¹) := by group
    have hindexProduct := Subgroup.relIndex_mul_index hSleH
    apply S.not_dvd_index
    rw [← hindexProduct]
    exact dvd_mul_of_dvd_right hpIndex _
  · have hsNorm : h.s ∈ Subgroup.normalizer (h.K : Set G) := by
      rw [Subgroup.mem_normalizer_iff]
      intro x
      constructor
      · intro hx
        rw [h.s_inverts_K x hx]
        exact h.K.inv_mem hx
      · intro hsx
        have hss : h.s * h.s = 1 := by
          simpa [pow_two] using h.s_involution.2
        have hsinv : h.s⁻¹ = h.s := inv_eq_of_mul_eq_one_right hss
        have hinv := h.s_inverts_K (h.s * x * h.s⁻¹) hsx
        have hdouble : h.s * (h.s * x * h.s⁻¹) * h.s⁻¹ = x := by
          rw [hsinv]
          calc
            h.s * (h.s * x * h.s) * h.s =
                (h.s * h.s) * x * (h.s * h.s) := by group
            _ = x := by rw [hss]; simp
        rw [hdouble.symm.trans hinv]
        exact h.K.inv_mem hsx
    have hOutsideInv :
        ∀ {y : G}, y ∈ h.H → y ∉ h.K → IsInvolution y := by
      intro y hyH hyK
      let Z : Subgroup G := Subgroup.zpowers h.s
      have hZNorm : Z ≤ Subgroup.normalizer (h.K : Set G) :=
        Subgroup.zpowers_le.mpr hsNorm
      have hsOrder : orderOf h.s = 2 :=
        orderOf_eq_prime h.s_involution.2 h.s_involution.1
      have hZcard : Nat.card Z = 2 := by
        simp [Z, Nat.card_zpowers, hsOrder]
      have hsZ : h.s ∈ Z := Subgroup.mem_zpowers h.s
      have hsZne : (⟨h.s, hsZ⟩ : Z) ≠ 1 := by
        intro hs1
        exact h.s_involution.1 (congrArg Subtype.val hs1)
      have hZeq : ∀ z : Z, z = 1 ∨ z = ⟨h.s, hsZ⟩ := by
        intro z
        by_cases hz : z = 1
        · exact Or.inl hz
        · rcases (Nat.card_eq_two_iff' (1 : Z)).mp hZcard with
            ⟨z0, _hz0ne, hz0uniq⟩
          exact Or.inr
            ((hz0uniq z hz).trans
              (hz0uniq ⟨h.s, hsZ⟩ hsZne).symm)
      have hyprod : y ∈ (h.K : Set G) * (Z : Set G) := by
        rw [← Subgroup.coe_mul_of_right_le_normalizer_left h.K Z hZNorm]
        rw [← h.H_eq_join]
        exact hyH
      rcases hyprod with ⟨k, hk, z, hz, hkz⟩
      have hys : ∃ k : G, k ∈ h.K ∧ y = k * h.s := by
        rcases hZeq ⟨z, hz⟩ with hz1 | hzs
        · exfalso
          apply hyK
          have hz1G : z = 1 := congrArg Subtype.val hz1
          have hyk : y = k := by simpa [hz1G] using hkz.symm
          simpa [hyk] using hk
        · have hzsG : z = h.s := congrArg Subtype.val hzs
          exact ⟨k, hk, by simpa [hzsG] using hkz.symm⟩
      rcases hys with ⟨k, hk, rfl⟩
      have hsk := h.s_inverts_K k hk
      have hss : h.s * h.s = 1 := by
        simpa [pow_two] using h.s_involution.2
      constructor
      · intro hks
        apply h.s_not_mem_K
        have hsEq : h.s = k⁻¹ := eq_inv_of_mul_eq_one_right hks
        rw [hsEq]
        exact h.K.inv_mem hk
      · rw [pow_two]
        calc
          (k * h.s) * (k * h.s) =
              k * (h.s * k * h.s⁻¹) * (h.s * h.s) := by group
          _ = 1 := by rw [hsk, hss]; simp
    let P : Sylow p h.H := default
    let PG : Subgroup G := (P : Subgroup h.H).map h.H.subtype
    have hPGp : IsPGroup p PG := P.isPGroup.map h.H.subtype
    have hpPGIndex : p ∣ PG.index := by
      dsimp [PG]
      rw [Subgroup.index_map_subtype]
      exact dvd_mul_of_dvd_right hpIndex _
    obtain ⟨Q, hPGQ⟩ := IsPGroup.exists_le_sylow hPGp
    have hPGneQ : PG ≠ (Q : Subgroup G) := by
      intro hEq
      apply Q.not_dvd_index
      rwa [← hEq]
    have hPGltQ : PG < (Q : Subgroup G) :=
      lt_of_le_of_ne hPGQ hPGneQ
    have hPGleK : PG ≤ h.K := by
      intro x hxPG
      rcases Subgroup.mem_map.mp hxPG with ⟨xH, hxP, rfl⟩
      by_contra hxK
      have hxI : IsInvolution (xH : G) :=
        hOutsideInv xH.property hxK
      let xP : P := ⟨xH, hxP⟩
      have hxPne : xP ≠ 1 := by
        intro hxOne
        apply hxI.1
        exact congrArg (fun z : P => ((z : h.H) : G)) hxOne
      let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      have hxPord : orderOf xP = 2 := by
        apply orderOf_eq_prime
        · apply Subtype.ext
          apply Subtype.ext
          exact hxI.2
        · exact hxPne
      have hpdvd2 : p ∣ 2 := by
        have hpdvd := P.isPGroup.dvd_orderOf hxPne
        rwa [hxPord] at hpdvd
      exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp hpdvd2)
    have hPneBot : (P : Subgroup h.H) ≠ ⊥ := by
      intro hPbot
      apply P.not_dvd_index
      simpa [hPbot, Subgroup.index_bot] using hpH
    obtain ⟨a, haNe⟩ :=
      Subgroup.ne_bot_iff_exists_ne_one.mp hPneBot
    have haPG : ((a : h.H) : G) ∈ PG :=
      Subgroup.mem_map_of_mem h.H.subtype a.property
    have hNormPG : Subgroup.normalizer (PG : Set G) ≤ h.H := by
      intro x hxNorm
      by_contra hxH
      have haK : ((a : h.H) : G) ∈ h.K := hPGleK haPG
      have hconjPG : x * ((a : h.H) : G) * x⁻¹ ∈ PG :=
        (Subgroup.mem_normalizer_iff.mp hxNorm ((a : h.H) : G)).1 haPG
      have hconjK : x * ((a : h.H) : G) * x⁻¹ ∈ h.K :=
        hPGleK hconjPG
      have hconjConj :
          x * ((a : h.H) : G) * x⁻¹ ∈ h.K.conjBy x := by
        rw [Subgroup.conjBy, Subgroup.mem_map]
        exact ⟨((a : h.H) : G), haK, rfl⟩
      have hconjOne : x * ((a : h.H) : G) * x⁻¹ = 1 :=
        Subgroup.disjoint_def.mp (h.conjugate_disjoint x hxH)
          hconjK hconjConj
      apply haNe
      apply Subtype.ext
      apply Subtype.ext
      have hback := congrArg (fun z : G => x⁻¹ * z * x) hconjOne
      simpa [mul_assoc] using hback
    obtain ⟨Y, hPGY, _hYQ, hYNorm, hYp⟩ :=
      section10_exists_pSubgroup_gt_le_normalizer_of_lt_pgroup
        Q.isPGroup hPGltQ
    have hYH : Y ≤ h.H := hYNorm.trans hNormPG
    let YH : Subgroup h.H := Y.subgroupOf h.H
    have hYHp : IsPGroup p YH :=
      hYp.of_equiv (Subgroup.subgroupOfEquivOfLe hYH).symm
    have hPYH : (P : Subgroup h.H) ≤ YH := by
      intro x hxP
      change (x : G) ∈ Y
      exact hPGY.le (Subgroup.mem_map_of_mem h.H.subtype hxP)
    have hYHeqP : YH = (P : Subgroup h.H) :=
      (P.maximal_isPGroup.eq_of_le hYHp hPYH).symm
    apply hPGY.not_ge
    intro y hyY
    have hyH : y ∈ h.H := hYH hyY
    let yH : h.H := ⟨y, hyH⟩
    have hyYH : yH ∈ YH := by exact hyY
    have hyP : yH ∈ (P : Subgroup h.H) := by
      rw [← hYHeqP]
      exact hyYH
    exact Subgroup.mem_map_of_mem h.H.subtype hyP

end CFSG.GorensteinWalter
