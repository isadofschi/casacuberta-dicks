/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/PFchapter1section1/proposition_2_b.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_1_c
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_2_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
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

namespace CFSG.BenderSuzuki
namespace PFchapter1section1

open PFAppendixIII

/-!
# Peterfalvi, Part II, Chapter I, Section 1, Proposition 2(b)
-/

private theorem exists_involution_mem_H
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) :
    ∃ s : G, s ∈ H ∧ IsInvolution s := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have htwo_dvd_Q : 2 ∣ Nat.card Q := hA1.Q_even.two_dvd
  obtain ⟨sQ, hsQ_order⟩ :=
    exists_prime_orderOf_dvd_card' (G := Q) 2 htwo_dvd_Q
  let s : G := sQ
  have hs_order : orderOf s = 2 := by
    change orderOf (sQ : G) = 2
    rw [Subgroup.orderOf_coe, hsQ_order]
  have hs_pow_ne :=
    (orderOf_eq_prime_iff (x := s) (p := 2)).mp hs_order
  exact ⟨s, hA1.Q_le_H sQ.property, ⟨hs_pow_ne.2, hs_pow_ne.1⟩⟩

private theorem exists_rightConjugateElem_base_eq_involution
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t s₀ : G)
    (hA1 : HypothesisA1 G Ω H D Q t)
    (hs₀H : s₀ ∈ H) (hs₀ : IsInvolution s₀) :
    ∀ x : G, IsInvolution x → ∃ g : G, rightConjugateElem s₀ g = x := by
  classical
  intro x hx
  by_cases hxH : x ∈ H
  · have hs₀_ne_t : s₀ ≠ t := by
      intro h
      exact hA1.t_not_mem_H (h ▸ hs₀H)
    have hodd_s₀t : Odd (orderOf (s₀ * t)) :=
      proposition_2_a H D Q t hA1 s₀ t hs₀H hs₀ hA1.involution_t hA1.t_not_mem_H
    obtain ⟨a, _ha, ha⟩ :=
      exists_involution_conjugator_of_odd_product
        hs₀ hA1.involution_t hs₀_ne_t hodd_s₀t
    have hx_ne_t : x ≠ t := by
      intro h
      exact hA1.t_not_mem_H (h ▸ hxH)
    have hodd_xt : Odd (orderOf (x * t)) :=
      proposition_2_a H D Q t hA1 x t hxH hx hA1.involution_t hA1.t_not_mem_H
    obtain ⟨b, _hb, hb⟩ :=
      exists_involution_conjugator_of_odd_product
        hx hA1.involution_t hx_ne_t hodd_xt
    refine ⟨a * b⁻¹, ?_⟩
    calc
      rightConjugateElem s₀ (a * b⁻¹) =
          rightConjugateElem (rightConjugateElem s₀ a) b⁻¹ := by
        rw [rightConjugateElem_comp]
      _ = rightConjugateElem t b⁻¹ := by rw [ha]
      _ = rightConjugateElem (rightConjugateElem x b) b⁻¹ := by rw [hb]
      _ = rightConjugateElem x (b * b⁻¹) := by rw [rightConjugateElem_comp]
      _ = x := by simp [rightConjugateElem]
  · have hs₀_ne_x : s₀ ≠ x := by
      intro h
      exact hxH (h ▸ hs₀H)
    have hodd_s₀x : Odd (orderOf (s₀ * x)) :=
      proposition_2_a H D Q t hA1 s₀ x hs₀H hs₀ hx hxH
    obtain ⟨g, _hg, hg⟩ :=
      exists_involution_conjugator_of_odd_product hs₀ hx hs₀_ne_x hodd_s₀x
    exact ⟨g, hg⟩

public theorem proposition_2_b
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) :
    ∀ x y : G, IsInvolution x → IsInvolution y →
      ∃ g : G, y = rightConjugateElem x g := by
  classical
  obtain ⟨s₀, hs₀H, hs₀⟩ := exists_involution_mem_H H D Q t hA1
  have hbase :=
    exists_rightConjugateElem_base_eq_involution H D Q t s₀ hA1 hs₀H hs₀
  intro x y hx hy
  obtain ⟨a, ha⟩ := hbase x hx
  obtain ⟨b, hb⟩ := hbase y hy
  refine ⟨a⁻¹ * b, ?_⟩
  calc
    y = rightConjugateElem s₀ b := hb.symm
    _ = rightConjugateElem s₀ (a * (a⁻¹ * b)) := by simp
    _ = rightConjugateElem (rightConjugateElem s₀ a) (a⁻¹ * b) := by
      rw [rightConjugateElem_comp]
    _ = rightConjugateElem x (a⁻¹ * b) := by rw [ha]

end PFchapter1section1
end CFSG.BenderSuzuki
