/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Universal/Unitary/Extras.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.UnitaryForm
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Extras
public import CFSG.LieType.Universal.RootData
public import CFSG.LieType.Universal.SymplecticRoots
public import CFSG.LieType.Universal.Unitary.Basic
import CFSG.LieType.Universal.Unitary.Extras.Basic
import CFSG.LieType.Universal.Unitary.Extras.Commutator
import CFSG.LieType.Universal.Unitary.Extras.RankOne
import CFSG.LieType.Universal.Unitary.Extras.RankOneLast
import CFSG.LieType.Universal.Unitary.Extras.Torus
import CFSG.LieType.Universal.Unitary.Extras.Unipotent
public import CFSG.LieType.Universal.Unitary.Roots
public import CFSG.LieType.Universal.Unitary.Roots.Levels
public import CFSG.LieType.Universal.Unitary.Roots.Monomial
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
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
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
import all CFSG.LieType.Universal.Unitary.Roots

public section

namespace CFSG.LieType.Universal.Unitary

open Matrix CFSG.LieType.RootSystem CFSG.LieType.Steinberg CFSG.LieType.BorelTits SUExtras

variable {F : Type} [Field F] [Finite F] {p f : ℕ} [Fact p.Prime] [CharP F p]

@[expose] noncomputable def rootDatum (hF : Nat.card F = (p ^ f) ^ 2) (n : ℕ) :
    UniversalRootDatum (SU (unitaryInvolution F p f) n) where
  rank := n / 2
  cartan := cartan n
  isFiniteType := isFiniteType_cartan n
  divisible := divisible n
  rootGroup := rootGroup (unitaryInvolution F p f) (unitaryInvolution_involutive hF) n

section General

variable {K : Type*} [Field K] {σ : K ≃+* K} (hσ : ∀ c, σ (σ c) = c) {n : ℕ}

private theorem exists_pos_of_mem_roots {γ : Fin (n / 2) → ℤ}
    (hγ : γ ∈ roots (isFiniteType_cartan n) (divisible n)) :
    ∃ a b : Fin n, a ≠ b ∧ toStd n γ = weight n a - weight n b := by
  rw [roots_eq] at hγ
  rcases hγ with ⟨i, j, hij, -, -, -, h⟩ | ⟨i, hi, h⟩ | ⟨he, i, hi, h⟩
  · exact ⟨i, j, hij, h⟩
  · exact ⟨i, Fin.rev i, hi, by rw [h, weight_rev', sub_neg_eq_add, two_nsmul]⟩
  · refine ⟨i, midIdx n he, fun h' => ?_, by rw [h, weight_eq_zero_of_rev_eq (rev_midIdx he),
      sub_zero]⟩
    rw [h'] at hi
    exact hi (rev_midIdx he).symm

private theorem weight_ne_two_smul_weight {c i : Fin n} (hi : i ≠ Fin.rev i) :
    weight n c ≠ 2 • weight n i := by
  intro h
  obtain ⟨ci, hci⟩ := exists_weight_ne_zero hi
  have h1 := congrFun h ci
  simp only [Pi.smul_apply, nsmul_eq_mul, Nat.cast_ofNat, weight_apply'] at h1
  have := ci.isLt
  split_ifs at h1 <;> omega

private theorem rootGroup_ne_bot {ζ : traceZero σ} (hζ : (ζ : K) ≠ 0) {γ : Fin (n / 2) → ℤ}
    (hγ : γ ∈ roots (isFiniteType_cartan n) (divisible n)) : rootGroup σ hσ n γ ≠ ⊥ := by
  have key : ∀ (x : SU σ n) (a b : Fin n), x ∈ rootGroup σ hσ n γ → a ≠ b →
      mat σ n x a b ≠ 0 → rootGroup σ hσ n γ ≠ ⊥ := by
    intro x a b hx hab hne hbot
    rw [hbot, Subgroup.mem_bot] at hx
    rw [hx, map_one, one_apply_ne hab] at hne
    exact hne rfl
  have hγ' := hγ
  rw [roots_eq] at hγ'
  rcases hγ' with ⟨i, j, hij, hi, hj, hji, h⟩ | ⟨i, hi, h⟩ | ⟨he, i, hi, h⟩
  · refine key _ i j (rootHom_mem hσ hij hi hj hji h.symm (Multiplicative.ofAdd 1)) hij ?_
    rw [mat_apply (rootHom _ _ _ _ _ _), coe_rootHom, toAdd_ofAdd, rootMatrix_apply_pq hij hji]
    exact one_ne_zero
  · refine key _ i (Fin.rev i) (longRootHom_mem hσ hi h.symm (Multiplicative.ofAdd ζ)) hi ?_
    rw [mat_apply (longRootHom _ _ _), coe_longRootHom, toAdd_ofAdd, longRootMatrix_apply hi]
    exact hζ
  · have hik : i ≠ midIdx n he := fun h' => hi (by rw [h', rev_midIdx he])
    refine key _ i (Fin.rev i) (heisenberg_le hσ hi hik (rev_midIdx he) h.symm
      (longRootHom_mem_heisenberg hσ hi hik (rev_midIdx he) (Multiplicative.ofAdd ζ))) hi ?_
    rw [mat_apply (longRootHom _ _ _), coe_longRootHom, toAdd_ofAdd, longRootMatrix_apply hi]
    exact hζ

private theorem rootGroup_two_smul_le' {γ : Fin (n / 2) → ℤ}
    (hγ : γ ∈ roots (isFiniteType_cartan n) (divisible n))
    (h2 : 2 • γ ∈ roots (isFiniteType_cartan n) (divisible n)) :
    rootGroup σ hσ n (2 • γ) ≤ rootGroup σ hσ n γ := by
  obtain ⟨c, d, -, hcd⟩ := exists_pos_of_mem_roots h2
  rw [toStd_nsmul_two] at hcd
  have hne := toStd_ne_zero_of_mem_roots hγ
  obtain ⟨-, hwc⟩ := eq_rev_of_weight_sub_eq_two_smul hcd.symm hne
  have hc : c ≠ Fin.rev c := by
    intro h
    exact hne (by rw [← hwc, weight_eq_zero_of_rev_eq h.symm])
  have hodd : ¬Even n := by
    intro he
    have hγ' := hγ
    rw [roots_eq] at hγ'
    rcases hγ' with ⟨i, j, hij, hi, hj, hji, h⟩ | ⟨i, hi, h⟩ | ⟨he', -⟩
    · exact weight_ne_weight_sub hij hi hj hji (hwc.trans h)
    · exact weight_ne_two_smul_weight hi (hwc.trans h)
    · exact he' he
  have := rootGroup_two_smul_le hσ hodd hc hwc.symm
  rwa [two_zsmul, ← two_nsmul] at this

end General

theorem steinbergExtras (hF : Nat.card F = (p ^ f) ^ 2) (n : ℕ) (_hn : 2 ≤ n)
    (ζ : traceZero (unitaryInvolution F p f)) (hζ : (ζ : F) ≠ 0) :
    SteinbergExtras (rootDatum hF n) (levelWeyl (unitaryInvolution_involutive hF) ζ)
      (levelTorus (unitaryInvolution F p f)) := by
  have hσ := unitaryInvolution_involutive hF
  have htr : ∀ x, unitaryInvolution F p f x = x → ∃ c, c + unitaryInvolution F p f c = x :=
    fun _ hx => exists_add_unitaryInvolution_eq hF hx
  have hnorm : ∀ x, unitaryInvolution F p f x = x → ∃ a, unitaryInvolution F p f a * a = x :=
    fun _ hx => exists_norm_eq hF hx
  exact
  { ne_bot := fun _ hγ => rootGroup_ne_bot hσ hζ hγ
    two_smul_le := fun _ hγ h2 => rootGroup_two_smul_le' hσ hγ h2
    commutator_mem := fun _ _ _ _ hind _ hx _ hy => commutator_mem hσ htr hind hx hy
    prodInjective_pos := fun L hL hmem hsort => prodInjective_of hσ 1 one_ne_zero L hL
      (fun γ hγ => ((hmem γ).1 hγ).1) (fun γ hγ => ((hmem γ).1 hγ).2.2)
      (fun γ hγ => by
        have h : 0 < ht (ι := Fin (n / 2)) γ := ((hmem γ).1 hγ).2.1
        omega)
      (hsort.imp fun {γ δ} h => by
        have h' : ht (ι := Fin (n / 2)) γ ≤ ht (ι := Fin (n / 2)) δ := h
        omega)
    prodInjective_neg := fun L hL hmem hsort => prodInjective_of hσ (-1) (by norm_num) L hL
      (fun γ hγ => ((hmem γ).1 hγ).1) (fun γ hγ => ((hmem γ).1 hγ).2.2)
      (fun γ hγ => by
        have h : ht (ι := Fin (n / 2)) γ < 0 := ((hmem γ).1 hγ).2.1
        omega)
      (hsort.imp fun {γ δ} h => by
        have h' : ht (ι := Fin (n / 2)) δ ≤ ht (ι := Fin (n / 2)) γ := h
        omega)
    posPart_inf_negPart := posPart_inf_negPart hσ
    rankOne_bruhat := fun k g hg => by
      by_cases hk : k.val + 1 < n / 2
      · exact rankOne_bruhat_short hk hζ hnorm g hg
      · by_cases he : Even n
        · exact rankOne_bruhat_last_even hk he hζ hnorm g hg
        · exact rankOne_bruhat_last_odd hk he hζ hnorm g hg
    eq_one_of_mem_normalizer := fun k u hu hn' => by
      by_cases hk : k.val + 1 < n / 2
      · exact eq_one_of_mem_normalizer_short hk u hu hn'
      · by_cases he : Even n
        · exact eq_one_of_mem_normalizer_last_even hk he hζ u hu hn'
        · exact eq_one_of_mem_normalizer_last_odd hk he hζ u hu hn'
    torus_commute := torus_commute
    torus_iSupIndep := torus_iSupIndep
    torus_inf_posPart := torus_inf_posPart hσ }

end CFSG.LieType.Universal.Unitary
