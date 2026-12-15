/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S1/QdNotInvolved.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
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
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import all CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.PStability

public section

attribute [-instance] instCommGroupOfIsSimpleGroupOfIsNilpotent
  instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

namespace CFSG.Walter

open Glauberman

private theorem isPGroup_zpowers_of_pow_four {H : Type*} [Group H] {x : H} (hx : x ^ 4 = 1) :
    IsPGroup 2 (Subgroup.zpowers x) :=
  IsPGroup.of_card_dvd_pow (n := 2) (by rw [Nat.card_zpowers]; exact orderOf_dvd_of_pow_eq_one hx)

private theorem mul_comm_of_hasAbelianSylow_two {H : Type*} [Group H]
    (hH : BenderSuzuki.HasAbelianSylow 2 H) {x y : H} (hx : x ^ 4 = 1) (hy : y ^ 4 = 1)
    (hyx : y * x = x ^ 3 * y) : x * y = y * x := by
  have hconj : y * x * y⁻¹ = x⁻¹ := by
    rw [hyx, mul_inv_cancel_right]
    exact eq_inv_of_mul_eq_one_left (by rw [← pow_succ, hx])
  have hnorm : Subgroup.zpowers y ≤ Subgroup.normalizer (Subgroup.zpowers x : Set H) := by
    rw [Subgroup.zpowers_le, Subgroup.mem_normalizer_iff_map_conj_eq, MonoidHom.map_zpowers]
    simp [MulAut.conj_apply, hconj]
  obtain ⟨S, hS⟩ := ((isPGroup_zpowers_of_pow_four hx).to_sup_of_normal_left'
    (isPGroup_zpowers_of_pow_four hy) hnorm).exists_le_sylow
  have := hH S
  exact setLike_mul_comm (hS (Subgroup.mem_sup_left (Subgroup.mem_zpowers x)))
    (hS (Subgroup.mem_sup_right (Subgroup.mem_zpowers y)))

private def qdI (p : ℕ) : qdSL p :=
  ⟨!![0, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩

private def qdJ {p : ℕ} {a b : ZMod p} (hab : a ^ 2 + b ^ 2 = -1) : qdSL p :=
  ⟨!![a, b; b, -a], by rw [Matrix.det_fin_two_of]; linear_combination -hab⟩

private theorem qdI_sq {p : ℕ} : qdI p ^ 2 = -1 := by
  apply Subtype.ext
  change (!![(0 : ZMod p), -1; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod p)) ^ 2 = -1
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pow_two, Matrix.mul_apply, Fin.sum_univ_two]

private theorem qdJ_sq {p : ℕ} {a b : ZMod p} (hab : a ^ 2 + b ^ 2 = -1) : qdJ hab ^ 2 = -1 := by
  apply Subtype.ext
  change (!![a, b; b, -a] : Matrix (Fin 2) (Fin 2) (ZMod p)) ^ 2 = -1
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pow_two, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination hab
  · ring
  · ring
  · linear_combination hab

private theorem qdI_mul_qdJ {p : ℕ} {a b : ZMod p} (hab : a ^ 2 + b ^ 2 = -1) :
    qdI p * qdJ hab = -(qdJ hab * qdI p) := by
  apply Subtype.ext
  change (!![(0 : ZMod p), -1; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod p)) * !![a, b; b, -a] =
    -(!![a, b; b, -a] * !![0, -1; 1, 0])
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two]

private theorem neg_one_ne_one_qdSL {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) : -(1 : qdSL p) ≠ 1 := by
  have : Fact (2 < p) := ⟨(Fact.out : p.Prime).two_le.lt_of_ne' hp2⟩
  intro h
  exact ZMod.neg_one_ne_one <| by
    simpa using congrArg (fun A : qdSL p => (A : Matrix (Fin 2) (Fin 2) (ZMod p)) 0 0) h

private theorem qdSL_not_injective {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) {H : Type*} [Group H]
    (hH : BenderSuzuki.HasAbelianSylow 2 H) (φ : qdSL p →* H) : ¬ Function.Injective φ := by
  intro hφ
  obtain ⟨a, b, hab⟩ := ZMod.sq_add_sq p (-1)
  have hI4 : qdI p ^ 4 = 1 := by
    rw [show 4 = 2 * 2 from rfl, pow_mul, qdI_sq, neg_one_sq]
  have hJ4 : qdJ hab ^ 4 = 1 := by
    rw [show 4 = 2 * 2 from rfl, pow_mul, qdJ_sq, neg_one_sq]
  have hJI : qdJ hab * qdI p = qdI p ^ 3 * qdJ hab := by
    rw [pow_succ, qdI_sq, neg_one_mul, neg_mul, qdI_mul_qdJ, neg_neg]
  have hcomm : φ (qdI p) * φ (qdJ hab) = φ (qdJ hab) * φ (qdI p) :=
    mul_comm_of_hasAbelianSylow_two hH (by rw [← map_pow, hI4, map_one])
      (by rw [← map_pow, hJ4, map_one]) (by rw [← map_pow, ← map_mul, ← map_mul, hJI])
  rw [← map_mul, ← map_mul] at hcomm
  apply neg_one_ne_one_qdSL hp2
  apply mul_left_cancel (a := qdJ hab * qdI p)
  rw [mul_neg_one, mul_one, ← qdI_mul_qdJ]
  exact hφ hcomm

theorem qd_not_involved_of_hasAbelianSylowTwo {G : Type*} [Group G] [Finite G]
    (hG : HasAbelianSylowTwo G) {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) :
    ¬ Glauberman.Involved (Glauberman.Qd p) G := by
  rintro ⟨K, N, hN, ⟨e⟩⟩
  have hQ : BenderSuzuki.HasAbelianSylow 2 (K ⧸ N) :=
    (BenderSuzuki.HasAbelianSylow.subgroup hG K).mapSurjective (QuotientGroup.mk' N)
      (QuotientGroup.mk'_surjective N)
  exact qdSL_not_injective hp2 hQ (e.symm.toMonoidHom.comp SemidirectProduct.inr)
    (e.symm.injective.comp SemidirectProduct.inr_injective)

end CFSG.Walter
