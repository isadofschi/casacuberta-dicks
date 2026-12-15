/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/E6GraphLeviIntertwine.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyParameterAddition
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.C2E6ExteriorCube
public import CFSG.LieType.Chevalley.C2E6RootOperators
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.E6GraphHighestRootData
public import CFSG.LieType.Chevalley.E6GraphLeviModel
public import CFSG.LieType.Chevalley.GraphFixedHighestRoot
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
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
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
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
public import Mathlib.Tactic.IntervalCases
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley.E6GraphLevi

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley.E6GraphHighestRoot
  CFSG.LieType.Chevalley.ExteriorCube Matrix

variable {E : Type} [Field E]

theorem xOp_hVec' (i j : Fin TwistTag.E6.tag.rank) (c : E) :
    xOp TwistTag.E6.tag E i c (hVec TwistTag.E6.tag E j) = hVec TwistTag.E6.tag E j +
      (((TwistTag.E6.tag.cartan j i).natAbs : E) * c) •
        rootVec TwistTag.E6.tag E (Pi.single i 1) := by
  change xOp _ _ i c (Finsupp.single (Sum.inl j) 1) = _
  rw [xOp, Finsupp.linearCombination_single, one_smul]

theorem yOp_hVec' (i j : Fin TwistTag.E6.tag.rank) (c : E) :
    yOp TwistTag.E6.tag E i c (hVec TwistTag.E6.tag E j) = hVec TwistTag.E6.tag E j +
      (((TwistTag.E6.tag.cartan j i).natAbs : E) * c) •
        rootVec TwistTag.E6.tag E (-Pi.single i 1) := by
  change yOp _ _ i c (Finsupp.single (Sum.inl j) 1) = _
  rw [yOp, Finsupp.linearCombination_single, one_smul]

theorem xOp_rootVec_single' (i : Fin TwistTag.E6.tag.rank) (c : E) :
    xOp TwistTag.E6.tag E i c (rootVec TwistTag.E6.tag E (Pi.single i 1)) =
      rootVec TwistTag.E6.tag E (Pi.single i 1) := by
  rw [rootVec_eq_single' (isRoot_single _ i), xOp, Finsupp.linearCombination_single, one_smul]
  exact ite_eq_left rfl

theorem yOp_rootVec_neg_single' (i : Fin TwistTag.E6.tag.rank) (c : E) :
    yOp TwistTag.E6.tag E i c (rootVec TwistTag.E6.tag E (-Pi.single i 1)) =
      rootVec TwistTag.E6.tag E (-Pi.single i 1) := by
  rw [rootVec_eq_single' (isRoot_neg_single _ i), yOp, Finsupp.linearCombination_single, one_smul]
  exact ite_eq_left rfl

theorem xOp_rootVec_neg_single''
    (i : Fin TwistTag.E6.tag.rank) (c : E) :
    xOp TwistTag.E6.tag E i c (rootVec TwistTag.E6.tag E (-Pi.single i 1)) =
      rootVec TwistTag.E6.tag E (-Pi.single i 1) + c • hVec TwistTag.E6.tag E i +
        c ^ 2 • rootVec TwistTag.E6.tag E (Pi.single i 1) := by
  rw [rootVec_eq_single' (isRoot_neg_single _ i), xOp, Finsupp.linearCombination_single,
    one_smul]
  exact (ite_eq_right (single_ne_neg_single i).symm).trans (ite_eq_left rfl)

theorem yOp_rootVec_single'' (i : Fin TwistTag.E6.tag.rank) (c : E) :
    yOp TwistTag.E6.tag E i c (rootVec TwistTag.E6.tag E (Pi.single i 1)) =
      rootVec TwistTag.E6.tag E (Pi.single i 1) + c • hVec TwistTag.E6.tag E i +
        c ^ 2 • rootVec TwistTag.E6.tag E (-Pi.single i 1) := by
  rw [rootVec_eq_single' (isRoot_single _ i), yOp, Finsupp.linearCombination_single, one_smul]
  exact (ite_eq_right (single_ne_neg_single i)).trans (ite_eq_left rfl)

theorem xOp_rootVec_of_ne
    (i : Fin TwistTag.E6.tag.rank) (c : E) {β : Fin TwistTag.E6.tag.rank → ℤ}
    (hβ : IsRoot TwistTag.E6.tag β) (h₁ : β ≠ Pi.single i 1) (h₂ : β ≠ -Pi.single i 1) :
    xOp TwistTag.E6.tag E i c (rootVec TwistTag.E6.tag E β) =
      rootVec TwistTag.E6.tag E β + c • rootVec TwistTag.E6.tag E (β + Pi.single i 1) :=
  C2E6Std.xOp_rootVec_E6 i c hβ h₁ h₂

theorem yOp_rootVec_of_ne
    (i : Fin TwistTag.E6.tag.rank) (c : E) {β : Fin TwistTag.E6.tag.rank → ℤ}
    (hβ : IsRoot TwistTag.E6.tag β) (h₁ : β ≠ Pi.single i 1) (h₂ : β ≠ -Pi.single i 1) :
    yOp TwistTag.E6.tag E i c (rootVec TwistTag.E6.tag E β) =
      rootVec TwistTag.E6.tag E β + c • rootVec TwistTag.E6.tag E (β - Pi.single i 1) :=
  C2E6Std.yOp_rootVec_E6 i c hβ h₁ h₂

theorem single_mul_diagonal' (i j : Fin 6) (c : E) (d : Fin 6 → E) :
    Matrix.single i j c * Matrix.diagonal d = Matrix.single i j (c * d j) := by
  ext a b
  rw [Matrix.mul_diagonal, Matrix.single_apply, Matrix.single_apply]
  by_cases h : i = a ∧ j = b
  · rw [ite_eq_left h, ite_eq_left h, h.2]
  · rw [ite_eq_right h, ite_eq_right h, zero_mul]

theorem diagonal_mul_single' (i j : Fin 6) (c : E) (d : Fin 6 → E) :
    Matrix.diagonal d * Matrix.single i j c = Matrix.single i j (d i * c) := by
  ext a b
  rw [Matrix.diagonal_mul, Matrix.single_apply, Matrix.single_apply]
  by_cases h : i = a ∧ j = b
  · rw [ite_eq_left h, ite_eq_left h, h.1]
  · rw [ite_eq_right h, ite_eq_right h, mul_zero]


theorem natCast_cartan_x (h2 : (2 : E) = 0) (j : Fin 6) (t : Fin 5) :
    (((TwistTag.E6.tag.cartan (e6Idx j) (pathIdx t)).natAbs : ℕ) : E) =
      (diagCoeff j t.castSucc : E) + (diagCoeff j t.succ : E) := by
  have h := cartan_diagCoeff j t
  have hc : (((TwistTag.E6.tag.cartan (e6Idx j) (pathIdx t)).natAbs +
      diagCoeff j t.castSucc + diagCoeff j t.succ : ℕ) : E) = 0 := by
    rw [natCast_eq_mod_two E h2, h, Nat.cast_zero]
  push_cast at hc
  linear_combination hc - (diagCoeff j t.castSucc + diagCoeff j t.succ : E) * h2

theorem conj_x_single (h2 : (2 : E) = 0) (t : Fin 5) (c : E) (a b : Fin 6) :
    xMat t c * Matrix.single a b 1 * xMat t (-c) = Matrix.single a b 1 +
      ((if t.succ = a then Matrix.single t.castSucc b c else 0) +
        ((if b = t.castSucc then Matrix.single a t.succ c else 0) +
          (if t.succ = a ∧ b = t.castSucc then Matrix.single t.castSucc t.succ (c * c)
            else 0))) := by
  rw [transvection_conj]
  have hneg : ∀ M : Matrix (Fin 6) (Fin 6) E, -M = M := fun M => by
    ext x y
    exact neg_eq_self_of_two h2 _
  have hts : t.succ ≠ t.castSucc := (castSucc_ne_succ t).symm
  by_cases ha : t.succ = a <;> by_cases hb : b = t.castSucc
  · subst ha hb
    simp only [single_mul_single', ite_true, and_self, mul_one, one_mul]
    rw [sub_eq_add_neg, sub_eq_add_neg, hneg, hneg]
    abel
  · simp [ha, hb]
  · simp only [single_mul_single', ha, hb, ite_true, ite_false, false_and, one_mul, zero_mul,
      sub_zero, add_zero, zero_add]
    rw [sub_eq_add_neg, hneg]
  · simp [ha, hb]


theorem diagonal_coeff_path (t : Fin 5) :
    (Matrix.diagonal fun i => (diagCoeff (pathIdx t) i : E)) =
      Matrix.single t.castSucc t.castSucc 1 + Matrix.single t.succ t.succ 1 := by
  have h : (fun i => (diagCoeff (pathIdx t) i : E)) =
      Pi.single t.castSucc 1 + Pi.single t.succ 1 := by
    funext i
    rw [diagCoeff_path, Pi.add_apply]
    by_cases h1 : i = t.castSucc
    · subst h1
      simp [castSucc_ne_succ t]
    · by_cases h2 : i = t.succ
      · subst h2
        simp [(castSucc_ne_succ t).symm]
      · simp [h1, h2]
  rw [h, show (Pi.single t.castSucc 1 + Pi.single t.succ 1 : Fin 6 → E) =
    fun i => Pi.single t.castSucc (1 : E) i + Pi.single t.succ (1 : E) i from rfl,
    ← Matrix.diagonal_add, Matrix.diagonal_single, Matrix.diagonal_single]

theorem modelLin_xMat_mat (B B' : Matrix (Fin 6) (Fin 6) E) (A : Matrix (Fin 6) (Fin 6) E) :
    modelLin B B' ((A, 0, 0, 0, 0) : Model E) = (B * A * B', 0, 0, 0, 0) := by
  rw [modelLin_apply]
  simp

theorem modelLin_x_hImage (h2 : (2 : E) = 0) (t : Fin 5) (c : E) (j : Fin 6) :
    modelLin (xMat t c) (xMat t (-c)) (hImage (e6Idx j)) =
      hImage (e6Idx j) + (((TwistTag.E6.tag.cartan (e6Idx j) (pathIdx t)).natAbs : E) * c) •
        rootImage (Pi.single (pathIdx t) 1) := by
  rw [← matRoot_adjacent, rootImage_matRoot (castSucc_ne_succ t), hImage, modelLin_xMat_mat,
    transvection_conj, single_mul_diagonal', diagonal_mul_single', single_mul_single',
    ite_eq_right (castSucc_ne_succ t).symm, natCast_cartan_x h2]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)))
  · simp only [Prod.fst_add, Prod.smul_fst, sub_zero, Matrix.smul_single, smul_eq_mul, mul_one]
    rw [sub_eq_add_neg, Matrix.single_neg, add_assoc, ← Matrix.single_add]
    congr 2
    linear_combination (-(diagCoeff j t.castSucc : E) * c) * h2
  · simp
  · simp
  · simp
  · simp


theorem modelLin_xMat_line (B B' : Matrix (Fin 6) (Fin 6) E) (a b : E) :
    modelLin B B' ((0, a, b, 0, 0) : Model E) = (0, a, b, 0, 0) := by
  rw [modelLin_apply]
  simp

theorem modelLin_xMat_cubeP (B B' : Matrix (Fin 6) (Fin 6) E) (u : ⋀[E]^3 (Fin 6 → E)) :
    modelLin B B' ((0, 0, 0, u, 0) : Model E) =
      (0, 0, 0, exteriorPower.map 3 (Matrix.toLin' B) u, 0) := by
  rw [modelLin_apply]
  simp

theorem modelLin_xMat_cubeN (B B' : Matrix (Fin 6) (Fin 6) E) (u : ⋀[E]^3 (Fin 6 → E)) :
    modelLin B B' ((0, 0, 0, 0, u) : Model E) =
      (0, 0, 0, 0, exteriorPower.map 3 (Matrix.toLin' B) u) := by
  rw [modelLin_apply]
  simp

theorem modelLin_x_pos (h2 : (2 : E) = 0) (t : Fin 5) (c : E) :
    modelLin (xMat t c) (xMat t (-c)) (rootImage (Pi.single (pathIdx t) 1)) =
      rootImage (Pi.single (pathIdx t) 1) := by
  rw [← matRoot_adjacent, rootImage_matRoot (castSucc_ne_succ t), modelLin_xMat_mat,
    conj_x_single h2]
  have hts : t.succ ≠ t.castSucc := (castSucc_ne_succ t).symm
  simp [hts]

theorem modelLin_x_neg (h2 : (2 : E) = 0) (t : Fin 5) (c : E) :
    modelLin (xMat t c) (xMat t (-c)) (rootImage (-Pi.single (pathIdx t) 1)) =
      rootImage (-Pi.single (pathIdx t) 1) + c • hImage (pathIdx t) +
        c ^ 2 • rootImage (Pi.single (pathIdx t) 1) := by
  rw [← matRoot_adjacent_neg, ← matRoot_adjacent, rootImage_matRoot (castSucc_ne_succ t),
    rootImage_matRoot (castSucc_ne_succ t).symm, modelLin_xMat_mat, conj_x_single h2, hImage,
    diagonal_coeff_path]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)))
  · simp only [ite_true, and_self, Prod.fst_add, Prod.smul_fst, Matrix.smul_single, smul_eq_mul,
      mul_one, smul_add]
    rw [pow_two]
    abel
  · simp
  · simp
  · simp
  · simp


theorem adjacent_x (t : Fin 5) :
    t.castSucc.val + 1 = t.succ.val ∨ t.succ.val + 1 = t.castSucc.val :=
  Or.inl (by simp)

theorem modelLin_x_rootImage
    (h2 : (2 : E) = 0) (t : Fin 5) (c : E)
    {β : Fin TwistTag.E6.tag.rank → ℤ} (hβ : IsRoot TwistTag.E6.tag β)
    (h₁ : β ≠ Pi.single (pathIdx t) 1) (h₂ : β ≠ -Pi.single (pathIdx t) 1) :
    modelLin (xMat t c) (xMat t (-c)) (rootImage β) =
      rootImage β + c • rootImage (β + Pi.single (pathIdx t) 1) := by
  rcases root_cases β (mem_rootFinset.2 hβ) with ⟨a, b, hab, rfl⟩ | rfl | rfl |
    ⟨S, hS, rfl⟩ | ⟨S, hS, rfl⟩
  · have hne1 : ¬(a = t.castSucc ∧ b = t.succ) := fun ⟨ha, hb⟩ =>
      h₁ (by rw [ha, hb, matRoot_adjacent])
    have hne2 : ¬(a = t.succ ∧ b = t.castSucc) := fun ⟨ha, hb⟩ =>
      h₂ (by rw [ha, hb, matRoot_adjacent_neg])
    rw [rootImage_matRoot hab, modelLin_xMat_mat, conj_x_single h2]
    by_cases ha : a = t.succ
    · subst ha
      have hb : b ≠ t.castSucc := fun hb => hne2 ⟨rfl, hb⟩
      rw [matRoot_add_left t b hb (Ne.symm hab), rootImage_matRoot (Ne.symm hb)]
      simp [hb]
    · by_cases hb : b = t.castSucc
      · subst hb
        rw [matRoot_add_right t a hab ha, rootImage_matRoot ha]
        simp [Ne.symm ha]
      · rw [rootImage_of_not_isRoot fun h =>
          matRoot_add_not t a b hab ha hb hne1 (mem_rootFinset.2 h)]
        simp [Ne.symm ha, hb]
  · have hn : ¬IsRoot TwistTag.E6.tag (e6HighestRoot + Pi.single (pathIdx t) 1) := fun h =>
      (not_isRoot_e6HighestRoot_add t).1 (mem_rootFinset.2 h)
    rw [rootImage_e6HighestRoot, modelLin_xMat_line, rootImage_of_not_isRoot hn, smul_zero,
      add_zero]
  · have hn : ¬IsRoot TwistTag.E6.tag (-e6HighestRoot + Pi.single (pathIdx t) 1) := fun h =>
      (not_isRoot_e6HighestRoot_add t).2.2.1 (mem_rootFinset.2 h)
    rw [rootImage_neg_e6HighestRoot, modelLin_xMat_line, rootImage_of_not_isRoot hn, smul_zero,
      add_zero]
  · set S' : Set.powersetCard (Fin 6) 3 := ⟨S, Set.powersetCard.mem_iff.2 hS⟩
    have hS' : cubeRoot S = cubeRoot S'.1 := rfl
    rw [hS', rootImage_cubeRoot, modelLin_xMat_cubeP, ← wedgeBasis_eq_basis,
      map_transvection_wedgeBasis (adjacent_x t)]
    by_cases h : t.succ ∈ S'.1 ∧ t.castSucc ∉ S'.1
    · rw [dite_eq_left h, cubeRoot_add_eq S t hS h.1 h.2]
      have := rootImage_cubeRoot (E := E) (replace S' h.1 h.2)
      rw [show (replace S' h.1 h.2).1 = insert t.castSucc (S.erase t.succ) from rfl] at this
      rw [this, wedgeBasis_eq_basis, wedgeBasis_eq_basis]
      simp
    · rw [dite_eq_right h, rootImage_of_not_isRoot fun h' =>
        cubeRoot_add_not S t hS h (mem_rootFinset.2 h'), wedgeBasis_eq_basis]
      simp
  · set S' : Set.powersetCard (Fin 6) 3 := ⟨S, Set.powersetCard.mem_iff.2 hS⟩
    have hS' : -cubeRoot Sᶜ = -cubeRoot S'.1ᶜ := rfl
    rw [hS', rootImage_neg_cubeRoot, modelLin_xMat_cubeN, ← wedgeBasis_eq_basis,
      map_transvection_wedgeBasis (adjacent_x t)]
    by_cases h : t.succ ∈ S'.1 ∧ t.castSucc ∉ S'.1
    · rw [dite_eq_left h, negCube_add_eq S t hS h.1 h.2]
      have := rootImage_neg_cubeRoot (E := E) (replace S' h.1 h.2)
      rw [show (replace S' h.1 h.2).1 = insert t.castSucc (S.erase t.succ) from rfl] at this
      rw [this, wedgeBasis_eq_basis, wedgeBasis_eq_basis]
      simp
    · rw [dite_eq_right h, rootImage_of_not_isRoot fun h' =>
        negCube_add_not S t hS h (mem_rootFinset.2 h'), wedgeBasis_eq_basis]
      simp


theorem toModel_comp_xOp
    (h2 : (2 : E) = 0) (t : Fin 5) (c : E) :
    toModel ∘ₗ xOp TwistTag.E6.tag E (pathIdx t) c =
      modelLin (xMat t c) (xMat t (-c)) ∘ₗ toModel := by
  refine Finsupp.lhom_ext' fun b => LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply]
  rcases b with j | ⟨β, hβ⟩
  · rw [show (Finsupp.single (Sum.inl j) 1 : RootModule TwistTag.E6.tag E) =
      hVec TwistTag.E6.tag E (e6Idx j) from rfl, xOp_hVec', map_add, map_smul, toModel_hVec,
      toModel_rootVec]
    exact (modelLin_x_hImage h2 t c j).symm
  · rw [← rootVec_eq_single' hβ, toModel_rootVec]
    by_cases h₁ : β = Pi.single (pathIdx t) 1
    · subst h₁
      rw [xOp_rootVec_single', toModel_rootVec, modelLin_x_pos h2]
    · by_cases h₂ : β = -Pi.single (pathIdx t) 1
      · subst h₂
        rw [xOp_rootVec_neg_single'', map_add, map_add, map_smul, map_smul, toModel_rootVec,
          toModel_rootVec, toModel_hVec, modelLin_x_neg h2]
      · rw [xOp_rootVec_of_ne _ c hβ h₁ h₂, map_add, map_smul, toModel_rootVec, toModel_rootVec,
          modelLin_x_rootImage h2 t c hβ h₁ h₂]


theorem conj_y_single (h2 : (2 : E) = 0) (t : Fin 5) (c : E) (a b : Fin 6) :
    yMat t c * Matrix.single a b 1 * yMat t (-c) = Matrix.single a b 1 +
      ((if t.castSucc = a then Matrix.single t.succ b c else 0) +
        ((if b = t.succ then Matrix.single a t.castSucc c else 0) +
          (if t.castSucc = a ∧ b = t.succ then Matrix.single t.succ t.castSucc (c * c)
            else 0))) := by
  rw [transvection_conj]
  have hneg : ∀ M : Matrix (Fin 6) (Fin 6) E, -M = M := fun M => by
    ext x y
    exact neg_eq_self_of_two h2 _
  by_cases ha : t.castSucc = a <;> by_cases hb : b = t.succ
  · subst ha hb
    simp only [single_mul_single', ite_true, and_self, mul_one, one_mul]
    rw [sub_eq_add_neg, sub_eq_add_neg, hneg, hneg]
    abel
  · simp [ha, hb]
  · simp only [single_mul_single', ha, hb, ite_true, ite_false, false_and, one_mul, zero_mul,
      sub_zero, add_zero, zero_add]
    rw [sub_eq_add_neg, hneg]
  · simp [ha, hb]

theorem modelLin_y_hImage (h2 : (2 : E) = 0) (t : Fin 5) (c : E) (j : Fin 6) :
    modelLin (yMat t c) (yMat t (-c)) (hImage (e6Idx j)) =
      hImage (e6Idx j) + (((TwistTag.E6.tag.cartan (e6Idx j) (pathIdx t)).natAbs : E) * c) •
        rootImage (-Pi.single (pathIdx t) 1) := by
  rw [← matRoot_adjacent_neg, rootImage_matRoot (castSucc_ne_succ t).symm, hImage,
    modelLin_xMat_mat, transvection_conj, single_mul_diagonal', diagonal_mul_single',
    single_mul_single', ite_eq_right (castSucc_ne_succ t), natCast_cartan_x h2]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)))
  · simp only [Prod.fst_add, Prod.smul_fst, sub_zero, Matrix.smul_single, smul_eq_mul, mul_one]
    rw [sub_eq_add_neg, Matrix.single_neg, add_assoc, ← Matrix.single_add]
    congr 2
    linear_combination (-(diagCoeff j t.succ : E) * c) * h2
  · simp
  · simp
  · simp
  · simp

theorem modelLin_y_neg (h2 : (2 : E) = 0) (t : Fin 5) (c : E) :
    modelLin (yMat t c) (yMat t (-c)) (rootImage (-Pi.single (pathIdx t) 1)) =
      rootImage (-Pi.single (pathIdx t) 1) := by
  rw [← matRoot_adjacent_neg, rootImage_matRoot (castSucc_ne_succ t).symm, modelLin_xMat_mat,
    conj_y_single h2]
  simp [castSucc_ne_succ t]

theorem modelLin_y_pos (h2 : (2 : E) = 0) (t : Fin 5) (c : E) :
    modelLin (yMat t c) (yMat t (-c)) (rootImage (Pi.single (pathIdx t) 1)) =
      rootImage (Pi.single (pathIdx t) 1) + c • hImage (pathIdx t) +
        c ^ 2 • rootImage (-Pi.single (pathIdx t) 1) := by
  rw [← matRoot_adjacent_neg, ← matRoot_adjacent, rootImage_matRoot (castSucc_ne_succ t),
    rootImage_matRoot (castSucc_ne_succ t).symm, modelLin_xMat_mat, conj_y_single h2, hImage,
    diagonal_coeff_path]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)))
  · simp only [ite_true, and_self, Prod.fst_add, Prod.smul_fst, Matrix.smul_single, smul_eq_mul,
      mul_one, smul_add]
    rw [pow_two]
    abel
  · simp
  · simp
  · simp
  · simp

theorem adjacent_y (t : Fin 5) :
    t.succ.val + 1 = t.castSucc.val ∨ t.castSucc.val + 1 = t.succ.val :=
  Or.inr (by simp)

theorem modelLin_y_rootImage
    (h2 : (2 : E) = 0) (t : Fin 5) (c : E)
    {β : Fin TwistTag.E6.tag.rank → ℤ} (hβ : IsRoot TwistTag.E6.tag β)
    (h₁ : β ≠ Pi.single (pathIdx t) 1) (h₂ : β ≠ -Pi.single (pathIdx t) 1) :
    modelLin (yMat t c) (yMat t (-c)) (rootImage β) =
      rootImage β + c • rootImage (β - Pi.single (pathIdx t) 1) := by
  rcases root_cases β (mem_rootFinset.2 hβ) with ⟨a, b, hab, rfl⟩ | rfl | rfl |
    ⟨S, hS, rfl⟩ | ⟨S, hS, rfl⟩
  · have hne1 : ¬(a = t.castSucc ∧ b = t.succ) := fun ⟨ha, hb⟩ =>
      h₁ (by rw [ha, hb, matRoot_adjacent])
    have hne2 : ¬(a = t.succ ∧ b = t.castSucc) := fun ⟨ha, hb⟩ =>
      h₂ (by rw [ha, hb, matRoot_adjacent_neg])
    rw [rootImage_matRoot hab, modelLin_xMat_mat, conj_y_single h2]
    by_cases ha : a = t.castSucc
    · subst ha
      have hb : b ≠ t.succ := fun hb => hne1 ⟨rfl, hb⟩
      rw [matRoot_sub_left t b (Ne.symm hab) hb, rootImage_matRoot (Ne.symm hb)]
      simp [hb]
    · by_cases hb : b = t.succ
      · subst hb
        rw [matRoot_sub_right t a ha hab, rootImage_matRoot ha]
        simp [Ne.symm ha]
      · rw [rootImage_of_not_isRoot fun h =>
          matRoot_sub_not t a b hab ha hb hne2 (mem_rootFinset.2 h)]
        simp [Ne.symm ha, hb]
  · have hn : ¬IsRoot TwistTag.E6.tag (e6HighestRoot - Pi.single (pathIdx t) 1) := fun h =>
      (not_isRoot_e6HighestRoot_add t).2.1 (mem_rootFinset.2 h)
    rw [rootImage_e6HighestRoot, modelLin_xMat_line, rootImage_of_not_isRoot hn, smul_zero,
      add_zero]
  · have hn : ¬IsRoot TwistTag.E6.tag (-e6HighestRoot - Pi.single (pathIdx t) 1) := fun h =>
      (not_isRoot_e6HighestRoot_add t).2.2.2 (mem_rootFinset.2 h)
    rw [rootImage_neg_e6HighestRoot, modelLin_xMat_line, rootImage_of_not_isRoot hn, smul_zero,
      add_zero]
  · set S' : Set.powersetCard (Fin 6) 3 := ⟨S, Set.powersetCard.mem_iff.2 hS⟩
    have hS' : cubeRoot S = cubeRoot S'.1 := rfl
    rw [hS', rootImage_cubeRoot, modelLin_xMat_cubeP, ← wedgeBasis_eq_basis,
      map_transvection_wedgeBasis (adjacent_y t)]
    by_cases h : t.castSucc ∈ S'.1 ∧ t.succ ∉ S'.1
    · rw [dite_eq_left h, cubeRoot_sub_eq S t hS h.1 h.2]
      have := rootImage_cubeRoot (E := E) (replace S' h.1 h.2)
      rw [show (replace S' h.1 h.2).1 = insert t.succ (S.erase t.castSucc) from rfl] at this
      rw [this, wedgeBasis_eq_basis, wedgeBasis_eq_basis]
      simp
    · rw [dite_eq_right h, rootImage_of_not_isRoot fun h' =>
        cubeRoot_sub_not S t hS h (mem_rootFinset.2 h'), wedgeBasis_eq_basis]
      simp
  · set S' : Set.powersetCard (Fin 6) 3 := ⟨S, Set.powersetCard.mem_iff.2 hS⟩
    have hS' : -cubeRoot Sᶜ = -cubeRoot S'.1ᶜ := rfl
    rw [hS', rootImage_neg_cubeRoot, modelLin_xMat_cubeN, ← wedgeBasis_eq_basis,
      map_transvection_wedgeBasis (adjacent_y t)]
    by_cases h : t.castSucc ∈ S'.1 ∧ t.succ ∉ S'.1
    · rw [dite_eq_left h, negCube_sub_eq S t hS h.1 h.2]
      have := rootImage_neg_cubeRoot (E := E) (replace S' h.1 h.2)
      rw [show (replace S' h.1 h.2).1 = insert t.succ (S.erase t.castSucc) from rfl] at this
      rw [this, wedgeBasis_eq_basis, wedgeBasis_eq_basis]
      simp
    · rw [dite_eq_right h, rootImage_of_not_isRoot fun h' =>
        negCube_sub_not S t hS h (mem_rootFinset.2 h'), wedgeBasis_eq_basis]
      simp

theorem toModel_comp_yOp
    (h2 : (2 : E) = 0) (t : Fin 5) (c : E) :
    toModel ∘ₗ yOp TwistTag.E6.tag E (pathIdx t) c =
      modelLin (yMat t c) (yMat t (-c)) ∘ₗ toModel := by
  refine Finsupp.lhom_ext' fun b => LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply]
  rcases b with j | ⟨β, hβ⟩
  · rw [show (Finsupp.single (Sum.inl j) 1 : RootModule TwistTag.E6.tag E) =
      hVec TwistTag.E6.tag E (e6Idx j) from rfl, yOp_hVec', map_add, map_smul, toModel_hVec,
      toModel_rootVec]
    exact (modelLin_y_hImage h2 t c j).symm
  · rw [← rootVec_eq_single' hβ, toModel_rootVec]
    by_cases h₂ : β = -Pi.single (pathIdx t) 1
    · subst h₂
      rw [yOp_rootVec_neg_single', toModel_rootVec, modelLin_y_neg h2]
    · by_cases h₁ : β = Pi.single (pathIdx t) 1
      · subst h₁
        rw [yOp_rootVec_single'', map_add, map_add, map_smul, map_smul, toModel_rootVec,
          toModel_rootVec, toModel_hVec, modelLin_y_pos h2]
      · rw [yOp_rootVec_of_ne _ c hβ h₁ h₂, map_add, map_smul, toModel_rootVec, toModel_rootVec,
          modelLin_y_rootImage h2 t c hβ h₁ h₂]


end CFSG.LieType.Chevalley.E6GraphLevi
