/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeAdPoly.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.MinusculeAd
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdInv
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjSigns
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjoint
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Mirror
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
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
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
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
public import Mathlib.Tactic.IntervalCases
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

public noncomputable section

namespace CFSG.TauCetiBridge.Minuscule

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule MinData
open CFSG.TauCetiBridge.BigCell (evalMat coordMatrix mapMatrix_evalMat_coordMatrix)

variable {τ : Tag} (D : MinData τ) (S : AdjSigns τ)

@[expose] def adjMat : Label τ → Matrix (Fin D.d) (Fin D.d) ℤ
  | .inl k => Matrix.diagonal fun a : Fin D.d => S.epsZ k * D.wt a k
  | .inr β => Matrix.of fun i j => S.sRoot β.1 * rootMat D β.1 i j

theorem natMat_adjMap_single
    (R : Type*) [CommRing R] (l : Label τ) :
    natMat R (adjMap R S D (Finsupp.single l 1)) = (adjMat D S l).map (Int.cast : ℤ → R) := by
  rcases l with k | ⟨β, hβ⟩
  · rw [show (Finsupp.single (Sum.inl k) 1 : RootModule τ R) = hVec τ R k from rfl,
      adjMap_hVec, map_smul, natMat_cartanOp]
    ext i j
    by_cases h : i = j
    · subst h
      simp [adjMat]
    · simp [adjMat, Matrix.diagonal_apply_ne _ h]
  · rw [← rootVec_eq_single R hβ, adjMap_rootVec, map_smul, natMat_rootOp]
    ext i j
    simp [adjMat]

variable {D S}

@[expose] def projMat
    {R : Type*} [CommRing R] (N : Matrix (Fin D.d) (Fin D.d) R) :
    Matrix (Fin D.d) (Fin D.d) R :=
  ∑ l : Label τ, matCoord D R S N l • (adjMat D S l).map (Int.cast : ℤ → R)

theorem natMat_adjMap_adjInv
    {R : Type*} [CommRing R] (X : Module.End R (Fin D.d →₀ R)) :
    natMat R (adjMap R S D (adjInv R S D X)) = projMat (S := S) (natMat R X) := by
  have e : adjInv R S D X = ∑ l : Label τ, matCoord D R S (natMat R X) l • Finsupp.single l 1 := by
    ext l'
    rw [adjInv_apply, Finsupp.finsetSum_apply, Finset.sum_eq_single l']
    · rw [Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, mul_one]
    · intro l _ hl
      rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne hl.symm, smul_zero]
    · simp
  rw [e, map_sum, map_sum, projMat]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [map_smul, map_smul, natMat_adjMap_single]

theorem mapMatrix_projMat
    {R R' : Type*} [CommRing R] [CommRing R'] (f : R →+* R')
    (N : Matrix (Fin D.d) (Fin D.d) R) :
    f.mapMatrix (projMat (S := S) N) = projMat (S := S) (f.mapMatrix N) := by
  simp only [projMat, map_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.smul_apply, smul_eq_mul, map_mul,
    map_intCast, map_matCoord]

variable (S)

@[expose] def conjMat {R : Type*} [CommRing R] (M : Matrix (Fin D.d) (Fin D.d) R) (l : Label τ) :
    Matrix (Fin D.d) (Fin D.d) R :=
  M * (adjMat D S l).map (Int.cast : ℤ → R) * M.adjugate

theorem mapMatrix_conjMat {R R' : Type*} [CommRing R] [CommRing R'] (f : R →+* R')
    (M : Matrix (Fin D.d) (Fin D.d) R) (l : Label τ) :
    f.mapMatrix (conjMat S M l) = conjMat S (f.mapMatrix M) l := by
  rw [conjMat, conjMat, map_mul, map_mul, RingHom.map_adjugate]
  congr 2
  ext i j
  simp

open CFSG.TauCetiBridge.BigCell (nLab posEquiv) in
@[expose] def adMat
    {R : Type*} [CommRing R] (M : Matrix (Fin D.d) (Fin D.d) R) :
    Matrix (Fin (nLab τ)) (Fin (nLab τ)) R :=
  Matrix.of fun i j => matCoord D R S (conjMat S M ((posEquiv τ).symm j)) ((posEquiv τ).symm i)

theorem mapMatrix_adMat
    {R R' : Type*} [CommRing R] [CommRing R'] (f : R →+* R')
    (M : Matrix (Fin D.d) (Fin D.d) R) : f.mapMatrix (adMat S M) = adMat S (f.mapMatrix M) := by
  ext i j
  change f (adMat S M i j) = adMat S (f.mapMatrix M) i j
  simp only [adMat, Matrix.of_apply]
  rw [map_matCoord, mapMatrix_conjMat]

theorem evalMat_natural {d : ℕ} (q : ∀ (A : Type) [CommRing A], Matrix (Fin d) (Fin d) A → A)
    (hq : ∀ (A B : Type) [CommRing A] [CommRing B] (f : A →+* B) (M : Matrix (Fin d) (Fin d) A),
      f (q A M) = q B (f.mapMatrix M))
    {A : Type} [CommRing A] (M : Matrix (Fin d) (Fin d) A) :
    evalMat M (q (MvPolynomial (Fin d × Fin d) ℤ) (coordMatrix d)) = q A M := by
  rw [hq _ _ (evalMat M), mapMatrix_evalMat_coordMatrix]

theorem natural_eq_zero {d : ℕ} (q : ∀ (A : Type) [CommRing A], Matrix (Fin d) (Fin d) A → A)
    (hq : ∀ (A B : Type) [CommRing A] [CommRing B] (f : A →+* B) (M : Matrix (Fin d) (Fin d) A),
      f (q A M) = q B (f.mapMatrix M))
    {K : Type} [CommRing K] (T : Set (Matrix (Fin d) (Fin d) K)) (hT : ∀ N ∈ T, q K N = 0)
    {A : Type} [CommRing A] (M : Matrix (Fin d) (Fin d) A)
    (hM : ∀ P : MvPolynomial (Fin d × Fin d) ℤ, (∀ N ∈ T, evalMat N P = 0) → evalMat M P = 0) :
    q A M = 0 := by
  rw [← evalMat_natural q hq M]
  exact hM _ fun N hN => by rw [evalMat_natural q hq N, hT N hN]

section Units

variable {R : Type*} [CommRing R]

theorem natMat_inv_eq_adjugate (g : (Module.End R (Fin D.d →₀ R))ˣ)
    (hg : (natMat R (g : Module.End R (Fin D.d →₀ R))).det = 1) :
    natMat R ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) =
      (natMat R (g : Module.End R (Fin D.d →₀ R))).adjugate := by
  have h1 : natMat R (g : Module.End R (Fin D.d →₀ R)) *
      natMat R ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  calc natMat R ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) =
        ((natMat R (g : Module.End R (Fin D.d →₀ R))).adjugate *
          natMat R (g : Module.End R (Fin D.d →₀ R))) *
          natMat R ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) := by
        rw [Matrix.adjugate_mul, hg, one_smul, one_mul]
    _ = _ := by rw [mul_assoc, h1, mul_one]

theorem conjMat_natMat
    (g : (Module.End R (Fin D.d →₀ R))ˣ)
    (hg : (natMat R (g : Module.End R (Fin D.d →₀ R))).det = 1) (l : Label τ) :
    conjMat S (natMat R (g : Module.End R (Fin D.d →₀ R))) l =
      natMat R ((g : Module.End R (Fin D.d →₀ R)) * adjMap R S D (Finsupp.single l 1) *
        ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R))) := by
  rw [map_mul, map_mul, natMat_inv_eq_adjugate g hg, natMat_adjMap_single, conjMat]

variable (hV : D.Valid) (hpd : (τ.cartan.map (Int.cast : ℤ → ℚ)).PosDef)
include hV hpd

theorem conjMat_eq_projMat
    {g : (Module.End R (Fin D.d →₀ R))ˣ} (hgN : g ∈ adjNormalizer R S D)
    (hg : (natMat R (g : Module.End R (Fin D.d →₀ R))).det = 1) (l : Label τ) :
    conjMat S (natMat R (g : Module.End R (Fin D.d →₀ R))) l =
      projMat (S := S) (conjMat S (natMat R (g : Module.End R (Fin D.d →₀ R))) l) := by
  obtain ⟨w, hw⟩ := hgN.1 (Finsupp.single l 1)
  rw [conjMat_natMat S g hg, hw, ← natMat_adjMap_adjInv, adjInv_adjMap R hV hpd S]

theorem adMat_natMat
    (g : adjNormalizer R S D)
    (hg : (natMat R ((g : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R))).det =
      1) :
    adMat S (natMat R ((g : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R))) =
      BigCell.natMat τ R ((ad hV hpd S g : (Module.End R (RootModule τ R))ˣ) :
        Module.End R (RootModule τ R)) := by
  ext i j
  rw [adMat, Matrix.of_apply, conjMat_natMat S _ hg, BigCell.natMat_apply, coe_ad, adEnd_apply,
    adjInv_apply]

end Units

end CFSG.TauCetiBridge.Minuscule
