/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PCore/PLengthOne.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.PLengthLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.lemma_1_21
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
open Subgroup

section PLengthOne

variable {G : Type*} [Group G] [Finite G]

omit [Finite G] in
/-- If `p` is coprime to `|G|`, then `G` has p-length 1. -/
public theorem CFSG.hasPLengthOne_of_coprime_card {p : ℕ} [Fact p.Prime]
    (hcop : Nat.Coprime p (Nat.card G)) :
    HasPLengthOne (p := p) G := by
  have hquot_dvd : Nat.card (G ⧸ Op_p'p p G) ∣ Nat.card G := by
    simpa [Subgroup.index_eq_card] using (Subgroup.index_dvd_card (H := Op_p'p p G))
  have hcopQ : Nat.Coprime p (Nat.card (G ⧸ Op_p'p p G)) :=
    Nat.Coprime.of_dvd_right hquot_dvd hcop
  have htop_le_core :
      (⊤ : Subgroup (G ⧸ Op_p'p p G)) ≤ pPrimeCore p (G ⧸ Op_p'p p G) := by
    exact le_sSup ⟨(inferInstance : (⊤ : Subgroup (G ⧸ Op_p'p p G)).Normal), by simpa using hcopQ⟩
  have hcore_top : pPrimeCore p (G ⧸ Op_p'p p G) = ⊤ := top_unique htop_le_core
  simp [HasPLengthOne, Op_p'pp', hcore_top]

/-- `p`-length 1 is invariant under group isomorphism. -/
public theorem CFSG.hasPLengthOne_of_equiv {G G' : Type*} [Group G] [Finite G] [Group G'] [Finite G']
    {p : ℕ} [Fact p.Prime] (e : G ≃* G') :
    HasPLengthOne (p := p) G → HasPLengthOne (p := p) G' := by
  intro hplen
  have hcomp :
      HasNormalPComplement p (↥(pElementsSubgroup p G)) :=
    (hasPLengthOne_iff_hasNormalPComplement_pElements (G := G) (p := p)).1 hplen
  let eP :
      ↥(pElementsSubgroup p G) ≃* ↥((pElementsSubgroup p G).map e.toMonoidHom) :=
    Subgroup.equivMapOfInjective (f := e.toMonoidHom) (pElementsSubgroup p G) e.injective
  have hcompMap :
      HasNormalPComplement p (↥((pElementsSubgroup p G).map e.toMonoidHom)) :=
    hasNormalPComplement_of_equiv (G := ↥(pElementsSubgroup p G)) (p := p) eP hcomp
  let P' : Subgroup G' := (pElementsSubgroup p G).map e.toMonoidHom
  have hmap_eq : P' = pElementsSubgroup p G' :=
    pElementsSubgroup_map_equiv (G := G) (G' := G') (p := p) e
  have hcompMap' : HasNormalPComplement p (↥P') := hcompMap
  have hcomp' : HasNormalPComplement p (↥(pElementsSubgroup p G')) := by
    rw [← hmap_eq]
    exact hcompMap'
  exact (hasPLengthOne_iff_hasNormalPComplement_pElements (G := G') (p := p)).2 hcomp'

/-- `p`-length 1 transfers through the `commutator_subgroupOf_map` relation. -/
public theorem CFSG.hasPLengthOne_commutator_subgroupOf_map {p : ℕ} [Fact p.Prime]
    (S H R : Subgroup G) (hH_le : H ≤ S) (hR_le : R ≤ S) :
    HasPLengthOne p ↥⁅H.subgroupOf S, R.subgroupOf S⁆ →
      HasPLengthOne p ↥⁅H, R⁆ := by
  intro hsub
  let ecomm :
      ↥⁅H.subgroupOf S, R.subgroupOf S⁆ ≃*
        ↥((⁅H.subgroupOf S, R.subgroupOf S⁆).map S.subtype) :=
    Subgroup.equivMapOfInjective (f := S.subtype) (⁅H.subgroupOf S, R.subgroupOf S⁆)
      S.subtype_injective
  have hmap :
      HasPLengthOne p ↥((⁅H.subgroupOf S, R.subgroupOf S⁆).map S.subtype) :=
    hasPLengthOne_of_equiv (p := p) ecomm hsub
  have hEq :
      (⁅H.subgroupOf S, R.subgroupOf S⁆).map S.subtype = ⁅H, R⁆ :=
    commutator_subgroupOf_map_eq S R H hR_le hH_le
  rw [hEq] at hmap
  exact hmap

end PLengthOne
