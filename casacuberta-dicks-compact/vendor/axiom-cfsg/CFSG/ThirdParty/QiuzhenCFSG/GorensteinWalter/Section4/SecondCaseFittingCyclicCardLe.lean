/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseFittingCyclicCardLe.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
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
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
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

/-!
# Section 4: the cyclic fixed-part cardinal transfer

If `Y = K0 F` with `F` normal in `Y`, an outside conjugate of `F` that is
disjoint from `F` embeds in `Y/F`.  The quotient is a cyclic image of `K0`,
and the same maps give the cardinal bound `|F| <= |K0|`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- A disjoint conjugate of the normal fixed part is cyclic and has cardinality
at most that of the inverted factor. -/
public theorem secondCase_fitting_fixed_part_cyclic_and_card_le_of_conjugate_disjoint
    {G : Type u} [Group G] [Finite G]
    (K0 F Y : Subgroup G)
    (hK0cyc : IsCyclic K0)
    (hFnormal : IsNormalIn F Y)
    (hjoin : K0 ⊔ F = Y)
    (g : G)
    (hYnormg : g ∈ Subgroup.normalizer (Y : Set G))
    (hdisj : F ⊓ conjugateSubgroup F g = ⊥) :
    IsCyclic F ∧ Nat.card F ≤ Nat.card K0 := by
  classical
  have hK0leY : K0 ≤ Y := by
    rw [← hjoin]
    exact le_sup_left
  have hFleY : F ≤ Y := by
    rw [← hjoin]
    exact le_sup_right
  let FY : Subgroup Y := F.subgroupOf Y
  have hFYnormal : FY.Normal := by
    rw [Subgroup.normal_subgroupOf_iff hFleY]
    intro f y hf hy
    exact hFnormal.2 y hy f hf
  let q : Y →* Y ⧸ FY := QuotientGroup.mk' FY
  let K0Y : Subgroup Y := K0.subgroupOf Y
  have hK0Ytop : K0Y ⊔ FY = ⊤ := by
    have hsub : (K0 ⊔ F).subgroupOf Y = ⊤ := by
      rw [hjoin]
      exact Subgroup.subgroupOf_self Y
    simpa [K0Y, FY, Subgroup.subgroupOf_sup hK0leY hFleY] using hsub
  have hq_surj : Function.Surjective (q.comp K0Y.subtype) := by
    intro z
    rcases QuotientGroup.mk'_surjective FY z with ⟨y, rfl⟩
    have hyTop : y ∈ K0Y ⊔ FY := by
      rw [hK0Ytop]
      trivial
    rcases (@Subgroup.mem_sup_of_normal_right Y _ K0Y FY hFYnormal y).mp hyTop
      with ⟨k, hk, f, hf, hy⟩
    refine ⟨⟨k, hk⟩, ?_⟩
    change q (K0Y.subtype ⟨k, hk⟩) = q y
    rw [← hy]
    rw [map_mul]
    have hqf : q f = 1 :=
      (QuotientGroup.eq_one_iff (N := FY) f).2 hf
    rw [hqf]
    simp
  have hK0Ycyc : IsCyclic K0Y := by
    let e : K0Y ≃* K0 := Subgroup.subgroupOfEquivOfLe hK0leY
    exact (MulEquiv.isCyclic e).mpr hK0cyc
  have hQcyc : IsCyclic (Y ⧸ FY) := by
    let : IsCyclic K0Y := hK0Ycyc
    exact isCyclic_of_surjective (q.comp K0Y.subtype) hq_surj
  have hFg_leY : conjugateSubgroup F g ≤ Y := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨f, hf, rfl⟩
    exact (Subgroup.mem_normalizer_iff.mp hYnormg f).1 (hFleY hf)
  let FgY : Subgroup Y := (conjugateSubgroup F g).subgroupOf Y
  let qFg : FgY →* (Y ⧸ FY) := q.comp FgY.subtype
  have hqFg_inj : Function.Injective qFg := by
    intro a b hab
    apply Subtype.ext
    apply Subtype.ext
    have habF : (a : G)⁻¹ * (b : G) ∈ F := by
      have habq : q a.1 = q b.1 := by
        simpa [qFg, FgY] using hab
      have hone : q (a.1⁻¹ * b.1) = 1 := by
        rw [map_mul, map_inv]
        rw [habq]
        simp
      exact Subgroup.mem_subgroupOf.mp
        ((QuotientGroup.eq_one_iff (N := FY)
          (a.1⁻¹ * b.1)).mp hone)
    have habFg : (a : G)⁻¹ * (b : G) ∈ conjugateSubgroup F g := by
      have ha : (a : G) ∈ conjugateSubgroup F g :=
        Subgroup.mem_subgroupOf.mp a.2
      have hb : (b : G) ∈ conjugateSubgroup F g :=
        Subgroup.mem_subgroupOf.mp b.2
      exact (conjugateSubgroup F g).mul_mem
        ((conjugateSubgroup F g).inv_mem ha) hb
    have hbot : (a : G)⁻¹ * (b : G) ∈ (⊥ : Subgroup G) := by
      rw [← hdisj]
      exact Subgroup.mem_inf.mpr ⟨habF, habFg⟩
    have hone : (a : G)⁻¹ * (b : G) = 1 := Subgroup.mem_bot.mp hbot
    exact eq_of_inv_mul_eq_one hone
  have hFgcyc : IsCyclic FgY := isCyclic_of_injective qFg hqFg_inj
  let conjF : F →* G := (MulAut.conj g).toMonoidHom.comp F.subtype
  let conjY : F →* Y :=
    conjF.codRestrict Y (by
      intro f
      exact hFg_leY (Subgroup.mem_map.mpr ⟨(f : G), f.2, rfl⟩))
  let phi : F →* FgY :=
    conjY.codRestrict FgY (by
      intro f
      apply Subgroup.mem_subgroupOf.mpr
      change (MulAut.conj g) (f : G) ∈ conjugateSubgroup F g
      exact Subgroup.mem_map.mpr ⟨(f : G), f.2, rfl⟩)
  have hphi_surj : Function.Surjective phi := by
    intro y
    rcases Subgroup.mem_map.mp (Subgroup.mem_subgroupOf.mp y.2) with
      ⟨f, hf, hfy⟩
    refine ⟨⟨f, hf⟩, ?_⟩
    apply Subtype.ext
    apply Subtype.ext
    simpa [phi, conjY, conjF, MulAut.conj_apply] using hfy
  have hphi_inj : Function.Injective phi := by
    intro a b hab
    apply Subtype.ext
    apply (MulAut.conj g).injective
    simpa [phi, conjY, conjF, MulAut.conj_apply] using
      congrArg (fun z : FgY => (z : G)) hab
  let eF : F ≃* FgY := MulEquiv.ofBijective phi ⟨hphi_inj, hphi_surj⟩
  have hFcyc : IsCyclic F := (MulEquiv.isCyclic eF).mpr hFgcyc
  have hFcard : Nat.card F = Nat.card FgY := Nat.card_congr eF.toEquiv
  have hFgQ : Nat.card FgY ≤ Nat.card (Y ⧸ FY) :=
    Nat.card_le_card_of_injective qFg hqFg_inj
  have hQK0Y : Nat.card (Y ⧸ FY) ≤ Nat.card K0Y :=
    Nat.card_le_card_of_surjective (q.comp K0Y.subtype) hq_surj
  have hK0Ycard : Nat.card K0Y = Nat.card K0 :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hK0leY).toEquiv
  refine ⟨hFcyc, ?_⟩
  rw [hFcard]
  exact hFgQ.trans (hQK0Y.trans_eq hK0Ycard)

end CFSG.GorensteinWalter
