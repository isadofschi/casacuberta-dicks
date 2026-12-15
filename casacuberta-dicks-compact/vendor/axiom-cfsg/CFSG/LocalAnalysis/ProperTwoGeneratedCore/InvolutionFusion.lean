/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/InvolutionFusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.NormalizerClosure
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.RankOneInvolutions
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.CoreEmbedding
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.Open.AschbacherProperTwoGeneratedCoreMilestoneDefs
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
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
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore

open CFSG.Open CFSG.RankThreeCoreUniqueness.Helpers
open BenderSuzuki.External BenderSuzuki.PFchapter1section1

universe u

variable {G : Type u} [Group G] [Finite G]

theorem involution_fusion_of_huppert
    (S : Sylow 2 G) (H : Subgroup G) (hSH : (S : Subgroup G) ≤ H)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) 2 ≤ H)
    (t : G) (ht : orderOf t = 2) {g : G}
    (hchain : HuppertCentricConjugationDecomposition (S : Subgroup G)
      (HuppertExtremal S) (Subgroup.zpowers t) g) :
    ∃ h ∈ H, h⁻¹ * t * h = g⁻¹ * t * g := by
  induction hchain with
  | one => exact ⟨1, H.one_mem, rfl⟩
  | @tail g h U hprev _hU hUS hcur hh _hcentric ih =>
      obtain ⟨z, hzH, hzt⟩ := ih
      have htU : g⁻¹ * t * g ∈ U := hcur
        (Subgroup.mem_map.mpr ⟨t, Subgroup.mem_zpowers t, by
          simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv]⟩)
      by_cases hrank : 2 ≤ pRank 2 U
      · have hhH : h ∈ H :=
          normalizer_le_overgroup S H 2 hSH hcore U (S.isPGroup.to_le hUS)
            (hUS.trans hSH) hrank hh
        refine ⟨z * h, H.mul_mem hzH hhH, ?_⟩
        calc
          (z * h)⁻¹ * t * (z * h) = h⁻¹ * (z⁻¹ * t * z) * h := by group
          _ = h⁻¹ * (g⁻¹ * t * g) * h := by rw [hzt]
          _ = (g * h)⁻¹ * t * (g * h) := by group
      · have htconj : orderOf (g⁻¹ * t * g) = 2 := by
          simpa only [MulAut.conj_apply, inv_inv, ht] using (MulAut.conj g⁻¹).orderOf_eq t
        have hfixed := rank_one_twoGroup_normalizer_fixes_involution U
          (S.isPGroup.to_le hUS) (by omega) _ htU htconj h hh
        refine ⟨z, hzH, ?_⟩
        calc
          z⁻¹ * t * z = g⁻¹ * t * g := hzt
          _ = h⁻¹ * (g⁻¹ * t * g) * h := hfixed.symm
          _ = (g * h)⁻¹ * t * (g * h) := by group

theorem sylow_involution_fusion
    (S : Sylow 2 G) (H : Subgroup G) (hSH : (S : Subgroup G) ≤ H)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) 2 ≤ H)
    (t : G) (htS : t ∈ (S : Subgroup G)) (ht : orderOf t = 2)
    (g : G) (hg : g⁻¹ * t * g ∈ (S : Subgroup G)) :
    ∃ h ∈ H, h⁻¹ * t * h = g⁻¹ * t * g := by
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hdomain : Subgroup.zpowers t ≤ (S : Subgroup G) := Subgroup.zpowers_le.mpr htS
  have himage : rightConjugate (Subgroup.zpowers t) g ≤ (S : Subgroup G) := by
    change (Subgroup.zpowers t).map (MulAut.conj g⁻¹).toMonoidHom ≤ _
    rw [MonoidHom.map_zpowers]
    exact Subgroup.zpowers_le.mpr (by
      simpa only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv] using hg)
  exact involution_fusion_of_huppert S H hSH hcore t ht
    (HuppertExtremal.centric_conjugation_decomposition S hdomain himage)

theorem involution_conjugate_into_sylow
    (S : Sylow 2 G) (H : Subgroup G) (hSH : (S : Subgroup G) ≤ H)
    (t : G) (htH : t ∈ H) (ht : orderOf t = 2) :
    ∃ u ∈ H, u⁻¹ * t * u ∈ (S : Subgroup G) := by
  have hcyclic : IsPGroup 2 (Subgroup.zpowers t) := by
    apply IsPGroup.of_card (n := 1)
    simpa only [Nat.card_zpowers, pow_one] using ht
  obtain ⟨u, hu⟩ := pGroup_conjugate_into_sylow_within_overgroup 2 Nat.prime_two S H hSH
    (Subgroup.zpowers t) hcyclic (Subgroup.zpowers_le.mpr htH)
  refine ⟨(u : G)⁻¹, H.inv_mem u.property, ?_⟩
  have htimage := hu (Subgroup.mem_map_of_mem
    (MulAut.conj (u : G)).toMonoidHom (Subgroup.mem_zpowers t))
  simpa only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv] using htimage

theorem two_generated_core_controls_involution_fusion
    (S : Sylow 2 G) (H : Subgroup G) (hSH : (S : Subgroup G) ≤ H)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) 2 ≤ H)
    (t : G) (htH : t ∈ H) (ht : orderOf t = 2)
    (g : G) (hgH : g⁻¹ * t * g ∈ H) :
    ∃ h ∈ H, h⁻¹ * t * h = g⁻¹ * t * g := by
  obtain ⟨u, huH, huS⟩ := involution_conjugate_into_sylow S H hSH t htH ht
  have htconj : orderOf (g⁻¹ * t * g) = 2 := by
    simpa only [MulAut.conj_apply, inv_inv, ht] using (MulAut.conj g⁻¹).orderOf_eq t
  obtain ⟨v, hvH, hvS⟩ := involution_conjugate_into_sylow S H hSH _ hgH htconj
  have htu : orderOf (u⁻¹ * t * u) = 2 := by
    simpa only [MulAut.conj_apply, inv_inv, ht] using (MulAut.conj u⁻¹).orderOf_eq t
  have hadjusted : (u⁻¹ * g * v)⁻¹ * (u⁻¹ * t * u) * (u⁻¹ * g * v) ∈
      (S : Subgroup G) := by
    convert hvS using 1
    group
  obtain ⟨h, hhH, hh⟩ := sylow_involution_fusion S H hSH hcore _ huS htu
    (u⁻¹ * g * v) hadjusted
  refine ⟨u * h * v⁻¹, H.mul_mem (H.mul_mem huH hhH) (H.inv_mem hvH), ?_⟩
  calc
    (u * h * v⁻¹)⁻¹ * t * (u * h * v⁻¹) = v * (h⁻¹ * (u⁻¹ * t * u) * h) * v⁻¹ := by group
    _ = v * ((u⁻¹ * g * v)⁻¹ * (u⁻¹ * t * u) * (u⁻¹ * g * v)) * v⁻¹ := by rw [hh]
    _ = g⁻¹ * t * g := by group

theorem involution_conjugacy_set_inter_overgroup
    (S : Sylow 2 G) (H : Subgroup G) (hSH : (S : Subgroup G) ≤ H)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) 2 ≤ H)
    (t : G) (htH : t ∈ H) (ht : orderOf t = 2) :
    {x : G | ∃ g : G, g⁻¹ * t * g = x} ∩ (H : Set G) =
      {x : G | ∃ h ∈ H, h⁻¹ * t * h = x} := by
  ext x
  constructor
  · rintro ⟨⟨g, rfl⟩, hgH⟩
    exact two_generated_core_controls_involution_fusion S H hSH hcore t htH ht g hgH
  · rintro ⟨h, hhH, rfl⟩
    exact ⟨⟨h, rfl⟩, H.mul_mem (H.mul_mem (H.inv_mem hhH) htH) hhH⟩

end CFSG.ProperTwoGeneratedCore
