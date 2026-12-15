/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/OddInvertedCentralizesNormalInverted.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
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

/-! # Inverted elements centralize normal inverted subgroups -/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- Let an element `s` normalize an odd-order subgroup `U`.  If `s` inverts
both `x ∈ U` and every element of a normal subgroup `D ◁ U`, then `x`
centralizes `D`. -/
public theorem inverted_element_centralizes_normal_inverted_subgroup
    {G : Type u} [Group G] [Finite G]
    (U D : Subgroup G) (s : G)
    (hUodd : Odd (Nat.card U))
    (hsU : ∀ u : G, u ∈ U → s * u * s⁻¹ ∈ U)
    (hDnormalU : IsNormalIn D U)
    (hDinv : ∀ d : G, d ∈ D → s * d * s⁻¹ = d⁻¹)
    {x : G} (hxInv : x ∈ invertedElements U s) :
    x ∈ Subgroup.centralizer (D : Set G) := by
  classical
  have hcopU : Nat.Coprime 2 (Nat.card U) :=
    Nat.coprime_two_left.mpr hUodd
  let xU : U := ⟨x, hxInv.1⟩
  obtain ⟨zU, hzsq⟩ :=
    (sq_bijective_of_coprime_two (G := U) hcopU).2 xU
  have hzval : (zU : G) ^ 2 = x := by
    simpa using congrArg (fun z : U => (z : G)) hzsq
  have hzInv : s * (zU : G) * s⁻¹ = (zU : G)⁻¹ := by
    have hszU : s * (zU : G) * s⁻¹ ∈ U := hsU zU zU.2
    have hsqSub :
        (⟨s * (zU : G) * s⁻¹, hszU⟩ : U) ^ 2 = zU⁻¹ ^ 2 := by
      apply Subtype.ext
      change (s * (zU : G) * s⁻¹) ^ 2 = ((zU : G)⁻¹) ^ 2
      calc
        (s * (zU : G) * s⁻¹) ^ 2 =
            s * ((zU : G) ^ 2) * s⁻¹ := by
              simp only [pow_two]
              group
        _ = s * x * s⁻¹ := by rw [hzval]
        _ = x⁻¹ := hxInv.2
        _ = ((zU : G)⁻¹) ^ 2 := by rw [← hzval]; group
    exact congrArg Subtype.val
      ((sq_bijective_of_coprime_two (G := U) hcopU).1 hsqSub)
  rw [Subgroup.mem_centralizer_iff]
  intro y hy
  have hzConjD : (zU : G) * y * (zU : G)⁻¹ ∈ D :=
    hDnormalU.2 (zU : G) zU.2 y hy
  have hconjInv := hDinv ((zU : G) * y * (zU : G)⁻¹) hzConjD
  have hyInv := hDinv y hy
  have hzInvInv : s * (zU : G)⁻¹ * s⁻¹ = (zU : G) := by
    calc
      s * (zU : G)⁻¹ * s⁻¹ =
          (s * (zU : G) * s⁻¹)⁻¹ := by group
      _ = (zU : G) := by rw [hzInv]; simp
  have hcalc :
      s * ((zU : G) * y * (zU : G)⁻¹) * s⁻¹ =
        (zU : G)⁻¹ * y⁻¹ * (zU : G) := by
    calc
      s * ((zU : G) * y * (zU : G)⁻¹) * s⁻¹ =
          (s * (zU : G) * s⁻¹) * (s * y * s⁻¹) *
            (s * (zU : G)⁻¹ * s⁻¹) := by group
      _ = (zU : G)⁻¹ * y⁻¹ * (zU : G) := by
        rw [hzInv, hyInv, hzInvInv]
  have hrelInv : (zU : G)⁻¹ * y⁻¹ * (zU : G) =
      (zU : G) * y⁻¹ * (zU : G)⁻¹ := by
    calc
      (zU : G)⁻¹ * y⁻¹ * (zU : G) =
          s * ((zU : G) * y * (zU : G)⁻¹) * s⁻¹ := hcalc.symm
      _ = ((zU : G) * y * (zU : G)⁻¹)⁻¹ := hconjInv
      _ = (zU : G) * y⁻¹ * (zU : G)⁻¹ := by group
  have hrel : (zU : G)⁻¹ * y * (zU : G) =
      (zU : G) * y * (zU : G)⁻¹ := by
    have h := congrArg (fun z : G => z⁻¹) hrelInv
    simpa [mul_assoc] using h
  have hz2cent :
      (zU : G) ^ 2 * y * ((zU : G) ^ 2)⁻¹ = y := by
    rw [pow_two]
    calc
      (zU : G) * (zU : G) * y * ((zU : G) * (zU : G))⁻¹ =
          (zU : G) * ((zU : G) * y * (zU : G)⁻¹) *
            (zU : G)⁻¹ := by group
      _ = (zU : G) * ((zU : G)⁻¹ * y * (zU : G)) *
            (zU : G)⁻¹ := by rw [← hrel]
      _ = y := by group
  rw [hzval] at hz2cent
  have hxy : x * y = y * x := by
    calc
      x * y = (x * y * x⁻¹) * x := by group
      _ = y * x := by rw [hz2cent]
  exact hxy.symm

end CFSG.GorensteinWalter
