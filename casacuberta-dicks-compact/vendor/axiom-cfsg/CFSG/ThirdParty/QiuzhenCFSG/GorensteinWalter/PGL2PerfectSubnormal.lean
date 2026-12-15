/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PGL2PerfectSubnormal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearRingEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2

namespace CFSG
end CFSG
open CFSG

/-!
# Perfect subnormal subgroups of odd `PGL₂`

The linear constructor in Bender's `D`-group classification repeatedly needs
the same socle identification: a nontrivial perfect subnormal subgroup of an
odd projective general linear group is its derived `PSL₂` subgroup.  The field
of order three is excluded because `PGL₂(3) ≃ S₄` has solvable derived subgroup
`A₄`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- Every nontrivial perfect subnormal subgroup of odd `PGL₂(K)` is the
derived `PSL₂(K)` subgroup.  In particular the exceptional field of order
three cannot occur. -/
public theorem pgl2_perfect_subnormal_eq_commutator
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K))
    (J : Subgroup (PGL2 K))
    (hJne : J ≠ ⊥) (hJperf : Group.IsPerfect J)
    (hJsn : J.IsSubnormal) :
    3 < Nat.card K ∧ J = commutator (PGL2 K) := by
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  have hcard_ge : 3 ≤ Nat.card K := by
    rcases hK with ⟨p, n, hp, hpodd, hn, hcard⟩
    have hpne2 : p ≠ 2 := by
      intro hp2
      subst p
      exact hpodd.not_two_dvd_nat (by simp)
    have hpge : 3 ≤ p := by
      have hp2 := hp.two_le
      omega
    rw [hcard]
    exact hpge.trans (by
      calc
        p = p ^ 1 := by simp
        _ ≤ p ^ n := Nat.pow_le_pow_right hp.pos hn)
  let : Group.IsPerfect J := hJperf
  have hJcomm : J ≤ commutator (PGL2 K) := by
    rw [← Subgroup.commutator_eq_self (H := J)]
    exact Subgroup.commutator_mono le_top le_top
  have hcard_ne_three : Nat.card K ≠ 3 := by
    intro hcard3
    let : Fintype K := Fintype.ofFinite K
    have hFcard : Fintype.card K = 3 := by
      simpa [Nat.card_eq_fintype_card] using hcard3
    let eK : ZMod 3 ≃+* K :=
      ZMod.ringEquivOfPrime K Nat.prime_three hFcard
    let eP : PGL2 K ≃* Equiv.Perm (Fin 4) :=
      (pgl2RingEquiv eK).symm.trans pgl2_three_equiv_perm
    let eD : commutator (PGL2 K) ≃* alternatingGroup (Fin 4) :=
      (commutator_mulEquiv_alternatingGroup_of_mulEquiv_perm_four eP).some
    have hDsolv : Group.IsSolvable (commutator (PGL2 K)) := by
      let : Group.IsSolvable (alternatingGroup (Fin 4)) :=
        ⟨⟨2, by
          change ⁅commutator (alternatingGroup (Fin 4)),
            commutator (alternatingGroup (Fin 4))⁆ = ⊥
          rw [← alternatingGroup.kleinFour_eq_commutator (by simp)]
          exact Subgroup.commutator_self_eq_bot_iff.mpr
            (alternatingGroup.kleinFour_isKleinFour (by simp)).isMulCommutative⟩⟩
      exact Group.isSolvable_of_surjective (f := eD.symm.toMonoidHom) eD.symm.surjective
    let D : Subgroup (PGL2 K) := commutator (PGL2 K)
    let JD : Subgroup D := J.subgroupOf D
    let : Group.IsSolvable D := hDsolv
    have : Group.IsSolvable JD := inferInstance
    have hJsolv : Group.IsSolvable J :=
      Group.isSolvable_of_surjective
        (f := (Subgroup.subgroupOfEquivOfLe hJcomm).toMonoidHom)
        (Subgroup.subgroupOfEquivOfLe hJcomm).surjective
    let : Nontrivial J := (Subgroup.nontrivial_iff_ne_bot J).2 hJne
    exact Group.IsPerfect.not_isSolvable J hJsolv
  have hcard_gt : 3 < Nat.card K := by omega
  let D : Subgroup (PGL2 K) := commutator (PGL2 K)
  let JD : Subgroup D := J.subgroupOf D
  have hJDsn : JD.IsSubnormal := hJsn.subgroupOf
  let eD : D ≃* PSL2 K :=
    (commutator_mulEquiv_psl2_of_mulEquiv_pgl2_card_gt_three
      K hK hcard_gt (MulEquiv.refl (PGL2 K))).some
  have hPSLsimple : IsSimpleGroup (PSL2 K) :=
    Matrix.ProjectiveSpecialLinearGroup.rank_two_simple (by omega)
  have hDsimple : IsSimpleGroup D :=
    (MulEquiv.isSimpleGroup_congr eD).mpr hPSLsimple
  rcases Subgroup.IsSubnormal.eq_bot_or_top_of_isSimpleGroup hDsimple hJDsn with
      hJDbot | hJDtop
  · exfalso
    apply hJne
    have hmap : JD.map D.subtype = J :=
      Subgroup.map_subgroupOf_eq_of_le hJcomm
    rw [hJDbot, Subgroup.map_bot] at hmap
    exact hmap.symm
  · refine ⟨hcard_gt, ?_⟩
    apply le_antisymm hJcomm
    intro x hx
    let xD : D := ⟨x, hx⟩
    have hxJD : xD ∈ JD := by
      rw [hJDtop]
      trivial
    exact Subgroup.mem_subgroupOf.mp hxJD

end CFSG.GorensteinWalter
