/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/NormalizedKleinFourInvolutionDihedral.lean`.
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
public import Mathlib.Data.ZMod.Basic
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
public import Mathlib.GroupTheory.Subgroup.Center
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

/-! # A normalized Klein four and outside involution generate D8 -/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- If the ambient Sylow `2`-subgroups have order eight and a dihedral
model, then a normalized Klein four joined with a normalizing outside
involution is itself isomorphic to `D8`. -/
public theorem normalized_kleinFour_sup_involution_is_dihedral_four
    {G : Type u} [Group G] [Finite G]
    (S : Sylow 2 G) {m : ℕ}
    (hScard : Nat.card (S : Subgroup G) = 8)
    (eS : S ≃* DihedralGroup (2 ^ m))
    (V : Subgroup G) (hVK : IsKleinFour V)
    {y : G} (hy : IsInvolution y) (hyV : y ∉ V)
    (hyNV : y ∈ Subgroup.normalizer (V : Set G)) :
    Nonempty ((V ⊔ Subgroup.zpowers y : Subgroup G) ≃*
      DihedralGroup 4) := by
  classical
  let P : Subgroup G := V ⊔ Subgroup.zpowers y
  obtain ⟨_Q, _hPQ, hPcardRaw, _hQcard⟩ :=
    exists_sylow_sup_zpowers_of_normalized_kleinFour
      S hScard V V le_rfl hVK hy hyV hyNV hyNV
  have hPcard : Nat.card P = 8 := by
    change Nat.card P = Nat.card V * 2 at hPcardRaw
    rw [hVK.card_four] at hPcardRaw
    norm_num at hPcardRaw ⊢
    exact hPcardRaw
  have hPp : IsPGroup 2 P := IsPGroup.of_card (n := 3) (by
    rw [hPcard]
    norm_num)
  have hPindexEq : P.index = (S : Subgroup G).index := by
    have hPmul := Subgroup.card_mul_index P
    have hSmul := Subgroup.card_mul_index (S : Subgroup G)
    rw [hPcard] at hPmul
    rw [hScard] at hSmul
    omega
  have hPindexOdd : ¬ 2 ∣ P.index := by
    rw [hPindexEq]
    exact S.not_dvd_index
  let PS : Sylow 2 G := hPp.toSylow hPindexOdd
  have hPScoe : (PS : Subgroup G) = P :=
    IsPGroup.toSylow_coe hPp hPindexOdd
  have hScardModel : Nat.card (S : Subgroup G) = 2 * 2 ^ m := by
    simpa using (Nat.card_congr eS.toEquiv).trans DihedralGroup.nat_card
  have hmPow : 2 ^ m = 4 := by omega
  have hm2 : m = 2 := by
    apply (Nat.pow_right_injective (a := 2) (by norm_num : 2 ≤ 2))
    simpa using hmPow
  have eS4 : S ≃* DihedralGroup 4 := by
    rw [hm2] at eS
    exact eS
  exact ⟨(MulEquiv.subgroupCongr hPScoe).symm |>.trans
    ((Sylow.equiv PS S).trans eS4)⟩

end CFSG.GorensteinWalter
