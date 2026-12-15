/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/ASevenOrderThreeSubgroupCentralizerCard.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ASevenInvariantOddPSubgroupCentralized
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ASevenInvolutionCount
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ASevenOrderThreeCentralizerCard
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ASevenStructureFacts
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
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.List.Permutation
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
public import Mathlib.GroupTheory.Perm.Centralizer
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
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

/-! # Centralizer order of an order-three subgroup in `A7` -/

noncomputable section

namespace CFSG.GorensteinWalter

/-- An order-three subgroup of `A7` centralized by a Klein four has
centralizer of order `36`. -/
public theorem aSeven_order_three_subgroup_centralizer_card_eq_thirty_six
    (A V : Subgroup (alternatingGroup (Fin 7)))
    (hAcard : Nat.card A = 3) (hVK : IsKleinFour V)
    (hVcent : V ≤ Subgroup.centralizer
      (A : Set (alternatingGroup (Fin 7)))) :
    Nat.card (Subgroup.centralizer
      (A : Set (alternatingGroup (Fin 7)))) = 36 := by
  have hAne : A ≠ ⊥ := by
    intro hbot
    have : Nat.card A = 1 := by rw [hbot]; simp
    omega
  let : Nontrivial A := (Subgroup.nontrivial_iff_ne_bot A).mpr hAne
  obtain ⟨u, hu⟩ := exists_ne (1 : A)
  have huOrderA : orderOf u = 3 := by
    have hdiv : orderOf u ∣ 3 := by
      rw [← hAcard]
      exact orderOf_dvd_natCard u
    rcases (Nat.dvd_prime Nat.prime_three).mp hdiv with h1 | h3
    · exact False.elim (hu (orderOf_eq_one_iff.mp h1))
    · exact h3
  have huOrder : orderOf (u : alternatingGroup (Fin 7)) = 3 := by
    simpa only [Subgroup.orderOf_coe] using huOrderA
  have hVcentu : V ≤ Subgroup.centralizer
      ({(u : alternatingGroup (Fin 7))} :
        Set (alternatingGroup (Fin 7))) := by
    intro v hv
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hcomm := (Subgroup.mem_centralizer_iff.mp (hVcent hv))
      (u : alternatingGroup (Fin 7)) u.2
    exact hcomm.symm
  have hcard :=
    aSeven_order_three_centralizer_card_eq_thirty_six_of_kleinFour
      (u : alternatingGroup (Fin 7)) huOrder V hVK hVcentu
  have hzle : Subgroup.zpowers (u : alternatingGroup (Fin 7)) ≤ A :=
    Subgroup.zpowers_le.mpr u.2
  have hzEq : Subgroup.zpowers (u : alternatingGroup (Fin 7)) = A :=
    Subgroup.eq_of_le_of_card_ge hzle (by
      rw [Nat.card_zpowers, huOrder, hAcard])
  have hcentEq : Subgroup.centralizer
      (A : Set (alternatingGroup (Fin 7))) =
      Subgroup.centralizer
        ({(u : alternatingGroup (Fin 7))} :
          Set (alternatingGroup (Fin 7))) := by
    calc
      Subgroup.centralizer (A : Set (alternatingGroup (Fin 7))) =
          Subgroup.centralizer
            ((Subgroup.zpowers (u : alternatingGroup (Fin 7)) :
              Subgroup (alternatingGroup (Fin 7))) : Set _) := by rw [hzEq]
      _ = Subgroup.centralizer
          ({(u : alternatingGroup (Fin 7))} : Set _) := by
        rw [Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure]
  rwa [hcentEq]

end CFSG.GorensteinWalter
