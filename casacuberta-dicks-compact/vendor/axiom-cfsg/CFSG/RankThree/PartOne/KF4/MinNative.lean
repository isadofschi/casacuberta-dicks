/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartOne/KF4/MinNative.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjoint
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatDefs
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Mirror
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.PartOne.KE.E7A2NativeModule
public import CFSG.RankThree.PartOne.KF4.Strings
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

namespace CFSG.RankThree.PartOne.KF4

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley Matrix
open scoped Pointwise

structure MinNativeData (τ : Tag) (n : ℕ) (J : Set (Fin τ.rank))
    (w : Fin n → Fin τ.rank → ℤ) : Prop where
  isRoot : ∀ k, IsRoot τ (w k)
  injective : Function.Injective w
  ne_single : ∀ k, ∀ i ∈ J, w k ≠ Pi.single i 1 ∧ w k ≠ -Pi.single i 1
  not_both : ∀ k, ∀ i ∈ J, ¬(IsRoot τ (w k + Pi.single i 1) ∧ IsRoot τ (w k - Pi.single i 1))
  no_two_up : ∀ k, ∀ i ∈ J, ¬IsRoot τ (w k + (2 : ℤ) • Pi.single i 1)
  no_two_down : ∀ k, ∀ i ∈ J, ¬IsRoot τ (w k - (2 : ℤ) • Pi.single i 1)
  up_mem : ∀ k, ∀ i ∈ J, IsRoot τ (w k + Pi.single i 1) → ∃ k', w k' = w k + Pi.single i 1
  down_mem : ∀ k, ∀ i ∈ J, IsRoot τ (w k - Pi.single i 1) → ∃ k', w k' = w k - Pi.single i 1

@[expose] def nPlus {τ : Tag} {n : ℕ} (w : Fin n → Fin τ.rank → ℤ) (K : Type) [Field K]
    (i : Fin τ.rank) : Matrix (Fin n) (Fin n) K :=
  Matrix.of fun a b => if w b + Pi.single i 1 = w a then 1 else 0

@[expose] def nMinus {τ : Tag} {n : ℕ} (w : Fin n → Fin τ.rank → ℤ) (K : Type) [Field K]
    (i : Fin τ.rank) : Matrix (Fin n) (Fin n) K :=
  Matrix.of fun a b => if w b - Pi.single i 1 = w a then 1 else 0

variable {τ : Tag} {n : ℕ} {J : Set (Fin τ.rank)} {w : Fin n → Fin τ.rank → ℤ}

namespace MinNativeData

variable (D : MinNativeData τ n J w)

abbrev label (k : Fin n) : Label τ := Sum.inr ⟨w k, D.isRoot k⟩

theorem label_injective : Function.Injective D.label := by
  intro k k' h
  exact D.injective (congrArg Subtype.val (Sum.inr_injective h))

variable (K : Type) [Field K]

@[expose] def vec (k : Fin n) : RootModule τ K := Finsupp.single (D.label k) 1

theorem rootVec_w (k : Fin n) : rootVec τ K (w k) = D.vec K k :=
  CFSG.TauCetiBridge.Minuscule.rootVec_eq_single K (D.isRoot k)

@[expose] def module : Submodule K (RootModule τ K) := Submodule.span K (Set.range (D.vec K))

variable {K}

theorem vec_apply (k i : Fin n) : D.vec K k (D.label i) = if i = k then 1 else 0 := by
  rw [vec, Finsupp.single_apply]
  by_cases h : i = k
  · rw [ite_eq_left (congrArg D.label h).symm, ite_eq_left h]
  · rw [ite_eq_right fun e => h (D.label_injective e).symm, ite_eq_right h]

theorem rootVec_apply_label (γ : Fin τ.rank → ℤ) (i : Fin n) :
    rootVec τ K γ (D.label i) = if γ = w i then 1 else 0 := by
  by_cases hγ : IsRoot τ γ
  · rw [CFSG.TauCetiBridge.Minuscule.rootVec_eq_single K hγ, Finsupp.single_apply]
    by_cases h : γ = w i
    · subst h
      rw [ite_eq_left rfl, ite_eq_left rfl]
    · rw [ite_eq_right fun e => h (congrArg Subtype.val (Sum.inr_injective e)), ite_eq_right h]
  · rw [rootVec, dite_eq_right hγ, Finsupp.zero_apply, ite_eq_right]
    rintro rfl
    exact hγ (D.isRoot i)

theorem vec_mem (k : Fin n) : D.vec K k ∈ D.module K := Submodule.subset_span ⟨k, rfl⟩

theorem eq_sum_of_mem_module {m : RootModule τ K} (hm : m ∈ D.module K) :
    m = ∑ k, m (D.label k) • D.vec K k := by
  induction hm using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨k, rfl⟩ := hx
    rw [Finset.sum_eq_single k (fun j _ hj => by rw [D.vec_apply, ite_eq_right hj, zero_smul])
      (by simp), D.vec_apply, ite_eq_left rfl, one_smul]
  | zero => simp
  | add x y _ _ hx hy =>
    conv_lhs => rw [hx, hy]
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finsupp.add_apply, add_smul]
  | smul c x _ hx =>
    conv_lhs => rw [hx]
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finsupp.smul_apply, smul_eq_mul, mul_smul]

variable (K) in
omit D in
theorem rootVec_eq_zero_of_not_isRoot {β : Fin τ.rank → ℤ} (hβ : ¬IsRoot τ β) :
    rootVec τ K β = 0 := by
  rw [rootVec, dite_eq_right hβ]

theorem rootVec_mem_module {γ : Fin τ.rank → ℤ} (h : ¬IsRoot τ γ ∨ ∃ k, w k = γ) :
    rootVec τ K γ ∈ D.module K := by
  rcases h with h | ⟨k, rfl⟩
  · rw [rootVec_eq_zero_of_not_isRoot K h]
    exact zero_mem _
  · rw [D.rootVec_w]
    exact D.vec_mem k


theorem xOp_vec {i : Fin τ.rank} (hi : i ∈ J) (c : K) (k : Fin n) :
    xOp τ K i c (D.vec K k) = D.vec K k + c • rootVec τ K (w k + Pi.single i 1) := by
  rw [← D.rootVec_w]
  exact xOp_rootVec_of_short_string K i c (D.isRoot k) (D.ne_single k i hi).1
    (D.ne_single k i hi).2 (D.not_both k i hi) (D.no_two_up k i hi)

theorem yOp_vec {i : Fin τ.rank} (hi : i ∈ J) (c : K) (k : Fin n) :
    yOp τ K i c (D.vec K k) = D.vec K k + c • rootVec τ K (w k - Pi.single i 1) := by
  rw [← D.rootVec_w]
  exact yOp_rootVec_of_short_string K i c (D.isRoot k) (D.ne_single k i hi).1
    (D.ne_single k i hi).2 (D.not_both k i hi) (D.no_two_down k i hi)

theorem mem_module_of_mem {g : ModGL τ K} (hg : g ∈ subsystemGroup τ K J) {m : RootModule τ K}
    (hm : m ∈ D.module K) : (g : Module.End K (RootModule τ K)) m ∈ D.module K := by
  have hup : ∀ k, ∀ i ∈ J, rootVec τ K (w k + Pi.single i 1) ∈ D.module K := fun k i hi => by
    refine D.rootVec_mem_module ?_
    by_cases h : IsRoot τ (w k + Pi.single i 1)
    · exact Or.inr (D.up_mem k i hi h)
    · exact Or.inl h
  have hdown : ∀ k, ∀ i ∈ J, rootVec τ K (w k - Pi.single i 1) ∈ D.module K := fun k i hi => by
    refine D.rootVec_mem_module ?_
    by_cases h : IsRoot τ (w k - Pi.single i 1)
    · exact Or.inr (D.down_mem k i hi h)
    · exact Or.inl h
  refine KE.mem_of_mem_subsystemGroup_of_invariant (fun i hi c v hv => ?_)
    (fun i hi c v hv => ?_) hg m hm
  · induction hv using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨k, rfl⟩ := hx
      rw [D.xOp_vec hi]
      exact add_mem (D.vec_mem k) (Submodule.smul_mem _ _ (hup k i hi))
    | zero => rw [map_zero]; exact zero_mem _
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | smul a x _ hx => rw [map_smul]; exact Submodule.smul_mem _ _ hx
  · induction hv using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨k, rfl⟩ := hx
      rw [D.yOp_vec hi]
      exact add_mem (D.vec_mem k) (Submodule.smul_mem _ _ (hdown k i hi))
    | zero => rw [map_zero]; exact zero_mem _
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | smul a x _ hx => rw [map_smul]; exact Submodule.smul_mem _ _ hx

@[expose] def Mat (g : ModGL τ K) : Matrix (Fin n) (Fin n) K :=
  Matrix.of fun i j => (g : Module.End K (RootModule τ K)) (D.vec K j) (D.label i)

theorem apply_vec {g : ModGL τ K} (hg : g ∈ subsystemGroup τ K J) (j : Fin n) :
    (g : Module.End K (RootModule τ K)) (D.vec K j) = ∑ i, D.Mat g i j • D.vec K i :=
  D.eq_sum_of_mem_module (D.mem_module_of_mem hg (D.vec_mem j))

theorem Mat_one : D.Mat (1 : ModGL τ K) = 1 := by
  ext i j
  rw [Mat, Matrix.of_apply, Units.val_one, Module.End.one_apply, D.vec_apply, Matrix.one_apply]

theorem Mat_mul {g h : ModGL τ K} (_hg : g ∈ subsystemGroup τ K J)
    (hh : h ∈ subsystemGroup τ K J) : D.Mat (g * h) = D.Mat g * D.Mat h := by
  ext i j
  rw [Mat, Matrix.of_apply, Units.val_mul, Module.End.mul_apply, D.apply_vec hh, map_sum,
    Finsupp.finsetSum_apply, Matrix.mul_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_smul, Finsupp.smul_apply, smul_eq_mul, mul_comm]
  rfl

theorem Mat_inv {g : ModGL τ K} (hg : g ∈ subsystemGroup τ K J) : D.Mat g⁻¹ = (D.Mat g)⁻¹ := by
  refine (Matrix.inv_eq_right_inv ?_).symm
  rw [← D.Mat_mul hg (inv_mem hg), mul_inv_cancel, D.Mat_one]

theorem Mat_list_prod (l : List (ModGL τ K)) (hl : ∀ g ∈ l, g ∈ subsystemGroup τ K J) :
    D.Mat l.prod = (l.map D.Mat).prod := by
  induction l with
  | nil => rw [List.prod_nil, List.map_nil, List.prod_nil, D.Mat_one]
  | cons g l ih =>
    rw [List.prod_cons, List.map_cons, List.prod_cons,
      D.Mat_mul (hl g List.mem_cons_self) (Subgroup.list_prod_mem _ fun h hh => hl h
        (List.mem_cons_of_mem g hh)), ih fun h hh => hl h (List.mem_cons_of_mem g hh)]

theorem Mat_xUnit {i : Fin τ.rank} (hi : i ∈ J) (t : K) :
    D.Mat (xUnit τ K i t) = 1 + t • nPlus w K i := by
  ext a b
  rw [Mat, Matrix.of_apply, coe_xUnit, D.xOp_vec hi, Finsupp.add_apply, Finsupp.smul_apply,
    D.rootVec_apply_label, D.vec_apply, Matrix.add_apply, Matrix.one_apply, Matrix.smul_apply,
    nPlus, Matrix.of_apply, smul_eq_mul]

theorem Mat_yUnit {i : Fin τ.rank} (hi : i ∈ J) (t : K) :
    D.Mat (yUnit τ K i t) = 1 + t • nMinus w K i := by
  ext a b
  rw [Mat, Matrix.of_apply, coe_yUnit, D.yOp_vec hi, Finsupp.add_apply, Finsupp.smul_apply,
    D.rootVec_apply_label, D.vec_apply, Matrix.add_apply, Matrix.one_apply, Matrix.smul_apply,
    nMinus, Matrix.of_apply, smul_eq_mul]

theorem Mat_xUnit_single {i : Fin τ.rank} (hi : i ∈ J) {p q : Fin n}
    (hpq : ∀ a b : Fin n, w b + Pi.single i 1 = w a ↔ (a = p ∧ b = q)) (t : K) :
    D.Mat (xUnit τ K i t) = 1 + Matrix.single p q t := by
  rw [D.Mat_xUnit hi]
  congr 1
  ext a b
  rw [Matrix.smul_apply, nPlus, Matrix.of_apply, Matrix.single_apply]
  by_cases h : w b + Pi.single i 1 = w a
  · obtain ⟨rfl, rfl⟩ := (hpq a b).1 h
    simp [h]
  · have h' : ¬(p = a ∧ q = b) := fun e => h ((hpq a b).2 ⟨e.1.symm, e.2.symm⟩)
    simp [h, h']

theorem Mat_yUnit_single {i : Fin τ.rank} (hi : i ∈ J) {p q : Fin n}
    (hpq : ∀ a b : Fin n, w b - Pi.single i 1 = w a ↔ (a = p ∧ b = q)) (t : K) :
    D.Mat (yUnit τ K i t) = 1 + Matrix.single p q t := by
  rw [D.Mat_yUnit hi]
  congr 1
  ext a b
  rw [Matrix.smul_apply, nMinus, Matrix.of_apply, Matrix.single_apply]
  by_cases h : w b - Pi.single i 1 = w a
  · obtain ⟨rfl, rfl⟩ := (hpq a b).1 h
    simp [h]
  · have h' : ¬(p = a ∧ q = b) := fun e => h ((hpq a b).2 ⟨e.1.symm, e.2.symm⟩)
    simp [h, h']

theorem Mat_torusElt (i : Fin τ.rank) (a : Kˣ) :
    D.Mat (torusElt τ K i a) = Matrix.diagonal fun k =>
      ((a ^ (∑ j, τ.cartan i j * w k j) : Kˣ) : K) := by
  ext p q
  rw [Mat, Matrix.of_apply, ← D.rootVec_w, torusElt_rootVec i a (D.isRoot q), D.rootVec_w,
    Finsupp.smul_apply, D.vec_apply, Matrix.diagonal_apply]
  by_cases h : p = q
  · subst h
    rw [ite_eq_left rfl, ite_eq_left rfl, smul_eq_mul, mul_one]
  · rw [ite_eq_right h, ite_eq_right h, smul_zero]

end MinNativeData

end CFSG.RankThree.PartOne.KF4
