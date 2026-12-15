/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/SmallReeCoordinateProduct.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Ree.SmallReeCoordinateData
public import CFSG.LieType.Ree.SmallReeFieldPowers
public import CFSG.LieType.Ree.SmallReeFixedCoordinates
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
public import Mathlib.GroupTheory.QuotientGroup.Defs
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

namespace CFSG.LieType.Ree

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

variable {K : Type} [Field K] [Finite K] {a : ℕ}

omit [Finite K] in
theorem smallReeSigma_zero : smallReeSigma a (0 : K) = 0 :=
  zero_pow (by positivity)

omit [Finite K] in
theorem smallReeCoord_zero
    : smallReeCoord a K 0 0 0 = 1 := by
  simp [smallReeCoord, smallReeSigma_zero, smallReeX_zero]

theorem smallReeCoord_mul
    (hK : Nat.card K = 3 ^ (2 * a + 1)) (t b c s d e : K) :
    smallReeCoord a K t b c * smallReeCoord a K s d e =
      smallReeCoord a K (t + s) (b + d + smallReeSigma a t * s)
        (c + e - b * s + smallReeSigma a t * s ^ 2) := by
  obtain ⟨hchar, ρ, σ, -, hσ, -, -, hσσ, -⟩ := small_Ree_field_power_identities a K hK
  have h3 : (3 : K) = 0 := by exact_mod_cast CharP.cast_eq_zero K 3
  have hs : ∀ x, smallReeSigma a x = σ x := fun x => (hσ x).symm
  simp only [smallReeCoord_eq_smallReeP]
  rw [smallReeP_mul h3]
  simp only [hs, map_add, map_sub, map_mul, map_pow, hσσ]
  congr 1
  · ring
  · ring
  · linear_combination (t ^ 2 * s + t * s ^ 2) * (σ t + σ s) * h3
  · linear_combination ((t ^ 3 + s ^ 3) * σ t * σ s + (t ^ 2 * s + t * s ^ 2) * (σ t + σ s) ^ 2) *
      h3

theorem smallReeCoord_inv
    (hK : Nat.card K = 3 ^ (2 * a + 1)) (t b c : K) :
    (smallReeCoord a K t b c)⁻¹ = smallReeCoord a K (-t) (-b + t * smallReeSigma a t)
      (-c - b * t - t ^ 2 * smallReeSigma a t) := by
  refine inv_eq_of_mul_eq_one_right ?_
  rw [smallReeCoord_mul hK, ← smallReeCoord_zero (K := K) (a := a)]
  congr 1 <;> ring

theorem smallReeCoord_pow_three
    (hK : Nat.card K = 3 ^ (2 * a + 1)) (t b c : K) :
    smallReeCoord a K t b c ^ 3 = smallReeCoord a K 0 0 (-(t ^ 2 * smallReeSigma a t)) := by
  obtain ⟨hchar, ρ, σ, -, hσ, -, -, -, -⟩ := small_Ree_field_power_identities a K hK
  have h3 : (3 : K) = 0 := by exact_mod_cast CharP.cast_eq_zero K 3
  have hs : ∀ x, smallReeSigma a x = σ x := fun x => (hσ x).symm
  rw [pow_three', smallReeCoord_mul hK, smallReeCoord_mul hK]
  simp only [hs, map_add]
  congr 1
  · linear_combination t * h3
  · linear_combination (b + σ t * t) * h3
  · linear_combination (c - b * t + σ t * t ^ 2) * h3

theorem small_Ree_positive_coordinate_product
    (a : ℕ) (K : Type) [Field K] [Finite K]
    (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    (∀ t b c s d e : K, smallReeCoord a K t b c * smallReeCoord a K s d e =
      smallReeCoord a K (t + s) (b + d + smallReeSigma a t * s)
        (c + e - b * s + smallReeSigma a t * s ^ 2)) ∧
    smallReeCoord a K 0 0 0 = 1 ∧
    (∀ t b c : K, (smallReeCoord a K t b c)⁻¹ = smallReeCoord a K (-t)
      (-b + t * smallReeSigma a t) (-c - b * t - t ^ 2 * smallReeSigma a t)) ∧
    ∀ t b c : K,
      smallReeCoord a K t b c ^ 3 = smallReeCoord a K 0 0 (-(t ^ 2 * smallReeSigma a t)) :=
  ⟨smallReeCoord_mul hK, smallReeCoord_zero, smallReeCoord_inv hK, smallReeCoord_pow_three hK⟩

end CFSG.LieType.Ree
