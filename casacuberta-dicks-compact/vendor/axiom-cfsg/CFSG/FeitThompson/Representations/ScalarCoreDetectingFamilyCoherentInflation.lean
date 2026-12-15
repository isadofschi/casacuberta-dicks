/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/ScalarCoreDetectingFamilyCoherentInflation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
import CFSG.FeitThompson.Representations.AbelianByAbelianFrobeniusCharacters
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeTILocalBridgeSupportNorm
public import CFSG.FeitThompson.Representations.QuotientIrreducibleCharsDegreeSum
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Presheaf

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {L : Type*} [Group L] {N K : Subgroup L} [N.Normal]

theorem mk_mem_map_mk'_iff_of_le (hNK : N ≤ K) (z : L) :
    (QuotientGroup.mk z : L ⧸ N) ∈ Subgroup.map (QuotientGroup.mk' N) K ↔ z ∈ K := by
  have hker : (QuotientGroup.mk' N).ker ≤ K := by rw [QuotientGroup.ker_mk']; exact hNK
  have h := Subgroup.comap_map_eq_self (f := (QuotientGroup.mk' N)) (H := K) hker
  refine ⟨fun hz => ?_, fun hz => ⟨z, hz, rfl⟩⟩
  have hmem : z ∈ Subgroup.comap (QuotientGroup.mk' N) (Subgroup.map (QuotientGroup.mk' N) K) :=
    Subgroup.mem_comap.2 hz
  rwa [h] at hmem

def quotSubgroupHom (N K : Subgroup L) [N.Normal] :
    ↥K →* ↥(Subgroup.map (QuotientGroup.mk' N) K) where
  toFun x := ⟨QuotientGroup.mk (x : L), ⟨x, x.2, rfl⟩⟩
  map_one' := rfl
  map_mul' _ _ := rfl

@[simp] theorem coe_quotSubgroupHom_apply (x : ↥K) :
    ((quotSubgroupHom N K x : ↥(Subgroup.map (QuotientGroup.mk' N) K)) : L ⧸ N)
      = QuotientGroup.mk (x : L) := (rfl)

theorem surjective_quotSubgroupHom : Function.Surjective (quotSubgroupHom N K) := by
  rintro ⟨z, x, hx, hxz⟩
  exact ⟨⟨x, hx⟩, Subtype.ext hxz⟩

noncomputable def deflateChar (N K : Subgroup L) [N.Normal]
    (θ : ↥(Subgroup.map (QuotientGroup.mk' N) K) → ℂ) : ↥K → ℂ := θ ∘ quotSubgroupHom N K

theorem deflateChar_apply (θ : ↥(Subgroup.map (QuotientGroup.mk' N) K) → ℂ) (x : ↥K) :
    deflateChar N K θ x = θ (quotSubgroupHom N K x) := (rfl)

theorem deflateChar_mk (θ : ↥(Subgroup.map (QuotientGroup.mk' N) K) → ℂ) {x : L} (hx : x ∈ K)
    (hx' : (QuotientGroup.mk x : L ⧸ N) ∈ Subgroup.map (QuotientGroup.mk' N) K) :
    deflateChar N K θ ⟨x, hx⟩ = θ ⟨QuotientGroup.mk x, hx'⟩ := by
  rw [deflateChar_apply]
  rfl

@[simp] theorem deflateChar_one (θ : ↥(Subgroup.map (QuotientGroup.mk' N) K) → ℂ) :
    deflateChar N K θ 1 = θ 1 := by
  rw [deflateChar_apply, map_one]

theorem deflateChar_mem_Irr {θ : ↥(Subgroup.map (QuotientGroup.mk' N) K) → ℂ}
    (hθ : θ ∈ Irr ↥(Subgroup.map (QuotientGroup.mk' N) K)) : deflateChar N K θ ∈ Irr ↥K :=
  FrobeniusInduction.mem_Irr_comp_of_surjective surjective_quotSubgroupHom hθ

theorem deflateChar_injective :
    Function.Injective (deflateChar N K : (↥(Subgroup.map (QuotientGroup.mk' N) K) → ℂ) → ↥K → ℂ) :=
  fun _ _ h => funext fun y => by
    obtain ⟨x, rfl⟩ := surjective_quotSubgroupHom (N := N) (K := K) y
    exact congrFun h x

theorem indClassFun_comp_mk [Fintype L] [Fintype (L ⧸ N)] (hNK : N ≤ K)
    (θ : ↥(Subgroup.map (QuotientGroup.mk' N) K) → ℂ) :
    indClassFun (Subgroup.map (QuotientGroup.mk' N) K) θ ∘ QuotientGroup.mk
      = indClassFun K (deflateChar N K θ) := by
  classical
  funext y
  rw [Function.comp_apply, indClassFun_apply, indClassFun_apply]
  have hval : ∀ t : L, (if h : (QuotientGroup.mk t : L ⧸ N)⁻¹ * (QuotientGroup.mk y : L ⧸ N)
      * (QuotientGroup.mk t : L ⧸ N) ∈ Subgroup.map (QuotientGroup.mk' N) K then θ ⟨_, h⟩ else 0)
      = (if h : t⁻¹ * y * t ∈ K then deflateChar N K θ ⟨t⁻¹ * y * t, h⟩ else 0) := by
    intro t
    have hmk : (QuotientGroup.mk t : L ⧸ N)⁻¹ * (QuotientGroup.mk y : L ⧸ N)
        * (QuotientGroup.mk t : L ⧸ N) = (QuotientGroup.mk (t⁻¹ * y * t) : L ⧸ N) := by
      simp [QuotientGroup.mk_mul, QuotientGroup.mk_inv]
    rw [hmk]
    by_cases hmem : t⁻¹ * y * t ∈ K
    · rw [dite_eq_left ((mk_mem_map_mk'_iff_of_le hNK _).2 hmem), dite_eq_left hmem]
      rfl
    · rw [dite_eq_right (fun h => hmem ((mk_mem_map_mk'_iff_of_le hNK _).1 h)), dite_eq_right hmem]
  have h1 := sum_comp_mk (N := N)
    (fun s : L ⧸ N => (if h : s⁻¹ * (QuotientGroup.mk y : L ⧸ N) * s
      ∈ Subgroup.map (QuotientGroup.mk' N) K then θ ⟨_, h⟩ else 0))
  rw [Finset.sum_congr rfl (fun t _ => hval t)] at h1
  have hcard : (Nat.card N) * (Nat.card (Subgroup.map (QuotientGroup.mk' N) K))
      = Nat.card K := card_mul_card_map_mk' hNK
  have hNne : (Nat.card N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Nat.card_pos.ne'
  have hMne : (Nat.card (Subgroup.map (QuotientGroup.mk' N) K) : ℂ) ≠ 0 :=
    Nat.cast_ne_zero.2 Nat.card_pos.ne'
  have hKc : (Nat.card K : ℂ) = (Nat.card N : ℂ)
      * (Nat.card (Subgroup.map (QuotientGroup.mk' N) K) : ℂ) := by
    rw [← Nat.cast_mul, hcard]
  rw [hKc, h1]
  field_simp

end CFSG.FeitThompson
