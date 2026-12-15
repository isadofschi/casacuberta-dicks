/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartOne/KF4/ShortA2Native.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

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
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.PartOne.KF4.ShortA2Data
public import CFSG.RankThree.PartOne.KF4.StrNative
public import CFSG.RankThree.PartOne.KF4.Strings
public import CFSG.RankThree.PartOne.KF4.SymSquare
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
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
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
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
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.RankThree.PartOne.KF4

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley Matrix
open scoped Pointwise

section Mats

variable {K : Type} [Field K]

theorem f4Short_str : ∀ k : Fin 6, ∀ i : Fin Tag.F4.rank, (i = f4Index 2 ∨ i = f4Index 3) →
    stringUp Tag.F4 i (f4ShortWeight k) = f4StrUp i (f4ShortWeight k) ∧
      stringDown Tag.F4 i (f4ShortWeight k) = f4StrDown i (f4ShortWeight k) := by
  intro k i hi
  have hroot : IsRoot Tag.F4 (f4ShortWeight k) := f4Short_data.isRoot k
  have hne := f4Short_data.ne_single k i ((mem_f4ShortSupport i).2 hi)
  exact stringUp_down_F4 i hroot hne.1 hne.2

@[expose] def f4ShortX3 (t : K) : Matrix (Fin 6) (Fin 6) K :=
  !![1, 0, 0, 0, 0, 0;
     0, 1, t, 0, 0, 0;
     0, 0, 1, 0, 0, 0;
     0, 0, 0, 1, 2*t, t^2;
     0, 0, 0, 0, 1, t;
     0, 0, 0, 0, 0, 1]

theorem f4Short_x3_up (b : Fin 6) :
    stringUp Tag.F4 (f4Index 2) (f4ShortWeight b) = (![0, 0, 1, 0, 1, 2] : Fin 6 → ℕ) b := by
  rw [(f4Short_str b _ (Or.inl rfl)).1]
  fin_cases b <;> decide +kernel

theorem f4Short_x3_down (b : Fin 6) :
    stringDown Tag.F4 (f4Index 2) (f4ShortWeight b) = (![0, 1, 0, 2, 1, 0] : Fin 6 → ℕ) b := by
  rw [(f4Short_str b _ (Or.inl rfl)).2]
  fin_cases b <;> decide +kernel

theorem f4Short_x3_cols (t : K) (b : Fin 6) :
    xOp Tag.F4 K (f4Index 2) t (f4Short_data.vec K b) =
      ∑ a, f4ShortX3 t a b • f4Short_data.vec K a := by
  match b with
  | 0 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 0 0 0
        (by rw [f4Short_x3_up]; rfl) (by rw [f4Short_x3_down]; rfl)
        ![0] (by decide +kernel)]
    simp [f4ShortX3, Fin.sum_univ_succ]
  | 1 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 1 0 1
        (by rw [f4Short_x3_up]; rfl) (by rw [f4Short_x3_down]; rfl)
        ![1] (by decide +kernel)]
    simp [f4ShortX3, Fin.sum_univ_succ]
  | 2 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 2 1 0
        (by rw [f4Short_x3_up]; rfl) (by rw [f4Short_x3_down]; rfl)
        ![2, 1] (by decide +kernel)]
    simp [f4ShortX3, Fin.sum_univ_succ]
    abel
  | 3 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 3 0 2
        (by rw [f4Short_x3_up]; rfl) (by rw [f4Short_x3_down]; rfl)
        ![3] (by decide +kernel)]
    simp [f4ShortX3, Fin.sum_univ_succ]
  | 4 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 4 1 1
        (by rw [f4Short_x3_up]; rfl) (by rw [f4Short_x3_down]; rfl)
        ![4, 3] (by decide +kernel)]
    simp [f4ShortX3, Fin.sum_univ_succ]
    abel
  | 5 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 5 2 0
        (by rw [f4Short_x3_up]; rfl) (by rw [f4Short_x3_down]; rfl)
        ![5, 4, 3] (by decide +kernel)]
    simp [f4ShortX3, Fin.sum_univ_succ]
    abel

theorem f4Short_Mat_x3 (t : K) :
    f4Short_data.Mat (xUnit Tag.F4 K (f4Index 2) t) = f4ShortX3 t :=
  f4Short_data.Mat_eq_of_col _ (fun b => by
    rw [coe_xUnit]
    exact f4Short_x3_cols t b)

@[expose] def f4ShortY3 (t : K) : Matrix (Fin 6) (Fin 6) K :=
  !![1, 0, 0, 0, 0, 0;
     0, 1, 0, 0, 0, 0;
     0, t, 1, 0, 0, 0;
     0, 0, 0, 1, 0, 0;
     0, 0, 0, t, 1, 0;
     0, 0, 0, t^2, 2*t, 1]

theorem f4Short_y3_up (b : Fin 6) :
    stringUp Tag.F4 (f4Index 2) (f4ShortWeight b) = (![0, 0, 1, 0, 1, 2] : Fin 6 → ℕ) b := by
  rw [(f4Short_str b _ (Or.inl rfl)).1]
  fin_cases b <;> decide +kernel

theorem f4Short_y3_down (b : Fin 6) :
    stringDown Tag.F4 (f4Index 2) (f4ShortWeight b) = (![0, 1, 0, 2, 1, 0] : Fin 6 → ℕ) b := by
  rw [(f4Short_str b _ (Or.inl rfl)).2]
  fin_cases b <;> decide +kernel

theorem f4Short_y3_cols (t : K) (b : Fin 6) :
    yOp Tag.F4 K (f4Index 2) t (f4Short_data.vec K b) =
      ∑ a, f4ShortY3 t a b • f4Short_data.vec K a := by
  match b with
  | 0 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 0 0 0
        (by rw [f4Short_y3_up]; rfl) (by rw [f4Short_y3_down]; rfl)
        ![0] (by decide +kernel)]
    simp [f4ShortY3, Fin.sum_univ_succ]
  | 1 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 1 0 1
        (by rw [f4Short_y3_up]; rfl) (by rw [f4Short_y3_down]; rfl)
        ![1, 2] (by decide +kernel)]
    simp [f4ShortY3, Fin.sum_univ_succ]
  | 2 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 2 1 0
        (by rw [f4Short_y3_up]; rfl) (by rw [f4Short_y3_down]; rfl)
        ![2] (by decide +kernel)]
    simp [f4ShortY3, Fin.sum_univ_succ]
  | 3 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 3 0 2
        (by rw [f4Short_y3_up]; rfl) (by rw [f4Short_y3_down]; rfl)
        ![3, 4, 5] (by decide +kernel)]
    simp [f4ShortY3, Fin.sum_univ_succ]
  | 4 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 4 1 1
        (by rw [f4Short_y3_up]; rfl) (by rw [f4Short_y3_down]; rfl)
        ![4, 5] (by decide +kernel)]
    simp [f4ShortY3, Fin.sum_univ_succ]
  | 5 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inl rfl)) t 5 2 0
        (by rw [f4Short_y3_up]; rfl) (by rw [f4Short_y3_down]; rfl)
        ![5] (by decide +kernel)]
    simp [f4ShortY3, Fin.sum_univ_succ]

theorem f4Short_Mat_y3 (t : K) :
    f4Short_data.Mat (yUnit Tag.F4 K (f4Index 2) t) = f4ShortY3 t :=
  f4Short_data.Mat_eq_of_col _ (fun b => by
    rw [coe_yUnit]
    exact f4Short_y3_cols t b)

@[expose] def f4ShortX4 (t : K) : Matrix (Fin 6) (Fin 6) K :=
  !![1, 2*t, 0, t^2, 0, 0;
     0, 1, 0, t, 0, 0;
     0, 0, 1, 0, t, 0;
     0, 0, 0, 1, 0, 0;
     0, 0, 0, 0, 1, 0;
     0, 0, 0, 0, 0, 1]

theorem f4Short_x4_up (b : Fin 6) :
    stringUp Tag.F4 (f4Index 3) (f4ShortWeight b) = (![0, 1, 0, 2, 1, 0] : Fin 6 → ℕ) b := by
  rw [(f4Short_str b _ (Or.inr rfl)).1]
  fin_cases b <;> decide +kernel

theorem f4Short_x4_down (b : Fin 6) :
    stringDown Tag.F4 (f4Index 3) (f4ShortWeight b) = (![2, 1, 1, 0, 0, 0] : Fin 6 → ℕ) b := by
  rw [(f4Short_str b _ (Or.inr rfl)).2]
  fin_cases b <;> decide +kernel

theorem f4Short_x4_cols (t : K) (b : Fin 6) :
    xOp Tag.F4 K (f4Index 3) t (f4Short_data.vec K b) =
      ∑ a, f4ShortX4 t a b • f4Short_data.vec K a := by
  match b with
  | 0 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 0 0 2
        (by rw [f4Short_x4_up]; rfl) (by rw [f4Short_x4_down]; rfl)
        ![0] (by decide +kernel)]
    simp [f4ShortX4, Fin.sum_univ_succ]
  | 1 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 1 1 1
        (by rw [f4Short_x4_up]; rfl) (by rw [f4Short_x4_down]; rfl)
        ![1, 0] (by decide +kernel)]
    simp [f4ShortX4, Fin.sum_univ_succ]
    abel
  | 2 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 2 0 1
        (by rw [f4Short_x4_up]; rfl) (by rw [f4Short_x4_down]; rfl)
        ![2] (by decide +kernel)]
    simp [f4ShortX4, Fin.sum_univ_succ]
  | 3 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 3 2 0
        (by rw [f4Short_x4_up]; rfl) (by rw [f4Short_x4_down]; rfl)
        ![3, 1, 0] (by decide +kernel)]
    simp [f4ShortX4, Fin.sum_univ_succ]
    abel
  | 4 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 4 1 0
        (by rw [f4Short_x4_up]; rfl) (by rw [f4Short_x4_down]; rfl)
        ![4, 2] (by decide +kernel)]
    simp [f4ShortX4, Fin.sum_univ_succ]
    abel
  | 5 =>
    rw [f4Short_data.xOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 5 0 0
        (by rw [f4Short_x4_up]; rfl) (by rw [f4Short_x4_down]; rfl)
        ![5] (by decide +kernel)]
    simp [f4ShortX4, Fin.sum_univ_succ]

theorem f4Short_Mat_x4 (t : K) :
    f4Short_data.Mat (xUnit Tag.F4 K (f4Index 3) t) = f4ShortX4 t :=
  f4Short_data.Mat_eq_of_col _ (fun b => by
    rw [coe_xUnit]
    exact f4Short_x4_cols t b)

@[expose] def f4ShortY4 (t : K) : Matrix (Fin 6) (Fin 6) K :=
  !![1, 0, 0, 0, 0, 0;
     t, 1, 0, 0, 0, 0;
     0, 0, 1, 0, 0, 0;
     t^2, 2*t, 0, 1, 0, 0;
     0, 0, t, 0, 1, 0;
     0, 0, 0, 0, 0, 1]

theorem f4Short_y4_up (b : Fin 6) :
    stringUp Tag.F4 (f4Index 3) (f4ShortWeight b) = (![0, 1, 0, 2, 1, 0] : Fin 6 → ℕ) b := by
  rw [(f4Short_str b _ (Or.inr rfl)).1]
  fin_cases b <;> decide +kernel

theorem f4Short_y4_down (b : Fin 6) :
    stringDown Tag.F4 (f4Index 3) (f4ShortWeight b) = (![2, 1, 1, 0, 0, 0] : Fin 6 → ℕ) b := by
  rw [(f4Short_str b _ (Or.inr rfl)).2]
  fin_cases b <;> decide +kernel

theorem f4Short_y4_cols (t : K) (b : Fin 6) :
    yOp Tag.F4 K (f4Index 3) t (f4Short_data.vec K b) =
      ∑ a, f4ShortY4 t a b • f4Short_data.vec K a := by
  match b with
  | 0 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 0 0 2
        (by rw [f4Short_y4_up]; rfl) (by rw [f4Short_y4_down]; rfl)
        ![0, 1, 3] (by decide +kernel)]
    simp [f4ShortY4, Fin.sum_univ_succ]
  | 1 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 1 1 1
        (by rw [f4Short_y4_up]; rfl) (by rw [f4Short_y4_down]; rfl)
        ![1, 3] (by decide +kernel)]
    simp [f4ShortY4, Fin.sum_univ_succ]
  | 2 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 2 0 1
        (by rw [f4Short_y4_up]; rfl) (by rw [f4Short_y4_down]; rfl)
        ![2, 4] (by decide +kernel)]
    simp [f4ShortY4, Fin.sum_univ_succ]
  | 3 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 3 2 0
        (by rw [f4Short_y4_up]; rfl) (by rw [f4Short_y4_down]; rfl)
        ![3] (by decide +kernel)]
    simp [f4ShortY4, Fin.sum_univ_succ]
  | 4 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 4 1 0
        (by rw [f4Short_y4_up]; rfl) (by rw [f4Short_y4_down]; rfl)
        ![4] (by decide +kernel)]
    simp [f4ShortY4, Fin.sum_univ_succ]
  | 5 =>
    rw [f4Short_data.yOp_vec_eq ((mem_f4ShortSupport _).2 (Or.inr rfl)) t 5 0 0
        (by rw [f4Short_y4_up]; rfl) (by rw [f4Short_y4_down]; rfl)
        ![5] (by decide +kernel)]
    simp [f4ShortY4, Fin.sum_univ_succ]

theorem f4Short_Mat_y4 (t : K) :
    f4Short_data.Mat (yUnit Tag.F4 K (f4Index 3) t) = f4ShortY4 t :=
  f4Short_data.Mat_eq_of_col _ (fun b => by
    rw [coe_yUnit]
    exact f4Short_y4_cols t b)

theorem f4ShortX3_eq (t : K) : f4ShortX3 t = symCong (1 - t • single 1 0 1) := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [f4ShortX3, symCong, symCoord, symMat, Matrix.mul_apply, Fin.sum_univ_three,
      Pi.single_apply, Matrix.single_apply] <;> ring

theorem f4ShortY3_eq (t : K) : f4ShortY3 t = symCong (1 - t • single 0 1 1) := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [f4ShortY3, symCong, symCoord, symMat, Matrix.mul_apply, Fin.sum_univ_three,
      Pi.single_apply, Matrix.single_apply] <;> ring

theorem f4ShortX4_eq (t : K) : f4ShortX4 t = symCong (1 - t • single 2 1 1) := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [f4ShortX4, symCong, symCoord, symMat, Matrix.mul_apply, Fin.sum_univ_three,
      Pi.single_apply, Matrix.single_apply] <;> ring

theorem f4ShortY4_eq (t : K) : f4ShortY4 t = symCong (1 - t • single 1 2 1) := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [f4ShortY4, symCong, symCoord, symMat, Matrix.mul_apply, Fin.sum_univ_three,
      Pi.single_apply, Matrix.single_apply] <;> ring

end Mats

end CFSG.RankThree.PartOne.KF4
