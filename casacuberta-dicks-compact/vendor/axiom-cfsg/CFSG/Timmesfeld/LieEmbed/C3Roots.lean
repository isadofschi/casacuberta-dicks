/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Timmesfeld/LieEmbed/C3Roots.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.ChevExtras
public import CFSG.LieType.Steinberg.Adjoint.Comm
public import CFSG.LieType.Steinberg.Adjoint.Datum
public import CFSG.LieType.Steinberg.Adjoint.ExtraPairs
public import CFSG.LieType.Steinberg.Adjoint.Family
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Classical.Symplectic
public import CFSG.LieType.Steinberg.Classical.Symplectic.Basic
public import CFSG.LieType.Steinberg.Classical.Symplectic.Commutator
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Universal.RootData
public import CFSG.LieType.Universal.SymplecticExtras.Commutator
public import CFSG.LieType.Universal.SymplecticExtras.Matrices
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
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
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
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.Timmesfeld.LieEmbed

open CFSG.Blueprint.Chevalley CFSG.LieType CFSG.LieType.RootSystem
open CFSG.LieType.Universal.Symplectic CFSG.LieType.Universal.Symplectic.SpExtras
open TauCeti.GLSymplecticFin Matrix

@[expose] def c3ToF4 : (Fin 3 → ℤ) →+ (Fin (Tag.rank .F4) → ℤ) where
  toFun v := (![0, v 2, v 1, v 0] : Fin 4 → ℤ)
  map_zero' := by
    funext i
    fin_cases i <;> rfl
  map_add' v w := by
    funext i
    fin_cases i <;> rfl

@[expose] def c3Node (k : Fin 3) : Fin (Tag.rank .F4) := (![3, 2, 1] : Fin 3 → Fin 4) k

theorem c3ToF4_apply (v : Fin 3 → ℤ) : c3ToF4 v = (![0, v 2, v 1, v 0] : Fin 4 → ℤ) := rfl

theorem c3ToF4_apply_zero (v : Fin 3 → ℤ) : c3ToF4 v ⟨0, by decide⟩ = 0 := rfl

theorem c3ToF4_apply_c3Node (v : Fin 3 → ℤ) (k : Fin 3) : c3ToF4 v (c3Node k) = v k := by
  fin_cases k <;> rfl

theorem c3ToF4_injective : Function.Injective c3ToF4 := fun v w h => funext fun k => by
  rw [← c3ToF4_apply_c3Node v k, ← c3ToF4_apply_c3Node w k, h]

theorem c3ToF4_single (k : Fin 3) : c3ToF4 (Pi.single k 1) = Pi.single (c3Node k) 1 := by
  fin_cases k <;> decide

theorem c3ToF4_reflection (k : Fin 3) (v : Fin 3 → ℤ) :
    c3ToF4 (reflection (cartanC 3) k v) = reflect .F4 (c3Node k) (c3ToF4 v) := by
  rw [← Chevalley.reflection_cartan]
  have key : c3ToF4.comp (reflection (cartanC 3) k).toAddMonoidHom =
      (reflection (Tag.cartan .F4) (c3Node k)).toAddMonoidHom.comp c3ToF4 := by
    refine AddMonoidHom.functions_ext _ _ _ fun j x => ?_
    rw [← mul_one x, ← smul_eq_mul, Pi.single_smul]
    simp only [AddMonoidHom.comp_apply, LinearMap.toAddMonoidHom_coe, map_zsmul]
    congr 1
    rw [reflection_apply, reflection_apply]
    fin_cases k <;> fin_cases j <;> decide
  exact DFunLike.congr_fun key v

theorem isRoot_c3ToF4 {v : Fin 3 → ℤ} (hv : v ∈ roots (isFiniteType_cartanC 3) ∅) :
    IsRoot .F4 (c3ToF4 v) := by
  rcases hv with ⟨w, j, rfl⟩ | ⟨w, j, hj, -⟩
  · obtain ⟨ω, rfl⟩ :=
      (coxeterMatrix (isFiniteType_cartanC 3)).toCoxeterSystem.wordProd_surjective w
    induction ω with
    | nil =>
      simpa [c3ToF4_single] using IsRoot.basis (τ := .F4) (c3Node j)
    | cons k ω ih =>
      rw [CoxeterSystem.wordProd_cons, weylAction_mul_apply, weylAction_simple,
        c3ToF4_reflection]
      exact IsRoot.reflect _ ih
  · exact absurd hj (Set.notMem_empty j)

@[expose] def c3Roots : List (Fin 3 → ℤ) :=
  [![1, 0, 0], ![0, 1, 0], ![0, 0, 1], ![1, 1, 0], ![0, 1, 1], ![1, 1, 1], ![0, 2, 1],
    ![1, 2, 1], ![2, 2, 1], ![-1, 0, 0], ![0, -1, 0], ![0, 0, -1], ![-1, -1, 0], ![0, -1, -1],
    ![-1, -1, -1], ![0, -2, -1], ![-1, -2, -1], ![-2, -2, -1]]

@[expose] def rsi3 : List (RootSubgroupIndex 3) :=
  [.positiveLong 0, .positiveLong 1, .positiveLong 2, .negativeLong 0, .negativeLong 1,
    .negativeLong 2, .difference 0 1 (by decide), .difference 0 2 (by decide),
    .difference 1 0 (by decide), .difference 1 2 (by decide), .difference 2 0 (by decide),
    .difference 2 1 (by decide), .positiveSum 0 1 (by decide), .positiveSum 0 2 (by decide),
    .positiveSum 1 2 (by decide), .negativeSum 0 1 (by decide), .negativeSum 0 2 (by decide),
    .negativeSum 1 2 (by decide)]

theorem mem_rsi3 (r : RootSubgroupIndex 3) : r ∈ rsi3 := by
  cases r with
  | positiveLong i => fin_cases i <;> simp [rsi3]
  | negativeLong i => fin_cases i <;> simp [rsi3]
  | difference i j h =>
    fin_cases i <;> fin_cases j <;> first | exact absurd h (by decide) | simp [rsi3]
  | positiveSum i j h =>
    fin_cases i <;> fin_cases j <;> first | exact absurd h (by decide) | simp [rsi3]
  | negativeSum i j h =>
    fin_cases i <;> fin_cases j <;> first | exact absurd h (by decide) | simp [rsi3]

theorem c3Roots_check : ∀ v ∈ c3Roots, ∃ r ∈ rsi3, stdVec r = toStd 3 v := by
  decide

theorem f4Roots_check : ∀ u ∈ rootFinset .F4, u ⟨0, by decide⟩ = 0 →
    ∃ v ∈ c3Roots, c3ToF4 v = u := by
  decide

theorem mem_roots_of_mem_c3Roots {v : Fin 3 → ℤ} (hv : v ∈ c3Roots) :
    v ∈ roots (isFiniteType_cartanC 3) ∅ := by
  obtain ⟨r, -, hr⟩ := c3Roots_check v hv
  exact mem_roots_of_stdVec hr

theorem mem_c3Roots_of_isRoot {v : Fin 3 → ℤ} (hv : IsRoot .F4 (c3ToF4 v)) : v ∈ c3Roots := by
  obtain ⟨w, hw, he⟩ := f4Roots_check _ (mem_rootFinset.2 hv) (c3ToF4_apply_zero v)
  rwa [← c3ToF4_injective he]

theorem isRoot_c3ToF4_iff {v : Fin 3 → ℤ} :
    IsRoot .F4 (c3ToF4 v) ↔ v ∈ roots (isFiniteType_cartanC 3) ∅ :=
  ⟨fun h => mem_roots_of_mem_c3Roots (mem_c3Roots_of_isRoot h), isRoot_c3ToF4⟩

theorem mem_roots_iff_mem_c3Roots {v : Fin 3 → ℤ} :
    v ∈ roots (isFiniteType_cartanC 3) ∅ ↔ v ∈ c3Roots :=
  ⟨fun h => mem_c3Roots_of_isRoot (isRoot_c3ToF4 h), mem_roots_of_mem_c3Roots⟩

theorem c3Roots_sub_check : ∀ α ∈ c3Roots, ∀ β ∈ c3Roots, α + β ∈ c3Roots →
    (β - α ∈ c3Roots ↔ toStd 3 (α + β) ⬝ᵥ toStd 3 (α + β) = 4) := by
  decide

theorem sub_mem_roots_iff {α β : Fin 3 → ℤ} (hα : α ∈ roots (isFiniteType_cartanC 3) ∅)
    (hβ : β ∈ roots (isFiniteType_cartanC 3) ∅)
    (hr : α + β ∈ roots (isFiniteType_cartanC 3) ∅) :
    β - α ∈ roots (isFiniteType_cartanC 3) ∅ ↔ toStd 3 (α + β) ⬝ᵥ toStd 3 (α + β) = 4 := by
  rw [mem_roots_iff_mem_c3Roots] at hα hβ hr ⊢
  exact c3Roots_sub_check α hα β hβ hr

theorem eq_one_of_nsmul_mem_roots {α : Fin 3 → ℤ} {k : ℕ}
    (h : k • α ∈ roots (isFiniteType_cartanC 3) ∅) : k = 1 := by
  rw [← isRoot_c3ToF4_iff, map_nsmul] at h
  exact Steinberg.Adjoint.eq_one_of_isRoot_nsmul h

open Steinberg.Sp in
theorem long_check : ∀ r ∈ rsi3, ∀ s ∈ rsi3, ∀ t ∈ rsi3, stdVec t = stdVec r + stdVec s →
    stdVec t ⬝ᵥ stdVec t = 4 → ((Ez r * Ez s - Ez s * Ez r) (pos1 t).1 (pos1 t).2).natAbs = 2 := by
  decide

open Steinberg.Sp in
theorem natAbs_commC_one_one_long {α β : Fin 3 → ℤ}
    (hα : α ∈ roots (isFiniteType_cartanC 3) ∅) (hβ : β ∈ roots (isFiniteType_cartanC 3) ∅)
    (hαβ : α + β ≠ 0) (hr : α + β ∈ roots (isFiniteType_cartanC 3) ∅)
    (h4 : toStd 3 (α + β) ⬝ᵥ toStd 3 (α + β) = 4) : (commC α β (1, 1)).natAbs = 2 := by
  obtain ⟨r, hr'⟩ := exists_stdVec_of_mem_roots hα
  obtain ⟨s, hs⟩ := exists_stdVec_of_mem_roots hβ
  obtain ⟨t, ht⟩ := exists_stdVec_of_mem_roots hr
  rw [commC_one_one hαβ, Exz_eq hr', Exz_eq hs, entryAt_eq _ ht]
  refine long_check r (mem_rsi3 r) s (mem_rsi3 s) t (mem_rsi3 t) ?_ (by rw [ht]; exact h4)
  rw [ht, toStd_add', hr', hs]

open Steinberg.Sp in
theorem natAbs_commC_two_one {n : ℕ} {α β : Fin n → ℤ}
    (hα : α ∈ roots (isFiniteType_cartanC n) ∅) (hβ : β ∈ roots (isFiniteType_cartanC n) ∅)
    (hαβ : α + β ≠ 0) (hr : 2 • α + β ∈ roots (isFiniteType_cartanC n) ∅) :
    (commC α β (2, 1)).natAbs = 1 := by
  obtain ⟨r, hr'⟩ := exists_stdVec_of_mem_roots hα
  obtain ⟨s, hs⟩ := exists_stdVec_of_mem_roots hβ
  obtain ⟨t, ht⟩ := exists_stdVec_of_mem_roots hr
  rw [commC_two_one hαβ, Exz_eq hr', Exz_eq hs, entryAt_eq _ ht, Matrix.neg_apply,
    Int.natAbs_neg]
  refine coeff21_spec (r := r) (s := s) (ht.trans (by rw [toStd_add', toStd_nsmul', hr', hs])) ?_
  rw [hr', hs]
  exact toStd_add_ne_zero hαβ

section CharTwo

variable {K : Type*} [Field K] [CharP K 2]

theorem intCast_eq_one_of_natAbs {z : ℤ} (h : z.natAbs = 1) : (z : K) = 1 := by
  rcases Int.natAbs_eq_iff.1 h with h | h <;> rw [h]
  · simp
  · simp [CharTwo.neg_eq]

theorem intCast_eq_zero_of_natAbs {z : ℤ} (h : z.natAbs = 2) : (z : K) = 0 := by
  rcases Int.natAbs_eq_iff.1 h with h | h <;> rw [h]
  · simpa using CharTwo.two_eq_zero
  · simpa using CharTwo.two_eq_zero

open Steinberg.Adjoint CFSG.LieType.Chevalley in
theorem cast_commC_eq {α β : Fin 3 → ℤ} (hα : α ∈ roots (isFiniteType_cartanC 3) ∅)
    (hβ : β ∈ roots (isFiniteType_cartanC 3) ∅) (hne : α ≠ β) (hαβ : α + β ≠ 0)
    {p : ℕ × ℕ} (hp : p ∈ pairs₀) (hr : p.1 • α + p.2 • β ∈ roots (isFiniteType_cartanC 3) ∅) :
    (Steinberg.Sp.commC α β p : K) =
      (Steinberg.Adjoint.commC (rootOperatorFamily .F4) f4Data_valid (c3ToF4 α) (c3ToF4 β) p :
        K) := by
  have hα' := isRoot_c3ToF4 hα
  have hβ' := isRoot_c3ToF4 hβ
  have hsum : c3ToF4 α + c3ToF4 β ≠ 0 := by
    rw [← map_add, ← map_zero c3ToF4]
    exact fun h => hαβ (c3ToF4_injective h)
  have hne' : c3ToF4 α ≠ c3ToF4 β := fun h => hne (c3ToF4_injective h)
  have hne'' : c3ToF4 α ≠ -c3ToF4 β := fun h => hsum (by rw [h, neg_add_cancel])
  simp only [pairs₀, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl
  · simp only [one_smul] at hr
    rw [commC_11 hα' hβ' hsum, RootOperatorFamily'.coeff11]
    have hr' : IsRoot .F4 (c3ToF4 α + c3ToF4 β) := by
      rw [← map_add]
      exact isRoot_c3ToF4 hr
    have hn := RootOperatorFamily'.bracketCoeff_natAbs (rootOperatorFamily .F4) f4Data_valid
      (β := ⟨c3ToF4 α, hα'⟩) (γ := ⟨c3ToF4 β, hβ'⟩)
      (fun h => hsum (by change c3ToF4 β = -c3ToF4 α at h; rw [h, add_neg_cancel])) hr'
    by_cases hd : β - α ∈ roots (isFiniteType_cartanC 3) ∅
    · have h4 := (sub_mem_roots_iff hα hβ hr).1 hd
      have hd' : IsRoot .F4 (c3ToF4 β - c3ToF4 α) := by
        rw [← map_sub]
        exact isRoot_c3ToF4 hd
      rw [intCast_eq_zero_of_natAbs (natAbs_commC_one_one_long hα hβ hαβ hr h4),
        intCast_eq_zero_of_natAbs (hn.trans (stringNorm_of_isRoot hd'))]
    · have h2 : toStd 3 (α + β) ⬝ᵥ toStd 3 (α + β) = 2 := by
        obtain ⟨t, ht⟩ := exists_stdVec_of_mem_roots hr
        rcases dot_stdVec t with h | h
        · rwa [ht] at h
        · exact absurd ((sub_mem_roots_iff hα hβ hr).2 (by rwa [ht] at h)) hd
      have hd' : ¬IsRoot .F4 (c3ToF4 β - c3ToF4 α) := by
        rw [← map_sub, isRoot_c3ToF4_iff]
        exact hd
      rw [intCast_eq_one_of_natAbs (Steinberg.Sp.natAbs_commC_one_one hα hβ hαβ hr h2),
        intCast_eq_one_of_natAbs (hn.trans (stringNorm_of_not_isRoot hd'))]
  · have hr' : IsRoot .F4 (c3ToF4 α + 2 • c3ToF4 β) := by
      rw [← map_nsmul, ← map_add]
      simpa only [one_smul] using isRoot_c3ToF4 hr
    rw [commC_12 hα' hβ' hsum, intCast_eq_one_of_natAbs
      (natAbs_coeff12 (rootOperatorFamily .F4) f4Data_valid noG2_F4 (α := ⟨_, hα'⟩)
        (β := ⟨_, hβ'⟩) hne' hne'' hr'),
      intCast_eq_one_of_natAbs (Steinberg.Sp.natAbs_commC_one_two hα hβ hαβ
        (by simpa only [one_smul] using hr))]
  · have hr' : IsRoot .F4 (2 • c3ToF4 α + c3ToF4 β) := by
      rw [← map_nsmul, ← map_add]
      simpa only [one_smul] using isRoot_c3ToF4 hr
    rw [commC_21 hα' hβ' hsum, intCast_eq_one_of_natAbs
      (natAbs_coeff21 (rootOperatorFamily .F4) f4Data_valid noG2_F4 (α := ⟨_, hα'⟩)
        (β := ⟨_, hβ'⟩) hne' hne'' hr'),
      intCast_eq_one_of_natAbs (natAbs_commC_two_one hα hβ hαβ
        (by simpa only [one_smul] using hr))]

end CharTwo

end CFSG.Timmesfeld.LieEmbed
