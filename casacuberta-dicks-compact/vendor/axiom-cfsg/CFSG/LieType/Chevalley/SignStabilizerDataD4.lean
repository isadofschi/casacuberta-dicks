/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/SignStabilizerDataD4.lean`.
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

@[expose] def d4SignReps : List (List Bool) :=
  [[false, false, false, false], [true, false, false, false], [false, true, false, false], [true,
    true, false, false], [false, false, true, false]]

@[expose] def d4SignOrbit : List (List Bool × ℕ × List ℕ) :=
  [([false, false, false, false], 0, []), ([true, false, false, false], 1, []), ([true, false, true,
    false], 1, [0]), ([false, true, true, true], 1, [2, 0]), ([false, true, false, true], 1, [1, 2,
    0]), ([false, true, false, false], 2, []), ([false, true, true, false], 2, [1]), ([true, false,
    true, true], 2, [2, 1]), ([true, false, false, true], 2, [0, 2, 1]), ([true, true, false,
    false], 3, []), ([true, true, true, false], 3, [0]), ([false, false, true, true], 3, [2, 0]),
    ([false, false, false, true], 3, [3, 2, 0]), ([false, false, true, false], 4, []), ([true, true,
    true, true], 4, [2]), ([true, true, false, true], 4, [0, 2])]

@[expose] def d4SignStab0
    : StabCert where
  mask := [false, false, false, false]
  simple := [0, 1, 2, 3]
  elems :=
    [[0, 1, 2, 3]]

@[expose] def d4SignStab1
    : StabCert where
  mask := [true, false, false, false]
  simple := [1, 2, 3]
  elems :=
    [[0, 1, 2, 3], [4, 1, 5, 3], [11, 7, 0, 9], [17, 2, 0, 15], [18, 15, 0, 2], [21, 9, 0, 7], [23,
      3, 5, 1], [23, 3, 2, 1]]

@[expose] def d4SignStab2
    : StabCert where
  mask := [false, true, false, false]
  simple := [0, 2, 3]
  elems :=
    [[0, 1, 2, 3], [0, 6, 7, 3], [5, 14, 1, 9], [2, 17, 1, 13], [13, 20, 1, 2], [9, 21, 1, 5], [3,
      23, 7, 0], [3, 23, 2, 0]]

@[expose] def d4SignStab3
    : StabCert where
  mask := [true, true, false, false]
  simple := [2, 3, 12]
  elems :=
    [[0, 1, 2, 3], [4, 1, 5, 3], [0, 6, 7, 3], [4, 6, 12, 3], [11, 7, 0, 9], [5, 14, 1, 9], [18, 15,
      0, 2], [13, 20, 1, 2]]

@[expose] def d4SignStab4
    : StabCert where
  mask := [false, false, true, false]
  simple := [0, 1, 3, 22]
  elems :=
    [[0, 1, 2, 3], [5, 7, 8, 9], [2, 12, 11, 13], [12, 2, 14, 15], [13, 15, 16, 2], [7, 5, 17, 19],
      [9, 19, 18, 5], [19, 9, 20, 7], [1, 0, 17, 22], [15, 13, 21, 12], [3, 22, 18, 0], [22, 3, 20,
      1]]

theorem d4SignOrbit_check : OrbitCheck .D4 d4SignReps d4SignOrbit := by
  unfold OrbitCheck
  decide +kernel

theorem d4SignStab0_check
    : d4SignStab0.check d4Certificate = true := by
  decide +kernel

theorem d4SignStab0_passing
    : (d4SignStab0.passing d4Certificate).length ≤ 4 := by
  decide +kernel

theorem d4SignStab0_elemAb
    : d4SignStab0.checkElemAb d4Certificate = true := by
  decide +kernel

theorem d4SignStab1_check
    : d4SignStab1.check d4Certificate = true := by
  decide +kernel

theorem d4SignStab1_passing
    : (d4SignStab1.passing d4Certificate).length ≤ 4 := by
  decide +kernel

theorem d4SignStab1_elemAb
    : d4SignStab1.checkElemAb d4Certificate = true := by
  decide +kernel

theorem d4SignStab2_check
    : d4SignStab2.check d4Certificate = true := by
  decide +kernel

theorem d4SignStab2_passing
    : (d4SignStab2.passing d4Certificate).length ≤ 4 := by
  decide +kernel

theorem d4SignStab2_elemAb
    : d4SignStab2.checkElemAb d4Certificate = true := by
  decide +kernel

theorem d4SignStab3_check
    : d4SignStab3.check d4Certificate = true := by
  decide +kernel

theorem d4SignStab3_passing
    : (d4SignStab3.passing d4Certificate).length ≤ 4 := by
  decide +kernel

theorem d4SignStab3_elemAb
    : d4SignStab3.checkElemAb d4Certificate = true := by
  decide +kernel

theorem d4SignStab4_check
    : d4SignStab4.check d4Certificate = true := by
  decide +kernel

theorem d4SignStab4_passing
    : (d4SignStab4.passing d4Certificate).length ≤ 4 := by
  decide +kernel

theorem d4SignStab4_elemAb
    : d4SignStab4.checkElemAb d4Certificate = true := by
  decide +kernel

theorem card_kernelPosStabilizer_le_D4
    : ∀ ρ < d4SignReps.length,
    Nat.card (kernelPosStabilizer (maskChar (τ := .D4) (listMask (d4SignReps.getD ρ [])))) ≤ 4 := by
  intro ρ hρ
  have hlen : d4SignReps.length = 5 := rfl
  rw [hlen] at hρ
  interval_cases ρ
  · exact (StabCert.card_kernelPosStabilizer_le d4Certificate_check d4SignStab0_check).trans
      d4SignStab0_passing
  · exact (StabCert.card_kernelPosStabilizer_le d4Certificate_check d4SignStab1_check).trans
      d4SignStab1_passing
  · exact (StabCert.card_kernelPosStabilizer_le d4Certificate_check d4SignStab2_check).trans
      d4SignStab2_passing
  · exact (StabCert.card_kernelPosStabilizer_le d4Certificate_check d4SignStab3_check).trans
      d4SignStab3_passing
  · exact (StabCert.card_kernelPosStabilizer_le d4Certificate_check d4SignStab4_check).trans
      d4SignStab4_passing

theorem kernelPosStabilizer_comm_sq_D4
    : ∀ ρ < d4SignReps.length, ∀ ω ω' : WeylGroup .D4,
    ω ∈ kernelPosStabilizer (maskChar (listMask (d4SignReps.getD ρ []))) →
    ω' ∈ kernelPosStabilizer (maskChar (listMask (d4SignReps.getD ρ []))) →
      ω * ω' = ω' * ω ∧ ω * ω = 1 := by
  intro ρ hρ ω ω' hω hω'
  have hlen : d4SignReps.length = 5 := rfl
  rw [hlen] at hρ
  interval_cases ρ
  · exact StabCert.kernelPosStabilizer_comm_sq d4Certificate_check d4SignStab0_check
      d4SignStab0_elemAb hω hω'
  · exact StabCert.kernelPosStabilizer_comm_sq d4Certificate_check d4SignStab1_check
      d4SignStab1_elemAb hω hω'
  · exact StabCert.kernelPosStabilizer_comm_sq d4Certificate_check d4SignStab2_check
      d4SignStab2_elemAb hω hω'
  · exact StabCert.kernelPosStabilizer_comm_sq d4Certificate_check d4SignStab3_check
      d4SignStab3_elemAb hω hω'
  · exact StabCert.kernelPosStabilizer_comm_sq d4Certificate_check d4SignStab4_check
      d4SignStab4_elemAb hω hω'

end CFSG.LieType.Chevalley
