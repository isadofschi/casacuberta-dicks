/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/StandardType/F4ExplicitPos/B3FaithfulPart2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStrings
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.NativeTorus
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.Faithful
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.Intertwiner
public import CFSG.LieType.Ree.Mirror
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.B3Exact
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.B3FaithfulPart1
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.ConjFinite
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Factorial
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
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
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LegendreSymbol.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticReciprocity
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.House
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.AlgebraRepresentation.Basic
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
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
public import Mathlib.Tactic.NormNum.GCD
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

@[expose] public section

public section

namespace CFSG.StandardType.F4ExplicitPos.B3Faithful
open CFSG.Blueprint.Chevalley CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.BorelTits
  CFSG.LieType.Ree CFSG.LieType.Ree.ReeTag CFSG.LieType.RootSystem
variable {τ : Tag} {K : Type} [Field K]

theorem rootVec_fixed_of_simple
    {h : Module.End K (RootModule τ K)}
    (hn : ∀ i, h * (weylElt τ K i 1 : Module.End K (RootModule τ K)) =
      (weylElt τ K i 1 : Module.End K (RootModule τ K)) * h)
    (hs : ∀ j, h (rootVec τ K (Pi.single j 1)) = rootVec τ K (Pi.single j 1))
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) : h (rootVec τ K α) = rootVec τ K α := by
  induction hα with
  | basis j => exact hs j
  | reflect i hv ih => exact rootVec_fixed_reflect (hn i) hv ih

theorem commute_weylElt
    {h : Module.End K (RootModule τ K)} {i : Fin τ.rank}
    (hx : h * xOp τ K i 1 = xOp τ K i 1 * h) (hy : h * yOp τ K i (-1) = yOp τ K i (-1) * h) :
    h * (weylElt τ K i 1 : Module.End K (RootModule τ K)) =
      (weylElt τ K i 1 : Module.End K (RootModule τ K)) * h := by
  have hw : (weylElt τ K i 1 : Module.End K (RootModule τ K)) =
      xOp τ K i 1 * yOp τ K i (-1) * xOp τ K i 1 := by
    rw [coe_weylElt, inv_one, Units.val_one]
  rw [hw]
  calc h * (xOp τ K i 1 * yOp τ K i (-1) * xOp τ K i 1)
      = (h * xOp τ K i 1) * yOp τ K i (-1) * xOp τ K i 1 := by simp only [mul_assoc]
    _ = xOp τ K i 1 * (h * yOp τ K i (-1)) * xOp τ K i 1 := by
      rw [hx]
      simp only [mul_assoc]
    _ = xOp τ K i 1 * yOp τ K i (-1) * (h * xOp τ K i 1) := by
      rw [hy]
      simp only [mul_assoc]
    _ = xOp τ K i 1 * yOp τ K i (-1) * xOp τ K i 1 * h := by
      rw [hx]
      simp only [mul_assoc]

theorem rootVec_fixed_of_foldr
    {h : Module.End K (RootModule τ K)}
    (hn : ∀ i, h * (weylElt τ K i 1 : Module.End K (RootModule τ K)) =
      (weylElt τ K i 1 : Module.End K (RootModule τ K)) * h)
    {v : Fin τ.rank → ℤ} (hv : IsRoot τ v) (u : List (Fin τ.rank))
    (hfix : h (rootVec τ K (u.foldr (reflect τ) v)) = rootVec τ K (u.foldr (reflect τ) v)) :
    h (rootVec τ K v) = rootVec τ K v := by
  induction u with
  | nil => exact hfix
  | cons i u ih =>
    apply ih
    have hβ : IsRoot τ (u.foldr (reflect τ) v) := by
      clear ih hfix
      induction u with
      | nil => exact hv
      | cons j u ih' => exact .reflect j ih'
    have := rootVec_fixed_reflect (hn i) (.reflect i hβ) hfix
    rwa [reflect_reflect] at this

theorem eq_one_of_fixes_simple
    {h : Module.End K (RootModule τ K)}
    (hx : ∀ i, h * xOp τ K i 1 = xOp τ K i 1 * h)
    (hy : ∀ i, h * yOp τ K i (-1) = yOp τ K i (-1) * h)
    (hs : ∀ j, h (rootVec τ K (Pi.single j 1)) = rootVec τ K (Pi.single j 1)) : h = 1 := by
  have hr : ∀ α, IsRoot τ α → h (rootVec τ K α) = rootVec τ K α :=
    fun α hα => rootVec_fixed_of_simple (fun i => commute_weylElt (hx i) (hy i)) hs hα
  refine Finsupp.lhom_ext' fun b => LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, Module.End.one_apply]
  rcases b with i | ⟨α, hα⟩
  · change h (hVec τ K i) = hVec τ K i
    have key := congrArg (fun f : Module.End K (RootModule τ K) =>
      f (rootVec τ K (-Pi.single i 1))) (hx i)
    simp only [Module.End.mul_apply, hr _ (isRoot_neg_single τ i), xOp_rootVec_neg_single',
      one_smul, one_pow, map_add, hr _ (isRoot_single τ i)] at key
    exact add_left_cancel (add_right_cancel key)
  · rw [← rootVec_eq_single hα]
    exact hr α hα

theorem wordProd_smul {τ : Tag} (l : List (Fin τ.rank)) (v : Fin τ.rank → ℤ) :
    (coxeterSystem τ).wordProd l • v = l.foldr (reflect τ) v := by
  induction l with
  | nil => rw [CoxeterSystem.wordProd_nil, one_smul, List.foldr_nil]
  | cons i l ih => rw [CoxeterSystem.wordProd_cons, mul_smul, ih, simple_smul, List.foldr_cons]

theorem mem_shortModule_of_mem
    (hp : (ReeTag.F4.prime : K) = 0) {g : ModGL ReeTag.F4.tag K}
    (hg : g ∈ adjointGroup ReeTag.F4.tag K) {v : RootModule ReeTag.F4.tag K} (hv : v ∈
        ReeTag.F4.shortModule K) :
    (g : Module.End K (RootModule ReeTag.F4.tag K)) v ∈ ReeTag.F4.shortModule K := by
  induction hg using Subgroup.closure_induction'' generalizing v with
  | mem g hg =>
    obtain ⟨i, c, h | h⟩ := hg
    · rw [h]
      exact xOp_mem_shortModule K hp i c hv
    · rw [h]
      exact yOp_mem_shortModule K hp i c hv
  | inv_mem g hg =>
    obtain ⟨i, c, h | h⟩ := hg
    · rw [show g = xUnit ReeTag.F4.tag K i c from Units.ext h, coe_xUnit_inv]
      exact xOp_mem_shortModule K hp i (-c) hv
    · rw [show g = yUnit ReeTag.F4.tag K i c from Units.ext h, coe_yUnit_inv]
      exact yOp_mem_shortModule K hp i (-c) hv
  | one => simpa using hv
  | mul g g' _ _ ihg ihg' =>
    rw [Units.val_mul, Module.End.mul_apply]
    exact ihg (ihg' hv)

theorem rootVec_mem_shortModule {β : Fin ReeTag.F4.tag.rank → ℤ} (hβ : β ∈ ReeTag.F4.shortRoots) :
    rootVec ReeTag.F4.tag K β ∈ ReeTag.F4.shortModule K :=
  Submodule.subset_span (Or.inr ⟨β, hβ, rfl⟩)

theorem quadForm_neg (α : Fin ReeTag.F4.tag.rank →
    ℤ) : ReeTag.F4.quadForm (-α) = ReeTag.F4.quadForm α := by
  simp [quadForm, Matrix.mulVec_neg]

theorem neg_mem_shortRoots {β : Fin ReeTag.F4.tag.rank → ℤ} (hβ : β ∈ ReeTag.F4.shortRoots) :
    -β ∈ ReeTag.F4.shortRoots :=
  ⟨IsRoot.neg hβ.1, by rw [lengthParam, quadForm_neg]; exact hβ.2⟩

theorem isRoot_of_memDec
    {v : Fin ReeTag.F4.tag.rank → ℤ}
    (h : ReeTag.F4.tag.stringData.memDec ReeTag.F4.tag.rootCertificate v = true) : IsRoot
        ReeTag.F4.tag v :=
  (StringData.memDec_iff ReeTag.F4.tag.rootCertificate_check ReeTag.F4.tag.stringData_check).1 h

theorem not_isRoot_of_memDec
    {v : Fin ReeTag.F4.tag.rank → ℤ}
    (h : ReeTag.F4.tag.stringData.memDec ReeTag.F4.tag.rootCertificate v = false) : ¬IsRoot
        ReeTag.F4.tag v := fun hv => by
  rw [← StringData.memDec_iff ReeTag.F4.tag.rootCertificate_check ReeTag.F4.tag.stringData_check,
      h] at hv
  exact Bool.false_ne_true hv

theorem mem_shortRoots_of_memDec
    {v : Fin ReeTag.F4.tag.rank → ℤ}
    (h : ReeTag.F4.tag.stringData.memDec ReeTag.F4.tag.rootCertificate v = true) (hq :
        ReeTag.F4.quadForm v = 2) :
    v ∈ ReeTag.F4.shortRoots :=
  ⟨isRoot_of_memDec h, lengthParam_eq_one_iff.2 hq⟩

theorem mem_shortKernel {g : adjointGroup ReeTag.F4.tag K} :
    g ∈ ReeTag.F4.shortKernel K ↔ ∀ v ∈ ReeTag.F4.shortModule K, glRep _ g v = v :=
  Iff.rfl

theorem shortKernel_normal
    (hp : (ReeTag.F4.prime : K) = 0) : (ReeTag.F4.shortKernel K).Normal := by
  refine ⟨fun g hg x v hv => ?_⟩
  have hv' : glRep _ x⁻¹ v ∈ ReeTag.F4.shortModule K := mem_shortModule_of_mem hp (x⁻¹).2 hv
  rw [map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, hg _ hv',
    ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]

theorem negOne_smul_single (i : Fin ReeTag.F4.tag.rank) :
    ReeTag.F4.negOne • (Pi.single i 1 : Fin ReeTag.F4.tag.rank → ℤ) = -Pi.single i 1 := by
  rw [show ReeTag.F4.negOne = (coxeterSystem ReeTag.F4.tag).wordProd ReeTag.F4.negOneWord from rfl,
    wordProd_smul]
  revert i
  decide +kernel

theorem negOne_smul (v : Fin ReeTag.F4.tag.rank → ℤ) : ReeTag.F4.negOne • v = -v := by
  have h : weylAction (isFiniteType_cartan ReeTag.F4.tag) ReeTag.F4.negOne = -LinearMap.id := by
    refine LinearMap.pi_ext fun i x => ?_
    rw [← mul_one x, ← smul_eq_mul, Pi.single_smul, map_smul, map_smul, ← smul_def,
      negOne_smul_single]
    simp
  rw [smul_def, h]
  rfl

theorem shortPair_spec : ∀ i : Fin ReeTag.F4.tag.rank,
    (ReeTag.F4.tag.stringData.memDec ReeTag.F4.tag.rootCertificate (ReeTag.F4.shortPair i).1 = true
        ∧
      ReeTag.F4.quadForm (ReeTag.F4.shortPair i).1 = 2) ∧
    ((ReeTag.F4.shortPair i).2 = 0 ∨
      (ReeTag.F4.tag.stringData.memDec ReeTag.F4.tag.rootCertificate (ReeTag.F4.shortPair i).2 =
          true ∧
        ReeTag.F4.quadForm (ReeTag.F4.shortPair i).2 = 2)) ∧
    (Pi.single i 1 : Fin ReeTag.F4.tag.rank →
        ℤ) = (ReeTag.F4.shortPair i).1 - (ReeTag.F4.shortPair i).2 := by
  decide +kernel

theorem eq_one_of_forall_shortRoots
    {w : WeylGroup ReeTag.F4.tag} (hw : ∀ β ∈ ReeTag.F4.shortRoots, w • β = β) :
    w = 1 := by
  refine ext_single fun i => ?_
  obtain ⟨⟨h1, h1'⟩, h2, he⟩ := shortPair_spec i
  rw [one_smul, he, smul_sub, hw _ (mem_shortRoots_of_memDec h1 h1')]
  rcases h2 with h2 | ⟨h2, h2'⟩
  · rw [h2, smul_zero]
  · rw [hw _ (mem_shortRoots_of_memDec h2 h2')]

theorem longWitness_spec : ∀ j : Fin ReeTag.F4.tag.rank,
    (ReeTag.F4.tag.stringData.memDec ReeTag.F4.tag.rootCertificate (Pi.single j 1) = true ∧
      ReeTag.F4.quadForm (Pi.single j 1) = 2) ∨
    (ReeTag.F4.witnessRoot j ≠ ReeTag.F4.witnessSingle j ∧
        ReeTag.F4.witnessRoot j ≠ -ReeTag.F4.witnessSingle j ∧
      ReeTag.F4.tag.stringData.memDec ReeTag.F4.tag.rootCertificate (ReeTag.F4.witnessRoot j +
          ReeTag.F4.witnessSingle j) =
        true ∧
      ReeTag.F4.quadForm (ReeTag.F4.witnessRoot j + ReeTag.F4.witnessSingle j) = 2 ∧
      ReeTag.F4.tag.stringData.memDec ReeTag.F4.tag.rootCertificate (ReeTag.F4.witnessRoot j -
          ReeTag.F4.witnessSingle j) =
        false) := by
  decide +kernel

theorem rootVec_single_fixed
    {h : Module.End K (RootModule ReeTag.F4.tag K)} (hh : PreservesWeights h)
    (hx : ∀ i, h * xOp ReeTag.F4.tag K i 1 = xOp ReeTag.F4.tag K i 1 * h)
    (hn : ∀ i, h * (weylElt ReeTag.F4.tag K i 1 : Module.End K (RootModule ReeTag.F4.tag K)) =
      (weylElt ReeTag.F4.tag K i 1 : Module.End K (RootModule ReeTag.F4.tag K)) * h)
    (hI : ∀ β ∈ ReeTag.F4.shortRoots,
        h (rootVec ReeTag.F4.tag K β) = rootVec ReeTag.F4.tag K β) (j : Fin ReeTag.F4.tag.rank) :
    h (rootVec ReeTag.F4.tag K (Pi.single j 1)) = rootVec ReeTag.F4.tag K (Pi.single j 1) := by
  rcases longWitness_spec j with ⟨h1, h2⟩ | ⟨h1, h2, h3, h4, h5⟩
  · exact hI _ (mem_shortRoots_of_memDec h1 h2)
  · have hα : IsRoot ReeTag.F4.tag (ReeTag.F4.witnessRoot j) := by
      unfold witnessRoot
      induction (ReeTag.F4.longWitness j).1 with
      | nil => exact .basis j
      | cons i u ih => exact .reflect i ih
    exact rootVec_fixed_of_foldr hn (.basis j) _ (rootVec_fixed_of_witness hh (hx _) hα h1 h2
      (isRoot_of_memDec h3) (not_isRoot_of_memDec h5) (hI _ (mem_shortRoots_of_memDec h3 h4)))

theorem shortKernel_le_B
    (S : RootSubgroups ReeTag.F4.tag K) [Finite K] (hp : (ReeTag.F4.prime : K) = 0) :
    ReeTag.F4.shortKernel K ≤ S.toRootGroupData.B := by
  intro g hg
  obtain ⟨m, b₁, hb₁, b₂, hb₂, rfl⟩ := RootGroupData.exists_mem_doubleCoset
    (D := S.toRootGroupData) S.simple_le_normalizer_Ui S.rankOne S.closure_B_union_n g
  have hQ : ((m : monomialGroup ReeTag.F4.tag K) : adjointGroup ReeTag.F4.tag K) * (b₂ * b₁) ∈
      ReeTag.F4.shortKernel K := by
    have := (shortKernel_normal hp).conj_mem _ hg b₁⁻¹
    convert this using 1
    group
  have hb : b₂ * b₁ ∈ S.toRootGroupData.B := mul_mem hb₂ hb₁
  have hw : (weylHom ReeTag.F4.tag K m)⁻¹ = 1 := eq_one_of_forall_shortRoots fun β hβ =>
    inv_smul_eq_of_fixes S m hb hβ.1 (hQ _ (rootVec_mem_shortModule hβ))
      (hQ _ (rootVec_mem_shortModule (neg_mem_shortRoots hβ)))
  have hmH : (m : adjointGroup ReeTag.F4.tag K) ∈ S.toRootGroupData.H :=
    (RootGroupData.mem_H_iff (D := S.toRootGroupData)).2 ⟨m, inv_eq_one.1 hw, rfl⟩
  exact mul_mem (mul_mem hb₁ (S.toRootGroupData.H_le_B hmH)) hb₂

theorem preservesWeights_of_mem_shortKernel
    (S : RootSubgroups ReeTag.F4.tag K) [Finite K]
    (hp : (ReeTag.F4.prime : K) = 0) {g : adjointGroup ReeTag.F4.tag K} (hg : g ∈
        ReeTag.F4.shortKernel K) :
    PreservesWeights (glRep _ g) := by
  obtain ⟨n, hn⟩ := weylHom_surjective (τ := ReeTag.F4.tag) (K := K) ReeTag.F4.negOne
  have hn' : ∀ v : Fin ReeTag.F4.tag.rank → ℤ, weylHom ReeTag.F4.tag K n • v = -v := fun v => by
    rw [hn]
    exact negOne_smul v
  have hc : (n : adjointGroup ReeTag.F4.tag K)⁻¹ * g * (n : adjointGroup ReeTag.F4.tag K) ∈
      ReeTag.F4.shortKernel K := by
    have := (shortKernel_normal hp).conj_mem _ hg (n : adjointGroup ReeTag.F4.tag K)⁻¹
    rwa [inv_inv] at this
  exact preservesWeights_of_isUpper n hn' (isUpper_of_mem_B S (shortKernel_le_B S hp hg))
    (isUpper_of_mem_B S (shortKernel_le_B S hp hc))

theorem commute_of_mem_shortKernel
    (S : RootSubgroups ReeTag.F4.tag K) [Finite K]
    (hp : (ReeTag.F4.prime : K) = 0) {g : adjointGroup ReeTag.F4.tag K} (hg : g ∈
        ReeTag.F4.shortKernel K)
    {α : Root ReeTag.F4.tag} {s : ℤ} (hs : 0 < s * height α.1) {x : adjointGroup ReeTag.F4.tag K}
    (hx : x ∈ S.X α) : g * x = x * g := by
  have hz : g * x * g⁻¹ * x⁻¹ ∈ ReeTag.F4.shortKernel K := by
    have := mul_mem hg ((shortKernel_normal hp).conj_mem _ (inv_mem hg) x)
    rwa [← mul_assoc, ← mul_assoc] at this
  exact commute_of_preservesWeights (preservesWeights_of_mem_shortKernel S hp hg)
    (preservesWeights_of_mem_shortKernel S hp (inv_mem hg))
    (preservesWeights_of_mem_shortKernel S hp hz) (raisesHeight_of_mem_X S hs hx)

theorem shortKernel_eq_bot_of_rootSubgroups
    (S : RootSubgroups ReeTag.F4.tag K) [Finite K]
    (hp : (ReeTag.F4.prime : K) = 0) : ReeTag.F4.shortKernel K = ⊥ := by
  refine (Subgroup.eq_bot_iff_forall _).2 fun g hg => ?_
  have hx : ∀ i, glRep _ g * xOp ReeTag.F4.tag K i 1 = xOp ReeTag.F4.tag K i 1 * glRep _ g := fun i
      => by
    have := congrArg (glRep _) (commute_of_mem_shortKernel S hp hg (α := simpleRoot ReeTag.F4.tag i)
      (s := 1) (by simp [simpleRoot])
      ((S.mem_simple i (xElement i 1)).2 ⟨1, rfl⟩))
    rwa [map_mul, map_mul] at this
  have hy : ∀ i, glRep _ g * yOp ReeTag.F4.tag K i (-1) = yOp ReeTag.F4.tag K i (-1) * glRep _
      g := fun i => by
    have := congrArg (glRep _) (commute_of_mem_shortKernel S hp hg (α :=
        -simpleRoot ReeTag.F4.tag i)
      (s := -1) (by simp [simpleRoot])
      ((S.mem_neg_simple i (yElement i (-1))).2 ⟨-1, rfl⟩))
    rwa [map_mul, map_mul] at this
  have h1 : glRep _ g = 1 := eq_one_of_fixes_simple hx hy
    (rootVec_single_fixed (preservesWeights_of_mem_shortKernel S hp hg) hx
      (fun i => commute_weylElt (hx i) (hy i))
      (fun β hβ => hg _ (rootVec_mem_shortModule hβ)))
  exact glRep_injective _ (by rw [h1, map_one])

theorem shortFaithful_of_rootSubgroups
    (S : RootSubgroups ReeTag.F4.tag K) [Finite K]
    (hp : (ReeTag.F4.prime : K) = 0) : ReeTag.F4.ShortFaithful K := by
  intro g hg h
  have : (⟨g, hg⟩ : adjointGroup ReeTag.F4.tag K) ∈ ReeTag.F4.shortKernel K := h
  rw [shortKernel_eq_bot_of_rootSubgroups S hp, Subgroup.mem_bot] at this
  exact congrArg Subtype.val this

theorem f4_shortFaithful
    (K : Type) [Field K] [Finite K] [CharP K 2] :
    ReeTag.F4.ShortFaithful K :=
  shortFaithful_of_rootSubgroups (CFSG.StandardType.F4ExplicitPos.B3Exact.f4RootSubgroups K)
    (CFSG.StandardType.F4ExplicitPos.B3Exact.Narrow.F4_prime_cast_eq_zero K)

end CFSG.StandardType.F4ExplicitPos.B3Faithful

end

end
