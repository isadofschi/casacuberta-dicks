/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/EvenRootCommutatorG2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.EvenRootCommutatorTransport
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootCommutatorOrbitData
public import CFSG.LieType.Chevalley.RootCommutatorPairTable
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.Open.MatrixModelCore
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley RootOps
open scoped commutatorElement

theorem g2_even_root_commutator_table
    {R : Type*} [CommRing R] [CharP R 2] (x y : R) :
    ⁅pinnedX .G2 R ![1, 0] x, pinnedX .G2 R ![0, 1] y⁆ =
        pinnedX .G2 R ![1, 1] (x * y) * pinnedX .G2 R ![1, 2] (x * y ^ 2) *
          pinnedX .G2 R ![1, 3] (x * y ^ 3) * pinnedX .G2 R ![2, 3] (x ^ 2 * y ^ 3) ∧
      ⁅pinnedX .G2 R ![0, 1] x, pinnedX .G2 R ![1, 1] y⁆ =
        pinnedX .G2 R ![2, 3] (x * y ^ 2) * pinnedX .G2 R ![1, 3] (x ^ 2 * y) ∧
      ⁅pinnedX .G2 R ![0, 1] x, pinnedX .G2 R ![1, 2] y⁆ = pinnedX .G2 R ![1, 3] (x * y) ∧
      ⁅pinnedX .G2 R ![1, 0] x, pinnedX .G2 R ![1, 3] y⁆ = pinnedX .G2 R ![2, 3] (x * y) ∧
      ⁅pinnedX .G2 R ![1, 1] x, pinnedX .G2 R ![1, 2] y⁆ = pinnedX .G2 R ![2, 3] (x * y) ∧
      ⁅pinnedX .G2 R ![1, 2] x, pinnedX .G2 R ![0, -1] y⁆ =
        pinnedX .G2 R ![1, 0] (x * y ^ 2) * pinnedX .G2 R ![2, 3] (x ^ 2 * y) ∧
      Commute (pinnedX .G2 R ![1, 0] x) (pinnedX .G2 R ![1, 1] y) ∧
      Commute (pinnedX .G2 R ![1, 0] x) (pinnedX .G2 R ![1, 2] y) ∧
      Commute (pinnedX .G2 R ![1, 0] x) (pinnedX .G2 R ![2, 3] y) ∧
      Commute (pinnedX .G2 R ![0, 1] x) (pinnedX .G2 R ![1, 3] y) ∧
      Commute (pinnedX .G2 R ![0, 1] x) (pinnedX .G2 R ![2, 3] y) ∧
      Commute (pinnedX .G2 R ![1, 1] x) (pinnedX .G2 R ![1, 3] y) ∧
      Commute (pinnedX .G2 R ![1, 1] x) (pinnedX .G2 R ![2, 3] y) ∧
      Commute (pinnedX .G2 R ![1, 2] x) (pinnedX .G2 R ![1, 3] y) ∧
      Commute (pinnedX .G2 R ![1, 2] x) (pinnedX .G2 R ![2, 3] y) ∧
      Commute (pinnedX .G2 R ![1, 3] x) (pinnedX .G2 R ![2, 3] y) := by
  have h2 : (2 : R) = 0 := CharTwo.two_eq_zero
  have h3 : (3 : R) = 1 := by linear_combination h2
  have e5 : orbitCertRoot .G2 5 = ![0, -1] := List.ofFn_injective (by decide +kernel)
  have e6 : orbitCertRoot .G2 6 = ![0, 1] := List.ofFn_injective (by decide +kernel)
  have e7 : orbitCertRoot .G2 7 = ![1, 0] := List.ofFn_injective (by decide +kernel)
  have e8 : orbitCertRoot .G2 8 = ![1, 1] := List.ofFn_injective (by decide +kernel)
  have e9 : orbitCertRoot .G2 9 = ![1, 2] := List.ofFn_injective (by decide +kernel)
  have e10 : orbitCertRoot .G2 10 = ![1, 3] := List.ofFn_injective (by decide +kernel)
  have e11 : orbitCertRoot .G2 11 = ![2, 3] := List.ofFn_injective (by decide +kernel)
  rw [← e5, ← e6, ← e7, ← e8, ← e9, ← e10, ← e11]
  set s₁ : WeylGroup .G2 := simple .G2 ⟨0, by decide⟩
  set s₂ : WeylGroup .G2 := simple .G2 ⟨1, by decide⟩
  have f6 : s₁ • orbitCertRoot .G2 6 = orbitCertRoot .G2 8 := by
    rw [simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have f9 : s₁ • orbitCertRoot .G2 9 = orbitCertRoot .G2 9 := by
    rw [simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have f10 : s₁ • orbitCertRoot .G2 10 = orbitCertRoot .G2 11 := by
    rw [simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have f11 : s₁ • orbitCertRoot .G2 11 = orbitCertRoot .G2 10 := by
    rw [simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have g6 : (s₂ * s₁) • orbitCertRoot .G2 6 = orbitCertRoot .G2 9 := by
    rw [mul_smul, simple_smul, simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have g8 : (s₂ * s₁) • orbitCertRoot .G2 8 = orbitCertRoot .G2 5 := by
    rw [mul_smul, simple_smul, simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have g9 : (s₂ * s₁) • orbitCertRoot .G2 9 = orbitCertRoot .G2 8 := by
    rw [mul_smul, simple_smul, simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have g10 : (s₂ * s₁) • orbitCertRoot .G2 10 = orbitCertRoot .G2 11 := by
    rw [mul_smul, simple_smul, simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have g11 : (s₂ * s₁) • orbitCertRoot .G2 11 = orbitCertRoot .G2 7 := by
    rw [mul_smul, simple_smul, simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have k6 : (s₁ * s₂ * s₁) • orbitCertRoot .G2 6 = orbitCertRoot .G2 9 := by
    rw [mul_smul, mul_smul, simple_smul, simple_smul, simple_smul]
    exact List.ofFn_injective (by decide +kernel)
  have k10 : (s₁ * s₂ * s₁) • orbitCertRoot .G2 10 = orbitCertRoot .G2 10 := by
    rw [mul_smul, mul_smul, simple_smul, simple_smul, simple_smul]
    exact List.ofFn_injective (by decide +kernel)
  have l7 : s₂ • orbitCertRoot .G2 7 = orbitCertRoot .G2 10 := by
    rw [simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have l11 : s₂ • orbitCertRoot .G2 11 = orbitCertRoot .G2 11 := by
    rw [simple_smul]; exact List.ofFn_injective (by decide +kernel)
  have r0 : ((7, 6, 12, [(1, 1, 8, 1), (1, 2, 9, -1), (1, 3, 10, -1), (2, 3, 11, 1)]) :
      PairRow) ∈ pairTable .G2 := by decide +kernel
  have r1 : ((7, 10, 12, [(1, 1, 11, 1)]) : PairRow) ∈ pairTable .G2 := by decide +kernel
  have r2 : ((7, 8, 12, []) : PairRow) ∈ pairTable .G2 := by decide +kernel
  have r3 : ((7, 11, 12, []) : PairRow) ∈ pairTable .G2 := by decide +kernel
  have r4 : ((7, 9, 12, []) : PairRow) ∈ pairTable .G2 := by decide +kernel
  have r6 : ((6, 10, 12, []) : PairRow) ∈ pairTable .G2 := by decide +kernel
  have r7 : ((6, 8, 12, [(1, 1, 9, -2), (1, 2, 11, -3), (2, 1, 10, -3)]) : PairRow) ∈
      pairTable .G2 := by decide +kernel
  have r8 : ((6, 11, 12, []) : PairRow) ∈ pairTable .G2 := by decide +kernel
  have r9 : ((6, 9, 12, [(1, 1, 10, 3)]) : PairRow) ∈ pairTable .G2 := by decide +kernel
  have one : ∀ k, (1 : WeylGroup .G2) • orbitCertRoot .G2 k = orbitCertRoot .G2 k :=
    fun _ => one_smul _ _
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_,
    commute_pinnedX_of_two_eq_zero h2 r2 rfl 1 (one 7) (one 8) x y,
    commute_pinnedX_of_two_eq_zero h2 r4 rfl 1 (one 7) (one 9) x y,
    commute_pinnedX_of_two_eq_zero h2 r3 rfl 1 (one 7) (one 11) x y,
    commute_pinnedX_of_two_eq_zero h2 r6 rfl 1 (one 6) (one 10) x y,
    commute_pinnedX_of_two_eq_zero h2 r8 rfl 1 (one 6) (one 11) x y,
    commute_pinnedX_of_two_eq_zero h2 r8 rfl s₁ f6 f11 x y,
    commute_pinnedX_of_two_eq_zero h2 r6 rfl s₁ f6 f10 x y,
    commute_pinnedX_of_two_eq_zero h2 r6 rfl (s₁ * s₂ * s₁) k6 k10 x y,
    commute_pinnedX_of_two_eq_zero h2 r6 rfl (s₂ * s₁) g6 g10 x y,
    commute_pinnedX_of_two_eq_zero h2 r3 rfl s₂ l7 l11 x y⟩
  · rw [commutatorElement_pinnedX_of_two_eq_zero h2 r0 1 (one 7) (one 6)]
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, one, Int.cast_one,
      Int.cast_neg, CharTwo.neg_eq, one_mul, pow_one, mul_one, mul_assoc]
  · rw [commutatorElement_pinnedX_of_two_eq_zero h2 r7 1 (one 6) (one 8)]
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, one, Int.cast_neg,
      Int.cast_ofNat, CharTwo.neg_eq, h2, h3, zero_mul, pinnedX_zero, one_mul, pow_one, mul_one]
  · rw [commutatorElement_pinnedX_of_two_eq_zero h2 r9 1 (one 6) (one 9)]
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, one, Int.cast_ofNat,
      h3, one_mul, pow_one, mul_one]
  · rw [commutatorElement_pinnedX_of_two_eq_zero h2 r1 1 (one 7) (one 10)]
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, one, Int.cast_one,
      one_mul, pow_one, mul_one]
  · rw [commutatorElement_pinnedX_of_two_eq_zero h2 r9 s₁ f6 f9]
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, f10, Int.cast_ofNat,
      h3, one_mul, pow_one, mul_one]
  · rw [commutatorElement_pinnedX_of_two_eq_zero h2 r7 (s₂ * s₁) g6 g8]
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, g9, g10, g11,
      Int.cast_neg, Int.cast_ofNat, CharTwo.neg_eq, h2, h3, zero_mul, pinnedX_zero, one_mul,
      pow_one, mul_one]

end CFSG.LieType.Chevalley
