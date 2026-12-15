/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/ReeRat.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellPoints
public import CFSG.Adapters.TauCetiExceptional.ReeAdHom
public import CFSG.Adapters.TauCetiExceptional.ReeAdjoint
public import CFSG.Adapters.TauCetiExceptional.ReeBasis
public import CFSG.Adapters.TauCetiExceptional.ReeConj
public import CFSG.Adapters.TauCetiExceptional.ReePoly
public import CFSG.Adapters.TauCetiExceptional.ReeVanish
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.Quasithin.Background.G2UCodes
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.QuadraticAlgebra.Defs
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.Domain
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.G2.ShortRoot.AdmissibleLattice
public import TauCeti.Algebra.Lie.G2.ShortRoot.IntegralToralClosure.Basic
public import TauCeti.Algebra.Lie.G2.ShortRoot.IntegralToralClosure.Generation
public import TauCeti.Algebra.Lie.G2.ShortRoot.PrimeField.PointsFunctor
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.LinearAlgebra.TensorProduct.Separation

public noncomputable section

namespace CFSG.TauCetiBridge.Ree

open CFSG.Blueprint.Chevalley CFSG.Quasithin.G2U CFSG.TauCetiBridge.BigCell TauCeti

variable {A : Type*} [CommRing A]

theorem tcE_inl_upper_aux (i : Fin 2) : ∀ p : Fin 7 × Fin 7, p.2 ≤ p.1 →
    tcE (.inl i) p.1 p.2 = 0 ∧ tcE2 (.inl i) p.1 p.2 = 0 := by
  fin_cases i <;> decide

theorem tcE_inr_lower_aux (i : Fin 2) : ∀ p : Fin 7 × Fin 7, p.1 ≤ p.2 →
    tcE (.inr i) p.1 p.2 = 0 ∧ tcE2 (.inr i) p.1 p.2 = 0 := by
  fin_cases i <;> decide

theorem tcE_inl_upper (i : Fin 2) (a b : Fin 7) (h : b ≤ a) :
    tcE (.inl i) a b = 0 ∧ tcE2 (.inl i) a b = 0 :=
  tcE_inl_upper_aux i (a, b) h

theorem tcE_inr_lower (i : Fin 2) (a b : Fin 7) (h : a ≤ b) :
    tcE (.inr i) a b = 0 ∧ tcE2 (.inr i) a b = 0 :=
  tcE_inr_lower_aux i (a, b) h

theorem det_rootPointMat (k : Fin 2 ⊕ Fin 2) (t : A) : (rootPointMat k t).det = 1 := by
  rw [rootPointMat_eq]
  rcases k with i | i
  · rw [Matrix.det_of_isUpperTriangular]
    · refine Finset.prod_eq_one fun a _ => ?_
      simp [(tcE_inl_upper i a a le_rfl).1, (tcE_inl_upper i a a le_rfl).2]
    · intro a b hba
      have hba' : b < a := hba
      simp [Matrix.one_apply_ne (ne_of_lt hba').symm, (tcE_inl_upper i a b hba'.le).1,
        (tcE_inl_upper i a b hba'.le).2]
  · rw [Matrix.det_of_isLowerTriangular]
    · refine Finset.prod_eq_one fun a _ => ?_
      simp [(tcE_inr_lower i a a le_rfl).1, (tcE_inr_lower i a a le_rfl).2]
    · intro a b hba
      have hab : a < b := hba
      simp [Matrix.one_apply_ne (ne_of_lt hab), (tcE_inr_lower i a b hab.le).1,
        (tcE_inr_lower i a b hab.le).2]

theorem det_eq_one_of_mem_ratRootGroup {s : Matrix.GeneralLinearGroup (Fin 7) ℚ}
    (hs : s ∈ ratRootGroup) : (s : Matrix (Fin 7) (Fin 7) ℚ).det = 1 := by
  have hle : ratRootGroup ≤ (Matrix.GeneralLinearGroup.det :
      Matrix.GeneralLinearGroup (Fin 7) ℚ →* ℚˣ).ker := by
    rw [ratRootGroup, Subgroup.closure_le]
    rintro _ ⟨k, t, rfl⟩
    rw [SetLike.mem_coe, MonoidHom.mem_ker]
    ext
    rw [Matrix.GeneralLinearGroup.val_det_apply, Units.val_one]
    exact det_rootPointMat k t
  have h := MonoidHom.mem_ker.1 (hle hs)
  rw [Units.ext_iff, Matrix.GeneralLinearGroup.val_det_apply] at h
  exact h

theorem ratRootGroup_le_normGroup : ratRootGroup ≤ normGroup ℚ := by
  rw [ratRootGroup, Subgroup.closure_le]
  rintro _ ⟨k, t, rfl⟩
  exact rootPoint_mem_normGroup k t

theorem adUnits_mem_adjointGroup
    {s : Matrix.GeneralLinearGroup (Fin 7) ℚ}
    (hs : s ∈ ratRootGroup) :
    adUnits ℚ ⟨s, ratRootGroup_le_normGroup hs⟩ ∈ adjointGroup .G2 ℚ := by
  have hle : ratRootGroup ≤ ((adjointGroup .G2 ℚ).comap (adUnits ℚ)).map
      (normGroup ℚ).subtype := by
    rw [ratRootGroup, Subgroup.closure_le]
    rintro _ ⟨k, t, rfl⟩
    refine ⟨⟨rootPoint k t, rootPoint_mem_normGroup k t⟩, ?_, rfl⟩
    change adUnits ℚ ⟨rootPoint k t, rootPoint_mem_normGroup k t⟩ ∈ adjointGroup .G2 ℚ
    rcases k with i | i
    · have e : adUnits ℚ ⟨rootPoint (.inl i) t, rootPoint_mem_normGroup _ t⟩ =
          xUnit .G2 ℚ (nodeMap i) t := Units.ext (by rw [coe_adUnits, adConj_rootPoint_inl]; rfl)
      rw [e]
      exact xUnit_mem_adjointGroup _ _
    · have e : adUnits ℚ ⟨rootPoint (.inr i) t, rootPoint_mem_normGroup _ t⟩ =
          yUnit .G2 ℚ (nodeMap i) t := Units.ext (by rw [coe_adUnits, adConj_rootPoint_inr]; rfl)
      rw [e]
      exact yUnit_mem_adjointGroup _ _
  obtain ⟨n, hn, hns⟩ := hle hs
  have e : n = ⟨s, ratRootGroup_le_normGroup hs⟩ := Subtype.ext hns
  rw [← e]
  exact hn

theorem evalMat_detPoly_ratRootGroup (s : Matrix.GeneralLinearGroup (Fin 7) ℚ)
    (hs : s ∈ ratRootGroup) : evalMat (s : Matrix (Fin 7) (Fin 7) ℚ) detPoly = 0 := by
  rw [evalMat_detPoly, det_eq_one_of_mem_ratRootGroup hs, sub_self]

theorem evalMat_normPoly_ratRootGroup (t : Fin 14) (r c : Fin 7)
    (s : Matrix.GeneralLinearGroup (Fin 7) ℚ) (hs : s ∈ ratRootGroup) :
    evalMat (s : Matrix (Fin 7) (Fin 7) ℚ) (normPoly t r c) = 0 := by
  rw [evalMat_normPoly, adjugate_eq_inv_of_det_eq_one s (det_eq_one_of_mem_ratRootGroup hs),
    ← ((ratRootGroup_le_normGroup hs t).1).eq_sum, sub_self, Matrix.zero_apply]

theorem evalMat_adPoly_ratRootGroup
    (P : MvPolynomial (Fin (nLab .G2) × Fin (nLab .G2)) ℤ)
    (hP : VanishesOnRat .G2 P) (s : Matrix.GeneralLinearGroup (Fin 7) ℚ)
    (hs : s ∈ ratRootGroup) : evalMat (s : Matrix (Fin 7) (Fin 7) ℚ) (adPoly P) = 0 := by
  rw [evalMat_adPoly, adjugate_eq_inv_of_det_eq_one s (det_eq_one_of_mem_ratRootGroup hs)]
  have h := hP _ (adUnits_mem_adjointGroup hs)
  rwa [coe_adUnits] at h

end CFSG.TauCetiBridge.Ree
