/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ShultStronglyClosedTI/SuzukiCoverInvariants.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.BinaryScalarInvariance
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.CentralCoverBilinear
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.CentralCoverIrreducible
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverRootData
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverTorus
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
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
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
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
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.ShultStronglyClosedTI

open CFSG.BenderSuzuki.MatrixGroups
open CFSG.BenderSuzuki.PFAppendixIII

variable (m : ℕ)

local notation "K" => BinaryGaloisField (2 * m + 1)

theorem suzukiCoverDerived_transitive (hm : 0 < m)
    (w z : commutator (suzukiCoverRoot m)) (hw : w ≠ 1) (hz : z ≠ 1) :
    ∃ t : suzukiCoverTorus m,
      coverDerivedAction (suzukiCoverRoot m) (suzukiCoverTorus m)
        (suzukiCoverTorus_le_normalizer m) t w = z := by
  let e := suzukiCoverDerivedEquiv m hm
  have hw0 : (e w).toAdd ≠ 0 := by
    intro h
    apply hw
    apply e.injective
    simpa using congrArg Multiplicative.ofAdd h
  have hz0 : (e z).toAdd ≠ 0 := by
    intro h
    apply hz
    apply e.injective
    simpa using congrArg Multiplicative.ofAdd h
  let c : Kˣ := Units.mk0 ((e z).toAdd / (e w).toAdd) (div_ne_zero hz0 hw0)
  obtain ⟨x, hx⟩ := (suzukiCoverNorm_bijective m).2 c
  refine ⟨suzukiCoverTorusHom m x, e.injective ?_⟩
  apply Multiplicative.toAdd.injective
  rw [suzukiCoverDerived_action m hm, hx]
  exact div_mul_cancel₀ _ hw0

theorem suzukiCoverDerived_irreducible (hm : 0 < m) :
    CoverDerivedIrreducible (suzukiCoverRoot m) (suzukiCoverTorus m)
      (suzukiCoverTorus_le_normalizer m) := by
  intro R hR
  by_cases hbot : R = ⊥
  · exact Or.inl hbot
  · right
    obtain ⟨w, hw⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hbot
    apply (Subgroup.eq_top_iff' R).mpr
    intro z
    by_cases hz : z = 1
    · exact hz ▸ R.one_mem
    · obtain ⟨t, ht⟩ := suzukiCoverDerived_transitive m hm w.val z
        (fun h => hw (Subtype.ext h)) hz
      exact ht ▸ hR t w.val w.property

theorem suzukiCoverAbelian_additive_action (hm : 0 < m) (x : Kˣ)
    (v : Additive (Group.Abelianization (suzukiCoverRoot m))) :
    (suzukiCoverAbelianEquiv m hm).toAdditiveLeft
      (Additive.ofMul (coverAbelianAction (suzukiCoverRoot m) (suzukiCoverTorus m)
        (suzukiCoverTorus_le_normalizer m) (suzukiCoverTorusHom m x) v.toMul)) =
      (x : K) * (suzukiCoverAbelianEquiv m hm).toAdditiveLeft v :=
  suzukiCoverAbelian_action m hm x v.toMul

theorem suzukiCoverAbelian_inverse_action (hm : 0 < m) (x : Kˣ) (v : K) :
    (suzukiCoverAbelianEquiv m hm).toAdditiveLeft.symm ((x : K) * v) =
      Additive.ofMul (coverAbelianAction (suzukiCoverRoot m) (suzukiCoverTorus m)
        (suzukiCoverTorus_le_normalizer m) (suzukiCoverTorusHom m x)
        ((suzukiCoverAbelianEquiv m hm).toAdditiveLeft.symm v).toMul) := by
  apply (suzukiCoverAbelianEquiv m hm).toAdditiveLeft.injective
  rw [AddEquiv.apply_symm_apply, suzukiCoverAbelian_additive_action,
    AddEquiv.apply_symm_apply]

theorem suzukiCoverAbelian_invariant_eq_zero (hm : 0 < m)
    (b : Additive (Group.Abelianization (suzukiCoverRoot m)) →+
      Additive (Group.Abelianization (suzukiCoverRoot m)) →+ ZMod 2)
    (hb : CoverAbelianInvariant (suzukiCoverRoot m) (suzukiCoverTorus m)
      (suzukiCoverTorus_le_normalizer m) b) : b = 0 := by
  let e := (suzukiCoverAbelianEquiv m hm).toAdditiveLeft
  let c : K →+ K →+ ZMod 2 :=
    { toFun := fun x => (b (e.symm x)).comp e.symm.toAddMonoidHom
      map_zero' := by ext y; simp
      map_add' := by intro x y; ext z; simp }
  have hcard : 4 < Nat.card K := by
    rw [GaloisField.card 2 (2 * m + 1) (by omega)]
    have h := Nat.pow_le_pow_right (n := 2) (by decide : 0 < 2)
      (show 3 ≤ 2 * m + 1 by omega)
    norm_num at h ⊢
    omega
  have hc : ∀ x y, c x y = 0 := by
    apply binaryScalarInvariantAddHom_eq_zero hcard c
    intro a x y
    change b (e.symm ((a : K) * x)) (e.symm ((a : K) * y)) =
      b (e.symm x) (e.symm y)
    rw [suzukiCoverAbelian_inverse_action, suzukiCoverAbelian_inverse_action]
    exact hb (suzukiCoverTorusHom m a) (e.symm x).toMul (e.symm y).toMul
  apply AddMonoidHom.ext
  intro v
  apply AddMonoidHom.ext
  intro w
  have h := hc (e v) (e w)
  change b (e.symm (e v)) (e.symm (e w)) = 0 at h
  simpa only [AddEquiv.symm_apply_apply, AddMonoidHom.zero_apply] using h

end CFSG.ShultStronglyClosedTI
