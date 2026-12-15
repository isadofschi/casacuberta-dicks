/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/KleinFourSymmetricFourCentralizerOrderThree.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourSymmetricFourEndpoint
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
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
public import Mathlib.Data.Fintype.Perm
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
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

noncomputable section

namespace CFSG.GorensteinWalter

open scoped Pointwise

public theorem sFour_centralizer_order_three_eq_zpowers
    {x : Equiv.Perm (Fin 4)} (hx : orderOf x = 3) :
    Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4))) =
      Subgroup.zpowers x := by
  classical
  have hxne : x ≠ 1 := by
    intro h
    rw [h, orderOf_one] at hx
    norm_num at hx
  have hx3 : x ^ 3 = 1 := by rw [← hx]; exact pow_orderOf_eq_one x
  have hCodd : Odd (Nat.card
      (Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4))))) := by
    apply Nat.not_even_iff_odd.mp
    intro hEven
    let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    obtain ⟨s, hsord⟩ := exists_prime_orderOf_dvd_card'
      (G := Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4)))) 2
      (even_iff_two_dvd.mp hEven)
    have hs2 : orderOf (s : Equiv.Perm (Fin 4)) = 2 := by
      simpa using (Subgroup.orderOf_coe s).trans hsord
    have hsI : IsInvolution (s : Equiv.Perm (Fin 4)) := by
      refine ⟨?_, ?_⟩
      · intro hs1
        rw [hs1, orderOf_one] at hs2
        norm_num at hs2
      · rw [← hs2]
        exact pow_orderOf_eq_one (s : Equiv.Perm (Fin 4))
    have hcomm : (s : Equiv.Perm (Fin 4)) * x =
        x * (s : Equiv.Perm (Fin 4)) :=
      (Subgroup.mem_centralizer_iff.mp s.2) x (by simp) |>.symm
    exact no_involution_centralizes_order_three_perm_four
      ⟨x, hx3⟩ ⟨s, hsI.2⟩ hxne hcomm |> hsI.1
  have hCdiv : Nat.card
      (Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4)))) ∣ 24 := by
    have h := Subgroup.card_dvd_of_le
      (show Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4))) ≤ ⊤ from le_top)
    simpa [Subgroup.card_top, Fintype.card_perm, Nat.factorial] using h
  have hCge : 3 ≤ Nat.card
      (Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4)))) := by
    have hle : Subgroup.zpowers x ≤
        Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4))) := by
      intro z hz
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      rcases Subgroup.mem_zpowers_iff.mp hz with ⟨n, rfl⟩
      exact (Commute.refl x).zpow_left n
    have hcard : Nat.card (Subgroup.zpowers x) = 3 := by
      rw [Nat.card_zpowers, hx]
    have hlecard := Nat.le_of_dvd (Nat.card_pos)
      (Subgroup.card_dvd_of_le hle)
    rw [hcard] at hlecard
    exact hlecard
  have hCcard : Nat.card
      (Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4)))) = 3 := by
    have hCle : Nat.card
        (Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4)))) ≤ 24 :=
      Nat.le_of_dvd (by norm_num) hCdiv
    obtain ⟨k, hk⟩ := hCodd
    interval_cases hcard : Nat.card
        (Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4))))
    all_goals (try norm_num at hCdiv hCge hcard hk ⊢)
    all_goals omega
  have hle : Subgroup.zpowers x ≤
      Subgroup.centralizer ({x} : Set (Equiv.Perm (Fin 4))) := by
    intro z hz
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    rcases Subgroup.mem_zpowers_iff.mp hz with ⟨n, rfl⟩
    exact (Commute.refl x).zpow_left n
  symm
  exact Subgroup.eq_of_le_of_card_ge hle
    (by rw [Nat.card_zpowers, hx, hCcard])

end CFSG.GorensteinWalter
