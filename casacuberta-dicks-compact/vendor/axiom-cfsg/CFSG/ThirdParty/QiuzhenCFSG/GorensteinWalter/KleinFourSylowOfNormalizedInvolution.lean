/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/KleinFourSylowOfNormalizedInvolution.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourSupInvolutionSylow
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
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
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

/-! # A Klein four Sylow subgroup from an outside normalizing involution -/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- Suppose all ambient Sylow `2`-subgroups have order eight.  If an outside
involution normalizes both `D` and a Klein four `V ≤ D`, then `V` has odd
index in `D`, and hence is a Sylow `2`-subgroup of `D`. -/
public theorem kleinFour_subgroupOf_has_odd_index_of_normalized_outside_involution
    {G : Type u} [Group G] [Finite G]
    (S : Sylow 2 G) (hScard : Nat.card (S : Subgroup G) = 8)
    (D V : Subgroup G) (hVleD : V ≤ D) (hVK : IsKleinFour V)
    {y : G} (hy : IsInvolution y) (hyD : y ∉ D)
    (hyND : y ∈ Subgroup.normalizer (D : Set G))
    (hyNV : y ∈ Subgroup.normalizer (V : Set G)) :
    ¬ 2 ∣ (V.subgroupOf D).index := by
  classical
  let Z : Subgroup G := Subgroup.zpowers y
  let R : Subgroup G := D ⊔ Z
  let P : Subgroup G := V ⊔ Z
  let PR : Subgroup R := P.subgroupOf R
  obtain ⟨Q, hPReqQ, hRcard, hPRcard⟩ :=
    exists_sylow_sup_zpowers_of_normalized_kleinFour
      S hScard D V hVleD hVK hy hyD hyND hyNV
  change PR = (Q : Subgroup R) at hPReqQ
  change Nat.card R = Nat.card D * 2 at hRcard
  change Nat.card PR = 8 at hPRcard
  have hPRindexOdd : ¬ 2 ∣ PR.index := by
    rw [hPReqQ]
    exact Q.not_dvd_index
  let VD : Subgroup D := V.subgroupOf D
  have hVDcard : Nat.card VD = 4 := by
    calc
      Nat.card VD = Nat.card V :=
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hVleD).toEquiv
      _ = 4 := hVK.card_four
  have hPRmul := Subgroup.card_mul_index PR
  have hVDmul := Subgroup.card_mul_index VD
  have hindexEq : PR.index = VD.index := by
    rw [hPRcard, hRcard] at hPRmul
    rw [hVDcard] at hVDmul
    omega
  simpa [VD, hindexEq] using hPRindexOdd

end CFSG.GorensteinWalter
