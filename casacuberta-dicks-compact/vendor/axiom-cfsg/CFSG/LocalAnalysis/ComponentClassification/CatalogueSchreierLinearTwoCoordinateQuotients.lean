/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueSchreierLinearTwoCoordinateQuotients.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinates
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoGeneralLinear
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.ComponentClassification.CatalogueSchreierLinearTwo

noncomputable section

open CFSG.GorensteinWalter

universe u

theorem coordinateG_normal_in_E (K : Type u) [Field K] [Finite K] :
    ((coordinateG K).subgroupOf (coordinateE K)).Normal := by
  rw [← semilinearPSLRange_map]
  exact (semilinearPSLRange_normal K).map
    (semilinearEquivCoordinateE K).toMonoidHom (semilinearEquivCoordinateE K).surjective

instance coordinateGNormalInE (K : Type u) [Field K] [Finite K] :
    ((coordinateG K).subgroupOf (coordinateE K)).Normal := coordinateG_normal_in_E K

theorem coordinateD_normal_in_E (K : Type u) [Field K] [Finite K] :
    ((coordinateD K).subgroupOf (coordinateE K)).Normal := by
  rw [← semilinearPGLRange_map]
  exact (pGammaL2PGLRange_normal K).map
    (semilinearEquivCoordinateE K).toMonoidHom (semilinearEquivCoordinateE K).surjective

instance coordinateDNormalInE (K : Type u) [Field K] [Finite K] :
    ((coordinateD K).subgroupOf (coordinateE K)).Normal := coordinateD_normal_in_E K

theorem coordinateE_le_normalizer_G (K : Type u) [Field K] [Finite K] :
    coordinateE K ≤ Subgroup.normalizer (coordinateG K : Set (Equiv.Perm (Omega K))) :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer
    ((coordinateG_le_D K).trans (coordinateD_le_E K))).mp (coordinateG_normal_in_E K)

theorem coordinateG_normal_in_D (K : Type u) [Field K] [Finite K] :
    ((coordinateG K).subgroupOf (coordinateD K)).Normal :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer (coordinateG_le_D K)).mpr
    ((coordinateD_le_E K).trans (coordinateE_le_normalizer_G K))

instance coordinateGNormalInD (K : Type u) [Field K] [Finite K] :
    ((coordinateG K).subgroupOf (coordinateD K)).Normal := coordinateG_normal_in_D K

instance pglPSLRangeNormal (K : Type u) [Field K] :
    (Matrix.ProjectiveSpecialLinearGroup.toPGL
      (n := Fin 2) (R := K)).range.Normal := pglPSLRange_normal K

abbrev CoordinateQuotientEG (K : Type u) [Field K] [Finite K] :=
  coordinateE K ⧸ (coordinateG K).subgroupOf (coordinateE K)

abbrev CoordinateQuotientED (K : Type u) [Field K] [Finite K] :=
  coordinateE K ⧸ (coordinateD K).subgroupOf (coordinateE K)

abbrev CoordinateQuotientDG (K : Type u) [Field K] [Finite K] :=
  coordinateD K ⧸ (coordinateG K).subgroupOf (coordinateD K)

@[expose] def semilinearQuotientEquivCoordinateEG (K : Type u) [Field K] [Finite K] :
    SemilinearQuotient K ≃* CoordinateQuotientEG K :=
  QuotientGroup.congr (pGammaL2PSLRange K)
    ((coordinateG K).subgroupOf (coordinateE K))
    (semilinearEquivCoordinateE K) (semilinearPSLRange_map K)

@[expose] def semilinearPGLQuotientEquivField (K : Type u) [Field K] :
    (PGammaL2 K ⧸ pGammaL2PGLRange K) ≃* (K ≃+* K) :=
  (QuotientGroup.quotientMulEquivOfEq
    (show pGammaL2PGLRange K =
      (SemidirectProduct.rightHom : PGammaL2 K →* (K ≃+* K)).ker from
      SemidirectProduct.range_inl_eq_ker_rightHom)).trans
    (QuotientGroup.quotientKerEquivOfSurjective SemidirectProduct.rightHom
      (fun sigma => ⟨SemidirectProduct.inr sigma, by simp⟩))

@[expose] def coordinateEDQuotientEquivField (K : Type u) [Field K] [Finite K] :
    CoordinateQuotientED K ≃* (K ≃+* K) :=
  (QuotientGroup.congr (pGammaL2PGLRange K)
    ((coordinateD K).subgroupOf (coordinateE K))
    (semilinearEquivCoordinateE K) (semilinearPGLRange_map K)).symm.trans
    (semilinearPGLQuotientEquivField K)

theorem coordinateED_isCyclic (K : Type u) [Field K] [Finite K] :
    IsCyclic (CoordinateQuotientED K) :=
  (coordinateEDQuotientEquivField K).isCyclic.mpr (fieldAut_isCyclic K)

theorem pglPSLRange_map_coordinateD (K : Type u) [Field K] [Finite K] :
    (Matrix.ProjectiveSpecialLinearGroup.toPGL (n := Fin 2) (R := K)).range.map
      (pglEquivCoordinateD K).toMonoidHom =
        (coordinateG K).subgroupOf (coordinateD K) := by
  apply Subgroup.map_injective (coordinateD K).subtype_injective
  rw [Subgroup.map_map, Subgroup.subgroupOf_map_subtype]
  rw [show (coordinateD K).subtype.comp (pglEquivCoordinateD K).toMonoidHom =
    coordinatePGLAction K from rfl]
  rw [← MonoidHom.range_comp]
  have hcomp : (coordinatePGLAction K).comp
      Matrix.ProjectiveSpecialLinearGroup.toPGL = coordinatePSLAction K := by
    apply MonoidHom.ext
    intro g
    exact coordinatePGLAction_toPGL K g
  rw [hcomp, coordinatePSLAction_range_eq_G, inf_eq_left.mpr (coordinateG_le_D K)]

@[expose] def pglQuotientEquivCoordinateDG (K : Type u) [Field K] [Finite K] :
    (PGL2 K ⧸ (Matrix.ProjectiveSpecialLinearGroup.toPGL
      (n := Fin 2) (R := K)).range) ≃* CoordinateQuotientDG K :=
  QuotientGroup.congr _ _ (pglEquivCoordinateD K) (pglPSLRange_map_coordinateD K)

theorem pglPSLQuotient_commutator_eq_bot (K : Type u) [Field K] [Finite K] :
    commutator (PGL2 K ⧸ (Matrix.ProjectiveSpecialLinearGroup.toPGL
      (n := Fin 2) (R := K)).range) = ⊥ := by
  let q := QuotientGroup.mk' (Matrix.ProjectiveSpecialLinearGroup.toPGL
    (n := Fin 2) (R := K)).range
  have h : (commutator (PGL2 K)).map q = ⊥ := by
    apply ((commutator (PGL2 K)).map_eq_bot_iff).mpr
    simpa only [q, QuotientGroup.ker_mk'] using pgl2_commutator_le_psl2_range K
  rw [map_commutator_eq, MonoidHom.range_eq_top.mpr (QuotientGroup.mk'_surjective _)] at h
  exact h

theorem coordinateDG_commutator_eq_bot (K : Type u) [Field K] [Finite K] :
    commutator (CoordinateQuotientDG K) = ⊥ := by
  have h := congrArg
    (fun H => H.map (pglQuotientEquivCoordinateDG K).toMonoidHom)
    (pglPSLQuotient_commutator_eq_bot K)
  have hrange : (pglQuotientEquivCoordinateDG K).toMonoidHom.range = ⊤ :=
    MonoidHom.range_eq_top.mpr (pglQuotientEquivCoordinateDG K).surjective
  rw [map_commutator_eq, hrange, Subgroup.map_bot] at h
  exact h

theorem coordinateDG_isMulCommutative (K : Type u) [Field K] [Finite K] :
    IsMulCommutative (CoordinateQuotientDG K) :=
  (commutator_eq_bot_iff _).mp (coordinateDG_commutator_eq_bot K)

theorem coordinateEG_secondDerived_eq_bot (K : Type u) [Field K] [Finite K] :
    Subgroup.derivedSeries (CoordinateQuotientEG K) 2 = ⊥ :=
  secondDerived_eq_bot_of_surjective (semilinearQuotientEquivCoordinateEG K).toMonoidHom
    (semilinearQuotientEquivCoordinateEG K).surjective
    (semilinearQuotient_secondDerived_eq_bot K)

theorem coordinateEG_solvable (K : Type u) [Field K] [Finite K] :
    Group.IsSolvable (CoordinateQuotientEG K) :=
  ⟨⟨2, coordinateEG_secondDerived_eq_bot K⟩⟩

end

end CFSG.ComponentClassification.CatalogueSchreierLinearTwo
