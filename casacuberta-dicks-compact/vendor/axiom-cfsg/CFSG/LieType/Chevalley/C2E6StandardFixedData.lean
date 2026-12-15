/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/C2E6StandardFixedData.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.C2E6MinusSixDefs
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatDefs
public import CFSG.LieType.Chevalley.C2E6UnitaryFourCompound
public import CFSG.LieType.Chevalley.C2E6UnitaryFourDefs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedStandardParabolic
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RootOps.Check
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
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
public import Mathlib.Geometry.Euclidean.Volume.Basic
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
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley.C2E6Std

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley.C2E6Overlap

abbrev stdFixedGroup : Subgroup (ModGL Tag.E6 K) := twistedFixedGroup TwistTag.E6 K barHom

abbrev stdGroup
    : Subgroup (ModGL Tag.E6 K) := graphFixedRootGroup TwistTag.E6 K barHom

abbrev stdBorel
    : Subgroup (ModGL Tag.E6 K) := graphFixedRootBorel TwistTag.E6 K barHom

abbrev stdTorus
    : Subgroup (ModGL Tag.E6 K) := graphFixedRootTorus TwistTag.E6 K barHom

theorem barHom_comp_barHom : barHom.comp barHom = RingHom.id K := by
  ext a
  exact bar_bar a

@[expose] def nativeOrbit : Fin 4 → Finset (Fin 6) := ![{1}, {3}, {2, 4}, {0, 5}]

@[expose] def foldedIndex (i : Fin 4) : Fin TwistTag.E6.foldedTag.rank := Fin.rev i

theorem nativeOrbit_eq_orbit (i : Fin 4) : nativeOrbit i = TwistTag.E6.orbit (foldedIndex i) := by
  fin_cases i <;> rfl

@[expose] def nativeRefl
    (i : Fin 4) : WeylGroup Tag.E6 :=
  (coxeterSystem Tag.E6).wordProd ((nativeOrbit i).sort (· ≤ ·))

theorem nativeRefl_eq
    (i : Fin 4) : nativeRefl i = TwistTag.E6.orbitReflection (foldedIndex i) := by
  rw [nativeRefl, TwistTag.orbitReflection, TwistTag.orbitWord_eq_sort, nativeOrbit_eq_orbit]
  rfl

@[expose] def nativeRep
    (i : Fin 4) : ModGL Tag.E6 K :=
  canonicalRep (coxeterSystem Tag.E6) K (nativeRefl i)

@[expose] def nativeParabolic
    (J : Set (Fin 4)) : Subgroup (ModGL Tag.E6 K) :=
  Subgroup.closure ((stdBorel : Set (ModGL Tag.E6 K)) ∪ nativeRep '' J)

@[expose] def nativeWeyl
    (J : Set (Fin 4)) : Subgroup (WeylGroup Tag.E6) :=
  Subgroup.closure (nativeRefl '' J)

theorem image_nativeRep
    (J : Set (Fin 4)) :
    nativeRep '' J = (fun a => canonicalRep (coxeterSystem TwistTag.E6.tag) K
      (TwistTag.E6.orbitReflection a)) '' (foldedIndex '' J) := by
  rw [Set.image_image]
  refine Set.image_congr fun i _ => ?_
  rw [nativeRep, nativeRefl_eq]
  rfl

theorem nativeParabolic_eq
    (J : Set (Fin 4)) :
    nativeParabolic J = graphFixedParabolic TwistTag.E6 K barHom (foldedIndex '' J) := by
  rw [nativeParabolic, graphFixedParabolic, Subgroup.closure_union, Subgroup.closure_eq,
    image_nativeRep]
  rfl

theorem nativeWeyl_eq
    (J : Set (Fin 4)) :
    nativeWeyl J = foldedParabolicWeylGroup TwistTag.E6 (foldedIndex '' J) := by
  rw [nativeWeyl, foldedParabolicWeylGroup, Set.image_image]
  congr 1
  exact Set.image_congr fun i _ => nativeRefl_eq i

@[expose] def setA : Set (Fin 6) := {0, 2, 3, 4, 5}

@[expose] def setD : Set (Fin 6) := {1, 2, 3, 4}

abbrev groupA
    : Subgroup (ModGL Tag.E6 K) := subsystemGroup Tag.E6 K setA

abbrev torusA
    : Subgroup (ModGL Tag.E6 K) := subsystemTorus Tag.E6 K setA

abbrev unipotentA
    : Subgroup (ModGL Tag.E6 K) := parabolicLeviUnipotent Tag.E6 K setA

abbrev groupD
    : Subgroup (ModGL Tag.E6 K) := subsystemGroup Tag.E6 K setD

abbrev torusD
    : Subgroup (ModGL Tag.E6 K) := subsystemTorus Tag.E6 K setD

abbrev unipotentD
    : Subgroup (ModGL Tag.E6 K) := parabolicLeviUnipotent Tag.E6 K setD

@[expose] def moduleA : Submodule K (RootModule Tag.E6 K) :=
  Submodule.span K {v | ∃ α, IsRoot Tag.E6 α ∧ α (1 : Fin 6) = 1 ∧ v = rootVec Tag.E6 K α}

@[expose] def moduleD : Submodule K (RootModule Tag.E6 K) :=
  Submodule.span K {v | ∃ α, IsRoot Tag.E6 α ∧ α (0 : Fin 6) = 1 ∧ α (5 : Fin 6) = 1 ∧
    v = rootVec Tag.E6 K α}

abbrev betaStar : Module.End K (RootModule Tag.E6 K) →* Module.End K (RootModule Tag.E6 K) :=
  entrywiseHom barHom

abbrev betaGL : ModGL Tag.E6 K →* ModGL Tag.E6 K := Units.map betaStar

theorem betaStar_apply (A : Module.End K (RootModule Tag.E6 K)) :
    betaStar A = entrywise barHom A := rfl

end CFSG.LieType.Chevalley.C2E6Std
