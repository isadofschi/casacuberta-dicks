/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/External/Hall/lemma_14_4_3.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.lemma_14_4_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import Mathlib.Data.Nat.Factorization.Basic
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
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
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
# Hall Lemma 14.4.3

Source interface for Hall's transfer formula in terms of `d*`.
-/

namespace CFSG.BenderSuzuki
namespace External

open scoped BigOperators

universe u

/-- Hall Lemma 14.4.3: for `h ∈ H`, the transfer of `h` is the `[G:H]`-th power of `h` times a
finite product of diagonal-defect terms attached to the cycles of the coset
permutation.  The finite multiset below records that source double product
without turning it into a non-book data structure. -/
public theorem hall_lemma_14_4_3_transfer_diagonal_defect_formula
    {G A : Type u} [Group G] [Finite G]
    {H : Subgroup G} [H.FiniteIndex] [CommGroup A] (φ : H →* A) :
    ∃ defectTerms : (H → Multiset H),
      ∀ h : H,
        MonoidHom.transfer φ (h : G) =
            (φ h) ^ H.index *
              ((defectTerms h).map (fun y => hallDiagonalDefect (H := H) φ y)).prod ∧
          ∀ y : H, y ∈ defectTerms h →
            ∃ n : ℕ, (y : G) = (h : G) ^ n ∨ IsConj ((h : G) ^ n) ((y : G)⁻¹) := by
  classical
  let defectTerms : H → Multiset H := fun h =>
    let Ω := Quotient (MulAction.orbitRel (Subgroup.zpowers (h : G)) (G ⧸ H))
    letI : Fintype Ω := Fintype.ofFinite Ω
    let m : Ω → ℕ := fun q => Function.minimalPeriod ((h : G) • ·) q.out
    let cycleTerm : Ω → H := fun q =>
      ⟨q.out.out⁻¹ * (h : G) ^ m q * q.out.out,
        QuotientGroup.out_conj_pow_minimalPeriod_mem H (h : G) q.out⟩
    let hPower : Ω → H := fun q => ⟨(h : G) ^ m q, H.pow_mem h.property (m q)⟩
    ((Finset.univ : Finset Ω).val.map hPower) +
      ((Finset.univ : Finset Ω).val.map fun q => (cycleTerm q)⁻¹)
  refine ⟨defectTerms, ?_⟩
  intro h
  let Ω := Quotient (MulAction.orbitRel (Subgroup.zpowers (h : G)) (G ⧸ H))
  let : Fintype Ω := Fintype.ofFinite Ω
  let m : Ω → ℕ := fun q => Function.minimalPeriod ((h : G) • ·) q.out
  let cycleTerm : Ω → H := fun q =>
    ⟨q.out.out⁻¹ * (h : G) ^ m q * q.out.out,
      QuotientGroup.out_conj_pow_minimalPeriod_mem H (h : G) q.out⟩
  let hPower : Ω → H := fun q => ⟨(h : G) ^ m q, H.pow_mem h.property (m q)⟩
  let cycleInv : Ω → H := fun q => (cycleTerm q)⁻¹
  refine ⟨?_, ?_⟩
  · have hcycle_factor : ∀ q : Ω,
        φ (cycleTerm q) =
          φ (hPower q) * hallDiagonalDefect (H := H) φ (hPower q) *
            hallDiagonalDefect (H := H) φ (cycleInv q) := by
      intro q
      let t : Gˣ := ⟨q.out.out⁻¹, q.out.out, by simp, by simp⟩
      have hconj : IsConj ((hPower q : H) : G) ((cycleTerm q : H) : G) := by
        refine ⟨t, ?_⟩
        change (t : G) * ((hPower q : H) : G) = ((cycleTerm q : H) : G) * (t : G)
        simp [t, hPower, cycleTerm, mul_assoc]
      have hdiag_conj :
          hallDiagonalContribution (H := H) φ ((hPower q : H) : G) =
            hallDiagonalContribution (H := H) φ ((cycleTerm q : H) : G) :=
        (hall_lemma_14_4_2_diagonal_contribution_conjugacy (H := H) φ).1
          ((hPower q : H) : G) ((cycleTerm q : H) : G) hconj
      have hdiag_inv :
          hallDiagonalContribution (H := H) φ (((cycleTerm q : H) : G)⁻¹) =
            (hallDiagonalContribution (H := H) φ ((cycleTerm q : H) : G))⁻¹ :=
        (hall_lemma_14_4_2_diagonal_contribution_conjugacy (H := H) φ).2
          ((cycleTerm q : H) : G)
      have hcycleInv_coe : ((cycleInv q : H) : G) = (((cycleTerm q : H) : G)⁻¹) := rfl
      simp [hallDiagonalDefect, cycleInv, hcycleInv_coe, hdiag_inv, hdiag_conj,
        mul_left_comm, mul_comm]
    have hpower_prod :
        (∏ q : Ω, φ (hPower q)) = (φ h) ^ H.index := by
      rw [Subgroup.index_eq_sum_minimalPeriod H (h : G), ← Finset.prod_pow_eq_pow_sum]
      refine Finset.prod_congr rfl ?_
      intro q _
      calc
        φ (hPower q) = φ (h ^ m q) := by
          congr 1
        _ = φ h ^ m q := map_pow φ h (m q)
    have hdefect_prod :
        (((defectTerms h).map (fun y => hallDiagonalDefect (H := H) φ y)).prod) =
          (∏ q : Ω, hallDiagonalDefect (H := H) φ (hPower q)) *
            (∏ q : Ω, hallDiagonalDefect (H := H) φ (cycleInv q)) := by
      change ((((Finset.univ : Finset Ω).val.map hPower +
          (Finset.univ : Finset Ω).val.map cycleInv).map
          (fun y => hallDiagonalDefect (H := H) φ y)).prod) = _
      rw [Multiset.map_add, Multiset.prod_add]
      rw [Multiset.map_map, Multiset.map_map]
      simp only [Function.comp_apply, Finset.prod_map_val]
    have htransfer :
        MonoidHom.transfer φ (h : G) = ∏ q : Ω, φ (cycleTerm q) := by
      simpa [Ω, cycleTerm, m] using
        (MonoidHom.transfer_eq_prod_quotient_orbitRel_zpowers_quot
          (ϕ := φ) (H := H) (g := (h : G)))
    rw [htransfer]
    calc
      (∏ q : Ω, φ (cycleTerm q)) =
          ∏ q : Ω,
            (φ (hPower q) * hallDiagonalDefect (H := H) φ (hPower q) *
              hallDiagonalDefect (H := H) φ (cycleInv q)) := by
        refine Finset.prod_congr rfl ?_
        intro q _
        exact hcycle_factor q
      _ = (∏ q : Ω, φ (hPower q)) *
            ((∏ q : Ω, hallDiagonalDefect (H := H) φ (hPower q)) *
              (∏ q : Ω, hallDiagonalDefect (H := H) φ (cycleInv q))) := by
        rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib]
        ac_rfl
      _ = (φ h) ^ H.index *
            ((defectTerms h).map (fun y => hallDiagonalDefect (H := H) φ y)).prod := by
        rw [hpower_prod, hdefect_prod]
  · intro y hy
    change y ∈ ((Finset.univ : Finset Ω).val.map hPower) +
      ((Finset.univ : Finset Ω).val.map cycleInv) at hy
    rw [Multiset.mem_add] at hy
    rcases hy with hy | hy
    · rw [Multiset.mem_map] at hy
      rcases hy with ⟨q, _hq, rfl⟩
      exact ⟨m q, Or.inl rfl⟩
    · rw [Multiset.mem_map] at hy
      rcases hy with ⟨q, _hq, rfl⟩
      refine ⟨m q, Or.inr ?_⟩
      let t : Gˣ := ⟨q.out.out⁻¹, q.out.out, by simp, by simp⟩
      refine ⟨t, ?_⟩
      change (t : G) * (h : G) ^ m q = ((cycleInv q : H) : G)⁻¹ * (t : G)
      simp [t, cycleInv, cycleTerm, mul_assoc]
end External
end CFSG.BenderSuzuki
