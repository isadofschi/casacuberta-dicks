/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PSL2Contragredient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# The contragredient automorphism of `PSL₂` is inner

Dieudonne's classification of automorphisms of projective special linear
groups includes the contragredient operation `A ↦ (A⁻¹)ᵀ`.  In dimension two
this operation is conjugation by the standard symplectic matrix
`!![0, -1; 1, 0]`; hence it contributes no extra outer automorphism of
`PSL₂`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open scoped MatrixGroups

universe u

/-- The standard symplectic matrix in `SL₂`. -/
@[expose]
public def sl2SymplecticMatrix
    (K : Type u) [CommRing K] : SL(2, K) :=
  ⟨!![0, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩

set_option backward.isDefEq.respectTransparency false in
/-- In dimension two, transpose-inverse is conjugation by the standard
symplectic matrix. -/
public theorem sl2_transpose_inv_eq_conj_symplectic
    (K : Type u) [CommRing K] (A : SL(2, K)) :
    Matrix.SpecialLinearGroup.transpose (A⁻¹) =
      sl2SymplecticMatrix K * A * (sl2SymplecticMatrix K)⁻¹ := by
  induction A using Matrix.SpecialLinearGroup.fin_two_induction with
  | h a b c d hdet =>
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [sl2SymplecticMatrix,
          Matrix.SpecialLinearGroup.SL2_inv_expl,
          Matrix.mul_apply, Fin.sum_univ_two]

/-- The image in `PSL₂` of the standard symplectic matrix. -/
@[expose]
public def psl2SymplecticElement
    (K : Type u) [CommRing K] : PSL2 K :=
  QuotientGroup.mk' (Subgroup.center _) (sl2SymplecticMatrix K)

public theorem psl2SymplecticElement_eq_mk
    (K : Type u) [CommRing K] :
    psl2SymplecticElement K =
      QuotientGroup.mk' (Subgroup.center _) (sl2SymplecticMatrix K) := rfl

/-- Conjugation by the standard symplectic element acts on a projective
matrix representative by transpose-inverse. -/
public theorem psl2_conj_symplectic_mk
    (K : Type u) [CommRing K] (A : SL(2, K)) :
    MulAut.conj (psl2SymplecticElement K)
        (QuotientGroup.mk' (Subgroup.center _) A) =
      QuotientGroup.mk' (Subgroup.center _)
        (Matrix.SpecialLinearGroup.transpose (A⁻¹)) := by
  rw [MulAut.conj_apply]
  change QuotientGroup.mk' (Subgroup.center _)
      (sl2SymplecticMatrix K * A * (sl2SymplecticMatrix K)⁻¹) = _
  rw [← sl2_transpose_inv_eq_conj_symplectic]

/-- The contragredient automorphism of `PSL₂`, presented as an inner
automorphism. -/
public def psl2Contragredient
    (K : Type u) [CommRing K] : MulAut (PSL2 K) :=
  MulAut.conj (psl2SymplecticElement K)

@[simp]
public theorem psl2Contragredient_mk
    (K : Type u) [CommRing K] (A : SL(2, K)) :
    psl2Contragredient K
        (QuotientGroup.mk' (Subgroup.center _) A) =
      QuotientGroup.mk' (Subgroup.center _)
        (Matrix.SpecialLinearGroup.transpose (A⁻¹)) := by
  exact psl2_conj_symplectic_mk K A

end CFSG.GorensteinWalter
