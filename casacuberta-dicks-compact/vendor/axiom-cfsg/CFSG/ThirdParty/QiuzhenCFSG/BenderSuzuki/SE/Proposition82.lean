/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Proposition82.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.ConjugateAction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Lemma81
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Lemma83
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Proposition 8.2: transport away from the base point

`Proposition82aAtBase` is the retained inductive source boundary from the
minimal-counterexample argument.  This module proves the conjugation step that
the source leaves implicit: its conclusion at the distinguished coset implies
the corresponding conclusion at every fixed coset.

Unlike the temporary Proposition 8.4 statement scaffold, the declarations in
this file are proved theorems.  They will feed the proof of Proposition 8.2(b)
and then the actual induction in Proposition 8.4.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1

universe u

/-- Conjugation of a subgroup transports its fixed points by the ambient group
action. -/
public noncomputable def theorem4bFixedPoints_rightConjugateEquiv
    {X : Type u} [Group X] (M Y : Subgroup X) (g : X) :
    theorem4bFixedPoints M (rightConjugate Y g) ≃
      theorem4bFixedPoints M Y where
  toFun omega := by
    refine ⟨g • (omega : conjugateCosetSpace M), ?_⟩
    intro y hyY
    have hyConj : rightConjugateElem y g ∈ rightConjugate Y g :=
      rightConjugateElem_mem_rightConjugate hyY
    calc
      y • (g • (omega : conjugateCosetSpace M)) =
          g • (rightConjugateElem y g •
            (omega : conjugateCosetSpace M)) := by
        simp [rightConjugateElem, smul_smul, mul_assoc]
      _ = g • (omega : conjugateCosetSpace M) := by
        rw [omega.property _ hyConj]
  invFun omega := by
    refine ⟨g⁻¹ • (omega : conjugateCosetSpace M), ?_⟩
    intro x hx
    rcases hx with ⟨y, hyY, rfl⟩
    change (g⁻¹ * y * (g⁻¹)⁻¹) •
        (g⁻¹ • (omega : conjugateCosetSpace M)) =
      g⁻¹ • (omega : conjugateCosetSpace M)
    calc
      (g⁻¹ * y * (g⁻¹)⁻¹) •
          (g⁻¹ • (omega : conjugateCosetSpace M)) =
        g⁻¹ • (y • (omega : conjugateCosetSpace M)) := by
          simp [smul_smul, mul_assoc]
      _ = g⁻¹ • (omega : conjugateCosetSpace M) := by
        rw [omega.property _ hyY]
  left_inv omega := by
    apply Subtype.ext
    simp [smul_smul]
  right_inv omega := by
    apply Subtype.ext
    simp [smul_smul]

/-- Proposition 8.2(a) at an arbitrary fixed point, proved by moving that
point to the base coset, applying `Proposition82aAtBase`, and conjugating the
result back. -/
public theorem Proposition82aAtBase.exists_involution_centralizing_at_fixedPoint
    {X : Type u} [Group X] [Finite X] {M Y : Subgroup X}
    (h82a : Proposition82aAtBase M)
    {omega : conjugateCosetSpace M}
    (homega : omega ∈
      fixedPointsOfSubgroup X (conjugateCosetSpace M) Y)
    (hfixed : 3 ≤ Nat.card (theorem4bFixedPoints M Y)) :
    ∃ u : X,
      u ∈ MulAction.stabilizer X omega ∧
        IsInvolution u ∧ Y ≤ Subgroup.centralizer ({u} : Set X) := by
  rcases QuotientGroup.mk_surjective omega with ⟨g, rfl⟩
  let Yg : Subgroup X := rightConjugate Y g
  have hYStab : Y ≤ MulAction.stabilizer X
      (QuotientGroup.mk g : conjugateCosetSpace M) := by
    intro y hyY
    exact MulAction.mem_stabilizer_iff.mpr (homega y hyY)
  have hYStab' : Y ≤ rightConjugate M g⁻¹ := by
    simpa [conjugateCoset_stabilizer] using hYStab
  have hYgM : Yg ≤ M := by
    intro x hx
    dsimp [Yg] at hx
    rcases hx with ⟨y, hyY, rfl⟩
    simpa [rightConjugateElem] using
      (rightConjugateElem_mem_of_mem_rightConjugate (hYStab' hyY))
  have hcardEq :
      Nat.card (theorem4bFixedPoints M Yg) =
        Nat.card (theorem4bFixedPoints M Y) :=
    Nat.card_congr (theorem4bFixedPoints_rightConjugateEquiv M Y g)
  have hfixedYg : 3 ≤ Nat.card (theorem4bFixedPoints M Yg) := by
    rw [hcardEq]
    exact hfixed
  obtain ⟨u, huM, hu, hcentral⟩ :=
    h82a.exists_involution_centralizing hYgM hfixedYg
  let ug : X := rightConjugateElem u g⁻¹
  refine ⟨ug, ?_, isInvolution_rightConjugateElem hu, ?_⟩
  · rw [conjugateCoset_stabilizer]
    exact rightConjugateElem_mem_rightConjugate huM
  · intro y hyY
    have hyConj : rightConjugateElem y g ∈ Yg :=
      rightConjugateElem_mem_rightConjugate hyY
    have hcomm : rightConjugateElem y g * u =
        u * rightConjugateElem y g :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hcentral hyConj)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hcomm' := congrArg (fun z : X => g * z * g⁻¹) hcomm
    simpa [ug, rightConjugateElem, mul_assoc] using hcomm'

/-- The transported base-point theorem supplies the source-facing conclusion
of Proposition 8.2(a) for any fixed subgroup `Y`. -/
public theorem Proposition82aAtBase.proposition82aConclusion
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (h82a : Proposition82aAtBase M) (Y : Subgroup X) :
    Proposition82aConclusion M Y := by
  intro omega homega hfixed
  exact h82a.exists_involution_centralizing_at_fixedPoint homega hfixed

private theorem proposition82_isInvolution_subtype_of_mem
    {X : Type u} [Group X] {H : Subgroup X} {x : X}
    (hxH : x ∈ H) (hx : IsInvolution x) :
    IsInvolution (⟨x, hxH⟩ : H) := by
  constructor
  · intro h
    exact hx.ne_one (congrArg Subtype.val h)
  · apply Subtype.ext
    exact hx.sq_eq_one

/-- An ambient involution in `H` lies in the embedded involution core of
`H`. -/
private theorem involution_mem_involutionCoreIn
    {X : Type u} [Group X] {H : Subgroup X} {x : X}
    (hxH : x ∈ H) (hx : IsInvolution x) :
    x ∈ involutionCoreIn H := by
  let xh : H := ⟨x, hxH⟩
  have hxh : IsInvolution xh :=
    proposition82_isInvolution_subtype_of_mem hxH hx
  have hxhCore : xh ∈ involutionCore H := by
    rw [involutionCore_eq_closure]
    exact Subgroup.subset_closure hxh
  exact ⟨xh, hxhCore, rfl⟩

namespace IsStronglyEmbedded

/-- Proposition 8.2(b), derived from its pointwise part (a) and Lemma 8.1. -/
public theorem proposition_8_2_b
    {X : Type u} [Group X] [Finite X] {M Y : Subgroup X}
    (hM : IsStronglyEmbedded M)
    (h82a : Proposition82aConclusion M Y) :
    Proposition82bConclusion M Y := by
  intro F hcore _hFnorm hfixed
  have hstabilizerInvolution : ∀ (omega : conjugateCosetSpace M),
      omega ∈ fixedPointsOfSubgroup X (conjugateCosetSpace M) Y →
        HasStabilizerInvolution F omega := by
    intro omega homega
    obtain ⟨u, huStab, hu, hYu⟩ := h82a omega homega hfixed
    have huCentralizer : u ∈ Subgroup.centralizer (Y : Set X) := by
      rw [Subgroup.mem_centralizer_iff]
      intro y hyY
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hYu hyY)
    refine ⟨u, hcore (involution_mem_involutionCoreIn huCentralizer hu),
      hu, ?_⟩
    exact MulAction.mem_stabilizer_iff.mp huStab
  constructor
  · intro delta zeta hdelta hzeta
    by_cases hdz : delta = zeta
    · refine ⟨1, ?_⟩
      simp [hdz]
    · obtain ⟨hswap, _⟩ :=
        hM.lemma_8_1 hdz (hstabilizerInvolution delta hdelta)
          (hstabilizerInvolution zeta hzeta)
      exact ⟨hswap.choose, hswap.choose_spec.2.1⟩
  · intro omega homega
    let p : theorem4bFixedPoints M Y := ⟨omega, homega⟩
    have hnontrivial : Nontrivial (theorem4bFixedPoints M Y) :=
      Finite.one_lt_card_iff_nontrivial.mp (by omega)
    let : Nontrivial (theorem4bFixedPoints M Y) := hnontrivial
    obtain ⟨q, hqp⟩ := exists_ne p
    have hqomega : (q : conjugateCosetSpace M) ≠ omega := by
      intro h
      apply hqp
      apply Subtype.ext
      exact h
    exact (hM.lemma_8_1 hqomega.symm
      (hstabilizerInvolution omega homega)
      (hstabilizerInvolution q q.property)).2

end IsStronglyEmbedded

end CFSG.BenderSuzuki
