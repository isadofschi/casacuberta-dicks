/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueSchreierLinearTwoProjective.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.GorensteinWalter.CatalogueSchreierLinearTwoNormalized
public import CFSG.Assembly.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinates
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2AffineCoordinates
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Contragredient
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
open scoped Pointwise

universe u

@[expose] def scalarCenter (K : Type u) [Field K] :
    Subgroup (Matrix.SpecialLinearGroup (Fin 2) K) where
  carrier := {A | ∃ s : Kˣ, s ^ 2 = 1 ∧
    (A : Matrix (Fin 2) (Fin 2) K) = Matrix.scalar (Fin 2) (s : K)}
  one_mem' := ⟨1, by simp, by simp⟩
  mul_mem' := by
    rintro A B ⟨s, hs, hA⟩ ⟨t, ht, hB⟩
    refine ⟨s * t, by simp [mul_pow, hs, ht], ?_⟩
    simp only [Matrix.SpecialLinearGroup.coe_mul, hA, hB, Units.val_mul,
      ← map_mul (Matrix.scalar (Fin 2))]
  inv_mem' := by
    rintro A ⟨s, hs, hA⟩
    refine ⟨s⁻¹, by simp [inv_pow, hs], ?_⟩
    have hsInv : (s : K) = (s : K)⁻¹ := by
      have hs2 : (s : K) * (s : K) = 1 := by simpa [pow_two] using congrArg Units.val hs
      exact eq_inv_of_mul_eq_one_left hs2
    rw [Matrix.SpecialLinearGroup.SL2_inv_expl]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hA, Matrix.scalar_apply]
    all_goals exact hsInv

theorem scalarCenter_eq_center (K : Type u) [Field K] :
    scalarCenter K = Subgroup.center (Matrix.SpecialLinearGroup (Fin 2) K) := by
  ext A
  constructor
  · rintro ⟨s, hs, hA⟩
    apply Matrix.SpecialLinearGroup.mem_center_iff.mpr
    refine ⟨(s : K), ?_, hA.symm⟩
    simpa using congrArg Units.val hs
  · intro hA
    obtain ⟨s, hs, hscalar⟩ := Matrix.SpecialLinearGroup.mem_center_iff.mp hA
    have hs' : s ^ 2 = 1 := by simpa using hs
    have hs0 : s ≠ 0 := by
      intro h
      simp [h] at hs'
    refine ⟨Units.mk0 s hs0, ?_, hscalar.symm⟩
    apply Units.ext
    exact hs'

noncomputable instance scalarCenterNormal (K : Type u) [Field K] :
    (scalarCenter K).Normal := by rw [scalarCenter_eq_center]; infer_instance

abbrev ProjectiveQuotient (K : Type u) [Field K] :=
  Matrix.SpecialLinearGroup (Fin 2) K ⧸ scalarCenter K

@[expose] def projectiveQuotientEquivPSL (K : Type u) [Field K] :
    ProjectiveQuotient K ≃* PSL2 K :=
  QuotientGroup.quotientMulEquivOfEq (scalarCenter_eq_center K)

theorem weyl_smul_zero (K : Type u) [Field K] :
    psl2SymplecticElement K • psl2ProjectiveZero K = psl2ProjectiveInfinity K := by
  rw [psl2SymplecticElement_eq_mk]
  change sl2SymplecticMatrix K • psl2ProjectiveZero K = psl2ProjectiveInfinity K
  rw [psl2ProjectiveZero, psl2ProjectiveInfinity, Projectivization.smul_mk,
    Projectivization.mk_eq_mk_iff']
  refine ⟨-1, ?_⟩
  change (-1 : K) • (![1, 0] : Fin 2 → K) =
    (sl2SymplecticMatrix K).val *ᵥ ![0, 1]
  ext i
  fin_cases i <;> simp [sl2SymplecticMatrix, Matrix.mulVec]

theorem weyl_smul_affine (K : Type u) [Field K] (x : K) (hx : x ≠ 0) :
    psl2SymplecticElement K • psl2AffinePoint K x = psl2AffinePoint K (-x⁻¹) := by
  rw [psl2SymplecticElement_eq_mk]
  change sl2SymplecticMatrix K • psl2AffinePoint K x = psl2AffinePoint K (-x⁻¹)
  rw [psl2AffinePoint, psl2AffinePoint, Projectivization.smul_mk,
    Projectivization.mk_eq_mk_iff']
  refine ⟨x, ?_⟩
  change x • (![-x⁻¹, 1] : Fin 2 → K) = (sl2SymplecticMatrix K).val *ᵥ ![x, 1]
  ext i
  fin_cases i <;> simp [sl2SymplecticMatrix, Matrix.mulVec, hx]

theorem coordinatePSLAction_upper (K : Type u) [Field K] (b : K) :
    coordinatePSLAction K (psl2QuotientMap K (sl2UpperUnipotent b)) = translation K b := by
  apply Equiv.ext
  intro x
  apply (coordinateEquiv K).injective
  rw [coordinatePSLAction_point]
  cases x with
  | none =>
    simp only [coordinateEquiv_none, translation_none]
    apply MulAction.mem_stabilizer_iff.mp
    exact psl2UpperUnipotent_le_borel
      ((mem_psl2UpperUnipotentSubgroup_iff _).mpr ⟨b, rfl⟩)
  | some x => simp

theorem coordinatePSLAction_weyl (K : Type u) [Field K] :
    coordinatePSLAction K (psl2SymplecticElement K) = inversion K := by
  apply Equiv.ext
  intro x
  apply (coordinateEquiv K).injective
  rw [coordinatePSLAction_point]
  cases x with
  | none => simpa using weyl_smul_infinity K
  | some x =>
    by_cases hx : x = 0
    · subst x
      simpa using weyl_smul_zero K
    · rw [coordinateEquiv_some, inversion_nonzero K x hx, coordinateEquiv_some]
      exact weyl_smul_affine K x hx

theorem coordinateG_le_range (K : Type u) [Field K] :
    coordinateG K ≤ (coordinatePSLAction K).range := by
  apply (Subgroup.closure_le (coordinatePSLAction K).range).mpr
  intro x hx
  rcases hx with ⟨b, rfl⟩ | hx
  · exact ⟨psl2QuotientMap K (sl2UpperUnipotent b), coordinatePSLAction_upper K b⟩
  · have h : x = inversion K := Set.mem_singleton_iff.mp hx
    rw [h]
    exact ⟨psl2SymplecticElement K, coordinatePSLAction_weyl K⟩

private theorem upper_eq_transvection (K : Type u) [Field K] (b : K) :
    sl2UpperUnipotent b = Matrix.SpecialLinearGroup.transvection
      (show (0 : Fin 2) ≠ 1 by decide) b := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sl2UpperUnipotent, Matrix.SpecialLinearGroup.transvection_coe]

private theorem lower_eq_weyl_upper (K : Type u) [Field K] (b : K) :
    Matrix.SpecialLinearGroup.transvection (show (1 : Fin 2) ≠ 0 by decide) b =
      sl2SymplecticMatrix K * sl2UpperUnipotent (-b) * (sl2SymplecticMatrix K)⁻¹ := by
  rw [Matrix.SpecialLinearGroup.SL2_inv_expl]
  apply Subtype.ext
  change (1 : Matrix (Fin 2) (Fin 2) K) + Matrix.single 1 0 b =
    ((sl2SymplecticMatrix K).val * (sl2UpperUnipotent (-b)).val) *
      !![(sl2SymplecticMatrix K).val 1 1, -(sl2SymplecticMatrix K).val 0 1;
        -(sl2SymplecticMatrix K).val 1 0, (sl2SymplecticMatrix K).val 0 0]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sl2UpperUnipotent, sl2SymplecticMatrix, Matrix.mul_apply, Fin.sum_univ_two]

theorem coordinatePSLAction_range_eq_G (K : Type u) [Field K] :
    (coordinatePSLAction K).range = coordinateG K := by
  apply le_antisymm _ (coordinateG_le_range K)
  rintro x ⟨g, rfl⟩
  obtain ⟨A, rfl⟩ := psl2QuotientMap_surjective g
  apply Matrix.SL2.transvection_induction
    (fun A => coordinatePSLAction K (psl2QuotientMap K A) ∈ coordinateG K)
  · intro i j hij b
    have hupper (c : K) : coordinatePSLAction K (psl2QuotientMap K (sl2UpperUnipotent c)) ∈
        coordinateG K := by
      rw [coordinatePSLAction_upper]
      exact Subgroup.subset_closure (Or.inl ⟨c, rfl⟩)
    have hweyl : coordinatePSLAction K (psl2QuotientMap K (sl2SymplecticMatrix K)) ∈
        coordinateG K := by
      change coordinatePSLAction K (psl2SymplecticElement K) ∈ _
      rw [coordinatePSLAction_weyl]
      exact Subgroup.subset_closure (Or.inr rfl)
    fin_cases i <;> fin_cases j
    · exact (hij rfl).elim
    · rw [← upper_eq_transvection]
      exact hupper b
    · rw [lower_eq_weyl_upper, map_mul, map_mul, map_inv,
        map_mul, map_mul, map_inv]
      exact (coordinateG K).mul_mem ((coordinateG K).mul_mem hweyl (hupper (-b)))
        ((coordinateG K).inv_mem hweyl)
    · exact (hij rfl).elim
  · intro A B hA hB
    rw [map_mul, map_mul]
    exact (coordinateG K).mul_mem hA hB

@[expose] def pslEquivCoordinateG (K : Type u) [Field K] : PSL2 K ≃* coordinateG K :=
  (MulEquiv.ofBijective (coordinatePSLAction K).rangeRestrict
    ⟨fun _ _ h => coordinatePSLAction_injective K (congrArg Subtype.val h),
      (coordinatePSLAction K).rangeRestrict_surjective⟩).trans
    (MulEquiv.subgroupCongr (coordinatePSLAction_range_eq_G K))

@[expose] def projectiveQuotientEquivCoordinateG (K : Type u) [Field K] :
    ProjectiveQuotient K ≃* coordinateG K :=
  (projectiveQuotientEquivPSL K).trans (pslEquivCoordinateG K)

end

end CFSG.ComponentClassification.CatalogueSchreierLinearTwo
