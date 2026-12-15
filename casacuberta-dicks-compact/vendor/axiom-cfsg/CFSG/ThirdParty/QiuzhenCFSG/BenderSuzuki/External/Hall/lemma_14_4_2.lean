/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/External/Hall/lemma_14_4_2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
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
# Hall Lemma 14.4.2

Source interface for Hall's diagonal contribution identities in §14.4.
-/

namespace CFSG.BenderSuzuki
namespace External

open scoped BigOperators

universe u

private theorem hallDiagonalContribution_eq_of_isConj
    {G A : Type u} [Group G] [Finite G]
    {H : Subgroup G} [H.FiniteIndex] [CommGroup A] (φ : H →* A)
    {u v : G} (huv : IsConj u v) :
    hallDiagonalContribution (H := H) φ u = hallDiagonalContribution (H := H) φ v := by
  classical
  rcases huv with ⟨t, ht⟩
  have hv : v = (t : G) * u * (t : G)⁻¹ := by
    have h := congrArg (fun x : G => x * (t : G)⁻¹) ht.eq
    simpa [mul_assoc] using h.symm
  subst v
  let : Fintype (G ⧸ H) := Fintype.ofFinite (G ⧸ H)
  unfold hallDiagonalContribution
  let e : {q : G ⧸ H // Function.minimalPeriod (u • ·) q = 1} ≃
      {q : G ⧸ H // Function.minimalPeriod (((t : G) * u * (t : G)⁻¹) • ·) q = 1} := {
    toFun := fun q => ⟨(t : G) • q.1, by
      rw [Function.minimalPeriod_eq_one_iff_isFixedPt]
      have hqfix : u • q.1 = q.1 := Function.minimalPeriod_eq_one_iff_isFixedPt.mp q.2
      change ((t : G) * u * (t : G)⁻¹) • ((t : G) • q.1) = (t : G) • q.1
      simpa [smul_smul, mul_assoc] using congrArg (fun x : G ⧸ H => (t : G) • x) hqfix⟩
    invFun := fun q => ⟨(t : G)⁻¹ • q.1, by
      rw [Function.minimalPeriod_eq_one_iff_isFixedPt]
      have hqfix : ((t : G) * u * (t : G)⁻¹) • q.1 = q.1 :=
        Function.minimalPeriod_eq_one_iff_isFixedPt.mp q.2
      change u • ((t : G)⁻¹ • q.1) = (t : G)⁻¹ • q.1
      have h := congrArg (fun x : G ⧸ H => (t : G)⁻¹ • x) hqfix
      simpa [smul_smul, mul_assoc] using h⟩
    left_inv := by
      intro q
      apply Subtype.ext
      simp [smul_smul]
    right_inv := by
      intro q
      apply Subtype.ext
      simp [smul_smul] }
  refine Fintype.prod_equiv e (fun q =>
      φ ⟨q.1.out⁻¹ * u * q.1.out, by
        have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H) u q.1
        simpa [q.2] using hmem⟩)
    (fun q =>
      φ ⟨q.1.out⁻¹ * ((t : G) * u * (t : G)⁻¹) * q.1.out, by
        have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H)
          ((t : G) * u * (t : G)⁻¹) q.1
        simpa [q.2] using hmem⟩) ?_
  intro q
  let a : G := q.1.out
  let b : G := Quotient.out ((t : G) • q.1)
  change φ ⟨a⁻¹ * u * a, by
        have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H) u q.1
        simpa [a, q.2] using hmem⟩ =
      φ ⟨b⁻¹ * ((t : G) * u * (t : G)⁻¹) * b, by
        have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H)
          ((t : G) * u * (t : G)⁻¹) ((t : G) • q.1)
        have hq2 : Function.minimalPeriod (((t : G) * u * (t : G)⁻¹) • ·) ((t : G) • q.1) = 1 := (e q).2
        simpa [b, hq2] using hmem⟩
  have hbcoset : b⁻¹ * ((t : G) * a) ∈ H := by
    have hqout : (q.1.out : G ⧸ H) = q.1 := Quotient.out_eq q.1
    have hbout : (b : G ⧸ H) = (t : G) • q.1 := Quotient.out_eq ((t : G) • q.1)
    have hbeq : (b : G ⧸ H) = ((t : G) * a : G) := by
      calc
        (b : G ⧸ H) = (t : G) • q.1 := hbout
        _ = (t : G) • (a : G ⧸ H) := by rw [hqout]
        _ = ((t : G) * a : G) := by simp [MulAction.Quotient.smul_mk]
    exact QuotientGroup.eq.mp hbeq
  let h : H := ⟨b⁻¹ * ((t : G) * a), hbcoset⟩
  have hleft_mem : a⁻¹ * u * a ∈ H := by
    have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H) u q.1
    simpa [a, q.2] using hmem
  have hb_eq : b = (t : G) * a * (h : G)⁻¹ := by
    have hh : (h : G) = b⁻¹ * ((t : G) * a) := rfl
    calc
      b = (t : G) * a * ((b⁻¹ * ((t : G) * a))⁻¹) := by group
      _ = (t : G) * a * (h : G)⁻¹ := by rw [hh]
  have hfactor :
      b⁻¹ * ((t : G) * u * (t : G)⁻¹) * b =
        (h : G) * (a⁻¹ * u * a) * (h : G)⁻¹ := by
    rw [hb_eq]
    simp [h, mul_assoc]
  rw [show (⟨b⁻¹ * ((t : G) * u * (t : G)⁻¹) * b, by
        have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H)
          ((t : G) * u * (t : G)⁻¹) ((t : G) • q.1)
        have hq2 : Function.minimalPeriod (((t : G) * u * (t : G)⁻¹) • ·) ((t : G) • q.1) = 1 := (e q).2
        simpa [b, hq2] using hmem⟩ : H) =
      ⟨(h : G) * (a⁻¹ * u * a) * (h : G)⁻¹, by
        have hmem : b⁻¹ * ((t : G) * u * (t : G)⁻¹) * b ∈ H := by
          have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H)
            ((t : G) * u * (t : G)⁻¹) ((t : G) • q.1)
          have hq2 : Function.minimalPeriod (((t : G) * u * (t : G)⁻¹) • ·) ((t : G) • q.1) = 1 := (e q).2
          simpa [b, hq2] using hmem
        simpa [hfactor.symm] using hmem⟩ by
        apply Subtype.ext
        exact hfactor]
  change φ ⟨a⁻¹ * u * a, hleft_mem⟩ = φ (h * ⟨a⁻¹ * u * a, hleft_mem⟩ * h⁻¹)
  simp

private theorem hallDiagonalContribution_inv
    {G A : Type u} [Group G] [Finite G]
    {H : Subgroup G} [H.FiniteIndex] [CommGroup A] (φ : H →* A) (u : G) :
    hallDiagonalContribution (H := H) φ u⁻¹ =
      (hallDiagonalContribution (H := H) φ u)⁻¹ := by
  classical
  let : Fintype (G ⧸ H) := Fintype.ofFinite (G ⧸ H)
  unfold hallDiagonalContribution
  let e : {q : G ⧸ H // Function.minimalPeriod (u⁻¹ • ·) q = 1} ≃
      {q : G ⧸ H // Function.minimalPeriod (u • ·) q = 1} :=
    Equiv.subtypeEquivRight (fun q => by
      rw [Function.minimalPeriod_eq_one_iff_isFixedPt,
        Function.minimalPeriod_eq_one_iff_isFixedPt]
      constructor
      · intro h
        change u⁻¹ • q = q at h
        change u • q = q
        have := congrArg (fun x : G ⧸ H => u • x) h
        simpa [smul_smul] using this.symm
      · intro h
        change u • q = q at h
        change u⁻¹ • q = q
        have := congrArg (fun x : G ⧸ H => u⁻¹ • x) h
        simpa [smul_smul] using this.symm)
  let term : {q : G ⧸ H // Function.minimalPeriod (u • ·) q = 1} → A := fun q =>
    φ ⟨q.1.out⁻¹ * u * q.1.out, by
      have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H) u q.1
      simpa [q.2] using hmem⟩
  calc
    (∏ q : {q : G ⧸ H // Function.minimalPeriod (u⁻¹ • ·) q = 1},
      φ ⟨q.1.out⁻¹ * u⁻¹ * q.1.out, by
        have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H) u⁻¹ q.1
        simpa [q.2] using hmem⟩) =
        ∏ q : {q : G ⧸ H // Function.minimalPeriod (u • ·) q = 1}, (term q)⁻¹ := by
      refine Fintype.prod_equiv e (fun q =>
        φ ⟨q.1.out⁻¹ * u⁻¹ * q.1.out, by
          have hmem := QuotientGroup.out_conj_pow_minimalPeriod_mem (H := H) u⁻¹ q.1
          simpa [q.2] using hmem⟩)
        (fun q => (term q)⁻¹) ?_
      intro q
      simp only [e, term, Equiv.subtypeEquivRight_apply]
      rw [← map_inv]
      congr
      simp [mul_assoc]
    _ = (∏ q : {q : G ⧸ H // Function.minimalPeriod (u • ·) q = 1}, term q)⁻¹ := by
      exact Finset.prod_inv_distrib (s := Finset.univ) term

/-- Hall Lemma 14.4.2: the diagonal contribution is invariant under conjugacy,
and inversion in the group inverts the diagonal contribution. -/
public theorem hall_lemma_14_4_2_diagonal_contribution_conjugacy
    {G A : Type u} [Group G] [Finite G]
    {H : Subgroup G} [H.FiniteIndex] [CommGroup A] (φ : H →* A) :
    (∀ u v : G, IsConj u v →
        hallDiagonalContribution (H := H) φ u =
          hallDiagonalContribution (H := H) φ v) ∧
      ∀ u : G,
        hallDiagonalContribution (H := H) φ u⁻¹ =
          (hallDiagonalContribution (H := H) φ u)⁻¹ := by
  constructor
  · intro u v huv
    exact hallDiagonalContribution_eq_of_isConj φ huv
  · intro u
    exact hallDiagonalContribution_inv φ u

end External
end CFSG.BenderSuzuki
