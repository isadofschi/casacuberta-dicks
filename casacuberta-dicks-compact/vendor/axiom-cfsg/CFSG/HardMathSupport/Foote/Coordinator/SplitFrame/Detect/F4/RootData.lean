/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/HardMathSupport/Foote/Coordinator/SplitFrame/Detect/F4/RootData.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.KCore
public import CFSG.LieType.Chevalley.RootCommutatorPairs
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LocalAnalysis.SeitzReduction.LongRootPairsRoots
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Lattice.SteinbergBIListMatrix
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.Order.SupIndep
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.DetectF4

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.SeitzReduction
open CFSG.LieType.Steinberg.Adjoint

@[expose] def theta : Fin Tag.F4.rank → ℤ := ![2, 3, 4, 2]

theorem theta_eq : theta = highRoot .F4 := rfl

@[expose] def alpha1 : Fin Tag.F4.rank → ℤ := ![1, 0, 0, 0]

@[expose] def root1342 : Fin Tag.F4.rank → ℤ := ![1, 3, 4, 2]

@[expose] def mRoots : List (Fin Tag.F4.rank → ℤ) :=
  [![1, 1, 0, 0], ![1, 1, 1, 0], ![1, 1, 1, 1], ![1, 1, 2, 0], ![1, 1, 2, 1], ![1, 1, 2, 2],
    ![1, 2, 2, 0], ![1, 2, 2, 1], ![1, 2, 2, 2], ![1, 2, 3, 1], ![1, 2, 3, 2], ![1, 2, 4, 2]]

@[expose] def sRoots1 : List (Fin Tag.F4.rank → ℤ) := [![1, 0, 0, 0], ![1, 3, 4, 2]]

theorem theta_mem : theta ∈ rootFinset .F4 := by decide +kernel

theorem deg_bounds : ∀ β ∈ rootFinset .F4, -2 ≤ β 0 ∧ β 0 ≤ 2 := by decide +kernel

theorem deg_eq_two : ∀ β ∈ rootFinset .F4, β 0 = 2 → β = theta := by decide +kernel

theorem deg_eq_neg_two : ∀ β ∈ rootFinset .F4, β 0 = -2 → β = -theta := by decide +kernel

theorem deg_eq_pairing : ∀ β ∈ rootFinset .F4,
    2 * iform β theta = iform theta theta * β 0 := by decide +kernel

theorem commCandidates_theta_data : ∀ β ∈ rootFinset .F4, (β 0 = 0 ∨ β 0 = 1) →
    ∀ p ∈ commCandidates, p.1 • theta + p.2 • β ∉ rootFinset .F4 := by decide +kernel

theorem theta_ne_of_deg : ∀ β ∈ rootFinset .F4, (β 0 = 0 ∨ β 0 = 1) → theta ≠ β ∧ theta ≠ -β := by
  decide +kernel

theorem deg_one_roots : ∀ β ∈ rootFinset .F4, β 0 = 1 →
    (β ∈ mRoots ∧ β 1 % 3 ≠ 0) ∨ (β ∈ sRoots1 ∧ β 1 % 3 = 0) := by decide +kernel

end CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.DetectF4
