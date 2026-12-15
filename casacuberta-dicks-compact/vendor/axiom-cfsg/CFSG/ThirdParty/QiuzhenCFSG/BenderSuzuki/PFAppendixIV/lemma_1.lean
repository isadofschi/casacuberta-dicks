/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/PFAppendixIV/lemma_1.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.theorem_7_14
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.theorem_7_15
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_7
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic

namespace CFSG
end CFSG
open CFSG

/-!
# Peterfalvi Appendix IV, Lemma 1

This is the two-part statement on the authoritative PFpart2 PNG (printed
page 144). Part (a) is Isaacs Theorem 7.14; part (b) is Isaacs Corollary 7.15.
-/

noncomputable section

attribute [local instance] Fintype.ofFinite

namespace CFSG.BenderSuzuki
namespace PFAppendixIV

open Section1 Section5
open BenderSuzuki.External.Isaacs.VII

universe u

set_option maxHeartbeats 800000 in
/-- Peterfalvi Appendix IV, Lemma 1(a). -/
public theorem lemma_1_a
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G)
    (S₀ : Finset (ClassFunction H))
    (psi chi₀ : ClassFunction H)
    (hchi₀ : chi₀ ∈ S₀)
    (hpsi_not_mem : psi ∉ S₀)
    (tau : ClassFunction H →ₗ[ℂ] ClassFunction G)
    (hirreducible₀ :
      ∀ chi : S₀, IsIrreducibleCharacterOnGroup (chi : ClassFunction H))
    (hpsi_irreducible : IsIrreducibleCharacterOnGroup psi)
    (hisometry :
      isCFLinearIsometryOnSpanOn (S₀.cons psi hpsi_not_mem) puncturedSet tau)
    (htarget :
      ∀ phi : ClassFunction H,
        integerSpanOn (S₀.cons psi hpsi_not_mem) puncturedSet phi →
          Theory.Character.IsVirtualCharacter (tau phi) ∧
            supportedOn (tau phi) puncturedSet)
    (hcoherent : IsCoherentTriple puncturedSet S₀ tau)
    (hdiv :
      ∃ d : ℕ, degree psi = (d : ℂ) * degree chi₀)
    (hgrowth :
      2 * (degree psi).re * (degree chi₀).re <
        ∑ chi : S₀, (degree (chi : ClassFunction H)).re ^ 2) :
    IsCoherentTriple puncturedSet (S₀.cons psi hpsi_not_mem) tau := by
  classical
  let : Fintype H := Fintype.ofFinite H
  have hcons : S₀.cons psi hpsi_not_mem = insert psi S₀ :=
    Finset.cons_eq_insert psi S₀ hpsi_not_mem
  rw [hcons] at hisometry htarget ⊢
  exact isaacs_theorem_7_14 H S₀ psi hpsi_not_mem
    ⟨chi₀, hchi₀⟩ tau hirreducible₀ hpsi_irreducible hisometry htarget
    hcoherent hdiv hgrowth

/-- Peterfalvi Appendix IV, Lemma 1(b), Isaacs Corollary 7.15. -/
public theorem lemma_1_b
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G)
    (S : Finset (ClassFunction H))
    (tau : ClassFunction H →ₗ[ℂ] ClassFunction G)
    (hcard : 2 ≤ S.card)
    (hirreducible :
      ∀ chi : S, IsIrreducibleCharacterOnGroup (chi : ClassFunction H))
    (hisometry : isCFLinearIsometryOnSpanOn S puncturedSet tau)
    (htarget :
      ∀ phi : ClassFunction H, integerSpanOn S puncturedSet phi →
        Theory.Character.IsVirtualCharacter (tau phi) ∧
          supportedOn (tau phi) puncturedSet)
    (hequal :
      ∀ chi psi : S,
        degree (chi : ClassFunction H) = degree (psi : ClassFunction H)) :
    IsCoherentTriple puncturedSet S tau := by
  exact isaacs_theorem_7_15 H S tau hirreducible hisometry htarget hequal hcard

/-- Peterfalvi Appendix IV, Lemma 1, with its two printed alternatives. -/
public theorem lemma_1
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G)
    (S : Finset (ClassFunction H))
    (tau : ClassFunction H →ₗ[ℂ] ClassFunction G)
    (hirreducible :
      ∀ chi : S, IsIrreducibleCharacterOnGroup (chi : ClassFunction H))
    (hisometry : isCFLinearIsometryOnSpanOn S puncturedSet tau)
    (htarget :
      ∀ phi : ClassFunction H, integerSpanOn S puncturedSet phi →
        Theory.Character.IsVirtualCharacter (tau phi) ∧
          supportedOn (tau phi) puncturedSet)
    (hcase :
      (∃ (S₀ : Finset (ClassFunction H)) (psi chi₀ : ClassFunction H),
        ∃ hpsi : psi ∉ S₀,
          S = S₀.cons psi hpsi ∧ chi₀ ∈ S₀ ∧
            IsCoherentTriple puncturedSet S₀ tau ∧
            (∃ d : ℕ, degree psi = (d : ℂ) * degree chi₀) ∧
            2 * (degree psi).re * (degree chi₀).re <
              ∑ chi : S₀, (degree (chi : ClassFunction H)).re ^ 2) ∨
       (2 ≤ S.card ∧
        ∀ chi psi : S,
          degree (chi : ClassFunction H) =
            degree (psi : ClassFunction H))) :
    IsCoherentTriple puncturedSet S tau := by
  classical
  rcases hcase with
    ⟨S₀, psi, chi₀, hpsi, rfl, hchi₀, hcoherent, hdiv, hgrowth⟩ |
      ⟨hcard, hequal⟩
  · apply lemma_1_a H S₀ psi chi₀ hchi₀ hpsi tau
    · intro chi
      exact hirreducible
        ⟨chi, Finset.mem_cons_of_mem chi.2⟩
    · exact hirreducible
        ⟨psi, Finset.mem_cons_self psi S₀⟩
    · exact hisometry
    · exact htarget
    · exact hcoherent
    · exact hdiv
    · exact hgrowth
  · exact lemma_1_b H S tau hcard hirreducible hisometry htarget hequal

end PFAppendixIV
end CFSG.BenderSuzuki



