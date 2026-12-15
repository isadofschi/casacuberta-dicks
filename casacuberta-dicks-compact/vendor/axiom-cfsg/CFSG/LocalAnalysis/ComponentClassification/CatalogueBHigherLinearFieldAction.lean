/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBHigherLinearFieldAction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.LinearFieldTransport
public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearRingEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ProjectiveSemilinear
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.ComponentClassification.CatalogueBHigherLinearField

noncomputable section

open Matrix

universe u v

@[expose] def glFieldEquiv {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F) :
    GL ι K ≃* GL ι F where
  toFun := GeneralLinearGroup.map e.toRingHom
  invFun := GeneralLinearGroup.map e.symm.toRingHom
  left_inv A := by
    apply GeneralLinearGroup.ext
    intro i j
    exact e.symm_apply_apply (A i j)
  right_inv A := by
    apply GeneralLinearGroup.ext
    intro i j
    exact e.apply_symm_apply (A i j)
  map_mul' := map_mul _

theorem glFieldEquiv_entry {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F)
    (A : GL ι K) (i j : ι) : glFieldEquiv ι e A i j = e (A i j) := rfl

theorem glFieldEquiv_scalar {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F) (c : Kˣ) :
    glFieldEquiv ι e (GeneralLinearGroup.scalar ι c) =
      GeneralLinearGroup.scalar ι (Units.map e.toMonoidHom c) :=
  GeneralLinearGroup.map_scalar e.toRingHom c

abbrev slFieldEquiv {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F) :
    SpecialLinearGroup ι K ≃* SpecialLinearGroup ι F :=
  CFSG.ClassicalModels.specialLinearFieldEquiv e ι

theorem slFieldEquiv_entry {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F)
    (A : SpecialLinearGroup ι K) (i j : ι) :
    slFieldEquiv ι e A i j = e (A i j) := rfl

theorem toGL_slFieldEquiv {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F)
    (A : SpecialLinearGroup ι K) :
    SpecialLinearGroup.toGL (slFieldEquiv ι e A) =
      glFieldEquiv ι e (SpecialLinearGroup.toGL A) := by
  apply GeneralLinearGroup.ext
  intro i j
  rfl

@[expose] def pglFieldEquiv {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F) :
    ProjGenLinGroup ι K ≃* ProjGenLinGroup ι F where
  toFun := ProjGenLinGroup.map e.toRingHom
  invFun := ProjGenLinGroup.map e.symm.toRingHom
  left_inv x := by
    obtain ⟨A, rfl⟩ := ProjGenLinGroup.mk_surjective x
    change ProjGenLinGroup.mk (glFieldEquiv ι e.symm (glFieldEquiv ι e A)) = _
    congr 1
    apply GeneralLinearGroup.ext
    intro i j
    exact e.symm_apply_apply (A i j)
  right_inv x := by
    obtain ⟨A, rfl⟩ := ProjGenLinGroup.mk_surjective x
    change ProjGenLinGroup.mk (glFieldEquiv ι e (glFieldEquiv ι e.symm A)) = _
    congr 1
    apply GeneralLinearGroup.ext
    intro i j
    exact e.apply_symm_apply (A i j)
  map_mul' := map_mul _

theorem pglFieldEquiv_mk {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F) (A : GL ι K) :
    pglFieldEquiv ι e (ProjGenLinGroup.mk A) =
      ProjGenLinGroup.mk (GeneralLinearGroup.map e.toRingHom A) := rfl

abbrev pslFieldEquiv {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F) :
    ProjectiveSpecialLinearGroup ι K ≃* ProjectiveSpecialLinearGroup ι F :=
  CFSG.ClassicalModels.projectiveSpecialLinearFieldEquiv e ι

theorem pslFieldEquiv_mk {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F)
    (A : SpecialLinearGroup ι K) :
    pslFieldEquiv ι e (QuotientGroup.mk A) =
      QuotientGroup.mk (SpecialLinearGroup.map e.toRingHom A) := rfl

theorem toPGL_pslFieldEquiv {K : Type u} {F : Type v} [Field K] [Field F]
    (ι : Type*) [Fintype ι] [DecidableEq ι] (e : K ≃+* F)
    (x : ProjectiveSpecialLinearGroup ι K) :
    ProjectiveSpecialLinearGroup.toPGL (pslFieldEquiv ι e x) =
      pglFieldEquiv ι e (ProjectiveSpecialLinearGroup.toPGL x) := by
  obtain ⟨A, rfl⟩ := QuotientGroup.mk'_surjective
    (Subgroup.center (SpecialLinearGroup ι K)) x
  change ProjGenLinGroup.mk (SpecialLinearGroup.toGL (slFieldEquiv ι e A)) =
    ProjGenLinGroup.mk (glFieldEquiv ι e (SpecialLinearGroup.toGL A))
  rw [toGL_slFieldEquiv]

@[expose] def glFieldAut (ι : Type*) [Fintype ι] [DecidableEq ι]
    (K : Type u) [Field K] : (K ≃+* K) →* MulAut (GL ι K) where
  toFun := glFieldEquiv ι
  map_one' := by ext A i j; rfl
  map_mul' _ _ := by ext A i j; rfl

@[expose] def slFieldAut (ι : Type*) [Fintype ι] [DecidableEq ι]
    (K : Type u) [Field K] : (K ≃+* K) →* MulAut (SpecialLinearGroup ι K) where
  toFun := slFieldEquiv ι
  map_one' := by ext A i j; rfl
  map_mul' _ _ := by ext A i j; rfl

@[expose] def pglFieldAut (ι : Type*) [Fintype ι] [DecidableEq ι]
    (K : Type u) [Field K] : (K ≃+* K) →* MulAut (ProjGenLinGroup ι K) where
  toFun := pglFieldEquiv ι
  map_one' := by
    ext x
    obtain ⟨A, rfl⟩ := ProjGenLinGroup.mk_surjective x
    rfl
  map_mul' _ _ := by
    ext x
    obtain ⟨A, rfl⟩ := ProjGenLinGroup.mk_surjective x
    rfl

@[expose] def pslFieldAut (ι : Type*) [Fintype ι] [DecidableEq ι]
    (K : Type u) [Field K] :
    (K ≃+* K) →* MulAut (ProjectiveSpecialLinearGroup ι K) where
  toFun := pslFieldEquiv ι
  map_one' := by
    ext x
    obtain ⟨A, rfl⟩ := QuotientGroup.mk'_surjective
      (Subgroup.center (SpecialLinearGroup ι K)) x
    rfl
  map_mul' _ _ := by
    ext x
    obtain ⟨A, rfl⟩ := QuotientGroup.mk'_surjective
      (Subgroup.center (SpecialLinearGroup ι K)) x
    rfl

theorem pslFieldAut_mk (ι : Type*) [Fintype ι] [DecidableEq ι]
    (K : Type u) [Field K] (sigma : K ≃+* K) (A : SpecialLinearGroup ι K) :
    pslFieldAut ι K sigma (QuotientGroup.mk A) =
      QuotientGroup.mk (SpecialLinearGroup.map sigma.toRingHom A) := rfl

theorem toPGL_pslFieldAut (ι : Type*) [Fintype ι] [DecidableEq ι]
    (K : Type u) [Field K] (sigma : K ≃+* K)
    (x : ProjectiveSpecialLinearGroup ι K) :
    ProjectiveSpecialLinearGroup.toPGL (pslFieldAut ι K sigma x) =
      pglFieldAut ι K sigma (ProjectiveSpecialLinearGroup.toPGL x) :=
  toPGL_pslFieldEquiv ι sigma x

theorem pglFieldAut_two (K : Type u) [Field K] :
    pglFieldAut (Fin 2) K = CFSG.GorensteinWalter.pgl2FieldAut K := by
  ext sigma x
  obtain ⟨A, rfl⟩ := ProjGenLinGroup.mk_surjective x
  change QuotientGroup.mk' (Subgroup.center _) (GeneralLinearGroup.map sigma.toRingHom A) =
    CFSG.GorensteinWalter.pgl2RingEquiv sigma (QuotientGroup.mk' (Subgroup.center _) A)
  exact (CFSG.GorensteinWalter.pgl2RingEquiv_mk sigma A).symm

theorem pslFieldAut_two (K : Type u) [Field K] :
    pslFieldAut (Fin 2) K = CFSG.GorensteinWalter.psl2FieldAut K := by
  ext sigma x
  obtain ⟨A, rfl⟩ := QuotientGroup.mk'_surjective
    (Subgroup.center (SpecialLinearGroup (Fin 2) K)) x
  change QuotientGroup.mk' (Subgroup.center _) (SpecialLinearGroup.map sigma.toRingHom A) =
    CFSG.GorensteinWalter.psl2RingEquiv sigma (QuotientGroup.mk' (Subgroup.center _) A)
  exact (CFSG.GorensteinWalter.psl2RingEquiv_mk sigma A).symm

end

end CFSG.ComponentClassification.CatalogueBHigherLinearField
