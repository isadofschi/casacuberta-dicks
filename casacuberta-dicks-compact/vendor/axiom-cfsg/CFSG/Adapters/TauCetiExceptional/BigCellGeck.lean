/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/BigCellGeck.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellNormal
public import CFSG.Adapters.TauCetiExceptional.BigCellPoints
public import CFSG.Adapters.TauCetiExceptional.FrameworkClosure
public import CFSG.Adapters.TauCetiExceptional.FrameworkTransport
public import CFSG.Adapters.TauCetiExceptional.Interface
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import Mathlib.Algebra.Group.Action.Defs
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
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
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
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.LinearAlgebra.TensorProduct.Separation

public noncomputable section

namespace CFSG.TauCetiBridge

open CFSG.Blueprint.Chevalley TauCeti BigCell MvPolynomial

@[expose] def GeckRootGenerated (t : DynkinType) (ht : t.Valid) : Prop :=
  t.geckDefiningIdeal ht = UniversalEnvelopingAlgebra.kostantGeneratedDefiningIdeal
    (t.lieBasis ht).rootGenerator (t.lieBasis ht).h (t.geckRepresentation ht)
    (t.geckCoordinateLattice ht).toAddSubgroup
    (t.geckRepresentation_kostantForm_mem_geckCoordinateLattice ht)
    (t.isNilpotent_geckRepresentation_rootGenerator ht) (t.geckCoordinateBasisFin ht)

namespace GeckMatch

variable {τ : Tag} {t : DynkinType} {ht : t.Valid} (M : GeckMatch τ t ht)

@[expose] def geckIdx (i : Fin (nLab τ)) : Fin (t.geckDim ht) :=
  M.lab.symm ((posEquiv τ).symm i)

theorem lab_geckIdx
    (i : Fin (nLab τ)) : M.lab (M.geckIdx i) = (posEquiv τ).symm i :=
  M.lab.apply_symm_apply _

@[expose] def geckSubst (ij : Fin (nLab τ) × Fin (nLab τ)) :
    MvPolynomial (Fin (t.geckDim ht) × Fin (t.geckDim ht)) ℤ :=
  C ((M.sgn (M.geckIdx ij.1) : ℤ) * (M.sgn (M.geckIdx ij.2) : ℤ)) *
    X (M.geckIdx ij.1, M.geckIdx ij.2)

theorem sgn_mul_sgn {A : Type} [CommRing A] (s : ℤˣ) : ((s : ℤ) : A) * ((s : ℤ) : A) = 1 := by
  rcases Int.units_eq_one_or s with rfl | rfl <;> simp

theorem natMat_toGeck_symm_apply (A : Type) [CommRing A]
    (z : Matrix.GeneralLinearGroup (Fin (t.geckDim ht)) A) (i j : Fin (nLab τ)) :
    natMat τ A ((M.toGeck A).symm z : Module.End A (RootModule τ A)) i j =
      ((M.sgn (M.geckIdx i) : ℤ) : A) *
        (z : Matrix (Fin (t.geckDim ht)) (Fin (t.geckDim ht)) A) (M.geckIdx i) (M.geckIdx j) *
          ((M.sgn (M.geckIdx j) : ℤ) : A) := by
  have h := M.toGeck_apply A ((M.toGeck A).symm z) (M.geckIdx i) (M.geckIdx j)
  rw [MulEquiv.apply_symm_apply, M.lab_geckIdx, M.lab_geckIdx] at h
  rw [natMat_apply, h]
  rw [show ∀ a b c : A, a * (a * b * c) * c = (a * a) * b * (c * c) from fun a b c => by ring,
    sgn_mul_sgn, sgn_mul_sgn, one_mul, mul_one]

theorem evalMat_natMat_toGeck_symm (A : Type) [CommRing A]
    (z : Matrix.GeneralLinearGroup (Fin (t.geckDim ht)) A)
    (P : MvPolynomial (Fin (nLab τ) × Fin (nLab τ)) ℤ) :
    evalMat (natMat τ A ((M.toGeck A).symm z : Module.End A (RootModule τ A))) P =
      aeval (fun ij : Fin (t.geckDim ht) × Fin (t.geckDim ht) =>
        (z : Matrix (Fin (t.geckDim ht)) (Fin (t.geckDim ht)) A) ij.1 ij.2)
        (bind₁ M.geckSubst P) := by
  rw [aeval_bind₁, aeval_eq_eval₂Hom, algebraMap_int_eq, evalMat]
  congr 2
  funext ij
  rw [natMat_toGeck_symm_apply, geckSubst, map_mul, aeval_C, aeval_X, algebraMap_int_eq,
    eq_intCast, Int.cast_mul]
  ring

@[expose] def nativeCarrier (L : Type) [Field L] : Subgroup (ModGL τ L) :=
  (t.geckPoints ht L).map (M.toGeck L).symm.toMonoidHom

theorem toGeck_mem_geckPoints_of_mem_nativeCarrier {L : Type} [Field L] {h : ModGL τ L}
    (hh : h ∈ M.nativeCarrier L) : M.toGeck L h ∈ t.geckPoints ht L := by
  obtain ⟨z, hz, rfl⟩ := hh
  change M.toGeck L ((M.toGeck L).symm z) ∈ _
  rwa [MulEquiv.apply_symm_apply]

theorem adjointGroup_le_nativeCarrier
    (L : Type) [Field L] :
    adjointGroup τ L ≤ M.nativeCarrier L := fun g hg =>
  ⟨M.toGeck L g, M.map_toGeck_adjointGroup_le_geckPoints L ⟨g, hg, rfl⟩,
    (M.toGeck L).symm_apply_apply g⟩

theorem vanishes_of_mem_nativeCarrier
    (hgen : GeckRootGenerated t ht) (L : Type) [Field L]
    {h : ModGL τ L} (hh : h ∈ M.nativeCarrier L) (P : MvPolynomial (Fin (nLab τ) × Fin (nLab τ)) ℤ)
    (hP : VanishesOnRat τ P) :
    evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0 := by
  have e := M.evalMat_natMat_toGeck_symm L (M.toGeck L h) P
  rw [MulEquiv.symm_apply_apply] at e
  rw [e]
  refine M.aeval_eq_zero_of_forall_adjointGroup hgen _ (fun g hg => ?_) L _
    (M.toGeck_mem_geckPoints_of_mem_nativeCarrier hh)
  have e' := M.evalMat_natMat_toGeck_symm ℚ (M.toGeck ℚ g) P
  rw [MulEquiv.symm_apply_apply] at e'
  rw [← e']
  exact hP g hg

theorem mem_adjointGroup_of_mem_nativeCarrier
    (hgen : GeckRootGenerated t ht) {L : Type}
    [Field L] [IsAlgClosed L] {h : ModGL τ L} (hh : h ∈ M.nativeCarrier L)
    (hΔ : bigCellDet (natMat τ L (h : Module.End L (RootModule τ L))) ≠ 0) :
    h ∈ adjointGroup τ L :=
  mem_adjointGroup_of_isUnit_bigCellDet h (M.vanishes_of_mem_nativeCarrier hgen L hh) hΔ

theorem nativeCarrier_le_normalizer
    (hgen : GeckRootGenerated t ht) (L : Type) [Field L]
    [IsAlgClosed L] :
    M.nativeCarrier L ≤ Subgroup.normalizer (adjointGroup τ L : Set (ModGL τ L)) :=
  le_normalizer_adjointGroup _ (M.adjointGroup_le_nativeCarrier L)
    fun _ hh => M.vanishes_of_mem_nativeCarrier hgen L hh

end GeckMatch

end CFSG.TauCetiBridge
