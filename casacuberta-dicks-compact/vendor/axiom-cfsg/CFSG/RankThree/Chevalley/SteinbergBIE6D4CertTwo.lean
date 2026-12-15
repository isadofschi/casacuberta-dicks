/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/SteinbergBIE6D4CertTwo.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Chevalley.SteinbergBIE6D4CertDefs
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
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.GroupTheory.DoubleCoset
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

public noncomputable section

namespace CFSG.RankThree.Chevalley

@[expose] def d4PLettersTwo : List (List (List ℕ)) := [
    [[0], [1], [2], [3], [4], [5], [6], [7], [8], [9, 38], [10], [11], [12], [13], [14], [15],
     [16], [17], [18], [19], [20], [21], [22], [23], [24], [25], [26], [27], [28], [29], [30],
     [31], [32], [33], [34], [35], [36], [37], [38], [39], [40], [41], [42], [43], [44], [45],
     [46], [18, 47], [48], [49], [50], [51], [52], [53], [54], [55], [56], [57], [58], [59], [60],
     [61], [62], [63], [64], [65], [66], [67], [68], [69], [70], [71], [72], [73], [74], [75],
     [76], [77]],
    [[], [], [], [7], [], [], [], [], [], [15], [], [], [], [], [1], [], [8], [26], [], [27], [],
     [], [], [], [34], [18], [], [], [], [38], [], [39], [], [], [], [45], [28], [30], [], [], [],
     [50], [], [33], [], [], [55], [40], [42], [], [], [], [44], [], [], [], [], [51], [], [],
     [53], [], [], [], [], [], [], [], [], [], [], [], [], [], [76], [], [], [75]],
    [[], [], [], [10], [], [10], [], [], [], [19], [], [21], [], [], [7], [27], [], [29], [], [],
     [4], [], [], [], [35], [], [38], [], [], [], [18], [], [22], [], [45], [], [], [25], [], [],
     [28], [], [], [], [33], [], [], [36], [], [], [], [], [43], [], [], [], [], [], [64], [], [],
     [], [68], [], [], [], [], [72], [], [63], [], [66], [], [70], [], [], [], []],
    [[], [], [], [], [], [], [], [], [], [27], [], [], [], [], [], [], [], [38], [], [], [], [],
     [], [], [45], [], [], [], [], [], [], [], [], [], [], [], [], [18], [], [], [], [], [], [],
     [], [], [], [28], [], [], [], [], [33], [], [], [], [], [], [], [], [], [], [], [], [], [],
     [], [], [], [], [], [], [], [], [], [], [], []],
    [[8], [], [], [8], [], [], [13], [], [], [17], [], [], [], [], [], [26], [2], [], [], [29],
     [10], [], [], [12], [], [], [], [38], [18], [], [], [41], [], [], [], [], [25], [], [], [50],
     [30], [], [], [], [], [], [], [37], [], [], [], [42], [], [], [61], [], [], [48], [], [], [],
     [], [67], [], [], [59], [], [], [72], [], [66], [], [], [71], [], [], [], []],
    [[], [], [], [], [], [], [], [], [], [26], [], [], [], [], [], [], [], [], [], [38], [], [],
     [], [], [], [], [], [], [], [], [], [50], [], [], [], [], [18], [], [], [], [], [], [], [],
     [], [], [], [30], [], [], [], [], [], [], [], [], [], [42], [], [], [], [], [], [], [], [],
     [], [], [], [], [], [], [], [], [], [], [], []],
    [[], [], [], [], [], [], [], [], [], [29], [], [], [], [], [], [38], [], [], [], [], [], [],
     [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [18], [], [], [], [],
     [], [], [25], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [72], [], [], [], [],
     [], [], [], [], [], [], [66], [], [], [], []]
  ]

@[expose] def d4QLettersTwo : List (List (List ℕ)) := [
    [[0], [1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [11], [12], [13], [14], [15], [16],
     [17], [18, 47], [19], [20], [21], [22], [23], [24], [25], [26], [27], [28], [29], [30], [31],
     [32], [33], [34], [35], [36], [37], [9, 38], [39], [40], [41], [42], [43], [44], [45], [46],
     [47], [48], [49], [50], [51], [52], [53], [54], [55], [56], [57], [58], [59], [60], [61],
     [62], [63], [64], [65], [66], [67], [68], [69], [70], [71], [72], [73], [74], [75], [76],
     [77]],
    [[], [], [], [14], [], [], [], [1], [16], [], [], [], [], [], [], [9], [], [], [25], [], [],
     [], [], [], [], [], [17], [19], [36], [], [37], [], [], [43], [24], [], [], [], [29], [31],
     [47], [], [48], [], [52], [35], [], [], [], [], [41], [57], [], [60], [], [46], [], [], [],
     [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [77], [74], []],
    [[], [], [], [20], [], [20], [], [14], [], [], [4], [], [], [], [], [], [], [], [30], [9], [],
     [11], [32], [], [], [37], [], [15], [40], [17], [], [], [], [44], [], [24], [47], [], [26],
     [], [], [], [], [52], [], [34], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
     [], [], [69], [58], [], [71], [], [62], [], [73], [], [67], [], [], [], [], []],
    [[], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [37], [], [], [], [],
     [], [], [], [], [9], [47], [], [], [], [], [52], [], [], [], [], [17], [], [], [], [], [],
     [], [24], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
     [], [], [], [], [], [], [], [], [], [], []],
    [[16], [], [], [16], [], [], [], [], [2], [], [20], [], [23], [6], [], [], [], [9], [28], [],
     [], [], [], [], [], [36], [15], [], [], [19], [40], [], [], [], [], [], [], [47], [27], [],
     [], [31], [51], [], [], [], [], [], [57], [], [39], [], [], [], [], [], [], [], [], [65], [],
     [54], [], [], [], [], [70], [62], [], [], [], [73], [68], [], [], [], [], []],
    [[], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [36], [], [], [], [],
     [], [], [], [9], [], [], [], [47], [], [], [], [], [], [], [], [19], [], [], [], [57], [],
     [], [], [], [], [], [], [31], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
     [], [], [], [], [], [], [], [], [], [], []],
    [[], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [40], [], [], [], [],
     [], [], [47], [], [], [], [9], [], [], [], [], [], [], [], [], [15], [], [], [], [], [], [],
     [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [73], [],
     [], [], [], [], [62], [], [], [], [], []]
  ]

@[expose] def d4WordsTwo : List (List (List ℕ)) := [
    [[1], [1, 14, 11, 4], [11, 1, 14, 4], [15, 4, 14, 4]],
    [[2, 14, 8, 1], [15, 1, 14, 1], [8, 2, 14, 1]],
    [[8], [15, 8], [15, 10, 2], [7, 15, 8], [13, 15, 9], [11, 15, 11], [13, 15, 10, 1],
     [11, 15, 12, 1], [7, 15, 10, 2], [11, 15, 14, 11]],
    [[15, 9], [15, 10, 1], [8, 15, 8], [7, 15, 9], [12, 15, 11], [7, 15, 10, 1], [12, 15, 12, 1],
     [8, 15, 10, 2], [8, 15, 14, 8]],
    [[4], [4, 14, 9, 2], [15, 2, 14, 2], [9, 4, 14, 2]],
    [[1, 14, 11, 4], [11, 1, 14, 4], [15, 4, 14, 4]],
    [[11], [15, 11], [15, 12, 1], [10, 15, 8], [9, 15, 9], [7, 15, 11], [7, 15, 12, 1],
     [10, 15, 10, 2], [9, 15, 13, 4], [9, 15, 14, 9]],
    [[15, 8], [15, 10, 2], [7, 15, 8], [13, 15, 9], [11, 15, 11], [13, 15, 10, 1],
     [11, 15, 12, 1], [7, 15, 10, 2], [11, 15, 14, 11]],
    [[14, 3, 10], [14, 5, 12], [14, 6, 13], [10, 3, 14], [12, 5, 14], [13, 6, 14]],
    [[14], [14, 3, 10], [14, 5, 12], [14, 6, 13], [10, 3, 14], [12, 5, 14], [13, 6, 14]],
    [[15, 10, 3], [15, 12, 5], [15, 13, 6], [3, 10, 15], [5, 12, 15], [6, 13, 15]],
    [[15], [15, 10, 3], [15, 12, 5], [15, 13, 6], [3, 10, 15], [5, 12, 15], [6, 13, 15]],
    [[2], [2, 14, 8, 1], [15, 1, 14, 1], [8, 2, 14, 1]],
    [[4, 14, 9, 2], [15, 2, 14, 2], [9, 4, 14, 2]],
    [[9], [15, 9], [15, 10, 1], [8, 15, 8], [7, 15, 9], [12, 15, 11], [7, 15, 10, 1],
     [12, 15, 12, 1], [8, 15, 10, 2], [8, 15, 14, 8]],
    [[15, 11], [15, 12, 1], [10, 15, 8], [9, 15, 9], [7, 15, 11], [7, 15, 12, 1], [10, 15, 10, 2],
     [9, 15, 13, 4], [9, 15, 14, 9]]
  ]

theorem d4LettersOK_two : d4LettersOK 2 d4PLettersTwo d4QLettersTwo = true := by
  decide +kernel

theorem d4TargetsOK_two : d4TargetsOK d4PLettersTwo d4QLettersTwo d4WordsTwo = true := by
  decide +kernel

end CFSG.RankThree.Chevalley
