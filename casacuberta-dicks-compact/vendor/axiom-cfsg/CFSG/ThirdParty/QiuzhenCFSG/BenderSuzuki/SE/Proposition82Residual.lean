/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Proposition82Residual.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Residual
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SolvableDimension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Residual and Sylow data for Proposition 8.2

This file isolates the solvable-group front end of Proposition 8.2(a).  For a
nontrivial finite solvable group of odd order, it selects an odd prime `p` for
which the `p`-residual is proper and a Sylow `p`-subgroup supplementing that
residual.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open External
open scoped Pointwise

universe u

/-- The odd-prime residual and Sylow supplement selected at the start of the
proof of Proposition 8.2(a). -/
public structure Proposition82ResidualData
    (Y : Type u) [Group Y] where
  p : ℕ
  p_prime : p.Prime
  p_odd : Odd p
  residual_ne_top : hktPResidual p Y ≠ ⊤
  R : Sylow p Y
  residual_sup_sylow :
    hktPResidual p Y ⊔ (R : Subgroup Y) = ⊤

/-- A nontrivial finite solvable group of odd order has an odd prime `p` such
that `O^p(Y)` is proper, together with a Sylow `p`-subgroup `R` satisfying
`Y = O^p(Y) R` in subgroup-join form. -/
public theorem proposition82ResidualData_nonempty_of_odd
    (Y : Type u) [Group Y] [Finite Y] [Group.IsSolvable Y] [Nontrivial Y]
    (hYodd : Odd (Nat.card Y)) :
    Nonempty (Proposition82ResidualData Y) := by
  classical
  obtain ⟨H, hHnormal, hp⟩ := exist_index_p_of_solvable Y
  let p : ℕ := H.index
  have hpPrime : p.Prime := by
    simpa [p] using hp
  let : Fact p.Prime := ⟨hpPrime⟩
  have hpOdd : Odd p :=
    Odd.of_dvd_nat hYodd (by simpa [p] using H.index_dvd_card)
  let : H.Normal := hHnormal
  have hquotientP : IsPGroup p (Y ⧸ H) := by
    apply IsPGroup.of_card (p := p) (G := Y ⧸ H) (n := 1)
    simpa only [pow_one, p] using H.index_eq_card.symm
  have hResidualLe : hktPResidual p Y ≤ H :=
    hktPResidual_le H hHnormal hquotientP
  have hHneTop : H ≠ ⊤ := by
    intro hHtop
    have hpOne : p = 1 := by
      simp [p, hHtop]
    exact hpPrime.ne_one hpOne
  have hResidualNeTop : hktPResidual p Y ≠ ⊤ := by
    intro hResidualTop
    apply hHneTop
    exact top_unique (by simpa [hResidualTop] using hResidualLe)
  let R : Sylow p Y := Classical.choice (Sylow.nonempty (p := p) (G := Y))
  let W : Subgroup Y := hktPResidual p Y
  let : W.Normal := by
    simpa [W] using hktPResidual_normal (Q := Y) (q := p)
  let q : Y →* Y ⧸ W := QuotientGroup.mk' W
  have hResidualQuotientP : IsPGroup p (Y ⧸ W) := by
    simpa [W] using hktPResidual_quotient_isPGroup (Q := Y) (q := p)
  have hTopP : IsPGroup p (⊤ : Subgroup (Y ⧸ W)) :=
    hResidualQuotientP.to_subgroup ⊤
  let Rbar : Sylow p (Y ⧸ W) :=
    R.mapSurjective (f := q) (QuotientGroup.mk'_surjective W)
  have hRbar : (Rbar : Subgroup (Y ⧸ W)) = ⊤ :=
    Rbar.maximal_isPGroup.eq_of_le hTopP le_top
  have hRmapTop : (R : Subgroup Y).map q = ⊤ := by
    simpa [Rbar] using hRbar
  have hResidualSupSylow : W ⊔ (R : Subgroup Y) = ⊤ := by
    calc
      W ⊔ (R : Subgroup Y) = q.ker ⊔ (R : Subgroup Y) := by
        simp [q, QuotientGroup.ker_mk']
      _ = (R : Subgroup Y) ⊔ q.ker := by rw [sup_comm]
      _ = ((R : Subgroup Y).map q).comap q :=
        (Subgroup.comap_map_eq (f := q) (H := (R : Subgroup Y))).symm
      _ = ⊤ := by rw [hRmapTop, Subgroup.comap_top]
  exact ⟨{
    p := p
    p_prime := hpPrime
    p_odd := hpOdd
    residual_ne_top := hResidualNeTop
    R := R
    residual_sup_sylow := by simpa [W] using hResidualSupSylow
  }⟩

/-- If an odd-prime `p`-subgroup `R` normalizes `C`, every element of
`C ⊔ R` whose square is one already lies in `C`.

The quotient of `C ⊔ R` by `C` is a homomorphic image of `R`, hence a
`p`-group.  Since `p` is odd, that quotient has no nontrivial element whose
square is one.  This is the quotient step used in Proposition 8.2 to turn a
normalizing involution in `C_X(W)R` into an element of `C_X(W)`. -/
public theorem sq_eq_one_mem_left_of_sup_isPGroup
    {G : Type*} [Group G] [Finite G] {p : ℕ}
    (hp : p.Prime) (hpOdd : Odd p) (C R : Subgroup G)
    (hRp : IsPGroup p R)
    (hRnormC : R ≤ Subgroup.normalizer (C : Set G))
    {u : G} (huF : u ∈ C ⊔ R) (huSq : u ^ 2 = 1) :
    u ∈ C := by
  classical
  let : Fact p.Prime := ⟨hp⟩
  let F : Subgroup G := C ⊔ R
  let CF : Subgroup F := C.subgroupOf F
  have hFNormC : F ≤ Subgroup.normalizer (C : Set G) := by
    exact sup_le Subgroup.le_normalizer hRnormC
  let : CF.Normal := by
    apply (Subgroup.normal_subgroupOf_iff_le_normalizer
      (show C ≤ F from le_sup_left)).2
    exact hFNormC
  let q : F →* F ⧸ CF := QuotientGroup.mk' CF
  let iR : R →* F :=
    { toFun := fun r => ⟨(r : G), (le_sup_right : R ≤ F) r.property⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl }
  let qR : R →* F ⧸ CF := q.comp iR
  have hqRsurj : Function.Surjective qR := by
    intro z
    obtain ⟨f, rfl⟩ := QuotientGroup.mk'_surjective CF z
    have hf : (f : G) ∈ (C : Set G) * (R : Set G) := by
      rw [← Subgroup.coe_mul_of_right_le_normalizer_left C R hRnormC]
      exact f.property
    rcases hf with ⟨c, hc, r, hr, hcr⟩
    refine ⟨⟨r, hr⟩, ?_⟩
    change q ⟨r, (le_sup_right : R ≤ F) hr⟩ = q f
    have hfEq : f =
        ⟨c, (le_sup_left : C ≤ F) hc⟩ *
          ⟨r, (le_sup_right : R ≤ F) hr⟩ := by
      apply Subtype.ext
      exact hcr.symm
    rw [hfEq, map_mul]
    have hcOne : q ⟨c, (le_sup_left : C ≤ F) hc⟩ = 1 := by
      exact (QuotientGroup.eq_one_iff (N := CF) _).2 hc
    rw [hcOne, one_mul]
  have hquotP : IsPGroup p (F ⧸ CF) :=
    IsPGroup.of_surjective hRp qR hqRsurj
  let uF : F := ⟨u, huF⟩
  have huFsq : uF ^ 2 = 1 := by
    apply Subtype.ext
    exact huSq
  have hqSq : q uF ^ 2 = 1 := by
    rw [← map_pow, huFsq, map_one]
  have hpNeTwo : p ≠ 2 := by
    intro h
    subst p
    rcases hpOdd with ⟨k, hk⟩
    omega
  have hqOne : q uF = 1 := by
    have hordDvd : orderOf (q uF) ∣ 2 :=
      orderOf_dvd_of_pow_eq_one hqSq
    rcases (IsPGroup.iff_orderOf (p := p) (G := F ⧸ CF)).1
        hquotP (q uF) with ⟨k, hk⟩
    have hkDvd : p ^ k ∣ 2 := by simpa [hk] using hordDvd
    have hkZero : k = 0 := by
      cases k with
      | zero => rfl
      | succ k =>
          exfalso
          have hpDvd : p ∣ 2 :=
            dvd_trans (dvd_pow_self p (Nat.succ_ne_zero k)) hkDvd
          exact hpNeTwo
            ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp hpDvd)
    apply orderOf_eq_one_iff.mp
    simpa [hkZero] using hk
  exact (QuotientGroup.eq_one_iff (N := CF) uF).1 hqOne

end CFSG.BenderSuzuki
