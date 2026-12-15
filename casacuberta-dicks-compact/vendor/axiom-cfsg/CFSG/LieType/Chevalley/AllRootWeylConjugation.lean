/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/AllRootWeylConjugation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.AllRootWeylInfinitesimal
public import CFSG.LieType.Chevalley.Braid
public import CFSG.LieType.Chevalley.D4TripleA2Lemmas
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.PinnedBridge
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Adjoint

variable {τ : Tag}

theorem baseChange_pinnedCoeff
    {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S)
    (α : Fin τ.rank → ℤ) (k : ℕ) : BaseChange f (pinnedCoeff τ R α k) (pinnedCoeff τ S α k) := by
  have hW := baseChange_prod_reverse_weylElt (τ := τ) f (pinnedData τ α).2.1
  have hx := BaseChange.xCoeff (τ := τ) (f := f) (pinnedData τ α).1 k
  simp only [pinnedCoeff, pinnedWeyl]
  exact ((hW.mul hx).mul (BaseChange.units_inv hW)).intCast_smul _

theorem pow_mul_pow_eq_of_mul_self {a b c : ℤ} (hc : c * c = 1) (k : ℕ) :
    a ^ k * b ^ k = (a * b * c) ^ k * c ^ k := by
  rw [mul_pow (a * b) c, mul_assoc, ← mul_pow c c, hc, one_pow, mul_one, mul_pow]

theorem weylElt_mul_pinnedCoeff_mul_inv_of_type
    (R : Type) [CommRing R] (i : Fin τ.rank)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (k : ℕ) :
    (weylElt τ R i 1 : Module.End R (RootModule τ R)) * pinnedCoeff τ R α k *
        (((weylElt τ R i 1)⁻¹ : (Module.End R (RootModule τ R))ˣ) :
          Module.End R (RootModule τ R)) =
      ((allRootWeylSign τ i α ^ k : ℤ) : R) • pinnedCoeff τ R (reflect τ i α) k := by
  set F := rootOperatorFamily τ
  have hβ : IsRoot τ (reflect τ i α) := IsRoot.reflect i hα
  have hsm : simple τ i • (⟨α, hα⟩ : Root τ) = ⟨reflect τ i α, hβ⟩ :=
    Subtype.ext (simple_smul i α)
  have hss : F.pinnedFamilySign (reflect τ i α) * F.pinnedFamilySign (reflect τ i α) = 1 := by
    rcases F.pinnedFamilySign_eq (reflect τ i α) with h | h <;> rw [h] <;> norm_num
  rw [F.pinnedCoeff_eq_smul_D R hα, mul_smul_comm, smul_mul_assoc, F.weylElt_mul_D_mul_inv, hsm,
    F.pinnedCoeff_eq_smul_D R hβ, smul_smul, smul_smul, allRootWeylSign_eq hα i, ← Int.cast_mul,
    ← Int.cast_mul, pow_mul_pow_eq_of_mul_self hss k]

theorem weylElt_mul_pinnedCoeff_mul_inv
    (R : Type*) [CommRing R] (i : Fin τ.rank)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (k : ℕ) :
    (weylElt τ R i 1 : Module.End R (RootModule τ R)) * pinnedCoeff τ R α k *
        (((weylElt τ R i 1)⁻¹ : (Module.End R (RootModule τ R))ˣ) :
          Module.End R (RootModule τ R)) =
      ((allRootWeylSign τ i α ^ k : ℤ) : R) • pinnedCoeff τ R (reflect τ i α) k := by
  have hZ := weylElt_mul_pinnedCoeff_mul_inv_of_type ℤ i hα k
  rw [Int.cast_id] at hZ
  set f := Int.castRingHom R
  have hL := ((BaseChange.weylElt_one (f := f) i).mul (baseChange_pinnedCoeff f α k)).mul
    (BaseChange.units_inv (BaseChange.weylElt_one (f := f) i))
  have hR := (baseChange_pinnedCoeff (τ := τ) f (reflect τ i α) k).intCast_smul
    (allRootWeylSign τ i α ^ k)
  rw [Int.cast_id, ← hZ] at hR
  exact hL.unique hR

theorem weylElt_one_mul_pinnedX_mul_inv
    (R : Type*) [CommRing R] (i : Fin τ.rank)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (c : R) :
    weylElt τ R i 1 * pinnedX τ R α c * (weylElt τ R i 1)⁻¹ =
      pinnedX τ R (reflect τ i α) ((allRootWeylSign τ i α : R) * c) := by
  refine Units.ext ?_
  rw [Units.val_mul, Units.val_mul, pinnedX_eq_sum, pinnedX_eq_sum, Finset.mul_sum,
    Finset.sum_mul]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, weylElt_mul_pinnedCoeff_mul_inv R i hα k, smul_smul, mul_pow,
    Int.cast_pow, mul_comm]

theorem all_root_weyl_conjugation
    (τ : Tag) (R : Type*) [CommRing R] (i : Fin τ.rank)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (t : Rˣ) (c : R) :
    weylElt τ R i t * pinnedX τ R α c * (weylElt τ R i t)⁻¹ =
      pinnedX τ R (reflect τ i α)
        ((allRootWeylSign τ i α : R) * ((t ^ (-∑ j, τ.cartan i j * α j) : Rˣ) : R) * c) := by
  have hβ : IsRoot τ (reflect τ i α) := IsRoot.reflect i hα
  rw [← torusElt_mul_weylElt_one τ R i t]
  calc torusElt τ R i t * weylElt τ R i 1 * pinnedX τ R α c *
        (torusElt τ R i t * weylElt τ R i 1)⁻¹ =
      torusElt τ R i t * (weylElt τ R i 1 * pinnedX τ R α c * (weylElt τ R i 1)⁻¹) *
        (torusElt τ R i t)⁻¹ := by group
    _ = torusElt τ R i t * pinnedX τ R (reflect τ i α) ((allRootWeylSign τ i α : R) * c) *
        (torusElt τ R i t)⁻¹ := by rw [weylElt_one_mul_pinnedX_mul_inv R i hα c]
    _ = pinnedX τ R (reflect τ i α) (((t ^ (∑ j, τ.cartan i j * reflect τ i α j) : Rˣ) : R) *
        ((allRootWeylSign τ i α : R) * c)) := root_torus_conjugation i hβ t _
    _ = _ := by
        rw [sum_cartan_mul_reflect]
        congr 1
        ring

end CFSG.LieType.Chevalley
