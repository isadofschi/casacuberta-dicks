/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.BigCellGeneric
public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellOp
public import CFSG.Adapters.TauCetiExceptional.MinusculeBigCell
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Adapters.TauCetiExceptional.MinusculeGenPoint
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Adapters.TauCetiExceptional.MinusculePeel
public import CFSG.Adapters.TauCetiExceptional.MinusculeTriangular
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootOps.Sparse
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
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
public import Mathlib.GroupTheory.NoncommPiCoprod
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
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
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

public noncomputable section

namespace CFSG.TauCetiBridge.Minuscule

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule CFSG.LieType.Steinberg
  CFSG.TauCetiBridge.BigCell

variable {τ : Tag} {D : MinData τ} (hV : D.Valid) (hA : TauCeti.IsFiniteType τ.cartan)
  (hpd : (τ.cartan.map (Int.cast : ℤ → ℚ)).PosDef) (hord : DegOrdered D)

@[expose] def ratMats :
    Set (Matrix (Fin D.d) (Fin D.d) ℚ) :=
  {z | ∃ g : hV.minGroup ℚ, natMat ℚ (hV.endo ℚ g) = z}

include hA hpd hord in
theorem exists_ringHom_mapMatrix_minGenMat
    {A : Type*} [CommRing A]
    (M : Matrix (Fin D.d) (Fin D.d) A)
    (hM : ∀ P : MvPolynomial (Fin D.d × Fin D.d) ℤ,
      (∀ g : hV.minGroup ℚ, evalMat (natMat ℚ (hV.endo ℚ g)) P = 0) → evalMat M P = 0)
    (hMunit : IsUnit (bigCellDet M)) :
    ∃ ψ : GenRing τ →+* A, ψ.mapMatrix (minGenMat hV) = M := by
  refine exists_ringHom_mapMatrix_eq (minGenMat hV)
    (isUnit_bigCellDet_bigCellUnit hV (GenRing τ) hord _ _ _)
    (fun T hT hinv => eq_top_of_minGenMat hV hpd hord T hT hinv) (ratMats hV) ?_ M
    (fun P hP => hM P fun g => hP _ ⟨g, rfl⟩) hMunit
  rintro _ ⟨g, rfl⟩ hΔ
  obtain ⟨cm, t, cp, hg⟩ := exists_bigCellUnit_eq hV hA ℚ hpd hord g hΔ
  exact ⟨specialize cm t cp, by rw [mapMatrix_specialize_minGenMat, hg]⟩

theorem bigCellUnit_mem
    (K : Type*) [Field K] (cm : Fin (nPos τ) → K) (t : Fin τ.rank → Kˣ)
    (cp : Fin (nPos τ) → K) : bigCellUnit hV K cm t cp ∈ hV.minGroup K := by
  refine mul_mem (mul_mem ?_ ?_) ?_
  · rw [uNeg, ← list_prod_xm_coe]
    exact Subtype.prop _
  · rw [dT, ← coe_torusElt hV K t]
    exact Subtype.prop _
  · rw [uPos, ← list_prod_xm_coe]
    exact Subtype.prop _

include hA hpd hord in
theorem exists_minGroup_natMat_eq
    (K : Type) [Field K] (M : Matrix (Fin D.d) (Fin D.d) K)
    (hM : ∀ P : MvPolynomial (Fin D.d × Fin D.d) ℤ,
      (∀ g : hV.minGroup ℚ, evalMat (natMat ℚ (hV.endo ℚ g)) P = 0) → evalMat M P = 0)
    (hΔ : bigCellDet M ≠ 0) : ∃ g : hV.minGroup K, natMat K (hV.endo K g) = M := by
  obtain ⟨ψ, hψ⟩ := exists_ringHom_mapMatrix_minGenMat hV hA hpd hord M hM (Ne.isUnit hΔ)
  rw [minGenMat, mapMatrix_natMat_bigCellUnit] at hψ
  exact ⟨⟨_, bigCellUnit_mem hV K _ _ _⟩, hψ⟩

theorem evalMat_rename {A : Type*} [CommRing A] {n m : ℕ} (f : Fin m × Fin m → Fin n × Fin n)
    (Y : Matrix (Fin n) (Fin n) A) (P : MvPolynomial (Fin m × Fin m) ℤ) :
    evalMat Y (MvPolynomial.rename f P) =
      evalMat (Matrix.of fun a b => Y (f (a, b)).1 (f (a, b)).2) P := by
  simp only [evalMat, MvPolynomial.coe_eval₂Hom, MvPolynomial.eval₂_rename]
  rfl

theorem submatrix_toMat
    {n : ℕ} (lab : Fin n ≃ Fin D.d) (K : Type*) [Field K]
    (h : hV.minGroup K) :
    ((toMat lab K h : Matrix.GeneralLinearGroup (Fin n) K) :
        Matrix (Fin n) (Fin n) K).submatrix lab.symm lab.symm = natMat K (hV.endo K h) := by
  ext a b
  rw [Matrix.submatrix_apply, toMat_apply, natMat_apply, Equiv.apply_symm_apply,
    Equiv.apply_symm_apply]

include hA hpd hord in
theorem exists_toMat_eq
    {n : ℕ} (lab : Fin n ≃ Fin D.d) (K : Type) [Field K]
    (g : Matrix.GeneralLinearGroup (Fin n) K)
    (hg : ∀ P : MvPolynomial (Fin n × Fin n) ℤ,
      (∀ h : hV.minGroup ℚ, evalMat ((toMat lab ℚ h : Matrix.GeneralLinearGroup (Fin n) ℚ) :
        Matrix (Fin n) (Fin n) ℚ) P = 0) → evalMat (g : Matrix (Fin n) (Fin n) K) P = 0)
    (hΔ : bigCellDet ((g : Matrix (Fin n) (Fin n) K).submatrix lab.symm lab.symm) ≠ 0) :
    ∃ h : hV.minGroup K, toMat lab K h = g := by
  set f : Fin D.d × Fin D.d → Fin n × Fin n := fun ab => (lab.symm ab.1, lab.symm ab.2)
  have hM : ∀ P : MvPolynomial (Fin D.d × Fin D.d) ℤ,
      (∀ h : hV.minGroup ℚ, evalMat (natMat ℚ (hV.endo ℚ h)) P = 0) →
        evalMat ((g : Matrix (Fin n) (Fin n) K).submatrix lab.symm lab.symm) P = 0 := by
    intro P hP
    have h1 := hg (MvPolynomial.rename f P) fun h => by
      rw [evalMat_rename, ← hP h, ← submatrix_toMat hV lab ℚ h]
      rfl
    rw [evalMat_rename] at h1
    exact h1
  obtain ⟨h, hh⟩ := exists_minGroup_natMat_eq hV hA hpd hord K _ hM hΔ
  refine ⟨h, Units.ext ?_⟩
  ext r s
  rw [toMat_apply, ← natMat_apply, hh, Matrix.submatrix_apply, Equiv.symm_apply_apply,
    Equiv.symm_apply_apply]

end CFSG.TauCetiBridge.Minuscule
