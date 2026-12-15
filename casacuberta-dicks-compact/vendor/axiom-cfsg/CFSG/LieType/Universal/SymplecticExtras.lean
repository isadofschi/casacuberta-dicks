/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Universal/SymplecticExtras.lean`.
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
public import CFSG.LieType.Steinberg.Extras
public import CFSG.LieType.Universal.RootData
import CFSG.LieType.Universal.SymplecticExtras.Commutator
import CFSG.LieType.Universal.SymplecticExtras.Matrices
import CFSG.LieType.Universal.SymplecticExtras.RankOne
import CFSG.LieType.Universal.SymplecticExtras.Torus
import CFSG.LieType.Universal.SymplecticExtras.Unipotent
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

public section

namespace CFSG.LieType.Universal.Symplectic

open Matrix CFSG.LieType.RootSystem CFSG.LieType.Steinberg CFSG.Assembly.LowTwoRank
open scoped commutatorElement

variable (n : ℕ) (F : Type) [Field F]

@[expose] noncomputable def rootDatum : UniversalRootDatum (StatedSp n F) where
  rank := n
  cartan := cartanC n
  isFiniteType := isFiniteType_cartanC n
  divisible := ∅
  rootGroup := rootGroup n F

private theorem rootGroup_ne_bot {γ : Fin n → ℤ} (hγ : γ ∈ roots (isFiniteType_cartanC n) ∅) :
    rootGroup n F γ ≠ ⊥ := by
  obtain ⟨r, hr⟩ := SpExtras.exists_stdVec_of_mem_roots hγ
  intro hbot
  have hmem := SpExtras.elt_mem_rootGroup (F := F) hr 1
  rw [hbot, Subgroup.mem_bot, ← SpExtras.elt_zero r] at hmem
  exact one_ne_zero (SpExtras.elt_injective r hmem)

private theorem two_smul_not_mem {γ : Fin n → ℤ} (hγ : γ ∈ roots (isFiniteType_cartanC n) ∅) :
    2 • γ ∉ roots (isFiniteType_cartanC n) ∅ := by
  intro h2
  obtain ⟨r, hr⟩ := SpExtras.exists_stdVec_of_mem_roots hγ
  obtain ⟨r', hr'⟩ := SpExtras.exists_stdVec_of_mem_roots h2
  rw [SpExtras.toStd_nsmul', ← hr] at hr'
  have h1 := SpExtras.dot_stdVec r
  have h2' := SpExtras.dot_stdVec r'
  rw [hr', smul_dotProduct, dotProduct_smul, smul_smul, nsmul_eq_mul] at h2'
  push_cast at h2'
  omega

theorem steinbergExtras : SteinbergExtras (rootDatum n F) (weylRep n F) (torus n F) where
  ne_bot _ hγ := rootGroup_ne_bot n F hγ
  two_smul_le _ hγ h2 := absurd h2 (two_smul_not_mem n hγ)
  commutator_mem _ hγ _ hδ hind _ hx _ hy := SpExtras.commutator_mem hγ hδ hind hx hy
  prodInjective_pos L hL hmem hsort := by
    have hroots : ∀ γ ∈ L, γ ∈ roots (isFiniteType_cartanC n) ∅ := fun γ hγ => ((hmem γ).1 hγ).1
    refine SpExtras.prodInjective_of (n := n) (F := F) 1 L hL hroots (fun γ hγ => ?_) ?_
    · have h : 0 < ht (ι := Fin n) γ := ((hmem γ).1 hγ).2.1
      omega
    · refine hsort.imp fun {γ δ} h => ?_
      have h' : ht (ι := Fin n) γ ≤ ht (ι := Fin n) δ := h
      omega
  prodInjective_neg L hL hmem hsort := by
    have hroots : ∀ γ ∈ L, γ ∈ roots (isFiniteType_cartanC n) ∅ := fun γ hγ => ((hmem γ).1 hγ).1
    refine SpExtras.prodInjective_of (n := n) (F := F) (-1) L hL hroots (fun γ hγ => ?_) ?_
    · have h : ht (ι := Fin n) γ < 0 := ((hmem γ).1 hγ).2.1
      omega
    · refine hsort.imp fun {γ δ} h => ?_
      have h' : ht (ι := Fin n) δ ≤ ht (ι := Fin n) γ := h
      omega
  posPart_inf_negPart := SpExtras.posPart_inf_negPart
  rankOne_bruhat := SpExtras.rankOne_bruhat
  eq_one_of_mem_normalizer := SpExtras.eq_one_of_mem_normalizer
  torus_commute := SpExtras.torus_commute
  torus_iSupIndep := SpExtras.torus_iSupIndep
  torus_inf_posPart := SpExtras.torus_inf_posPart

end CFSG.LieType.Universal.Symplectic
