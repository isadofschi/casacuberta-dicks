/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/External/Huppert/IV/theorem_3_3.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Abelianization.commutator_subset_ker` → `commutator_le_ker` (Mathlib rename).
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).

public import Mathlib.GroupTheory.Transfer
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.ComplementTransfer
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Quotient
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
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
# Huppert IV.3.3

Book-order entry file for the Grun transfer-kernel step currently used by the
Thompson fixed-point-free development.


The declarations below record the source theorem itself. The source proof uses
IV.1.7, the transfer cycle formula; Mathlib already provides the transfer
homomorphism and the corresponding orbit-product formula in
`Mathlib.GroupTheory.Transfer`, and the focal transfer interface in
`Mathlib.GroupTheory.Focal`.
-/

namespace CFSG.BenderSuzuki
namespace External

open PFchapter1section1 PFAppendixIII
open scoped Pointwise
set_option maxHeartbeats 0

universe u


/-- The subgroup `P ∩ G'`, regarded as a subgroup of the Sylow subgroup `P`. -/
public abbrev huppertIV33SylowDerivedSubgroup
    {Q : Type u} [Group Q] {q : ℕ} (S : Sylow q Q) :
    Subgroup (S : Subgroup Q) :=
  (commutator Q).comap (S : Subgroup Q).subtype

/-- Huppert IV.3.3, sentence 1.

Since `G/G'(q)` is a `q`-group, the image of a Sylow `q`-subgroup `P` in
that quotient is all of `G/G'(q)`, and hence
`G/G'(q) ≃ P/(P ∩ G'(q))`. -/
public theorem huppert_IV_3_3_quotient_equiv_sylow_mod_abelian_residual
    {Q : Type u} [Group Q] [Finite Q] {q : ℕ} [Fact q.Prime]
    (S : Sylow q Q) :
    letI : (hktAbelianPResidual q Q).Normal :=
      hktAbelianPResidual_normal (Q := Q) (q := q)
    Nonempty ((Q ⧸ hktAbelianPResidual q Q) ≃*
      ((S : Subgroup Q) ⧸ (hktAbelianPResidual q Q).subgroupOf (S : Subgroup Q))) := by
  classical
  let N : Subgroup Q := hktAbelianPResidual q Q
  have : N.Normal := hktAbelianPResidual_normal (Q := Q) (q := q)
  have hquot : IsPGroup q (Q ⧸ N) := by
    simpa [N] using hktAbelianPResidual_quotient_isPGroup (Q := Q) (q := q)
  have hmap_top : (S : Subgroup Q).map (QuotientGroup.mk' N) = ⊤ :=
    sylow_map_quotient_eq_top_of_quotient_isPGroup
      (G := Q) (p := q) S N hquot
  let eRange :
      ((S : Subgroup Q) ⧸ N.subgroupOf (S : Subgroup Q)) ≃*
        (S : Subgroup Q).map (QuotientGroup.mk' N) :=
    quotientSubgroupRangeEquiv (S : Subgroup Q) N
  let eTop :
      (S : Subgroup Q).map (QuotientGroup.mk' N) ≃* Q ⧸ N :=
    (MulEquiv.subgroupCongr hmap_top).trans
      (Subgroup.topEquiv : (⊤ : Subgroup (Q ⧸ N)) ≃* Q ⧸ N)
  exact ⟨(eRange.trans eTop).symm⟩

/-- Huppert IV.3.3, sentence 2.

The Sylow part of the abelian `q`-residual is the Sylow part of the ordinary
commutator subgroup: `P ∩ G'(q) = P ∩ G'`. -/
public theorem huppert_IV_3_3_sylow_inf_abelian_residual_eq_sylow_inf_commutator
    {Q : Type u} [Group Q] [Finite Q] {q : ℕ} [Fact q.Prime]
    (S : Sylow q Q) :
    (S : Subgroup Q) ⊓ hktAbelianPResidual q Q =
      (S : Subgroup Q) ⊓ commutator Q := by
  classical
  let H : Subgroup Q := S
  let V : Q →* H ⧸ H.feitThompsonFocalSubgroupOf := H.feitThompsonTransferFocal
  have htarget_p : IsPGroup q (H ⧸ H.feitThompsonFocalSubgroupOf) := by
    simpa [H] using S.isPGroup.to_quotient ((S : Subgroup Q).feitThompsonFocalSubgroupOf)
  have hquot_ker_p : IsPGroup q (Q ⧸ V.ker) := by
    let e : Q ⧸ V.ker ≃* V.range := QuotientGroup.quotientKerEquivRange V
    have hrange_p : IsPGroup q V.range := htarget_p.to_subgroup V.range
    exact hrange_p.of_equiv e.symm
  have hpResidual_le_ker : hktPResidual q Q ≤ V.ker :=
    hktPResidual_le (Q := Q) (q := q) V.ker inferInstance hquot_ker_p
  have hcomm_le_ker : commutator Q ≤ V.ker := by
    open scoped IsMulCommutative in
    exact Group.Abelianization.commutator_le_ker (f := V)
  have habResidual_le_ker : hktAbelianPResidual q Q ≤ V.ker :=
    hktAbelianPResidual_le (Q := Q) (q := q) (N := V.ker)
      hcomm_le_ker hpResidual_le_ker
  apply le_antisymm
  · intro x hx
    have hxker : x ∈ V.ker ⊓ H := ⟨habResidual_le_ker hx.2, hx.1⟩
    have hxfocal : x ∈ H.feitThompsonFocalSubgroup := by
      rw [← Subgroup.ker_feitThompsonTransferFocal_inf_eq_feitThompsonFocalSubgroup (P := S)]
      simpa [V, H] using hxker
    exact ⟨hx.1, H.feitThompsonFocalSubgroup_le_commutator hxfocal⟩
  · intro x hx
    refine ⟨hx.1, ?_⟩
    exact commutator_le_hktAbelianPResidual (Q := Q) (q := q) hx.2

/-- Huppert IV.3.3. -/
public theorem huppert_IV_3_3_sylow_abelian_residual
    {Q : Type u} [Group Q] [Finite Q] {q : ℕ} [Fact q.Prime]
    (S : Sylow q Q) :
    let K : Subgroup (S : Subgroup Q) :=
      huppertIV33SylowDerivedSubgroup (Q := Q) (q := q) S
    letI : (hktAbelianPResidual q Q).Normal :=
      hktAbelianPResidual_normal (Q := Q) (q := q)
    letI : K.Normal := inferInstance
    (S : Subgroup Q) ⊓ hktAbelianPResidual q Q =
        (S : Subgroup Q) ⊓ commutator Q ∧
      Nonempty ((Q ⧸ hktAbelianPResidual q Q) ≃*
        ((S : Subgroup Q) ⧸ K)) := by
  classical
  let N : Subgroup Q := hktAbelianPResidual q Q
  have hNnormal : N.Normal := by
    simpa [N] using hktAbelianPResidual_normal (Q := Q) (q := q)
  have : (N.subgroupOf (S : Subgroup Q)).Normal :=
    Subgroup.Normal.subgroupOf (H := N) (K := (S : Subgroup Q)) hNnormal
  let K : Subgroup (S : Subgroup Q) :=
    huppertIV33SylowDerivedSubgroup (Q := Q) (q := q) S
  have hSN : (S : Subgroup Q) ⊓ N = (S : Subgroup Q) ⊓ commutator Q := by
    simpa [N] using
      huppert_IV_3_3_sylow_inf_abelian_residual_eq_sylow_inf_commutator
        (Q := Q) (q := q) S
  have hsub : N.subgroupOf (S : Subgroup Q) = K := by
    ext x
    constructor
    · intro hxN
      have hxinf : (x : Q) ∈ (S : Subgroup Q) ⊓ N := ⟨x.2, hxN⟩
      have hxcomm : (x : Q) ∈ (S : Subgroup Q) ⊓ commutator Q := by
        simpa [hSN] using hxinf
      simpa [K, huppertIV33SylowDerivedSubgroup, Subgroup.mem_comap] using
        Subgroup.mem_subgroupOf.mpr hxcomm.2
    · intro hxK
      have hxcomm : (x : Q) ∈ (S : Subgroup Q) ⊓ commutator Q := by
        refine ⟨x.2, ?_⟩
        simpa [K, huppertIV33SylowDerivedSubgroup, Subgroup.mem_comap] using
          Subgroup.mem_subgroupOf.mp hxK
      have hxN : (x : Q) ∈ (S : Subgroup Q) ⊓ N := by
        simpa [hSN] using hxcomm
      exact hxN.2
  have hKnormal : K.Normal := by
    rw [← hsub]
    infer_instance
  have : K.Normal := hKnormal
  constructor
  · simpa [N] using hSN
  · rcases huppert_IV_3_3_quotient_equiv_sylow_mod_abelian_residual
        (Q := Q) (q := q) S with ⟨e⟩
    exact ⟨by
      simpa [N, K] using e.trans (QuotientGroup.quotientMulEquivOfEq hsub)⟩


end External
end CFSG.BenderSuzuki
