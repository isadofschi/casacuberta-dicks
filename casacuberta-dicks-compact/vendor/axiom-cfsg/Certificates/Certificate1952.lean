/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate1952.lean`.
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
public import CFSG.Blueprint.ChevalleyRootsInputs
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
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Universal.RootData
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.E6.RootLatticeTools
public import CFSG.RankThree.PartOne.KE.E8A2NativeModuleCertificate1952Inputs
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

open CFSG CFSG.RankThree CFSG.RankThree.PartOne CFSG.RankThree.PartOne.KE CFSG.Blueprint.Chevalley
  CFSG.LieType.Chevalley Matrix
open CFSG.RankThree.E6 (chainRoot)

namespace CertificateChecks.Batch1952

open CFSG CFSG.RankThree CFSG.RankThree.PartOne CFSG.RankThree.PartOne.KE CFSG.Blueprint.Chevalley
  CFSG.LieType.Chevalley Matrix
open CFSG.RankThree.E6 (chainRoot)

private theorem length_e8Certificate_roots_0 :  e8Certificate.roots.length = 240 := by
  decide +kernel

private theorem exists_e8RootVec_e8a2Weight_1 :     ∀ k : Fin 3, ∃ m : Fin 240, e8RootVec m = e8a2Weight k := by
  decide +kernel

private theorem e8a2Weight_ne_single_2 :  ∀ k : Fin 3, ∀ i : Fin 8, (i = 0 ∨ i = 2) →
    e8a2Weight k ≠ Pi.single (e8Index i) 1 ∧ e8a2Weight k ≠ -Pi.single (e8Index i) 1 := by
  decide +kernel

private theorem e8a2Weight_add_single_3 :  ∀ k : Fin 3, ∀ i : Fin 8, (i = 0 ∨ i = 2) →
    (∀ m : Fin 240, e8RootVec m ≠ e8a2Weight k + Pi.single (e8Index i) 1) ∨
      ∃ k', e8a2Weight k' = e8a2Weight k + Pi.single (e8Index i) 1 := by
  decide +kernel

private theorem e8a2Weight_sub_single_4 :  ∀ k : Fin 3, ∀ i : Fin 8, (i = 0 ∨ i = 2) →
    (∀ m : Fin 240, e8RootVec m ≠ e8a2Weight k - Pi.single (e8Index i) 1) ∨
      ∃ k', e8a2Weight k' = e8a2Weight k - Pi.single (e8Index i) 1 := by
  decide +kernel

private theorem e8a2Mat_x1_5 : ∀ i j : Fin 3, e8a2Weight j + Pi.single (e8Index 0) 1 = e8a2Weight i ↔ (i = 0 ∧ j = 1) := by
  decide +kernel

private theorem e8a2Mat_y1_6 : ∀ i j : Fin 3, e8a2Weight j - Pi.single (e8Index 0) 1 = e8a2Weight i ↔ (i = 1 ∧ j = 0) := by
  decide +kernel

private theorem e8a2Mat_x3_7 : ∀ i j : Fin 3, e8a2Weight j + Pi.single (e8Index 2) 1 = e8a2Weight i ↔ (i = 1 ∧ j = 2) := by
  decide +kernel

private theorem e8a2Mat_y3_8 : ∀ i j : Fin 3, e8a2Weight j - Pi.single (e8Index 2) 1 = e8a2Weight i ↔ (i = 2 ∧ j = 1) := by
  decide +kernel

private theorem e8a2Weight_pairing_9 :  ∀ k : Fin 3,
    (∑ j, Tag.E8.cartan (e8Index 0) j * e8a2Weight k j) = (![1, -1, 0] : Fin 3 → ℤ) k ∧
    (∑ j, Tag.E8.cartan (e8Index 2) j * e8a2Weight k j) = (![0, 1, -1] : Fin 3 → ℤ) k := by
  decide +kernel

private theorem e8chainRoot13_mem_10 :  ∀ k l : Fin 3, k ≠ l → ∃ m : Fin 240,
    e8RootVec m = chainRoot e8chain13 k l ∧
      ∀ i, ¬(i = e8Index 0 ∨ i = e8Index 2) → e8RootVec m i = 0 := by
  decide +kernel

private theorem exists_e8chainRoot13_of_support13_11 :  ∀ m : Fin 240,
    (∀ i, ¬(i = e8Index 0 ∨ i = e8Index 2) → e8RootVec m i = 0) →
      ∃ k l : Fin 3, k ≠ l ∧ chainRoot e8chain13 k l = e8RootVec m := by
  decide +kernel

private theorem e8chainRoot13_eq_sub_12 :     ∀ i j : Fin 3, chainRoot e8chain13 i j = e8a2Weight i - e8a2Weight j := by
  decide +kernel

private theorem e8chainRoot13_values_13 :     chainRoot e8chain13 0 1 = Pi.single (e8Index 0) 1 ∧
    chainRoot e8chain13 1 2 = Pi.single (e8Index 2) 1 ∧
    chainRoot e8chain13 1 0 = -Pi.single (e8Index 0) 1 ∧
    chainRoot e8chain13 2 1 = -Pi.single (e8Index 2) 1 := by
  decide +kernel

private theorem e8chainRoot13_sums_14 :     (chainRoot e8chain13 0 1 + chainRoot e8chain13 1 2 = chainRoot e8chain13 0 2 ∧
      chainRoot e8chain13 0 1 ≠ chainRoot e8chain13 1 2 ∧
      chainRoot e8chain13 0 1 ≠ -chainRoot e8chain13 1 2) ∧
    (chainRoot e8chain13 2 1 + chainRoot e8chain13 1 0 = chainRoot e8chain13 2 0 ∧
      chainRoot e8chain13 2 1 ≠ chainRoot e8chain13 1 0 ∧
      chainRoot e8chain13 2 1 ≠ -chainRoot e8chain13 1 0) := by
  decide +kernel

end CertificateChecks.Batch1952

namespace Certificates

open CertificateChecks

open CFSG CFSG.RankThree CFSG.RankThree.PartOne CFSG.RankThree.PartOne.KE CFSG.Blueprint.Chevalley
  CFSG.LieType.Chevalley Matrix in
open CFSG.RankThree.E6 (chainRoot) in
theorem certificate1952 : (
 e8Certificate.roots.length = 240
)
    ∧ (
    ∀ k : Fin 3, ∃ m : Fin 240, e8RootVec m = e8a2Weight k
)
    ∧ (
 ∀ k : Fin 3, ∀ i : Fin 8, (i = 0 ∨ i = 2) →
    e8a2Weight k ≠ Pi.single (e8Index i) 1 ∧ e8a2Weight k ≠ -Pi.single (e8Index i) 1
)
    ∧ (
 ∀ k : Fin 3, ∀ i : Fin 8, (i = 0 ∨ i = 2) →
    (∀ m : Fin 240, e8RootVec m ≠ e8a2Weight k + Pi.single (e8Index i) 1) ∨
      ∃ k', e8a2Weight k' = e8a2Weight k + Pi.single (e8Index i) 1
)
    ∧ (
 ∀ k : Fin 3, ∀ i : Fin 8, (i = 0 ∨ i = 2) →
    (∀ m : Fin 240, e8RootVec m ≠ e8a2Weight k - Pi.single (e8Index i) 1) ∨
      ∃ k', e8a2Weight k' = e8a2Weight k - Pi.single (e8Index i) 1
)
    ∧ (
∀ i j : Fin 3, e8a2Weight j + Pi.single (e8Index 0) 1 = e8a2Weight i ↔ (i = 0 ∧ j = 1)
)
    ∧ (
∀ i j : Fin 3, e8a2Weight j - Pi.single (e8Index 0) 1 = e8a2Weight i ↔ (i = 1 ∧ j = 0)
)
    ∧ (
∀ i j : Fin 3, e8a2Weight j + Pi.single (e8Index 2) 1 = e8a2Weight i ↔ (i = 1 ∧ j = 2)
)
    ∧ (
∀ i j : Fin 3, e8a2Weight j - Pi.single (e8Index 2) 1 = e8a2Weight i ↔ (i = 2 ∧ j = 1)
)
    ∧ (
 ∀ k : Fin 3,
    (∑ j, Tag.E8.cartan (e8Index 0) j * e8a2Weight k j) = (![1, -1, 0] : Fin 3 → ℤ) k ∧
    (∑ j, Tag.E8.cartan (e8Index 2) j * e8a2Weight k j) = (![0, 1, -1] : Fin 3 → ℤ) k
)
    ∧ (
 ∀ k l : Fin 3, k ≠ l → ∃ m : Fin 240,
    e8RootVec m = chainRoot e8chain13 k l ∧
      ∀ i, ¬(i = e8Index 0 ∨ i = e8Index 2) → e8RootVec m i = 0
)
    ∧ (
 ∀ m : Fin 240,
    (∀ i, ¬(i = e8Index 0 ∨ i = e8Index 2) → e8RootVec m i = 0) →
      ∃ k l : Fin 3, k ≠ l ∧ chainRoot e8chain13 k l = e8RootVec m
)
    ∧ (
    ∀ i j : Fin 3, chainRoot e8chain13 i j = e8a2Weight i - e8a2Weight j
)
    ∧ (
    chainRoot e8chain13 0 1 = Pi.single (e8Index 0) 1 ∧
    chainRoot e8chain13 1 2 = Pi.single (e8Index 2) 1 ∧
    chainRoot e8chain13 1 0 = -Pi.single (e8Index 0) 1 ∧
    chainRoot e8chain13 2 1 = -Pi.single (e8Index 2) 1
)
    ∧ (
    (chainRoot e8chain13 0 1 + chainRoot e8chain13 1 2 = chainRoot e8chain13 0 2 ∧
      chainRoot e8chain13 0 1 ≠ chainRoot e8chain13 1 2 ∧
      chainRoot e8chain13 0 1 ≠ -chainRoot e8chain13 1 2) ∧
    (chainRoot e8chain13 2 1 + chainRoot e8chain13 1 0 = chainRoot e8chain13 2 0 ∧
      chainRoot e8chain13 2 1 ≠ chainRoot e8chain13 1 0 ∧
      chainRoot e8chain13 2 1 ≠ -chainRoot e8chain13 1 0)
) := by
  exact ⟨CertificateChecks.Batch1952.length_e8Certificate_roots_0, CertificateChecks.Batch1952.exists_e8RootVec_e8a2Weight_1, CertificateChecks.Batch1952.e8a2Weight_ne_single_2, CertificateChecks.Batch1952.e8a2Weight_add_single_3, CertificateChecks.Batch1952.e8a2Weight_sub_single_4, CertificateChecks.Batch1952.e8a2Mat_x1_5, CertificateChecks.Batch1952.e8a2Mat_y1_6, CertificateChecks.Batch1952.e8a2Mat_x3_7, CertificateChecks.Batch1952.e8a2Mat_y3_8, CertificateChecks.Batch1952.e8a2Weight_pairing_9, CertificateChecks.Batch1952.e8chainRoot13_mem_10, CertificateChecks.Batch1952.exists_e8chainRoot13_of_support13_11, CertificateChecks.Batch1952.e8chainRoot13_eq_sub_12, CertificateChecks.Batch1952.e8chainRoot13_values_13, CertificateChecks.Batch1952.e8chainRoot13_sums_14⟩

end Certificates
