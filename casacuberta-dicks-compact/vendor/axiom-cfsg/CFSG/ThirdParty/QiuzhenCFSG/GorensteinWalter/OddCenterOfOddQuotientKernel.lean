/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/OddCenterOfOddQuotientKernel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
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

namespace CFSG
end CFSG
open CFSG

/-!
# Odd centers from odd quotient kernels

When restriction of an odd-kernel quotient map to a subgroup has kernel
equal to that subgroup's center, the center has odd order.
-/

namespace CFSG.GorensteinWalter

universe u

/-- If the kernel of the quotient restriction `E → Ē` is exactly
`Z(E)` and the ambient quotient kernel `O` has odd order, then `Z(E)` has odd
order. -/
public theorem center_odd_of_quotient_restriction_ker_eq_center
    {H : Type u} [Group H] [Finite H]
    (E O : Subgroup H) [O.Normal] (hOodd : Odd (Nat.card O))
    (hker :
      let q : H →* H ⧸ O := QuotientGroup.mk' O
      let Ebar : Subgroup (H ⧸ O) := E.map q
      let f : E →* Ebar :=
        (q.comp E.subtype).codRestrict Ebar (fun x =>
          Subgroup.mem_map.mpr ⟨x, x.2, rfl⟩)
      f.ker = Subgroup.center E) :
    Odd (Nat.card (Subgroup.center E)) := by
  classical
  let q : H →* H ⧸ O := QuotientGroup.mk' O
  let Ebar : Subgroup (H ⧸ O) := E.map q
  let f : E →* Ebar :=
    (q.comp E.subtype).codRestrict Ebar (fun x =>
      Subgroup.mem_map.mpr ⟨x, x.2, rfl⟩)
  have hker' : f.ker = Subgroup.center E := by
    simpa [q, Ebar, f] using hker
  have hcenterO : ∀ z : E, z ∈ Subgroup.center E → (z : H) ∈ O := by
    intro z hz
    have hzker : z ∈ f.ker := by
      rw [hker']
      exact hz
    have hfz : f z = 1 := MonoidHom.mem_ker.mp hzker
    have hqz : q z = 1 := congrArg Subtype.val hfz
    exact (QuotientGroup.eq_one_iff (N := O) (z : H)).mp hqz
  let ι : Subgroup.center E →* O := {
    toFun := fun z => ⟨(z : E), hcenterO z z.2⟩
    map_one' := rfl
    map_mul' := fun _ _ => rfl }
  have hι : Function.Injective ι := by
    intro x y hxy
    apply Subtype.ext
    apply Subtype.ext
    exact congrArg (fun z : O => (z : H)) hxy
  exact Odd.of_dvd_nat hOodd (Subgroup.card_dvd_of_injective ι hι)

end CFSG.GorensteinWalter
