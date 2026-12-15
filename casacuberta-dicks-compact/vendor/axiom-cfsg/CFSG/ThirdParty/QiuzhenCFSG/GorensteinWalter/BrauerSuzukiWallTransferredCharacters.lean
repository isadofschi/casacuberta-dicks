/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallTransferredCharacters.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCharacterRelations
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallDefs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallInducedCharacters
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallTISubset
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GeneralizedCharacterVirtual
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1ScalarProductCompatibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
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
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Transferred characters in the Brauer--Suzuki--Wall argument

Suzuki's relative-TI induction theorem transfers Bender's two generalized
characters from `H` to `G`, preserving their values on nonidentity elements
of `K`, their pairings, and their pairings with the principal character.
-/

namespace CFSG.GorensteinWalter

noncomputable section

universe u

open BenderGlauberman
open BenderSuzuki.External
open Theory.Character

attribute [local instance] Fintype.ofFinite
attribute [local instance] Classical.propDecidable

/-- Bender's two generalized characters retain all of their character
relations after relative-TI induction from `H` to `G`. -/
public theorem BrauerSuzukiWallHypotheses.transferred_character_relations
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    {rho sigma : ClassFunction h.K}
    (hrho : IsLinearCharacter rho)
    (hsigma : IsLinearCharacter sigma)
    (hrhoNot : ¬ ∀ x : h.K, rho x⁻¹ = rho x)
    (hsigmaNot : ¬ ∀ x : h.K, sigma x⁻¹ = sigma x)
    (hrhoT : rho ⟨h.t, h.t_mem_K⟩ = 1)
    (hsigmaT : sigma ⟨h.t, h.t_mem_K⟩ = -1) :
    let hKleH : h.K ≤ h.H := by
      rw [h.H_eq_join]
      exact le_sup_left
    let alpha : ClassFunction h.H :=
      inducedFromSub hKleH ((1 : ClassFunction h.K) - rho)
    let beta : ClassFunction h.H :=
      inducedFromSub hKleH (rho - sigma)
    let alphaStar : ClassFunction G := Section1.inducedCF h.H alpha
    let betaStar : ClassFunction G := Section1.inducedCF h.H beta
    IsVirtualCharacter alphaStar ∧
      IsVirtualCharacter betaStar ∧
      (∀ (x : G) (hx : x ∈ h.K), x ≠ 1 →
        alphaStar x = alpha ⟨x, hKleH hx⟩ ∧
          betaStar x = beta ⟨x, hKleH hx⟩) ∧
      alphaStar 1 = 0 ∧ betaStar 1 = 0 ∧
      alphaStar h.t = 0 ∧ betaStar h.t = 4 ∧
      Section1.scalarProduct G alphaStar alphaStar = 3 ∧
      Section1.scalarProduct G betaStar betaStar = 2 ∧
      Section1.scalarProduct G alphaStar betaStar = -1 ∧
      Section1.scalarProduct G alphaStar
          (Section1.principalCharacter G) = 1 ∧
      Section1.scalarProduct G betaStar
          (Section1.principalCharacter G) = 0 := by
  classical
  let hKleH : h.K ≤ h.H := by
    rw [h.H_eq_join]
    exact le_sup_left
  let alpha : ClassFunction h.H :=
    inducedFromSub hKleH ((1 : ClassFunction h.K) - rho)
  let beta : ClassFunction h.H :=
    inducedFromSub hKleH (rho - sigma)
  let alphaStar : ClassFunction G := Section1.inducedCF h.H alpha
  let betaStar : ClassFunction G := Section1.inducedCF h.H beta
  have hrels :=
    h.character_relations hrho hsigma hrhoNot hsigmaNot hrhoT hsigmaT
  change IsGeneralizedCharacter alpha ∧
      IsGeneralizedCharacter beta ∧
      alpha 1 = 0 ∧ beta 1 = 0 ∧
      alpha ⟨h.t, hKleH h.t_mem_K⟩ = 0 ∧
      beta ⟨h.t, hKleH h.t_mem_K⟩ = 4 ∧
      normSq h.H alpha = 3 ∧ normSq h.H beta = 2 ∧
      scalarProduct h.H alpha beta = -1 ∧
      ∀ x : h.H, (x : G) ∉ h.K → alpha x = 0 ∧ beta x = 0 at hrels
  rcases hrels with
    ⟨halphaGen, hbetaGen, halphaOne, hbetaOne, halphaT, hbetaT,
      halphaNorm, hbetaNorm, halphaBeta, hsupport⟩
  have halphaVirtual : IsVirtualCharacter alpha :=
    generalizedCharacter_isVirtualCharacter halphaGen
  have hbetaVirtual : IsVirtualCharacter beta :=
    generalizedCharacter_isVirtualCharacter hbetaGen
  have halphaSupport : ∀ x : h.H, (x : G) ∉ h.K → alpha x = 0 :=
    fun x hx => (hsupport x hx).1
  have hbetaSupport : ∀ x : h.H, (x : G) ∉ h.K → beta x = 0 :=
    fun x hx => (hsupport x hx).2
  have halphaStarVirtual : IsVirtualCharacter alphaStar := by
    exact Section2.inducedCF_isVirtualCharacter_of_virtualCharacter
      h.H halphaVirtual
  have hbetaStarVirtual : IsVirtualCharacter betaStar := by
    exact Section2.inducedCF_isVirtualCharacter_of_virtualCharacter
      h.H hbetaVirtual
  have hpropAlpha := Suzuki.VI.suzuki_ch6_proposition_2_9
    h.H (h.K : Set G) h.isTISubsetRelative alpha
      halphaVirtual halphaSupport
  have hpropBeta := Suzuki.VI.suzuki_ch6_proposition_2_9
    h.H (h.K : Set G) h.isTISubsetRelative beta
      hbetaVirtual hbetaSupport
  have hvalues : ∀ (x : G) (hx : x ∈ h.K), x ≠ 1 →
      alphaStar x = alpha ⟨x, hKleH hx⟩ ∧
        betaStar x = beta ⟨x, hKleH hx⟩ := by
    intro x hx hxne
    constructor
    · simpa [alphaStar] using hpropAlpha.1 x hx hxne
    · simpa [betaStar] using hpropBeta.1 x hx hxne
  have halphaStarOne : alphaStar 1 = 0 := by
    have hdeg := Section1.degree_inducedClassFunction h.H alpha
    change alphaStar 1 = (h.H.index : ℂ) * alpha 1 at hdeg
    rw [halphaOne, mul_zero] at hdeg
    exact hdeg
  have hbetaStarOne : betaStar 1 = 0 := by
    have hdeg := Section1.degree_inducedClassFunction h.H beta
    change betaStar 1 = (h.H.index : ℂ) * beta 1 at hdeg
    rw [hbetaOne, mul_zero] at hdeg
    exact hdeg
  have halphaStarT : alphaStar h.t = 0 := by
    have hv := hpropAlpha.1 h.t h.t_mem_K h.t_involution.1
    change alphaStar h.t =
      alpha ⟨h.t, h.isTISubsetRelative.1 h.t_mem_K⟩ at hv
    simpa using hv.trans (by simpa using halphaT)
  have hbetaStarT : betaStar h.t = 4 := by
    have hv := hpropBeta.1 h.t h.t_mem_K h.t_involution.1
    change betaStar h.t =
      beta ⟨h.t, h.isTISubsetRelative.1 h.t_mem_K⟩ at hv
    simpa using hv.trans (by simpa using hbetaT)
  have halphaStarNorm :
      Section1.scalarProduct G alphaStar alphaStar = 3 := by
    have hv := hpropAlpha.2.2 halphaOne alpha halphaVirtual halphaSupport
    change Section1.scalarProduct G alphaStar alphaStar =
      Section1.scalarProduct h.H alpha alpha at hv
    exact hv.trans ((section1_scalarProduct_eq_theory alpha alpha).trans (by
      simpa [normSq] using halphaNorm))
  have hbetaStarNorm :
      Section1.scalarProduct G betaStar betaStar = 2 := by
    have hv := hpropBeta.2.2 hbetaOne beta hbetaVirtual hbetaSupport
    change Section1.scalarProduct G betaStar betaStar =
      Section1.scalarProduct h.H beta beta at hv
    exact hv.trans ((section1_scalarProduct_eq_theory beta beta).trans (by
      simpa [normSq] using hbetaNorm))
  have halphaStarBeta :
      Section1.scalarProduct G alphaStar betaStar = -1 := by
    have hv := hpropAlpha.2.2 halphaOne beta hbetaVirtual hbetaSupport
    change Section1.scalarProduct G alphaStar betaStar =
      Section1.scalarProduct h.H alpha beta at hv
    exact hv.trans
      ((section1_scalarProduct_eq_theory alpha beta).trans halphaBeta)
  have hrhoNeOne : rho ≠ (1 : ClassFunction h.K) := by
    intro heq
    apply hrhoNot
    intro x
    rw [heq]
    rfl
  have hsigmaNeOne : sigma ≠ (1 : ClassFunction h.K) := by
    intro heq
    apply hsigmaNot
    intro x
    rw [heq]
    rfl
  have honeIrr : IsIrreducibleCharacter (1 : ClassFunction h.K) :=
    (isLinearCharacter_one (G := h.K)).1
  have honeClass : IsClassFunction (1 : ClassFunction h.H) := by
    intro _ _
    rfl
  have halphaPrincipalH :
      Section1.scalarProduct h.H alpha
          (Section1.principalCharacter h.H) = 1 := by
    rw [section1_scalarProduct_eq_theory]
    change scalarProduct h.H alpha (1 : ClassFunction h.H) = 1
    change scalarProduct h.H
      (inducedFromSub hKleH ((1 : ClassFunction h.K) - rho))
      (1 : ClassFunction h.H) = 1
    rw [frobenius_reciprocity_inducedFromSub hKleH
      ((1 : ClassFunction h.K) - rho) honeClass]
    change scalarProduct h.K ((1 : ClassFunction h.K) - rho)
      (1 : ClassFunction h.K) = 1
    rw [scalarProduct_sub_left,
      scalarProduct_irr_ite honeIrr honeIrr,
      scalarProduct_irr_ite hrho.1 honeIrr]
    simp [hrhoNeOne]
  have hbetaPrincipalH :
      Section1.scalarProduct h.H beta
          (Section1.principalCharacter h.H) = 0 := by
    rw [section1_scalarProduct_eq_theory]
    change scalarProduct h.H beta (1 : ClassFunction h.H) = 0
    change scalarProduct h.H
      (inducedFromSub hKleH (rho - sigma))
      (1 : ClassFunction h.H) = 0
    rw [frobenius_reciprocity_inducedFromSub hKleH
      (rho - sigma) honeClass]
    change scalarProduct h.K (rho - sigma)
      (1 : ClassFunction h.K) = 0
    rw [scalarProduct_sub_left,
      scalarProduct_irr_ite hrho.1 honeIrr,
      scalarProduct_irr_ite hsigma.1 honeIrr]
    simp [hrhoNeOne, hsigmaNeOne]
  have halphaStarPrincipal :
      Section1.scalarProduct G alphaStar
          (Section1.principalCharacter G) = 1 := by
    change Section1.scalarProduct G (Section1.inducedCF h.H alpha)
      (Section1.principalCharacter G) = 1
    exact hpropAlpha.2.1.trans halphaPrincipalH
  have hbetaStarPrincipal :
      Section1.scalarProduct G betaStar
          (Section1.principalCharacter G) = 0 := by
    change Section1.scalarProduct G (Section1.inducedCF h.H beta)
      (Section1.principalCharacter G) = 0
    exact hpropBeta.2.1.trans hbetaPrincipalH
  exact ⟨halphaStarVirtual, hbetaStarVirtual, hvalues,
    halphaStarOne, hbetaStarOne, halphaStarT, hbetaStarT,
    halphaStarNorm, hbetaStarNorm, halphaStarBeta,
    halphaStarPrincipal, hbetaStarPrincipal⟩

end

end CFSG.GorensteinWalter
