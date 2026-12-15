/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ClassicalInvolution/Generic/SL2Anticommute.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.ClassicalInvolution.GenericLocal.WLemma
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearInnerParameters
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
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
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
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
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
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
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.Span.Defs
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
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.ClassicalInvolution.Generic

open scoped MatrixGroups
open Matrix CFSG.ComponentClassification.CatalogueBHigherLinearAction

variable {F : Type*} [Field F]

theorem sl_ext {s t : SL(2, F)} (h : (s : Matrix (Fin 2) (Fin 2) F) = t) : s = t :=
  Matrix.SpecialLinearGroup.ext _ _ fun i j => congrFun (congrFun h i) j

private def elemU : SL(2, F) := ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two_of]⟩

private def elemL : SL(2, F) := ⟨!![1, 0; 1, 1], by simp [Matrix.det_fin_two_of]⟩

theorem exists_scalar_of_comm_sl2 (B : Matrix (Fin 2) (Fin 2) F)
    (h : ∀ s : SL(2, F), B * (s : Matrix (Fin 2) (Fin 2) F) = (s : Matrix (Fin 2) (Fin 2) F) * B) :
    ∃ c : F, B = Matrix.scalar (Fin 2) c := by
  have hU := h elemU
  have hL := h elemL
  have e1 := congrFun (congrFun hU 0) 0
  have e2 := congrFun (congrFun hU 0) 1
  have e3 := congrFun (congrFun hL 0) 0
  have e4 := congrFun (congrFun hL 0) 1
  simp [elemU, elemL, Matrix.mul_apply, Fin.sum_univ_two] at e1 e2 e3 e4
  refine ⟨B 0 0, ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.scalar_apply] <;> grind

theorem slConj_eq_iff (A : GL (Fin 2) F) (s t : SL(2, F)) :
    slConjugation 2 F A s = t ↔
      A.val * (s : Matrix (Fin 2) (Fin 2) F) = (t : Matrix (Fin 2) (Fin 2) F) * A.val := by
  constructor
  · intro h
    have h' := congrArg (fun x : SL(2, F) => (x : Matrix (Fin 2) (Fin 2) F)) h
    simp only [slConjugation_matrix] at h'
    rw [← h', Matrix.mul_assoc, Matrix.mul_assoc, Units.inv_mul, Matrix.mul_one]
  · intro h
    apply sl_ext
    rw [slConjugation_matrix, h, Matrix.mul_assoc, Units.mul_inv, Matrix.mul_one]

theorem coe_mul_neg_one (w : SL(2, F)) :
    ((w * (-1) : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = -(w : Matrix (Fin 2) (Fin 2) F) := by
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_neg,
    Matrix.SpecialLinearGroup.coe_one, mul_neg, mul_one]

theorem mul_neg_one_comm (w : SL(2, F)) : w * (-1) = (-1) * w := by
  apply sl_ext
  rw [coe_mul_neg_one, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_neg,
    Matrix.SpecialLinearGroup.coe_one, neg_mul, one_mul]

theorem neg_one_inv : ((-1 : SL(2, F)))⁻¹ = -1 := by
  apply inv_eq_of_mul_eq_one_right
  apply sl_ext
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_neg,
    Matrix.SpecialLinearGroup.coe_one, neg_mul, mul_neg, neg_neg, one_mul]

theorem centralizer_form_aux {F : Type*} [Field F] (h2 : (2 : F) ≠ 0) (a b e : F)
    (hnsc : ¬ (b = 0 ∧ e = 0 ∧ a = 0))
    (M : Matrix (Fin 2) (Fin 2) F)
    (hM : (!![a, b; e, -a] : Matrix (Fin 2) (Fin 2) F) * M = M * !![a, b; e, -a]) :
    ∃ x y : F, M = x • (1 : Matrix (Fin 2) (Fin 2) F) + y • (!![a, b; e, -a] : Matrix (Fin 2) (Fin 2) F) := by
  have e00 := congrFun (congrFun hM 0) 0
  have e01 := congrFun (congrFun hM 0) 1
  have e10 := congrFun (congrFun hM 1) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two] at e00 e01 e10
  have E1 : b * M 1 0 = M 0 1 * e := by linear_combination e00
  have E2 : 2 * a * M 0 1 = b * (M 0 0 - M 1 1) := by linear_combination e01
  have E3 : e * (M 0 0 - M 1 1) = 2 * a * M 1 0 := by linear_combination e10
  by_cases hb : b = 0
  · by_cases he : e = 0
    · have ha : a ≠ 0 := fun ha => hnsc ⟨hb, he, ha⟩
      have hq : M 0 1 = 0 := by
        have : 2 * a * M 0 1 = 0 := by rw [E2, hb]; ring
        exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h2 ha)
      have hr : M 1 0 = 0 := by
        have : 2 * a * M 1 0 = 0 := by rw [← E3, he]; ring
        exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h2 ha)
      refine ⟨(M 0 0 + M 1 1) / 2, (M 0 0 - M 1 1) / (2 * a), ?_⟩
      ext i j
      fin_cases i <;> fin_cases j
      · simp [hb, he]; field_simp; ring
      · simp [hb, he, hq]
      · simp [hb, he, hr]
      · simp [hb, he]; field_simp; ring
    · have hq : M 0 1 = 0 := by
        have : M 0 1 * e = 0 := by rw [← E1, hb]; ring
        exact (mul_eq_zero.mp this).resolve_right he
      refine ⟨M 0 0 - M 1 0 / e * a, M 1 0 / e, ?_⟩
      ext i j
      fin_cases i <;> fin_cases j
      · simp
      · simp [hb, hq]
      · simp; field_simp
      · simp; field_simp; linear_combination (-1 : F) * E3
  · refine ⟨M 0 0 - M 0 1 / b * a, M 0 1 / b, ?_⟩
    ext i j
    fin_cases i <;> fin_cases j
    · simp
    · simp; field_simp
    · simp; field_simp; linear_combination E1
    · simp; field_simp; linear_combination E2

structure IsInvolDiag (A : GL (Fin 2) F) : Prop where
  sq : ∀ s : SL(2, F), slConjugation 2 F A (slConjugation 2 F A s) = s
  ne : ∃ s : SL(2, F), slConjugation 2 F A s ≠ s

namespace IsInvolDiag

variable {A : GL (Fin 2) F}

theorem sq_scalar (h : IsInvolDiag A) :
    ∃ c : F, c ≠ 0 ∧ A.val * A.val = Matrix.scalar (Fin 2) c := by
  have hcomm : ∀ s : SL(2, F), (A.val * A.val) * (s : Matrix (Fin 2) (Fin 2) F) =
      (s : Matrix (Fin 2) (Fin 2) F) * (A.val * A.val) := by
    intro s
    have h1 := (slConj_eq_iff A s (slConjugation 2 F A s)).mp rfl
    have h2 := (slConj_eq_iff A (slConjugation 2 F A s) s).mp (h.sq s)
    calc A.val * A.val * (s : Matrix (Fin 2) (Fin 2) F)
        = A.val * (A.val * (s : Matrix (Fin 2) (Fin 2) F)) := Matrix.mul_assoc _ _ _
      _ = A.val * ((slConjugation 2 F A s : Matrix (Fin 2) (Fin 2) F) * A.val) := by rw [h1]
      _ = (A.val * (slConjugation 2 F A s : Matrix (Fin 2) (Fin 2) F)) * A.val :=
          (Matrix.mul_assoc _ _ _).symm
      _ = ((s : Matrix (Fin 2) (Fin 2) F) * A.val) * A.val := by rw [h2]
      _ = (s : Matrix (Fin 2) (Fin 2) F) * (A.val * A.val) := Matrix.mul_assoc _ _ _
  obtain ⟨c, hc⟩ := exists_scalar_of_comm_sl2 _ hcomm
  refine ⟨c, ?_, hc⟩
  rintro rfl
  have h0 : A.val * A.val = 0 := by rw [hc]; simp
  have h1 : (1 : Matrix (Fin 2) (Fin 2) F) = 0 := by
    have hu : (A * A * (A⁻¹ * A⁻¹) : (Matrix (Fin 2) (Fin 2) F)ˣ) = 1 := by group
    have hv := congrArg Units.val hu
    rw [Units.val_mul, Units.val_mul, Units.val_mul, h0, Matrix.zero_mul] at hv
    exact hv.symm
  exact one_ne_zero (congrFun (congrFun h1 0) 0)

theorem not_scalar (h : IsInvolDiag A) (k : F) : A.val ≠ Matrix.scalar (Fin 2) k := by
  intro hk
  obtain ⟨s, hs⟩ := h.ne
  apply hs
  rw [slConj_eq_iff, hk]
  exact (Matrix.scalar_commute k (fun _ => Commute.all _ _) _).eq

theorem entries (h : IsInvolDiag A) :
    ∃ a b e c : F, c ≠ 0 ∧ A.val = !![a, b; e, -a] ∧ a ^ 2 + b * e = c ∧
      A.val * A.val = Matrix.scalar (Fin 2) c := by
  obtain ⟨c, hc0, hc⟩ := h.sq_scalar
  have h00 : A.val 0 0 * A.val 0 0 + A.val 0 1 * A.val 1 0 = c := by
    simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hc 0) 0
  have h01 : A.val 0 0 * A.val 0 1 + A.val 0 1 * A.val 1 1 = 0 := by
    simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hc 0) 1
  have h10 : A.val 1 0 * A.val 0 0 + A.val 1 1 * A.val 1 0 = 0 := by
    simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hc 1) 0
  have h11 : A.val 1 0 * A.val 0 1 + A.val 1 1 * A.val 1 1 = c := by
    simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hc 1) 1
  have htr : A.val 1 1 = -A.val 0 0 := by
    by_contra hne
    have hsum : A.val 0 0 + A.val 1 1 ≠ 0 := by
      intro h0
      apply hne
      linear_combination h0
    have hb : A.val 0 1 = 0 := by
      have : A.val 0 1 * (A.val 0 0 + A.val 1 1) = 0 := by linear_combination h01
      exact (mul_eq_zero.mp this).resolve_right hsum
    have he : A.val 1 0 = 0 := by
      have : A.val 1 0 * (A.val 0 0 + A.val 1 1) = 0 := by linear_combination h10
      exact (mul_eq_zero.mp this).resolve_right hsum
    have hdiag : A.val 0 0 = A.val 1 1 := by
      have : (A.val 0 0 - A.val 1 1) * (A.val 0 0 + A.val 1 1) = 0 := by
        rw [hb, he] at h00 h11
        linear_combination h00 - h11
      exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hsum)
    apply h.not_scalar (A.val 0 0)
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.scalar_apply, hb, he, ← hdiag]
  refine ⟨A.val 0 0, A.val 0 1, A.val 1 0, c, hc0, ?_, ?_, hc⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [htr]
  · linear_combination h00

theorem exists_comm_eq (h : IsInvolDiag A) (h2 : (2 : F) ≠ 0) (M : Matrix (Fin 2) (Fin 2) F)
    (hM : A.val * M = M * A.val) :
    ∃ x y : F, M = x • (1 : Matrix (Fin 2) (Fin 2) F) + y • A.val := by
  obtain ⟨a, b, e, c, hc0, hA, hac, -⟩ := h.entries
  rw [hA] at hM ⊢
  refine centralizer_form_aux h2 a b e ?_ M hM
  rintro ⟨hb, he, ha⟩
  apply h.not_scalar 0
  rw [hA, hb, he, ha]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

theorem anticomm_matrix {s : SL(2, F)} (hs : slConjugation 2 F A s = s * (-1)) :
    A.val * (s : Matrix (Fin 2) (Fin 2) F) = -((s : Matrix (Fin 2) (Fin 2) F) * A.val) := by
  have := (slConj_eq_iff A s (s * (-1))).mp hs
  rw [coe_mul_neg_one, neg_mul] at this
  exact this

theorem ne_of_anticomm (hneg : (-1 : SL(2, F)) ≠ 1) {s : SL(2, F)}
    (hs : slConjugation 2 F A s = s * (-1)) : slConjugation 2 F A s ≠ s := by
  intro h
  rw [h] at hs
  exact hneg (mul_left_cancel (a := s) (by simpa using hs.symm))

theorem sq_eq_neg_one (h2 : (2 : F) ≠ 0) {s : SL(2, F)}
    (hs : slConjugation 2 F A s = s * (-1)) : s * s = -1 := by
  have hA := anticomm_matrix hs
  have htr : Matrix.trace (s : Matrix (Fin 2) (Fin 2) F) = 0 := by
    have hconj : A.val * (s : Matrix (Fin 2) (Fin 2) F) * (A⁻¹).val = -(s : Matrix (Fin 2) (Fin 2) F) := by
      rw [hA, Matrix.neg_mul, Matrix.mul_assoc, Units.mul_inv, Matrix.mul_one]
    have := Matrix.trace_units_conj A (s : Matrix (Fin 2) (Fin 2) F)
    rw [hconj, Matrix.trace_neg] at this
    have h22 : (2 : F) * Matrix.trace (s : Matrix (Fin 2) (Fin 2) F) = 0 := by
      linear_combination -this
    exact (mul_eq_zero.mp h22).resolve_left h2
  have hdet := s.2
  rw [Matrix.det_fin_two] at hdet
  have htr' : (s : Matrix (Fin 2) (Fin 2) F) 0 0 + (s : Matrix (Fin 2) (Fin 2) F) 1 1 = 0 := by
    simpa [Matrix.trace_fin_two] using htr
  apply sl_ext
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_neg,
    Matrix.SpecialLinearGroup.coe_one]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> grind

theorem mul_inv_eq_inv (h : IsInvolDiag A) (h2 : (2 : F) ≠ 0) {s k : SL(2, F)}
    (hs : slConjugation 2 F A s = s * (-1)) (hk : slConjugation 2 F A k = k) :
    s * k * s⁻¹ = k⁻¹ := by
  have hAs := anticomm_matrix hs
  have hAk : A.val * (k : Matrix (Fin 2) (Fin 2) F) = (k : Matrix (Fin 2) (Fin 2) F) * A.val :=
    (slConj_eq_iff A k k).mp hk
  obtain ⟨x, y, hxy⟩ := h.exists_comm_eq h2 _ hAk
  obtain ⟨a, b, e, c, hc0, hA, hac, hAA⟩ := h.entries
  have hsA : (s : Matrix (Fin 2) (Fin 2) F) * A.val = -(A.val * (s : Matrix (Fin 2) (Fin 2) F)) := by
    rw [hAs, neg_neg]
  have hdet : x ^ 2 - c * y ^ 2 = 1 := by
    have hd := k.2
    rw [hxy, hA, Matrix.det_fin_two] at hd
    simp at hd
    linear_combination hd + y ^ 2 * hac
  have hsk : (s : Matrix (Fin 2) (Fin 2) F) * (k : Matrix (Fin 2) (Fin 2) F) =
      (x • (1 : Matrix (Fin 2) (Fin 2) F) - y • A.val) * (s : Matrix (Fin 2) (Fin 2) F) := by
    rw [hxy]
    simp only [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_one, Matrix.sub_mul, Matrix.smul_mul,
      Matrix.one_mul, hsA, smul_neg]
    abel
  have hKk : (x • (1 : Matrix (Fin 2) (Fin 2) F) - y • A.val) * (k : Matrix (Fin 2) (Fin 2) F) = 1 := by
    rw [hxy, hA]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> grind
  have h1 : ((s * k * s⁻¹ : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) =
      x • (1 : Matrix (Fin 2) (Fin 2) F) - y • A.val := by
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul, hsk,
      Matrix.mul_assoc, ← Matrix.SpecialLinearGroup.coe_mul, mul_inv_cancel,
      Matrix.SpecialLinearGroup.coe_one, Matrix.mul_one]
  have h2 : (s * k * s⁻¹) * k = 1 := by
    apply sl_ext
    rw [Matrix.SpecialLinearGroup.coe_mul, h1, hKk, Matrix.SpecialLinearGroup.coe_one]
  exact eq_inv_of_mul_eq_one_left h2

theorem fixed_of_anticomm_inv_mul {s t : SL(2, F)}
    (hs : slConjugation 2 F A s = s * (-1)) (ht : slConjugation 2 F A t = t * (-1)) :
    slConjugation 2 F A (s⁻¹ * t) = s⁻¹ * t := by
  rw [map_mul, map_inv, hs, ht, _root_.mul_inv_rev, neg_one_inv]
  apply sl_ext
  simp only [Matrix.SpecialLinearGroup.coe_mul, neg_mul, mul_neg, one_mul, mul_one, neg_neg]

theorem exists_anticomm [Finite F] (h : IsInvolDiag A) (hodd : Odd (Nat.card F))
    (h5 : 5 ≤ Nat.card F) : ∃ w : SL(2, F), slConjugation 2 F A w = w * (-1) := by
  refine CFSG.ClassicalInvolution.w_lemma hodd h5 (slConjugation 2 F A) ?_ ?_
  · exact MulEquiv.ext fun s => h.sq s
  · intro h1
    obtain ⟨s, hs⟩ := h.ne
    exact hs (by rw [h1]; rfl)

end IsInvolDiag

end CFSG.ClassicalInvolution.Generic
