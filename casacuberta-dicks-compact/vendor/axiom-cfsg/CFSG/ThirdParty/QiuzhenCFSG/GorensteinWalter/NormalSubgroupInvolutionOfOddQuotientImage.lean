/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/NormalSubgroupInvolutionOfOddQuotientImage.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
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
# Recovering an involution from an odd-kernel quotient image

If the image of an involution modulo an odd normal subgroup lies in the
image of another normal subgroup, the involution already lies in that
subgroup.
-/

namespace CFSG.GorensteinWalter

/-- Let `E` and `O` be normal subgroups, with `O` of odd order.  If the image
of an involution `t` modulo `O` lies in the image of `E`, then `t ∈ E`. -/
public theorem involution_mem_normal_subgroup_of_quotient_mem_map_odd_kernel
    {H : Type*} [Group H] [Finite H]
    (E O : Subgroup H) (hEnormal : E.Normal) (hOnormal : O.Normal)
    (hOodd : Odd (Nat.card O))
    {t : H} (ht : IsInvolution t)
    (htq : QuotientGroup.mk' O t ∈ E.map (QuotientGroup.mk' O)) :
    t ∈ E := by
  classical
  let : E.Normal := hEnormal
  let : O.Normal := hOnormal
  let qO : H →* H ⧸ O := QuotientGroup.mk' O
  let qE : H →* H ⧸ E := QuotientGroup.mk' E
  rcases Subgroup.mem_map.mp htq with ⟨e, heE, het⟩
  have hteO : t * e⁻¹ ∈ O := by
    rw [← QuotientGroup.eq_one_iff (N := O)]
    change qO (t * e⁻¹) = 1
    simp [qO, map_mul, map_inv, ← het]
  let Obar : Subgroup (H ⧸ E) := O.map qE
  have hObarOdd : Odd (Nat.card Obar) :=
    Odd.of_dvd_nat hOodd (Subgroup.card_map_dvd O qE)
  have hqtObar : qE t ∈ Obar := by
    refine Subgroup.mem_map.mpr ⟨t * e⁻¹, hteO, ?_⟩
    simp [qE, map_mul, map_inv,
      (QuotientGroup.eq_one_iff (N := E) e).mpr heE]
  let tbar : Obar := ⟨qE t, hqtObar⟩
  have htbar_sq : tbar ^ 2 = 1 := by
    apply Subtype.ext
    simpa [tbar, qE] using congrArg qE ht.2
  have htbar_one : tbar = 1 := by
    have hord2 : orderOf tbar ∣ 2 :=
      (orderOf_dvd_iff_pow_eq_one (x := tbar) (n := 2)).2 htbar_sq
    have hordCard : orderOf tbar ∣ Nat.card Obar :=
      orderOf_dvd_natCard tbar
    have hdvd : orderOf tbar ∣ (2 : ℕ).gcd (Nat.card Obar) :=
      Nat.dvd_gcd hord2 hordCard
    have hgcd : (2 : ℕ).gcd (Nat.card Obar) = 1 :=
      hObarOdd.coprime_two_left.gcd_eq_one
    exact orderOf_eq_one_iff.mp (Nat.dvd_one.mp (by simpa [hgcd] using hdvd))
  have hqt_one : qE t = 1 := congrArg Subtype.val htbar_one
  exact (QuotientGroup.eq_one_iff (N := E) t).mp hqt_one

end CFSG.GorensteinWalter
