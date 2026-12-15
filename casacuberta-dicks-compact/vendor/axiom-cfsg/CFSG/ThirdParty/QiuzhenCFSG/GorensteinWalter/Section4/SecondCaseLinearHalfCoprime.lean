/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseLinearHalfCoprime.lean`.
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
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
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

/-!
# Coprimality of the two half-torus orders
-/

noncomputable section
namespace CFSG.GorensteinWalter

/-- For an odd natural number, each of the two half-torus orders is coprime
with the field order itself. -/
public theorem secondCase_linear_half_coprime_of_odd
    {q : ℕ} (hqodd : Odd q) :
    Nat.Coprime ((q - 1) / 2) q ∧ Nat.Coprime ((q + 1) / 2) q := by
  constructor
  · apply Nat.coprime_of_dvd
    intro p hp hpdvd hpdvdq
    have h2 : 2 ∣ q - 1 := by
      rcases hqodd with ⟨a, ha⟩
      use a
      omega
    have hpdvdq1 : p ∣ q - 1 := by
      rcases hpdvd with ⟨k, hk⟩
      refine ⟨2 * k, ?_⟩
      calc
        q - 1 = ((q - 1) / 2) * 2 := (Nat.div_mul_cancel h2).symm
        _ = (p * k) * 2 := by rw [hk]
        _ = p * (2 * k) := by ring
    have hpdvd1 : p ∣ 1 := by
      have hdiv := Nat.dvd_sub hpdvdq hpdvdq1
      have hqpos : 0 < q := hqodd.pos
      have hsub : q - (q - 1) = 1 := by omega
      rwa [hsub] at hdiv
    exact hp.not_dvd_one hpdvd1
  · apply Nat.coprime_of_dvd
    intro p hp hpdvd hpdvdq
    have h2 : 2 ∣ q + 1 := by
      rcases hqodd with ⟨a, ha⟩
      use a + 1
      omega
    have hpdvdq1 : p ∣ q + 1 := by
      rcases hpdvd with ⟨k, hk⟩
      refine ⟨2 * k, ?_⟩
      calc
        q + 1 = ((q + 1) / 2) * 2 := (Nat.div_mul_cancel h2).symm
        _ = (p * k) * 2 := by rw [hk]
        _ = p * (2 * k) := by ring
    have hpdvd1 : p ∣ 1 := by
      have hdiv := Nat.dvd_sub hpdvdq1 hpdvdq
      have hqpos : 0 < q := hqodd.pos
      have hsub : q + 1 - q = 1 := by omega
      rwa [hsub] at hdiv
    exact hp.not_dvd_one hpdvd1

end CFSG.GorensteinWalter
