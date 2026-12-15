/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/UnitaryHigherBorelOvergroups.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.ClassicalGroups.UnitaryFlag.GramForm
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalGroups.UnitaryFlag.HyperbolicData
public import CFSG.ClassicalGroups.UnitaryFlag.HyperbolicWeyl
public import CFSG.Fischer.F4
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Universal.Unitary.Basic
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagData
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearUnitaryField
public import CFSG.LocalAnalysis.ComponentInitial.SymplecticHigherDescents
public import CFSG.LocalAnalysis.ComponentInitial.SymplecticTorusWeylMatrices
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherBruhat
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherParabolicData
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherReducedWord
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherRootTransport
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherSubflag
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Bilinear
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Properties
public import Mathlib.LinearAlgebra.BilinearMap
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.BilinearForm.Isometry
public import TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Bruhat
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical

public section

namespace CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher

open CFSG.ClassicalGroups.UnitaryFlag CFSG.LinearGroups CFSG.LocalAnalysis.ComponentInitial
open scoped Pointwise
open CFSG.LocalAnalysis.ComponentInitial.SymplecticTorusWeyl (IsLinePerm)
open CFSG.LocalAnalysis.ComponentInitial.SymplecticHigher (IsSpReducedWord exists_word_length_eq
  spLength_eq_invCount)

variable {p f : ℕ} {K : Type} [Field K] {r ε : ℕ}

variable (ε) in
@[expose] def overgroupCuts (h : UnitaryFieldData p f K) (c : K) (hc : c ∈ h.traceZero)
    (A : Subgroup (hypSU h r ε)) : Set ℕ :=
  {i | ∃ k : Fin r, (k : ℕ) + 1 = i ∧ uWeylRep ε h k c hc ∉ A}

theorem overgroupCuts_subset (h : UnitaryFieldData p f K) {c : K} (hc : c ∈ h.traceZero)
    (A : Subgroup (hypSU h r ε)) : overgroupCuts ε h c hc A ⊆ Set.Icc 1 r := by
  rintro _ ⟨k, rfl, -⟩
  exact ⟨by omega, k.2⟩

theorem add_one_mem_overgroupCuts_iff (h : UnitaryFieldData p f K) {c : K}
    (hc : c ∈ h.traceZero) (A : Subgroup (hypSU h r ε)) (k : Fin r) :
    (k : ℕ) + 1 ∈ overgroupCuts ε h c hc A ↔ uWeylRep ε h k c hc ∉ A := by
  constructor
  · rintro ⟨k', hk', hnot⟩
    obtain rfl : k' = k := Fin.ext (by omega)
    exact hnot
  · exact fun hnot => ⟨k, rfl, hnot⟩

theorem eq_flagStabilizer_overgroupCuts (h : UnitaryFieldData p f K) (hr : 1 ≤ r)
    (hε : ε ≤ 1) {c : K} (hc : c ∈ h.traceZero) (hc0 : c ≠ 0) (A : Subgroup (hypSU h r ε))
    (hBA : hypBorel h r ε ≤ A) : A = flagStabilizer h r ε (overgroupCuts ε h c hc A) := by
  set I := overgroupCuts ε h c hc A with hIdef
  have hI : I ⊆ Set.Icc 1 r := overgroupCuts_subset h hc A
  have hallowed : ∀ k : Fin r, (k : ℕ) + 1 ∉ I ↔ uWeylRep ε h k c hc ∈ A := fun k => by
    rw [hIdef, add_one_mem_overgroupCuts_iff, not_not]
  obtain ⟨hgen, hmemiff, -⟩ := unitary_subflag_generation h hr hε hc hc0 hI
  have hB := hypBorel_le_flagStabilizer (h := h) (ε := ε) hI
  apply le_antisymm
  ·
    intro g hg
    obtain ⟨w, b₁, hb₁, b₂, hb₂, rfl⟩ := exists_mem_uBruhatCell h hε hc hc0 g
    have hdot : weylElt h hc hc0 w.2 ∈ A := by
      have := mul_mem (mul_mem (inv_mem (hBA hb₁)) hg) (inv_mem (hBA hb₂))
      rwa [show b₁⁻¹ * (b₁ * weylElt h hc hc0 w.2 * b₂) * b₂⁻¹ = weylElt h hc hc0 w.2 by
        group] at this
    have hwA : (hypBorel h r ε).map (MulAut.conj (weylElt h hc hc0 w.2)).toMonoidHom ≤ A := by
      rintro _ ⟨b, hb, rfl⟩
      exact mul_mem (mul_mem hdot (hBA hb)) (inv_mem hdot)
    obtain ⟨l, hlen, hprod⟩ := exists_word_length_eq _ (w : Equiv.Perm (Fin r ⊕ Fin r)) w.2 rfl
    have hred : IsSpReducedWord (w : Equiv.Perm (Fin r ⊕ Fin r)) l :=
      ⟨hprod, by rw [hlen, spLength_eq_invCount w.2]⟩
    have hall := unitary_reduced_word_extraction h hc hc0 A hBA l _ w.2 hwA hred
    have hmono : IsLinePerm (weylPerm (ε := ε) (w : Equiv.Perm (Fin r ⊕ Fin r)))
        (((uWordProd ε h c hc l : hypSU h r ε) : GL (HypIndex r ε) K) :
          Matrix (HypIndex r ε) (HypIndex r ε) K) := by
      rw [← hprod]
      exact isLinePerm_uWordProd hc hc0 l
    obtain ⟨t, ht, hteq⟩ := exists_torus_of_isLinePerm hc hc0 w.2 hmono
    have hword : uWordProd ε h c hc l ∈ flagStabilizer h r ε I := by
      rw [hgen]
      exact Subgroup.mem_sup_right (uWordProd_mem_closure hc fun k hk =>
        (hallowed k).mpr (hall k hk))
    have hw' : weylElt h hc hc0 w.2 = uWordProd ε h c hc l * t⁻¹ := by
      rw [hteq, mul_inv_cancel_right]
    rw [hw']
    exact mul_mem (mul_mem (hB hb₁) (mul_mem hword (hB (inv_mem (hypTorus_le_hypBorel h ht)))))
      (hB hb₂)
  ·
    rw [hgen]
    refine sup_le hBA ((Subgroup.closure_le _).mpr ?_)
    rintro _ ⟨k, hk, rfl⟩
    exact (hallowed k).mp hk

theorem unitary_Borel_overgroups (h : UnitaryFieldData p f K) (hr : 1 ≤ r) (hε : ε ≤ 1)
    {c : K} (hc : c ∈ h.traceZero) (hc0 : c ≠ 0) (A : Subgroup (hypSU h r ε))
    (hBA : hypBorel h r ε ≤ A) :
    overgroupCuts ε h c hc A ⊆ Set.Icc 1 r ∧
    A = flagStabilizer h r ε (overgroupCuts ε h c hc A) ∧
    (∀ I ⊆ Set.Icc 1 r, A = flagStabilizer h r ε I → I = overgroupCuts ε h c hc A) ∧
    ∀ {c' : K} (hc' : c' ∈ h.traceZero), c' ≠ 0 →
      overgroupCuts ε h c' hc' A = overgroupCuts ε h c hc A := by
  have huniq : ∀ {c' : K} (hc' : c' ∈ h.traceZero), c' ≠ 0 → ∀ I ⊆ Set.Icc 1 r,
      A = flagStabilizer h r ε I → I = overgroupCuts ε h c' hc' A := by
    intro c' hc' hc0' I hI hAI
    obtain ⟨-, hmemiff, -⟩ := unitary_subflag_generation h hr hε hc' hc0' hI
    ext i
    constructor
    · intro hi
      obtain ⟨hi1, hir⟩ := hI hi
      refine ⟨⟨i - 1, by omega⟩, by change i - 1 + 1 = i; omega, fun hmem => ?_⟩
      rw [hAI] at hmem
      exact (hmemiff _).mp hmem (by
        rw [show ((⟨i - 1, by omega⟩ : Fin r) : ℕ) + 1 = i by
          change i - 1 + 1 = i
          omega]
        exact hi)
    · rintro ⟨k, rfl, hnot⟩
      by_contra hk
      rw [hAI] at hnot
      exact hnot ((hmemiff k).mpr hk)
  refine ⟨overgroupCuts_subset h hc A, eq_flagStabilizer_overgroupCuts h hr hε hc hc0 A hBA,
    huniq hc hc0, fun hc' hc0' => ?_⟩
  exact (huniq hc' hc0' _ (overgroupCuts_subset h hc A)
    (eq_flagStabilizer_overgroupCuts h hr hε hc hc0 A hBA)).symm

end CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher
