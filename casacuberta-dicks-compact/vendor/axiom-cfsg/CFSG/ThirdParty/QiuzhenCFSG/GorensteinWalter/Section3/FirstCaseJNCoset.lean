/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section3/FirstCaseJNCoset.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CosetInvolutionCount
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCosetFiberCard
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCountData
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import all CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCountData
import all CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CosetInvolutionCount

namespace CFSG
end CFSG
open CFSG

/-!
# The first-case `J_n` fibres

The source's `J_n` is the generic non-base involution fibre for the coset
projection over `G ⧸ Ĥ`.  This gives the exact cardinality identity needed for
the first line of the source count.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- The source `J_n` has the same cardinality as the generic coset `J_n`. -/
public theorem firstCase_J_n_card_eq_cosetInvolution
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (n : ℕ) :
    Nat.card {x : G // x ∈ firstCaseJ c n} =
      Nat.card (cosetInvolution_J_n c.Hhat n) := by
  classical
  let e : {x : G // x ∈ firstCaseJ c n} ≃ cosetInvolution_J_n c.Hhat n := by
    refine {
      toFun := fun x => ⟨x.1, ?_⟩
      invFun := fun x => ⟨x.1, ?_⟩
      left_inv := by intro x; rfl
      right_inv := by intro x; rfl }
    · rcases x.2 with ⟨hx, hxout, hxn⟩
      refine ⟨hx, ?_, ?_⟩
      · intro hbase
        have hmem : x.1 ∈ c.Hhat := by
          unfold cosetInvolution_proj cosetInvolution_base at hbase
          rw [QuotientGroup.eq] at hbase
          simpa using hbase
        exact hxout hmem
      · change Nat.card (cosetInvolution_fiber c.Hhat
          (cosetInvolution_proj c.Hhat x.1)) = n
        rw [← firstCase_coset_fiber_card_eq c hx]
        exact hxn
    · rcases x.2 with ⟨hx, hxout, hxn⟩
      refine ⟨hx, ?_, ?_⟩
      · intro hmem
        apply hxout
        have hbase :
            cosetInvolution_proj c.Hhat x.1 = cosetInvolution_base c.Hhat := by
          unfold cosetInvolution_proj cosetInvolution_base
          rw [QuotientGroup.eq]
          simpa using hmem
        exact hbase
      · rw [firstCase_coset_fiber_card_eq c x.2.1]
        exact hxn
  exact Nat.card_congr e

/-- The source identity `|J_n| = n b_n`, using the generic coset count. -/
public theorem firstCase_J_n_card
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (n : ℕ) :
    Nat.card {x : G // x ∈ firstCaseJ c n} =
      n * cosetInvolution_b c.Hhat n := by
  rw [firstCase_J_n_card_eq_cosetInvolution]
  exact cosetInvolution_J_n_card c.Hhat n

end CFSG.GorensteinWalter
