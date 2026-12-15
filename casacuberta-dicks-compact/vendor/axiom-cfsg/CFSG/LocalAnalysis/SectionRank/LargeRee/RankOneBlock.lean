/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SectionRank/LargeRee/RankOneBlock.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStrings
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Universal.RootData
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
public import Mathlib.Algebra.Algebra.Bilinear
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
public import Mathlib.Algebra.MvPolynomial.Eval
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
public import Mathlib.RingTheory.Nilpotent.Exp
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
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.SectionRank.LargeRee

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg
  CFSG.LieType.Steinberg.Adjoint

section Strings

variable {τ : Tag}

theorem stringUp_stringDown_of_root_eq
    {k : ℕ} (hk : k < τ.rootCertificate.roots.length)
    {β : Fin τ.rank → ℤ} (hkβ : τ.rootCertificate.root k = β) (i : Fin τ.rank)
    (h₁ : β ≠ Pi.single i 1) (h₂ : β ≠ -Pi.single i 1) :
    stringUp τ i β = τ.stringData.up k i ∧ stringDown τ i β = τ.stringData.down k i := by
  subst hkβ
  have hβ := RootCertificate.isRoot_root τ.rootCertificate_check k hk
  obtain ⟨-, h⟩ := isRoot_add_smul_single_iff hβ i h₁ h₂
  obtain ⟨-, h'⟩ := StringData.isRoot_root_add_iff τ.rootCertificate_check τ.stringData_check hk
    i h₁ h₂
  have e : ∀ m : ℤ, (-(stringDown τ i (τ.rootCertificate.root k) : ℤ) ≤ m ∧
      m ≤ stringUp τ i (τ.rootCertificate.root k)) ↔
        (-(τ.stringData.down k i : ℤ) ≤ m ∧ m ≤ τ.stringData.up k i) := fun m => by
    rw [← h, h']
  have a1 := (e (stringUp τ i (τ.rootCertificate.root k))).1 ⟨by omega, le_rfl⟩
  have a2 := (e (τ.stringData.up k i)).2 ⟨by omega, le_rfl⟩
  have a3 := (e (-(stringDown τ i (τ.rootCertificate.root k) : ℤ))).1 ⟨le_rfl, by omega⟩
  have a4 := (e (-(τ.stringData.down k i : ℤ))).2 ⟨le_rfl, by omega⟩
  omega

end Strings

section Ops

variable {τ : Tag} {K : Type} [Field K]

theorem rootVec_eq_single_of_isRoot {β : Fin τ.rank → ℤ} (hβ : IsRoot τ β) :
    rootVec τ K β = Finsupp.single (Sum.inr ⟨β, hβ⟩) 1 :=
  dite_eq_left hβ

theorem xOp_rootVec_of_stringUp_eq_zero {i : Fin τ.rank} (c : K) {β : Fin τ.rank → ℤ}
    (hβ : IsRoot τ β) (h₁ : β ≠ Pi.single i 1) (h₂ : β ≠ -Pi.single i 1)
    (hup : stringUp τ i β = 0) :
    xOp τ K i c (rootVec τ K β) = rootVec τ K β := by
  rw [rootVec_eq_single_of_isRoot hβ, xOp, Finsupp.linearCombination_single, one_smul]
  simp only [h₁, h₂, ite_false, hup, zero_add, Finset.sum_range_one, Nat.choose_zero_right,
    Nat.cast_one, pow_zero, mul_one, one_smul, Nat.cast_zero, zero_smul, add_zero]
  exact rootVec_eq_single_of_isRoot hβ

theorem xOp_rootVec_of_stringUp_eq_one {i : Fin τ.rank} (c : K) {β : Fin τ.rank → ℤ}
    (hβ : IsRoot τ β) (h₁ : β ≠ Pi.single i 1) (h₂ : β ≠ -Pi.single i 1)
    (hup : stringUp τ i β = 1) (hdown : stringDown τ i β = 0) :
    xOp τ K i c (rootVec τ K β) = rootVec τ K β + c • rootVec τ K (β + Pi.single i 1) := by
  rw [rootVec_eq_single_of_isRoot hβ, xOp, Finsupp.linearCombination_single, one_smul]
  simp only [h₁, h₂, ite_false, hup, hdown, Finset.sum_range_succ, Finset.sum_range_zero]
  simp [rootVec_eq_single_of_isRoot hβ]

theorem yOp_rootVec_of_stringDown_eq_zero {i : Fin τ.rank} (c : K) {β : Fin τ.rank → ℤ}
    (hβ : IsRoot τ β) (h₁ : β ≠ Pi.single i 1) (h₂ : β ≠ -Pi.single i 1)
    (hdown : stringDown τ i β = 0) :
    yOp τ K i c (rootVec τ K β) = rootVec τ K β := by
  rw [rootVec_eq_single_of_isRoot hβ, yOp, Finsupp.linearCombination_single, one_smul]
  simp only [h₁, h₂, ite_false, hdown, zero_add, Finset.sum_range_one, Nat.choose_zero_right,
    Nat.cast_one, pow_zero, mul_one, one_smul, Nat.cast_zero, zero_smul, sub_zero]
  exact rootVec_eq_single_of_isRoot hβ

theorem yOp_rootVec_of_stringDown_eq_one {i : Fin τ.rank} (c : K) {β : Fin τ.rank → ℤ}
    (hβ : IsRoot τ β) (h₁ : β ≠ Pi.single i 1) (h₂ : β ≠ -Pi.single i 1)
    (hdown : stringDown τ i β = 1) (hup : stringUp τ i β = 0) :
    yOp τ K i c (rootVec τ K β) = rootVec τ K β + c • rootVec τ K (β - Pi.single i 1) := by
  rw [rootVec_eq_single_of_isRoot hβ, yOp, Finsupp.linearCombination_single, one_smul]
  simp only [h₁, h₂, ite_false, hup, hdown, Finset.sum_range_succ, Finset.sum_range_zero]
  simp [rootVec_eq_single_of_isRoot hβ]

end Ops

section Block

variable {τ : Tag} {K : Type} [Field K] {n : ℕ} (ℓ : Fin n → Label τ)

@[expose] noncomputable def blockMat (A : Module.End K (RootModule τ K)) :
    Matrix (Fin n) (Fin n) K :=
  Matrix.of fun i j => A (Finsupp.single (ℓ j) 1) (ℓ i)

@[expose] def PresBlock (A : Module.End K (RootModule τ K)) : Prop :=
  ∀ j, A (Finsupp.single (ℓ j) 1) = ∑ i, blockMat ℓ A i j • Finsupp.single (ℓ i) 1

variable {ℓ}

theorem sum_smul_single_apply (hℓ : Function.Injective ℓ) (M : Matrix (Fin n) (Fin n) K)
    (i j : Fin n) :
    (∑ k, M k j • Finsupp.single (ℓ k) (1 : K) : RootModule τ K) (ℓ i) = M i j := by
  rw [Finsupp.finsetSum_apply]
  simp only [Finsupp.smul_apply, Finsupp.single_apply, hℓ.eq_iff, smul_eq_mul, mul_ite,
    mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]

theorem presBlock_of
    (hℓ : Function.Injective ℓ) {A : Module.End K (RootModule τ K)}
    (M : Matrix (Fin n) (Fin n) K)
    (h : ∀ j, A (Finsupp.single (ℓ j) 1) = ∑ i, M i j • Finsupp.single (ℓ i) 1) :
    PresBlock ℓ A ∧ blockMat ℓ A = M := by
  have hM : blockMat ℓ A = M := by
    ext i j
    rw [blockMat, Matrix.of_apply, h j, sum_smul_single_apply hℓ]
  refine ⟨fun j => ?_, hM⟩
  rw [hM]
  exact h j

theorem PresBlock.mul
    (hℓ : Function.Injective ℓ) {A B : Module.End K (RootModule τ K)}
    (hA : PresBlock ℓ A) (hB : PresBlock ℓ B) :
    PresBlock ℓ (A * B) ∧ blockMat ℓ (A * B) = blockMat ℓ A * blockMat ℓ B := by
  refine presBlock_of hℓ _ fun j => ?_
  rw [Module.End.mul_apply, hB j, map_sum]
  simp only [map_smul, hA _, Finset.smul_sum, smul_smul, Matrix.mul_apply]
  rw [Finset.sum_comm]
  simp only [Finset.sum_smul]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ => ?_
  rw [mul_comm]

theorem presBlock_one
    (hℓ : Function.Injective ℓ) :
    PresBlock ℓ (1 : Module.End K (RootModule τ K)) ∧
      blockMat ℓ (1 : Module.End K (RootModule τ K)) = 1 :=
  presBlock_of hℓ 1 fun j => by
    rw [Module.End.one_apply, Finset.sum_eq_single j (fun i _ hij => by
      rw [Matrix.one_apply_ne hij, zero_smul]) (by simp), Matrix.one_apply_eq, one_smul]

variable (ℓ) in
@[expose] def blockStab
    (hℓ : Function.Injective ℓ) : Subgroup (adjointGroup τ K) where
  carrier := {g | PresBlock ℓ (endHom K g) ∧ PresBlock ℓ (endHom K g⁻¹)}
  mul_mem' {g h} hg hh := by
    refine ⟨?_, ?_⟩
    · rw [map_mul]
      exact (hg.1.mul hℓ hh.1).1
    · rw [_root_.mul_inv_rev, map_mul]
      exact (hh.2.mul hℓ hg.2).1
  one_mem' := by
    refine ⟨?_, ?_⟩
    · rw [map_one]
      exact (presBlock_one hℓ).1
    · rw [inv_one, map_one]
      exact (presBlock_one hℓ).1
  inv_mem' {g} hg := ⟨hg.2, by rw [inv_inv]; exact hg.1⟩

variable (ℓ) in
@[expose] noncomputable def blockRep
    (hℓ : Function.Injective ℓ) :
    blockStab (K := K) ℓ hℓ →* GL (Fin n) K :=
  MonoidHom.toHomUnits
    { toFun := fun g => blockMat ℓ (endHom K (g : adjointGroup τ K))
      map_one' := by
        rw [OneMemClass.coe_one, map_one]
        exact (presBlock_one hℓ).2
      map_mul' := fun g h => by
        rw [Subgroup.coe_mul, map_mul]
        exact (g.2.1.mul hℓ h.2.1).2 }

theorem coe_blockRep
    (hℓ : Function.Injective ℓ) (g : blockStab (K := K) ℓ hℓ) :
    ((blockRep ℓ hℓ g : GL (Fin n) K) : Matrix (Fin n) (Fin n) K) =
      blockMat ℓ (endHom K (g : adjointGroup τ K)) :=
  rfl

end Block

end CFSG.SectionRank.LargeRee
