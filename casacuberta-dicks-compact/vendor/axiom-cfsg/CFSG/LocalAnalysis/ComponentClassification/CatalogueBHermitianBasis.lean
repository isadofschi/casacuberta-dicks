/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBHermitianBasis.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHermitianBasic
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.ComponentClassification.CatalogueBHermitian

noncomputable section

universe u v

variable {K : Type u} [Field K] {V : Type v} [AddCommGroup V] [Module K V]
  {sigma : K ≃+* K} (h : V →ₛₗ[sigma.toRingHom] V →ₗ[K] K)

theorem complement_finrank [FiniteDimensional K V] {e : V} (he : h e e = 1) :
    Module.finrank K (LinearMap.ker (h e)) + 1 = Module.finrank K V := by
  have hsurj : Function.Surjective (h e) := by
    intro c
    refine ⟨c • e, ?_⟩
    rw [map_smul, smul_eq_mul, he, mul_one]
  have hd := LinearMap.finrank_range_add_finrank_ker (h e)
  rw [LinearMap.range_eq_top.mpr hsurj, finrank_top,
    Module.finrank_self] at hd
  omega

theorem exists_orthonormal_basis [Finite K] [FiniteDimensional K V]
    (hsym : h.IsSymm) (hnd : h.Nondegenerate)
    (hsigma : sigma ^ 2 = 1) (hne : sigma ≠ 1) :
    ∃ b : Module.Basis (Fin (Module.finrank K V)) K V,
      ∀ i j, h (b i) (b j) = if i = j then 1 else 0 := by
  classical
  suffices ∀ d, Module.finrank K V = d →
      ∃ b : Module.Basis (Fin d) K V,
        ∀ i j, h (b i) (b j) = if i = j then 1 else 0 by
    exact this _ rfl
  intro d hd
  induction d generalizing V with
  | zero =>
      refine ⟨basisOfFinrankZero hd, ?_⟩
      intro i
      exact Fin.elim0 i
  | succ d ih =>
      let : Nontrivial V := Module.finrank_pos_iff.mp (by omega : 0 < Module.finrank K V)
      obtain ⟨e, he⟩ := exists_unit_vector h hsym hnd hsigma hne
      let W := LinearMap.ker (h e)
      let hW := h.domRestrict₁₂ W W
      have hdim : Module.finrank K W = d := by
        have hc := complement_finrank h he
        change Module.finrank K W + 1 = Module.finrank K V at hc
        omega
      obtain ⟨bW, hbW⟩ := ih hW (complement_isSymm h hsym e)
        (complement_nondegenerate h hsym hnd he) hdim
      change ∀ i j, h (bW i : V) (bW j : V) = if i = j then 1 else 0 at hbW
      have hli : ∀ (c : K), ∀ x ∈ W, c • e + x = 0 → c = 0 :=
        coefficient_zero h he
      have hsp : ∀ x : V, ∃ c : K, x + c • e ∈ W := by
        intro x
        refine ⟨-h e x, ?_⟩
        simpa only [orthogonalProjection_apply, neg_smul, sub_eq_add_neg] using
          orthogonalProjection_mem_ker h he x
      let b := Module.Basis.mkFinCons e bW hli hsp
      refine ⟨b, ?_⟩
      have hb : (b : Fin (d + 1) → V) = Fin.cons e (fun i => (bW i : V)) :=
        Module.Basis.coe_mkFinCons e bW hli hsp
      intro i j
      rw [hb]
      refine Fin.cases ?_ (fun i => ?_) i <;>
        refine Fin.cases ?_ (fun j => ?_) j
      · simpa using he
      · simp [eq_comm]
      · have hx : h (bW i : V) e = 0 := hsym.isRefl e (bW i) (bW i).property
        simpa using hx
      · simpa only [Fin.cons_succ, Fin.succ_inj] using hbW i j

end

end CFSG.ComponentClassification.CatalogueBHermitian
