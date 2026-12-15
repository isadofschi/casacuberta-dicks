/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueSchreierLinearTwoCoordinateSemilinear.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.GorensteinWalter.CatalogueSchreierLinearTwoNormalized
public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoAllFields
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinates
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoGeneralLinear
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2RootGroups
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
open scoped Pointwise

universe u

@[expose] def finiteFieldPrime (K : Type u) [Field K] [Finite K] : ℕ :=
  ringChar K

theorem finiteField_primePower (K : Type u) [Field K] [Finite K] :
    ∃ f : ℕ, Nat.Prime (ringChar K) ∧ Nat.card K = ringChar K ^ f := by
  let : Fintype K := Fintype.ofFinite K
  obtain ⟨f, hp, hcard⟩ := FiniteField.card K (ringChar K)
  exact ⟨f, hp, by simpa [Nat.card_eq_fintype_card] using hcard⟩

theorem finiteField_characteristic_prime (K : Type u) [Field K] [Finite K] :
    Nat.Prime (ringChar K) := (finiteField_primePower K).choose_spec.1

@[expose] def finiteFieldExponent (K : Type u) [Field K] [Finite K] : ℕ :=
  (finiteField_primePower K).choose

theorem finiteField_card_eq (K : Type u) [Field K] [Finite K] :
    Nat.card K = ringChar K ^ finiteFieldExponent K :=
  (finiteField_primePower K).choose_spec.2

@[expose] def coordinateAutAction (K : Type u) [Field K] [Finite K] :
    MulAut (PSL2 K) →* Equiv.Perm (Omega K) := by
  let : Fact (Nat.Prime (ringChar K)) := ⟨finiteField_characteristic_prime K⟩
  exact (coordinateEquiv K).symm.permCongrHom.toMonoidHom.comp
    (psl2MulAutProjectiveLine K (finiteField_card_eq K))

theorem coordinateAutAction_point (K : Type u) [Field K] [Finite K]
    (alpha : MulAut (PSL2 K)) (x : Omega K) :
    letI : Fact (Nat.Prime (ringChar K)) := ⟨finiteField_characteristic_prime K⟩
    coordinateEquiv K (coordinateAutAction K alpha x) =
      psl2MulAutProjectiveLine K (finiteField_card_eq K) alpha (coordinateEquiv K x) := by
  exact (coordinateEquiv K).apply_symm_apply _

@[expose] def coordinateSemilinearAction (K : Type u) [Field K] [Finite K] :
    PGammaL2 K →* Equiv.Perm (Omega K) :=
  (coordinateAutAction K).comp (semilinearAction K)

theorem coordinateSemilinearAction_inl (K : Type u) [Field K] [Finite K] (g : PGL2 K) :
    coordinateSemilinearAction K (SemidirectProduct.inl g) = coordinatePGLAction K g := by
  let : Fact (Nat.Prime (ringChar K)) := ⟨finiteField_characteristic_prime K⟩
  apply Equiv.ext
  intro x
  apply (coordinateEquiv K).injective
  change coordinateEquiv K (coordinateAutAction K (semilinearAction K (SemidirectProduct.inl g)) x) = _
  rw [semilinearAction_inl, coordinateAutAction_point, coordinatePGLAction_point,
    pglAction_projectiveLine]

theorem coordinateSemilinearAction_inr (K : Type u) [Field K] [Finite K]
    (sigma : K ≃+* K) :
    coordinateSemilinearAction K (SemidirectProduct.inr sigma) = fieldExtension K sigma := by
  let : Fact (Nat.Prime (ringChar K)) := ⟨finiteField_characteristic_prime K⟩
  apply Equiv.ext
  intro x
  apply (coordinateEquiv K).injective
  change coordinateEquiv K (coordinateAutAction K (semilinearAction K (SemidirectProduct.inr sigma)) x) = _
  rw [semilinearAction_inr, coordinateAutAction_point]
  cases x with
  | none =>
    simp only [coordinateEquiv_none, fieldExtension_none]
    exact fieldAut_projectiveLine_infinity K (finiteField_card_eq K) sigma
  | some x =>
    simp only [coordinateEquiv_some, fieldExtension_some]
    exact fieldAut_projectiveLine_affine K (finiteField_card_eq K) sigma x

theorem coordinateAutAction_injective (K : Type u) [Field K] [Finite K] :
    Function.Injective (coordinateAutAction K) := by
  let : Fact (Nat.Prime (ringChar K)) := ⟨finiteField_characteristic_prime K⟩
  exact (coordinateEquiv K).symm.permCongrHom.injective.comp
    (psl2MulAutProjectiveLine_injective K (finiteField_card_eq K))

theorem coordinateSemilinearAction_injective (K : Type u) [Field K] [Finite K] :
    Function.Injective (coordinateSemilinearAction K) :=
  (coordinateAutAction_injective K).comp (semilinearAction_injective K)

theorem coordinateD_le_E (K : Type u) [Field K] : coordinateD K ≤ coordinateE K := by
  intro g hg
  exact Subgroup.subset_closure (Or.inl hg)

theorem coordinateE_le_range (K : Type u) [Field K] [Finite K] :
    coordinateE K ≤ (coordinateSemilinearAction K).range := by
  apply (Subgroup.closure_le (coordinateSemilinearAction K).range).mpr
  intro g hg
  rcases hg with hg | ⟨sigma, rfl⟩
  · rw [← coordinatePGLAction_range_eq_D] at hg
    obtain ⟨h, rfl⟩ := hg
    exact ⟨SemidirectProduct.inl h, coordinateSemilinearAction_inl K h⟩
  · exact ⟨SemidirectProduct.inr sigma, coordinateSemilinearAction_inr K sigma⟩

theorem coordinateSemilinearAction_range_eq_E (K : Type u) [Field K] [Finite K] :
    (coordinateSemilinearAction K).range = coordinateE K := by
  apply le_antisymm _ (coordinateE_le_range K)
  rintro g ⟨h, rfl⟩
  rw [← SemidirectProduct.inl_left_mul_inr_right h, map_mul,
    coordinateSemilinearAction_inl, coordinateSemilinearAction_inr]
  apply (coordinateE K).mul_mem
  · apply coordinateD_le_E K
    rw [← coordinatePGLAction_range_eq_D]
    exact ⟨h.left, rfl⟩
  · exact Subgroup.subset_closure (Or.inr ⟨h.right, rfl⟩)

@[expose] def semilinearEquivCoordinateE (K : Type u) [Field K] [Finite K] :
    PGammaL2 K ≃* coordinateE K :=
  (MulEquiv.ofBijective (coordinateSemilinearAction K).rangeRestrict
    ⟨fun _ _ h => coordinateSemilinearAction_injective K (congrArg Subtype.val h),
      (coordinateSemilinearAction K).rangeRestrict_surjective⟩).trans
    (MulEquiv.subgroupCongr (coordinateSemilinearAction_range_eq_E K))

theorem semilinearEquivCoordinateE_coe (K : Type u) [Field K] [Finite K] (g : PGammaL2 K) :
    ((semilinearEquivCoordinateE K g : coordinateE K) : Equiv.Perm (Omega K)) =
      coordinateSemilinearAction K g := rfl

theorem semilinearPGLRange_map (K : Type u) [Field K] [Finite K] :
    (pGammaL2PGLRange K).map (semilinearEquivCoordinateE K).toMonoidHom =
      (coordinateD K).subgroupOf (coordinateE K) := by
  apply Subgroup.map_injective (coordinateE K).subtype_injective
  rw [Subgroup.map_map, Subgroup.subgroupOf_map_subtype]
  rw [show ((coordinateE K).subtype.comp (semilinearEquivCoordinateE K).toMonoidHom) =
    coordinateSemilinearAction K by rfl]
  rw [pGammaL2PGLRange, ← MonoidHom.range_comp]
  have hcomp : (coordinateSemilinearAction K).comp SemidirectProduct.inl =
      coordinatePGLAction K := by
    apply MonoidHom.ext
    intro g
    exact coordinateSemilinearAction_inl K g
  rw [hcomp, coordinatePGLAction_range_eq_D, inf_eq_left.mpr (coordinateD_le_E K)]

theorem semilinearPSLRange_map (K : Type u) [Field K] [Finite K] :
    (pGammaL2PSLRange K).map (semilinearEquivCoordinateE K).toMonoidHom =
      (coordinateG K).subgroupOf (coordinateE K) := by
  apply Subgroup.map_injective (coordinateE K).subtype_injective
  rw [Subgroup.map_map, Subgroup.subgroupOf_map_subtype]
  rw [show ((coordinateE K).subtype.comp (semilinearEquivCoordinateE K).toMonoidHom) =
    coordinateSemilinearAction K by rfl]
  rw [pGammaL2PSLRange, ← MonoidHom.range_comp]
  have hcomp : (coordinateSemilinearAction K).comp
      ((SemidirectProduct.inl : PGL2 K →* PGammaL2 K).comp
        Matrix.ProjectiveSpecialLinearGroup.toPGL) = coordinatePSLAction K := by
    ext g
    simp only [MonoidHom.comp_apply, coordinateSemilinearAction_inl, coordinatePGLAction_toPGL]
  rw [hcomp, coordinatePSLAction_range_eq_G,
    inf_eq_left.mpr ((coordinateG_le_D K).trans (coordinateD_le_E K))]

end

end CFSG.ComponentClassification.CatalogueSchreierLinearTwo
