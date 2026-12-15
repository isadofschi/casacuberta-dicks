/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/E6GraphRadicalDetector.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open … E6GraphInvolution` dropped (namespace module not vendored, nothing used from it).
-- VENDOR: imports CFSG.LieType.Chevalley.E6GraphLeviRealization restored (the pruner lost them; note 213 wave 2c).
public import CFSG.LieType.Chevalley.E6GraphLeviRealization

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.E6GraphHighestRootData
public import CFSG.LieType.Chevalley.GraphFixedHighestRoot
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSylowOpposition
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RankOneCentralImage
public import CFSG.LieType.Chevalley.RankOneGaussian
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
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.Group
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
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearUnitaryField
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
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
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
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
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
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
public import TauCeti.LinearAlgebra.BilinearForm.Isometry
public import TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley.E6GraphRadical

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley.E6GraphHighestRoot
  CFSG.LieType.Chevalley.E6GraphLevi
open Matrix

variable {E : Type} [Field E]

theorem simpleRootSL2_injective_of_two
    {τ : Tag} (h2 : (2 : E) = 0) (i : Fin τ.rank) :
    Function.Injective (simpleRootSL2 τ E i) := by
  rw [injective_iff_map_eq_one]
  intro B hB
  obtain ⟨l, hl, hBl⟩ := (exceptional_ordinary_rank_one_central_image τ E i).choose_spec.2.2.2.2.2.1
    B (MonoidHom.mem_ker.2 hB)
  have hl1 : (l : E) = 1 := eq_one_of_mul_self_eq_one_of_two_eq_zero h2 (by rw [← sq]; exact hl)
  refine Subtype.ext ?_
  rw [hBl, hl1, one_smul, Matrix.SpecialLinearGroup.coe_one]

theorem trace_sq_of_two (h2 : (2 : E) = 0) (M : SL2 E) :
    ((M ^ 2 : SL2 E) : Matrix (Fin 2) (Fin 2) E).trace =
      ((M : Matrix (Fin 2) (Fin 2) E).trace) ^ 2 := by
  have hdet := M.2
  rw [Matrix.det_fin_two] at hdet
  rw [Matrix.SpecialLinearGroup.coe_pow, sq, sq, Matrix.trace_fin_two, Matrix.trace_fin_two]
  simp only [Matrix.mul_apply, Fin.sum_univ_two]
  linear_combination (-2 : E) * hdet - h2

theorem trace_pow_two_pow (h2 : (2 : E) = 0) (M : SL2 E) (n : ℕ) :
    ((M ^ 2 ^ n : SL2 E) : Matrix (Fin 2) (Fin 2) E).trace =
      ((M : Matrix (Fin 2) (Fin 2) E).trace) ^ 2 ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, pow_mul, trace_sq_of_two h2, ih, ← pow_mul, ← pow_succ]

theorem pow_two_pow_ne_one_of_trace (h2 : (2 : E) = 0) {M : SL2 E}
    (hM : (M : Matrix (Fin 2) (Fin 2) E).trace ≠ 0) (n : ℕ) : M ^ 2 ^ n ≠ 1 := by
  intro h
  have := trace_pow_two_pow h2 M n
  rw [h, Matrix.SpecialLinearGroup.coe_one, Matrix.trace_one, Fintype.card_fin] at this
  push_cast at this
  rw [h2] at this
  exact hM (pow_eq_zero_iff (pow_ne_zero n two_ne_zero) |>.1 this.symm)

theorem trace_detectorSL2 (h2 : (2 : E) = 0) (c : E) :
    ((vSL 1 * (uSL c * vSL 1 * (uSL c)⁻¹) : SL2 E) : Matrix (Fin 2) (Fin 2) E).trace = c ^ 2 := by
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
    Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_inv, Matrix.trace_fin_two]
  simp [uSL, vSL, Matrix.mul_apply, Fin.sum_univ_two, Matrix.adjugate_fin_two]
  linear_combination (1 - c ^ 2) * h2

theorem detector_pow_ne_one
    (h2 : (2 : E) = 0) {q : ModGL TwistTag.E6.tag E}
    (hq : q ∈ parabolicRadical TwistTag.E6.tag E {e6Idx 1}) {c : E} (hc : c ≠ 0) (n : ℕ) :
    (yUnit TwistTag.E6.tag E (e6Idx 1) 1 *
        (q * xUnit TwistTag.E6.tag E (e6Idx 1) c * yUnit TwistTag.E6.tag E (e6Idx 1) 1 *
          (q * xUnit TwistTag.E6.tag E (e6Idx 1) c)⁻¹)) ^ 2 ^ n ≠ 1 := by
  have hJ : e6Idx 1 ∈ ({e6Idx 1} : Set (Fin TwistTag.E6.tag.rank)) := rfl
  set y := yUnit TwistTag.E6.tag E (e6Idx 1) 1 with hy
  set x := xUnit TwistTag.E6.tag E (e6Idx 1) c with hx
  have hyM : y ∈ parabolicLevi TwistTag.E6.tag E {e6Idx 1} := yUnit_mem_parabolicLevi hJ 1
  have hxM : x ∈ parabolicLevi TwistTag.E6.tag E {e6Idx 1} := xUnit_mem_parabolicLevi hJ c
  have hMN : parabolicLevi TwistTag.E6.tag E {e6Idx 1} ≤ Subgroup.normalizer
      (parabolicRadical TwistTag.E6.tag E {e6Idx 1} : Set (ModGL TwistTag.E6.tag E)) :=
    (parabolicLevi_le_parabolicSubgroup _).trans
      (parabolicSubgroup_le_normalizer_parabolicRadical _)
  set m := y * (x * y * x⁻¹) with hm
  have hmM : m ∈ parabolicLevi TwistTag.E6.tag E {e6Idx 1} :=
    mul_mem hyM (mul_mem (mul_mem hxM hyM) (inv_mem hxM))
  have hconj : ∀ g ∈ parabolicLevi TwistTag.E6.tag E {e6Idx 1},
      ∀ u ∈ parabolicRadical TwistTag.E6.tag E {e6Idx 1},
        g * u * g⁻¹ ∈ parabolicRadical TwistTag.E6.tag E {e6Idx 1} := fun g hg u hu =>
    (Subgroup.mem_normalizer_iff.1 (hMN hg) u).1 hu
  have hq' : (y * q * y⁻¹) * (m * q⁻¹ * m⁻¹) ∈ parabolicRadical TwistTag.E6.tag E {e6Idx 1} :=
    mul_mem (hconj y hyM q hq) (hconj m hmM q⁻¹ (inv_mem hq))
  have hg : y * (q * x * y * (q * x)⁻¹) = (y * q * y⁻¹) * (m * q⁻¹ * m⁻¹) * m := by
    rw [hm]
    group
  intro hpow
  rw [hg] at hpow
  obtain ⟨q'', hq'', he⟩ := exists_mul_pow_eq_mul_pow hq' (hMN hmM) (2 ^ n)
  rw [he] at hpow
  have hmn : m ^ 2 ^ n ∈ parabolicRadical TwistTag.E6.tag E {e6Idx 1} ⊓
      parabolicLevi TwistTag.E6.tag E {e6Idx 1} := by
    refine Subgroup.mem_inf.2 ⟨?_, pow_mem hmM _⟩
    rw [eq_inv_of_mul_eq_one_right hpow]
    exact inv_mem hq''
  rw [(parabolic_root_radical_Levi_factors TwistTag.E6.tag E {e6Idx 1}).2.2.2.2.1,
    Subgroup.mem_bot] at hmn
  have hmφ : m = simpleRootSL2 TwistTag.E6.tag E (e6Idx 1)
      (vSL 1 * (uSL c * vSL 1 * (uSL c)⁻¹)) := by
    rw [map_mul, map_mul, map_mul, map_inv, simpleRootSL2_vSL, simpleRootSL2_uSL]
  rw [hmφ, ← map_pow] at hmn
  refine pow_two_pow_ne_one_of_trace h2 (M := vSL 1 * (uSL c * vSL 1 * (uSL c)⁻¹)) ?_ n
    (simpleRootSL2_injective_of_two h2 _ (by rw [hmn, map_one]))
  rw [trace_detectorSL2 h2]
  exact pow_ne_zero 2 hc

theorem not_isPGroup_two_of_detector
    (h2 : (2 : E) = 0) {q : ModGL TwistTag.E6.tag E}
    (hq : q ∈ parabolicRadical TwistTag.E6.tag E {e6Idx 1}) {c : E} (hc : c ≠ 0)
    (z : ModGL TwistTag.E6.tag E) {H : Subgroup (ModGL TwistTag.E6.tag E)}
    (h₁ : z⁻¹ * yUnit TwistTag.E6.tag E (e6Idx 1) 1 * z ∈ H)
    (h₂ : z⁻¹ * (q * xUnit TwistTag.E6.tag E (e6Idx 1) c * yUnit TwistTag.E6.tag E (e6Idx 1) 1 *
      (q * xUnit TwistTag.E6.tag E (e6Idx 1) c)⁻¹) * z ∈ H) : ¬ IsPGroup 2 H := by
  set g := yUnit TwistTag.E6.tag E (e6Idx 1) 1 *
    (q * xUnit TwistTag.E6.tag E (e6Idx 1) c * yUnit TwistTag.E6.tag E (e6Idx 1) 1 *
      (q * xUnit TwistTag.E6.tag E (e6Idx 1) c)⁻¹) with hgdef
  have hgH : z⁻¹ * g * z ∈ H := by
    have := mul_mem h₁ h₂
    rwa [show z⁻¹ * yUnit TwistTag.E6.tag E (e6Idx 1) 1 * z *
        (z⁻¹ * (q * xUnit TwistTag.E6.tag E (e6Idx 1) c * yUnit TwistTag.E6.tag E (e6Idx 1) 1 *
          (q * xUnit TwistTag.E6.tag E (e6Idx 1) c)⁻¹) * z) = z⁻¹ * g * z by rw [hgdef]; group]
      at this
  intro hP
  obtain ⟨n, hn⟩ := hP ⟨_, hgH⟩
  have hn' : (z⁻¹ * g * z) ^ 2 ^ n = 1 := by
    have := congrArg Subtype.val hn
    simpa using this
  have hconjpow : (z⁻¹ * g * z) ^ 2 ^ n = z⁻¹ * g ^ 2 ^ n * z := by
    rw [show z⁻¹ * g * z = z⁻¹ * g * z⁻¹⁻¹ by rw [inv_inv], conj_pow, inv_inv]
  rw [hconjpow] at hn'
  apply detector_pow_ne_one h2 hq hc n
  calc g ^ 2 ^ n = z * (z⁻¹ * g ^ 2 ^ n * z) * z⁻¹ := by group
    _ = 1 := by rw [hn']; group

end CFSG.LieType.Chevalley.E6GraphRadical
