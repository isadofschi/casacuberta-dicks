/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PGL2OuterInvolutionFusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralOuterInvolutionConjugacy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DihedralSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DihedralSylowParameter
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2InnerAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2DihedralSylow
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Multiplicity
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
# Fusion of outer involutions in odd PGL2

The derived `PSL₂` subgroup cuts a Sylow `2`-subgroup of `PGL₂` in a
noncyclic index-two subgroup.  Consequently all involutions outside the
derived subgroup lie in the complementary reflection class.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open Matrix
open scoped MatrixGroups Pointwise

universe u

/-- For an odd finite field of order greater than three, all involutions of
`PGL₂(K)` outside its derived `PSL₂(K)` subgroup are conjugate. -/
public theorem pgl2_outer_involutions_conjugate
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    {a b : PGL2 K} (ha : IsInvolution a) (hb : IsInvolution b)
    (haJ : a ∉ commutator (PGL2 K))
    (hbJ : b ∉ commutator (PGL2 K)) :
    IsConj a b := by
  classical
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have haord : orderOf a = 2 :=
    orderOf_eq_prime (by simpa [pow_two] using ha.2) ha.1
  have hbord : orderOf b = 2 :=
    orderOf_eq_prime (by simpa [pow_two] using hb.2) hb.1
  have hA2 : IsPGroup 2 (Subgroup.zpowers a) := by
    apply IsPGroup.of_card (n := 1)
    simp [Nat.card_zpowers, haord]
  have hB2 : IsPGroup 2 (Subgroup.zpowers b) := by
    apply IsPGroup.of_card (n := 1)
    simp [Nat.card_zpowers, hbord]
  obtain ⟨Sa, hASa⟩ := IsPGroup.exists_le_sylow hA2
  obtain ⟨Sb, hBSb⟩ := IsPGroup.exists_le_sylow hB2
  have haSa : a ∈ (Sa : Subgroup (PGL2 K)) :=
    hASa (Subgroup.mem_zpowers a)
  have hbSb : b ∈ (Sb : Subgroup (PGL2 K)) :=
    hBSb (Subgroup.mem_zpowers b)
  obtain ⟨g, hg⟩ :=
    @MulAction.IsPretransitive.exists_smul_eq (PGL2 K)
      (Sylow 2 (PGL2 K)) inferInstance inferInstance Sb Sa
  let b' : PGL2 K := g * b * g⁻¹
  have hb'Sa : b' ∈ (Sa : Subgroup (PGL2 K)) := by
    change (MulAut.conj g) b ∈ (Sa : Subgroup (PGL2 K))
    rw [← hg]
    change (MulAut.conj g) b ∈
      (Sb : Subgroup (PGL2 K)).map (MulAut.conj g).toMonoidHom
    exact Subgroup.mem_map.mpr ⟨b, hbSb, rfl⟩
  have hb'I : IsInvolution b' := by
    constructor
    · intro hb'one
      apply hb.1
      calc
        b = g⁻¹ * b' * g := by simp [b']; group
        _ = 1 := by rw [hb'one]; simp
    · simpa [b'] using congrArg (MulAut.conj g) hb.2
  let J : Subgroup (PGL2 K) := commutator (PGL2 K)
  let H : Subgroup Sa := J.subgroupOf (Sa : Subgroup (PGL2 K))
  have hJindex : J.index = 2 := by
    dsimp [J]
    rw [pgl2_commutator_eq_psl2_range_of_card_gt_three K hK hcard]
    exact pgl2_psl2Range_index_eq_two K hK
  have hHindex : H.index = 2 := by
    have : J.Normal := by
      dsimp [J]
      infer_instance
    have hdvd : H.index ∣ 2 := by
      change J.relIndex (Sa : Subgroup (PGL2 K)) ∣ 2
      simpa [hJindex] using
        (Subgroup.relIndex_dvd_index_of_normal
          (H := J) (K := (Sa : Subgroup (PGL2 K))))
    rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with hone | htwo
    · exfalso
      have htop : H = ⊤ := Subgroup.index_eq_one.mp hone
      apply haJ
      have haH : (⟨a, haSa⟩ : Sa) ∈ H := by rw [htop]; trivial
      exact haH
    · exact htwo
  have hHnoncyclic : ¬ IsCyclic H := by
    intro hHcyclic
    let : J.Normal := by
      dsimp [J]
      infer_instance
    let T : Sylow 2 J :=
      BenderSuzuki.External.hallSylowSubgroupOfNormal Sa J
    let eHT : H ≃* T :=
      { toFun := fun x =>
          ⟨⟨((x : Sa) : PGL2 K), x.property⟩, by
            rw [BenderSuzuki.External.hallSylowSubgroupOfNormal_coe]
            exact (x : Sa).property⟩
        invFun := fun y =>
          ⟨⟨((y : J) : PGL2 K), by
              let yJ : J := y
              have hy : yJ ∈ (T : Subgroup J) := y.property
              rw [BenderSuzuki.External.hallSylowSubgroupOfNormal_coe] at hy
              exact hy⟩,
            (y : J).property⟩
        left_inv := by intro x; rfl
        right_inv := by intro y; rfl
        map_mul' := by intro x y; rfl }
    have hTcyclic : IsCyclic T := eHT.isCyclic.mp hHcyclic
    let eJ : J ≃* PSL2 K :=
      (commutator_mulEquiv_psl2_of_mulEquiv_pgl2_card_gt_three
        K hK hcard (MulEquiv.refl (PGL2 K))).some
    let Tmodel : Sylow 2 (PSL2 K) :=
      T.mapSurjective (f := eJ.toMonoidHom) eJ.surjective
    have hTmodelCyclic : IsCyclic Tmodel := by
      let eTmap : T ≃* (T : Subgroup J).map eJ.toMonoidHom :=
        Subgroup.equivMapOfInjective
          (T : Subgroup J) eJ.toMonoidHom eJ.injective
      have hcoe : (T : Subgroup J).map eJ.toMonoidHom =
          (Tmodel : Subgroup (PSL2 K)) := by
        symm
        exact Sylow.coe_mapSurjective
          (f := eJ.toMonoidHom) eJ.surjective T
      let eT : T ≃* Tmodel :=
        eTmap.trans (MulEquiv.subgroupCongr hcoe)
      exact eT.isCyclic.mp hTcyclic
    obtain ⟨n, hn, ⟨eD⟩⟩ :=
      psl2_odd_hasDihedralSylowTwo_model K hK Tmodel
    have hDcyclic : IsCyclic (DihedralGroup (2 ^ n)) :=
      eD.isCyclic.mp hTmodelCyclic
    apply DihedralGroup.not_isCyclic
      (show 2 ^ n ≠ 1 by
        exact ne_of_gt
          (Nat.one_lt_pow (by omega : n ≠ 0) (by norm_num : 1 < 2)))
    exact hDcyclic
  obtain ⟨m, _hm, ⟨eSa⟩⟩ :=
    pgl2_odd_hasDihedralSylowTwo_model K hK Sa
  have hm2 : 2 ≤ m :=
    pgl2_dihedral_sylow_parameter_ge_two K hK Sa eSa
  have hb'J : b' ∉ J := by
    intro hb'mem
    apply hbJ
    have hback : g⁻¹ * b' * (g⁻¹)⁻¹ ∈ J :=
      (inferInstance : J.Normal).conj_mem b' hb'mem g⁻¹
    have heq : g⁻¹ * b' * (g⁻¹)⁻¹ = b := by simp [b']; group
    rwa [heq] at hback
  let aS : Sa := ⟨a, haSa⟩
  let bS : Sa := ⟨b', hb'Sa⟩
  have haSI : IsInvolution aS := by
    exact ⟨fun h => ha.1 (congrArg Subtype.val h), Subtype.ext ha.2⟩
  have hbSI : IsInvolution bS := by
    exact ⟨fun h => hb'I.1 (congrArg Subtype.val h), Subtype.ext hb'I.2⟩
  have haSH : aS ∉ H := haJ
  have hbSH : bS ∉ H := hb'J
  have hconjS : IsConj aS bS :=
    dihedral_involutions_not_mem_noncyclic_index_two_isConj
      hm2 eSa H hHindex hHnoncyclic haSI hbSI haSH hbSH
  have hconjAmbient :=
    MonoidHom.map_isConj (Sa : Subgroup (PGL2 K)).subtype hconjS
  change IsConj a b' at hconjAmbient
  have hbb' : IsConj b b' := isConj_iff.mpr ⟨g, rfl⟩
  exact hconjAmbient.trans hbb'.symm

end CFSG.GorensteinWalter
