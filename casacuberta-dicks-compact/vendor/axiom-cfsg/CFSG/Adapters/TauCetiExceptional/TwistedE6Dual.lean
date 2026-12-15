/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/TwistedE6Dual.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Adapters.TauCetiExceptional.MinusculeCore
public import CFSG.Adapters.TauCetiExceptional.MinusculeE6
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Adapters.TauCetiExceptional.MinusculeMono
public import CFSG.Adapters.TauCetiExceptional.MinusculePeel
public import CFSG.Adapters.TauCetiExceptional.TwistedBlock
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Block
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Upper
public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.IntrinsicDiagramPermutation
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.BruhatExtras
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.Unipotent
public import CFSG.LieType.Steinberg.Minuscule.Valid
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.Domain
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Localization.Away.Basic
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
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.E6.DoubledMinuscule.Generation
public import TauCeti.Algebra.Lie.E6.DoubledMinuscule.IntegralMatrix
public import TauCeti.Algebra.Lie.E6.Minuscule.Generation
public import TauCeti.Algebra.Lie.E7.Minuscule.Carrier
public import TauCeti.Algebra.Lie.E7.Minuscule.Generation
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.LinearAlgebra.TensorProduct.Separation

public noncomputable section

namespace CFSG.TauCetiBridge.Twisted

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Minuscule TauCeti
  TauCeti.DynkinType TauCeti.E6DoubledMinuscule
open CFSG.TauCetiBridge.Minuscule
open scoped Matrix

theorem e6Data_wt_ne_single_five :
    ∀ b : Fin 27, (fun i : Fin 6 => e6Data.wt (b : ℕ) i) ≠ Pi.single 5 1 := by
  decide +kernel

theorem e6Match_node
    (i : Fin 6) : e6Match.node i = i := by
  have hc : ∀ i j, Tag.cartanE 6 (e6Match.node i) (e6Match.node j) = Tag.cartanE 6 i j := by
    intro i j
    have h1 := e6Match.cartan i j
    have h2 := e6_cartan i j
    exact h1.symm.trans h2
  rcases perm_cases_of_cartanE6 e6Match.node hc with h | h
  · rw [h]
    rfl
  · exfalso
    apply e6Data_wt_ne_single_five (e6Match.lab 0)
    funext j
    obtain ⟨j, rfl⟩ := e6Match.node.surjective j
    have hw := e6Match.wt_lab 0 j
    rw [E6Minuscule.weightTable_weight, e6MinusculeWeight_zero] at hw
    rw [hw, h]
    clear hw
    revert j
    decide

section Field

variable (L : Type) [Field L]

theorem points_isBlockDiag (z : ↥(points L)) :
    IsBlockDiag e6Blk L ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) :=
  e6d_points_isBlockDiag L _ z.2

@[expose] def ulHom : ↥(points L) →* Matrix.GeneralLinearGroup (Fin 27) L where
  toFun z :=
    { val := ulBlock ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L)
      inv := ulBlock (((z⁻¹ : ↥(points L)) : Matrix.GeneralLinearGroup (Fin 54) L) :
        Matrix (Fin 54) (Fin 54) L)
      val_inv := by
        rw [← ulBlock_mul (points_isBlockDiag L z), ← Units.val_mul, ← Subgroup.coe_mul,
          mul_inv_cancel, Subgroup.coe_one, Units.val_one, ulBlock_one]
      inv_val := by
        rw [← ulBlock_mul (points_isBlockDiag L z⁻¹), ← Units.val_mul, ← Subgroup.coe_mul,
          inv_mul_cancel, Subgroup.coe_one, Units.val_one, ulBlock_one] }
  map_one' := Units.ext ulBlock_one
  map_mul' x y := Units.ext (ulBlock_mul (points_isBlockDiag L x))

theorem coe_ulHom (z : ↥(points L)) :
    ((ulHom L z : Matrix.GeneralLinearGroup (Fin 27) L) : Matrix (Fin 27) (Fin 27) L) =
      ulBlock ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) :=
  rfl

theorem raisingMatrix_eq_weightTable (i : Fin 6) :
    E6Minuscule.raisingMatrix i = E6Minuscule.weightTable.raisingMatrix i := by
  ext a b
  rw [E6Minuscule.raisingMatrix_apply, MinusculeWeightTable.raisingMatrix_apply,
    E6Minuscule.weightTable_weight, E6Minuscule.weightTable_reflection]

theorem loweringMatrix_eq_weightTable (i : Fin 6) :
    E6Minuscule.loweringMatrix i = E6Minuscule.weightTable.loweringMatrix i := by
  ext a b
  rw [E6Minuscule.loweringMatrix_apply, MinusculeWeightTable.loweringMatrix_apply,
    E6Minuscule.weightTable_weight, E6Minuscule.weightTable_reflection]

theorem ulHom_rootSubgroupPoints (k : Fin 6 ⊕ Fin 6) (u : Multiplicative L) :
    (ulHom L (rootSubgroupPoints k L u) : Matrix.GeneralLinearGroup (Fin 27) L) =
      (E6Minuscule.rootSubgroupPoints k L u : Matrix.GeneralLinearGroup (Fin 27) L) := by
  refine Units.ext ?_
  rw [coe_ulHom, coe_rootSubgroupPoints_eq_one_add_smul, ulBlock_add, ulBlock_one,
    ulBlock_smul, ulBlock_map]
  rcases k with i | i
  · rw [ulBlock_rootIntMatrix_inl, E6Minuscule.coe_rootSubgroupPoints_inl,
      raisingMatrix_eq_weightTable]
  · rw [ulBlock_rootIntMatrix_inr, E6Minuscule.coe_rootSubgroupPoints_inr,
      loweringMatrix_eq_weightTable]

abbrev ulRange : Subgroup (Matrix.GeneralLinearGroup (Fin 27) L) := (ulHom L).range

theorem elementarySubgroup_le_ulRange :
    E6Minuscule.elementarySubgroup L ≤ (ulRange L).comap (E6Minuscule.points L).subtype := by
  rw [E6Minuscule.elementarySubgroup_le_iff]
  intro k u
  exact ⟨rootSubgroupPoints k L u, ulHom_rootSubgroupPoints L k u⟩

theorem toMat_mem_ulRange
    (g : e6Data_valid.minGroup L) :
    toMat e6Match.lab L g ∈ ulRange L := by
  have h : toMat e6Match.lab L g ∈
      (E6Minuscule.elementarySubgroup L).map (E6Minuscule.points L).subtype := by
    rw [← map_toMat_e6_minGroup]
    exact ⟨g, g.2, rfl⟩
  obtain ⟨x, hx, hxg⟩ := h
  rw [← hxg]
  exact elementarySubgroup_le_ulRange L hx

end Field

theorem elementarySubgroup_le_comap_ulHom :
    elementarySubgroup ℚ ≤ ((E6Minuscule.elementarySubgroup ℚ).map
      (E6Minuscule.points ℚ).subtype).comap (ulHom ℚ) := by
  rw [elementarySubgroup_le_iff]
  intro k u
  refine ⟨E6Minuscule.rootSubgroupPoints k ℚ u,
    E6Minuscule.rootSubgroupPoints_mem_elementarySubgroup ℚ k u, ?_⟩
  exact (ulHom_rootSubgroupPoints ℚ k u).symm

theorem ulRange_isZero
    (L : Type) [Field L] {z : Matrix.GeneralLinearGroup (Fin 27) L}
    (hz : z ∈ ulRange L) (P : MvPolynomial (Fin 27 × Fin 27) ℤ)
    (hP : ∀ g : e6Data_valid.minGroup ℚ,
      BigCell.evalMat ((toMat e6Match.lab ℚ g : Matrix.GeneralLinearGroup (Fin 27) ℚ) :
        Matrix (Fin 27) (Fin 27) ℚ) P = 0) :
    BigCell.evalMat (z : Matrix (Fin 27) (Fin 27) L) P = 0 := by
  obtain ⟨w, rfl⟩ := hz
  set f : Fin 27 × Fin 27 → Fin 54 × Fin 54 :=
    fun ab => (matrixIndexEquiv (.inl ab.1), matrixIndexEquiv (.inl ab.2))
  have key : ∀ (A : Type) [CommRing A] (M : Matrix (Fin 54) (Fin 54) A),
      BigCell.evalMat M (MvPolynomial.rename f P) = BigCell.evalMat (ulBlock M) P := by
    intro A _ M
    rw [evalMat_rename]
    rfl
  rw [coe_ulHom, ← key]
  refine e6d_evalMat_eq_zero _ (fun g' hg' => ?_) L _ w.2
  rw [key]
  obtain ⟨x, hx, hxg⟩ := elementarySubgroup_le_comap_ulHom hg'
  have h1 : ulBlock (((g' : ↥(points ℚ)) : Matrix.GeneralLinearGroup (Fin 54) ℚ) :
      Matrix (Fin 54) (Fin 54) ℚ) =
      (((E6Minuscule.points ℚ).subtype x : Matrix.GeneralLinearGroup (Fin 27) ℚ) :
        Matrix (Fin 27) (Fin 27) ℚ) := by
    rw [← coe_ulHom, ← hxg]
  rw [h1]
  have h2 : (E6Minuscule.points ℚ).subtype x ∈
      (e6Data_valid.minGroup ℚ).map (toMat e6Match.lab ℚ).toMonoidHom := by
    rw [map_toMat_e6_minGroup]
    exact ⟨x, hx, rfl⟩
  obtain ⟨g0, hg0, hg0x⟩ := h2
  rw [← hg0x]
  exact hP ⟨g0, hg0⟩

theorem isBlockDiag_e6E (L : Type) [Field L] (i : Fin 6) : IsBlockDiag e6Blk L (e6E L i) :=
  fun a b hab => by rw [e6E, Matrix.map_apply, rootIntMatrix_isBlockDiag _ a b hab, Int.cast_zero]

theorem isBlockDiag_e6F (L : Type) [Field L] (i : Fin 6) : IsBlockDiag e6Blk L (e6F L i) :=
  fun a b hab => by rw [e6F, Matrix.map_apply, rootIntMatrix_isBlockDiag _ a b hab, Int.cast_zero]

theorem eq_of_blocks {L : Type} [Field L] {M N : Matrix (Fin 54) (Fin 54) L}
    (hM : IsBlockDiag e6Blk L M) (hN : IsBlockDiag e6Blk L N) (hu : ulBlock M = ulBlock N)
    (hl : lrBlock M = lrBlock N) : M = N := by
  ext a b
  obtain ⟨x, rfl⟩ := matrixIndexEquiv.surjective a
  obtain ⟨y, rfl⟩ := matrixIndexEquiv.surjective b
  rcases x with x | x <;> rcases y with y | y
  · exact congrFun (congrFun hu x) y
  · rw [hM _ _ (by rw [e6Blk_inl, e6Blk_inr]; decide),
      hN _ _ (by rw [e6Blk_inl, e6Blk_inr]; decide)]
  · rw [hM _ _ (by rw [e6Blk_inl, e6Blk_inr]; decide),
      hN _ _ (by rw [e6Blk_inl, e6Blk_inr]; decide)]
  · exact congrFun (congrFun hl x) y

theorem commute_inv_of_commute {n : ℕ} {L : Type} [Field L] {W W' X : Matrix (Fin n) (Fin n) L}
    (h1 : W * W' = 1) (h2 : W' * W = 1) (h : W * X = X * W) : W' * X = X * W' := by
  calc W' * X = W' * X * (W * W') := by rw [h1, Matrix.mul_one]
    _ = W' * (X * W) * W' := by simp only [Matrix.mul_assoc]
    _ = W' * (W * X) * W' := by rw [h]
    _ = X * W' := by rw [← Matrix.mul_assoc, h2, Matrix.one_mul]

theorem ulBlock_e6E (L : Type) [Field L] (i : Fin 6) :
    ulBlock (e6E L i) = (E6Minuscule.raisingMatrix i).map (Int.cast : ℤ → L) := by
  rw [e6E, ulBlock_map, ulBlock_rootIntMatrix_inl]

theorem ulBlock_e6F (L : Type) [Field L] (i : Fin 6) :
    ulBlock (e6F L i) = (E6Minuscule.loweringMatrix i).map (Int.cast : ℤ → L) := by
  rw [e6F, ulBlock_map, ulBlock_rootIntMatrix_inr]

theorem lrBlock_e6E (L : Type) [Field L] (i : Fin 6) :
    lrBlock (e6E L i) = -((E6Minuscule.raisingMatrix i).map (Int.cast : ℤ → L))ᵀ := by
  rw [e6E, lrBlock_map, lrBlock_rootIntMatrix_inl, loweringMatrix_eq_transpose,
    Matrix.map_neg _ (fun x => Int.cast_neg x), Matrix.transpose_map]

theorem lrBlock_e6F (L : Type) [Field L] (i : Fin 6) :
    lrBlock (e6F L i) = -((E6Minuscule.loweringMatrix i).map (Int.cast : ℤ → L))ᵀ := by
  rw [e6F, lrBlock_map, lrBlock_rootIntMatrix_inr, loweringMatrix_eq_transpose,
    Matrix.transpose_map, Matrix.transpose_transpose, Matrix.map_neg _ (fun x => Int.cast_neg x)]

theorem transpose_commute {n : ℕ} {L : Type} [Field L] {W' X : Matrix (Fin n) (Fin n) L}
    (h : W' * X = X * W') : W'ᵀ * -Xᵀ = -Xᵀ * W'ᵀ := by
  rw [Matrix.mul_neg, Matrix.neg_mul, ← Matrix.transpose_mul, ← Matrix.transpose_mul, h]

theorem commute_iff_ulBlock (L : Type) [Field L] (z : ↥(points L)) :
    (∀ i, ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) * e6E L i =
        e6E L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) ∧
      ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) * e6F L i =
        e6F L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L)) ↔
    ∀ i, ulBlock ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) *
          (E6Minuscule.raisingMatrix i).map (Int.cast : ℤ → L) =
        (E6Minuscule.raisingMatrix i).map (Int.cast : ℤ → L) *
          ulBlock ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) ∧
      ulBlock ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) *
          (E6Minuscule.loweringMatrix i).map (Int.cast : ℤ → L) =
        (E6Minuscule.loweringMatrix i).map (Int.cast : ℤ → L) *
          ulBlock ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) := by
  set Z := ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) with hZ
  have hZd : IsBlockDiag e6Blk L Z := points_isBlockDiag L z
  constructor
  · intro h i
    obtain ⟨hE, hF⟩ := h i
    have e1 := congrArg ulBlock hE
    have e2 := congrArg ulBlock hF
    rw [ulBlock_mul hZd, ulBlock_mul (isBlockDiag_e6E L i), ulBlock_e6E] at e1
    rw [ulBlock_mul hZd, ulBlock_mul (isBlockDiag_e6F L i), ulBlock_e6F] at e2
    exact ⟨e1, e2⟩
  · intro h i
    set W' := ulBlock (((z⁻¹ : ↥(points L)) : Matrix.GeneralLinearGroup (Fin 54) L) :
      Matrix (Fin 54) (Fin 54) L) with hW'
    have h1 : ulBlock Z * W' = 1 := (ulHom L z).val_inv
    have h2 : W' * ulBlock Z = 1 := (ulHom L z).inv_val
    have hlr : lrBlock Z = W'ᵀ := by
      have hid := lrBlock_transpose_mul_ulBlock (z : Matrix.GeneralLinearGroup (Fin 54) L) z.2
      rw [← hZ] at hid
      have : (lrBlock Z)ᵀ = W' := by
        calc (lrBlock Z)ᵀ = (lrBlock Z)ᵀ * (ulBlock Z * W') := by rw [h1, Matrix.mul_one]
          _ = W' := by rw [← Matrix.mul_assoc, hid, Matrix.one_mul]
      rw [← this, Matrix.transpose_transpose]
    have hE' := commute_inv_of_commute h1 h2 (h i).1
    have hF' := commute_inv_of_commute h1 h2 (h i).2
    refine ⟨eq_of_blocks (hZd.mul (isBlockDiag_e6E L i)) ((isBlockDiag_e6E L i).mul hZd) ?_ ?_,
      eq_of_blocks (hZd.mul (isBlockDiag_e6F L i)) ((isBlockDiag_e6F L i).mul hZd) ?_ ?_⟩
    · rw [ulBlock_mul hZd, ulBlock_mul (isBlockDiag_e6E L i), ulBlock_e6E]
      exact (h i).1
    · rw [lrBlock_mul hZd, lrBlock_mul (isBlockDiag_e6E L i), lrBlock_e6E, hlr]
      exact transpose_commute hE'
    · rw [ulBlock_mul hZd, ulBlock_mul (isBlockDiag_e6F L i), ulBlock_e6F]
      exact (h i).2
    · rw [lrBlock_mul hZd, lrBlock_mul (isBlockDiag_e6F L i), lrBlock_e6F, hlr]
      exact transpose_commute hF'

end CFSG.TauCetiBridge.Twisted
