/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderGlauberman/TheoremA.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionProduct
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassSumFormula
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.DihedralStructure
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Hyp12OfHyp11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Lemma19
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.MainTheoremInfra
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Coherence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma22
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma24
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25Core
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma33
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma34
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Remark31
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Theorem32
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumEvenParity
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumOddParity
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma41
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma42
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.NuHatOrbit
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Theorem43
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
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
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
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
public import Mathlib.RingTheory.Localization.Rat
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.RationalRoot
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Bender--Glauberman Theorem A

The proof follows the paper's two cases.  When `|S| ≠ 4`, Lemma 2.5 and the
exceptional index-four use of Lemma 3.4 give the bounds.  When `|S| = 4`, the
principal `deltaNu` component is a four-term signed-irreducible sum and Lemma
2.2 identifies its reciprocal-degree sum with `2k² / |G:H|`.
-/

noncomputable section

open scoped BigOperators
open scoped commutatorElement
open scoped Pointwise

namespace CFSG.BenderGlauberman

open GorensteinWalter
open Theory.Character

attribute [local instance] Fintype.ofFinite
attribute [local instance] Classical.propDecidable

universe u

/-- Theorem A: `1/3 < 2k²·|G:H|⁻¹ < 3`. -/
public theorem theorem_A {G : Type u} [Group G] [Finite G] (c : Hyp11 G) :
    (1 / 3 : ℚ) < (2 * (c.k : ℚ) ^ 2) / (c.H.index : ℚ) ∧
      (2 * (c.k : ℚ) ^ 2) / (c.H.index : ℚ) < 3 := by
  classical
  let h12 : Hyp12 c := hyp12_of_hyp11 c
  by_cases hS4 : Nat.card (↥(c.S : Subgroup G)) = 4
  · have hS4' : Section4Hyp c := hS4
    have hSC : Section3Hyp c := main_section3Hyp_of_section4 c hS4'
    rcases main_principal_delta_decomposition_of_section4 c h12 hSC hS4' with
      ⟨psi, hpsi, _horth, hdeltasum, _hpair, hpsit, hdegree⟩
    have hprincipalSum :
        scalarProduct G (1 : ClassFunction G) (∑ i, psi i) = 1 := by
      rw [← hdeltasum]
      exact main_delta_trivial_principal_pairing c h12
    rcases main_exists_principal_in_four_sum psi hpsi hprincipalSum with
      ⟨iPrincipal, hiPrincipal⟩
    choose n hn using hdegree
    have hnPrincipal : n iPrincipal = 1 := by
      have hcast : (n iPrincipal : ℂ) = 1 := by
        rw [(hn iPrincipal).1, hiPrincipal]
        simp
      exact_mod_cast hcast
    have hnne : ∀ i, n i ≠ -1 := by
      intro i
      exact main_signed_degree_ne_neg_one c hS4' (hpsi i) (hpsit i)
        (hn i).1 (hn i).2
    have hpsiSum : (∑ i, psi i 1) = 0 := by
      have hfun := congrFun hdeltasum (1 : G)
      rw [main_deltaNu_one_eq_zero c h12 (main_principalIrr c)] at hfun
      simpa using hfun.symm
    have hnSumC : (∑ i, (n i : ℂ)) = 0 := by
      calc
        (∑ i, (n i : ℂ)) = ∑ i, psi i 1 := by
          apply Finset.sum_congr rfl
          intro i hi
          exact (hn i).1
        _ = 0 := hpsiSum
    have hnSum : ∑ i, n i = 0 := by exact_mod_cast hnSumC
    have hbounds := main_four_odd_reciprocal_bounds n
      (fun i => (hn i).2) hnne hnPrincipal hnSum
    have hExpand := main_four_reciprocal_sum c psi hpsi hdeltasum hpsit
    have hEquation := main_principal_delta_equation c h12
      (main_k1_eq_k2_of_section4 c hS4')
    rw [hExpand] at hEquation
    have hdegreeReciprocal : (∑ i, (psi i 1)⁻¹) =
        ∑ i, ((n i : ℤ) : ℂ)⁻¹ := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [← (hn i).1]
    rw [hdegreeReciprocal] at hEquation
    have hratio := main_ratio_eq_reciprocal_sum c n hEquation
    rw [hratio]
    exact hbounds
  · have hm : 4 ≤ (c.U.subgroupOf c.H0).index :=
      main_H0_index_ge_four_of_S_ne_four c h12 hS4
    rcases main_exists_lambda_sq_ne_one c h12 hm with ⟨l3, hl3⟩
    let nu : Irr (↥c.H0) :=
      ⟨LambdaChar l3.1, (isLinearCharacter_of_hom l3.1).1⟩
    have hnus : conjChar c.H0 (s_normalizes_H0 c h12) nu.1 ≠ nu.1 := by
      simpa [nu] using main_lambda_not_fixed_by_s c h12 hl3
    have hchi : IsPMIrr G (tildeNu c h12 nu) := by
      have hgen : IsGeneralizedCharacter (tildeNu c h12 nu) :=
        tildeNu_isGeneralized c h12 nu
      have hnorm : scalarProduct G (tildeNu c h12 nu) (tildeNu c h12 nu) = 1 := by
        have h := tildeNu_norm c h12 nu
        simp [hnus] at h
        simpa [normSq] using h
      rcases norm_one_signed_irreducible hgen hnorm with ⟨psi, hpsi, hcase⟩
      rcases hcase with hcase | hcase
      · exact Or.inl (by simpa [hcase] using hpsi)
      · exact Or.inr (by simpa [hcase] using hpsi)
    have hnuB : nu ∈ BOf c h12 (tildeNu c h12 nu) := by
      rw [BOf_mem_iff]
      have h := tildeNu_norm c h12 nu
      simp [hnus] at h
      have hself : scalarProduct G (tildeNu c h12 nu)
          (tildeNu c h12 nu) = 1 := by
        simpa [normSq] using h
      rw [hself]
      norm_num
    have horbit : (orbit c.H0 c.U nu.1).card =
        (c.U.subgroupOf c.H0).index := by
      apply main_linear_orbit_card c h12
      change IsLinearCharacter (fun x : ↥c.H0 => (l3.1 x : ℂ))
      exact isLinearCharacter_of_hom l3.1
    have hnut : tildeNu c h12 nu c.t = 2 * nu.1 (tH0 c) := by
      by_cases hfour : (orbit c.H0 c.U nu.1).card = 4
      · have hindex : (c.U.subgroupOf c.H0).index = 4 := by
          rw [← horbit]
          exact hfour
        have hSC : Section3Hyp c :=
          main_section3Hyp_of_H0_index_four c h12 hindex
        exact (lemma_3_4 c h12 hSC hchi hnuB hnus (Or.inr horbit)).2
      · exact tildeNu_at_t c h12 hnus (by
          intro hexception
          exact hfour hexception.1)
    have hnut' : tildeNu c h12
        ⟨LambdaChar l3.1, (isLinearCharacter_of_hom l3.1).1⟩ c.t =
          2 * (l3.1 (tH0 c) : ℂ) := by
      simpa [nu, LambdaChar] using hnut
    rcases lemma_2_5 c h12 hm hl3 hnut' with
      ⟨phi, _hphi, _hphiNe, _hphit, hlower, hmiddle, hupper⟩
    constructor
    · have hreal : (1 / 3 : ℝ) <
          ↑((2 * (c.k : ℚ) ^ 2) / (c.H.index : ℚ) : ℚ) := by
        nlinarith
      apply (Rat.cast_lt (K := ℝ)).mp
      simpa using hreal
    · have hreal :
          ↑((2 * (c.k : ℚ) ^ 2) / (c.H.index : ℚ) : ℚ) < (3 : ℝ) := by
        linarith
      apply (Rat.cast_lt (K := ℝ)).mp
      simpa using hreal

end CFSG.BenderGlauberman
