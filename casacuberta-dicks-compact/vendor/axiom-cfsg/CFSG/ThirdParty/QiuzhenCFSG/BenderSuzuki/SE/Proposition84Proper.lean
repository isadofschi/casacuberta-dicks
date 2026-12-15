/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Proposition84Proper.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Lemma83
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84Action
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84Coprime
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84Residual
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84Sylow
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import Mathlib.Algebra.Field.ULift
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
public import Mathlib.Data.Fintype.CardEmbedding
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
public import Mathlib.GroupTheory.FixedPointFree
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
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Proposition 8.4: the proper-predecessor step

This file proves the checked induction step at source lines 2484--2505.  The
predecessor conclusion supplies its normal Sylow `2`-subgroup; regularity is
restricted to the `Y`-fixed points, and the odd-order coprime-action theorem
refines the resulting `N_D(Y)` factor to `N_V(Y)`.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1
open scoped Pointwise

universe u

/-- The Sylow, normality, and regularity fields inherited from the induction
conclusion at `Y₀`. -/
public theorem proposition84Proper_sylow_regular_fields
    {X : Type u} [Group X] [Finite X]
    (M : Subgroup X) {t u0 : X} {Y₀ Y : Subgroup X}
    (hYV : Y ≤ (M ⊓ rightConjugate M t) ⊓
      Subgroup.centralizer ({u0} : Set X))
    (hY₀Y : Y₀ ≤ Y)
    (hY₀normal : (Y₀.subgroupOf Y).Normal)
    (h₀ : Proposition84Conclusion M t u0 Y₀) :
    ∃ S : Subgroup X,
      S ≤ normalizerIn M Y ∧
      (S.subgroupOf (normalizerIn M Y)).Normal ∧
      (∃ P : Sylow 2 ↥(centralizerTwoPrimeResidual Y ⊓ M),
        S = (P : Subgroup ↥(centralizerTwoPrimeResidual Y ⊓ M)).map
          (centralizerTwoPrimeResidual Y ⊓ M).subtype) ∧
      IsRegularOn S
        {omega : conjugateCosetSpace M |
          omega ∈ fixedPointsOfSubgroup X (conjugateCosetSpace M) Y ∧
            omega ≠ QuotientGroup.mk 1} := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  let F₀ : Subgroup X := centralizerTwoPrimeResidual Y₀
  let F : Subgroup X := centralizerTwoPrimeResidual Y
  have hAB₀ : Proposition84ABConclusion M t u0 Y₀ := h₀.1
  change
    IsTwoTransitiveOn F₀
        (fixedPointsOfSubgroup X (conjugateCosetSpace M) Y₀) ∧
      ((Subgroup.normalizer (Y₀ : Set X) : Subgroup X) : Set X) =
        (F₀ : Set X) * (normalizerIn
          (D ⊓ Subgroup.centralizer ({u0} : Set X)) Y₀ : Set X) ∧
      ∃ S₀ : Subgroup X,
        S₀ ≤ normalizerIn M Y₀ ∧
        (S₀.subgroupOf (normalizerIn M Y₀)).Normal ∧
        (∃ P₀ : Sylow 2 ↥(F₀ ⊓ M),
          S₀ = (P₀ : Subgroup ↥(F₀ ⊓ M)).map
            (F₀ ⊓ M).subtype) ∧
        IsRegularOn S₀
          {omega : conjugateCosetSpace M |
            omega ∈ fixedPointsOfSubgroup X (conjugateCosetSpace M) Y₀ ∧
              omega ≠ QuotientGroup.mk 1} ∧
        (normalizerIn M Y₀ : Set X) =
          (S₀ : Set X) * (normalizerIn D Y₀ : Set X) at hAB₀
  rcases hAB₀.2.2 with
    ⟨S₀, hS₀leNMY₀, hS₀normalNMY₀, ⟨P₀, hS₀eq⟩,
      hS₀reg, _hfactor₀⟩
  have hYM : Y ≤ M := by
    intro y hy
    exact (hYV hy).1.1
  let : (Y₀.subgroupOf Y).Normal := hY₀normal
  have hYleNormY₀ : Y ≤ Subgroup.normalizer (Y₀ : Set X) :=
    Subgroup.le_normalizer_of_normal_subgroupOf hY₀Y
  have hYleNMY₀ : Y ≤ normalizerIn M Y₀ := by
    intro y hy
    exact ⟨hYM hy, hYleNormY₀ hy⟩
  let : (S₀.subgroupOf (normalizerIn M Y₀)).Normal :=
    hS₀normalNMY₀
  have hYnormS₀ : Y ≤ Subgroup.normalizer (S₀ : Set X) :=
    hYleNMY₀.trans
      (Subgroup.le_normalizer_of_normal_subgroupOf hS₀leNMY₀)
  have hS₀p : IsPGroup 2 S₀ := by
    rw [hS₀eq]
    exact P₀.isPGroup.map (F₀ ⊓ M).subtype
  have hS₀leF₀M : S₀ ≤ F₀ ⊓ M := by
    rw [hS₀eq]
    exact Subgroup.map_subtype_le (P₀ : Subgroup ↥(F₀ ⊓ M))
  have hF₀MleNMY₀ : F₀ ⊓ M ≤ normalizerIn M Y₀ := by
    intro x hx
    exact ⟨hx.2, centralizer_le_normalizer Y₀
      (centralizerTwoPrimeResidual_le_ambientCentralizer Y₀ hx.1)⟩
  have hS₀normalF₀M : (S₀.subgroupOf (F₀ ⊓ M)).Normal := by
    rw [Subgroup.normal_subgroupOf_iff_le_normalizer hS₀leF₀M]
    exact hF₀MleNMY₀.trans
      ((Subgroup.normal_subgroupOf_iff_le_normalizer hS₀leNMY₀).mp
        hS₀normalNMY₀)
  have hP₀eq : (P₀ : Subgroup ↥(F₀ ⊓ M)) =
      S₀.subgroupOf (F₀ ⊓ M) := by
    ext x
    change x ∈ P₀ ↔ (x : X) ∈ S₀
    rw [hS₀eq]
    constructor
    · intro hx
      exact ⟨x, hx, rfl⟩
    · rintro ⟨y, hy, hyx⟩
      have hyx' : y = x := by
        apply Subtype.ext
        exact hyx
      simpa [hyx'] using hy
  have hP₀normal : (P₀ : Subgroup ↥(F₀ ⊓ M)).Normal := by
    rw [hP₀eq]
    exact hS₀normalF₀M
  have hFF₀ : F ≤ F₀ :=
    centralizerTwoPrimeResidual_mono hY₀Y
  have hFMF₀M : F ⊓ M ≤ F₀ ⊓ M :=
    inf_le_inf hFF₀ le_rfl
  obtain ⟨P, hPmap, hPnormal⟩ :=
    exists_sylow_map_eq_inf_of_normal_sylow_map
      (F₀ ⊓ M) (F ⊓ M) hFMF₀M P₀ hP₀normal
  let S : Subgroup X := S₀ ⊓ F
  have hS₀M : S₀ ≤ M :=
    hS₀leNMY₀.trans inf_le_left
  have hPmapS :
      (P : Subgroup ↥(F ⊓ M)).map (F ⊓ M).subtype = S := by
    rw [hPmap, ← hS₀eq]
    ext x
    change (x ∈ S₀ ∧ (x ∈ F ∧ x ∈ M)) ↔
      (x ∈ S₀ ∧ x ∈ F)
    constructor
    · rintro ⟨hxS₀, hxF, _hxM⟩
      exact ⟨hxS₀, hxF⟩
    · rintro ⟨hxS₀, hxF⟩
      exact ⟨hxS₀, hxF, hS₀M hxS₀⟩
  have hSleNMY : S ≤ normalizerIn M Y := by
    intro s hs
    exact ⟨hS₀M hs.1, centralizer_le_normalizer Y
      (centralizerTwoPrimeResidual_le_ambientCentralizer Y hs.2)⟩
  have hFMleNMY : F ⊓ M ≤ normalizerIn M Y := by
    intro x hx
    exact ⟨hx.2, centralizer_le_normalizer Y
      (centralizerTwoPrimeResidual_le_ambientCentralizer Y hx.1)⟩
  have hFMnormalNMY :
      ((F ⊓ M).subgroupOf (normalizerIn M Y)).Normal := by
    rw [Subgroup.normal_subgroupOf_iff hFMleNMY]
    intro f n hf hn
    refine ⟨?_, M.mul_mem (M.mul_mem hn.1 hf.2) (M.inv_mem hn.1)⟩
    have hFleNY : F ≤ Subgroup.normalizer (Y : Set X) :=
      (centralizerTwoPrimeResidual_le_ambientCentralizer Y).trans
        (centralizer_le_normalizer Y)
    have hFnormalNY : (F.subgroupOf
        (Subgroup.normalizer (Y : Set X))).Normal :=
      centralizerTwoPrimeResidual_normal_in_normalizer Y
    exact (Subgroup.normal_subgroupOf_iff hFleNY).mp hFnormalNY
      f n hf.1 hn.2
  have hPchar : (P : Subgroup ↥(F ⊓ M)).Characteristic :=
    Sylow.characteristic_of_normal P hPnormal
  have hSnormalNMY : (S.subgroupOf (normalizerIn M Y)).Normal :=
    normal_subgroupOf_map_of_characteristic_of_normal
      (F ⊓ M) S (normalizerIn M Y) hFMleNMY hFMnormalNMY
      (P : Subgroup ↥(F ⊓ M)) hPchar hPmapS.symm hSleNMY
  have hSreg : IsRegularOn S
      {omega : conjugateCosetSpace M |
        omega ∈ fixedPointsOfSubgroup X (conjugateCosetSpace M) Y ∧
          omega ≠ QuotientGroup.mk 1} := by
    have hregC := isRegularOn_inf_centralizer_fixedPoints_of_le
      S₀ Y₀ Y (QuotientGroup.mk 1 : conjugateCosetSpace M)
      hY₀Y hS₀reg hYnormS₀
    rw [inf_centralizer_eq_inf_centralizerTwoPrimeResidual hS₀p] at hregC
    exact hregC
  exact ⟨S, hSleNMY, hSnormalNMY, ⟨P, hPmapS.symm⟩, hSreg⟩

/-- Source-faithful proper-predecessor step of Proposition 8.4. -/
public theorem IsStronglyEmbedded.proposition84ProperStep_of_source
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (hM : IsStronglyEmbedded M) {t : X}
    (ht : IsInvolution t) (htM : t ∉ M)
    (d83 : Lemma83Data M t) :
    Proposition84ProperStep M t d83.u := by
  dsimp [Proposition84ProperStep]
  intro Y₀ Y hYV _hY₀ne hY₀lt hY₀normal h₀ _hIY
  let D : Subgroup X := M ⊓ rightConjugate M t
  let V : Subgroup X := D ⊓ Subgroup.centralizer ({d83.u} : Set X)
  let F : Subgroup X := centralizerTwoPrimeResidual Y
  obtain ⟨S, hSle, hSnormal, ⟨P, hSmap⟩, hSreg⟩ :=
    proposition84Proper_sylow_regular_fields M hYV hY₀lt.le
      hY₀normal h₀
  have hYVt : Y ≤ D ⊓ Subgroup.centralizer ({t} : Set X) := by
    dsimp [D]
    rw [d83.centralizer_eq]
    exact hYV
  have hYD : Y ≤ D := hYVt.trans inf_le_left
  have hYM : Y ≤ M := hYD.trans inf_le_left
  have hFC : F ≤ Subgroup.centralizer (Y : Set X) := by
    dsimp [F]
    exact centralizerTwoPrimeResidual_le_ambientCentralizer Y
  have hSF : S ≤ F := by
    rw [hSmap]
    exact (Subgroup.map_subtype_le
      (P : Subgroup ↥(centralizerTwoPrimeResidual Y ⊓ M))).trans
        inf_le_left
  let alpha : conjugateCosetSpace M := QuotientGroup.mk 1
  let beta : conjugateCosetSpace M := QuotientGroup.mk t
  have hSfix : S ≤ MulAction.stabilizer X alpha := by
    intro s hs
    rw [show MulAction.stabilizer X alpha = M by
      simp [alpha]]
    exact (hSle hs).1
  have hstable : ∀ (f : F) ⦃omega : conjugateCosetSpace M⦄,
      omega ∈ fixedPointsOfSubgroup X (conjugateCosetSpace M) Y →
        (f : X) • omega ∈
          fixedPointsOfSubgroup X (conjugateCosetSpace M) Y := by
    intro f omega homega
    exact smul_mem_fixedPointsOfSubgroup_of_mem_centralizer
      (hFC f.property) homega
  have halpha : alpha ∈
      fixedPointsOfSubgroup X (conjugateCosetSpace M) Y :=
    theorem4b_baseCoset_mem_fixedPoints hYM
  have hbeta : beta ∈
      fixedPointsOfSubgroup X (conjugateCosetSpace M) Y := by
    intro y hyY
    apply MulAction.mem_stabilizer_iff.mp
    rw [conjugateCoset_stabilizer M t, ht.inv_eq_self]
    exact (hYD hyY).2
  have hbetaNe : beta ≠ alpha := by
    intro h
    apply htM
    simpa [alpha, beta] using QuotientGroup.eq.mp h.symm
  have htC : t ∈ Subgroup.centralizer (Y : Set X) := by
    rw [Subgroup.mem_centralizer_iff]
    intro y hyY
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hYVt hyY).2
  have htF : t ∈ F := by
    dsimp [F]
    exact zpowers_le_centralizerTwoPrimeResidual_of_isInvolution Y ht htC
      (Subgroup.mem_zpowers t)
  have htalpha : t • alpha = beta := by
    simp [alpha, beta, MulAction.Quotient.smul_mk]
  have htwo : IsTwoTransitiveOn F
      (fixedPointsOfSubgroup X (conjugateCosetSpace M) Y) :=
    isTwoTransitiveOn_of_regularOn_compl_singleton
      F S (fixedPointsOfSubgroup X (conjugateCosetSpace M) Y)
      alpha beta t hSF hSfix hstable halpha hbeta hbetaNe hSreg htF htalpha
  have hNfactorD :
      ((Subgroup.normalizer (Y : Set X) : Subgroup X) : Set X) =
        (F : Set X) * (normalizerIn D Y : Set X) := by
    exact normalizer_eq_mul_normalizerIn_of_twoTransitiveOn
      M Y F ht htM hYD hFC htwo
  have hDdecomp :
      ((normalizerIn D Y : Subgroup X) : Set X) ⊆
        (F : Set X) * (normalizerIn V Y : Set X) := by
    exact normalizerIn_le_centralizerResidual_mul_normalizerIn
      hM ht htM d83 hYV
  have hNfactorV :
      ((Subgroup.normalizer (Y : Set X) : Subgroup X) : Set X) =
        (F : Set X) * (normalizerIn V Y : Set X) := by
    apply Set.Subset.antisymm
    · intro x hxN
      have hxFactor : x ∈
          (F : Set X) * (normalizerIn D Y : Set X) := by
        rw [← hNfactorD]
        exact hxN
      rw [Set.mem_mul] at hxFactor
      rcases hxFactor with ⟨a, haF, d, hdD, had⟩
      have hdFactor := hDdecomp hdD
      rw [Set.mem_mul] at hdFactor
      rcases hdFactor with ⟨b, hbF, v, hvV, hbv⟩
      rw [Set.mem_mul]
      refine ⟨a * b, F.mul_mem haF hbF, v, hvV, ?_⟩
      rw [mul_assoc, hbv, had]
    · intro x hx
      rw [Set.mem_mul] at hx
      rcases hx with ⟨a, haF, v, hvV, hav⟩
      have hFleN : F ≤ Subgroup.normalizer (Y : Set X) :=
        hFC.trans (centralizer_le_normalizer Y)
      rw [← hav]
      exact (Subgroup.normalizer (Y : Set X)).mul_mem
        (hFleN haF) hvV.2
  have hMfactor :
      (normalizerIn M Y : Set X) =
        (S : Set X) * (normalizerIn D Y : Set X) := by
    exact normalizerIn_eq_mul_normalizerIn_of_regularOn
      M Y S ht htM hYD hSle hSreg
  dsimp [Proposition84ABConclusion]
  exact ⟨htwo, hNfactorV, S, hSle, hSnormal,
    ⟨P, hSmap⟩, hSreg, hMfactor⟩

end CFSG.BenderSuzuki
