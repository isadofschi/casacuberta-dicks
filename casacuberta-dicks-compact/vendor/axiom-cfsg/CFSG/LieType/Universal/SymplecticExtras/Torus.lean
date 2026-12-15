/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Universal/SymplecticExtras/Torus.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Universal.RootData
public import CFSG.LieType.Universal.SymplecticExtras.Matrices
public import CFSG.LieType.Universal.SymplecticExtras.Unipotent
public import CFSG.LieType.Universal.SymplecticRoots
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
import all CFSG.LieType.Universal.SymplecticRoots

public section

namespace CFSG.LieType.Universal.Symplectic.SpExtras

open CFSG.LieType.RootSystem CFSG.LieType.Steinberg CFSG.Assembly.LowTwoRank
  TauCeti.GLSymplecticFin

variable {n : ℕ} {F : Type} [Field F]

noncomputable def corootHom (k : Fin n) : Fˣ →* (Fin n → Fˣ) where
  toFun c := corootVec n F k c
  map_one' := by
    funext a
    simp [corootVec]
  map_mul' c d := by
    funext a
    simp only [corootVec, Pi.mul_apply]
    split_ifs <;> simp [mul_comm]

theorem mem_torus_iff {k : Fin n} {x : StatedSp n F} :
    x ∈ torus n F k ↔ ∃ c : Fˣ, x = equivStatedSp n F (diagonal (corootVec n F k c)) := by
  constructor
  · rintro ⟨y, hy, rfl⟩
    have hle : Subgroup.closure (Set.range fun c : Fˣ => diagonal (R := F) (corootVec n F k c)) ≤
        (diagonal.comp (corootHom (F := F) k)).range :=
      Subgroup.closure_le _ |>.mpr fun z ⟨c, hc⟩ => ⟨c, hc⟩
    obtain ⟨c, rfl⟩ := hle hy
    exact ⟨c, rfl⟩
  · rintro ⟨c, rfl⟩
    exact diagonal_mem_torus n F k c

theorem exists_diagonal_of_mem_iSup_torus {x : StatedSp n F} (hx : x ∈ ⨆ i, torus n F i) :
    ∃ t : Fin n → Fˣ, x = equivStatedSp n F (diagonal t) := by
  refine Subgroup.iSup_induction _ hx (C := fun x => ∃ t : Fin n → Fˣ,
    x = equivStatedSp n F (diagonal t)) (fun k y hy => ?_) ⟨1, by rw [map_one, map_one]⟩ ?_
  · obtain ⟨c, rfl⟩ := mem_torus_iff.1 hy
    exact ⟨_, rfl⟩
  · rintro y z ⟨t, rfl⟩ ⟨t', rfl⟩
    exact ⟨t * t', by rw [map_mul, map_mul]⟩

theorem torus_commute (i j : Fin n) (h : StatedSp n F) (hh : h ∈ torus n F i)
    (h' : StatedSp n F) (hh' : h' ∈ torus n F j) : Commute h h' := by
  obtain ⟨c, rfl⟩ := mem_torus_iff.1 hh
  obtain ⟨d, rfl⟩ := mem_torus_iff.1 hh'
  rw [Commute, SemiconjBy, ← map_mul, ← map_mul, ← map_mul, ← map_mul, mul_comm]

noncomputable def prefixProd (k : Fin n) : (Fin n → Fˣ) →* Fˣ where
  toFun t := ∏ a ∈ Finset.univ.filter (fun a : Fin n => a.val ≤ k.val), t a
  map_one' := by simp
  map_mul' t t' := by simp [Finset.prod_mul_distrib]

theorem corootVec_eq_mul (j : Fin n) (c : Fˣ) :
    corootVec n F j c = Pi.mulSingle j c *
      (if h : j.val + 1 < n then Pi.mulSingle ⟨j.val + 1, h⟩ c⁻¹ else 1) := by
  funext a
  simp only [corootVec, Pi.mul_apply, Pi.mulSingle_apply]
  by_cases h : j.val + 1 < n
  · rw [dite_eq_left h]
    simp only [Pi.mulSingle_apply, Fin.ext_iff]
    split_ifs <;> first | (simp; done) | (exfalso; omega)
  · rw [dite_eq_right h]
    simp only [Pi.one_apply, mul_one, Fin.ext_iff]
    split_ifs <;> first | (simp; done) | (exfalso; omega)

theorem prefixProd_corootVec (j k : Fin n) (c : Fˣ) :
    prefixProd k (corootVec n F j c) = if j = k then c else 1 := by
  rw [corootVec_eq_mul, map_mul]
  have hsingle : ∀ (i : Fin n) (d : Fˣ), prefixProd k (Pi.mulSingle i d) =
      if i.val ≤ k.val then d else 1 := by
    intro i d
    change ∏ a ∈ Finset.univ.filter (fun a : Fin n => a.val ≤ k.val), Pi.mulSingle i d a = _
    rw [Finset.prod_pi_mulSingle']
    simp
  rw [hsingle]
  by_cases h : j.val + 1 < n
  · rw [dite_eq_left h, hsingle]
    simp only
    rcases lt_trichotomy j.val k.val with hjk | hjk | hjk
    · rw [ite_eq_left hjk.le, ite_eq_left (by omega), ite_eq_right (Fin.ne_of_val_ne hjk.ne),
        mul_inv_cancel]
    · rw [ite_eq_left hjk.le, ite_eq_right (by omega), ite_eq_left (Fin.ext hjk), mul_one]
    · rw [ite_eq_right (by omega), ite_eq_right (by omega),
        ite_eq_right (Fin.ne_of_val_ne hjk.ne'), mul_one]
  · rw [dite_eq_right h, map_one, mul_one]
    have hk := k.2
    rcases eq_or_ne j k with rfl | hjk
    · rw [ite_eq_left le_rfl, ite_eq_left rfl]
    · have : k.val < j.val := by
        have := Fin.val_ne_of_ne hjk
        omega
      rw [ite_eq_right (by omega), ite_eq_right hjk]

theorem torus_iSupIndep : iSupIndep (torus n F) := by
  intro k
  rw [Subgroup.disjoint_def]
  intro x hxk hx
  obtain ⟨c, rfl⟩ := mem_torus_iff.1 hxk
  have hP : ∃ t : Fin n → Fˣ, equivStatedSp n F (diagonal (corootVec n F k c)) =
      equivStatedSp n F (diagonal t) ∧ prefixProd k t = 1 := by
    rw [iSup_subtype'] at hx
    refine Subgroup.iSup_induction _ hx (C := fun x => ∃ t : Fin n → Fˣ,
      x = equivStatedSp n F (diagonal t) ∧ prefixProd k t = 1) (fun j y hy => ?_)
      ⟨1, by rw [map_one, map_one], map_one _⟩ ?_
    · obtain ⟨d, rfl⟩ := mem_torus_iff.1 hy
      exact ⟨_, rfl, by rw [prefixProd_corootVec, ite_eq_right j.2]⟩
    · rintro y z ⟨t, rfl, ht⟩ ⟨t', rfl, ht'⟩
      exact ⟨t * t', by rw [map_mul, map_mul], by rw [map_mul, ht, ht', mul_one]⟩
  obtain ⟨t, ht, ht1⟩ := hP
  have := diagonal_injective ((equivStatedSp n F).injective ht)
  rw [← this, prefixProd_corootVec, ite_eq_left rfl] at ht1
  subst ht1
  change equivStatedSp n F (diagonal (corootHom k 1)) = 1
  rw [map_one, map_one, map_one]

theorem torus_inf_posPart :
    (⨆ i, torus n F i) ⊓
      (⨆ γ ∈ {γ | γ ∈ roots (isFiniteType_cartanC n) ∅ ∧ 0 < ht γ}, rootGroup n F γ) = ⊥ := by
  rw [eq_bot_iff]
  rintro x ⟨hxt, hxp⟩
  rw [Subgroup.mem_bot]
  obtain ⟨t, rfl⟩ := exists_diagonal_of_mem_iSup_torus hxt
  have hpos := idBelow_of_mem_iSup 1
    {x | x ∈ roots (isFiniteType_cartanC n) ∅ ∧ 0 < ht x}
    (fun γ hγ => ⟨hγ.1, by have := hγ.2; omega⟩) hxp
  apply mat_injective
  rw [map_one, mat_equiv_diagonal]
  ext a b
  by_cases hab : a = b
  · subst hab
    have := hpos a a (by simp)
    rwa [mat_equiv_diagonal] at this
  · rw [Matrix.diagonal_apply_ne _ hab, Matrix.one_apply_ne hab]

end CFSG.LieType.Universal.Symplectic.SpExtras
