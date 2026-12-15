/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/CentralizerSetupCentralInvolution.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralUniqueCentralInvolution
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.PreambleHSU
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
public import Mathlib.Data.ZMod.Basic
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
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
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

namespace CFSG
end CFSG
open CFSG

/-!
# The central involution in a Section 2 setup

The distinguished involution is the central rotation in every chosen
dihedral model of the fixed Sylow `2`-subgroup.
-/

namespace CFSG.GorensteinWalter

universe u

/-- In a dihedral model of order at least eight, the distinguished setup
involution is the transported central rotation. -/
public theorem centralizerSetup_t_eq_dihedralCentralRotation
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (hm : 2 ≤ c.m)
    (e : c.S ≃* DihedralGroup (2 ^ c.m)) :
    c.t = ((e.symm (DihedralGroup.r
      (2 ^ (c.m - 1) : ZMod (2 ^ c.m))) : c.S) : G) := by
  let tS : c.S := ⟨c.t, c.S0_le_S c.t_mem_S0⟩
  have htcenterS : tS ∈ Subgroup.center (c.S : Subgroup G) := by
    apply Subgroup.mem_center_iff.mpr
    intro s
    apply Subtype.ext
    have hsH : (s : G) ∈ c.H := centralizerSetup_S_le_H c s.property
    rw [c.H_eq_centralizer, Subgroup.mem_centralizer_iff] at hsH
    exact (hsH c.t (by simp)).symm
  have htcenter : e tS ∈ Subgroup.center (DihedralGroup (2 ^ c.m)) := by
    rw [Subgroup.mem_center_iff]
    intro x
    calc
      x * e tS = e (e.symm x * tS) := by simp
      _ = e (tS * e.symm x) := by
        rw [Subgroup.mem_center_iff.mp htcenterS (e.symm x)]
      _ = e tS * x := by simp
  have htS2 : tS ^ 2 = 1 := by
    apply Subtype.ext
    exact c.t_involution.2
  have ht2 : (e tS) ^ 2 = 1 := by
    simpa using congrArg e htS2
  have ht1 : e tS ≠ 1 := by
    intro h
    apply c.t_involution.1
    have htS1 : tS = 1 := e.injective (by simpa using h)
    exact congrArg Subtype.val htS1
  have heq := unique_central_involution_of_dihedral_two_pow hm (e tS)
    htcenter ht2 ht1
  have htS : tS = e.symm (DihedralGroup.r
      (2 ^ (c.m - 1) : ZMod (2 ^ c.m))) := by
    apply e.injective
    simpa using heq
  exact congrArg Subtype.val htS

end CFSG.GorensteinWalter
