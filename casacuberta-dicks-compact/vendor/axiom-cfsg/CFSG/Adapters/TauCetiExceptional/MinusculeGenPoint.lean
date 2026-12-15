/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeGenPoint.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellGeneric
public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellOp
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.Sparse
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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

variable (τ : Tag)

@[expose] def posList : List (Fin (nPos τ)) :=
  (List.finRange (nPos τ)).mergeSort fun j j' =>
    decide (height (posRootEnum τ j) ≤ height (posRootEnum τ j'))

theorem posList_perm : (posList τ).Perm (List.finRange (nPos τ)) :=
  List.mergeSort_perm _ _

theorem posList_nodup : (posList τ).Nodup :=
  (posList_perm τ).nodup_iff.2 (List.nodup_finRange _)

theorem mem_posList (j : Fin (nPos τ)) : j ∈ posList τ :=
  (posList_perm τ).mem_iff.2 (List.mem_finRange j)

theorem posList_sorted :
    (posList τ).Pairwise fun j j' => height (posRootEnum τ j) ≤ height (posRootEnum τ j') := by
  have h := List.pairwise_mergeSort (le := fun j j' : Fin (nPos τ) =>
    decide (height (posRootEnum τ j) ≤ height (posRootEnum τ j'))) (fun a b c hab hbc => by
      simp only [decide_eq_true_eq] at hab hbc ⊢
      exact le_trans hab hbc) (fun a b => by
      simp only [Bool.or_eq_true, decide_eq_true_eq]
      exact le_total _ _) (List.finRange (nPos τ))
  exact h.imp fun hab => by simpa using hab

variable {τ}

variable {D : MinData τ} (hV : D.Valid) (R : Type*) [CommRing R]

@[expose] def uPos
    (c : Fin (nPos τ) → R) : (Module.End R (Fin D.d →₀ R))ˣ :=
  ((posList τ).map fun j => rootUnit hV R (posRootEnum τ j) (c j)).prod

@[expose] def uNeg
    (c : Fin (nPos τ) → R) : (Module.End R (Fin D.d →₀ R))ˣ :=
  ((posList τ).map fun j => rootUnit hV R (-posRootEnum τ j) (c j)).prod

variable {R} in
@[expose] def dT
    (D : MinData τ) (t : Fin τ.rank → Rˣ) : (Module.End R (Fin D.d →₀ R))ˣ :=
  diagUnit fun a => TauCeti.torusCharacter t (D.wt a)

@[expose] def bigCellUnit
    (cm : Fin (nPos τ) → R) (t : Fin τ.rank → Rˣ)
    (cp : Fin (nPos τ) → R) : (Module.End R (Fin D.d →₀ R))ˣ :=
  uNeg hV R cm * dT D t * uPos hV R cp

theorem natMat_list_prod (l : List (Module.End R (Fin D.d →₀ R))ˣ) :
    natMat R ((l.prod : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) =
      (l.map fun g : (Module.End R (Fin D.d →₀ R))ˣ =>
        natMat R (g : Module.End R (Fin D.d →₀ R))).prod := by
  induction l with
  | nil => simp
  | cons g l ih => rw [List.prod_cons, Units.val_mul, map_mul, ih, List.map_cons, List.prod_cons]

theorem isUpperUni_natMat_uPos
    (hord : DegOrdered D) (c : Fin (nPos τ) → R) :
    IsUpperUni (natMat R (uPos hV R c : Module.End R (Fin D.d →₀ R))) := by
  rw [uPos, natMat_list_prod, List.map_map]
  induction posList τ with
  | nil => exact isUpperUni_one
  | cons j l ih =>
    rw [List.map_cons, List.prod_cons]
    exact (isUpperUni_natMat_rootUnit hV hord R (posRootEnum_pos τ j).1
      (posRootEnum_pos τ j).2 (c j)).mul ih

theorem isLowerUni_natMat_uNeg
    (hord : DegOrdered D) (c : Fin (nPos τ) → R) :
    IsLowerUni (natMat R (uNeg hV R c : Module.End R (Fin D.d →₀ R))) := by
  rw [uNeg, natMat_list_prod, List.map_map]
  induction posList τ with
  | nil => exact isLowerUni_one
  | cons j l ih =>
    rw [List.map_cons, List.prod_cons]
    have hneg : ht (-posRootEnum τ j) < 0 := by
      have := (posRootEnum_pos τ j).2
      simp only [ht, Pi.neg_apply, Finset.sum_neg_distrib, height] at this ⊢
      omega
    exact (isLowerUni_natMat_rootUnit hV hord R
      (CFSG.LieType.Chevalley.IsRoot.neg (posRootEnum_pos τ j).1) hneg
      (c j)).mul ih

theorem isLDU_bigCellUnit
    (hord : DegOrdered D) (cm : Fin (nPos τ) → R) (t : Fin τ.rank → Rˣ)
    (cp : Fin (nPos τ) → R) :
    IsLDU (natMat R (uNeg hV R cm : Module.End R (Fin D.d →₀ R)))
      (natMat R (dT D t : Module.End R (Fin D.d →₀ R)))
      (natMat R (uPos hV R cp : Module.End R (Fin D.d →₀ R))) where
  l_one := (isLowerUni_natMat_uNeg hV R hord cm).diag
  l_zero := (isLowerUni_natMat_uNeg hV R hord cm).upper
  d_zero i j hij := by
    rw [dT, natMat_diagUnit, Matrix.diagonal_apply_ne _ hij]
  u_one := (isUpperUni_natMat_uPos hV R hord cp).diag
  u_zero := (isUpperUni_natMat_uPos hV R hord cp).lower

theorem natMat_bigCellUnit
    (cm : Fin (nPos τ) → R) (t : Fin τ.rank → Rˣ)
    (cp : Fin (nPos τ) → R) :
    natMat R (bigCellUnit hV R cm t cp : Module.End R (Fin D.d →₀ R)) =
      natMat R (uNeg hV R cm : Module.End R (Fin D.d →₀ R)) *
        natMat R (dT D t : Module.End R (Fin D.d →₀ R)) *
          natMat R (uPos hV R cp : Module.End R (Fin D.d →₀ R)) := by
  rw [bigCellUnit, Units.val_mul, Units.val_mul, map_mul, map_mul]

theorem isUnit_bigCellDet_bigCellUnit
    (hord : DegOrdered D) (cm : Fin (nPos τ) → R)
    (t : Fin τ.rank → Rˣ) (cp : Fin (nPos τ) → R) :
    IsUnit (bigCellDet (natMat R (bigCellUnit hV R cm t cp : Module.End R (Fin D.d →₀ R)))) := by
  rw [natMat_bigCellUnit, bigCellDet]
  refine IsUnit.prod_univ_iff.2 fun i => ?_
  rw [(isLDU_bigCellUnit hV R hord cm t cp).leadMinor_eq]
  refine IsUnit.prod_iff.2 fun a _ => ?_
  rw [dT, natMat_diagUnit, Matrix.diagonal_apply_eq]
  exact Units.isUnit _

variable {R} {S : Type*} [CommRing S] (f : R →+* S)

theorem mapMatrix_natMat_list_prod_rootUnit
    (l : List (Fin (nPos τ)))
    (γ : Fin (nPos τ) → Fin τ.rank → ℤ) (c : Fin (nPos τ) → R) :
    f.mapMatrix (natMat R ((((l.map fun j => rootUnit hV R (γ j) (c j)).prod :
        (Module.End R (Fin D.d →₀ R))ˣ)) : Module.End R (Fin D.d →₀ R))) =
      natMat S ((((l.map fun j => rootUnit hV S (γ j) (f (c j))).prod :
        (Module.End S (Fin D.d →₀ S))ˣ)) : Module.End S (Fin D.d →₀ S)) := by
  induction l with
  | nil => simp
  | cons j l ih =>
    simp only [List.map_cons, List.prod_cons, Units.val_mul, map_mul]
    rw [ih, mapMatrix_natMat_rootUnit]

theorem mapMatrix_natMat_dT
    (t : Fin τ.rank → Rˣ) :
    f.mapMatrix (natMat R (dT D t : Module.End R (Fin D.d →₀ R))) =
      natMat S (dT D (fun k => Units.map (f : R →* S) (t k)) : Module.End S (Fin D.d →₀ S)) := by
  rw [dT, dT, natMat_diagUnit, natMat_diagUnit]
  ext r s
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.diagonal_apply]
  split_ifs with h
  · subst h
    rw [← TauCeti.map_torusCharacter]
    rfl
  · exact map_zero f

theorem mapMatrix_natMat_bigCellUnit
    (cm : Fin (nPos τ) → R) (t : Fin τ.rank → Rˣ)
    (cp : Fin (nPos τ) → R) :
    f.mapMatrix (natMat R (bigCellUnit hV R cm t cp : Module.End R (Fin D.d →₀ R))) =
      natMat S (bigCellUnit hV S (fun j => f (cm j)) (fun k => Units.map (f : R →* S) (t k))
        (fun j => f (cp j)) : Module.End S (Fin D.d →₀ S)) := by
  rw [natMat_bigCellUnit, natMat_bigCellUnit, map_mul, map_mul, mapMatrix_natMat_dT, uNeg, uPos,
    uNeg, uPos, mapMatrix_natMat_list_prod_rootUnit, mapMatrix_natMat_list_prod_rootUnit]

@[expose] def minGenMat :
    Matrix (Fin D.d) (Fin D.d) (GenRing τ) :=
  natMat (GenRing τ)
    (bigCellUnit hV (GenRing τ) (genCm τ) (genA τ) (genCp τ) : Module.End _ (Fin D.d →₀ _))

theorem mapMatrix_specialize_minGenMat
    {K : Type} [CommRing K] (cm : Fin (nPos τ) → K)
    (a : Fin τ.rank → Kˣ) (cp : Fin (nPos τ) → K) :
    (specialize cm a cp).mapMatrix (minGenMat hV) =
      natMat K (bigCellUnit hV K cm a cp : Module.End K (Fin D.d →₀ K)) := by
  rw [minGenMat, mapMatrix_natMat_bigCellUnit]
  have h1 : (fun j => specialize cm a cp (genCm τ j)) = cm := funext (specialize_genCm cm a cp)
  have h2 : (fun k => Units.map (specialize cm a cp : GenRing τ →* K) (genA τ k)) = a :=
    funext (specialize_genA cm a cp)
  have h3 : (fun j => specialize cm a cp (genCp τ j)) = cp := funext (specialize_genCp cm a cp)
  rw [h1, h2, h3]

end CFSG.TauCetiBridge.Minuscule
