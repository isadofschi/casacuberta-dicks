/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Classical/Symplectic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.RootSystem.Parabolic
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Classical.Symplectic.Basic
public import CFSG.LieType.Steinberg.Classical.Symplectic.Commutator
public import CFSG.LieType.Steinberg.Classical.Symplectic.RankOne
public import CFSG.LieType.Steinberg.Classical.Symplectic.Unipotent
public import CFSG.LieType.Steinberg.Classical.Symplectic.Weyl
public import CFSG.LieType.Steinberg.PartB
public import CFSG.LieType.Steinberg.PartBAssembly
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.Presentation
public import CFSG.LieType.Steinberg.Statement
public import CFSG.LieType.Universal.RootData
public import CFSG.LieType.Universal.SymplecticExtras
public import CFSG.LieType.Universal.SymplecticExtras.Matrices
public import CFSG.LieType.Universal.SymplecticRoots
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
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
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
import all CFSG.LieType.Universal.SymplecticRoots

public noncomputable section

namespace CFSG.LieType.Steinberg.Sp

open Matrix CFSG.LieType.Universal CFSG.LieType.Universal.Symplectic
  CFSG.LieType.Universal.Symplectic.SpExtras CFSG.LieType.RootSystem TauCeti.GLSymplecticFin

variable {n : ℕ} {F : Type} [Field F]

theorem exists_root_of_stdVec (r : RootSubgroupIndex n) :
    ∃ γ ∈ roots (isFiniteType_cartanC n) ∅, toStd n γ = stdVec r := by
  obtain ⟨w, k, hw⟩ := isStdOrbit_stdVec n r
  exact ⟨_, mem_roots_of_stdVec hw.symm, hw⟩

theorem natAbs_commC_one_one {α β : Fin n → ℤ} (hα : α ∈ roots (isFiniteType_cartanC n) ∅)
    (hβ : β ∈ roots (isFiniteType_cartanC n) ∅) (hαβ : α + β ≠ 0)
    (hr : α + β ∈ roots (isFiniteType_cartanC n) ∅)
    (h2 : toStd n (α + β) ⬝ᵥ toStd n (α + β) = 2) : (commC α β (1, 1)).natAbs = 1 := by
  obtain ⟨r, hr'⟩ := exists_stdVec_of_mem_roots hα
  obtain ⟨s, hs⟩ := exists_stdVec_of_mem_roots hβ
  obtain ⟨t, ht⟩ := exists_stdVec_of_mem_roots hr
  rw [commC_one_one hαβ, Exz_eq hr', Exz_eq hs, entryAt_eq _ ht]
  rcases coeff11_spec (r := r) (s := s) (ht.trans (by rw [toStd_add', hr', hs])) with h | h
  · exact h
  · rw [ht, h2] at h
    exact absurd h.2 (by norm_num)

theorem natAbs_commC_one_two {α β : Fin n → ℤ} (hα : α ∈ roots (isFiniteType_cartanC n) ∅)
    (hβ : β ∈ roots (isFiniteType_cartanC n) ∅) (hαβ : α + β ≠ 0)
    (hr : α + 2 • β ∈ roots (isFiniteType_cartanC n) ∅) : (commC α β (1, 2)).natAbs = 1 := by
  obtain ⟨r, hr'⟩ := exists_stdVec_of_mem_roots hα
  obtain ⟨s, hs⟩ := exists_stdVec_of_mem_roots hβ
  obtain ⟨t, ht⟩ := exists_stdVec_of_mem_roots hr
  rw [commC_one_two hαβ, Exz_eq hr', Exz_eq hs, entryAt_eq _ ht]
  refine coeff21_spec (r := s) (s := r)
    (ht.trans (by rw [toStd_add', toStd_nsmul', hr', hs, add_comm])) ?_
  rw [hs, hr', add_comm]
  exact toStd_add_ne_zero hαβ

private theorem isUnit_of_natAbs_eq_one {z : ℤ} (h : z.natAbs = 1) : IsUnit (z : F) := by
  rcases Int.natAbs_eq_iff.1 h with rfl | rfl
  · simp
  · simp

theorem rankTwo (hn : 2 ≤ n) {O : CommOrder (Φ n F)}
    {C : (Fin n → ℤ) → (Fin n → ℤ) → ℕ × ℕ → ℤ} (hC : CommutatorFormula (x n F) O C)
    (i : Fin n) :
    ∃ δ ∈ roots (isFiniteType_cartanC n) ∅, ∃ γ ∈ roots (isFiniteType_cartanC n) ∅, δ + γ ≠ 0 ∧
      ∃ j : ℕ, (j = 1 ∨ j = 2) ∧ (Pi.single i 1 : Fin n → ℤ) = δ + j • γ ∧
        IsUnit (C δ γ (1, j) : F) := by
  have hsingle := (Φ n F).single_mem i
  by_cases hk : i.val + 1 < n
  ·
    set i' : Fin n := ⟨i.val + 1, hk⟩
    obtain ⟨δ, hδ, hδs⟩ := exists_root_of_stdVec (.positiveSum i i' (by
      rw [Fin.lt_def]
      exact Nat.lt_succ_self _))
    obtain ⟨γ, hγ, hγs⟩ := exists_root_of_stdVec (.negativeLong i')
    have hsum : δ + γ = Pi.single i 1 := by
      apply toStd_inj
      rw [toStd_add', hδs, hγs, toStd_single_of_lt' hk]
      simp only [stdVec, two_nsmul]
      abel
    have hne : δ + γ ≠ 0 := by
      rw [hsum]
      exact ne_zero_of_mem_roots hsingle
    have hp : (1, 1) ∈ expPairs (Φ n F) δ γ :=
      ⟨one_pos, one_pos, by rwa [one_smul, one_smul, hsum]⟩
    refine ⟨δ, hδ, γ, hγ, hne, 1, Or.inl rfl, by rw [one_smul, hsum], ?_⟩
    rw [cast_eq_commC hC hδ hγ hne hp]
    refine isUnit_of_natAbs_eq_one (natAbs_commC_one_one hδ hγ hne (hsum ▸ hsingle) ?_)
    rw [hsum, toStd_single_of_lt' hk]
    simp [dotProduct_sub, Fin.ext_iff]
  ·
    have hi : 1 ≤ i.val := by omega
    set k : Fin n := ⟨i.val - 1, by omega⟩
    have hki : k ≠ i := Fin.ne_of_val_ne (by simp only [k]; omega)
    obtain ⟨δ, hδ, hδs⟩ := exists_root_of_stdVec (.positiveLong k)
    obtain ⟨γ, hγ, hγs⟩ := exists_root_of_stdVec (.difference i k hki.symm)
    have hsum : δ + 2 • γ = Pi.single i 1 := by
      apply toStd_inj
      rw [toStd_add', toStd_nsmul', hδs, hγs, toStd_single_of_not_lt' hk]
      simp only [stdVec, two_nsmul]
      abel
    have hne : δ + γ ≠ 0 := by
      intro h
      have h' := congrArg (fun v => toStd n v i) h
      simp only [toStd_add', hδs, hγs, toStd_zero'] at h'
      simp [stdVec, Ne.symm hki] at h'
    have hp : (1, 2) ∈ expPairs (Φ n F) δ γ :=
      ⟨one_pos, two_pos, by rwa [one_smul, hsum]⟩
    refine ⟨δ, hδ, γ, hγ, hne, 2, Or.inr rfl, hsum.symm, ?_⟩
    rw [cast_eq_commC hC hδ hγ hne hp]
    exact isUnit_of_natAbs_eq_one (natAbs_commC_one_two hδ hγ hne (hsum ▸ hsingle))

theorem chevalleyExtras (hn : 2 ≤ n) (O : CommOrder (Φ n F))
    (C : (Fin n → ℤ) → (Fin n → ℤ) → ℕ × ℕ → ℤ) (hC : CommutatorFormula (x n F) O C) :
    ChevalleyExtras (rootDatum n F) F (x n F) C O where
  param := isParametrization
  comm := hC
  weyl i _ hβ := weyl i hβ
  rankOne i := rankOne i
  prodInjective f L hL hpos hsort := prodInjective f L hL hpos hsort
  rankTwo i := rankTwo hn hC i

theorem presentationB [Finite F] (hn : 2 ≤ n) : PresentationB (Φ := Φ n F) (x n F) :=
  presentationB_of rfl
    (fun O => ⟨commC, commC_natAbs_mem (F := F), commutatorFormula O⟩)
    (fun O C hC => chevalleyExtras hn O C hC)
    (bijective_stPi_of (isCTGroupDatum n F) (steinbergExtras n F)).2

theorem redundantR2 [Finite F] (hn : 2 ≤ n) : RedundantR2 (Φ n F) (rootDatum n F).rootGroup :=
  redundantR2_of rfl (fun O => ⟨commC, commutatorFormula O⟩)
    (fun O C hC => chevalleyExtras hn O C hC)
    (bijective_stPi_of (isCTGroupDatum n F) (steinbergExtras n F)).2

end CFSG.LieType.Steinberg.Sp
