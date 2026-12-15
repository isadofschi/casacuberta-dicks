/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/LinearThree.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearULift
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ULift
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

universe u

namespace CFSG.GorensteinWalter

noncomputable section

private lemma hasCyclicOrDihedral_of_hasDihedral_linear {G : Type u} [Group G]
    (h : HasDihedralSylowTwo G) : HasCyclicOrDihedralSylowTwo G := by
  intro S
  exact Or.inr (h S)

/-- D-group closure for the `PSL(2,3)` branch, with all universe-heavy terms
pre-elaborated in this small module. -/
public theorem isDGroup_of_iso_PSL2_three
    {G : Type u} [Group G] [Finite G]
    (hcore : pPrimeCore 2 G = ⊥)
    (hSylow : HasDihedralSylowTwo G)
    (e : Nonempty (G ≃* PSL2 (ZMod 3))) : IsDGroup G := by
  let : Field (ZMod 3) := inferInstance
  let : Field (ULift.{u} (ZMod 3)) := ULift.field
  refine IsDGroup.quotientHasLinearNormalSubgroup
    (hasCyclicOrDihedral_of_hasDihedral_linear hSylow) (ULift (ZMod 3)) ?_
    (⊤ : Subgroup (G ⧸ pPrimeCore 2 G)) inferInstance (by simp) ?_
  · exact ⟨3, 1, Nat.prime_three, by decide, by omega, by simp⟩
  · left
    refine ⟨Subgroup.topEquiv.trans ?_⟩
    exact ((QuotientGroup.quotientMulEquivOfEq (G := G) hcore).trans
      (QuotientGroup.quotientBot (G := G))).trans
        (e.some.trans (psl2ULiftEquiv (R := ZMod 3)).symm)

/-- D-group closure for the `PGL(2,3)` branch, with all universe-heavy terms
pre-elaborated in this small module. -/
public theorem isDGroup_of_iso_PGL2_three
    {G : Type u} [Group G] [Finite G]
    (hcore : pPrimeCore 2 G = ⊥)
    (hSylow : HasDihedralSylowTwo G)
    (e : Nonempty (G ≃* PGL2 (ZMod 3))) : IsDGroup G := by
  let : Field (ZMod 3) := inferInstance
  let : Field (ULift.{u} (ZMod 3)) := ULift.field
  refine IsDGroup.quotientHasLinearNormalSubgroup
    (hasCyclicOrDihedral_of_hasDihedral_linear hSylow) (ULift (ZMod 3)) ?_
    (⊤ : Subgroup (G ⧸ pPrimeCore 2 G)) inferInstance (by simp) ?_
  · exact ⟨3, 1, Nat.prime_three, by decide, by omega, by simp⟩
  · right
    refine ⟨Subgroup.topEquiv.trans ?_⟩
    exact ((QuotientGroup.quotientMulEquivOfEq (G := G) hcore).trans
      (QuotientGroup.quotientBot (G := G))).trans
        (e.some.trans (pgl2ULiftEquiv (R := ZMod 3)).symm)

end

end CFSG.GorensteinWalter
