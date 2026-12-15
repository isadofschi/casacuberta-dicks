/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/SignStabilizerDataE8Inputs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.SignCharacterCertificates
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

@[expose] def e8SignReps : List (List Bool) :=
  [[false, false, false, false, false, false, false, false], [true, false, false, false, false,
    false, false, false], [true, true, false, false, false, false, false, false]]

@[expose] def e8SignOrbit : List (List Bool × ℕ × List ℕ) :=
  [([false, false, false, false, false, false, false, false], 0, []), ([true, false, false, false,
    false, false, false, false], 1, []), ([true, false, true, false, false, false, false, false], 1,
    [0]), ([false, false, true, true, false, false, false, false], 1, [2, 0]), ([false, true, false,
    true, true, false, false, false], 1, [3, 2, 0]), ([false, true, false, false, true, false,
    false, false], 1, [1, 3, 2, 0]), ([false, true, false, false, true, true, false, false], 1, [4,
    3, 2, 0]), ([false, true, false, true, true, true, false, false], 1, [4, 1, 3, 2, 0]), ([false,
    true, false, false, false, true, true, false], 1, [5, 4, 3, 2, 0]), ([false, false, true, true,
    false, true, false, false], 1, [3, 4, 1, 3, 2, 0]), ([false, true, false, true, false, true,
    true, false], 1, [5, 4, 1, 3, 2, 0]), ([false, true, false, false, false, false, true, true], 1,
    [6, 5, 4, 3, 2, 0]), ([true, false, true, false, false, true, false, false], 1, [2, 3, 4, 1, 3,
    2, 0]), ([false, false, true, true, true, true, true, false], 1, [5, 3, 4, 1, 3, 2, 0]),
    ([false, true, false, true, false, false, true, true], 1, [6, 5, 4, 1, 3, 2, 0]), ([false, true,
    false, false, false, false, false, true], 1, [7, 6, 5, 4, 3, 2, 0]), ([true, false, false,
    false, false, true, false, false], 1, [0, 2, 3, 4, 1, 3, 2, 0]), ([true, false, true, false,
    true, true, true, false], 1, [5, 2, 3, 4, 1, 3, 2, 0]), ([false, false, true, false, true,
    false, true, false], 1, [4, 5, 3, 4, 1, 3, 2, 0]), ([false, false, true, true, true, false,
    true, true], 1, [6, 5, 3, 4, 1, 3, 2, 0]), ([false, true, false, true, false, false, false,
    true], 1, [7, 6, 5, 4, 1, 3, 2, 0]), ([true, false, false, false, true, true, true, false], 1,
    [5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, false, true, true, true, false, true, false], 1, [4, 5, 2,
    3, 4, 1, 3, 2, 0]), ([true, false, true, false, true, false, true, true], 1, [6, 5, 2, 3, 4, 1,
    3, 2, 0]), ([false, false, true, false, true, true, true, true], 1, [6, 4, 5, 3, 4, 1, 3, 2,
    0]), ([false, false, true, true, true, false, false, true], 1, [7, 6, 5, 3, 4, 1, 3, 2, 0]),
    ([true, false, false, true, true, false, true, false], 1, [4, 5, 0, 2, 3, 4, 1, 3, 2, 0]),
    ([true, false, false, false, true, false, true, true], 1, [6, 5, 0, 2, 3, 4, 1, 3, 2, 0]),
    ([true, true, false, true, false, false, true, false], 1, [3, 4, 5, 2, 3, 4, 1, 3, 2, 0]),
    ([true, false, true, true, true, true, true, true], 1, [6, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true,
    false, true, false, true, false, false, true], 1, [7, 6, 5, 2, 3, 4, 1, 3, 2, 0]), ([false,
    false, true, false, false, true, false, true], 1, [5, 6, 4, 5, 3, 4, 1, 3, 2, 0]), ([false,
    false, true, false, true, true, false, true], 1, [7, 6, 4, 5, 3, 4, 1, 3, 2, 0]), ([true, true,
    true, true, false, false, true, false], 1, [3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, false,
    false, true, true, true, true, true], 1, [6, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, false,
    false, false, true, false, false, true], 1, [7, 6, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true,
    false, false, false, false, true, false], 1, [1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true, true,
    false, true, false, true, true, true], 1, [6, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true, false,
    true, true, false, true, false, true], 1, [5, 6, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true, false,
    true, true, true, true, false, true], 1, [7, 6, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([false, false,
    true, false, false, true, true, true], 1, [7, 5, 6, 4, 5, 3, 4, 1, 3, 2, 0]), ([true, true,
    true, false, false, false, true, false], 1, [1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false,
    true, true, false, false, false, true, false], 1, [2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true,
    true, true, true, false, true, true, true], 1, [6, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true,
    false, false, true, false, true, false, true], 1, [5, 6, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true,
    false, false, true, true, true, false, true], 1, [7, 6, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true,
    true, false, false, false, true, true, true], 1, [6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true,
    true, false, true, true, true, false, true], 1, [5, 6, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true,
    true, false, true, false, true, false, true], 1, [7, 6, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true,
    false, true, true, false, true, true, true], 1, [7, 5, 6, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([false,
    false, true, false, false, false, true, false], 1, [6, 7, 5, 6, 4, 5, 3, 4, 1, 3, 2, 0]),
    ([false, true, true, true, false, false, true, false], 1, [2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2,
    0]), ([true, true, true, false, false, true, true, true], 1, [6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3,
    2, 0]), ([false, true, true, false, false, true, true, true], 1, [6, 2, 3, 4, 5, 0, 2, 3, 4, 1,
    3, 2, 0]), ([true, true, true, true, true, true, false, true], 1, [5, 6, 3, 4, 5, 0, 2, 3, 4, 1,
    3, 2, 0]), ([true, true, true, true, false, true, false, true], 1, [7, 6, 3, 4, 5, 0, 2, 3, 4,
    1, 3, 2, 0]), ([true, false, false, true, false, true, true, true], 1, [7, 5, 6, 4, 5, 0, 2, 3,
    4, 1, 3, 2, 0]), ([true, true, false, false, true, true, false, true], 1, [5, 6, 1, 3, 4, 5, 2,
    3, 4, 1, 3, 2, 0]), ([true, true, false, false, false, true, false, true], 1, [7, 6, 1, 3, 4, 5,
    2, 3, 4, 1, 3, 2, 0]), ([true, true, false, false, true, false, false, true], 1, [4, 5, 6, 3, 4,
    5, 2, 3, 4, 1, 3, 2, 0]), ([true, true, false, true, true, true, true, true], 1, [7, 5, 6, 3, 4,
    5, 2, 3, 4, 1, 3, 2, 0]), ([true, false, true, true, false, false, true, false], 1, [6, 7, 5, 6,
    4, 5, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false, true, true, false, true, false], 1, [3, 2,
    1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, true, false, true, true, true], 1,
    [6, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true, true, false, true, true, false,
    true], 1, [5, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true, true, false, false, true,
    false, true], 1, [7, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, false, true,
    true, false, true], 1, [5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, false,
    false, true, false, true], 1, [7, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true, true,
    false, true, false, false, true], 1, [4, 5, 6, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true,
    true, true, true, true, true, true], 1, [7, 5, 6, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true,
    false, false, true, false, false, true, false], 1, [6, 7, 5, 6, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]),
    ([true, true, false, true, true, false, false, true], 1, [4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2,
    0]), ([true, true, false, false, true, true, true, true], 1, [7, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1,
    3, 2, 0]), ([true, true, false, false, true, false, true, true], 1, [7, 4, 5, 6, 3, 4, 5, 2, 3,
    4, 1, 3, 2, 0]), ([true, true, false, true, true, false, true, false], 1, [6, 7, 5, 6, 3, 4, 5,
    2, 3, 4, 1, 3, 2, 0]), ([false, false, false, false, true, true, true, false], 1, [4, 3, 2, 1,
    3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false, true, true, true, true, true], 1, [6,
    3, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, true, true, true, false, true],
    1, [5, 6, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, true, false, true,
    false, true], 1, [7, 6, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true, true, true, true,
    false, false, true], 1, [4, 5, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true, true,
    false, true, true, true, true], 1, [7, 5, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false,
    true, true, true, true, false, false, true], 1, [4, 5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]),
    ([false, true, true, false, true, true, true, true], 1, [7, 5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3,
    2, 0]), ([true, true, true, false, true, false, true, true], 1, [7, 4, 5, 6, 3, 4, 5, 0, 2, 3,
    4, 1, 3, 2, 0]), ([true, true, true, true, true, false, true, false], 1, [6, 7, 5, 6, 3, 4, 5,
    0, 2, 3, 4, 1, 3, 2, 0]), ([true, false, true, true, false, false, false, true], 1, [3, 4, 5, 6,
    1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true, true, false, true, true, false, true, true], 1, [7,
    4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true, true, false, false, true, false, true,
    false], 1, [6, 7, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true, true, false, false, true,
    true, true, false], 1, [6, 7, 4, 5, 6, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false,
    false, false, true, false, false], 1, [5, 4, 3, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]),
    ([false, false, false, false, true, false, true, true], 1, [6, 4, 3, 2, 1, 3, 4, 5, 0, 2, 3, 4,
    1, 3, 2, 0]), ([false, false, false, true, false, true, false, true], 1, [5, 6, 3, 2, 1, 3, 4,
    5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false, true, true, true, false, true], 1, [7, 6, 3,
    2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, false, true, false, false, true],
    1, [4, 5, 6, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, true, true, true,
    true, true], 1, [7, 5, 6, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, false, false, true,
    false, false, false, true], 1, [3, 4, 5, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true,
    true, true, true, false, true, true], 1, [7, 4, 5, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]),
    ([true, true, true, false, true, false, true, false], 1, [6, 7, 5, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1,
    3, 2, 0]), ([false, false, false, true, false, false, false, true], 1, [3, 4, 5, 6, 2, 3, 4, 5,
    0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, true, true, false, true, true], 1, [7, 4, 5, 6,
    2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, false, true, false, true, false], 1,
    [6, 7, 5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true, true, false, true, true, true,
    false], 1, [6, 7, 4, 5, 6, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, false, true, false,
    false, false, false, true], 1, [2, 3, 4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true, false,
    true, true, false, false, true, true], 1, [7, 3, 4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]),
    ([true, true, false, true, true, true, true, false], 1, [6, 7, 4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1,
    3, 2, 0]), ([true, true, false, false, false, true, false, false], 1, [5, 6, 7, 4, 5, 6, 3, 4,
    5, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false, false, true, false, false, true], 1, [7, 6, 4,
    3, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false, true, false, true, true,
    true], 1, [7, 5, 6, 3, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, false,
    true, false, true, true], 1, [7, 4, 5, 6, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false,
    true, true, true, true, false, true, false], 1, [6, 7, 5, 6, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2,
    0]), ([true, false, false, true, false, false, true, true], 1, [7, 3, 4, 5, 6, 1, 3, 4, 5, 0, 2,
    3, 4, 1, 3, 2, 0]), ([true, true, true, true, true, true, true, false], 1, [6, 7, 4, 5, 6, 1, 3,
    4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false, true, false, false, true, true], 1, [7,
    3, 4, 5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, true, true, true, true,
    false], 1, [6, 7, 4, 5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, true, true, false,
    false, true, false, false], 1, [5, 6, 7, 4, 5, 6, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false,
    false, true, false, false, false, true, true], 1, [7, 2, 3, 4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3,
    2, 0]), ([true, false, true, true, false, true, true, false], 1, [6, 7, 3, 4, 5, 6, 1, 3, 4, 5,
    2, 3, 4, 1, 3, 2, 0]), ([true, true, false, true, false, true, false, false], 1, [5, 6, 7, 4, 5,
    6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false, true, false, false, true, false],
    1, [6, 7, 5, 6, 3, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, false, true,
    true, true, false], 1, [6, 7, 4, 5, 6, 2, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, false,
    false, true, false, true, true, false], 1, [6, 7, 3, 4, 5, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2,
    0]), ([true, true, true, true, false, true, false, false], 1, [5, 6, 7, 4, 5, 6, 1, 3, 4, 5, 0,
    2, 3, 4, 1, 3, 2, 0]), ([false, false, false, true, false, true, true, false], 1, [6, 7, 3, 4,
    5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, true, true, true, false, true, false,
    false], 1, [5, 6, 7, 4, 5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, false, true, false,
    false, true, true, false], 1, [6, 7, 2, 3, 4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true,
    false, true, true, true, true, false, false], 1, [5, 6, 7, 3, 4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1,
    3, 2, 0]), ([false, true, true, false, false, true, false, false], 1, [5, 6, 7, 4, 5, 6, 2, 1,
    3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([true, false, false, true, true, true, false, false], 1, [5,
    6, 7, 3, 4, 5, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false, true, true, true,
    false, false], 1, [5, 6, 7, 3, 4, 5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, false,
    true, false, true, true, false, false], 1, [5, 6, 7, 2, 3, 4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3,
    2, 0]), ([true, false, true, false, true, false, false, false], 1, [4, 5, 6, 7, 3, 4, 5, 6, 1,
    3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true, false, false, false, true, false, false, false], 1, [4,
    5, 6, 7, 3, 4, 5, 6, 1, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false, false, false, false, true,
    false, false, false], 1, [4, 5, 6, 7, 3, 4, 5, 6, 2, 3, 4, 5, 0, 2, 3, 4, 1, 3, 2, 0]), ([false,
    false, true, true, true, false, false, false], 1, [4, 5, 6, 7, 2, 3, 4, 5, 6, 1, 3, 4, 5, 2, 3,
    4, 1, 3, 2, 0]), ([false, true, false, true, false, false, false, false], 1, [3, 4, 5, 6, 7, 2,
    3, 4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([false, true, false, false, false, false, false,
    false], 1, [1, 3, 4, 5, 6, 7, 2, 3, 4, 5, 6, 1, 3, 4, 5, 2, 3, 4, 1, 3, 2, 0]), ([true, true,
    false, false, false, false, false, false], 2, []), ([true, true, true, false, false, false,
    false, false], 2, [0]), ([true, true, false, true, false, false, false, false], 2, [1]), ([true,
    true, true, true, false, false, false, false], 2, [1, 0]), ([false, true, true, true, false,
    false, false, false], 2, [2, 0]), ([true, false, true, true, true, false, false, false], 2, [3,
    1]), ([false, true, true, false, false, false, false, false], 2, [2, 1, 0]), ([true, false,
    false, true, true, false, false, false], 2, [3, 1, 0]), ([false, false, false, true, true,
    false, false, false], 2, [3, 2, 0]), ([false, false, true, false, true, false, false, false], 2,
    [2, 3, 1]), ([true, false, true, false, true, true, false, false], 2, [4, 3, 1]), ([true, false,
    false, false, true, true, false, false], 2, [4, 3, 1, 0]), ([false, false, false, false, true,
    true, false, false], 2, [4, 3, 2, 0]), ([false, false, true, true, true, true, false, false], 2,
    [4, 2, 3, 1]), ([true, false, true, false, false, true, true, false], 2, [5, 4, 3, 1]), ([true,
    false, false, false, false, true, true, false], 2, [5, 4, 3, 1, 0]), ([false, false, false,
    false, false, true, true, false], 2, [5, 4, 3, 2, 0]), ([false, true, false, true, false, true,
    false, false], 2, [3, 4, 2, 3, 1]), ([false, false, true, true, false, true, true, false], 2,
    [5, 4, 2, 3, 1]), ([true, false, true, false, false, false, true, true], 2, [6, 5, 4, 3, 1]),
    ([true, false, false, false, false, false, true, true], 2, [6, 5, 4, 3, 1, 0]), ([false, false,
    false, false, false, false, true, true], 2, [6, 5, 4, 3, 2, 0]), ([false, true, false, false,
    false, true, false, false], 2, [1, 3, 4, 2, 3, 1]), ([false, true, false, true, true, true,
    true, false], 2, [5, 3, 4, 2, 3, 1]), ([false, false, true, true, false, false, true, true], 2,
    [6, 5, 4, 2, 3, 1]), ([true, false, true, false, false, false, false, true], 2, [7, 6, 5, 4, 3,
    1]), ([true, false, false, false, false, false, false, true], 2, [7, 6, 5, 4, 3, 1, 0]),
    ([false, false, false, false, false, false, false, true], 2, [7, 6, 5, 4, 3, 2, 0]), ([false,
    true, false, false, true, true, true, false], 2, [5, 1, 3, 4, 2, 3, 1]), ([false, true, false,
    false, true, false, true, false], 2, [4, 5, 3, 4, 2, 3, 1]), ([false, true, false, true, true,
    false, true, true], 2, [6, 5, 3, 4, 2, 3, 1]), ([false, false, true, true, false, false, false,
    true], 2, [7, 6, 5, 4, 2, 3, 1]), ([false, true, false, true, true, false, true, false], 2, [4,
    5, 1, 3, 4, 2, 3, 1]), ([false, true, false, false, true, false, true, true], 2, [6, 5, 1, 3, 4,
    2, 3, 1]), ([false, true, false, false, true, true, true, true], 2, [6, 4, 5, 3, 4, 2, 3, 1]),
    ([false, true, false, true, true, false, false, true], 2, [7, 6, 5, 3, 4, 2, 3, 1]), ([false,
    false, true, true, false, false, true, false], 2, [3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true,
    false, true, true, true, true, true], 2, [6, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, false,
    false, true, false, false, true], 2, [7, 6, 5, 1, 3, 4, 2, 3, 1]), ([false, true, false, false,
    false, true, false, true], 2, [5, 6, 4, 5, 3, 4, 2, 3, 1]), ([false, true, false, false, true,
    true, false, true], 2, [7, 6, 4, 5, 3, 4, 2, 3, 1]), ([true, false, true, false, false, false,
    true, false], 2, [2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, true, true, false, true, true,
    true], 2, [6, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, false, true, false, true, false,
    true], 2, [5, 6, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, false, true, true, true, false, true],
    2, [7, 6, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, false, false, false, true, true, true], 2,
    [7, 5, 6, 4, 5, 3, 4, 2, 3, 1]), ([true, false, false, false, false, false, true, false], 2, [0,
    2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, true, false, false, true, true, true], 2, [6, 2,
    3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, true, true, true, true, false, true], 2, [5, 6, 3,
    4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, true, true, false, true, false, true], 2, [7, 6, 3, 4,
    5, 1, 3, 4, 2, 3, 1]), ([false, true, false, true, false, true, true, true], 2, [7, 5, 6, 4, 5,
    1, 3, 4, 2, 3, 1]), ([false, true, false, false, false, false, true, false], 2, [6, 7, 5, 6, 4,
    5, 3, 4, 2, 3, 1]), ([true, false, false, false, false, true, true, true], 2, [6, 0, 2, 3, 4, 5,
    1, 3, 4, 2, 3, 1]), ([true, false, true, false, true, true, false, true], 2, [5, 6, 2, 3, 4, 5,
    1, 3, 4, 2, 3, 1]), ([true, false, true, false, false, true, false, true], 2, [7, 6, 2, 3, 4, 5,
    1, 3, 4, 2, 3, 1]), ([false, false, true, false, true, false, false, true], 2, [4, 5, 6, 3, 4,
    5, 1, 3, 4, 2, 3, 1]), ([false, false, true, true, true, true, true, true], 2, [7, 5, 6, 3, 4,
    5, 1, 3, 4, 2, 3, 1]), ([false, true, false, true, false, false, true, false], 2, [6, 7, 5, 6,
    4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, false, false, true, true, false, true], 2, [5, 6, 0, 2,
    3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, false, false, false, true, false, true], 2, [7, 6,
    0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, true, true, true, false, false, true], 2, [4,
    5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, true, false, true, true, true, true], 2,
    [7, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, true, false, true, false, true, true],
    2, [7, 4, 5, 6, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, true, true, true, false, true,
    false], 2, [6, 7, 5, 6, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, false, true, true, false,
    false, true], 2, [4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, false, false, true,
    true, true, true], 2, [7, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, false, true,
    false, false, false, true], 2, [3, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, true,
    true, true, false, true, true], 2, [7, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false,
    true, false, true, false, true, false], 2, [6, 7, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false,
    false, true, false, true, true, true, false], 2, [6, 7, 4, 5, 6, 3, 4, 5, 1, 3, 4, 2, 3, 1]),
    ([true, true, true, true, false, false, false, true], 2, [3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2,
    3, 1]), ([true, false, false, true, true, false, true, true], 2, [7, 4, 5, 6, 0, 2, 3, 4, 5, 1,
    3, 4, 2, 3, 1]), ([true, false, false, false, true, false, true, false], 2, [6, 7, 5, 6, 0, 2,
    3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, false, false, false, false, false, true], 2, [1, 3,
    4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, false, true, false, false, true, true],
    2, [7, 3, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, true, true, true, true, true,
    false], 2, [6, 7, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, true, false, false,
    true, false, false], 2, [5, 6, 7, 4, 5, 6, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, true,
    false, false, false, false, true], 2, [1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]),
    ([false, true, true, false, false, false, false, true], 2, [2, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3,
    4, 2, 3, 1]), ([true, true, true, true, false, false, true, true], 2, [7, 3, 4, 5, 6, 0, 2, 3,
    4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, false, true, true, true, true, false], 2, [6, 7, 4, 5,
    6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, false, false, false, false, true, true], 2,
    [7, 1, 3, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, false, true, false, true, true,
    false], 2, [6, 7, 3, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, true, true, false,
    true, false, false], 2, [5, 6, 7, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, true,
    true, false, false, false, true], 2, [2, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]),
    ([true, true, true, false, false, false, true, true], 2, [7, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3,
    4, 2, 3, 1]), ([false, true, true, false, false, false, true, true], 2, [7, 2, 3, 4, 5, 6, 0, 2,
    3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, true, true, false, true, true, false], 2, [6, 7, 3,
    4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, false, true, false, true, false,
    false], 2, [5, 6, 7, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, false, false,
    false, true, true, false], 2, [6, 7, 1, 3, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true,
    true, false, true, true, true, false, false], 2, [5, 6, 7, 3, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2,
    3, 1]), ([false, false, false, true, true, false, false, true], 2, [3, 2, 1, 3, 4, 5, 6, 0, 2,
    3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, true, true, false, false, true, true], 2, [7, 2, 1,
    3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, true, false, false, true, true,
    false], 2, [6, 7, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, true, false,
    false, true, true, false], 2, [6, 7, 2, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true,
    true, true, true, true, true, false, false], 2, [5, 6, 7, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2,
    3, 1]), ([true, true, false, false, true, true, false, false], 2, [5, 6, 7, 1, 3, 4, 5, 6, 2, 3,
    4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, false, false, true, false, false, false], 2, [4, 5, 6,
    7, 3, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, false, false, true, true, false,
    true], 2, [4, 3, 2, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, false,
    true, true, false, true, true], 2, [7, 3, 2, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]),
    ([false, true, true, true, false, true, true, false], 2, [6, 7, 2, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5,
    1, 3, 4, 2, 3, 1]), ([true, true, true, false, true, true, false, false], 2, [5, 6, 7, 1, 3, 4,
    5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, true, false, true, true, false, false],
    2, [5, 6, 7, 2, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, true, true, false, true,
    false, false, false], 2, [4, 5, 6, 7, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true,
    true, false, true, true, false, false, false], 2, [4, 5, 6, 7, 1, 3, 4, 5, 6, 2, 3, 4, 5, 1, 3,
    4, 2, 3, 1]), ([false, false, false, false, false, true, true, true], 2, [5, 4, 3, 2, 1, 3, 4,
    5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, false, false, true, true, true, true],
    2, [7, 4, 3, 2, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, false, true,
    true, true, true, false], 2, [6, 7, 3, 2, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]),
    ([false, true, true, true, true, true, false, false], 2, [5, 6, 7, 2, 1, 3, 4, 5, 6, 0, 2, 3, 4,
    5, 1, 3, 4, 2, 3, 1]), ([true, true, true, true, true, false, false, false], 2, [4, 5, 6, 7, 1,
    3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, true, true, true, false, false,
    false], 2, [4, 5, 6, 7, 2, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, true,
    true, false, false, false, false], 2, [3, 4, 5, 6, 7, 1, 3, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3,
    1]), ([false, false, false, false, false, false, true, false], 2, [6, 5, 4, 3, 2, 1, 3, 4, 5, 6,
    0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, false, false, false, true, false, true], 2,
    [7, 5, 4, 3, 2, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, false, false,
    true, false, true, false], 2, [6, 7, 4, 3, 2, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]),
    ([false, false, false, true, false, true, false, false], 2, [5, 6, 7, 3, 2, 1, 3, 4, 5, 6, 0, 2,
    3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, true, true, false, true, false, false, false], 2, [4, 5,
    6, 7, 2, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([true, false, false, true, false,
    false, false, false], 2, [3, 4, 5, 6, 7, 1, 3, 4, 5, 6, 0, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1]),
    ([false, false, false, true, false, false, false, false], 2, [3, 4, 5, 6, 7, 2, 3, 4, 5, 6, 0,
    2, 3, 4, 5, 1, 3, 4, 2, 3, 1]), ([false, false, true, false, false, false, false, false], 2, [2,
    3, 4, 5, 6, 7, 1, 3, 4, 5, 6, 2, 3, 4, 5, 1, 3, 4, 2, 3, 1])]

@[expose] def e8SignStab0
    : StabCert where
  mask := [false, false, false, false, false, false, false, false]
  simple := [0, 1, 2, 3, 4, 5, 6, 7]
  elems :=
    [[0, 1, 2, 3, 4, 5, 6, 7]]

@[expose] def e8SignStab1
    : StabCert where
  mask := [true, false, false, false, false, false, false, false]
  simple := [1, 2, 3, 4, 5, 6, 7, 192]
  elems :=
    [[0, 1, 2, 3, 4, 5, 6, 7], [8, 1, 9, 3, 4, 5, 6, 7], [23, 1, 0, 13, 4, 5, 6, 7], [37, 11, 0, 2,
      15, 5, 6, 7], [51, 3, 0, 2, 27, 5, 6, 7], [52, 27, 0, 2, 3, 17, 6, 7], [65, 15, 0, 2, 11, 17,
      6, 7], [66, 43, 0, 2, 3, 4, 19, 7], [79, 4, 0, 13, 1, 31, 6, 7], [80, 31, 0, 2, 11, 4, 19, 7],
      [81, 59, 0, 2, 3, 4, 5, 21], [93, 4, 9, 3, 1, 45, 6, 7], [94, 17, 0, 13, 1, 15, 19, 7], [95,
      47, 0, 2, 11, 4, 5, 21], [96, 75, 0, 2, 3, 4, 5, 6], [93, 4, 2, 3, 1, 54, 6, 7], [106, 17, 9,
      3, 1, 29, 19, 7], [107, 5, 0, 29, 1, 3, 33, 7], [108, 33, 0, 13, 1, 15, 5, 21], [109, 63, 0,
      2, 11, 4, 5, 6], [106, 17, 2, 3, 1, 39, 19, 7], [118, 5, 9, 15, 1, 13, 33, 7], [119, 33, 9, 3,
      1, 29, 5, 21], [120, 19, 0, 29, 1, 3, 17, 21], [121, 49, 0, 13, 1, 15, 5, 6], [118, 5, 2, 15,
      1, 24, 33, 7], [119, 33, 2, 3, 1, 39, 5, 21], [130, 5, 24, 4, 11, 2, 47, 7], [131, 19, 9, 15,
      1, 13, 17, 21], [132, 49, 9, 3, 1, 29, 5, 6], [133, 6, 0, 45, 1, 3, 4, 35], [134, 35, 0, 29,
      1, 3, 17, 6], [130, 5, 13, 4, 11, 9, 47, 7], [131, 19, 2, 15, 1, 24, 17, 21], [132, 49, 2, 3,
      1, 39, 5, 6], [142, 5, 38, 4, 3, 2, 59, 7], [143, 19, 24, 4, 11, 2, 31, 21], [144, 6, 9, 31,
      1, 13, 4, 35], [145, 35, 9, 15, 1, 13, 17, 6], [146, 21, 0, 45, 1, 3, 4, 19], [142, 5, 26, 4,
      3, 9, 59, 7], [130, 5, 3, 4, 26, 0, 61, 7], [143, 19, 13, 4, 11, 9, 31, 21], [144, 6, 2, 31,
      1, 24, 4, 35], [145, 35, 2, 15, 1, 24, 17, 6], [153, 19, 38, 4, 3, 2, 43, 21], [154, 6, 24,
      17, 11, 2, 15, 35], [155, 35, 24, 4, 11, 2, 31, 6], [156, 21, 9, 31, 1, 13, 4, 19], [157, 7,
      0, 61, 1, 3, 4, 5], [142, 5, 11, 4, 13, 0, 74, 7], [153, 19, 26, 4, 3, 9, 43, 21], [143, 19,
      3, 4, 26, 0, 45, 21], [154, 6, 13, 17, 11, 9, 15, 35], [155, 35, 13, 4, 11, 9, 31, 6], [156,
      21, 2, 31, 1, 24, 4, 19], [163, 6, 38, 17, 3, 2, 27, 35], [164, 35, 38, 4, 3, 2, 43, 6], [165,
      6, 39, 5, 27, 2, 3, 49], [166, 21, 24, 17, 11, 2, 15, 19], [167, 7, 9, 47, 1, 13, 4, 5], [142,
      5, 1, 15, 2, 0, 90, 7], [153, 19, 11, 4, 13, 0, 58, 21], [163, 6, 26, 17, 3, 9, 27, 35], [164,
      35, 26, 4, 3, 9, 43, 6], [154, 6, 3, 17, 26, 0, 29, 35], [155, 35, 3, 4, 26, 0, 45, 6], [165,
      6, 29, 5, 27, 9, 3, 49], [166, 21, 13, 17, 11, 9, 15, 19], [167, 7, 2, 47, 1, 24, 4, 5], [172,
      6, 53, 5, 15, 2, 11, 49], [173, 21, 38, 17, 3, 2, 27, 19], [174, 21, 39, 5, 27, 2, 3, 33],
      [175, 7, 24, 33, 11, 2, 15, 5], [142, 17, 1, 3, 2, 0, 104, 7], [153, 19, 1, 15, 2, 0, 73, 21],
      [163, 6, 11, 17, 13, 0, 42, 35], [164, 35, 11, 4, 13, 0, 58, 6], [172, 6, 42, 5, 15, 9, 11,
      49], [173, 21, 26, 17, 3, 9, 27, 19], [165, 6, 15, 5, 42, 0, 13, 49], [166, 21, 3, 17, 26, 0,
      29, 19], [174, 21, 29, 5, 27, 9, 3, 33], [175, 7, 13, 33, 11, 9, 15, 5], [180, 6, 67, 5, 4,
      13, 1, 63], [181, 21, 53, 5, 15, 2, 11, 33], [182, 7, 38, 33, 3, 2, 27, 5], [183, 7, 39, 19,
      27, 2, 3, 17], [142, 4, 1, 3, 2, 0, 116, 7], [153, 33, 1, 3, 2, 0, 89, 21], [163, 6, 1, 31, 2,
      0, 57, 35], [164, 35, 1, 15, 2, 0, 73, 6], [172, 6, 27, 5, 29, 0, 26, 49], [173, 21, 11, 17,
      13, 0, 42, 19], [180, 6, 57, 5, 4, 24, 1, 63], [181, 21, 42, 5, 15, 9, 11, 33], [182, 7, 26,
      33, 3, 9, 27, 5], [165, 6, 4, 5, 57, 0, 2, 63], [174, 21, 15, 5, 42, 0, 13, 33], [175, 7, 3,
      33, 26, 0, 29, 5], [183, 7, 29, 19, 27, 9, 3, 17], [188, 6, 82, 5, 4, 3, 1, 77], [189, 21, 67,
      5, 4, 13, 1, 47], [190, 7, 53, 19, 15, 2, 11, 17], [191, 7, 54, 6, 43, 2, 3, 4], [164, 49, 1,
      3, 2, 0, 89, 6], [173, 21, 1, 31, 2, 0, 57, 19], [181, 21, 27, 5, 29, 0, 26, 33], [182, 7, 11,
      33, 13, 0, 42, 5], [189, 21, 57, 5, 4, 24, 1, 47], [190, 7, 42, 19, 15, 9, 11, 17], [174, 21,
      4, 5, 57, 0, 2, 47], [183, 7, 15, 19, 42, 0, 13, 17], [191, 7, 45, 6, 43, 9, 3, 4], [197, 21,
      82, 5, 4, 3, 1, 61], [198, 7, 67, 19, 4, 13, 1, 31], [199, 7, 68, 6, 31, 2, 11, 4], [182, 7,
      1, 47, 2, 0, 57, 5], [190, 7, 27, 19, 29, 0, 26, 17], [198, 7, 57, 19, 4, 24, 1, 31], [199, 7,
      58, 6, 31, 9, 11, 4], [183, 7, 4, 19, 57, 0, 2, 31], [191, 7, 31, 6, 58, 0, 13, 4], [204, 7,
      82, 19, 4, 3, 1, 45], [205, 7, 83, 6, 17, 13, 1, 15], [199, 7, 43, 6, 45, 0, 26, 4], [205, 7,
      73, 6, 17, 24, 1, 15], [191, 7, 17, 6, 73, 0, 2, 15], [210, 7, 97, 6, 17, 3, 1, 29], [211, 7,
      98, 6, 5, 29, 1, 3], [211, 7, 89, 6, 5, 39, 1, 3], [191, 7, 5, 6, 89, 0, 2, 3], [215, 7, 110,
      6, 5, 15, 1, 13], [219, 7, 122, 6, 5, 4, 11, 2], [223, 7, 135, 6, 5, 4, 3, 2]]

@[expose] def e8SignStab2
    : StabCert where
  mask := [true, true, false, false, false, false, false, false]
  simple := [2, 3, 4, 5, 6, 7, 38, 221]
  elems :=
    [[0, 1, 2, 3, 4, 5, 6, 7], [8, 1, 9, 3, 4, 5, 6, 7], [0, 10, 2, 11, 4, 5, 6, 7], [8, 10, 9, 11,
      4, 5, 6, 7], [23, 1, 0, 13, 4, 5, 6, 7], [0, 25, 13, 1, 15, 5, 6, 7], [23, 10, 0, 26, 4, 5, 6,
      7], [8, 25, 24, 1, 15, 5, 6, 7], [37, 11, 0, 2, 15, 5, 6, 7], [9, 40, 3, 1, 29, 5, 6, 7], [0,
      41, 29, 1, 3, 17, 6, 7], [8, 41, 39, 1, 3, 17, 6, 7], [52, 27, 0, 2, 3, 17, 6, 7], [9, 55, 15,
      1, 13, 17, 6, 7], [0, 56, 45, 1, 3, 4, 19, 7], [8, 56, 54, 1, 3, 4, 19, 7], [66, 43, 0, 2, 3,
      4, 19, 7], [24, 70, 4, 11, 2, 31, 6, 7], [9, 71, 31, 1, 13, 4, 19, 7], [0, 72, 61, 1, 3, 4, 5,
      21], [8, 72, 69, 1, 3, 4, 5, 21], [81, 59, 0, 2, 3, 4, 5, 21], [38, 70, 4, 3, 2, 43, 6, 7],
      [24, 86, 17, 11, 2, 15, 19, 7], [9, 87, 47, 1, 13, 4, 5, 21], [0, 88, 77, 1, 3, 4, 5, 6], [8,
      88, 85, 1, 3, 4, 5, 6], [96, 75, 0, 2, 3, 4, 5, 6], [38, 86, 17, 3, 2, 27, 19, 7], [39, 101,
      5, 27, 2, 3, 33, 7], [24, 102, 33, 11, 2, 15, 5, 21], [9, 103, 63, 1, 13, 4, 5, 6], [53, 101,
      5, 15, 2, 11, 33, 7], [38, 102, 33, 3, 2, 27, 5, 21], [39, 114, 19, 27, 2, 3, 17, 21], [24,
      115, 49, 11, 2, 15, 5, 6], [67, 101, 5, 4, 13, 1, 47, 7], [53, 114, 19, 15, 2, 11, 17, 21],
      [38, 115, 49, 3, 2, 27, 5, 6], [54, 127, 6, 43, 2, 3, 4, 35], [39, 128, 35, 27, 2, 3, 17, 6],
      [82, 101, 5, 4, 3, 1, 61, 7], [67, 114, 19, 4, 13, 1, 31, 21], [68, 127, 6, 31, 2, 11, 4, 35],
      [53, 128, 35, 15, 2, 11, 17, 6], [54, 140, 21, 43, 2, 3, 4, 19], [82, 107, 5, 4, 3, 1, 69, 7],
      [82, 114, 19, 4, 3, 1, 45, 21], [83, 127, 6, 17, 13, 1, 15, 35], [67, 128, 35, 4, 13, 1, 31,
      6], [68, 140, 21, 31, 2, 11, 4, 19], [69, 152, 7, 59, 2, 3, 4, 5], [82, 120, 19, 4, 3, 1, 54,
      21], [97, 127, 6, 17, 3, 1, 29, 35], [82, 128, 35, 4, 3, 1, 45, 6], [98, 127, 6, 5, 29, 1, 3,
      49], [83, 140, 21, 17, 13, 1, 15, 19], [84, 152, 7, 47, 2, 11, 4, 5], [97, 133, 6, 17, 3, 1,
      39, 35], [82, 134, 35, 4, 3, 1, 54, 6], [110, 127, 6, 5, 15, 1, 13, 49], [97, 140, 21, 17, 3,
      1, 29, 19], [98, 140, 21, 5, 29, 1, 3, 33], [99, 152, 7, 33, 13, 1, 15, 5], [110, 133, 6, 5,
      15, 1, 24, 49], [97, 146, 21, 17, 3, 1, 39, 19], [122, 127, 6, 5, 4, 11, 2, 63], [110, 140,
      21, 5, 15, 1, 13, 33], [111, 152, 7, 33, 3, 1, 29, 5], [112, 152, 7, 19, 29, 1, 3, 17], [122,
      133, 6, 5, 4, 11, 9, 63], [110, 146, 21, 5, 15, 1, 24, 33], [111, 157, 7, 33, 3, 1, 39, 5],
      [135, 127, 6, 5, 4, 3, 2, 75], [122, 140, 21, 5, 4, 11, 2, 47], [123, 152, 7, 19, 15, 1, 13,
      17], [125, 152, 7, 6, 45, 1, 3, 4], [135, 133, 6, 5, 4, 3, 9, 75], [122, 144, 6, 5, 4, 26, 0,
      77], [122, 146, 21, 5, 4, 11, 9, 47], [123, 157, 7, 19, 15, 1, 24, 17], [135, 140, 21, 5, 4,
      3, 2, 59], [136, 152, 7, 19, 4, 11, 2, 31], [137, 152, 7, 6, 31, 1, 13, 4], [135, 144, 6, 5,
      4, 13, 0, 91], [135, 146, 21, 5, 4, 3, 9, 59], [122, 156, 21, 5, 4, 26, 0, 61], [136, 157, 7,
      19, 4, 11, 9, 31], [137, 157, 7, 6, 31, 1, 24, 4], [147, 152, 7, 19, 4, 3, 2, 43], [148, 152,
      7, 6, 17, 11, 2, 15], [135, 154, 6, 5, 15, 2, 0, 105], [135, 156, 21, 5, 4, 13, 0, 74], [147,
      157, 7, 19, 4, 3, 9, 43], [136, 167, 7, 19, 4, 26, 0, 45], [148, 157, 7, 6, 17, 11, 9, 15],
      [158, 152, 7, 6, 17, 3, 2, 27], [160, 152, 7, 6, 5, 27, 2, 3], [135, 165, 6, 17, 3, 2, 0,
      117], [135, 166, 21, 5, 15, 2, 0, 90], [147, 167, 7, 19, 4, 13, 0, 58], [158, 157, 7, 6, 17,
      3, 9, 27], [148, 167, 7, 6, 17, 26, 0, 29], [160, 157, 7, 6, 5, 27, 9, 3], [168, 152, 7, 6, 5,
      15, 2, 11], [135, 165, 19, 4, 3, 2, 0, 129], [135, 174, 21, 17, 3, 2, 0, 104], [147, 175, 7,
      19, 15, 2, 0, 73], [158, 167, 7, 6, 17, 13, 0, 42], [168, 157, 7, 6, 5, 15, 9, 11], [160, 167,
      7, 6, 5, 42, 0, 13], [176, 152, 7, 6, 5, 4, 13, 1], [147, 165, 5, 4, 3, 2, 0, 141], [135, 174,
      35, 4, 3, 2, 0, 116], [147, 183, 7, 33, 3, 2, 0, 89], [158, 175, 7, 6, 31, 2, 0, 57], [168,
      167, 7, 6, 5, 29, 0, 26], [176, 157, 7, 6, 5, 4, 24, 1], [160, 175, 7, 6, 5, 57, 0, 2], [184,
      152, 7, 6, 5, 4, 3, 1]]

end CFSG.LieType.Chevalley
