/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/ASevenOrderThreeKleinFourThreeCycle.lean`.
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
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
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
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-! # Order-three elements centralized by a Klein four in `A7` -/

noncomputable section

namespace CFSG.GorensteinWalter

private abbrev A7TC := alternatingGroup (Fin 7)
private abbrev S7TC := Equiv.Perm (Fin 7)

/-- An order-three element of `A7` centralized by a Klein four is a single
three-cycle, rather than a product of two disjoint three-cycles. -/
public theorem aSeven_isThreeCycle_of_order_three_and_kleinFour_centralizer
    (u : alternatingGroup (Fin 7)) (huOrder : orderOf u = 3)
    (V : Subgroup (alternatingGroup (Fin 7))) (hVK : IsKleinFour V)
    (hVcent : V ≤ Subgroup.centralizer
      ({u} : Set (alternatingGroup (Fin 7)))) :
    Equiv.Perm.IsThreeCycle (u : Equiv.Perm (Fin 7)) := by
  let up : S7TC := u
  have huPowA : u ^ 3 = 1 := by
    simpa [huOrder] using pow_orderOf_eq_one u
  have huPow : up ^ 3 = 1 := by
    simpa [up] using congrArg Subtype.val huPowA
  let : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hct := Equiv.Perm.cycleType_of_pow_prime_eq_one huPow
  let n := up.cycleType.card
  have hctn : up.cycleType = Multiset.replicate n 3 := by
    simpa [n] using hct
  have hsum : up.cycleType.sum = n * 3 := by
    rw [hct]
    simp [n]
  have hsumle : up.cycleType.sum ≤ 7 := by
    simpa using Equiv.Perm.sum_cycleType_le up
  have hupne : up ≠ 1 := by
    intro hup
    have huone : u = 1 := Subtype.ext hup
    rw [huone, orderOf_one] at huOrder
    norm_num at huOrder
  have hnpos : 0 < n := Equiv.Perm.card_cycleType_pos.mpr hupne
  have hnle : n ≤ 2 := by omega
  interval_cases n
  · have hct1 : up.cycleType = {3} := by simpa using hctn
    exact hct1
  · have hct2 : up.cycleType = {3, 3} := by simpa using hctn
    let C : Subgroup S7TC := Subgroup.centralizer ({up} : Set S7TC)
    have hCcard : Nat.card C = 18 := by
      dsimp [C]
      rw [Equiv.Perm.nat_card_centralizer, hct2]
      norm_num
    let Vp : Subgroup S7TC := V.map A7TC.subtype
    have hVpcard : Nat.card Vp = 4 := by
      rw [Subgroup.card_map_of_injective A7TC.subtype_injective,
        hVK.card_four]
    have hVpleC : Vp ≤ C := by
      intro v hv
      rcases Subgroup.mem_map.mp hv with ⟨v0, hv0, rfl⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have hc := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hVcent hv0)
      exact congrArg Subtype.val hc
    have hdiv : 4 ∣ 18 := by
      rw [← hVpcard, ← hCcard]
      exact Subgroup.card_dvd_of_le hVpleC
    norm_num at hdiv

end CFSG.GorensteinWalter
