/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBLinearTwoComponents.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBAlternatingSymmetric
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinates
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoGeneralLinear
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoOdd
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.Components
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.Quasisimple
public import CFSG.LocalAnalysis.ComponentClassification.SolvableKernelContainment
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
public import CFSG.Open.Defs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2PerfectSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2PerfectOfCard
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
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
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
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
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.ComponentClassification.CatalogueBLinearTwo

open CFSG.GorensteinWalter
open CatalogueSchreierLinearTwo

theorem perfect_le_normal_of_solvable_quotient {G : Type*} [Group G]
    (N L : Subgroup G) [N.Normal] [Group.IsSolvable (G ⧸ N)] [Group.IsPerfect L] :
    L ≤ N := by
  have htrivial := SolvableKernelContainment.hom_eq_one
    ((QuotientGroup.mk' N).comp L.subtype)
  intro member hmember
  apply (QuotientGroup.eq_one_iff _).mp
  exact congrArg (fun homomorphism : L →* G ⧸ N =>
    homomorphism (⟨member, hmember⟩ : L)) htrivial

theorem perfect_subnormal_eq_simple_normal {G : Type*} [Group G]
    (N L : Subgroup G) [N.Normal] [IsSimpleGroup N]
    [Group.IsSolvable (G ⧸ N)] [Group.IsPerfect L] [Nontrivial L]
    (hsubnormal : L.IsSubnormal) : L = N := by
  have hle := perfect_le_normal_of_solvable_quotient N L
  have hrestricted := hsubnormal.subgroupOf (K := N)
  have htop : L.subgroupOf N = ⊤ :=
    (hrestricted.eq_bot_or_top_of_isSimpleGroup (inferInstance : IsSimpleGroup N)).resolve_left
      (by
        intro hbot
        have hmap := Subgroup.map_subgroupOf_eq_of_le hle
        rw [hbot, Subgroup.map_bot] at hmap
        exact L.nontrivial_iff_ne_bot.mp inferInstance hmap.symm)
  exact le_antisymm hle (Subgroup.subgroupOf_eq_top.mp htop)

theorem pComponent_eq_simple_normal {G : Type*} [Group G]
    (p : ℕ) (N L : Subgroup G) [N.Normal] [IsSimpleGroup N]
    [Group.IsSolvable (G ⧸ N)] (hL : CFSG.IsPComponent p L) : L = N := by
  let : Group.IsPerfect L := CatalogueBAlternating.pComponent_perfect hL
  let : Nontrivial L := CatalogueBAlternating.pComponent_nontrivial hL
  exact perfect_subnormal_eq_simple_normal N L hL.choose_spec.2.1

theorem pglPSLRange_quasisimple (K : Type*) [Field K] [Finite K]
    (hcard : 3 < Nat.card K) :
    CFSG.IsQuasisimple (Matrix.ProjectiveSpecialLinearGroup.toPGL
      (n := Fin 2) (R := K)).range := by
  let : Group.IsPerfect (PSL2 K) := psl2_isPerfect_of_card_gt_three K hcard
  let : IsSimpleGroup (PSL2 K) := Matrix.ProjectiveSpecialLinearGroup.rank_two_simple (by omega)
  have hquasi : CFSG.Open.IsQuasisimple (PSL2 K) := Quasisimple.simple_of_perfect _
  let e : PSL2 K ≃* (Matrix.ProjectiveSpecialLinearGroup.toPGL
      (n := Fin 2) (R := K)).range :=
    MonoidHom.ofInjective Matrix.ProjectiveSpecialLinearGroup.toPGL_injective
  exact CatalogueBAlternating.quasisimple_iff_native.mpr
    (Components.quasisimple_of_equiv e.symm hquasi)

theorem pgl_pComponent_classification (K : Type*) [Field K] [Finite K]
    (hodd : Odd (Nat.card K)) (p : ℕ) [Fact p.Prime]
    (L : Subgroup (PGL2 K)) (hL : CFSG.IsPComponent p L) :
    5 ≤ Nat.card K ∧
      L = (Matrix.ProjectiveSpecialLinearGroup.toPGL (n := Fin 2) (R := K)).range ∧
      CFSG.IsQuasisimple L := by
  let : Group.IsPerfect L := CatalogueBAlternating.pComponent_perfect hL
  let : Nontrivial L := CatalogueBAlternating.pComponent_nontrivial hL
  have hprimepower := oddPrimePower_of_odd_card K hodd
  obtain ⟨hcard, hequal⟩ := pgl2_perfect_subnormal_eq_commutator K hprimepower L
    (L.nontrivial_iff_ne_bot.mp inferInstance) inferInstance hL.choose_spec.2.1
  have hrange : L = (Matrix.ProjectiveSpecialLinearGroup.toPGL
      (n := Fin 2) (R := K)).range :=
    hequal.trans (pgl2_commutator_eq_psl2_range_of_card_gt_three K hprimepower hcard)
  have hbound : 5 ≤ Nat.card K := by obtain ⟨n, hn⟩ := hodd; omega
  refine ⟨hbound, hrange, ?_⟩
  rw [hrange]
  exact pglPSLRange_quasisimple K hcard

theorem pgl_three_no_pComponent (K : Type*) [Field K] [Finite K]
    (hcard : Nat.card K = 3) (p : ℕ) [Fact p.Prime] (L : Subgroup (PGL2 K)) :
    ¬ CFSG.IsPComponent p L := by
  intro hL
  have hodd : Odd (Nat.card K) := hcard ▸ (by decide : Odd 3)
  have hbound := (pgl_pComponent_classification K hodd p L hL).1
  omega

theorem coordinateD_perfect_subnormal_classification (K : Type*) [Field K] [Finite K]
    (hodd : Odd (Nat.card K)) (L : Subgroup (coordinateD K))
    [Group.IsPerfect L] [Nontrivial L] (hsubnormal : L.IsSubnormal) :
    5 ≤ Nat.card K ∧ L = (coordinateG K).subgroupOf (coordinateD K) ∧
      CFSG.IsQuasisimple L := by
  let e := pglEquivCoordinateD K
  let J := L.map e.symm.toMonoidHom
  let restriction : L ≃* J := L.equivMapOfInjective e.symm.toMonoidHom e.symm.injective
  let : Nontrivial J := restriction.symm.toEquiv.nontrivial
  let : Group.IsPerfect J := Group.IsPerfect.ofSurjective
    (f := restriction.toMonoidHom) restriction.surjective
  have hJsubnormal : J.IsSubnormal := hsubnormal.map e.symm.surjective
  have hprimepower := oddPrimePower_of_odd_card K hodd
  obtain ⟨hcard, hJ⟩ := pgl2_perfect_subnormal_eq_commutator K hprimepower J
    (J.nontrivial_iff_ne_bot.mp inferInstance) inferInstance hJsubnormal
  have hJrange : J = (Matrix.ProjectiveSpecialLinearGroup.toPGL
      (n := Fin 2) (R := K)).range :=
    hJ.trans (pgl2_commutator_eq_psl2_range_of_card_gt_three K hprimepower hcard)
  have hmap : J.map e.toMonoidHom = L := by
    change (L.map e.symm.toMonoidHom).map e.toMonoidHom = L
    rw [Subgroup.map_map]
    have hinverse : e.toMonoidHom.comp e.symm.toMonoidHom = MonoidHom.id (coordinateD K) := by
      apply MonoidHom.ext
      intro member
      exact e.apply_symm_apply member
    rw [hinverse, Subgroup.map_id]
  have hequal : L = (coordinateG K).subgroupOf (coordinateD K) := by
    rw [← hmap, hJrange]
    exact pglPSLRange_map_coordinateD K
  have hquasiJ : CFSG.Open.IsQuasisimple J := by
    rw [hJrange]
    exact CatalogueBAlternating.quasisimple_iff_native.mp (pglPSLRange_quasisimple K hcard)
  have hquasiL := Components.quasisimple_of_equiv restriction hquasiJ
  have hbound : 5 ≤ Nat.card K := by obtain ⟨n, hn⟩ := hodd; omega
  exact ⟨hbound, hequal, CatalogueBAlternating.quasisimple_iff_native.mpr hquasiL⟩

theorem coordinateD_pComponent_classification (K : Type*) [Field K] [Finite K]
    (hodd : Odd (Nat.card K)) (p : ℕ) [Fact p.Prime]
    (L : Subgroup (coordinateD K)) (hL : CFSG.IsPComponent p L) :
    5 ≤ Nat.card K ∧ L = (coordinateG K).subgroupOf (coordinateD K) ∧
      CFSG.IsQuasisimple L := by
  let : Group.IsPerfect L := CatalogueBAlternating.pComponent_perfect hL
  let : Nontrivial L := CatalogueBAlternating.pComponent_nontrivial hL
  exact coordinateD_perfect_subnormal_classification K hodd L hL.choose_spec.2.1

theorem coordinateD_three_no_pComponent (K : Type*) [Field K] [Finite K]
    (hcard : Nat.card K = 3) (p : ℕ) [Fact p.Prime]
    (L : Subgroup (coordinateD K)) : ¬ CFSG.IsPComponent p L := by
  intro hL
  have hodd : Odd (Nat.card K) := hcard ▸ (by decide : Odd 3)
  have hbound := (coordinateD_pComponent_classification K hodd p L hL).1
  omega

end CFSG.ComponentClassification.CatalogueBLinearTwo
