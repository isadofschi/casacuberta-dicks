/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/Glauberman/PStableIso.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma7_2
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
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
# Isomorphism invariance of p-stability

This module provides the lower, acyclic home of `pStable_iso`.  The local
condition is transported by `pStableLocal_congr`; the private helpers below
transport `M_p)-membership and subgroup p-cores.
-/

namespace CFSG.Glauberman

/-- The `p`-core of a subgroup is transported along an isomorphism of the ambient group:
for `e : G ≃* G'` and a subgroup `M` of `G`, `O_p(↥M)` maps onto `O_p(↥(M.map e))`. -/
private theorem pCore_subgroup_map {p : ℕ} [Fact p.Prime] {G G' : Type*} [Group G]
    [Group G'] (e : G ≃* G') (M : Subgroup G) :
    (pCore p (↥M)).map (M.equivMapOfInjective e.toMonoidHom e.injective).toMonoidHom =
      pCore p (↥(M.map e.toMonoidHom)) := by
  exact pCore_map_iso (G := ↥M) (G' := ↥(M.map e.toMonoidHom)) (p := p)
    (f := M.equivMapOfInjective e.toMonoidHom e.injective)

/-- Forward direction of `MpSet_map_iff`: membership in `M_p` is transported along a group
isomorphism (the `p`-core of a subgroup maps onto the `p`-core of its image, and
maximality is transported by pulling back). -/
private theorem MpSet_map_forward {p : ℕ} [Fact p.Prime] {G G' : Type*} [Group G]
    [Group G'] (e : G ≃* G') (M : Subgroup G) :
    M ∈ MpSet p G → M.map e.toMonoidHom ∈ MpSet p G' := by
  intro hM
  let M' : Subgroup G' := M.map e.toMonoidHom
  let eM : ↥M ≃* ↥M' := M.equivMapOfInjective e.toMonoidHom e.injective
  refine ⟨?_, ?_⟩
  · intro hbot
    have hcoreM : pCore p (↥M) = ⊥ := by
      apply Subgroup.map_injective (f := eM.toMonoidHom) eM.injective
      calc
        (pCore p (↥M)).map eM.toMonoidHom = pCore p (↥M') := by
          simpa [M', eM] using (pCore_subgroup_map (p := p) (e := e) M)
        _ = ⊥ := hbot
        _ = (⊥ : Subgroup ↥M).map eM.toMonoidHom := by
          simp
    exact hM.1 hcoreM
  · intro K hKc hMK
    let K0 : Subgroup G := K.map e.symm.toMonoidHom
    have hK0map : K0.map e.toMonoidHom = K := by
      dsimp [K0]
      rw [Subgroup.map_map]
      have hcomp : (e.toMonoidHom.comp e.symm.toMonoidHom : G' →* G') = MonoidHom.id G' := by
        ext y
        simp
      simp
    have hmap0 : (pCore p (↥K0)).map
          (K0.equivMapOfInjective e.toMonoidHom e.injective).toMonoidHom =
        pCore p (↥(K0.map e.toMonoidHom)) :=
      pCore_subgroup_map (p := p) (e := e) K0
    have hK0c : pCore p (↥K0) ≠ ⊥ := by
      intro hbot
      have hcoreK' : pCore p (↥(K0.map e.toMonoidHom)) = ⊥ := by
        rw [← hmap0, hbot]
        exact (Subgroup.map_bot (f := (K0.equivMapOfInjective e.toMonoidHom e.injective).toMonoidHom))
      -- transport along the type equality `↥(K0.map e) = ↥K` given by `hK0map`
      have hcoreK : pCore p (↥K) = ⊥ := hK0map ▸ hcoreK'
      exact hKc hcoreK
    have hMleK0 : M ≤ K0 := by
      -- `M' ≤ K` implies `M = M'.map e.symm ≤ K.map e.symm = K0`
      have hM'leK : M.map e.toMonoidHom ≤ K := hMK
      intro y hy
      have hmk : e y ∈ K := hM'leK (Subgroup.mem_map.mpr ⟨y, hy, rfl⟩)
      refine ⟨e y, hmk, ?_⟩
      dsimp [K0]
      -- `e.symm (e y) = y`
      exact (e.symm_apply_apply y)
    have hKeq : K0 = M := hM.2 K0 hK0c hMleK0
    calc
      K = K0.map e.toMonoidHom := hK0map.symm
      _ = M.map e.toMonoidHom := by rw [hKeq]
      _ = M' := rfl

/-- Membership in `MpSet` is transported along a group isomorphism. -/
private theorem MpSet_map_iff {p : ℕ} [Fact p.Prime] {G G' : Type*} [Group G] [Group G']
    (e : G ≃* G') (M : Subgroup G) :
    M ∈ MpSet p G ↔ M.map e.toMonoidHom ∈ MpSet p G' := by
  constructor
  · exact MpSet_map_forward e M
  · intro hM'
    -- apply the forward direction to `e.symm` on the image of `M`
    have hback : (M.map e.toMonoidHom).map e.symm.toMonoidHom ∈ MpSet p G :=
      MpSet_map_forward (e := e.symm) (M := M.map e.toMonoidHom) hM'
    have hMMap : (M.map e.toMonoidHom).map e.symm.toMonoidHom = M := by
      rw [Subgroup.map_map]
      have hcomp : (e.symm.toMonoidHom.comp e.toMonoidHom : G →* G) = MonoidHom.id G := by
        ext x
        simp
      simp
    exact hMMap ▸ hback

/-- Forward direction of `pStable_iso`: `pStable p G` implies `pStable p G'` along a
group isomorphism `e : G ≃* G'`.  `M_p` membership transports (`MpSet_map_iff`), the
element is `M = M'.map e.symm`, and `pStableLocal` transports along the induced
isomorphism `↥M ≃* ↥M'` (`pStableLocal_iso`). -/
private theorem pStable_iso_forward {p : ℕ} [Fact p.Prime] {G G' : Type*} [Group G]
    [Group G'] (e : G ≃* G') : pStable p G → pStable p G' := by
  intro hstab M' hM'
  let M : Subgroup G := M'.map e.symm.toMonoidHom
  let eM : ↥M ≃* ↥M' := (M'.equivMapOfInjective e.symm.toMonoidHom e.symm.injective).symm
  have hMmem : M ∈ MpSet p G := by
    -- `M'.map e.symm = M` is in `MpSet p G` iff `M' ∈ MpSet p G'` (transport along `e`)
    have hiff := MpSet_map_iff (p := p) (e := e.symm) M'
    -- hiff : M' ∈ MpSet p G' ↔ M'.map e.symm.toMonoidHom ∈ MpSet p G
    have hback : M'.map e.symm.toMonoidHom ∈ MpSet p G := hiff.1 hM'
    simpa [M] using hback
  have hlocM : pStableLocal p (G := ↥M) := hstab M hMmem
  exact (pStableLocal_congr (p := p) (e := eM)).1 hlocM

/-- `pStable` (Definition 2.3) is invariant under group isomorphism. -/
public theorem pStable_iso {p : ℕ} [Fact p.Prime] {G G' : Type*} [Group G] [Group G']
    (e : G ≃* G') : pStable p G ↔ pStable p G' := by
  constructor
  · exact pStable_iso_forward e
  · exact pStable_iso_forward e.symm

end CFSG.Glauberman

