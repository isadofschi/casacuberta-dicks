/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/InvolutionCosetConjugationCard.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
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
public import Mathlib.GroupTheory.IsSubnormal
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
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-! # Conjugation invariance of involution coset fibers -/

noncomputable section

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

/-- Conjugating a right coset by an element of the subgroup preserves the
number of involutions in that coset. -/
public theorem involution_coset_fiber_card_conjugate
    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G) {g y : G} (hgM : g ∈ M) :
    Nat.card {x : G // IsInvolution x ∧
      x ∈ (M : Set G) * ({y} : Set G)} =
    Nat.card {x : G // IsInvolution x ∧
      x ∈ (M : Set G) * ({g * y * g⁻¹} : Set G)} := by
  classical
  let cg : G ≃* G := MulAut.conj g
  have hcgM {x : G} (hx : x ∈ M) : cg x ∈ M := by
    change g * x * g⁻¹ ∈ M
    exact M.mul_mem (M.mul_mem hgM hx) (M.inv_mem hgM)
  have hcginvM {x : G} (hx : x ∈ M) : cg.symm x ∈ M := by
    have hginvM : g⁻¹ ∈ M := M.inv_mem hgM
    rw [show cg.symm x = g⁻¹ * x * g by
      simp [cg, MulAut.conj_symm_apply]]
    exact M.mul_mem (M.mul_mem hginvM hx) hgM
  let e : {x : G // IsInvolution x ∧
        x ∈ (M : Set G) * ({y} : Set G)} ≃
      {x : G // IsInvolution x ∧
        x ∈ (M : Set G) * ({g * y * g⁻¹} : Set G)} :=
    { toFun := fun x => ⟨cg x.1, by
        constructor
        · constructor
          · intro hone
            apply x.2.1.1
            apply cg.injective
            simpa using hone
          · calc
              (cg x.1) ^ 2 = cg (x.1 ^ 2) := by
                simp only [pow_two, map_mul]
              _ = 1 := by rw [x.2.1.2]; simp
        · rcases Set.mem_mul.mp x.2.2 with ⟨a, ha, z, hz, hax⟩
          have hzy : z = y := by simpa using hz
          refine Set.mem_mul.mpr ⟨cg a, hcgM ha,
            g * y * g⁻¹, by simp, ?_⟩
          change cg a * cg y = cg x.1
          have hay : a * y = x.1 := by
            calc
              a * y = a * z := by rw [hzy]
              _ = x.1 := hax
          calc
            cg a * cg y = cg (a * y) := (cg.map_mul a y).symm
            _ = cg x.1 := congrArg cg hay⟩
      invFun := fun x => ⟨cg.symm x.1, by
        constructor
        · constructor
          · intro hone
            apply x.2.1.1
            apply cg.symm.injective
            simpa using hone
          · calc
              (cg.symm x.1) ^ 2 = cg.symm (x.1 ^ 2) := by
                simp only [pow_two, map_mul]
              _ = 1 := by rw [x.2.1.2]; simp
        · rcases Set.mem_mul.mp x.2.2 with ⟨a, ha, z, hz, hax⟩
          have hzy : z = g * y * g⁻¹ := by simpa using hz
          refine Set.mem_mul.mpr ⟨cg.symm a, hcginvM ha, y, by simp, ?_⟩
          have hay : a * cg y = x.1 := by
            calc
              a * cg y = a * (g * y * g⁻¹) := by rfl
              _ = a * z := by rw [hzy]
              _ = x.1 := hax
          calc
            cg.symm a * y = cg.symm a * cg.symm (cg y) := by simp
            _ = cg.symm (a * cg y) := (cg.symm.map_mul a (cg y)).symm
            _ = cg.symm x.1 := congrArg cg.symm hay⟩
      left_inv := by
        intro x
        apply Subtype.ext
        exact cg.symm_apply_apply x.1
      right_inv := by
        intro x
        apply Subtype.ext
        exact cg.apply_symm_apply x.1 }
  exact Nat.card_congr e

end CFSG.GorensteinWalter
