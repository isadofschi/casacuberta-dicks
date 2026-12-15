/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueSchreierLinearTwoProjectiveFormulas.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinates
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoGeneralLinear
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2AffineCoordinates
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

public section

namespace CFSG.ComponentClassification.CatalogueSchreierLinearTwo

noncomputable section

open CFSG.GorensteinWalter Matrix Projectivization

universe u

@[expose] def coordinateGLAction (K : Type u) [Field K] :
    Matrix.GeneralLinearGroup (Fin 2) K →* Equiv.Perm (Omega K) :=
  (coordinatePGLAction K).comp Matrix.ProjGenLinGroup.mk

theorem coordinateGLAction_finite (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin 2) K) (x : K)
    (hden : A.val 1 0 * x + A.val 1 1 ≠ 0) :
    coordinateGLAction K A (some x) =
      some ((A.val 0 0 * x + A.val 0 1) / (A.val 1 0 * x + A.val 1 1)) := by
  apply (coordinateEquiv K).injective
  change coordinateEquiv K (coordinatePGLAction K (Matrix.ProjGenLinGroup.mk A) (some x)) = _
  rw [coordinatePGLAction_point, coordinateEquiv_some, coordinateEquiv_some,
    psl2AffinePoint, psl2AffinePoint, Projectivization.PGL.mk_smul_mk,
    Projectivization.mk_eq_mk_iff']
  refine ⟨A.val 1 0 * x + A.val 1 1, ?_⟩
  change (A.val 1 0 * x + A.val 1 1) •
    (![(A.val 0 0 * x + A.val 0 1) / (A.val 1 0 * x + A.val 1 1), 1] : Fin 2 → K) =
      A.val *ᵥ ![x, 1]
  ext i
  fin_cases i <;> simp [Matrix.mulVec, Matrix.vecHead, Matrix.vecTail, mul_div_cancel₀ _ hden]

theorem coordinateGLAction_finite_denominator_zero (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin 2) K) (x : K)
    (hden : A.val 1 0 * x + A.val 1 1 = 0) :
    coordinateGLAction K A (some x) = none := by
  apply (coordinateEquiv K).injective
  change coordinateEquiv K (coordinatePGLAction K (Matrix.ProjGenLinGroup.mk A) (some x)) = _
  rw [coordinatePGLAction_point, coordinateEquiv_some, coordinateEquiv_none,
    psl2AffinePoint, psl2ProjectiveInfinity, Projectivization.PGL.mk_smul_mk,
    Projectivization.mk_eq_mk_iff']
  refine ⟨A.val 0 0 * x + A.val 0 1, ?_⟩
  change (A.val 0 0 * x + A.val 0 1) • (![1, 0] : Fin 2 → K) = A.val *ᵥ ![x, 1]
  ext i
  fin_cases i <;> simp [Matrix.mulVec, Matrix.vecHead, Matrix.vecTail, hden]

theorem coordinateGLAction_infinity (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin 2) K) (hc : A.val 1 0 ≠ 0) :
    coordinateGLAction K A none = some (A.val 0 0 / A.val 1 0) := by
  apply (coordinateEquiv K).injective
  change coordinateEquiv K (coordinatePGLAction K (Matrix.ProjGenLinGroup.mk A) none) = _
  rw [coordinatePGLAction_point, coordinateEquiv_none, coordinateEquiv_some,
    psl2ProjectiveInfinity, psl2AffinePoint, Projectivization.PGL.mk_smul_mk,
    Projectivization.mk_eq_mk_iff']
  refine ⟨A.val 1 0, ?_⟩
  change A.val 1 0 • (![A.val 0 0 / A.val 1 0, 1] : Fin 2 → K) = A.val *ᵥ ![1, 0]
  ext i
  fin_cases i <;> simp [Matrix.mulVec, Matrix.vecHead, Matrix.vecTail, mul_div_cancel₀ _ hc]

theorem coordinateGLAction_infinity_lower_left_zero (K : Type u) [Field K]
    (A : Matrix.GeneralLinearGroup (Fin 2) K) (hc : A.val 1 0 = 0) :
    coordinateGLAction K A none = none := by
  apply (coordinateEquiv K).injective
  change coordinateEquiv K (coordinatePGLAction K (Matrix.ProjGenLinGroup.mk A) none) = _
  rw [coordinatePGLAction_point, coordinateEquiv_none,
    psl2ProjectiveInfinity, Projectivization.PGL.mk_smul_mk,
    Projectivization.mk_eq_mk_iff']
  refine ⟨A.val 0 0, ?_⟩
  change A.val 0 0 • (![1, 0] : Fin 2 → K) = A.val *ᵥ ![1, 0]
  ext i
  fin_cases i <;> simp [Matrix.mulVec, Matrix.vecHead, Matrix.vecTail, hc]

theorem coordinateGLAction_range (K : Type u) [Field K] :
    (coordinateGLAction K).range = coordinateD K := coordinateGLAction_range_eq_D K

theorem coordinateG_orbit_infinity (K : Type u) [Field K] (x : Omega K) :
    ∃ g : coordinateG K, (g : Equiv.Perm (Omega K)) none = x := by
  cases x with
  | none => exact ⟨1, rfl⟩
  | some a =>
    refine ⟨⟨translation K a * inversion K, (coordinateG K).mul_mem
      (Subgroup.subset_closure (Or.inl ⟨a, rfl⟩))
      (Subgroup.subset_closure (Or.inr rfl))⟩, ?_⟩
    simp

theorem coordinateG_transitive (K : Type u) [Field K] (x y : Omega K) :
    ∃ g : coordinateG K, (g : Equiv.Perm (Omega K)) x = y := by
  obtain ⟨a, ha⟩ := coordinateG_orbit_infinity K x
  obtain ⟨b, hb⟩ := coordinateG_orbit_infinity K y
  refine ⟨b * a⁻¹, ?_⟩
  change (b : Equiv.Perm (Omega K)) ((a : Equiv.Perm (Omega K))⁻¹ x) = y
  rw [← ha]
  simpa using hb

end

end CFSG.ComponentClassification.CatalogueSchreierLinearTwo
