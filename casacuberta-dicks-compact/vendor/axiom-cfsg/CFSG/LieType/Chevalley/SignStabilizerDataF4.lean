/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/SignStabilizerDataF4.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.SignCharacterCertificates
public import CFSG.LieType.Chevalley.SignCharacterMasks
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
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
public import Certificates.Certificate113
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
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
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Matrix.Basic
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
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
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
public import Mathlib.RingTheory.Nilpotent.Exp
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
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley

@[expose] def f4SignReps : List (List Bool) :=
  [[false, false, false, false], [true, false, false, false], [false, false, true, false]]

@[expose] def f4SignOrbit : List (List Bool × ℕ × List ℕ) :=
  [([false, false, false, false], 0, []), ([true, false, false, false], 1, []), ([true, true, false,
    false], 1, [0]), ([false, true, true, false], 1, [1, 0]), ([false, true, true, true], 1, [2, 1,
    0]), ([true, true, false, true], 1, [1, 2, 1, 0]), ([false, true, false, true], 1, [3, 2, 1,
    0]), ([true, false, false, true], 1, [0, 1, 2, 1, 0]), ([true, true, true, true], 1, [3, 1, 2,
    1, 0]), ([true, false, true, true], 1, [3, 0, 1, 2, 1, 0]), ([true, true, true, false], 1, [2,
    3, 1, 2, 1, 0]), ([true, false, true, false], 1, [2, 3, 0, 1, 2, 1, 0]), ([false, true, false,
    false], 1, [1, 2, 3, 1, 2, 1, 0]), ([false, false, true, false], 2, []), ([false, false, true,
    true], 2, [2]), ([false, false, false, true], 2, [3, 2])]

@[expose] def f4SignStab0
    : StabCert where
  mask := [false, false, false, false]
  simple := [0, 1, 2, 3]
  elems :=
    [[0, 1, 2, 3]]

@[expose] def f4SignStab1
    : StabCert where
  mask := [true, false, false, false]
  simple := [1, 2, 3, 43]
  elems :=
    [[0, 1, 2, 3], [4, 5, 2, 3], [12, 0, 8, 3], [20, 0, 8, 10], [28, 5, 2, 17], [29, 0, 17, 2], [28,
      1, 2, 24], [34, 5, 10, 8], [34, 1, 10, 16], [38, 13, 3, 8], [38, 7, 3, 16], [42, 21, 3, 2]]

@[expose] def f4SignStab2
    : StabCert where
  mask := [false, false, true, false]
  simple := [0, 1, 3, 7]
  elems :=
    [[0, 1, 2, 3], [0, 7, 9, 10], [0, 15, 19, 2]]

theorem f4SignOrbit_check : OrbitCheck .F4 f4SignReps f4SignOrbit := by
  unfold OrbitCheck
  decide +kernel

theorem f4SignStab0_check
    : f4SignStab0.check f4Certificate = true := by
  decide +kernel

theorem f4SignStab0_passing
    : (f4SignStab0.passing f4Certificate).length ≤ 1 := by
  decide +kernel

theorem f4SignStab1_check
    : f4SignStab1.check f4Certificate = true := by
  decide +kernel

theorem f4SignStab1_passing
    : (f4SignStab1.passing f4Certificate).length ≤ 1 := by
  decide +kernel

theorem f4SignStab2_check
    : f4SignStab2.check f4Certificate = true := by
  decide +kernel

theorem f4SignStab2_passing
    : (f4SignStab2.passing f4Certificate).length ≤ 1 := by
  decide +kernel

theorem card_kernelPosStabilizer_le_F4
    : ∀ ρ < f4SignReps.length,
    Nat.card (kernelPosStabilizer (maskChar (τ := .F4) (listMask (f4SignReps.getD ρ [])))) ≤ 1 := by
  intro ρ hρ
  have hlen : f4SignReps.length = 3 := rfl
  rw [hlen] at hρ
  interval_cases ρ
  · exact (StabCert.card_kernelPosStabilizer_le f4Certificate_check f4SignStab0_check).trans
      f4SignStab0_passing
  · exact (StabCert.card_kernelPosStabilizer_le f4Certificate_check f4SignStab1_check).trans
      f4SignStab1_passing
  · exact (StabCert.card_kernelPosStabilizer_le f4Certificate_check f4SignStab2_check).trans
      f4SignStab2_passing

end CFSG.LieType.Chevalley
