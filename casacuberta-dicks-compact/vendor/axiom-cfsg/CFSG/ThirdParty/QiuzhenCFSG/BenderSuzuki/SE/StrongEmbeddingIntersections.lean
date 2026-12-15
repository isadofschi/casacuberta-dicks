/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/StrongEmbeddingIntersections.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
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

/-!
# Intersections of distinct conjugates of a strongly embedded subgroup

Distinct right conjugates of a strongly embedded subgroup have
involution-free intersection.  Cauchy's theorem then shows that each such
intersection has odd order.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1

universe u

/-- If `t` is an involution, then it leaves `M ⊓ M^t` invariant under right
conjugation.  This elementary fact does not require finiteness or strong
embedding. -/
public theorem inf_rightConjugate_invariant_of_isInvolution
    {X : Type u} [Group X] (M : Subgroup X) {t : X}
    (ht : IsInvolution t) :
    rightConjugate (M ⊓ rightConjugate M t) t =
      M ⊓ rightConjugate M t := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  have hDclosed {d : X} (hd : d ∈ D) :
      rightConjugateElem d t ∈ D := by
    refine ⟨?_, ?_⟩
    · apply rightConjugateElem_mem_of_mem_rightConjugate (g := t)
      simpa [ht.inv_eq_self] using hd.2
    · exact rightConjugateElem_mem_rightConjugate hd.1
  change rightConjugate D t = D
  apply le_antisymm
  · intro x hx
    rw [rightConjugate, Subgroup.conjBy, Subgroup.mem_map] at hx
    rcases hx with ⟨d, hd, rfl⟩
    simpa [rightConjugateElem, ht.inv_eq_self] using hDclosed hd
  · intro x hx
    have hxt : rightConjugateElem x t ∈ D := hDclosed hx
    have hmem := rightConjugateElem_mem_rightConjugate (g := t) hxt
    simpa [rightConjugateElem_rightConjugateElem ht.inv_eq_self] using hmem

/-- An involution `t` normalizes the intersection `M ⊓ M^t`. -/
public theorem inf_rightConjugate_mem_normalizer_of_isInvolution
    {X : Type u} [Group X] (M : Subgroup X) {t : X}
    (ht : IsInvolution t) :
    t ∈ Subgroup.normalizer
      ((M ⊓ rightConjugate M t : Subgroup X) : Set X) := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  have hfix : rightConjugate D t = D :=
    inf_rightConjugate_invariant_of_isInvolution M ht
  have hforward {d : X} (hd : d ∈ D) :
      rightConjugateElem d t ∈ D := by
    have hmem := rightConjugateElem_mem_rightConjugate (g := t) hd
    simpa [hfix] using hmem
  change t ∈ Subgroup.normalizer (D : Set X)
  rw [Subgroup.mem_normalizer_iff'']
  intro d
  change d ∈ D ↔ rightConjugateElem d t ∈ D
  constructor
  · exact hforward
  · intro hdt
    have hback := hforward hdt
    simpa [rightConjugateElem_rightConjugateElem ht.inv_eq_self] using hback

namespace IsStronglyEmbedded

/-- The intersection of a strongly embedded subgroup with a distinct right
conjugate contains no involution. -/
public theorem inf_rightConjugate_involutionFree
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (hM : IsStronglyEmbedded M) {g : X} (hgM : g ∉ M) :
    ∀ {x : X}, x ∈ (M ⊓ rightConjugate M g : Subgroup X) →
      ¬ IsInvolution x := by
  intro x hx hxI
  exact hgM (hM.mem_of_involution_mem_rightConjugate hx.1 hx.2 hxI)

/-- The intersection of a strongly embedded subgroup with a distinct right
conjugate has odd order. -/
public theorem inf_rightConjugate_card_odd
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (hM : IsStronglyEmbedded M) {g : X} (hgM : g ∉ M) :
    Odd (Nat.card (M ⊓ rightConjugate M g : Subgroup X)) := by
  apply Nat.not_even_iff_odd.mp
  intro hEven
  obtain ⟨x, hxOrder⟩ :=
    exists_prime_orderOf_dvd_card'
      (G := (M ⊓ rightConjugate M g : Subgroup X)) 2
      (even_iff_two_dvd.mp hEven)
  have hxOrderX : orderOf (x : X) = 2 :=
    (Subgroup.orderOf_coe x).trans hxOrder
  have hxOrderData := orderOf_eq_prime_iff.mp hxOrderX
  have hxI : IsInvolution (x : X) :=
    ⟨hxOrderData.2, hxOrderData.1⟩
  exact hM.inf_rightConjugate_involutionFree hgM x.property hxI

/-- A strongly embedded subgroup omits an involution of the ambient group. -/
public theorem exists_involution_not_mem
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (hM : IsStronglyEmbedded M) :
    ∃ t : X, IsInvolution t ∧ t ∉ M := by
  obtain ⟨z, hzM, hz⟩ := hM.exists_involution
  have hMlt : M < ⊤ := lt_top_iff_ne_top.mpr hM.ne_top
  obtain ⟨g, _, hgM⟩ := _root_.IsConcreteLE.exists_of_lt hMlt
  refine ⟨rightConjugateElem z g, isInvolution_rightConjugateElem hz, ?_⟩
  intro hzgM
  apply hgM
  exact hM.mem_of_involution_mem_rightConjugate hzgM
    (rightConjugateElem_mem_rightConjugate hzM)
    (isInvolution_rightConjugateElem hz)

end IsStronglyEmbedded
end CFSG.BenderSuzuki
