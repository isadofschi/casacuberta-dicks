/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/EvenDegree.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: import `EvenExceptionalActorCoverage` replaced by the shim `CFSG.VendorCompat.Exc.FieldFrob` (axiom_stage_fixes.sh).
public import CFSG.Adapters.TauCetiExceptional.BigCellG2Three
public import CFSG.Adapters.TauCetiExceptional.BigCellTail
public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyParameterAddition
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeTorus
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.Mirror
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import CFSG.VendorCompat.Exc.FieldFrob
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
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
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin


public noncomputable section

namespace CFSG.TauCetiBridge.Even

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley TauCeti BigCell Polynomial

variable {τ : Tag} {L : Type} [Field L]

theorem false_of_pow_eq_linear (E : Subfield L) [Finite E] {n : ℕ} (hn : 3 ≤ n)
    (hnE : n < Nat.card E) (a b : L) (h : ∀ c : E, (c : L) ^ n = a * c + b * c ^ 2) : False := by
  classical
  have : Fintype E := Fintype.ofFinite E
  set P : L[X] := X ^ n - C a * X - C b * X ^ 2 with hP
  have heval : ∀ c : E, P.eval (E.subtype c) = 0 := by
    intro c
    simp only [hP, eval_sub, eval_pow, eval_X, eval_mul, eval_C, Subfield.coe_subtype]
    rw [h c]
    ring
  have hdeg : P.natDegree < Fintype.card E := by
    rw [← Nat.card_eq_fintype_card]
    refine lt_of_le_of_lt ?_ hnE
    refine (natDegree_sub_le _ _).trans (max_le ((natDegree_sub_le _ _).trans (max_le ?_ ?_)) ?_)
    · exact natDegree_X_pow_le n
    · exact (natDegree_C_mul_le _ _).trans (natDegree_X_le.trans (by omega))
    · exact (natDegree_C_mul_X_pow_le _ _).trans (by omega)
  have h0 := eq_zero_of_natDegree_lt_card_of_eval_eq_zero P E.subtype_injective heval hdeg
  have hc := congrArg (fun Q : L[X] => Q.coeff n) h0
  have hn1 : n ≠ 1 := by omega
  have hn2 : n ≠ 2 := by omega
  simp [hP, coeff_X_pow, coeff_C_mul, coeff_X, hn1.symm, hn2] at hc

theorem xOp_entry_neg_inl
    (i : Fin τ.rank) (d : L) :
    xOp τ L i d (Finsupp.single (Sum.inr ⟨-Pi.single i 1, isRoot_neg_single τ i⟩) 1)
      (Sum.inl i) = d := by
  rw [← BigCell.rootVec_eq_single (isRoot_neg_single τ i), BigCell.xOp_rootVec_neg_single',
    BigCell.rootVec_eq_single (isRoot_neg_single τ i),
    BigCell.rootVec_eq_single (isRoot_single τ i), hVec]
  simp

theorem false_of_conj_xUnit_pow
    (E : Subfield L) [Finite E] (h : ModGL τ L) {i i' : Fin τ.rank}
    (hA3 : xCoeff τ L i 3 = 0) {m : ℕ} (hm : 2 ≤ m) (hmE : m < Nat.card E)
    (hm3 : 3 ≤ m ∨ 2 * m < Nat.card E)
    (hconj : ∀ c : E, h * xUnit τ L i (c : L) * h⁻¹ = xUnit τ L i' ((c : L) ^ m)) : False := by
  set T : Module.End L (RootModule τ L) → Module.End L (RootModule τ L) := fun A =>
    (h : Module.End L (RootModule τ L)) * A * ((h⁻¹ : ModGL τ L) : Module.End L (RootModule τ L))
    with hT
  have hTx : ∀ c : E, T (xOp τ L i c) = xOp τ L i' ((c : L) ^ m) := by
    intro c
    have e := congrArg Units.val (hconj c)
    simpa only [hT, Units.val_mul, coe_xUnit] using e
  have hTq : ∀ c : L, T (xOp τ L i c) =
      1 + c • T (xCoeff τ L i 1) + c ^ 2 • T (xCoeff τ L i 2) := by
    intro c
    rw [xOp_eq_quadratic_of hA3]
    simp only [hT, mul_add, add_mul, mul_one, Units.mul_inv, mul_smul_comm, smul_mul_assoc]
  set v : RootModule τ L := Finsupp.single (Sum.inr ⟨-Pi.single i' 1, isRoot_neg_single τ i'⟩) 1
    with hv
  have hentry : ∀ (c : E) (b : Label τ), (1 : Module.End L (RootModule τ L)) v b = 0 →
      xOp τ L i' ((c : L) ^ m) v b =
        T (xCoeff τ L i 1) v b * c + T (xCoeff τ L i 2) v b * (c : L) ^ 2 := by
    intro c b h1
    rw [← hTx c, hTq]
    simp only [LinearMap.add_apply, LinearMap.smul_apply, Finsupp.add_apply, Finsupp.smul_apply,
      smul_eq_mul, h1, zero_add]
    ring
  rcases hm3 with hm3 | hm2
  · refine false_of_pow_eq_linear E hm3 hmE (T (xCoeff τ L i 1) v (Sum.inl i'))
      (T (xCoeff τ L i 2) v (Sum.inl i')) fun c => ?_
    have e := hentry c (Sum.inl i') (by
      rw [Module.End.one_apply, hv, Finsupp.single_eq_of_ne (by simp)])
    rw [hv, xOp_entry_neg_inl] at e
    rw [e]
  · refine false_of_pow_eq_linear E (n := 2 * m) (by omega) hm2
      (T (xCoeff τ L i 1) v (Sum.inr ⟨Pi.single i' 1, isRoot_single τ i'⟩))
      (T (xCoeff τ L i 2) v (Sum.inr ⟨Pi.single i' 1, isRoot_single τ i'⟩)) fun c => ?_
    have hne : (Sum.inr ⟨Pi.single i' 1, isRoot_single τ i'⟩ : Label τ) ≠
        Sum.inr ⟨-Pi.single i' 1, isRoot_neg_single τ i'⟩ := by
      intro e
      exact single_ne_neg_single i' (congrArg Subtype.val (Sum.inr_injective e))
    have e := hentry c (Sum.inr ⟨Pi.single i' 1, isRoot_single τ i'⟩) (by
      rw [Module.End.one_apply, hv, Finsupp.single_eq_of_ne hne])
    rw [hv, xOp_entry_neg, ← pow_mul, mul_comm m 2] at e
    rw [e]

theorem pow_two_pow_mul_eq_self {E : Type} [Field E] [Fintype E] {k : ℕ}
    (hE : Fintype.card E = 2 ^ k) (c : E) (q : ℕ) : c ^ 2 ^ (k * q) = c := by
  induction q with
  | zero => simp
  | succ q ih => rw [Nat.mul_succ, pow_add, pow_mul, ih, ← hE, FiniteField.pow_card]

theorem eq_refl_of_conj_xUnit
    (E : Subfield L) [Finite E] {k : ℕ} (hE : Nat.card E = 2 ^ k)
    (hk : 3 ≤ k) (h : ModGL τ L) {i : Fin τ.rank} (hA3 : xCoeff τ L i 3 = 0) (σ : E ≃+* E)
    (hconj : ∀ c : E, h * xUnit τ L i (c : L) * h⁻¹ = xUnit τ L i ((σ c : E) : L)) :
    σ = RingEquiv.refl E := by
  classical
  have : Fintype E := Fintype.ofFinite E
  have hE' : Fintype.card E = 2 ^ k := by rw [← Nat.card_eq_fintype_card, hE]
  obtain ⟨j, hj⟩ := EvenExceptionalActorCoverage.exists_pow_two_pow_apply (by omega) hE σ
  have hr : ∀ c, σ c = c ^ 2 ^ (j % k) := fun c => by
    have e : c ^ 2 ^ j = c ^ 2 ^ (j % k) := by
      conv_lhs => rw [← Nat.div_add_mod j k]
      rw [pow_add, pow_mul, pow_two_pow_mul_eq_self hE' c]
    rw [hj, e]
  by_cases h0 : j % k = 0
  · exact RingEquiv.ext fun c => by rw [hr, h0, pow_zero, pow_one]; rfl
  exfalso
  have hrk : j % k < k := Nat.mod_lt j (by omega)
  have hm2 : 2 ≤ 2 ^ (j % k) := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (j % k) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hmE : 2 ^ (j % k) < Nat.card E := by
    rw [hE]
    exact Nat.pow_lt_pow_right (by norm_num) hrk
  have hm3 : 3 ≤ 2 ^ (j % k) ∨ 2 * 2 ^ (j % k) < Nat.card E := by
    by_cases h1 : j % k = 1
    · refine Or.inr ?_
      rw [h1, hE]
      calc 2 * 2 ^ 1 < 2 ^ 3 := by norm_num
        _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
    · refine Or.inl ?_
      calc 3 ≤ 2 ^ 2 := by norm_num
        _ ≤ 2 ^ (j % k) := Nat.pow_le_pow_right (by norm_num) (by omega)
  refine false_of_conj_xUnit_pow (i' := i) E h hA3 hm2 hmE hm3 fun c => ?_
  rw [hconj c, hr, SubmonoidClass.coe_pow]

end CFSG.TauCetiBridge.Even
