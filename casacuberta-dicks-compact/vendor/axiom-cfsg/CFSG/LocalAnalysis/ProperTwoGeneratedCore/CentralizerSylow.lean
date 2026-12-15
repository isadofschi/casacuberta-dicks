/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/CentralizerSylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.TwoRankLowerBound.CommutingInvolutions
public import CFSG.CharacterTheory.TwoRankLowerBound.RankOne
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.TwoRankSylow
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.InvolutionFusion
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.NormalizerClosure
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.CoprimeQuotientRank
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.CoreConjugacy
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.Helpers
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.Open.AschbacherProperTwoGeneratedCoreMilestoneDefs
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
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

open CFSG.Open CFSG.TwoRankLowerBound.Helpers
open CFSG.RankThreeCoreUniqueness.Helpers

universe u

variable {G : Type u} [Group G] [Finite G]

theorem sylow_two_rank_eq (S : Sylow 2 G) :
    pRank 2 (S : Subgroup G) = twoRank G := by
  rw [pRank_subgroup_eq_internal_top 2 (by decide)]
  exact CFSG.ComponentClassification.TwoRankSylow.invariant S

theorem sylow_image_two_rank_eq (D : Subgroup G) (T : Sylow 2 D) :
    pRank 2 ((T : Subgroup D).map D.subtype) = pRank 2 D := by
  have hequiv := (T : Subgroup D).equivMapOfInjective D.subtype D.subtype_injective
  calc
    _ = twoRank ((T : Subgroup D).map D.subtype) :=
      pRank_subgroup_eq_internal_top 2 (by decide) _
    _ = twoRank (T : Subgroup D) :=
      (pRank_top_eq_of_equiv 2 (by decide) hequiv).symm
    _ = twoRank D := CFSG.ComponentClassification.TwoRankSylow.invariant T
    _ = pRank 2 D := (pRank_subgroup_eq_internal_top 2 (by decide) D).symm

theorem sylow_involution_centralizer_rank
    (S : Sylow 2 G) (hrank : 2 ≤ pRank 2 (S : Subgroup G))
    (t : G) (htS : t ∈ (S : Subgroup G)) (ht : orderOf t = 2) :
    2 ≤ pRank 2 ((S : Subgroup G) ⊓ Subgroup.centralizer ({t} : Set G)) := by
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let : Nontrivial (S : Subgroup G) :=
    ⟨⟨⟨t, htS⟩, 1, fun h => (orderOf_eq_prime_iff.mp ht).2 (congrArg Subtype.val h)⟩⟩
  obtain ⟨z, hz, hzcenter⟩ :=
    exists_central_involution_of_two_group (S : Subgroup G) S.isPGroup
  have hzG : orderOf (z : G) = 2 := (Subgroup.orderOf_coe z).trans hz
  have htz : Commute t (z : G) := by
    exact congrArg Subtype.val (Subgroup.mem_center_iff.mp hzcenter ⟨t, htS⟩)
  by_cases heq : t = (z : G)
  · have hcent : (S : Subgroup G) ≤ Subgroup.centralizer ({t} : Set G) := by
      intro x hx
      apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
      rw [heq]
      exact congrArg Subtype.val (Subgroup.mem_center_iff.mp hzcenter ⟨x, hx⟩)
    simpa only [inf_eq_left.mpr hcent] using hrank
  · let C := (S : Subgroup G) ⊓ Subgroup.centralizer ({t} : Set G)
    have htC : t ∈ C := ⟨htS, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl⟩
    have hzC : (z : G) ∈ C :=
      ⟨z.property, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr htz.eq.symm⟩
    have hC := two_le_twoRank_of_commuting_involutions C ⟨t, htC⟩ ⟨z, hzC⟩
      ((Subgroup.orderOf_coe _).symm.trans ht)
      ((Subgroup.orderOf_coe _).symm.trans hzG)
      (fun h => heq (congrArg Subtype.val h)) (Subtype.ext htz.eq)
    rwa [twoRank, ← pRank_subgroup_eq_internal_top 2 (by decide)] at hC

theorem overgroup_involution_centralizer_rank
    (S : Sylow 2 G) (H : Subgroup G) (hSH : (S : Subgroup G) ≤ H)
    (hrank : 2 ≤ twoRank G) (t : G) (htH : t ∈ H) (ht : orderOf t = 2) :
    2 ≤ pRank 2 (H ⊓ Subgroup.centralizer ({t} : Set G)) := by
  obtain ⟨a, haH, hatS⟩ := involution_conjugate_into_sylow S H hSH t htH ht
  have hat : orderOf (a⁻¹ * t * a) = 2 := by
    simpa only [MulAut.conj_apply, inv_inv, ht] using (MulAut.conj a⁻¹).orderOf_eq t
  have hsource := sylow_involution_centralizer_rank S
    (by rwa [sylow_two_rank_eq]) _ hatS hat
  have hmap :
      (((S : Subgroup G) ⊓ Subgroup.centralizer ({a⁻¹ * t * a} : Set G)).map
        (MulAut.conj a).toMonoidHom) ≤ H ⊓ Subgroup.centralizer ({t} : Set G) := by
    rintro x ⟨y, ⟨hyS, hyC⟩, rfl⟩
    refine ⟨H.mul_mem (H.mul_mem haH (hSH hyS)) (H.inv_mem haH), ?_⟩
    apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    have h := congrArg (fun x : G => a * x * a⁻¹)
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyC)
    simpa only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, mul_assoc,
      mul_inv_cancel_left, inv_mul_cancel_left, mul_inv_cancel_right,
      mul_inv_cancel, one_mul, mul_one] using h
  have hbound := pRank_mono 2 (by decide) hmap
  rw [pRank_map_automorphism 2 (by decide)] at hbound
  exact hsource.trans hbound

theorem full_core_involution_centralizer_sylow
    (S : Sylow 2 G) (H : Subgroup G) (hSH : (S : Subgroup G) ≤ H)
    (hrank : 2 ≤ twoRank G)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) 2 ≤ H)
    (t : G) (htH : t ∈ H) (ht : orderOf t = 2) :
    let C := Subgroup.centralizer ({t} : Set G)
    let D := H ⊓ C
    2 ≤ pRank 2 D ∧ ∀ T : Sylow 2 D, ∃ U : Sylow 2 C,
      (U : Subgroup C).map C.subtype = (T : Subgroup D).map D.subtype := by
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let C := Subgroup.centralizer ({t} : Set G)
  let D := H ⊓ C
  have hDrank : 2 ≤ pRank 2 D :=
    overgroup_involution_centralizer_rank S H hSH hrank t htH ht
  refine ⟨hDrank, ?_⟩
  intro T
  let R := (T : Subgroup D).map D.subtype
  have hRtwo : IsPGroup 2 R := T.isPGroup.map D.subtype
  have hRD : R ≤ D := Subgroup.map_subtype_le _
  have hRC : R ≤ C := hRD.trans inf_le_right
  have hRrank : 2 ≤ pRank 2 R := by
    change 2 ≤ pRank 2 ((T : Subgroup D).map D.subtype)
    rwa [sylow_image_two_rank_eq]
  obtain ⟨U, hRU⟩ := (hRtwo.comap_subtype (K := C)).exists_le_sylow
  let P := (U : Subgroup C).map C.subtype
  have hRP : R ≤ P := by
    rw [← Subgroup.map_subgroupOf_eq_of_le hRC]
    exact Subgroup.map_mono hRU
  have hPH : P ≤ H := pGroup_le_of_large_intersection S H 2 hSH hcore P
    (U.isPGroup.map C.subtype)
    (hRrank.trans (pRank_mono 2 (by decide) (le_inf hRP (hRD.trans inf_le_left))))
  have hPD : P ≤ D := le_inf hPH (Subgroup.map_subtype_le _)
  have hTP : (T : Subgroup D) ≤ P.subgroupOf D := by
    intro x hx
    exact hRP (Subgroup.mem_map_of_mem D.subtype hx)
  have heq : P.subgroupOf D = (T : Subgroup D) :=
    T.maximal_isPGroup.eq_of_ge ((U.isPGroup.map C.subtype).comap_subtype) hTP
  have himage := congrArg (Subgroup.map D.subtype) heq
  change (P.subgroupOf D).map D.subtype = R at himage
  rw [Subgroup.map_subgroupOf_eq_of_le hPD] at himage
  exact ⟨U, himage⟩

end CFSG.ProperTwoGeneratedCore
