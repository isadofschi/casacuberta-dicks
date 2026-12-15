/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/EWeylLengthPolynomials.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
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
public import CFSG.Timmesfeld.Orders.ExceptionalWeylCert
public import CFSG.Timmesfeld.Orders.ExceptionalWeylData
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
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

namespace CFSG.RankThree.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.Timmesfeld.ExceptionalOrders
open Polynomial

theorem geom_mul_geom_pow {R : Type*} [CommSemiring R] (x : R) (m n : ℕ) :
    (∑ i ∈ Finset.range m, x ^ i) * ∑ j ∈ Finset.range n, x ^ (m * j) =
      ∑ k ∈ Finset.range (m * n), x ^ k := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, mul_add, ih, mul_add_one, Finset.sum_range_add, Finset.sum_mul]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← pow_add, add_comm]

theorem geom_eq_mul_geom_pow {R : Type*} [CommSemiring R] (x : R) {m n d : ℕ}
    (h : m * n = d) :
    ∑ k ∈ Finset.range d, x ^ k =
      (∑ i ∈ Finset.range m, x ^ i) * ∑ j ∈ Finset.range n, x ^ (m * j) := by
  rw [geom_mul_geom_pow, h]

theorem eq_of_forall_natCast_eval_eq {P Q : ℤ[X]} (h : ∀ n : ℕ, P.eval (n : ℤ) = Q.eval (n : ℤ)) :
    P = Q :=
  Polynomial.eq_of_infinite_eval_eq P Q
    ((Set.infinite_range_of_injective Nat.cast_injective).mono (by
      rintro _ ⟨n, rfl⟩
      exact h n))

theorem sum_length_E6_eq [Fintype (WeylGroup .E6)] (q : ℕ) :
    ∑ w : WeylGroup .E6, q ^ (coxeterSystem .E6).length w =
      (([2, 5, 6, 8, 9, 12] : List ℕ).map fun d => ∑ i ∈ Finset.range d, q ^ i).prod := by
  rw [sum_length_E6]
  simp only [geomSum, one_mul, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil,
    mul_one]
  rw [geom_eq_mul_geom_pow q (show 3 * 2 = 6 from rfl),
    geom_eq_mul_geom_pow q (show 4 * 3 = 12 from rfl)]
  ring

theorem sum_length_E7_eq [Fintype (WeylGroup .E7)] (q : ℕ) :
    ∑ w : WeylGroup .E7, q ^ (coxeterSystem .E7).length w =
      (([2, 6, 8, 10, 12, 14, 18] : List ℕ).map fun d => ∑ i ∈ Finset.range d, q ^ i).prod := by
  rw [sum_length_E7]
  simp only [geomSum, one_mul, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil,
    mul_one]
  rw [geom_eq_mul_geom_pow q (show 3 * 2 = 6 from rfl),
    geom_eq_mul_geom_pow q (show 5 * 2 = 10 from rfl),
    geom_eq_mul_geom_pow q (show 4 * 3 = 12 from rfl),
    geom_eq_mul_geom_pow q (show 9 * 2 = 18 from rfl)]
  ring

theorem sum_length_E8_eq [Fintype (WeylGroup .E8)] (q : ℕ) :
    ∑ w : WeylGroup .E8, q ^ (coxeterSystem .E8).length w =
      (([2, 8, 12, 14, 18, 20, 24, 30] : List ℕ).map
        fun d => ∑ i ∈ Finset.range d, q ^ i).prod := by
  rw [sum_length_E8]
  simp only [geomSum, one_mul, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil,
    mul_one]
  rw [geom_eq_mul_geom_pow q (show 10 * 2 = 20 from rfl),
    geom_eq_mul_geom_pow q (show 6 * 5 = 30 from rfl),
    geom_eq_mul_geom_pow q (show 5 * 2 = 10 from rfl),
    geom_eq_mul_geom_pow q (show 3 * 2 = 6 from rfl),
    geom_eq_mul_geom_pow q (show 4 * 3 = 12 from rfl),
    geom_eq_mul_geom_pow q (show 9 * 2 = 18 from rfl)]
  ring

theorem E6_weyl_length_polynomial [Fintype (WeylGroup .E6)] :
    ∑ w : WeylGroup .E6, (X : ℤ[X]) ^ (coxeterSystem .E6).length w =
        (([2, 5, 6, 8, 9, 12] : List ℕ).map fun d => ∑ i ∈ Finset.range d, (X : ℤ[X]) ^ i).prod ∧
      Nat.card (WeylGroup .E6) = 51840 := by
  refine ⟨eq_of_forall_natCast_eval_eq fun n => ?_, ?_⟩
  · have h := congrArg (Nat.cast : ℕ → ℤ) (sum_length_E6_eq n)
    simp only [Nat.cast_sum, Nat.cast_pow, Nat.cast_mul, Nat.cast_one, List.map_cons,
      List.map_nil, List.prod_cons, List.prod_nil] at h
    simpa only [eval_finsetSum, eval_pow, eval_X, eval_mul, eval_one, List.map_cons, List.map_nil,
      List.prod_cons, List.prod_nil] using h
  · have h := sum_length_E6_eq 1
    simp only [one_pow, Finset.sum_const, Finset.card_univ, Finset.card_range, smul_eq_mul,
      mul_one, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil] at h
    rw [Nat.card_eq_fintype_card, h]

theorem E7_weyl_length_polynomial [Fintype (WeylGroup .E7)] :
    ∑ w : WeylGroup .E7, (X : ℤ[X]) ^ (coxeterSystem .E7).length w =
        (([2, 6, 8, 10, 12, 14, 18] : List ℕ).map
          fun d => ∑ i ∈ Finset.range d, (X : ℤ[X]) ^ i).prod ∧
      Nat.card (WeylGroup .E7) = 2903040 := by
  refine ⟨eq_of_forall_natCast_eval_eq fun n => ?_, ?_⟩
  · have h := congrArg (Nat.cast : ℕ → ℤ) (sum_length_E7_eq n)
    simp only [Nat.cast_sum, Nat.cast_pow, Nat.cast_mul, Nat.cast_one, List.map_cons,
      List.map_nil, List.prod_cons, List.prod_nil] at h
    simpa only [eval_finsetSum, eval_pow, eval_X, eval_mul, eval_one, List.map_cons, List.map_nil,
      List.prod_cons, List.prod_nil] using h
  · have h := sum_length_E7_eq 1
    simp only [one_pow, Finset.sum_const, Finset.card_univ, Finset.card_range, smul_eq_mul,
      mul_one, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil] at h
    rw [Nat.card_eq_fintype_card, h]

theorem E8_weyl_length_polynomial [Fintype (WeylGroup .E8)] :
    ∑ w : WeylGroup .E8, (X : ℤ[X]) ^ (coxeterSystem .E8).length w =
        (([2, 8, 12, 14, 18, 20, 24, 30] : List ℕ).map
          fun d => ∑ i ∈ Finset.range d, (X : ℤ[X]) ^ i).prod ∧
      Nat.card (WeylGroup .E8) = 696729600 := by
  refine ⟨eq_of_forall_natCast_eval_eq fun n => ?_, ?_⟩
  · have h := congrArg (Nat.cast : ℕ → ℤ) (sum_length_E8_eq n)
    simp only [Nat.cast_sum, Nat.cast_pow, Nat.cast_mul, Nat.cast_one, List.map_cons,
      List.map_nil, List.prod_cons, List.prod_nil] at h
    simpa only [eval_finsetSum, eval_pow, eval_X, eval_mul, eval_one, List.map_cons, List.map_nil,
      List.prod_cons, List.prod_nil] using h
  · have h := sum_length_E8_eq 1
    simp only [one_pow, Finset.sum_const, Finset.card_univ, Finset.card_range, smul_eq_mul,
      mul_one, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil] at h
    rw [Nat.card_eq_fintype_card, h]

end CFSG.RankThree.Chevalley
