/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartOne/KF4/LongA2Data.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.E6.RootLatticeTools
public import CFSG.RankThree.PartOne.KF4.MinNative
public import CFSG.RankThree.PartOne.KF4.MinNativeBruhat
public import CFSG.RankThree.PartOne.KF4.Strings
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
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.RankThree.PartOne.KF4

open CFSG.Blueprint.Chevalley
open CFSG.RankThree.E6 (chainRoot)

@[expose] def f4LongSupport : Set (Fin Tag.F4.rank) := {f4Index 0, f4Index 1}

@[expose] def f4LongWeight : Fin 3 → Fin Tag.F4.rank → ℤ :=
  (![![1, 1, 1, 0], ![0, 1, 1, 0], ![0, 0, 1, 0]] : Fin 3 → Fin 4 → ℤ)

theorem mem_f4LongSupport (i : Fin Tag.F4.rank) :
    i ∈ f4LongSupport ↔ i = f4Index 0 ∨ i = f4Index 1 := by
  simp only [f4LongSupport, Set.mem_insert_iff, Set.mem_singleton_iff]

section Data

private theorem long_data_dec : ∀ k : Fin 3, ∀ i : Fin Tag.F4.rank,
    (i = f4Index 0 ∨ i = f4Index 1) →
    (f4LongWeight k ≠ Pi.single i 1 ∧ f4LongWeight k ≠ -Pi.single i 1) ∧
    ¬(f4IsRootB (f4LongWeight k + Pi.single i 1) = true ∧
      f4IsRootB (f4LongWeight k - Pi.single i 1) = true) ∧
    f4IsRootB (f4LongWeight k + (2 : ℤ) • Pi.single i 1) = false ∧
    f4IsRootB (f4LongWeight k - (2 : ℤ) • Pi.single i 1) = false ∧
    (f4IsRootB (f4LongWeight k + Pi.single i 1) = true →
      ∃ k', f4LongWeight k' = f4LongWeight k + Pi.single i 1) ∧
    (f4IsRootB (f4LongWeight k - Pi.single i 1) = true →
      ∃ k', f4LongWeight k' = f4LongWeight k - Pi.single i 1) := by
  decide +kernel

private theorem long_roots_dec : ∀ k : Fin 3, f4IsRootB (f4LongWeight k) = true := by
  decide +kernel

private theorem long_inj : Function.Injective f4LongWeight := by
  intro k k' h
  revert k k'
  decide +kernel

theorem f4Long_height : ∀ i j : Fin 3,
    (height (f4LongWeight j) < height (f4LongWeight i) ↔ i < j) ∧
      (height (f4LongWeight i) = height (f4LongWeight j) ↔ i = j) := by
  decide +kernel

theorem f4Long_outside : ∀ k : Fin 3, ∀ i : Fin Tag.F4.rank,
    ¬(i = f4Index 0 ∨ i = f4Index 1) → f4LongWeight k i = f4LongWeight 0 i := by
  decide +kernel

theorem f4Long_perm_closed : ∀ m : Fin 48,
    (∀ i : Fin Tag.F4.rank, ¬(i = f4Index 0 ∨ i = f4Index 1) →
      f4RootVec m i = f4LongWeight 0 i) → ∃ k, f4LongWeight k = f4RootVec m := by
  decide +kernel

theorem f4Long_single_eq_sub :
    (Pi.single (f4Index 0) 1 : Fin Tag.F4.rank → ℤ) = f4LongWeight 0 - f4LongWeight 1 ∧
    (Pi.single (f4Index 1) 1 : Fin Tag.F4.rank → ℤ) = f4LongWeight 1 - f4LongWeight 2 := by
  decide +kernel

theorem f4Long_pairing : ∀ k : Fin 3,
    (∑ j, Tag.F4.cartan (f4Index 0) j * f4LongWeight k j) = (![1, -1, 0] : Fin 3 → ℤ) k ∧
    (∑ j, Tag.F4.cartan (f4Index 1) j * f4LongWeight k j) = (![0, 1, -1] : Fin 3 → ℤ) k := by
  decide +kernel

theorem f4Long_steps :
    (∀ i j : Fin 3, f4LongWeight j + Pi.single (f4Index 0) 1 = f4LongWeight i ↔ (i = 0 ∧ j = 1)) ∧
    (∀ i j : Fin 3, f4LongWeight j - Pi.single (f4Index 0) 1 = f4LongWeight i ↔ (i = 1 ∧ j = 0)) ∧
    (∀ i j : Fin 3, f4LongWeight j + Pi.single (f4Index 1) 1 = f4LongWeight i ↔ (i = 1 ∧ j = 2)) ∧
    (∀ i j : Fin 3,
      f4LongWeight j - Pi.single (f4Index 1) 1 = f4LongWeight i ↔ (i = 2 ∧ j = 1)) := by
  decide +kernel

@[expose] def f4chainLong : Fin 2 → Fin Tag.F4.rank := ![f4Index 0, f4Index 1]

theorem f4chainLong_values :
    chainRoot f4chainLong 0 1 = Pi.single (f4Index 0) 1 ∧
    chainRoot f4chainLong 1 2 = Pi.single (f4Index 1) 1 ∧
    chainRoot f4chainLong 1 0 = -Pi.single (f4Index 0) 1 ∧
    chainRoot f4chainLong 2 1 = -Pi.single (f4Index 1) 1 := by
  decide +kernel

theorem f4chainLong_eq_sub :
    ∀ i j : Fin 3, chainRoot f4chainLong i j = f4LongWeight i - f4LongWeight j := by
  decide +kernel

theorem f4chainLong_mem : ∀ k l : Fin 3, k ≠ l → ∃ m : Fin 48,
    f4RootVec m = chainRoot f4chainLong k l ∧
      ∀ i : Fin Tag.F4.rank, ¬(i = f4Index 0 ∨ i = f4Index 1) → f4RootVec m i = 0 := by
  decide +kernel

theorem exists_f4chainLong_of_support : ∀ m : Fin 48,
    (∀ i : Fin Tag.F4.rank, ¬(i = f4Index 0 ∨ i = f4Index 1) → f4RootVec m i = 0) →
      ∃ k l : Fin 3, k ≠ l ∧ chainRoot f4chainLong k l = f4RootVec m := by
  decide +kernel

@[expose] def f4LongPosRoot : Fin 3 → Fin Tag.F4.rank → ℤ :=
  ![chainRoot f4chainLong 1 2, chainRoot f4chainLong 0 1, chainRoot f4chainLong 0 2]

theorem f4LongPosRoot_injective : Function.Injective f4LongPosRoot := by
  intro k k' h
  revert k k'
  decide +kernel

theorem f4chainLong_height_pos : ∀ k l : Fin 3, k ≠ l →
    (0 < height (chainRoot f4chainLong k l) ↔ k < l) := by
  decide +kernel

theorem exists_f4LongPosRoot : ∀ k l : Fin 3, k < l →
    ∃ m, f4LongPosRoot m = chainRoot f4chainLong k l := by
  decide +kernel

theorem exists_chain_of_f4LongPosRoot : ∀ m : Fin 3, ∃ k l : Fin 3, k < l ∧
    f4LongPosRoot m = chainRoot f4chainLong k l := by
  decide +kernel

theorem f4chainLong_add :
    ∀ i j k : Fin 3, chainRoot f4chainLong i j + chainRoot f4chainLong j k =
      chainRoot f4chainLong i k := by
  decide +kernel

theorem f4chainLong_neg :
    ∀ i j : Fin 3, chainRoot f4chainLong j i = -chainRoot f4chainLong i j := by
  decide +kernel

theorem f4chainLong_sums :
    (chainRoot f4chainLong 0 1 + chainRoot f4chainLong 1 2 = chainRoot f4chainLong 0 2) ∧
    (chainRoot f4chainLong 2 1 + chainRoot f4chainLong 1 0 = chainRoot f4chainLong 2 0) := by
  decide +kernel


theorem f4Long_data : MinNativeData Tag.F4 3 f4LongSupport f4LongWeight where
  isRoot k := isRoot_iff_f4IsRootB.2 (long_roots_dec k)
  injective := long_inj
  ne_single k i hi := (long_data_dec k i ((mem_f4LongSupport i).1 hi)).1
  not_both k i hi := by
    have h := (long_data_dec k i ((mem_f4LongSupport i).1 hi)).2.1
    rwa [isRoot_iff_f4IsRootB, isRoot_iff_f4IsRootB]
  no_two_up k i hi := by
    have h := (long_data_dec k i ((mem_f4LongSupport i).1 hi)).2.2.1
    rw [isRoot_iff_f4IsRootB, h]
    exact Bool.false_ne_true
  no_two_down k i hi := by
    have h := (long_data_dec k i ((mem_f4LongSupport i).1 hi)).2.2.2.1
    rw [isRoot_iff_f4IsRootB, h]
    exact Bool.false_ne_true
  up_mem k i hi hr := (long_data_dec k i ((mem_f4LongSupport i).1 hi)).2.2.2.2.1
    (isRoot_iff_f4IsRootB.1 hr)
  down_mem k i hi hr := (long_data_dec k i ((mem_f4LongSupport i).1 hi)).2.2.2.2.2
    (isRoot_iff_f4IsRootB.1 hr)

theorem f4Long_bruhat : MinNativeBruhat f4Long_data 0 where
  precedes i j := by
    simp only [Label.Precedes, Label.weight]
    constructor
    · rintro (h | ⟨h, h'⟩)
      · exact ((f4Long_height i j).1).1 h
      · obtain rfl := ((f4Long_height i j).2).1 h
        exact absurd h' (lt_irrefl _)
    · intro h
      exact Or.inl (((f4Long_height i j).1).2 h)
  outside k i hi := f4Long_outside k i (by rwa [← mem_f4LongSupport])
  perm_closed β hβ hout := by
    obtain ⟨m, rfl⟩ := isRoot_iff_exists_f4RootVec.1 hβ
    exact f4Long_perm_closed m fun i hi => hout i (fun h => hi ((mem_f4LongSupport i).1 h))
  single_eq_sub i hi := by
    rcases (mem_f4LongSupport i).1 hi with rfl | rfl
    · exact ⟨0, 1, f4Long_single_eq_sub.1⟩
    · exact ⟨1, 2, f4Long_single_eq_sub.2⟩

end Data

end CFSG.RankThree.PartOne.KF4
