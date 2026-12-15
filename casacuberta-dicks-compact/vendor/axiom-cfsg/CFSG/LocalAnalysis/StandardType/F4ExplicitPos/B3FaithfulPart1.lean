/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/StandardType/F4ExplicitPos/B3FaithfulPart1.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: imports CFSG.LieType.Ree.Duality restored (the pruner lost them; note 213 wave 2c).
public import CFSG.LieType.Ree.Duality
-- VENDOR: unused imports `Q3.ModelOddCentralizerGauss*`, `Monster.B.Fischer.Fi22Order` dropped, used modules imported directly (axiom_stage_fixes.sh, note 213 wave 2c).

import CFSG.Assembly.Defs
import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyStrings
public import CFSG.Blueprint.ChevalleyWeyl
import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
import CFSG.CharacterTheory.Semidihedral.NormalForm
import CFSG.CharacterTheory.Semidihedral.Presentation
import CFSG.CharacterTheory.Semidihedral.Subgroups
import CFSG.ClassicalGroups.Unitary.Form
import CFSG.ClassicalInvolution.SL2Facts
import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.NativeTorus
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.Mirror
import CFSG.LieType.Steinberg.Basic
import CFSG.LieType.Steinberg.Bridge
import CFSG.LieType.Steinberg.CentralExt.SUThree
import CFSG.LieType.Steinberg.PartBHalfSpace
import CFSG.LieType.Steinberg.PartBRankOne
import CFSG.LieType.Universal.SymplecticRoots
import CFSG.LieType.Universal.Unitary.Extras.Basic
import CFSG.LieType.Universal.Unitary.Extras.Torus
import CFSG.LieType.Universal.Unitary.Roots.Generation
import CFSG.LieType.Universal.Unitary.Roots.Levels
import CFSG.LieType.Universal.Unitary.Roots.Monomial
import CFSG.Open.MatrixModelCore
import CFSG.Open.StatedDefs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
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

theorem exists_apply_ne_zero_of_mul {f g : Module.End K (RootModule τ K)} {a b : Label τ}
    (h : (f * g) (Finsupp.single b 1) a ≠ 0) :
    ∃ c, f (Finsupp.single c 1) a ≠ 0 ∧ g (Finsupp.single b 1) c ≠ 0 := by
  rw [Module.End.mul_apply, ← Finsupp.sum_single (g (Finsupp.single b 1)), Finsupp.sum, map_sum,
    Finsupp.finsetSum_apply] at h
  obtain ⟨c, hc, hc'⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  rw [← Finsupp.smul_single_one, map_smul, Finsupp.smul_apply, smul_eq_mul] at hc'
  exact ⟨c, right_ne_zero_of_mul hc', Finsupp.mem_support_iff.mp hc⟩

theorem rootVec_apply_inr
    (γ : Fin τ.rank → ℤ) (δ : {v : Fin τ.rank → ℤ // IsRoot τ v}) :
    rootVec τ K γ (Sum.inr δ) = if γ = δ.1 then 1 else 0 := by
  classical
  by_cases hγ : IsRoot τ γ
  · rw [rootVec_eq_single hγ, Finsupp.single_apply]
    by_cases h : γ = δ.1
    · rw [ite_eq_left h, ite_eq_left (by rw [Sum.inr.injEq]; exact Subtype.ext h)]
    · rw [ite_eq_right h, ite_eq_right fun h' => h (congrArg Subtype.val (Sum.inr_injective h'))]
  · rw [rootVec, dite_eq_right hγ, ite_eq_right fun h : γ = δ.1 => hγ (h ▸ δ.2)]
    rfl

theorem isUpper_mul {f g : Module.End K (RootModule τ K)} (hf : IsUpper f) (hg : IsUpper g) :
    IsUpper (f * g) := by
  intro a b h
  obtain ⟨c, h1, h2⟩ := exists_apply_ne_zero_of_mul h
  exact (hg c b h2).trans (hf a c h1)

theorem preservesWeights_isUpper {f : Module.End K (RootModule τ K)}
    (hf : PreservesWeights f) : IsUpper f :=
  fun a b h => (hf a b h).ge

def upperSubgroup (τ : Tag) (K : Type) [Field K] : Subgroup (adjointGroup τ K) where
  carrier := {g : adjointGroup τ K | IsUpper (glRep (adjointGroup τ K) g) ∧
    IsUpper (glRep (adjointGroup τ K) g⁻¹)}
  mul_mem' {g h} hg hh := by
    refine ⟨?_, ?_⟩
    · rw [map_mul]; exact isUpper_mul hg.1 hh.1
    · show IsUpper (glRep (adjointGroup τ K) ((g * h)⁻¹))
      rw [mul_inv_rev, map_mul]
      exact isUpper_mul hh.2 hg.2
  one_mem' := ⟨by rw [map_one]; exact isUpper_one, by rw [inv_one, map_one]; exact isUpper_one⟩
  inv_mem' {g} hg := ⟨hg.2, by rw [inv_inv]; exact hg.1⟩

theorem isUpper_of_mem_X
    (S : RootSubgroups τ K) {α : Root τ} (hα : 0 < height α.1)
    {g : adjointGroup τ K} (hg : g ∈ S.X α) : IsUpper (glRep _ g) := by
  intro a b h
  by_cases hab : a = b
  · rw [hab]
  · have h' : ((g : ModGL τ K) : Module.End K (RootModule τ K)) (Finsupp.single b 1) a -
        (Finsupp.single b 1 : RootModule τ K) a ≠ 0 := by
      rwa [Finsupp.single_eq_of_ne hab, sub_zero]
    obtain ⟨k, -, hk⟩ := S.weight_shift α g hg a b h'
    rw [hk]
    exact le_add_of_nonneg_right (nsmul_nonneg (fun j => (IsRoot.height_pos_iff α.2).1 hα j) k)

theorem labelWt_eq_of_monomial
    [Finite K] (m : monomialGroup τ K) {a b : Label τ}
    (h : glRep _ (m : adjointGroup τ K) (Finsupp.single b 1) a ≠ 0) :
    labelWt τ a = weylHom τ K m • labelWt τ b :=
  isMonomial_weylHom m a b (by simpa using h)

theorem preservesWeights_of_mem_H
    (S : RootSubgroups τ K) [Finite K] {g : adjointGroup τ K}
    (hg : g ∈ S.toRootGroupData.H) : PreservesWeights (glRep _ g) := by
  obtain ⟨k, hk, rfl⟩ := (RootGroupData.mem_H_iff (D := S.toRootGroupData)).mp hg
  intro a b h
  have := labelWt_eq_of_monomial k h
  change weylHom τ K k = 1 at hk
  rwa [hk, one_smul] at this

theorem B_le_upperSubgroup
    (S : RootSubgroups τ K) [Finite K] :
    S.toRootGroupData.B ≤ upperSubgroup τ K :=
  sup_le (fun _ hg => ⟨preservesWeights_isUpper (preservesWeights_of_mem_H S hg),
      preservesWeights_isUpper (preservesWeights_of_mem_H S (inv_mem hg))⟩)
    (iSup₂_le fun _ hα _ hg => ⟨isUpper_of_mem_X S hα hg, isUpper_of_mem_X S hα (inv_mem hg)⟩)

theorem isUpper_of_mem_B
    (S : RootSubgroups τ K) [Finite K] {g : adjointGroup τ K}
    (hg : g ∈ S.toRootGroupData.B) : IsUpper (glRep _ g) :=
  (B_le_upperSubgroup S hg).1

theorem le_inv_smul_of_fixes
    (S : RootSubgroups τ K) [Finite K] (m : monomialGroup τ K)
    {b : adjointGroup τ K} (hb : b ∈ S.toRootGroupData.B) {β : Fin τ.rank → ℤ} (hβ : IsRoot τ β)
    (h : glRep _ ((m : adjointGroup τ K) * b) (rootVec τ K β) = rootVec τ K β) :
    β ≤ (weylHom τ K m)⁻¹ • β := by
  rw [rootVec_eq_single hβ] at h
  have hne : (glRep _ (m : adjointGroup τ K) * glRep _ b) (Finsupp.single (Sum.inr ⟨β, hβ⟩) 1)
      (Sum.inr ⟨β, hβ⟩) ≠ 0 := by
    rw [← map_mul, h, Finsupp.single_eq_same]
    exact one_ne_zero
  obtain ⟨c, h1, h2⟩ := exists_apply_ne_zero_of_mul hne
  have e1 : β = weylHom τ K m • labelWt τ c := labelWt_eq_of_monomial m h1
  have e2 : β ≤ labelWt τ c := isUpper_of_mem_B S hb _ _ h2
  rwa [e1, inv_smul_smul, ← e1]

theorem inv_smul_eq_of_fixes
    (S : RootSubgroups τ K) [Finite K] (m : monomialGroup τ K)
    {b : adjointGroup τ K} (hb : b ∈ S.toRootGroupData.B) {β : Fin τ.rank → ℤ} (hβ : IsRoot τ β)
    (h₁ : glRep _ ((m : adjointGroup τ K) * b) (rootVec τ K β) = rootVec τ K β)
    (h₂ : glRep _ ((m : adjointGroup τ K) * b) (rootVec τ K (-β)) = rootVec τ K (-β)) :
    (weylHom τ K m)⁻¹ • β = β := by
  have e1 := le_inv_smul_of_fixes S m hb hβ h₁
  have e2 := le_inv_smul_of_fixes S m hb (IsRoot.neg hβ) h₂
  rw [smul_neg, neg_le_neg_iff] at e2
  exact le_antisymm e2 e1

theorem le_of_isUpper_conj
    [Finite K] (n : monomialGroup τ K)
    (hn : ∀ v : Fin τ.rank → ℤ, weylHom τ K n • v = -v) {g : adjointGroup τ K}
    (hg : IsUpper (glRep _ ((n : adjointGroup τ K)⁻¹ * g * (n : adjointGroup τ K))))
    {a b : Label τ}
    (h : glRep _ g (Finsupp.single b 1) a ≠ 0) : labelWt τ a ≤ labelWt τ b := by
  have hg' : g = (n : adjointGroup τ K) *
      ((n : adjointGroup τ K)⁻¹ * g * (n : adjointGroup τ K)) *
      ((n⁻¹ : monomialGroup τ K) : adjointGroup τ K) := by
    rw [Subgroup.coe_inv]
    group
  rw [hg', map_mul, map_mul] at h
  obtain ⟨c, h1, h2⟩ := exists_apply_ne_zero_of_mul h
  obtain ⟨d, h3, h4⟩ := exists_apply_ne_zero_of_mul h1
  have e1 := labelWt_eq_of_monomial n h3
  have e3 := hg d c h4
  have e4 := labelWt_eq_of_monomial n⁻¹ h2
  have hinv : ∀ v : Fin τ.rank → ℤ, (weylHom τ K n)⁻¹ • v = -v := fun v => by
    rw [inv_smul_eq_iff, hn, neg_neg]
  rw [hn] at e1
  rw [map_inv, hinv] at e4
  rw [e4] at e3
  rw [e1]
  exact neg_le.2 e3

theorem preservesWeights_of_isUpper
    [Finite K] (n : monomialGroup τ K)
    (hn : ∀ v : Fin τ.rank → ℤ, weylHom τ K n • v = -v) {g : adjointGroup τ K}
    (hg : IsUpper (glRep _ g))
    (hg' : IsUpper (glRep _ ((n : adjointGroup τ K)⁻¹ * g * (n : adjointGroup τ K)))) :
    PreservesWeights (glRep _ g) :=
  fun a b h => le_antisymm (le_of_isUpper_conj n hn hg' h) (hg a b h)

theorem raisesHeight_mul_left {s : ℤ} {f g : Module.End K (RootModule τ K)}
    (hg : PreservesWeights g) (hf : RaisesHeight s f) : RaisesHeight s (g * f) := by
  intro a b h
  obtain ⟨c, h1, h2⟩ := exists_apply_ne_zero_of_mul h
  rw [hg a c h1]
  exact hf c b h2

theorem raisesHeight_mul_right {s : ℤ} {f g : Module.End K (RootModule τ K)}
    (hf : RaisesHeight s f) (hg : PreservesWeights g) : RaisesHeight s (f * g) := by
  intro a b h
  obtain ⟨c, h1, h2⟩ := exists_apply_ne_zero_of_mul h
  rw [← hg c b h2]
  exact hf a c h1

theorem raisesHeight_sub {s : ℤ} {f g : Module.End K (RootModule τ K)}
    (hf : RaisesHeight s f) (hg : RaisesHeight s g) : RaisesHeight s (f - g) := by
  intro a b h
  rw [LinearMap.sub_apply, Finsupp.sub_apply] at h
  by_cases hf0 : f (Finsupp.single b 1) a = 0
  · rw [hf0, zero_sub, neg_ne_zero] at h
    exact hg a b h
  · exact hf a b hf0

theorem preservesWeights_sub_one {f : Module.End K (RootModule τ K)}
    (hf : PreservesWeights f) : PreservesWeights (f - 1) := by
  intro a b h
  rw [LinearMap.sub_apply, Module.End.one_apply, Finsupp.sub_apply] at h
  by_cases hf0 : f (Finsupp.single b 1) a = 0
  · rw [hf0, zero_sub, neg_ne_zero] at h
    obtain ⟨rfl, -⟩ := Finsupp.single_apply_ne_zero.1 h
    rfl
  · exact hf a b hf0

theorem eq_zero_of_raisesHeight {s : ℤ} {f : Module.End K (RootModule τ K)}
    (hf : RaisesHeight s f) (hp : PreservesWeights f) : f = 0 := by
  refine Finsupp.lhom_ext' fun b => LinearMap.ext_ring (Finsupp.ext fun a => ?_)
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.zero_comp,
    LinearMap.zero_apply, Finsupp.coe_zero, Pi.zero_apply]
  by_contra h
  have h1 := hf a b h
  rw [hp a b h] at h1
  exact lt_irrefl _ h1

theorem raisesHeight_of_mem_X
    (S : RootSubgroups τ K) {s : ℤ} {α : Root τ}
    (hs : 0 < s * height α.1) {g : adjointGroup τ K} (hg : g ∈ S.X α) :
    RaisesHeight s (glRep _ g - 1) := by
  intro a b h
  rw [LinearMap.sub_apply, Module.End.one_apply, Finsupp.sub_apply] at h
  obtain ⟨k, hk, hw⟩ := S.weight_shift α g hg a b h
  have hht : height (labelWt τ a) = height (labelWt τ b) + k * height α.1 := by
    rw [hw]
    simp [height, Finset.sum_add_distrib, Finset.mul_sum]
  have hk' : (0 : ℤ) < k := by exact_mod_cast hk
  have := mul_pos hk' hs
  rw [hht, mul_add]
  linarith [show s * (k * height α.1) = k * (s * height α.1) by ring]

theorem mul_sub_one_mul (A X B : Module.End K (RootModule τ K)) :
    A * (X - 1) * B = A * X * B - A * B :=
  LinearMap.ext fun v => by
    simp only [Module.End.mul_apply, LinearMap.sub_apply, Module.End.one_apply, map_sub]

theorem mul_sub_one (A X : Module.End K (RootModule τ K)) : A * (X - 1) = A * X - A :=
  LinearMap.ext fun v => by
    simp only [Module.End.mul_apply, LinearMap.sub_apply, Module.End.one_apply, map_sub]

theorem commute_of_preservesWeights {s : ℤ} {g x : adjointGroup τ K}
    (hg : PreservesWeights (glRep _ g)) (hgi : PreservesWeights (glRep _ g⁻¹))
    (hz : PreservesWeights (glRep _ (g * x * g⁻¹ * x⁻¹))) (hx : RaisesHeight s (glRep _ x - 1)) :
    g * x = x * g := by
  set z := g * x * g⁻¹ * x⁻¹ with hzdef
  have hzx : z * x = g * x * g⁻¹ := by
    rw [hzdef]
    group
  have h1 : glRep _ g * glRep _ x * glRep _ g⁻¹ = glRep _ z * glRep _ x := by
    rw [← map_mul, ← map_mul, ← map_mul, hzx]
  have h2 : glRep _ g * glRep _ g⁻¹ = 1 := by
    rw [← map_mul, mul_inv_cancel, map_one]
  have key : glRep _ z - 1 =
      glRep _ g * (glRep _ x - 1) * glRep _ g⁻¹ - glRep _ z * (glRep _ x - 1) := by
    rw [mul_sub_one_mul, h1, h2, mul_sub_one]
    exact (sub_sub_sub_cancel_left (1 : Module.End K (RootModule τ K)) (glRep _ z)
      (glRep _ z * glRep _ x)).symm
  have hz1 : glRep _ z - 1 = 0 := by
    refine eq_zero_of_raisesHeight (s := s) ?_ (preservesWeights_sub_one hz)
    rw [key]
    exact raisesHeight_sub (raisesHeight_mul_right (raisesHeight_mul_left hg hx) hgi)
      (raisesHeight_mul_left hz hx)
  have hz1' : z = 1 := glRep_injective _ (by rw [map_one]; exact sub_eq_zero.1 hz1)
  calc g * x = z * (x * g) := by rw [hzdef]; group
    _ = x * g := by rw [hz1', one_mul]

theorem preservesWeights_apply_inr
    {h : Module.End K (RootModule τ K)} (hh : PreservesWeights h)
    (y : RootModule τ K) (γ : {v : Fin τ.rank → ℤ // IsRoot τ v}) :
    h y (Sum.inr γ) = h (Finsupp.single (Sum.inr γ) 1) (Sum.inr γ) * y (Sum.inr γ) := by
  classical
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, Finsupp.add_apply, hx, hy, Finsupp.add_apply, mul_add]
  | single c r =>
    rw [← Finsupp.smul_single_one, map_smul, Finsupp.smul_apply, Finsupp.smul_apply, smul_eq_mul,
      smul_eq_mul]
    by_cases hc : c = Sum.inr γ
    · subst hc
      rw [Finsupp.single_eq_same, mul_one, mul_comm]
    · have h0 : h (Finsupp.single c 1) (Sum.inr γ) = 0 := by
        by_contra hne
        have := hh _ _ hne
        rcases c with i | δ
        · exact γ.2.ne_zero this
        · exact hc (congrArg Sum.inr (Subtype.ext this.symm))
      rw [h0, Finsupp.single_eq_of_ne (Ne.symm hc)]
      ring

theorem xOp_rootVec_apply_add
    (k : Fin τ.rank) (c : K) {α : Fin τ.rank → ℤ} (hα : IsRoot τ α)
    (h₁ : α ≠ Pi.single k 1) (h₂ : α ≠ -Pi.single k 1) (hr : IsRoot τ (α + Pi.single k 1)) :
    xOp τ K k c (rootVec τ K α) (Sum.inr ⟨α + Pi.single k 1, hr⟩) =
      ((stringDown τ k α + 1 : ℕ) : K) * c := by
  have hn : ∀ n : ℕ, (α + (n : ℤ) • Pi.single k 1 = α + Pi.single k 1) ↔ n = 1 := by
    intro n
    constructor
    · intro h
      have := congrFun h k
      simp only [Pi.add_apply, Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one,
        add_right_inj] at this
      exact_mod_cast this
    · rintro rfl
      simp
  rw [xOp_eq_sum_xCoeff, LinearMap.sum_apply, Finsupp.finsetSum_apply]
  simp only [LinearMap.smul_apply, xCoeff_rootVec_of_ne k _ hα h₁ h₂, Finsupp.smul_apply,
    smul_eq_mul, rootVec_apply_inr, hn]
  simp [mul_comm]

theorem stringDown_eq_zero
    {k : Fin τ.rank} {α : Fin τ.rank → ℤ} (hα : IsRoot τ α)
    (h₁ : α ≠ Pi.single k 1) (h₂ : α ≠ -Pi.single k 1) (hq : ¬IsRoot τ (α - Pi.single k 1)) :
    stringDown τ k α = 0 := by
  obtain ⟨-, hs⟩ := isRoot_add_smul_single_iff hα k h₁ h₂
  by_contra h0
  apply hq
  have := (hs (-1)).2 ⟨by omega, by omega⟩
  rwa [neg_one_smul, ← sub_eq_add_neg] at this

theorem rootVec_fixed_of_witness
    {h : Module.End K (RootModule τ K)} (hh : PreservesWeights h)
    {k : Fin τ.rank} (hk : h * xOp τ K k 1 = xOp τ K k 1 * h) {α : Fin τ.rank → ℤ}
    (hα : IsRoot τ α) (h₁ : α ≠ Pi.single k 1) (h₂ : α ≠ -Pi.single k 1)
    (hr : IsRoot τ (α + Pi.single k 1)) (hq : ¬IsRoot τ (α - Pi.single k 1))
    (hfix : h (rootVec τ K (α + Pi.single k 1)) = rootVec τ K (α + Pi.single k 1)) :
    h (rootVec τ K α) = rootVec τ K α := by
  have hμ := hh.apply_rootVec hα
  set μ := h (rootVec τ K α) (Sum.inr ⟨α, hα⟩)
  have hx := xOp_rootVec_apply_add k (1 : K) hα h₁ h₂ hr
  rw [stringDown_eq_zero hα h₁ h₂ hq, zero_add, Nat.cast_one, mul_one] at hx
  have key := congrArg (fun f : Module.End K (RootModule τ K) =>
    f (rootVec τ K α) (Sum.inr ⟨α + Pi.single k 1, hr⟩)) hk
  simp only [Module.End.mul_apply] at key
  rw [preservesWeights_apply_inr hh, ← rootVec_eq_single hr, hfix, hμ, map_smul, Finsupp.smul_apply,
    smul_eq_mul, hx, rootVec_apply_inr, ite_eq_left rfl] at key
  rw [hμ, show μ = 1 by simpa using key.symm, one_smul]

theorem rootVec_fixed_reflect
    {h : Module.End K (RootModule τ K)} {i : Fin τ.rank}
    (hn : h * (weylElt τ K i 1 : Module.End K (RootModule τ K)) =
      (weylElt τ K i 1 : Module.End K (RootModule τ K)) * h)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (hfix : h (rootVec τ K α) = rootVec τ K α) :
    h (rootVec τ K (reflect τ i α)) = rootVec τ K (reflect τ i α) := by
  have hw := weylElt_rootVec (R := K) i 1 hα
  rw [one_zpow, Units.val_one, mul_one] at hw
  have hu : ((-1 : K) ^ stringDown τ i α) ≠ 0 := pow_ne_zero _ (neg_ne_zero.2 one_ne_zero)
  have key := congrArg (fun f : Module.End K (RootModule τ K) => f (rootVec τ K α)) hn
  simp only [Module.End.mul_apply, hfix, hw, map_smul] at key
  exact smul_right_injective _ hu key

end CFSG.StandardType.F4ExplicitPos.B3Faithful
end

end
