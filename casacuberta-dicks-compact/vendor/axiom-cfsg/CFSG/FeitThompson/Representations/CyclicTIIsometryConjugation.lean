/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/CyclicTIIsometryConjugation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.CoherentExtensionNonrealConjPairs
import CFSG.FeitThompson.Representations.ConjugatePairsDisjointBlocksCoherence
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
import CFSG.FeitThompson.Representations.CyclicTIIsometryUnique
import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
import CFSG.FeitThompson.Representations.DegreeZeroIsometryDisjointConjPairs
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.OddNormalInducedBlocksConjPairs
import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open scoped ComplexConjugate

theorem star_mem_virtualChars {X : Type*} [Group X] [Finite X] {f : X → ℂ}
    (hf : f ∈ virtualChars X) : star f ∈ virtualChars X := by
  rw [virtualChars_eq_span_Irr] at hf ⊢
  exact star_mem_span_of_star_mem (fun _ hχ => star_mem_Irr hχ) hf

variable {X Y : Type*} [Group X] [Group Y]

def classFun.starₗ (X : Type*) [Group X] : classFun X →ₗ⋆[ℂ] classFun X where
  toFun f := ⟨star (f : X → ℂ), star_mem_classFun f.2⟩
  map_add' f g := Subtype.ext (star_add (f : X → ℂ) g)
  map_smul' c f := Subtype.ext (star_smul c (f : X → ℂ))

@[simp]
theorem classFun.coe_starₗ (f : classFun X) :
    (classFun.starₗ X f : X → ℂ) = star (f : X → ℂ) := (rfl)

theorem classFun.starₗ_apply_apply (f : classFun X) (x : X) :
    (classFun.starₗ X f : X → ℂ) x = conj ((f : X → ℂ) x) := (rfl)

@[simp]
theorem classFun.starₗ_starₗ (f : classFun X) :
    classFun.starₗ X (classFun.starₗ X f) = f := Subtype.ext (star_star _)

@[simp]
theorem classFun.starₗ_principalClassFun :
    classFun.starₗ X (principalClassFun X) = principalClassFun X := Subtype.ext (by simp)

theorem classFun.cfInner_starₗ_starₗ [Fintype X] (f h : classFun X) :
    cfInner (classFun.starₗ X f : X → ℂ) (classFun.starₗ X h : X → ℂ)
      = conj (cfInner (f : X → ℂ) (h : X → ℂ)) := by
  simp [cfInner_star_star]

def classFun.starConj (σ : classFun X →ₗ[ℂ] classFun Y) : classFun X →ₗ[ℂ] classFun Y where
  toFun f := classFun.starₗ Y (σ (classFun.starₗ X f))
  map_add' f g := by simp
  map_smul' c f := by simp

@[simp]
theorem classFun.starConj_apply (σ : classFun X →ₗ[ℂ] classFun Y) (f : classFun X) :
    classFun.starConj σ f = classFun.starₗ Y (σ (classFun.starₗ X f)) := (rfl)

theorem classFun.coe_starConj_apply (σ : classFun X →ₗ[ℂ] classFun Y) (f : classFun X) :
    (classFun.starConj σ f : Y → ℂ) = star (σ (classFun.starₗ X f) : Y → ℂ) := (rfl)

@[simp]
theorem classFun.starConj_starConj (σ : classFun X →ₗ[ℂ] classFun Y) :
    classFun.starConj (classFun.starConj σ) = σ := by
  ext f x
  simp

variable {G : Type*} [Group G] [Fintype G] {W W1 W2 : Subgroup G} [Fintype ↥W]
  {σ : classFun ↥W →ₗ[ℂ] classFun G}

namespace IsCyclicTIIsometry

theorem starConj (hσ : IsCyclicTIIsometry W W1 W2 σ) :
    IsCyclicTIIsometry W W1 W2 (classFun.starConj σ) where
  inner_eq f h := by
    simp only [classFun.starConj_apply, classFun.coe_starₗ, cfInner_star_star, hσ.inner_eq,
      Complex.conj_conj]
  map_virtualChars f hf := by
    simp only [classFun.starConj_apply, classFun.coe_starₗ]
    exact star_mem_virtualChars (hσ.map_virtualChars _ (by
      simpa [classFun.coe_starₗ] using star_mem_virtualChars hf))
  map_principalClassFun := by simp [hσ.map_principalClassFun]
  eq_indClassFun f hf := by
    have hstar : (σ (classFun.starₗ ↥W f) : G → ℂ) = indClassFun W (star (f : ↥W → ℂ)) :=
      hσ.eq_indClassFun _ fun x hx => by simp [hf x hx]
    simp only [classFun.starConj_apply, classFun.coe_starₗ, hstar]
    rw [show (star (indClassFun W (star (f : ↥W → ℂ))) : G → ℂ)
        = fun y => conj (indClassFun W (star (f : ↥W → ℂ)) y) from rfl, conj_indClassFun]
    simp

theorem starConj_eq_self (h : IsCyclicTIPair W W1 W2) (hσ : IsCyclicTIIsometry W W1 W2 σ) :
    classFun.starConj σ = σ :=
  eq_of_isCyclicTIIsometry h hσ.starConj hσ

theorem map_starₗ (h : IsCyclicTIPair W W1 W2) (hσ : IsCyclicTIIsometry W W1 W2 σ)
    (f : classFun ↥W) : σ (classFun.starₗ ↥W f) = classFun.starₗ G (σ f) := by
  have hf := congrArg (fun u : classFun ↥W →ₗ[ℂ] classFun G => u f) (hσ.starConj_eq_self h)
  simp only [classFun.starConj_apply] at hf
  rw [← hf, classFun.starₗ_starₗ]

theorem apply_starₗ_apply (h : IsCyclicTIPair W W1 W2) (hσ : IsCyclicTIIsometry W W1 W2 σ)
    (f : classFun ↥W) (g : G) :
    (σ (classFun.starₗ ↥W f) : G → ℂ) g = conj ((σ f : G → ℂ) g) := by
  rw [hσ.map_starₗ h f, classFun.starₗ_apply_apply]

end IsCyclicTIIsometry

end CFSG.FeitThompson

end
