/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/NormalKleinFourIndexThree.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.FourPointAction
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
public import Mathlib.Algebra.Group.Units.Equiv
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
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SchurZassenhaus

namespace CFSG
end CFSG
open CFSG

/-!
# Normal Klein-four subgroups of index three

A normal self-centralizing Klein-four subgroup of index three gives the
standard affine action on four points.  The image has index two in `S₄`, so
it is `A₄`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- A finite group with a normal self-centralizing Klein-four subgroup of
index three is isomorphic to `A₄`. -/
public theorem mulEquiv_alternatingGroup_four_of_normal_kleinFour_index_three
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (hHnormal : H.Normal) (hH : IsKleinFour H)
    (hcent : Subgroup.centralizer (H : Set G) = H)
    (hindex : H.index = 3) :
    Nonempty (G ≃* alternatingGroup (Fin 4)) := by
  let : H.Normal := hHnormal
  have hcop : Nat.Coprime (Nat.card H) H.index := by
    rw [hH.card_four, hindex]
    norm_num
  obtain ⟨K, hcomp⟩ := Subgroup.exists_right_complement'_of_coprime hcop
  obtain ⟨psi, hpsi⟩ :=
    faithful_four_point_action_of_selfCentralizing_split_normal_kleinFour
      H K hHnormal hH hcomp hcent
  let R : Subgroup (Equiv.Perm (Fin 4)) := psi.range
  let e : G ≃* R :=
    MulEquiv.ofBijective psi.rangeRestrict
      ⟨fun x y hxy => hpsi (congrArg Subtype.val hxy),
        MonoidHom.rangeRestrict_surjective psi⟩
  have hGcard : Nat.card G = 12 := by
    calc
      Nat.card G = Nat.card H * H.index := H.card_mul_index.symm
      _ = 12 := by rw [hH.card_four, hindex]
  have hRcard : Nat.card R = 12 := by
    rw [← Nat.card_congr e.toEquiv, hGcard]
  have hPermCard : Nat.card (Equiv.Perm (Fin 4)) = 24 := by
    rw [Nat.card_perm]
    norm_num [Nat.card_eq_fintype_card, Nat.factorial]
  have hRindex : R.index = 2 := by
    have hcard := R.index_mul_card
    rw [hRcard, hPermCard] at hcard
    omega
  have hRalt : R = alternatingGroup (Fin 4) :=
    Equiv.Perm.eq_alternatingGroup_of_index_eq_two hRindex
  exact ⟨e.trans (MulEquiv.subgroupCongr hRalt)⟩

end CFSG.GorensteinWalter
