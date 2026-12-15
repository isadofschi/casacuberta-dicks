/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/EvenE6d.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.EvenBlockEndgame
public import CFSG.Adapters.TauCetiExceptional.EvenMono
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Adapters.TauCetiExceptional.MinusculeMono
public import CFSG.Adapters.TauCetiExceptional.MinusculePeel
public import CFSG.Adapters.TauCetiExceptional.TwistedBlock
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Block
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Carrier
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Dual
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Upper
public import CFSG.Adapters.TauCetiExceptional.TwistedEndgame
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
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
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.BruhatExtras
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.Unipotent
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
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
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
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
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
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
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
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
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.LinearAlgebra.TensorProduct.Separation
import all TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.E6.MinusculeWeight

public noncomputable section

namespace CFSG.TauCetiBridge.Even

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley TauCeti BigCell Twisted
open TauCeti.DynkinType TauCeti.E6DoubledMinuscule
open scoped Matrix

@[expose] def tableMono {r n : ℕ} (T : MinusculeWeightTable (Fin r) (Fin n)) (L : Type)
    [Field L] : MonoRoots L n r where
  E i := (T.raisingMatrix i).map (Int.cast : ℤ → L)
  F i := (T.loweringMatrix i).map (Int.cast : ℤ → L)
  wt := T.weight
  refl := T.reflection
  E_apply i a b := by
    rw [Matrix.map_apply, T.raisingMatrix_apply]
    split_ifs <;> simp
  F_apply i a b := by
    rw [Matrix.map_apply, T.loweringMatrix_apply]
    split_ifs <;> simp
  refl_refl := T.reflection_apply_apply
  wt_refl := T.weight_reflection_self

theorem e6_isDiag_of_commute_two {L : Type} [Field L] (z : ↥(E6DoubledMinuscule.points L))
    (h : ∀ i, ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) *
        e6E L i = e6E L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) :
          Matrix (Fin 54) (Fin 54) L) ∧
      ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) * e6F L i =
        e6F L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L))
    {a b : Fin 54} (hab : a ≠ b) :
    ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) a b = 0 := by
  set Z := ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) with hZ
  have hZd : IsBlockDiag e6Blk L Z := points_isBlockDiag L z
  have hU := (commute_iff_ulBlock L z).1 h
  simp only [raisingMatrix_eq_weightTable, loweringMatrix_eq_weightTable] at hU
  have hUd : ∀ x y, x ≠ y → ulBlock Z x y = 0 := fun x y hxy =>
    (tableMono E6Minuscule.weightTable L).isDiag_of_commute
      E6Minuscule.weightTable.weight_injective
      E6Minuscule.weightTable.weight_eq_neg_one_or_eq_zero_or_eq_one
      (fun i => (hU i).1) (fun i => (hU i).2) hxy
  have hdual := lrBlock_transpose_mul_ulBlock (z : Matrix.GeneralLinearGroup (Fin 54) L) z.2
  rw [← hZ] at hdual
  have hsum : ∀ y x, ((lrBlock Z)ᵀ * ulBlock Z) y x = lrBlock Z x y * ulBlock Z x x := by
    intro y x
    rw [Matrix.mul_apply, Finset.sum_eq_single x (fun c _ hc => by rw [hUd c x hc, mul_zero])
      (by simp), Matrix.transpose_apply]
  have hxx : ∀ x, ulBlock Z x x ≠ 0 := fun x h0 => by
    have e := congrFun (congrFun hdual x) x
    rw [hsum, h0, mul_zero, Matrix.one_apply_eq] at e
    exact zero_ne_one e
  have hLd : ∀ x y, x ≠ y → lrBlock Z x y = 0 := by
    intro x y hxy
    have e := congrFun (congrFun hdual y) x
    rw [hsum, Matrix.one_apply_ne hxy.symm] at e
    exact (mul_eq_zero.1 e).resolve_right (hxx x)
  obtain ⟨x, rfl⟩ := matrixIndexEquiv.surjective a
  obtain ⟨y, rfl⟩ := matrixIndexEquiv.surjective b
  rcases x with x | x <;> rcases y with y | y
  · exact hUd x y fun e => hab (by rw [e])
  · exact hZd _ _ (by rw [e6Blk_inl, e6Blk_inr]; decide)
  · exact hZd _ _ (by rw [e6Blk_inr, e6Blk_inl]; decide)
  · exact hLd x y fun e => hab (by rw [e])

theorem e6_table_head : (∀ i, e6MinusculeWeight 0 i ≠ -1) ∧
    ∀ b : Fin 27, b ≠ 0 → ∃ i, e6MinusculeWeight b i = -1 := by
  decide +kernel

theorem e6_table_excl : ∀ π' : Equiv.Perm (Fin (Tag.rank .E6)),
    (∀ ij : Fin (Tag.rank .E6) × Fin (Tag.rank .E6),
      Tag.cartan .E6 (π' ij.1) (π' ij.2) = Tag.cartan .E6 ij.1 ij.2) →
      (∀ j, e6MinusculeWeight 0 j = 1 ↔ e6MinusculeWeight 0 (π' j) = 1) → π' = 1 := by
  decide +kernel

namespace E6PushDown

variable {L : Type} [Field L] (P : Twisted.E6PushDown L)

theorem mem_center_of_commute_two {z : ↥(E6DoubledMinuscule.points L)}
    (h : ∀ i, ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) *
        e6E L i = e6E L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) :
          Matrix (Fin 54) (Fin 54) L) ∧
      ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) * e6F L i =
        e6F L i * ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L)) :
    z ∈ Subgroup.center ↥(E6DoubledMinuscule.points L) := by
  have hdiag : ∀ a b, a ≠ b →
      ((z : Matrix.GeneralLinearGroup (Fin 54) L) : Matrix (Fin 54) (Fin 54) L) a b = 0 :=
    fun _ _ hab => e6_isDiag_of_commute_two z h hab
  rw [Subgroup.mem_center_iff]
  intro w
  refine Subtype.ext (Units.ext ?_)
  simp only [Subgroup.coe_mul, Units.val_mul]
  exact (commute_of_diag e6Blk hdiag
    (fun a b hab => e6_diag_eq_of_commute hdiag (fun i => (h i).1) (fun i => (h i).2) hab)
    (e6d_points_isBlockDiag L _ w.2)).symm

@[expose] def blockCarrierTwo : BlockCarrier .E6 L 54 2 where
  C := E6DoubledMinuscule.points L
  π := P.π
  u := Twisted.E6PushDown.u
  v := Twisted.E6PushDown.v
  E := e6E L
  F := e6F L
  coe_u := Twisted.E6PushDown.coe_u
  coe_v := Twisted.E6PushDown.coe_v
  u_add i c d := by simp only [Twisted.E6PushDown.u, ofAdd_add, map_mul]
  v_add i c d := by simp only [Twisted.E6PushDown.v, ofAdd_add, map_mul]
  π_u i c := P.π_u i c
  π_v i c := P.π_v i c
  blk := e6Blk
  block z := e6d_points_isBlockDiag L _ z.2
  ker_diag z hz _ _ hab := e6_isDiag_of_commute_two z ((P.ker_iff z).1 hz) hab
  ker_center z hz := mem_center_of_commute_two ((P.ker_iff z).1 hz)
  wt := e6Wt
  wt_mem := e6Wt_mem
  comm := e6E_comm L
  comm_HE := e6E_commH L
  E_ne := e6E_ne_zero L
  cartan_off := cartan_E6_off
  excl := fun π' hc h => e6_excl π' hc h

end E6PushDown

theorem exclTwo_e6
    {L : Type} [Field L] (P : Twisted.E6PushDown L) :
    ExclTwo (E6PushDown.blockCarrierTwo P) := by
  intro z π' c hc hcart hE hF
  set Z : Matrix (Fin 54) (Fin 54) L := (E6PushDown.blockCarrierTwo P).mat z with hZ
  set Zi : Matrix (Fin 54) (Fin 54) L := (E6PushDown.blockCarrierTwo P).mat z⁻¹ with hZi
  have hZd : IsBlockDiag e6Blk L Z := points_isBlockDiag L z
  have hZd' : IsBlockDiag e6Blk L Zi := points_isBlockDiag L z⁻¹
  have hzi : ulBlock Zi * ulBlock Z = 1 := by
    rw [← ulBlock_mul hZd', hZi, hZ, (E6PushDown.blockCarrierTwo P).mat_inv_mul z, ulBlock_one]
  have hE' : ∀ j, ulBlock Z * (tableMono E6Minuscule.weightTable L).E j * ulBlock Zi =
      c j • (tableMono E6Minuscule.weightTable L).E (π' j) := by
    intro j
    have e : ulBlock (Z * e6E L j * Zi) = ulBlock (c j • e6E L (π' j)) := congrArg ulBlock (hE j)
    rw [ulBlock_mul (hZd.mul (isBlockDiag_e6E L j)), ulBlock_mul hZd, ulBlock_smul,
      ulBlock_e6E L j, ulBlock_e6E L (π' j), raisingMatrix_eq_weightTable j,
      raisingMatrix_eq_weightTable (π' j)] at e
    exact e
  have hF' : ∀ j, ulBlock Z * (tableMono E6Minuscule.weightTable L).F j * ulBlock Zi =
      (c j)⁻¹ • (tableMono E6Minuscule.weightTable L).F (π' j) := by
    intro j
    have e : ulBlock (Z * e6F L j * Zi) = ulBlock ((c j)⁻¹ • e6F L (π' j)) :=
      congrArg ulBlock (hF j)
    rw [ulBlock_mul (hZd.mul (isBlockDiag_e6F L j)), ulBlock_mul hZd, ulBlock_smul,
      ulBlock_e6F L j, ulBlock_e6F L (π' j), loweringMatrix_eq_weightTable j,
      loweringMatrix_eq_weightTable (π' j)] at e
    exact e
  have hwt : (tableMono E6Minuscule.weightTable L).wt = e6MinusculeWeight :=
    E6Minuscule.weightTable_weight
  refine e6_table_excl π' (fun ij => hcart ij.1 ij.2) fun j => ?_
  have key := (tableMono E6Minuscule.weightTable L).wt_eq_one_iff_of_conj (fun _ => (0 : Fin 1))
    hzi (fun _ _ h => absurd rfl h) π' hc hE' hF' (h := 0) (by rw [hwt]; exact e6_table_head.1)
    (fun b _ hb => by rw [hwt]; exact e6_table_head.2 b hb) j
  rwa [hwt] at key

end CFSG.TauCetiBridge.Even
