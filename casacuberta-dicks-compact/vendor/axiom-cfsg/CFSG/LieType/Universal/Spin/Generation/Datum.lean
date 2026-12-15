/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Universal/Spin/Generation/Datum.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.ClassicalGroups.Orthogonal.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Universal.RootData
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.LieType.Universal.Spin.Chevalley.Frame
public import CFSG.LieType.Universal.Spin.Chevalley.Odd
public import CFSG.LieType.Universal.Spin.Chevalley.Plus
public import CFSG.LieType.Universal.Spin.Datum
public import CFSG.LieType.Universal.Spin.Forms
public import CFSG.LieType.Universal.Spin.Generation.Frame
public import CFSG.LieType.Universal.Spin.Roots.TypeB
public import CFSG.LieType.Universal.Spin.Roots.TypeD
public import CFSG.LieType.Universal.SpinClause0
public import CFSG.LieType.Universal.SpinOmega.Range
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.CliffordAlgebra.CentralSimple.Basic
public import TauCeti.LinearAlgebra.CliffordAlgebra.Grading
public import TauCeti.LinearAlgebra.CliffordAlgebra.PBW
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Basic
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Kernel
public import TauCeti.LinearAlgebra.QuadraticForm.CartanDieudonne.Basic
public import TauCeti.LinearAlgebra.QuadraticForm.OrthogonalGroup.Basic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.RepresentationTheory.Spin.Structure

public section

namespace CFSG.LieType.Universal.Spin

open QuadraticMap CFSG.ClassicalGroups.Orthogonal

section Perp

variable {n : ℕ} {K : Type} [Field K]

theorem eq_zero_of_polar_plusFrame_vec (hn : 3 ≤ n) {v : Fin n ⊕ Fin n → K}
    (hv : ∀ k r, polar (quadPlus n K) v ((plusFrame n K hn).vec k r) = 0) : v = 0 := by
  funext x
  rcases x with k | k
  · have h := hv k false
    rwa [plusFrame_vec, plusVec_false, polar_quadPlus_single_inr] at h
  · have h := hv k true
    rwa [plusFrame_vec, plusVec_true, polar_quadPlus_single_inl] at h

theorem eq_smul_oddZ_of_polar_oddFrame_vec {v : Fin n ⊕ Fin n ⊕ Unit → K}
    (hv : ∀ k r, polar (quadOdd n K) v ((oddFrame n K).vec k r) = 0) :
    v = v (.inr (.inr ())) • (oddFrame n K).z := by
  funext x
  rcases x with k | k | ⟨⟩
  · have h := hv k false
    rw [oddFrame_vec, oddVec_false, polar_quadOdd_single_inr_inl] at h
    simp [oddZ, h]
  · have h := hv k true
    rw [oddFrame_vec, oddVec_true, polar_quadOdd_single_inl] at h
    simp [oddZ, h]
  · simp [oddZ]

end Perp

theorem plusDatum_iSup_eq_top (n : ℕ) (K : Type) [Field K] (hn : 3 ≤ n) :
    ⨆ γ ∈ RootSystem.roots (isFiniteType_cartanD n) ∅, plusRootGroup n K hn γ = ⊤ := by
  have := isPerfect_spinGroup_quadPlus (K := K) hn
  refine (plusFrame n K hn).eq_top_of_longRoot_mem_of_eq_zero ?_
    (fun v hv => eq_zero_of_polar_plusFrame_vec hn hv) (range_spinAction_quadPlus hn).le
  intro i j hij s t c
  obtain ⟨γ, hγ, h⟩ := exists_mem_rootsD_toStdD_eq n hij (boolSign_eq_one_or_eq_neg_one s)
    (boolSign_eq_one_or_eq_neg_one t)
  have hmem : (plusFrame n K hn).longRoot hij s t (.ofAdd c) ∈ plusRootGroup n K hn γ := by
    rw [plusRootGroup_eq hn hij s t h]
    exact ⟨_, rfl⟩
  exact Subgroup.mem_iSup_of_mem γ (Subgroup.mem_iSup_of_mem hγ hmem)

theorem oddDatum_iSup_eq_top (n : ℕ) (K : Type) [Field K] (h2 : (2 : K) ≠ 0) (hn : 3 ≤ n) :
    ⨆ γ ∈ RootSystem.roots (isFiniteType_cartanB n) ∅, oddRootGroup n K γ = ⊤ := by
  have := isPerfect_spinGroup_quadOdd h2 hn
  refine (oddFrame n K).eq_top_of_root_mem ?_ ?_
    (fun v hv => ⟨_, eq_smul_oddZ_of_polar_oddFrame_vec hv⟩) (range_spinAction_quadOdd h2 hn).le
  · intro i j hij s t c
    have hγ := ofStdB_mem_rootsB n (Or.inl ⟨i, j, boolSign s, boolSign t, hij,
      boolSign_eq_one_or_eq_neg_one s, boolSign_eq_one_or_eq_neg_one t, rfl⟩)
    have hmem : (oddFrame n K).longRoot hij s t (.ofAdd c) ∈
        oddRootGroup n K (ofStdB n (Pi.single i (boolSign s) + Pi.single j (boolSign t))) := by
      rw [oddRootGroup_eq_long hij s t (toStdB_ofStdB n _)]
      exact ⟨_, rfl⟩
    exact Subgroup.mem_iSup_of_mem _ (Subgroup.mem_iSup_of_mem hγ hmem)
  · intro i s c
    have hγ := ofStdB_mem_rootsB n (Or.inr ⟨i, boolSign s, boolSign_eq_one_or_eq_neg_one s, rfl⟩)
    have hmem : (oddFrame n K).shortRoot i s (.ofAdd c) ∈
        oddRootGroup n K (ofStdB n (Pi.single i (boolSign s))) := by
      rw [oddRootGroup_eq_short i s (toStdB_ofStdB n _)]
      exact ⟨_, rfl⟩
    exact Subgroup.mem_iSup_of_mem _ (Subgroup.mem_iSup_of_mem hγ hmem)

end CFSG.LieType.Universal.Spin
