/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/ASevenNormalExtension.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGroupExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.AutAlternating
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.Support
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
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Disjoint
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
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PrincipalIdealDomain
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
# Normal A₇ extensions with dihedral Sylow 2-subgroups

The automorphism theorem for A₇ leaves only two possible orders for a faithful
extension of a normal A₇: 2520 and 5040. The second possibility is excluded
because S₇ has no dihedral Sylow 2-subgroup.
-/

noncomputable section

open Equiv
open Equiv.Perm
open GroupTheory.AutAlternating

namespace CFSG.GorensteinWalter

universe u

/-- An element of S₇ whose eighth power is one already has fourth power one.
Cycle lengths divide eight, and every nontrivial cycle has length at most
seven, so only lengths two and four can occur. -/
private theorem perm_fin_seven_pow_four_eq_one_of_pow_eight_eq_one
    (p : Equiv.Perm (Fin 7)) (hp : p ^ 8 = 1) :
    p ^ 4 = 1 := by
  apply (orderOf_dvd_iff_pow_eq_one).mp
  rw [← lcm_cycleType, Multiset.lcm_dvd]
  intro n hn
  have hn2 : 2 ≤ n := two_le_of_mem_cycleType hn
  have hn7 : n ≤ 7 := by
    exact (le_card_support_of_mem_cycleType hn).trans
      (by simpa using Finset.card_le_univ p.support)
  have hndvd8 : n ∣ 8 :=
    (dvd_of_mem_cycleType hn).trans (orderOf_dvd_of_pow_eq_one hp)
  have hndvd : n ∣ 2 ^ 3 := by norm_num at hndvd8 ⊢; exact hndvd8
  obtain ⟨k, hk, hnk⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hndvd
  subst n
  have hkcases : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
  rcases hkcases with rfl | rfl | rfl | rfl
  · norm_num at hn2
  · norm_num
  · norm_num
  · norm_num at hn7

/-- The symmetric group on seven letters has no dihedral Sylow 2-subgroup. -/
public theorem not_hasDihedralSylowTwo_perm_fin_seven :
    ¬ HasDihedralSylowTwo (Equiv.Perm (Fin 7)) := by
  intro h
  let S : Sylow 2 (Equiv.Perm (Fin 7)) := Classical.choice Sylow.nonempty
  rcases h S with ⟨m, hm, ⟨e⟩⟩
  have hcardG : Nat.card (Equiv.Perm (Fin 7)) = 5040 := by
    rw [Nat.card_eq_fintype_card, Fintype.card_perm]
    norm_num
  have hfac : (Nat.card (Equiv.Perm (Fin 7))).factorization 2 = 4 := by
    rw [hcardG]
    rw [show 5040 = 2 ^ 4 * 315 by norm_num]
    rw [Nat.factorization_mul (by norm_num) (by norm_num), Nat.factorization_pow]
    simp [Nat.prime_two.factorization_self,
      Nat.factorization_eq_zero_of_not_dvd (by norm_num : ¬ 2 ∣ 315)]
  have hcardS : Nat.card (↥(S : Subgroup (Equiv.Perm (Fin 7)))) = 16 := by
    rw [Sylow.card_eq_multiplicity, hfac]
    norm_num
  have hcardD : Nat.card (DihedralGroup (2 ^ m)) = 16 := by
    rw [← Nat.card_congr e.toEquiv, hcardS]
  rw [DihedralGroup.nat_card] at hcardD
  have hpow : 2 ^ m = 2 ^ 3 := by
    norm_num at hcardD ⊢
    omega
  have hm3 : m = 3 :=
    Nat.pow_right_injective (by norm_num : 2 ≤ 2) hpow
  subst m
  let rD : DihedralGroup (2 ^ 3) := DihedralGroup.r 1
  have hrD : orderOf rD = 8 := by
    change orderOf (DihedralGroup.r 1 : DihedralGroup (2 ^ 3)) = 8
    rw [DihedralGroup.orderOf_r_one]
    norm_num
  have hrDpow : rD ^ 8 = 1 := by
    simpa [hrD] using pow_orderOf_eq_one rD
  have hrDnot : rD ^ 4 ≠ 1 := by
    intro hh
    have hdiv : orderOf rD ∣ 4 := orderOf_dvd_of_pow_eq_one hh
    rw [hrD] at hdiv
    omega
  let rS : ↥S := e.symm rD
  have hrSpow : rS ^ 8 = 1 := by
    change (e.symm rD) ^ 8 = 1
    calc
      (e.symm rD) ^ 8 = e.symm (rD ^ 8) := by
        exact (map_pow (e.symm : DihedralGroup (2 ^ 3) →* ↥S) rD 8).symm
      _ = 1 := by rw [hrDpow, map_one]
  let pS : Equiv.Perm (Fin 7) := rS
  have hpSpow : pS ^ 8 = 1 := by
    simpa [pS] using congrArg Subtype.val hrSpow
  have hpS4 : pS ^ 4 = 1 :=
    perm_fin_seven_pow_four_eq_one_of_pow_eight_eq_one pS hpSpow
  have hbadS : rS ^ 4 = 1 := by
    apply Subtype.ext
    simpa [pS] using hpS4
  have hbadD : rD ^ 4 = 1 := by
    simpa [rS] using congrArg e hbadS
  exact hrDnot hbadD

/-- A self-centralizing normal subgroup isomorphic to A₇ is the whole ambient
group when the ambient Sylow 2-subgroups are dihedral. -/
public theorem aSeven_normal_extension_eq_top_of_dihedralSylow
    {G : Type u} [Group G] [Finite G]
    (hSylow : HasDihedralSylowTwo G)
    (H : Subgroup G) (hHnormal : H.Normal)
    (eH : H ≃* alternatingGroup (Fin 7))
    (hCH : Subgroup.centralizer (H : Set G) = ⊥) :
    H = ⊤ := by
  let : H.Normal := hHnormal
  rcases quotient_centralizer_mulAut_embedding H with ⟨φ, hφ⟩
  let q : G ≃* G ⧸ Subgroup.centralizer (H : Set G) :=
    ((QuotientGroup.quotientMulEquivOfEq (G := G) hCH).trans
      (QuotientGroup.quotientBot (G := G))).symm
  let ψ : G →* MulAut H := φ.comp q.toMonoidHom
  have hψ : Function.Injective ψ := hφ.comp q.injective
  let c : Equiv.Perm (Fin 7) →* MulAut (alternatingGroup (Fin 7)) :=
    MulAut.conjNormal (H := alternatingGroup (Fin 7))
  have hc : Function.Bijective c :=
    aut_alternatingGroup_bijective_conj 7 (by norm_num) (by norm_num)
  let eAut : Equiv.Perm (Fin 7) ≃* MulAut (alternatingGroup (Fin 7)) :=
    MulEquiv.ofBijective c hc
  have hHcard : Nat.card H = 2520 := by
    calc
      Nat.card H = Nat.card (alternatingGroup (Fin 7)) :=
        Nat.card_congr eH.toEquiv
      _ = 2520 := by
        rw [nat_card_alternatingGroup]
        norm_num
  have hPermCard : Nat.card (Equiv.Perm (Fin 7)) = 5040 := by
    rw [Nat.card_eq_fintype_card, Fintype.card_perm]
    norm_num
  have hAutAcard : Nat.card (MulAut (alternatingGroup (Fin 7))) = 5040 :=
    (Nat.card_congr eAut.toEquiv).symm.trans hPermCard
  have hAutHcard : Nat.card (MulAut H) = 5040 := by
    calc
      Nat.card (MulAut H) = Nat.card (MulAut (alternatingGroup (Fin 7))) :=
        Nat.card_congr (MulAut.congr eH).toEquiv
      _ = 5040 := hAutAcard
  have hGle : Nat.card G ≤ 5040 := by
    exact (Nat.card_le_card_of_injective ψ hψ).trans_eq hAutHcard
  have hHdvd : Nat.card H ∣ Nat.card G := H.card_subgroup_dvd_card
  obtain ⟨k, hk⟩ := hHdvd
  rw [hHcard] at hk
  have hkpos : 0 < k := by
    by_contra hk0
    have hkzero : k = 0 := Nat.eq_zero_of_not_pos hk0
    subst k
    exact Nat.card_pos.ne' hk
  have hkle : k ≤ 2 := by omega
  have hkcases : k = 1 ∨ k = 2 := by omega
  rcases hkcases with rfl | rfl
  · apply Subgroup.eq_top_of_card_eq H
    rw [hHcard, hk]
  · have hGcard : Nat.card G = 5040 := by
      simpa using hk
    have hψbij : Function.Bijective ψ :=
      (Nat.bijective_iff_injective_and_card ψ).mpr
        ⟨hψ, hGcard.trans hAutHcard.symm⟩
    let eGAut : G ≃* MulAut H := MulEquiv.ofBijective ψ hψbij
    let eGS7 : G ≃* Equiv.Perm (Fin 7) :=
      (eGAut.trans (MulAut.congr eH)).trans eAut.symm
    have hS7 : HasDihedralSylowTwo (Equiv.Perm (Fin 7)) :=
      hasDihedralSylowTwo_of_mulEquiv eGS7.symm hSylow
    exact (not_hasDihedralSylowTwo_perm_fin_seven hS7).elim

end CFSG.GorensteinWalter
