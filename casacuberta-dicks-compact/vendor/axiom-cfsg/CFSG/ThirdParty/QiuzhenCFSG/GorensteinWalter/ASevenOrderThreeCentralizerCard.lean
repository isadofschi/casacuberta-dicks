/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/ASevenOrderThreeCentralizerCard.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ASevenOrderThreeKleinFourThreeCycle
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
import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-! # Centralizer order of a Klein-four-centralized element of order three -/

noncomputable section

namespace CFSG.GorensteinWalter

private abbrev A7C := alternatingGroup (Fin 7)
private abbrev S7C := Equiv.Perm (Fin 7)

/-- An order-three element of `A7` centralized by a Klein four has centralizer
of order `36` in `A7`. -/
public theorem aSeven_order_three_centralizer_card_eq_thirty_six_of_kleinFour
    (u : alternatingGroup (Fin 7)) (huOrder : orderOf u = 3)
    (V : Subgroup (alternatingGroup (Fin 7))) (hVK : IsKleinFour V)
    (hVcent : V ≤ Subgroup.centralizer
      ({u} : Set (alternatingGroup (Fin 7)))) :
    Nat.card (Subgroup.centralizer
      ({u} : Set (alternatingGroup (Fin 7)))) = 36 := by
  have hu3 :=
    aSeven_isThreeCycle_of_order_three_and_kleinFour_centralizer
      u huOrder V hVK hVcent
  change (u : S7C).cycleType = {3} at hu3
  let up : S7C := u
  let C : Subgroup S7C := Subgroup.centralizer ({up} : Set S7C)
  let A : Subgroup S7C := alternatingGroup (Fin 7)
  let D : Subgroup S7C := C ⊓ A
  have hCcard : Nat.card C = 72 := by
    dsimp [C]
    rw [Equiv.Perm.nat_card_centralizer,
      show up.cycleType = {3} by simpa [up] using hu3]
    norm_num
  have hCnotA : ¬ C ≤ A := by
    intro hCA
    have hfixed :=
      (Equiv.Perm.centralizer_le_alternating_iff.mp
        (by simpa [C, A] using hCA)).2.1
    rw [show up.cycleType = {3} by simpa [up] using hu3] at hfixed
    norm_num at hfixed
  obtain ⟨c, hcC, hcA⟩ := IsConcreteLE.not_le_iff_exists.mp hCnotA
  have hAindex : A.index = 2 := alternatingGroup.index_eq_two
  have hrel : D.relIndex C = 2 := by
    rw [Subgroup.relIndex_eq_two_iff]
    refine ⟨c, hcC, ?_⟩
    intro b hbC
    have hbcC : b * c ∈ C := C.mul_mem hbC hcC
    by_cases hbA : b ∈ A
    · right
      constructor
      · exact Subgroup.mem_inf.mpr ⟨hbC, hbA⟩
      · intro hbc
        have hbcA : b * c ∈ A := (Subgroup.mem_inf.mp hbc).2
        have hiff : b * c ∈ A ↔ (b ∈ A ↔ c ∈ A) :=
          Subgroup.mul_mem_iff_of_index_two hAindex
        exact hcA ((hiff.mp hbcA).1 hbA)
    · left
      constructor
      · exact Subgroup.mem_inf.mpr ⟨hbcC,
          (Subgroup.mul_mem_iff_of_index_two hAindex).2
            (iff_of_false hbA hcA)⟩
      · intro hbD
        exact hbA ((Subgroup.mem_inf.mp hbD).2)
  have hrel' : (D.subgroupOf C).index = 2 := hrel
  have hDleC : D ≤ C := inf_le_left
  have hcardSub : Nat.card (D.subgroupOf C) = Nat.card D :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hDleC).toEquiv
  have hcardC : Nat.card D * 2 = Nat.card C := by
    have h := Subgroup.card_mul_index (D.subgroupOf C)
    rw [hcardSub, hrel'] at h
    exact h
  have hDcard : Nat.card D = 36 := by omega
  have hmap :
      (Subgroup.centralizer ({u} : Set A7C)).map A7C.subtype = D := by
    ext p
    constructor
    · rintro ⟨x, hxC, rfl⟩
      constructor
      · change (x : S7C) ∈ C
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        have hcomm := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxC
        exact congrArg Subtype.val hcomm
      · exact x.2
    · rintro ⟨hpC, hpA⟩
      refine ⟨⟨p, hpA⟩, ?_, rfl⟩
      have hx : (⟨p, hpA⟩ : A7C) ∈
          Subgroup.centralizer ({u} : Set A7C) := by
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        have hyA : y = u := by simpa using hy
        subst y
        have hcomm := (Subgroup.mem_centralizer_iff.mp hpC)
          (u : S7C) (by simp [up])
        exact Subtype.ext hcomm
      exact hx
  have hcardMap : Nat.card (Subgroup.centralizer ({u} : Set A7C)) =
      Nat.card ((Subgroup.centralizer ({u} : Set A7C)).map A7C.subtype) := by
    exact Nat.card_congr (Subgroup.equivMapOfInjective
      (Subgroup.centralizer ({u} : Set A7C)) A7C.subtype
        A7C.subtype_injective).toEquiv
  rw [hcardMap, hmap, hDcard]

end CFSG.GorensteinWalter
