/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/InvolutionNormalizerInfConjugate.lean`.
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
# An involution normalizes a subgroup--conjugate intersection

Conjugation by an element of square one swaps a subgroup with its conjugate.
Consequently it normalizes their intersection.  This is the intersection
control used for `Ĥ ⊓ Ĥ^y` in Gorenstein--Walter Theorem 2.6.
-/

namespace CFSG.GorensteinWalter

/-- If `y²=1`, then `y` normalizes `H ⊓ H^y`. -/
public theorem involution_mem_normalizer_inf_conjugateSubgroup
    {G : Type*} [Group G] (H : Subgroup G) {y : G}
    (hy2 : y * y = 1) :
    y ∈ Subgroup.normalizer
      ((H ⊓ conjugateSubgroup H y : Subgroup G) : Set G) := by
  have hyinv : y⁻¹ = y := (eq_inv_of_mul_eq_one_right hy2).symm
  have hflip (x : G) : y * (y * x * y⁻¹) * y⁻¹ = x := by
    rw [hyinv]
    calc
      y * (y * x * y) * y = (y * y) * x * (y * y) := by group
      _ = x := by rw [hy2]; simp
  have htoConj {x : G} (hx : x ∈ H) :
      y * x * y⁻¹ ∈ conjugateSubgroup H y := by
    change y * x * y⁻¹ ∈ H.map (MulAut.conj y).toMonoidHom
    exact Subgroup.mem_map.mpr ⟨x, hx, rfl⟩
  have hfromConj {x : G} (hx : x ∈ conjugateSubgroup H y) :
      y * x * y⁻¹ ∈ H := by
    change x ∈ H.map (MulAut.conj y).toMonoidHom at hx
    rcases Subgroup.mem_map.mp hx with ⟨h, hh, hval⟩
    change y * h * y⁻¹ = x at hval
    have heq : y * x * y⁻¹ = h := by
      calc
        y * x * y⁻¹ = y * (y * h * y⁻¹) * y⁻¹ := by rw [hval]
        _ = h := hflip h
    rw [heq]
    exact hh
  rw [Subgroup.mem_normalizer_iff]
  intro x
  constructor
  · rintro ⟨hxH, hxHy⟩
    exact ⟨hfromConj hxHy, htoConj hxH⟩
  · rintro ⟨hconjH, hconjHy⟩
    have hbackH : y * (y * x * y⁻¹) * y⁻¹ ∈ H :=
      hfromConj hconjHy
    have hbackHy : y * (y * x * y⁻¹) * y⁻¹ ∈
        conjugateSubgroup H y :=
      htoConj hconjH
    rw [hflip x] at hbackH hbackHy
    exact ⟨hbackH, hbackHy⟩

end CFSG.GorensteinWalter
