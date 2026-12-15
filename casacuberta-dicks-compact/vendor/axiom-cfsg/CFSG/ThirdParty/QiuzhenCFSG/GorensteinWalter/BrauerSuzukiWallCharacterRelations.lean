/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallCharacterRelations.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallDefs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallIndexK
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallInducedCharacters
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Induction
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
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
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
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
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
public import Mathlib.Order.Atoms.Finite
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
# The initial Brauer--Suzuki--Wall generalized characters

This is the calculation in `refs/bender-bsw.tex`, lines 112--119.  From the
two selected linear characters of `K`, it forms Bender's generalized
characters `alpha` and `beta` on `H` and proves their values, norms, mutual
scalar product, and support.
-/

namespace CFSG.GorensteinWalter

noncomputable section

universe u

open BenderGlauberman
open Theory.Character

attribute [local instance] Classical.propDecidable

/-- Bender's initial generalized-character calculation for the
Brauer--Suzuki--Wall order argument. -/
public theorem BrauerSuzukiWallHypotheses.character_relations
    {G : Type u} [Group G] [Fintype G]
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
    let beta : ClassFunction h.H := inducedFromSub hKleH (rho - sigma)
    IsGeneralizedCharacter alpha ∧
      IsGeneralizedCharacter beta ∧
      alpha 1 = 0 ∧ beta 1 = 0 ∧
      alpha ⟨h.t, hKleH h.t_mem_K⟩ = 0 ∧
      beta ⟨h.t, hKleH h.t_mem_K⟩ = 4 ∧
      normSq h.H alpha = 3 ∧ normSq h.H beta = 2 ∧
      scalarProduct h.H alpha beta = -1 ∧
      ∀ x : h.H, (x : G) ∉ h.K → alpha x = 0 ∧ beta x = 0 := by
  classical
  let hKleH : h.K ≤ h.H := by
    rw [h.H_eq_join]
    exact le_sup_left
  let rhoH : ClassFunction h.H := inducedFromSub hKleH rho
  let sigmaH : ClassFunction h.H := inducedFromSub hKleH sigma
  have hsH : h.s ∈ h.H := by
    rw [h.H_eq_join]
    exact _root_.IsConcreteLE.le_iff.mp le_sup_right (Subgroup.mem_zpowers h.s)
  have hsK : ∀ x : h.K, h.s * (x : G) * h.s⁻¹ ∈ h.K := by
    intro x
    rw [h.s_inverts_K (x : G) x.2]
    exact h.K.inv_mem x.2
  let rhoS : ClassFunction h.K := conjChar h.K hsK rho
  let sigmaS : ClassFunction h.K := conjChar h.K hsK sigma
  have hss : h.s * h.s = 1 := by
    simpa [pow_two] using h.s_involution.2
  have hsinv : h.s⁻¹ = h.s := inv_eq_of_mul_eq_one_right hss
  have hsKInv : ∀ x : h.K, h.s⁻¹ * (x : G) * h.s ∈ h.K := by
    intro x
    simpa [hsinv] using hsK x
  have hdouble (nu : ClassFunction h.K) :
      conjChar h.K hsK (conjChar h.K hsK nu) = nu := by
    ext x
    simp only [conjChar, conjMonoidHom]
    congr 1
    apply Subtype.ext
    have hunder : h.s * (h.s * (x : G) * h.s⁻¹) * h.s⁻¹ = (x : G) := by
      rw [hsinv]
      calc
        h.s * (h.s * (x : G) * h.s) * h.s =
            (h.s * h.s) * (x : G) * (h.s * h.s) := by group
        _ = x := by rw [hss]; simp
    exact hunder
  have honeFixed : conjChar h.K hsK (1 : ClassFunction h.K) = 1 := by
    ext x
    rfl
  have hrhoNeOne : rho ≠ (1 : ClassFunction h.K) := by
    intro heq
    apply hrhoNot
    intro x
    rw [heq]
    rfl
  have hrhoSNeOne : rhoS ≠ (1 : ClassFunction h.K) := by
    intro heq
    apply hrhoNeOne
    calc
      rho = conjChar h.K hsK rhoS := by
        simpa [rhoS] using (hdouble rho).symm
      _ = conjChar h.K hsK (1 : ClassFunction h.K) := by rw [heq]
      _ = 1 := honeFixed
  have hrhoSIrr : IsIrreducibleCharacter rhoS := by
    exact isIrreducibleCharacter_conjChar h.K hsK hsKInv hrho.1
  have hsigmaNeOne : sigma ≠ (1 : ClassFunction h.K) := by
    intro heq
    have hv := hsigmaT
    rw [heq] at hv
    norm_num at hv
  have hsigmaSNeOne : sigmaS ≠ (1 : ClassFunction h.K) := by
    intro heq
    apply hsigmaNeOne
    calc
      sigma = conjChar h.K hsK sigmaS := by
        simpa [sigmaS] using (hdouble sigma).symm
      _ = conjChar h.K hsK (1 : ClassFunction h.K) := by rw [heq]
      _ = 1 := honeFixed
  have hsigmaSIrr : IsIrreducibleCharacter sigmaS := by
    exact isIrreducibleCharacter_conjChar h.K hsK hsKInv hsigma.1
  have hresRho :
      (fun x : h.K => rhoH ⟨(x : G), hKleH x.2⟩) = rho + rhoS := by
    ext x
    have hv :=
      (remark_1_4 hKleH h.index_K_H hsH h.s_not_mem_K hrho.1).1
        (x : G) x.2 (hsK x)
    simpa [rhoH, rhoS, conjChar, conjMonoidHom] using hv
  have hpairOneRho :
      scalarProduct h.H (inducedFromSub hKleH (1 : ClassFunction h.K)) rhoH = 0 := by
    have hfrob := frobenius_reciprocity_inducedFromSub hKleH
      (1 : ClassFunction h.K)
      (isCharacter_isClassFunction (isCharacter_of_isIrreducibleCharacter
        ((h.induced_linear_characters hrho hsigma hrhoNot hsigmaNot
          hrhoT hsigmaT).1)))
    change scalarProduct h.H
      (inducedFromSub hKleH (1 : ClassFunction h.K)) rhoH = 0
    rw [hfrob, hresRho, scalarProduct_add_right]
    rw [scalarProduct_irr_ite (isLinearCharacter_one (G := h.K)).1 hrho.1]
    rw [scalarProduct_irr_ite (isLinearCharacter_one (G := h.K)).1 hrhoSIrr]
    simp [hrhoNeOne.symm, hrhoSNeOne.symm]
  have hresSigma :
      (fun x : h.K => sigmaH ⟨(x : G), hKleH x.2⟩) = sigma + sigmaS := by
    ext x
    have hv :=
      (remark_1_4 hKleH h.index_K_H hsH h.s_not_mem_K hsigma.1).1
        (x : G) x.2 (hsK x)
    simpa [sigmaH, sigmaS, conjChar, conjMonoidHom] using hv
  have hind := h.induced_linear_characters
    hrho hsigma hrhoNot hsigmaNot hrhoT hsigmaT
  rcases hind with
    ⟨hrhoHIrr0, hsigmaHIrr0, hrhoSigmaNe0,
      hrhoOne0, hsigmaOne0, hrhoT0, hsigmaT0⟩
  have hrhoHIrr : IsIrreducibleCharacter rhoH := by
    simpa [rhoH, hKleH] using hrhoHIrr0
  have hsigmaHIrr : IsIrreducibleCharacter sigmaH := by
    simpa [sigmaH, hKleH] using hsigmaHIrr0
  have hrhoSigmaNe : rhoH ≠ sigmaH := by
    simpa [rhoH, sigmaH, hKleH] using hrhoSigmaNe0
  have hrhoOne : rhoH 1 = 2 := by
    simpa [rhoH, hKleH] using hrhoOne0
  have hsigmaOne : sigmaH 1 = 2 := by
    simpa [sigmaH, hKleH] using hsigmaOne0
  have hrhoT' : rhoH ⟨h.t, hKleH h.t_mem_K⟩ = 2 := by
    simpa [rhoH, hKleH] using hrhoT0
  have hsigmaT' : sigmaH ⟨h.t, hKleH h.t_mem_K⟩ = -2 := by
    simpa [sigmaH, hKleH] using hsigmaT0
  have hpairOneSigma :
      scalarProduct h.H (inducedFromSub hKleH (1 : ClassFunction h.K)) sigmaH = 0 := by
    have hfrob := frobenius_reciprocity_inducedFromSub hKleH
      (1 : ClassFunction h.K)
      (isCharacter_isClassFunction
        (isCharacter_of_isIrreducibleCharacter hsigmaHIrr))
    change scalarProduct h.H
      (inducedFromSub hKleH (1 : ClassFunction h.K)) sigmaH = 0
    rw [hfrob, hresSigma, scalarProduct_add_right]
    rw [scalarProduct_irr_ite (isLinearCharacter_one (G := h.K)).1 hsigma.1]
    rw [scalarProduct_irr_ite (isLinearCharacter_one (G := h.K)).1 hsigmaSIrr]
    simp [hsigmaNeOne.symm, hsigmaSNeOne.symm]
  let oneInd : ClassFunction h.H :=
    inducedFromSub hKleH (1 : ClassFunction h.K)
  have honeIndChar : IsCharacter oneInd := by
    exact isCharacter_ind_index_two h.K h.H hKleH h.index_K_H hsH
      h.s_not_mem_K (isLinearCharacter_one (G := h.K)).1 hsK
  have honeNormInv : scalarProductInv h.H oneInd oneInd = 2 := by
    exact scalarProductInv_ind_index_two_of_fixed h.K h.H hKleH h.index_K_H
      hsH h.s_not_mem_K (isLinearCharacter_one (G := h.K)).1 hsK honeFixed
  have honeNorm : normSq h.H oneInd = 2 := by
    have hb : star (scalarProduct h.H oneInd oneInd) =
        scalarProductInv h.H oneInd oneInd :=
      star_scalarProduct_eq_inv_of_char honeIndChar
    have hv : scalarProduct h.H oneInd oneInd = 2 := by
      apply star_inj.mp
      simpa using hb.trans honeNormInv
    exact hv
  have hpairRhoOne : scalarProduct h.H rhoH oneInd = 0 := by
    rw [← scalarProduct_conj]
    simp [oneInd, hpairOneRho]
  have hpairSigmaOne : scalarProduct h.H sigmaH oneInd = 0 := by
    rw [← scalarProduct_conj]
    simp [oneInd, hpairOneSigma]
  have hpairRhoSigma : scalarProduct h.H rhoH sigmaH = 0 := by
    rw [scalarProduct_irr_ite hrhoHIrr hsigmaHIrr]
    simp [hrhoSigmaNe]
  have hpairSigmaRho : scalarProduct h.H sigmaH rhoH = 0 := by
    rw [scalarProduct_irr_ite hsigmaHIrr hrhoHIrr]
    simp [hrhoSigmaNe.symm]
  have honeFormula (x : G) (hx : x ∈ h.K) :
      oneInd ⟨x, hKleH hx⟩ = 2 := by
    have hv :=
      (remark_1_4 hKleH h.index_K_H hsH h.s_not_mem_K
        (isLinearCharacter_one (G := h.K)).1).1 x hx (hsK ⟨x, hx⟩)
    norm_num at hv
    simpa [oneInd] using hv
  have honeOne : oneInd 1 = 2 := by
    have hv := honeFormula 1 h.K.one_mem
    have hHone : (⟨(1 : G), hKleH h.K.one_mem⟩ : h.H) = 1 := rfl
    rwa [hHone] at hv
  have honeT : oneInd ⟨h.t, hKleH h.t_mem_K⟩ = 2 :=
    honeFormula h.t h.t_mem_K
  have hIndSub (mu nu : ClassFunction h.K) :
      inducedFromSub hKleH (mu - nu) =
        inducedFromSub hKleH mu - inducedFromSub hKleH nu := by
    unfold inducedFromSub
    change inducedClassFunction (h.K.subgroupOf h.H)
      (fun x : ↥(h.K.subgroupOf h.H) =>
        mu ⟨(x : G), Subgroup.mem_subgroupOf.mp x.2⟩ -
          nu ⟨(x : G), Subgroup.mem_subgroupOf.mp x.2⟩) =
      inducedClassFunction (h.K.subgroupOf h.H)
        (fun x : ↥(h.K.subgroupOf h.H) =>
          mu ⟨(x : G), Subgroup.mem_subgroupOf.mp x.2⟩) -
      inducedClassFunction (h.K.subgroupOf h.H)
        (fun x : ↥(h.K.subgroupOf h.H) =>
          nu ⟨(x : G), Subgroup.mem_subgroupOf.mp x.2⟩)
    rw [← inducedClassFunction_sub]
    rfl
  let alpha : ClassFunction h.H :=
    inducedFromSub hKleH ((1 : ClassFunction h.K) - rho)
  let beta : ClassFunction h.H := inducedFromSub hKleH (rho - sigma)
  have halphaEq : alpha = oneInd - rhoH := by
    simpa [alpha, oneInd, rhoH] using
      hIndSub (1 : ClassFunction h.K) rho
  have hbetaEq : beta = rhoH - sigmaH := by
    simpa [beta, rhoH, sigmaH] using hIndSub rho sigma
  have hgenOfChar {phi : ClassFunction h.H} (hphi : IsCharacter phi) :
      IsGeneralizedCharacter phi := by
    exact ⟨phi, 0, hphi, isCharacter_zero, by simp⟩
  have halphaGen : IsGeneralizedCharacter alpha := by
    rw [halphaEq]
    exact isGeneralizedCharacter_sub_char (hgenOfChar honeIndChar)
      (isCharacter_of_isIrreducibleCharacter hrhoHIrr)
  have hbetaGen : IsGeneralizedCharacter beta := by
    rw [hbetaEq]
    exact isGeneralizedCharacter_sub_char
      (hgenOfChar (isCharacter_of_isIrreducibleCharacter hrhoHIrr))
      (isCharacter_of_isIrreducibleCharacter hsigmaHIrr)
  have halphaOne : alpha 1 = 0 := by
    rw [halphaEq]
    change oneInd 1 - rhoH 1 = 0
    rw [honeOne, hrhoOne]
    norm_num
  have hbetaOne : beta 1 = 0 := by
    rw [hbetaEq]
    change rhoH 1 - sigmaH 1 = 0
    rw [hrhoOne, hsigmaOne]
    norm_num
  have halphaT : alpha ⟨h.t, hKleH h.t_mem_K⟩ = 0 := by
    rw [halphaEq]
    change oneInd ⟨h.t, hKleH h.t_mem_K⟩ -
      rhoH ⟨h.t, hKleH h.t_mem_K⟩ = 0
    rw [honeT, hrhoT']
    norm_num
  have hbetaT : beta ⟨h.t, hKleH h.t_mem_K⟩ = 4 := by
    rw [hbetaEq]
    change rhoH ⟨h.t, hKleH h.t_mem_K⟩ -
      sigmaH ⟨h.t, hKleH h.t_mem_K⟩ = 4
    rw [hrhoT', hsigmaT']
    norm_num
  have halphaNorm : normSq h.H alpha = 3 := by
    rw [halphaEq]
    change scalarProduct h.H (oneInd - rhoH) (oneInd - rhoH) = 3
    rw [scalarProduct_sub_left, scalarProduct_sub_right,
      scalarProduct_sub_right]
    have honePair : scalarProduct h.H oneInd oneInd = 2 := honeNorm
    rw [honePair, hpairOneRho, hpairRhoOne,
      scalarProduct_irreducible_self hrhoHIrr]
    norm_num
  have hbetaNorm : normSq h.H beta = 2 := by
    rw [hbetaEq]
    change scalarProduct h.H (rhoH - sigmaH) (rhoH - sigmaH) = 2
    rw [scalarProduct_sub_left, scalarProduct_sub_right,
      scalarProduct_sub_right]
    rw [scalarProduct_irreducible_self hrhoHIrr, hpairRhoSigma,
      hpairSigmaRho, scalarProduct_irreducible_self hsigmaHIrr]
    norm_num
  have halphaBeta : scalarProduct h.H alpha beta = -1 := by
    rw [halphaEq, hbetaEq]
    rw [scalarProduct_sub_left, scalarProduct_sub_right,
      scalarProduct_sub_right]
    rw [hpairOneRho, hpairOneSigma,
      scalarProduct_irreducible_self hrhoHIrr, hpairRhoSigma]
    norm_num
  have hsupport : ∀ x : h.H, (x : G) ∉ h.K →
      alpha x = 0 ∧ beta x = 0 := by
    intro x hx
    constructor
    · exact inducedFromSub_eq_zero_of_not_mem h.K h.H hKleH h.index_K_H hx
    · exact inducedFromSub_eq_zero_of_not_mem h.K h.H hKleH h.index_K_H hx
  exact ⟨halphaGen, hbetaGen, halphaOne, hbetaOne, halphaT, hbetaT,
    halphaNorm, hbetaNorm, halphaBeta, hsupport⟩

end

end CFSG.GorensteinWalter
