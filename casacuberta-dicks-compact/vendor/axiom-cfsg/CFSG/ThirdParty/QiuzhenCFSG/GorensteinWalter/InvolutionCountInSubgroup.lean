/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/InvolutionCountInSubgroup.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.InvolutionCountOfFusion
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
public import Mathlib.GroupTheory.GroupAction.CardCommute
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

namespace CFSG
end CFSG
open CFSG

/-!
# Counting involutions inside a subgroup
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- If all involutions of a finite subgroup `M` are conjugate inside `M` to
`t`, then the ambient subtype of involutions in `M` has cardinality equal to
the index of `C_M(t)`. -/
public theorem involutions_in_subgroup_card_eq_centralizer_index
    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G) (t : G) (htM : t ∈ M) (ht : IsInvolution t)
    (hfuse : ∀ x : M, IsInvolution x →
      ∃ g : M, g * x * g⁻¹ = ⟨t, htM⟩) :
    Nat.card {x : G // IsInvolution x ∧ x ∈ M} =
      (Subgroup.centralizer
        ({⟨t, htM⟩} : Set M)).index := by
  classical
  let tM : M := ⟨t, htM⟩
  have htM_inv : IsInvolution tM := by
    constructor
    · intro h1
      apply ht.1
      simpa [tM] using congrArg Subtype.val h1
    · simpa [tM, pow_two] using ht.2
  have hfuse' : ∀ x : M, IsInvolution x →
      ∃ g : M, g * x * g⁻¹ = tM := by
    intro x hx
    simpa [tM] using hfuse x hx
  have hsub := involutions_card_eq_centralizer_index_of_fusion
    tM htM_inv hfuse'
  let eI : {x : G // IsInvolution x ∧ x ∈ M} ≃
      {x : M // IsInvolution x} :=
    { toFun := fun x =>
        ⟨⟨x.1, x.2.2⟩, by
          have hxI : IsInvolution (x.1 : G) := x.2.1
          constructor
          · intro h1
            apply hxI.1
            simpa using congrArg Subtype.val h1
          · simpa [pow_two] using hxI.2⟩
      invFun := fun x =>
        ⟨x.1, by
          have hxI : IsInvolution (x.1 : G) := by
            constructor
            · intro h1
              apply x.2.1
              apply Subtype.ext
              simpa using h1
            · simpa [pow_two] using congrArg Subtype.val x.2.2
          constructor
          · intro h1
            apply hxI.1
            exact h1
          · simpa [pow_two] using hxI.2, x.1.2⟩
      left_inv := by intro x; rfl
      right_inv := by intro x; rfl }
  simpa [tM] using (Nat.card_congr eI).trans hsub

end CFSG.GorensteinWalter
